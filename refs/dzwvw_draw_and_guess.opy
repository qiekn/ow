settings {
    "main": {
        "description": "你画我猜 / 创作者：kaeku / 翻译者：Zesty / 屏幕比例：16:9/ 最新版本：DZWVW /21.5.25"
    },
    "lobby": {
        "enableMatchVoiceChat": true
    },
    "gamemodes": {
        "ffa": {
            "enabledMaps": [
                "workshopChamber"
            ]
        },
        "general": {
            "gamemodeStartTrigger": "immediately"
        }
    },
    "heroes": {
        "allTeams": {
            "brigitte": {
                "enableMelee": false
            },
            "dva": {
                "spawnWithoutMech": true
            },
            "wreckingBall": {
                "enableAbility3": false
            },
            "disabledHeroes": [
                "freja",
                "hazard",
                "illari",
                "junkerQueen",
                "juno",
                "kiriko",
                "lifeweaver",
                "mauga",
                "ramattra",
                "sojourn",
                "venture"
            ]
        }
    }
}

#Activated extensions

#!extension buffStatusEffects
#!extension energyExplosionEffects
#!extension playMoreEffects


#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict


def Sub5():
    @Name "inspector value pasted / global var init"
    
    A = null
    B = [vect(-13.842, 13.128, 20), vect(-17.713, 13.138, 20), vect(-15.799, 14.92, 20), vect(-15.799, 11.376, 20), vect(-15.799, 16.68, 20), vect(-14.3, 10, 20), vect(-15.8, 10, 20), vect(-17.3, 10, 20), vect(-14.3, 8.5, 20), vect(-15.8, 8.5, 20), vect(-17.3, 8.5, 20), vect(-14.3, 7, 20), vect(-15.8, 7, 20), vect(-17.3, 7, 20), vect(-14.3, 5.5, 20), vect(-15.8, 5.5, 20), vect(-17.3, 5.5, 20)]
    C = vect(-15.7, 13, 19.9)
    D = [Color.WHITE, Color.BLACK, Color.WHITE, Color.RED, Color.ORANGE, Color.YELLOW, Color.GREEN, Color.AQUA, Color.BLUE, Color.VIOLET, Color.PURPLE, Color.GRAY]
    F = vect(0, 3, 20)
    G = "qwertyuiopasdfghjklzxcvbnm"
    M = ""
    N = true
    O = null
    P = null
    Q = false
    T = [30, 120]
    V = 120
    W = 1
    X = 5
    Y = false
    Z = true
    AB = ["Tdgd", "로스냥냥이", "LEGENO", "킹왕짱못봄", "똒또꼮똑", "byNan1021", "Doljinchoong"]
    AC = [null, null, null, null, null, null, null, null, null]
    AD = [vect(-141.021, -79.497, 0), vect(-170.821, -79.409, 0)]
    AO = [2, 43, 103, 139, 158, 168, 172, 174]
    H = [vect(62.034, 40.243, 0), vect(50.455, 39.798, 0), vect(37.535, 40.243, 0), vect(25.356, 39.65, 0), vect(12.881, 40.54, 0), vect(0.851, 40.095, 0), vect(-11.766, 40.688, 0), vect(-24.093, 40.391, 0), vect(-35.975, 40.243, 0), vect(-47.856, 39.65, 0), vect(59.513, 52.273, 0), vect(46.445, 51.68, 0), vect(35.008, 51.383, 0), vect(22.236, 51.531, 0), vect(10.063, 51.828, 0), vect(-2.263, 51.68, 0), vect(-15.331, 51.383, 0), vect(-26.62, 51.235, 0), vect(-39.391, 50.938, 0), vect(56.838, 63.111, 0), vect(44.808, 62.814, 0), vect(32.042, 62.814, 0), vect(19.863, 62.221, 0), vect(7.685, 62.963, 0), vect(-5.087, 62.963, 0), vect(-16.968, 63.111, 0), vect(-60.623, 40.095, 0), vect(-54.24, 52.273, 0)]


def Sub6():
    @Name "banned words"
    
    AE = []
    AE.append("禁止使用的词")


def Sub7():
    @Name "unwelcomed words"
    
    AF = []
    AF.append("不受欢迎的话")


