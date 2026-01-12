#!setupTags
#!disableInspector

# ============================================
# THE WITNESS - Puzzle Game for Overwatch
# ============================================

settings {
    "main": {
        "modeName": "The Witness",
        "description": "A puzzle game inspired by The Witness"
    },
    "lobby": {
        "allowPlayersInQueue": false
    },
    "gamemodes": {
        "skirmish": {
            "enabledMaps": [
                "workshopIsland"
            ]
        },
        "general": {
            "heroLimit": "off",
            "respawnTime%": 30,
            "enableEnemyHealthBars": false,
            "gamemodeStartTrigger": "immediately",
            "enableHeroSwitching": false,
            "spawnHealthPacks": "disabled"
        }
    },
    "heroes": {
        "allTeams": {
            "enabledHeroes": [
                "zenyatta"
            ]
        }
    }
}

# ============================================
# ENUMS
# ============================================
enum GameState:
    IDLE = 0
    DRAWING = 1
    VALIDATING = 2
    SUCCESS = 3
    FAIL = 4

# ============================================
# GLOBAL VARIABLES
# ============================================
globalvar puzzleBoard
globalvar puzzles
globalvar currentPuzzleIndex
globalvar gridEffects
globalvar pathEffects
globalvar fromNode
globalvar toNode
globalvar regionMap
globalvar currentRegion
globalvar fillRow
globalvar fillCol
globalvar fillStack
globalvar hasWhite
globalvar hasBlack
globalvar isValid
globalvar checkNode1
globalvar checkNode2
globalvar edgeFound
globalvar checkIdx

# ============================================
# PLAYER VARIABLES
# ============================================
playervar gameState
playervar currentNode
playervar pathNodes
playervar cursorEffect
playervar newNode

# ============================================
# MACROS
# ============================================
macro GRID_SIZE = 4
macro CELL_SIZE = 2
macro GRID_ORIGIN = vect(0, 0.1, 0)
macro START_NODE = vect(GRID_SIZE, 0, 0)
macro END_NODE = vect(0, GRID_SIZE, 0)

macro gridToWorld(row, col):
    GRID_ORIGIN + vect((col - GRID_SIZE / 2 + 0.5) * CELL_SIZE, 0, (row - GRID_SIZE / 2 + 0.5) * CELL_SIZE)

macro nodeToWorld(row, col):
    GRID_ORIGIN + vect((col - GRID_SIZE / 2) * CELL_SIZE, 0, (row - GRID_SIZE / 2) * CELL_SIZE)

# ============================================
# SUBROUTINES (ordered by dependency)
# ============================================

def checkEdgeInPath():
    @Name "Check Edge In Path"
    edgeFound = false
    for checkIdx in range(0, len(eventPlayer.pathNodes) - 1, 1):
        if (eventPlayer.pathNodes[checkIdx] == checkNode1 and eventPlayer.pathNodes[checkIdx + 1] == checkNode2) or (eventPlayer.pathNodes[checkIdx] == checkNode2 and eventPlayer.pathNodes[checkIdx + 1] == checkNode1):
            edgeFound = true

def checkPathBlocking():
    @Name "Check Path Blocking"
    # checkNode1 = row1, col1; checkNode2 = row2, col2 (stored as vect)
    edgeFound = false
    # Horizontal neighbor (same row)
    if checkNode1.x == checkNode2.x:
        checkNode1 = vect(checkNode1.x, max(checkNode1.y, checkNode2.y), 0)
        checkNode2 = vect(checkNode1.x + 1, checkNode1.y, 0)
        checkEdgeInPath()
    # Vertical neighbor (same col)
    elif checkNode1.y == checkNode2.y:
        checkNode1 = vect(max(checkNode1.x, checkNode2.x), checkNode1.y, 0)
        checkNode2 = vect(checkNode1.x, checkNode1.y + 1, 0)
        checkEdgeInPath()

