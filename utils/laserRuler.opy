#!disableInspector

settings {
    "main": {
        "description": "互动键: 创建测量点\n发送你好: 清除所有激光\n蹲+互动键: 切换距离信息显示\n互动键+右键: 删除上一条激光",
        "modeName": "Laser Ruler"
    },
    "gamemodes": {
        "skirmish": {
            "enabledMaps": [
                "midtown",
            ]
        },
        "general": {
            "heroLimit": "off",
            "respawnTime%": 30
        }
    }
}

#=============================================================================
#  Configurable Parameters
#=============================================================================
macro DRAW_POINTS = true
macro POINT_A_COLOR = Color.RED
macro POINT_B_COLOR = Color.SKY_BLUE
macro POINT_RADIUS = 0.1
macro BEAM_TYPE = Beam.TORBJORN_TURRET_SIGHT
macro BEAM_COLOR = Color.SKY_BLUE
macro TEXT_SIZE = 1.3
#=============================================================================

#Player variables

playervar rulerEffects
playervar rulerLineCount
playervar isPlacingB
playervar tempPoint
playervar pointA
playervar pointB
playervar lineDist
playervar midpoint
playervar lastEffectIdx
playervar i
playervar showDistText
playervar rulerMidpoints
playervar rulerDistances

# Custom functions
macro msg(text):
    smallMessage(eventPlayer, " {0}".format(text))

macro play(effect, color):
    playEffect(eventPlayer, effect, color, eventPlayer, 50)

macro drawPoint(pos, color):
    if DRAW_POINTS:
        createEffect(eventPlayer, Effect.SPHERE, color, pos, POINT_RADIUS, EffectReeval.VISIBILITY)
        eventPlayer.rulerEffects.append(getLastCreatedEntity())


#Activated extensions

#!extension beamEffects


rule "Ruler - Initialize":
    @Event eachPlayer

    eventPlayer.rulerEffects = []
    eventPlayer.rulerLineCount = 0
    eventPlayer.isPlacingB = false
    eventPlayer.showDistText = true
    eventPlayer.rulerMidpoints = []
    eventPlayer.rulerDistances = []


rule "Ruler - Place Point (F: Interact Button)":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    # @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == true

    eventPlayer.tempPoint = raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 500, getAllPlayers(), eventPlayer, true).getHitPosition()
    if not eventPlayer.isPlacingB:
        #Placing A point
        eventPlayer.pointA = eventPlayer.tempPoint
        eventPlayer.isPlacingB = true
        msg("A点已放置")
        play(DynamicEffect.BUFF_EXPLOSION_SOUND, Color.GREEN)
        #Create temporary A point marker
        drawPoint(eventPlayer.pointA, POINT_A_COLOR)
    else:
        #Placing B point - complete the measurement line
        eventPlayer.pointB = eventPlayer.tempPoint
        eventPlayer.isPlacingB = false
        eventPlayer.lineDist = distance(eventPlayer.pointA, eventPlayer.pointB)
        eventPlayer.midpoint = (eventPlayer.pointA + eventPlayer.pointB) / 2
        #Store line data for this measurement (separate arrays)
        eventPlayer.rulerMidpoints.append(eventPlayer.midpoint)
        eventPlayer.rulerDistances.append(eventPlayer.lineDist)
        #Create B point sphere
        drawPoint(eventPlayer.pointB, POINT_B_COLOR)
        #Create beam between points
        createBeam([eventPlayer], BEAM_TYPE, eventPlayer.pointA, eventPlayer.pointB, BEAM_COLOR, EffectReeval.VISIBILITY)
        eventPlayer.rulerEffects.append(getLastCreatedEntity())
        #Create distance text at midpoint - use VISIBILITY to freeze text content and position
        createInWorldText(eventPlayer if eventPlayer.showDistText else null, "{0}M".format(eventPlayer.lineDist), eventPlayer.midpoint, TEXT_SIZE, Clip.SURFACES, WorldTextReeval.VISIBILITY)
        eventPlayer.rulerEffects.append(getLastCreatedText())
        eventPlayer.rulerLineCount += 1
        msg("B点已放置")
        msg("激光 #{0}: {1} m".format(eventPlayer.rulerLineCount, eventPlayer.lineDist))
        play(DynamicEffect.BUFF_IMPACT_SOUND, Color.AQUA)
    #Debounce
    wait(0.3, Wait.ABORT_WHEN_FALSE)