rule "create text / workshop settings":
    disableInspector()
    disableGamemodeCompletion()
    disableAnnouncer()
    disableMusic()
    Sub5()
    Sub6()
    Sub7()
    N = 0
    O = []
    Q = createWorkshopSettingBool("设置", "第一个正确答案即结束本轮。(开/关)", false, 2)
    R = 0
    T = [createWorkshopSettingInt("设置", "选词时长（针对选词人）", 30, 20, 60, 10), createWorkshopSettingInt("设置", "猜画时间限制（以秒为单位）", 120, 60, 300, 11)]
    U = 0
    Z = createWorkshopSettingBool("设置", "选词人也将成为作画人。（开/关）", false, 1)
    X = createWorkshopSettingInt("设置", "每个单词的最长字符数", 10, 3, 20, 12)
    AA = createWorkshopSettingEnum("设置", "选词人或作画人应该如何选择？（按某种顺序）", 0, ["按编号", "上一回合中猜中的玩家随机选出", "上一轮第一位猜中的玩家", "完全随机"])
    AC = []
    AH = createWorkshopSettingBool("设置", "回合（开/关）", true, -2)
    AI = createWorkshopSettingInt("设置", "回合数", 20, 10, 50, -1)
    AJ = 1
    AL = createWorkshopSettingEnum("设置", "通过什么方式发出答案…", 0, ["聊天 + 键盘", "仅屏幕键盘", "仅聊天"])
    AS = createWorkshopSettingBool("设置", "打乱选词人和作画人的顺序（开/关）", true, 4)
    setMatchTime(5)
    waitUntil(isGameInProgress() and AC, 99999)
    V = T[0]
    P = AC[0]
    P.T = true
    P.AI = true
    setMatchTime(V)
    for AQ in range(4):
        createBeam(AC, Beam.GOOD, vect(-13 if AQ < 2 else 13, 15 + (-8 if AQ < 2 else 3.9), 19.9), vect(13 if AQ % 2 else -13, 15 + (-8 if AQ % 2 else 3.9), 19.9), Color.GREEN, EffectReeval.VISIBILITY)
    for AQ in range(6, len(B)):
        createInWorldText([player for player in A if getMatchTime()], "■", B[AQ] + Vector.DOWN * 1.1, 5, Clip.NONE, WorldTextReeval.VISIBILITY, D[AQ - 5])
    AQ = false
    createInWorldText(A, "□", B[5] + Vector.DOWN * 1.1, 5, Clip.NONE, WorldTextReeval.VISIBILITY_AND_COLOR, false if A.G or not getMatchTime() else Color.WHITE)
    createInWorldText(A, iconString(Icon.TRASHCAN), B[5] + Vector.DOWN * 0.9, 2.5, Clip.NONE, WorldTextReeval.VISIBILITY_AND_COLOR, Color.WHITE if A.G and getMatchTime() else false)
    createEffect([i for i in localPlayer if not localPlayer.isHoldingButton(Button.ABILITY_1) and localPlayer.S and (localPlayer.G or localPlayer.isHoldingButton(Button.SECONDARY_FIRE))], Effect.GOOD_AURA, Color.WHITE, localPlayer.A - vect(0, 0, 0.1), localPlayer.M, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
    createInWorldText([i for i in localPlayer if localPlayer.isHoldingButton(Button.ABILITY_1) and localPlayer.S and (localPlayer.G or localPlayer.isHoldingButton(Button.SECONDARY_FIRE))], iconString(Icon.RECYCLE), localPlayer.A - vect(0, 1.5, 0.1), 4, Clip.NONE, WorldTextReeval.VISIBILITY_AND_POSITION)
    createInWorldText([i for i in localPlayer if localPlayer.T], localPlayer.O, vect(0, 5.7, 20), 2.5, Clip.NONE, WorldTextReeval.VISIBILITY_AND_STRING, Color.BLUE)
    createInWorldText([i for i in localPlayer if localPlayer.T], "", vect(0, 3, 20), 3, Clip.NONE, WorldTextReeval.VISIBILITY_AND_STRING, Color.WHITE, SpecVisibility.NEVER)
    if not AL:
        hudSubheader(AC, ("   如果有人在聊天里回答正确，\n   就手动点击下面列表的玩家。" if any([i == localPlayer for i in [A, P]]) else "注意，你也可以使用游戏\n    聊天来输入正确单词。") if N else M, HudPosition.LEFT, 4, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    elif AL == 2:
        createInWorldText(AC, ("{0}！在聊天框说出正确答案就需要在左边列表中点选玩家！".format(localPlayer) if any([i == localPlayer for i in [A, P]]) else "使用游戏聊天功能猜词！") if N else M, vect(0, 5, 20), 2.5, Clip.NONE, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText([player for player in A if getMatchTime()], "◀{0}                  {1}▶".format(inputBindingString(Button.ULTIMATE), inputBindingString(Button.ABILITY_2)), vect(-15.8, 12.1, 20), 2, Clip.NONE, WorldTextReeval.VISIBILITY_AND_STRING, Color.BLUE)
    createInWorldText([player for player in A if getMatchTime()], "▲\r\n{0}\r\n\r\n\r\n{1}\r\n▼".format(inputBindingString(Button.RELOAD), inputBindingString(Button.MELEE)), vect(-15.8, 10.9, 20), 2, Clip.NONE, WorldTextReeval.VISIBILITY_AND_STRING, Color.BLUE)
    createInWorldText([player for player in P if not N], "请输入要画的内容！（最多输入{0}个字符）".format(X), vect(0, 7, 20), 2, Clip.NONE, WorldTextReeval.VISIBILITY, Color.BLUE)
    createInWorldText([player for player in A if getMatchTime()], "跳过", vect(-15.7, 15.5, 20), 3, Clip.NONE, WorldTextReeval.VISIBILITY)
    createInWorldText(localPlayer, " 灵敏度\r\n ◀                 ▶" if localPlayer.AI else M, vect(-15.7, 17, 20), 2, Clip.NONE, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(localPlayer, "{0}%".format(localPlayer.AF) if localPlayer.AI else M, vect(-15.7, 16.9, 20), 2, Clip.NONE, WorldTextReeval.VISIBILITY_AND_STRING)
    createProgressBarInWorldText([player for player in AC if getMatchTime() and A], ((getNumberOfEntityIds() - 6) / 250) * 100, null, vect(0, 18.45, 20), 1.2, Clip.NONE, [Color.GREEN, Color.RED][getNumberOfEntityIds() > 200], Color.WHITE, ProgressWorldTextReeval.VISIBILITY_VALUES_AND_COLOR)
    createInWorldText([player for player in AC if getMatchTime() and A.AI], "效果限制 {0}/250".format(getNumberOfEntityIds() - 6), vect(-9.2, 18.8, 20), 1.8, Clip.NONE, WorldTextReeval.VISIBILITY_AND_STRING)
    if AH:
        createInWorldText(AC, "回合 {0}/{1}".format(AJ, AI), vect(-15.7, 18.8, 20), 2, Clip.NONE, WorldTextReeval.VISIBILITY_AND_STRING, Color.GREEN)
    createInWorldText([i for i in localPlayer if localPlayer.AI], "▶", updateEveryFrame(vect(-0.27, 8.75, 20) + 0.1 * (vect(localPlayer.getHorizontalFacingAngle(), -1 * localPlayer.getVerticalFacingAngle(), 0))), 2.5, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, localPlayer.D)
    progressBarHud([player for player in AC if getMatchTime()], 100 * (getMatchTime() / V), "{0}{1}".format(A if N else P, ("! 画出 [{0}]！ ".format(R) if localPlayer.S else " 目前正在作画（单词是：{0}）".format(R) if localPlayer == P else ": 这是什么？") if N else " 正在决定要画什么。 "), HudPosition.TOP, 1, [Color.RED, Color.ORANGE, Color.GREEN][floor(getMatchTime() / V * 3)], Color.GREEN)
    hudSubheader([i for i in hostPlayer if AB], "{0}+{1}：从封禁玩家中删除[{2}]".format(inputBindingString(Button.CROUCH), inputBindingString(Button.ULTIMATE), AB.last()), HudPosition.LEFT, 1, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    hudText(AC, (" 小提示：{0} ".format(S) if getMatchTime() else "单词是：{0} ".format(R)) if N else M, " \r\n\r\n", null, HudPosition.LEFT, 2, Color.BLUE, Color.WHITE, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    hudSubheader(AC.exclude(hostPlayer), " ", HudPosition.LEFT, 3.1, Color.WHITE, HudReeval.VISIBILITY)
    hudSubheader(hostPlayer, "   在玩家列表中按下\r\n   {0}就可以封禁玩家。".format(inputBindingString(Button.SECONDARY_FIRE)), HudPosition.LEFT, 3.5, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    hudSubtext(AC, "由 kaeku 制作。代码：DZWVW", HudPosition.LEFT, 0.4, Color.WHITE, HudReeval.VISIBILITY)
    wait(0)
    pauseMatchTime()
    waitUntil(len(AC) > 1, 99999)
    unpauseMatchTime()


rule "init player":
    @Event playerJoined
    
    eventPlayer.disableGamemodeHud()
    if any([strContains("{0}".format(eventPlayer), player) for player in AE]) or "{0}".format(eventPlayer) in AB:
        if eventPlayer == hostPlayer:
            eventPlayer.removeFromGame()
        else:
            eventPlayer.disableTextChat()
            eventPlayer.disableVoiceChat(true, true, true)
            eventPlayer.disableScoreboard()
            eventPlayer.setAllowedHeroes(Hero.REAPER)
            eventPlayer.AP = true
            waitUntil(eventPlayer.hasSpawned(), 99999)
            hudText(eventPlayer, " 你被封禁了，无法参加游戏。 ", "\r\n\r\n", null, HudPosition.TOP, 0, Color.RED, Color.WHITE, Color.WHITE, HudReeval.NONE)
            eventPlayer.M = getLastCreatedText()
            eventPlayer.setGravity(0)
            eventPlayer.teleport(vect(0, 200, 0))
            smallMessage(getAllPlayers(), "{0} 已被封禁，无法参与游戏。".format(eventPlayer))
            eventPlayer.startFacing(Vector.UP, 10000, Relativity.TO_WORLD, FacingReeval.NONE)
            while eventPlayer.AP:
                eventPlayer.forceButtonPress(Button.ABILITY_2)
                wait()
            eventPlayer.forceButtonPress(Button.SECONDARY_FIRE)
            destroyHudText(eventPlayer.M)
            eventPlayer.setGravity(100)
            eventPlayer.enableTextChat()
            eventPlayer.enableVoiceChat()
            eventPlayer.stopFacing()
            eventPlayer.enableScoreboard()
            loop()
    else:
        waitUntil(eventPlayer.hasSpawned(), 99999)
        AC.append(eventPlayer)
        eventPlayer.startCamera(vect(0, 10, 5), vect(0, 10, 20))
        eventPlayer.disallowButton(Button.ABILITY_2)
        eventPlayer.disallowButton(Button.PRIMARY_FIRE)
        eventPlayer.disallowButton(Button.SECONDARY_FIRE)
        eventPlayer.disallowButton(Button.ABILITY_1)
        eventPlayer.disallowButton(Button.ULTIMATE)
        eventPlayer.disableHeroHud()
        eventPlayer.setDamageReceived(0)
        eventPlayer.J = vect(0, 0, 0)
        eventPlayer.M = 0.8
        eventPlayer.O = M
        eventPlayer.teleport(vect((1 + floor(eventPlayer.getSlot() / 2)) * (2 if eventPlayer.getSlot() % 2 else -2), 0, 19))
        eventPlayer.D = Color.WHITE
        createInWorldText(AC, "{0}{1} {2}".format(M if AA else "{0}. ".format(1 + AC.index(eventPlayer)), eventPlayer, "{0} {1}{2}".format("({0}分)".format(eventPlayer.getScore()) if AH else M, "正在作画" if eventPlayer == A else "（选词人）" if eventPlayer == P else "猜中单词" if eventPlayer.AM else "正确！{0}".format(inputBindingString(Button.PRIMARY_FIRE)) if AL != 1 and N and getMatchTime() and any([i == localPlayer for i in [A, P]]) and localPlayer.AN == eventPlayer.getSlot() else M, "|{0} 封禁".format(inputBindingString(Button.SECONDARY_FIRE)) if eventPlayer != hostPlayer and localPlayer == hostPlayer and localPlayer.AN == eventPlayer.getSlot() else M)), vect(15.8, 15 - 0.5 * eventPlayer.getSlot(), 20), 1, Clip.NONE, WorldTextReeval.VISIBILITY_STRING_AND_COLOR, Color.BLUE if eventPlayer == A else Color.GREEN if eventPlayer == P else Color.YELLOW if eventPlayer.AM or AL != 1 and getMatchTime() and any([i == localPlayer for i in [A, P]]) and localPlayer.AN == eventPlayer.getSlot() else Color.WHITE)
        createInWorldText(AC, "{0}: {1}？".format(eventPlayer, eventPlayer.AE) if eventPlayer.R > getTotalTimeElapsed() else M, eventPlayer.getEyePosition() + (vect(0, 0.5 + 0.1 * (sin(getTotalTimeElapsed() * 10)), 0)), 2, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_STRING, Color.GREEN)
        if eventPlayer == hostPlayer or AL < 2 and N:
            if AL == 2:
                goto lbl_0
            eventPlayer.T = true
            wait()
            lbl_0:
            eventPlayer.AI = true
        AC.startForcingOutlineFor(AC, false, Color.WHITE)
        eventPlayer.startScalingSize(1.5)
        eventPlayer.startTransformingThrottle(1, 0.01, Vector.FORWARD)
        eventPlayer.AF = 100
        eventPlayer.setJumpVerticalSpeed(150)
        eventPlayer.setHealth(eventPlayer.getMaxHealth())
        eventPlayer.AJ = 0.6
        eventPlayer.setAimSpeed(150)


rule "init drawer":
    @Event eachPlayer
    @Condition eventPlayer.S != eventPlayer.X
    
    eventPlayer.X = not eventPlayer.X
    if eventPlayer.X:
        eventPlayer.A = vect(0, 0, 0)
        chaseAtRate(eventPlayer.A, vect(0, 10, 19.9) + 0.1 * (vect(eventPlayer.getHorizontalFacingAngle(), -1 * eventPlayer.getVerticalFacingAngle(), 0)), 10000)
        eventPlayer.B = []
        eventPlayer.C = 0.2
        eventPlayer.D = Color.BLACK
        eventPlayer.AN = -1
        Sub0()
    else:
        destroyEffect(eventPlayer.K)
        for eventPlayer.F in range(len(eventPlayer.B)):
            destroyEffect(eventPlayer.B[eventPlayer.F][2])
        eventPlayer.B = []
        eventPlayer.G = false
        eventPlayer.I = false
        destroyEffect(eventPlayer.AK)
        stopChasingVariable(eventPlayer.A)
    eventPlayer.setMeleeEnabled(not eventPlayer.X)


rule "point":
    @Event eachPlayer
    @Condition eventPlayer.S == true
    @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == true
    @Condition abs(eventPlayer.A.x) < 13
    @Condition abs(12.95 - eventPlayer.A.y) < 5.95
    @Condition getNumberOfEntityIds() < 256
    @Condition eventPlayer.H == true
    @Condition eventPlayer.G == false
    @Condition getMatchTime() == true
    
    eventPlayer.AD = true
    if eventPlayer.H == 4 or (not (eventPlayer.AL or eventPlayer.isHoldingButton(Button.ABILITY_1))):
        if distance(eventPlayer.A, eventPlayer.J) > eventPlayer.C:
            if eventPlayer.H == 1:
                createEffect(AC, Effect.SPHERE, eventPlayer.D, eventPlayer.A, eventPlayer.C, EffectReeval.VISIBILITY)
            elif eventPlayer.H == 2:
                createEffect(AC, Effect.CLOUD, eventPlayer.D, eventPlayer.A, eventPlayer.C, EffectReeval.VISIBILITY)
            elif eventPlayer.H == 3:
                createEffect(AC, Effect.GOOD_AURA, eventPlayer.D, eventPlayer.A, eventPlayer.C, EffectReeval.VISIBILITY)
            elif eventPlayer.H == 4:
                createEffect(AC, Effect.ORB, eventPlayer.D, eventPlayer.A, 1, EffectReeval.VISIBILITY)
            eventPlayer.B.append([[eventPlayer.A, eventPlayer.C, getLastCreatedEntity()]])
            eventPlayer.J = eventPlayer.A
    wait()
    if ruleCondition:
        loop()
    eventPlayer.AD = false
    if not eventPlayer.isHoldingButton(Button.ABILITY_1):
        eventPlayer.J = vect(0, 0, 0)


rule "line":
    @Event eachPlayer
    @Condition (eventPlayer.S and getNumberOfEntityIds() <= 256 and getMatchTime() and eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) and not eventPlayer.H and abs(eventPlayer.A.x) < 13 and abs(12.95 - eventPlayer.A.y) < 5.95) != (eventPlayer.I == true)
    @Condition eventPlayer.G == false
    
    eventPlayer.I = not eventPlayer.I
    playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, vect(0, 10, 0), 10)
    if not eventPlayer.I and distance(eventPlayer.A, eventPlayer.J) > 0.1:
        Sub4()
    eventPlayer.J = eventPlayer.A if eventPlayer.I else vect(0, 0, 0)


rule "curve":
    @Event eachPlayer
    @Condition getNumberOfEntityIds() < 256
    @Condition eventPlayer.I == true
    @Condition distance(eventPlayer.A, eventPlayer.J) > eventPlayer.AJ
    @Condition eventPlayer.isHoldingButton(Button.ABILITY_1) == false
    
    Sub4()
    eventPlayer.J = eventPlayer.A
    wait()
    if ruleCondition:
        loop()


rule "drawing by shift":
    @Event eachPlayer
    @Condition eventPlayer.X == true
    @Condition eventPlayer.H != 4
    @Condition (((not (eventPlayer.H and eventPlayer.H != 2 and eventPlayer.J and (abs(((eventPlayer.A + eventPlayer.J).x) / 2) > 13 - distance(eventPlayer.A, eventPlayer.J) / 2 or abs(12.95 - (((eventPlayer.A + eventPlayer.J).y) / 2)) > 5.95 - distance(eventPlayer.A, eventPlayer.J) / 2))) and eventPlayer.isHoldingButton(Button.ABILITY_1)) and (eventPlayer.I or eventPlayer.AD)) != eventPlayer.AL
    
    eventPlayer.AL = not eventPlayer.AL
    if eventPlayer.AL:
        eventPlayer.J = eventPlayer.A
        if eventPlayer.H == 1:
            createEffect(AC, Effect.SPHERE, eventPlayer.D, (eventPlayer.A + evalOnce(eventPlayer.J)) / 2, distance(eventPlayer.A, evalOnce(eventPlayer.J)) / 2, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
        elif eventPlayer.H == 2:
            createEffect(AC, Effect.CLOUD, eventPlayer.D, (eventPlayer.A + evalOnce(eventPlayer.J)) / 2, distance(eventPlayer.A, evalOnce(eventPlayer.J)) / 2, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
        elif eventPlayer.H == 3:
            createEffect(AC, Effect.GOOD_AURA, eventPlayer.D, (eventPlayer.A + evalOnce(eventPlayer.J)) / 2, distance(eventPlayer.A, evalOnce(eventPlayer.J)) / 2, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
        elif eventPlayer.D == Color.BLACK:
            createBeam(AC, Beam.GRAPPLE, evalOnce(eventPlayer.J), eventPlayer.A, Color.WHITE, EffectReeval.POSITION_AND_RADIUS)
        else:
            createBeam(AC, Beam.GOOD, evalOnce(eventPlayer.J), eventPlayer.A, eventPlayer.D, EffectReeval.POSITION_AND_RADIUS)
        eventPlayer.AK = getLastCreatedEntity()
    else:
        destroyEffect(eventPlayer.AK)
        if eventPlayer.J:
            if eventPlayer.H:
                if eventPlayer.H == 1:
                    createEffect(AC, Effect.SPHERE, eventPlayer.D, (eventPlayer.A + eventPlayer.J) / 2, distance(eventPlayer.A, eventPlayer.J) / 2, EffectReeval.VISIBILITY)
                elif eventPlayer.H == 2:
                    createEffect(AC, Effect.CLOUD, eventPlayer.D, (eventPlayer.A + eventPlayer.J) / 2, distance(eventPlayer.A, eventPlayer.J) / 2, EffectReeval.VISIBILITY)
                elif eventPlayer.H == 3:
                    createEffect(AC, Effect.GOOD_AURA, eventPlayer.D, (eventPlayer.A + eventPlayer.J) / 2, distance(eventPlayer.A, eventPlayer.J) / 2, EffectReeval.VISIBILITY)
                elif eventPlayer.H == 4:
                    createEffect(AC, Effect.ORB, eventPlayer.D, (eventPlayer.A + eventPlayer.J) / 2, distance(eventPlayer.A, eventPlayer.J) / 2, EffectReeval.VISIBILITY)
                eventPlayer.B.append([[(eventPlayer.A + eventPlayer.J) / 2, distance(eventPlayer.A, eventPlayer.J) / 2, getLastCreatedEntity()]])
                playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, vect(0, 10, 0), 10)
            elif eventPlayer.isHoldingButton(Button.PRIMARY_FIRE):
                Sub4()
        eventPlayer.J = vect(0, 0, 0)
    wait(0)
    if ruleCondition:
        loop()


rule "change effects":
    @Event eachPlayer
    @Condition eventPlayer.S == true
    @Condition any([eventPlayer.isHoldingButton(i) for i in [Button.PRIMARY_FIRE, Button.ABILITY_2, Button.ULTIMATE, Button.RELOAD, Button.MELEE]]) == true
    @Condition getMatchTime() == true
    
    eventPlayer.E = B.index([player for player in B if distance(player, eventPlayer.A) < 0.5])
    if eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) and eventPlayer.E < 0:
        return
    if eventPlayer.isHoldingButton(Button.ULTIMATE) or eventPlayer.isHoldingButton(Button.ABILITY_2) or abs(eventPlayer.E - 0.5) == 0.5:
        if eventPlayer.G:
            eventPlayer.D = eventPlayer.L
            eventPlayer.G = false
        eventPlayer.H = (eventPlayer.H + (1 if eventPlayer.E > 0 or eventPlayer.isHoldingButton(Button.ABILITY_2) else 4)) % 5
        Sub0()
    elif eventPlayer.isHoldingButton(Button.RELOAD) or eventPlayer.isHoldingButton(Button.MELEE) or abs(eventPlayer.E - 2.5) == 0.5:
        if eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) or eventPlayer.G:
            eventPlayer.M = max(min(eventPlayer.M + (0.1 if eventPlayer.isHoldingButton(Button.RELOAD) or eventPlayer.E == 2 else -0.1), 1.3), 0.2)
        elif eventPlayer.H:
            eventPlayer.C = max(min(eventPlayer.C + (0.1 if eventPlayer.isHoldingButton(Button.RELOAD) or eventPlayer.E == 2 else -0.1), 1), 0.1)
        else:
            eventPlayer.AJ = max(min(eventPlayer.AJ + (0.2 if eventPlayer.isHoldingButton(Button.RELOAD) or eventPlayer.E == 2 else -0.2), 2), 0.2)
    elif eventPlayer.E == 4:
        setMatchTime(0)
        smallMessage(getAllPlayers(), "已跳过")
    else:
        if eventPlayer.G:
            goto lbl_0
        eventPlayer.L = eventPlayer.D
        lbl_0:
        eventPlayer.D = D[eventPlayer.E - 5]
        if eventPlayer.E == 5:
            if eventPlayer.G:
                for eventPlayer.F in range(len(eventPlayer.B)):
                    destroyEffect(eventPlayer.B[eventPlayer.F][2])
                eventPlayer.D = eventPlayer.L
                eventPlayer.G = false
                eventPlayer.B = []
                Sub0()
            else:
                destroyEffect(eventPlayer.K)
                eventPlayer.G = true
                createEffect(eventPlayer, Effect.GOOD_AURA, Color.WHITE, C - vect(0, 0, 0.1), eventPlayer.M)
                eventPlayer.K = getLastCreatedEntity()
        else:
            if eventPlayer.G:
                eventPlayer.G = false
            Sub0()
    playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, vect(0, 10, 0), 10)
    if eventPlayer.W:
        goto lbl_1
    wait(0.4, Wait.ABORT_WHEN_FALSE)
    eventPlayer.W = true
    lbl_1:
    wait(0.05)
    if ruleCondition:
        loop()
    eventPlayer.W = false


def Sub0():
    @Name "effect sub"
    
    destroyEffect(eventPlayer.K)
    if eventPlayer.H == 1:
        createEffect(eventPlayer, Effect.SPHERE, eventPlayer.D, C, eventPlayer.C)
    elif eventPlayer.H == 2:
        createEffect(eventPlayer, Effect.CLOUD, eventPlayer.D, C, eventPlayer.C)
    elif eventPlayer.H == 3:
        createEffect(eventPlayer, Effect.GOOD_AURA, eventPlayer.D, C, eventPlayer.C)
    elif eventPlayer.H == 4:
        createEffect(eventPlayer, Effect.ORB, eventPlayer.D, C, 1)
    elif eventPlayer.D == Color.BLACK:
        createBeam(eventPlayer, Beam.GRAPPLE, C - Vector.LEFT * eventPlayer.AJ / 2, C + Vector.LEFT * eventPlayer.AJ / 2, Color.WHITE, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
    else:
        createBeam(eventPlayer, Beam.GOOD, C - Vector.LEFT * eventPlayer.AJ / 2, C + Vector.LEFT * eventPlayer.AJ / 2, eventPlayer.D)
    eventPlayer.K = getLastCreatedEntity()


def Sub4():
    @Name "effect sub"
    
    if not eventPlayer.J:
        return
    if eventPlayer.D == Color.BLACK:
        createBeam(AC, Beam.GRAPPLE, eventPlayer.J, eventPlayer.A, Color.WHITE, EffectReeval.VISIBILITY)
    else:
        createBeam(AC, Beam.GOOD, eventPlayer.J, eventPlayer.A, eventPlayer.D, EffectReeval.VISIBILITY)
    eventPlayer.B.append([[eventPlayer.J, eventPlayer.A, getLastCreatedEntity(), directionTowards(eventPlayer.J, eventPlayer.A)]])


rule "effect max":
    @Condition getNumberOfEntityIds() == 256
    
    smallMessage(A, "您已达到最大效果数量。擦除一些东西来继续绘制。")
    playEffect(A, DynamicEffect.BUFF_IMPACT_SOUND, Color.WHITE, vect(0, 10, 0), 50)


rule "eraser":
    @Event eachPlayer
    @Condition eventPlayer.S == true
    @Condition (eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) and eventPlayer.G or eventPlayer.isHoldingButton(Button.SECONDARY_FIRE)) == true
    @Condition abs(eventPlayer.A.x) < 13
    @Condition abs(12.95 - eventPlayer.A.y) < 5.95
    @Condition eventPlayer.isHoldingButton(Button.ABILITY_1) == false
    @Condition getMatchTime() == true
    
    eventPlayer.E = [player for player in eventPlayer.B if ((distance(eventPlayer.A, (player if angleBetweenVectors(player[3], directionTowards(player, eventPlayer.A)) > 90 else player[1] if angleBetweenVectors(-1 * player[3], directionTowards(player[1], eventPlayer.A)) > 90 else player + player[3] * dotProduct(player[3], vectorTowards(player, eventPlayer.A))) if player[3] else player)) < (eventPlayer.M + (0 if player[3] else player[1])))]
    for eventPlayer.F in range(len(eventPlayer.E)):
        destroyEffect(eventPlayer.E[eventPlayer.F][2])
    eventPlayer.B.remove(eventPlayer.E)
    wait()
    if ruleCondition:
        loop()
    if not eventPlayer.B:
        playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, vect(0, 10, 0), 10)
        if eventPlayer.G:
            eventPlayer.D = eventPlayer.L
        eventPlayer.G = false
        Sub0()


rule "eraser2":
    @Event eachPlayer
    @Condition eventPlayer.S == true
    @Condition (eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) and eventPlayer.G or eventPlayer.isHoldingButton(Button.SECONDARY_FIRE)) == true
    @Condition eventPlayer.isHoldingButton(Button.ABILITY_1) == true
    @Condition getMatchTime() == true
    
    destroyEffect(eventPlayer.B.last()[2])
    del eventPlayer.B[len(eventPlayer.B) - 1]
    if eventPlayer.W:
        goto lbl_0
    playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, vect(0, 10, 0), 10)
    wait(0.4, Wait.ABORT_WHEN_FALSE)
    eventPlayer.W = true
    lbl_0:
    if eventPlayer.B:
        wait(0.05)
        if ruleCondition:
            loop()
    else:
        playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, vect(0, 10, 0), 10)
        if eventPlayer.G:
            eventPlayer.D = eventPlayer.L
        eventPlayer.G = false
        Sub0()
    eventPlayer.W = false