def drawGrid():
    @Name "Draw Grid"
    for I in range(0, GRID_SIZE + 1, 1):
        createBeam(getAllPlayers(), Beam.BAD, nodeToWorld(I, 0), nodeToWorld(I, GRID_SIZE), Color.WHITE, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
        gridEffects.append(getLastCreatedEntity())
    for J in range(0, GRID_SIZE + 1, 1):
        createBeam(getAllPlayers(), Beam.BAD, nodeToWorld(0, J), nodeToWorld(GRID_SIZE, J), Color.WHITE, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
        gridEffects.append(getLastCreatedEntity())
    for I in range(0, GRID_SIZE, 1):
        for J in range(0, GRID_SIZE, 1):
            if puzzleBoard[I * GRID_SIZE + J] == 1:
                createEffect(getAllPlayers(), Effect.SPHERE, Color.WHITE, gridToWorld(I, J) + vect(0, 0.3, 0), 0.3, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
                gridEffects.append(getLastCreatedEntity())
            elif puzzleBoard[I * GRID_SIZE + J] == 2:
                createEffect(getAllPlayers(), Effect.SPHERE, Color.BLACK, gridToWorld(I, J) + vect(0, 0.3, 0), 0.3, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
                gridEffects.append(getLastCreatedEntity())
    createEffect(getAllPlayers(), Effect.ORB, Color.YELLOW, nodeToWorld(GRID_SIZE, 0), 0.3, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
    gridEffects.append(getLastCreatedEntity())
    createEffect(getAllPlayers(), Effect.RING, Color.YELLOW, nodeToWorld(0, GRID_SIZE) + vect(0.5, 0, 0), 0.3, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
    gridEffects.append(getLastCreatedEntity())

def clearGrid():
    @Name "Clear Grid"
    for I in range(0, len(gridEffects), 1):
        destroyEffect(gridEffects[I])
    gridEffects = []

def clearPath():
    @Name "Clear Path"
    for I in range(0, len(pathEffects), 1):
        destroyEffect(pathEffects[I])
    pathEffects = []

def drawPathSegment():
    @Name "Draw Path Segment"
    createBeam(getAllPlayers(), Beam.GOOD, nodeToWorld(fromNode.x, fromNode.y), nodeToWorld(toNode.x, toNode.y), Color.YELLOW, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
    pathEffects.append(getLastCreatedEntity())

def floodFillIterative():
    @Name "Flood Fill"
    fillStack = [vect(fillRow, fillCol, 0)]
    while len(fillStack) > 0:
        fillRow = fillStack.last().x
        fillCol = fillStack.last().y
        del fillStack[len(fillStack) - 1]
        if fillRow < 0 or fillRow >= GRID_SIZE or fillCol < 0 or fillCol >= GRID_SIZE:
            goto lbl_skip
        if regionMap[fillRow * GRID_SIZE + fillCol] != -1:
            goto lbl_skip
        regionMap[fillRow * GRID_SIZE + fillCol] = currentRegion
        # Check up
        if fillRow > 0:
            checkNode1 = vect(fillRow, fillCol, 0)
            checkNode2 = vect(fillRow - 1, fillCol, 0)
            checkPathBlocking()
            if not edgeFound:
                fillStack.append(vect(fillRow - 1, fillCol, 0))
        # Check down
        if fillRow < GRID_SIZE - 1:
            checkNode1 = vect(fillRow, fillCol, 0)
            checkNode2 = vect(fillRow + 1, fillCol, 0)
            checkPathBlocking()
            if not edgeFound:
                fillStack.append(vect(fillRow + 1, fillCol, 0))
        # Check left
        if fillCol > 0:
            checkNode1 = vect(fillRow, fillCol, 0)
            checkNode2 = vect(fillRow, fillCol - 1, 0)
            checkPathBlocking()
            if not edgeFound:
                fillStack.append(vect(fillRow, fillCol - 1, 0))
        # Check right
        if fillCol < GRID_SIZE - 1:
            checkNode1 = vect(fillRow, fillCol, 0)
            checkNode2 = vect(fillRow, fillCol + 1, 0)
            checkPathBlocking()
            if not edgeFound:
                fillStack.append(vect(fillRow, fillCol + 1, 0))
        lbl_skip:
        wait()

def buildRegionMap():
    @Name "Build Region Map"
    regionMap = []
    for I in range(0, GRID_SIZE * GRID_SIZE, 1):
        regionMap.append(-1)
    currentRegion = 0
    for I in range(0, GRID_SIZE, 1):
        for J in range(0, GRID_SIZE, 1):
            if regionMap[I * GRID_SIZE + J] == -1:
                fillRow = I
                fillCol = J
                floodFillIterative()
                currentRegion += 1

def checkSeparation():
    @Name "Check Separation"
    isValid = true
    for R in range(0, currentRegion, 1):
        hasWhite = false
        hasBlack = false
        for I in range(0, GRID_SIZE * GRID_SIZE, 1):
            if regionMap[I] == R:
                if puzzleBoard[I] == 1:
                    hasWhite = true
                elif puzzleBoard[I] == 2:
                    hasBlack = true
        if hasWhite and hasBlack:
            isValid = false

def validatePuzzle():
    @Name "Validate Puzzle"
    buildRegionMap()
    checkSeparation()
    if isValid:
        eventPlayer.gameState = GameState.SUCCESS
        bigMessage(eventPlayer, "Correct!")
        playEffect(getAllPlayers(), DynamicEffect.BUFF_EXPLOSION_SOUND, Color.GREEN, eventPlayer.getPosition(), 100)
    else:
        eventPlayer.gameState = GameState.FAIL
        bigMessage(eventPlayer, "Wrong!")
        playEffect(getAllPlayers(), DynamicEffect.DEBUFF_IMPACT_SOUND, Color.RED, eventPlayer.getPosition(), 100)

def initPuzzle():
    @Name "Init Puzzle"
    puzzles = [
        [0, 0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        [0, 1, 0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 0, 2, 0],
        [1, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 1, 0, 0, 0, 0],
        [1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2]
    ]
    if currentPuzzleIndex >= len(puzzles):
        currentPuzzleIndex = 0
        bigMessage(getAllPlayers(), "All puzzles completed!")
    puzzleBoard = puzzles[currentPuzzleIndex]
    for I in range(0, len(getAllPlayers()), 1):
        getAllPlayers()[I].currentNode = START_NODE
        getAllPlayers()[I].gameState = GameState.IDLE
        getAllPlayers()[I].pathNodes = []
    drawGrid()
    bigMessage(getAllPlayers(), "Puzzle {}".format(currentPuzzleIndex + 1))

def moveToNode():
    @Name "Move To Node"
    if len(eventPlayer.pathNodes) >= 2 and eventPlayer.pathNodes[len(eventPlayer.pathNodes) - 2] == eventPlayer.newNode:
        del eventPlayer.pathNodes[len(eventPlayer.pathNodes) - 1]
        if len(pathEffects) > 0:
            destroyEffect(pathEffects.last())
            del pathEffects[len(pathEffects) - 1]
    else:
        fromNode = eventPlayer.currentNode
        toNode = eventPlayer.newNode
        drawPathSegment()
        eventPlayer.pathNodes.append(eventPlayer.newNode)
    eventPlayer.currentNode = eventPlayer.newNode

def resetDrawing():
    @Name "Reset Drawing"
    clearPath()
    eventPlayer.currentNode = START_NODE
    eventPlayer.pathNodes = []
    eventPlayer.gameState = GameState.IDLE

# ============================================
# RULES
# ============================================

rule "Initialize Game":
    @Event global
    currentPuzzleIndex = 0
    gridEffects = []
    pathEffects = []
    initPuzzle()

rule "Setup Player":
    @Event eachPlayer
    @Condition eventPlayer.hasSpawned()
    eventPlayer.startCamera(GRID_ORIGIN + vect(0, 15, -5), GRID_ORIGIN, 0)
    eventPlayer.disablePlayerCollision()
    eventPlayer.setMoveSpeed(5)
    eventPlayer.setInvisibility(Invis.ALL)
    eventPlayer.setPrimaryFireEnabled(false)
    eventPlayer.setSecondaryFireEnabled(false)
    eventPlayer.setAbility1Enabled(false)
    eventPlayer.setAbility2Enabled(false)
    eventPlayer.setUltEnabled(false)
    eventPlayer.gameState = GameState.IDLE
    eventPlayer.currentNode = START_NODE
    eventPlayer.pathNodes = []
    createEffect(getAllPlayers(), Effect.ORB, Color.AQUA, nodeToWorld(eventPlayer.currentNode.x, eventPlayer.currentNode.y), 0.25, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
    eventPlayer.cursorEffect = getLastCreatedEntity()

rule "Start Drawing":
    @Event eachPlayer
    @Condition eventPlayer.gameState == GameState.IDLE
    @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE)
    @Condition eventPlayer.currentNode == START_NODE
    eventPlayer.gameState = GameState.DRAWING
    eventPlayer.pathNodes = [eventPlayer.currentNode]
    smallMessage(eventPlayer, "Drawing started!")

rule "Move Up":
    @Event eachPlayer
    @Condition eventPlayer.gameState == GameState.DRAWING
    @Condition eventPlayer.getThrottle().z > 0.5
    @Condition eventPlayer.currentNode.x > 0
    eventPlayer.newNode = vect(eventPlayer.currentNode.x - 1, eventPlayer.currentNode.y, 0)
    checkNode1 = eventPlayer.currentNode
    checkNode2 = eventPlayer.newNode
    checkEdgeInPath()
    if not edgeFound:
        moveToNode()
    wait(0.15)

rule "Move Down":
    @Event eachPlayer
    @Condition eventPlayer.gameState == GameState.DRAWING
    @Condition eventPlayer.getThrottle().z < -0.5
    @Condition eventPlayer.currentNode.x < GRID_SIZE
    eventPlayer.newNode = vect(eventPlayer.currentNode.x + 1, eventPlayer.currentNode.y, 0)
    checkNode1 = eventPlayer.currentNode
    checkNode2 = eventPlayer.newNode
    checkEdgeInPath()
    if not edgeFound:
        moveToNode()
    wait(0.15)

rule "Move Left":
    @Event eachPlayer
    @Condition eventPlayer.gameState == GameState.DRAWING
    @Condition eventPlayer.getThrottle().x < -0.5
    @Condition eventPlayer.currentNode.y > 0
    eventPlayer.newNode = vect(eventPlayer.currentNode.x, eventPlayer.currentNode.y - 1, 0)
    checkNode1 = eventPlayer.currentNode
    checkNode2 = eventPlayer.newNode
    checkEdgeInPath()
    if not edgeFound:
        moveToNode()
    wait(0.15)

rule "Move Right":
    @Event eachPlayer
    @Condition eventPlayer.gameState == GameState.DRAWING
    @Condition eventPlayer.getThrottle().x > 0.5
    @Condition eventPlayer.currentNode.y < GRID_SIZE
    eventPlayer.newNode = vect(eventPlayer.currentNode.x, eventPlayer.currentNode.y + 1, 0)
    checkNode1 = eventPlayer.currentNode
    checkNode2 = eventPlayer.newNode
    checkEdgeInPath()
    if not edgeFound:
        moveToNode()
    wait(0.15)

rule "Finish Drawing":
    @Event eachPlayer
    @Condition eventPlayer.gameState == GameState.DRAWING
    @Condition eventPlayer.currentNode == END_NODE
    eventPlayer.gameState = GameState.VALIDATING
    validatePuzzle()

rule "Cancel Drawing":
    @Event eachPlayer
    @Condition eventPlayer.gameState == GameState.DRAWING
    @Condition eventPlayer.isHoldingButton(Button.SECONDARY_FIRE)
    resetDrawing()

rule "Next Puzzle After Success":
    @Event eachPlayer
    @Condition eventPlayer.gameState == GameState.SUCCESS
    @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE)
    wait(0.5)
    currentPuzzleIndex += 1
    clearGrid()
    clearPath()
    initPuzzle()

rule "Retry After Fail":
    @Event eachPlayer
    @Condition eventPlayer.gameState == GameState.FAIL
    @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE)
    wait(0.5)
    resetDrawing()