rule "Ruler - Remove Last Line (F + Right Click)":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) == true

    if len(eventPlayer.rulerEffects) == 0:
        msg("没有可删除的激光线")
        play(DynamicEffect.DEBUFF_IMPACT_SOUND, Color.RED)
    elif eventPlayer.isPlacingB:
        #Only temp A marker exists (incomplete line) - remove 1 effect
        destroyEffect(eventPlayer.rulerEffects.last())
        del eventPlayer.rulerEffects[len(eventPlayer.rulerEffects) - 1]
        eventPlayer.isPlacingB = false
        msg("已取消A点")
        play(DynamicEffect.RING_EXPLOSION_SOUND, Color.ORANGE)
    else:
        #Complete line - remove 4 effects (sphereA, sphereB, beam, text)
        eventPlayer.lastEffectIdx = len(eventPlayer.rulerEffects)
        #Destroy text
        destroyInWorldText(eventPlayer.rulerEffects[eventPlayer.lastEffectIdx - 1])
        #Destroy beam
        destroyEffect(eventPlayer.rulerEffects[eventPlayer.lastEffectIdx - 2])
        #Destroy sphere B
        destroyEffect(eventPlayer.rulerEffects[eventPlayer.lastEffectIdx - 3])
        #Destroy sphere A
        destroyEffect(eventPlayer.rulerEffects[eventPlayer.lastEffectIdx - 4])
        #Remove 4 elements from array
        eventPlayer.rulerEffects = eventPlayer.rulerEffects.slice(0, eventPlayer.lastEffectIdx - 4)
        #Remove line data
        eventPlayer.rulerMidpoints = eventPlayer.rulerMidpoints.slice(0, len(eventPlayer.rulerMidpoints) - 1)
        eventPlayer.rulerDistances = eventPlayer.rulerDistances.slice(0, len(eventPlayer.rulerDistances) - 1)
        eventPlayer.rulerLineCount -= 1
        msg("已删除激光线，剩余: {0}".format(eventPlayer.rulerLineCount))
        play(DynamicEffect.RING_EXPLOSION_SOUND, Color.ORANGE)
    #Debounce
    wait(0.3, Wait.ABORT_WHEN_FALSE)


rule "Ruler - Clear All (Hello)":
    @Event eachPlayer
    @Condition eventPlayer.isCommunicating(Comms.HELLO) == true

    if len(eventPlayer.rulerEffects) != 0:
        #Destroy all effects
        eventPlayer.i = 0
        while eventPlayer.i < len(eventPlayer.rulerEffects):
            #Every 4th element (index 3, 7, 11...) is text, others are effects
            if (eventPlayer.i + 1) % 4 == 0 and eventPlayer.rulerLineCount > 0:
                destroyInWorldText(eventPlayer.rulerEffects[eventPlayer.i])
            else:
                destroyEffect(eventPlayer.rulerEffects[eventPlayer.i])
            eventPlayer.i += 1
            wait()
        eventPlayer.rulerEffects = []
        eventPlayer.rulerMidpoints = []
        eventPlayer.rulerDistances = []
        eventPlayer.rulerLineCount = 0
        eventPlayer.isPlacingB = false
        msg("已清除所有激光线")


rule "Ruler - Toggle Distance Text (Crouch + Interact)":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.CROUCH) == true
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true

    eventPlayer.showDistText = not eventPlayer.showDistText
    #Recreate all text effects with new visibility
    if eventPlayer.rulerLineCount > 0:
        eventPlayer.i = 0
        while eventPlayer.i < eventPlayer.rulerLineCount:
            #Destroy old text (index 3, 7, 11... in rulerEffects)
            destroyInWorldText(eventPlayer.rulerEffects[eventPlayer.i * 4 + 3])
            #Create new text with updated visibility
            createInWorldText(eventPlayer if eventPlayer.showDistText else null, "{0}M".format(eventPlayer.rulerDistances[eventPlayer.i]), eventPlayer.rulerMidpoints[eventPlayer.i], TEXT_SIZE, Clip.SURFACES, WorldTextReeval.VISIBILITY)
            eventPlayer.rulerEffects[eventPlayer.i * 4 + 3] = getLastCreatedText()
            eventPlayer.i += 1
            wait()
    if eventPlayer.showDistText:
        msg("距离标注: 显示")
    else:
        msg("距离标注: 隐藏")
    # play(DynamicEffect.BUFF_IMPACT_SOUND, Color.YELLOW)
    #Debounce
    wait(0.5, Wait.ABORT_WHEN_FALSE)


rule "Ruler - HUD Instructions":
    @Event eachPlayer

    hudSubtext(eventPlayer, "激光数量: {0}".format(eventPlayer.rulerLineCount), HudPosition.LEFT, 0, Color.AQUA, HudReeval.VISIBILITY_AND_STRING)