rule "click":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == true
    @Condition eventPlayer.T == true
    @Condition any([distance(vect(eventPlayer.getHorizontalFacingAngle(), eventPlayer.getVerticalFacingAngle(), 0), player) < 10 for player in H]) == true
    
    eventPlayer.N = H.index(sorted(H, lambda player: distance(player, vect(eventPlayer.getHorizontalFacingAngle(), eventPlayer.getVerticalFacingAngle(), 0)))[0])
    if eventPlayer.N == 26:
        eventPlayer.O = eventPlayer.O.substring(0, strLen(eventPlayer.O) - 1)
    elif eventPlayer.N == 27:
        Sub3()
    elif strLen(eventPlayer.O) < X:
        eventPlayer.O = "{0}{1}".format(eventPlayer.O, G.charAt(eventPlayer.N))
    playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, vect(0, 10, 0), 10)
    wait(0.1)
    if eventPlayer.P:
        goto lbl_0
    wait(0.3, Wait.ABORT_WHEN_FALSE)
    eventPlayer.P = true
    lbl_0:
    if ruleCondition:
        loop()
    eventPlayer.P = false


rule "erase":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) == true
    @Condition eventPlayer.T == true
    
    eventPlayer.O = eventPlayer.O.substring(0, strLen(eventPlayer.O) - 1)


rule "shift":
    @Event eachPlayer
    @Condition (eventPlayer.T and eventPlayer.isHoldingButton(Button.ABILITY_1)) != eventPlayer.AH
    
    eventPlayer.AH = not eventPlayer.AH
    eventPlayer.V = eventPlayer.AH


rule "hint":
    @Condition getMatchTime() < V / 2 ** W
    @Condition N == true
    @Condition W < 5
    @Condition getMatchTime() == true
    
    if W < AK:
        S = "{0}{1}".format(S.substring(0, 2 * (AK - W)), R.substring(AK - W, W))
    playEffect(getAllPlayers(), DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, vect(0, 10, 0), 50)
    W++


def Sub3():
    @Name "enter a word"
    
    if not eventPlayer.O:
        return
    if any([strContains(eventPlayer.O, player) for player in AE]):
        smallMessage(getAllPlayers(), "{0} 因为输入了不合适的单词而被踢出。 ".format(eventPlayer))
        AB.append("{0}".format(eventPlayer))
        wait(1)
        eventPlayer.removeFromGame()
    elif any([strContains(eventPlayer.O, player) for player in AF]):
        smallMessage(eventPlayer, "那个词并不合适。")
    elif N:
        if any([i == eventPlayer.O for i in ([R].concat(U if Y else []))]):
            eventPlayer.addToScore(5 - W if AH else 1)
            if not O:
                bigMessage(AC, "{0}：我猜中了！".format(eventPlayer))
                playEffect(getAllPlayers(), DynamicEffect.SOMBRA_EMP_EXPLOSION_EFFECT, Color.WHITE, eventPlayer, 1)
                createEffect(getAllPlayers(), Effect.ECHO_CLONING, Color.WHITE, eventPlayer, 1.5, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
                AM = getLastCreatedEntity()
            else:
                smallMessage(AC, "{0}：我猜中了！".format(eventPlayer))
            O.append(eventPlayer)
            eventPlayer.AM = true
            eventPlayer.T = false
            if eventPlayer == hostPlayer:
                goto lbl_0
            eventPlayer.AI = false
            lbl_0:
            setMatchTime(0 if Q else getMatchTime() * (len([player for player in AC if player.T]) / (len([player for player in AC if player.T]) + 1)))
        else:
            eventPlayer.R = getTotalTimeElapsed() + 3
            eventPlayer.AE = eventPlayer.O
            smallMessage(eventPlayer, "错误…")
            playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, vect(0, 10, 5), 30)
    else:
        R = eventPlayer.O
        Sub14()
    eventPlayer.Y = 0
    eventPlayer.U = false
    eventPlayer.AB = false
    eventPlayer.AA = false
    playEffect(AC, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, F, 30)
    wait(0.25)
    eventPlayer.O = M


rule "enter a word (jump)":
    @Event eachPlayer
    @Condition eventPlayer.T == true
    @Condition eventPlayer.isHoldingButton(Button.JUMP) == true
    
    Sub3()


def Sub14():
    @Name "choose artist / start round"
    
    V = T[1]
    setMatchTime(V)
    AK = strLen(R)
    U = M
    if AG or Z or len(AC) < 4:
        P = false
        A = eventPlayer
    elif not AA:
        A = AC[1 + AC.index(P) if AC[1 + AC.index(P)] else 0]
    elif not O or AA == 3:
        A = random.choice(AC.exclude(P))
    elif AA == 1:
        A = O[floor(random.uniform(0, 0.999) ** 3 * len(O))]
    else:
        A = O[0]
    AG = false
    O = []
    A.S = true
    S = M
    W = 0
    if AL == 2:
        goto lbl_0
    AC.exclude(A).T = true
    lbl_0:
    A.T = false
    if AL == 2:
        goto lbl_1
    hostPlayer.AI = false
    lbl_1:
    for AQ in range(AK):
        S = "{0}{1}".format(S, " _")
    eventPlayer.Z = M
    eventPlayer.T = false
    eventPlayer.AN = -1
    smallMessage(eventPlayer, "你输入了正确的词。")
    eventPlayer.AI = false
    wait(0.25)
    AC.AI = true
    bigMessage(AC.exclude(A), "轮到{0}来作画了！".format(A))
    bigMessage(A, "{0}！ 画出{1}！".format(A, R))
    N = true


rule "preparing for correct answer recognition":
    @Event eachPlayer
    @Condition (AL != 1 and N and any([i == eventPlayer for i in [A, P]]) or eventPlayer == hostPlayer) == true
    @Condition eventPlayer.AN != (round((eventPlayer.getVerticalFacingAngle() + 60) / 5) if abs(eventPlayer.getHorizontalFacingAngle() - 157) < 13 and abs(eventPlayer.getVerticalFacingAngle() + 30) < 30 else -1)
    
    eventPlayer.AN = round((eventPlayer.getVerticalFacingAngle() + 60) / 5) if abs(eventPlayer.getHorizontalFacingAngle() - 157) < 13 and abs(eventPlayer.getVerticalFacingAngle() + 30) < 30 else -1
    wait()
    if ruleCondition:
        loop()


rule "recognition of correct answer":
    @Event eachPlayer
    @Condition N == true
    @Condition any([i == eventPlayer for i in [A, P]]) == true
    @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == true
    @Condition getMatchTime() == true
    @Condition AL != 1
    
    eventPlayer.AO = getPlayersInSlot(eventPlayer.AN, Team.ALL)
    if any([i == eventPlayer.AO for i in [A, P]]) or eventPlayer.AO.AM or not eventPlayer.AO.hasSpawned() or abs(eventPlayer.getHorizontalFacingAngle() - 157) > 13 or abs(eventPlayer.getVerticalFacingAngle() + 42) > 30:
        return
    eventPlayer.AO.addToScore(5 - W if AH else 1)
    bigMessage(getAllPlayers(), "{0}：我猜中了！".format(eventPlayer.AO))
    if AA:
        O.append(eventPlayer.AO)
    else:
        O = AC[1 + AC.index(A) if AC[1 + AC.index(A)] else 0]
    eventPlayer.AO.AM = true
    eventPlayer.AO.T = false
    eventPlayer.AO.AI = false
    setMatchTime(0)
    wait(0.25)
    smallMessage(getAllPlayers(), "作画者已选择{0}作为正确答案。".format(eventPlayer.AO))
    Sub8()


rule "ban players":
    @Condition hostPlayer.isHoldingButton(Button.SECONDARY_FIRE) == true
    
    hostPlayer.AO = getPlayersInSlot(hostPlayer.AN, Team.ALL)
    if hostPlayer.AN < 0 or hostPlayer == hostPlayer.AO or not hostPlayer.AO in AC:
        return
    AB.append("{0}".format(hostPlayer.AO))
    hostPlayer.AO.removeFromGame()
    smallMessage(getAllPlayers(), "{0}已被封禁。".format(hostPlayer.AO))
    enableInspector()
    disableInspector()


rule "remove from banned players":
    @Condition hostPlayer.isHoldingButton(Button.CROUCH) == true
    @Condition hostPlayer.isHoldingButton(Button.ULTIMATE) == true
    @Condition AB == true
    
    smallMessage(getAllPlayers(), "{0}已从封禁玩家列表中移除。".format(AB.last()))
    wait(0.25)
    ([player for player in getAllPlayers() if AB.last() == "{0}".format(player)]).AP = false
    ([player for player in getAllPlayers() if AB.last() == "{0}".format(player)]).setAllowedHeroes(getAllHeroes())
    kill([player for player in getAllPlayers() if AB.last() == "{0}".format(player)])
    del AB[len(AB) - 1]
    enableInspector()
    disableInspector()


rule "end round":
    @Condition getMatchTime() == false
    @Condition len(AC) > 1
    
    playEffect(AC, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, vect(0, 10, 0), 50)
    if N:
        bigMessage(AC, "正确答案是[{0}]！".format(R))
        AC.T = false
        AC.AI = false
        AC.Z = M
        AC.O = M
        AC.Y = 0
        AC.U = false
        AC.AB = false
        AC.AA = false
        hostPlayer.AI = true
        destroyEffect(A.K)
        wait(7)
        destroyEffect(AM)
        AJ++
        if AH and AJ > AI:
            declarePlayerVictory(sorted(AC, lambda player: player.getScore()).last())
            wait(2)
            restartMatch()
        else:
            V = T[0]
            A.S = false
            A.D = Color.WHITE
            AC.AM = false
            N = false
            wait()
            setMatchTime(V)
            if AG or not entityExists(A):
                P = AC[AC.index(A) + 1 if AC[AC.index(A) + 1] else 0]
            elif not (Z or len(AC) < 4):
                P = A
            elif not AA:
                P = AC[AC.index(A) + 1 if AC[AC.index(A) + 1] else 0]
            elif not O or AA == 3:
                P = random.choice(AC.exclude([A, P]))
            elif AA == 1:
                P = O[floor(random.uniform(0, 0.999) ** 3 * len(O))]
            else:
                P = O[0]
            if AA:
                AG = false
            A = false
    else:
        V = T[0]
        setMatchTime(V)
        P.Z = M
        P.Y = 0
        P.U = false
        P.AB = false
        P.AA = false
        P.O = M
        P.T = false
        P.G = false
        P.AI = false
        P = random.choice(AC.exclude([A, P])) if AA else AC[AC.index(P) + 1 if AC[AC.index(P) + 1] else 0]
        AG = true
    if AS and (not (AA or AC.index(P))):
        AC = random.shuffle(AC)
        P = AC[0]
        AG = false
        smallMessage(AC, "选词人和作画人的顺序已被打乱。")
    P.T = true
    hostPlayer.AI = false
    P.AN = -1
    wait(0.25)
    P.AI = true
    hostPlayer.AI = true
    bigMessage(AC, "{0}决定了接下来作画的内容！ ".format(P))


rule "sensitivity control":
    @Event eachPlayer
    @Condition eventPlayer.AI == true
    @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == true
    @Condition any([distance(player, vect(eventPlayer.getHorizontalFacingAngle(), eventPlayer.getVerticalFacingAngle(), 0)) < 7 for player in AD]) == true
    
    playEffect(eventPlayer, DynamicEffect.BUFF_IMPACT_SOUND, Color.WHITE, vect(0, 10, 0), 10)
    eventPlayer.AF = min(max(50, eventPlayer.AF + (10 if AD.index(sorted(AD, lambda player: distance(player, vect(eventPlayer.getHorizontalFacingAngle(), eventPlayer.getVerticalFacingAngle(), 0)))) else -10)), 200)
    eventPlayer.setAimSpeed(eventPlayer.AF * 1.5)
    wait(0.1)
    if eventPlayer.AG:
        goto lbl_0
    wait(0.3, Wait.ABORT_WHEN_FALSE)
    eventPlayer.AG = true
    lbl_0:
    if ruleCondition:
        loop()
    eventPlayer.AG = false


rule "z-axis fixed":
    @Event eachPlayer
    @Condition eventPlayer.getPosition().z < 18.5
    @Condition eventPlayer.AP == false
    
    eventPlayer.applyImpulse(vect(0, 0.2, 1), 5, Relativity.TO_WORLD, Impulse.CANCEL_CONTRARY_MOTION)
    wait(0.1)
    if ruleCondition:
        loop()


rule "player left":
    @Event playerLeft
    
    if eventPlayer == (A if N else P):
        setMatchTime(0)
        if not AA:
            AG = true
    AC.remove(eventPlayer)
    if getNumberOfPlayers(Team.ALL) < 2:
        restartMatch()


rule "draw within 20 seconds":
    @Event eachPlayer
    @Condition eventPlayer.S == true
    @Condition eventPlayer.B == false
    @Condition getMatchTime() == true
    @Condition len(AC) > 1
    
    wait(10, Wait.ABORT_WHEN_FALSE)
    smallMessage(eventPlayer, "如果你没有在10秒内进行作画，游戏将会跳过。")
    playEffect(eventPlayer, DynamicEffect.EXPLOSION_SOUND, Color.WHITE, vect(0, 10, 5), 50)
    wait(10, Wait.ABORT_WHEN_FALSE)
    setMatchTime(0)
    smallMessage(getAllPlayers(), "作画着未能在20秒内进行创作。")
    AG = true


rule "prohibit wall riding":
    @Event eachPlayer
    @Condition eventPlayer.isOnWall() == true
    
    eventPlayer.applyImpulse(Vector.BACKWARD, 20, Relativity.TO_WORLD, Impulse.CANCEL_CONTRARY_MOTION)
    eventPlayer.forceButtonPress(Button.JUMP)
    eventPlayer.disallowButton(Button.JUMP)
    waitUntil(eventPlayer.isOnGround(), 99999)
    eventPlayer.allowButton(Button.JUMP)


rule "end to end":
    @Event eachPlayer
    @Condition abs(eventPlayer.getPosition().x) > 18
    
    eventPlayer.teleport(eventPlayer.getPosition() * vect(-1, 1, 1))


rule "phase out by crouch":
    @Event eachPlayer
    @Condition eventPlayer.hasSpawned() == true
    @Condition eventPlayer.isHoldingButton(Button.CROUCH) != eventPlayer.AS
    
    eventPlayer.AS = not eventPlayer.AS
    if eventPlayer.AS:
        eventPlayer.setStatusEffect(null, Status.PHASED_OUT, 9999)
    else:
        eventPlayer.clearStatusEffect(Status.PHASED_OUT)


