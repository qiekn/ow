settings {
    "main": {
        "description": "「测试靶场\"训练伙伴\"」Ver.3.0.6\n-\r\n☆特别鸣谢@周美灵是我大姐头的宣船\r\n-\r\n◆代码(国服) : AAPPX\r\n◆代码(国际服) : RRRRE\r\n-\r\n●操作方法:准星对着\"球\"按[互动]\r\n●换英雄:发送[需要治疗]\r\n●换角斗领域:\r\n点击模式，下滑把角斗靶场开启，\r\n再把普通靶场关闭\r\n-\r\n◇作者：执行官塔萨达#5234  \r\n◇B站id：LYHPI\r\n-\r\n★OW交流裙：760414592★\r\n欢迎提供意见,请裙内私聊塔萨达\r\n-\r\n感谢文本修复:kite",
        "modeName": "「测试靶场\"训练伙伴\"」"
    },
    "lobby": {
        "allowPlayersInQueue": true,
        "spectatorSlots": 12,
        "team1Slots": 6
    },
    "gamemodes": {
        "practiceRange": {
            "heroLimit": "off",
            "respawnTime%": 0
        }
    },
    "heroes": {
        "allTeams": {
            "general": {
                "passiveHealthRegen": false
            }
        }
    }
}

#Global variables

globalvar jineng 0
globalvar wenben 1
globalvar tiaoyue 2
globalvar dunxia 3
globalvar wj 4
globalvar shijian 5
globalvar shanghaiceshi 6
globalvar HP 7
globalvar yidong 8
globalvar dun_tiao 9
globalvar jin_eng 10
globalvar zuo_you 11
globalvar fuzhu 12
globalvar youjun 16
globalvar note_offon 17
globalvar zhunxing_shiliang 24
globalvar chaoxiang 26
globalvar dengdai 27
globalvar AC_ai_as 28
globalvar zuojian 29
globalvar youjian 30
globalvar T1 31
globalvar shixian 33
globalvar guding 34
globalvar camera_offset 35
globalvar shuang 36
globalvar HERO 37
globalvar HERO2 38
globalvar zhunxing_shiliang2 39
globalvar zhunxing_chaoxiang 41
globalvar zhunxing_chaoxiang2 42


#Player variables

playervar zhunxing 1
playervar wwenben 2
playervar zuo_you_suiji 4
playervar zhunxing2 6
playervar CD 7
playervar wudi 9
playervar nai 10
playervar zidan 11
playervar celiangyi 12
playervar cejvyi 13
playervar Adian 14
playervar Bdian 15
playervar yincangcejvyi 16
playervar dandaoyi 17
playervar chaoxiang_shiliang 18
playervar dun 19
playervar jineng 20
playervar weineng 21
playervar BB 22
playervar dandaosudu 23
playervar dandaoyinli 24
playervar huanyingxiong_chaoxiang 25
playervar huanyingxiong_shiliang 26
playervar qingkong 27
playervar rizhi 30


#Subroutine names

subroutine weineng 7
subroutine Sub8_fast 8
subroutine Sub15__iaiaia 15


#Activated extensions

#!extension beamEffects
#!extension spawnMoreDummyBots


#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict


rule "全局":
    @Disabled
    @Delimiter
    


rule "调试 HUD":
    @Event eachPlayer
    @Disabled
    
    #当前坐标
    hudSubtext(eventPlayer, "当前坐标: {0}".format(eventPlayer.getPosition()), HudPosition.LEFT, -5, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #准星坐标
    hudSubtext(eventPlayer, "准星坐标: {0}".format(raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 1024, getAllPlayers(), eventPlayer, true).getHitPosition()), HudPosition.LEFT, -4, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #面朝方向
    hudSubtext(eventPlayer, "面朝方向: {0}".format(eventPlayer.getFacingDirection()), HudPosition.LEFT, -3, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #当前速度
    hudSubtext(eventPlayer, "当前速度: {0}".format(eventPlayer.getSpeed()), HudPosition.LEFT, -2, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #当前高度
    hudSubtext(eventPlayer, "当前高度: {0}".format(eventPlayer.getAltitude()), HudPosition.LEFT, -1, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #正在使用技能 1
    hudSubtext(eventPlayer if eventPlayer.isUsingAbility1() else [], "正在使用技能 1", HudPosition.RIGHT, 1, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #正在使用技能 2
    hudSubtext(eventPlayer if eventPlayer.isUsingAbility2() else [], "正在使用技能 2", HudPosition.RIGHT, 2, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #正在使用终极技能
    hudSubtext(eventPlayer if eventPlayer.isUsingUltimate() else [], "正在使用终极技能", HudPosition.RIGHT, 3, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #正在使用主要武器
    hudSubtext(eventPlayer if eventPlayer.isFiringPrimaryFire() else [], "正在使用主要武器", HudPosition.RIGHT, 4, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #正在使用次要武器
    hudSubtext(eventPlayer if eventPlayer.isFiringSecondaryFire() else [], "正在使用次要武器", HudPosition.RIGHT, 5, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #正在使用语音
    hudSubtext(eventPlayer if eventPlayer.isCommunicatingVoiceline() else [], "正在使用语音", HudPosition.RIGHT, 6, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #正在使用表情
    hudSubtext(eventPlayer if eventPlayer.isCommunicatingEmote() else [], "正在使用表情", HudPosition.RIGHT, 7, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #在地面上
    hudSubtext(eventPlayer if eventPlayer.isOnGround() else [], "在地面上", HudPosition.RIGHT, 8, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #在空中
    hudSubtext(eventPlayer if eventPlayer.isInAir() else [], "在空中", HudPosition.RIGHT, 9, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #在墙上
    hudSubtext(eventPlayer if eventPlayer.isOnWall() else [], "在墙上", HudPosition.RIGHT, 10, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #服务器负载
    hudSubtext(eventPlayer, "服务器负载: {0}  实体数量{1}".format(getServerLoad(), getNumberOfEntityIds()), HudPosition.TOP, 0, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    hostPlayer.setStatusEffect(null, Status.PHASED_OUT, 9999)
    #createEffect(getAllPlayers(), Effect.SPHERE, Color.WHITE, vect(8.2, 3.3, -8.9), 38, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)


rule "初始设置":
    disableInspector()
    dun_tiao = true
    youjun = false
    youjian = false
    zuojian = false
    hudHeader([player for player in getAllPlayers() if localPlayer.celiangyi], "{0}\n{1}\n{2}".format("          ■测量仪■\n◆[{0}{1}]\n——————————".format(heroIcon(localPlayer.getHero()), localPlayer), "{0}\r\n●水平速度:{1}m/s\r\n●垂直速度:{2}m/s\r\n——————————".format("●速度:{0}m/s  \r\n           [{1}%]".format(localPlayer.getSpeed(), (localPlayer.getSpeed() / (6 if localPlayer.getHero() == Hero.TRACER or localPlayer.getHero() == Hero.GENJI else 5.5)) * 100), localPlayer.getHorizontalSpeed(), localPlayer.getVerticalSpeed()), "●距地高度:{0}m\n——————————".format(localPlayer.getAltitude())), HudPosition.LEFT, 0, Color.YELLOW, HudReeval.VISIBILITY_AND_STRING)
    hudHeader([player for player in getAllPlayers() if localPlayer.cejvyi and not localPlayer.yincangcejvyi], "{0}\n{1}".format("{0}\n{1}".format("               ■测距仪■\n◆A点—按[{0}]+[{1}]放置\n◆B点—按[{0}]+[{2}]放置".format(inputBindingString(Button.INTERACT), inputBindingString(Button.PRIMARY_FIRE), inputBindingString(Button.SECONDARY_FIRE)), "——————————————"), "{0}\n{1}\n{2}".format("●A~B的距离:{0}m\n●A~B的水平距离:{1}m\n●A~B的垂直距离:{2}m\n——————————————".format(distance(localPlayer.Adian, localPlayer.Bdian), sqrt((localPlayer.Adian.x - localPlayer.Bdian.x) * (localPlayer.Adian.x - localPlayer.Bdian.x) + ((localPlayer.Adian.z - localPlayer.Bdian.z) * (localPlayer.Adian.z - localPlayer.Bdian.z))), abs(localPlayer.Adian.y - localPlayer.Bdian.y)), "●A到玩家的距离:{0}m\n●A到玩家的水平距离:{1}m\n●A到玩家的垂直距离:{2}m\n——————————————".format(distance(localPlayer.Adian, localPlayer.getPosition()), sqrt((localPlayer.Adian.x - localPlayer.getPosition().x) * (localPlayer.Adian.x - localPlayer.getPosition().x) + ((localPlayer.Adian.z - localPlayer.getPosition().z) * (localPlayer.Adian.z - localPlayer.getPosition().z))), abs(localPlayer.Adian.y - localPlayer.getPosition().y)), "")), HudPosition.LEFT, 0, Color.AQUA, HudReeval.VISIBILITY_AND_STRING)
    camera_offset = vect(0.5, 0, -2.5)
    #hudText([player for player in getAllPlayers() if shanghaiceshi or localPlayer.cejvyi and not localPlayer.yincangcejvyi], null, " \r\n  \r\n   \r\n准星位置~眼睛位置的距离：", "{0}m".format(0 if true else 0), HudPosition.LEFT, 10, Color.AQUA, Color.WHITE, Color.WHITE, HudReeval.VISIBILITY_AND_STRING, SpecVisibility.NEVER)
    #hudText([player for player in getAllPlayers() if shanghaiceshi or localPlayer.cejvyi and not localPlayer.yincangcejvyi], null, " \r\n  \r\n   \r\n准星位置~眼睛位置的距离：", "{0}m".format(distance(localPlayer.getEyePosition(), raycast(localPlayer.getEyePosition(), localPlayer.getEyePosition() + localPlayer.getFacingDirection() * 100, getAllPlayers(), localPlayer, true).getHitPosition()) if distance(localPlayer.getEyePosition(), raycast(localPlayer.getEyePosition(), localPlayer.getEyePosition() + localPlayer.getFacingDirection() * 100, getAllPlayers(), localPlayer, true).getHitPosition()) <= 100 else ">100"), HudPosition.LEFT, 10, Color.AQUA, Color.WHITE, Color.WHITE, HudReeval.VISIBILITY_AND_STRING, SpecVisibility.NEVER)
    #hudText([player for player in getAllPlayers() if shanghaiceshi or localPlayer.cejvyi and not localPlayer.yincangcejvyi], null, " \r\n  \r\n   \r\n准星位置~眼睛位置的距离：", "{0}m".format(true) if 0 <= 100 else ">100m", HudPosition.LEFT, 10, Color.AQUA, Color.WHITE, Color.WHITE, HudReeval.VISIBILITY_AND_STRING, SpecVisibility.NEVER)
    hudText([player for player in getAllPlayers() if shanghaiceshi or localPlayer.cejvyi and not localPlayer.yincangcejvyi], null, " \r\n  \r\n   \r\n准星位置~眼睛位置的距离：", "{0}m".format(distance(localPlayer.getEyePosition(), raycast(localPlayer.getEyePosition(), localPlayer.getEyePosition() + localPlayer.getFacingDirection() * 100, getAllPlayers(), localPlayer, true).getHitPosition())) if distance(localPlayer.getEyePosition(), raycast(localPlayer.getEyePosition(), localPlayer.getEyePosition() + localPlayer.getFacingDirection() * 101, getAllPlayers(), localPlayer, true).getHitPosition()) <= 100 else ">100m", HudPosition.LEFT, 10, Color.AQUA, Color.WHITE, Color.WHITE, HudReeval.VISIBILITY_AND_STRING, SpecVisibility.NEVER)


rule "效果":
    #开启辅助机器人
    createEffect(getAllPlayers() if fuzhu == true else [], Effect.SPHERE, Color.GREEN, vect(29.95, 6.79, 23.2), 0.4, EffectReeval.VISIBILITY)
    #开启辅助机器人
    createEffect(getAllPlayers() if fuzhu == false else [], Effect.SPHERE, Color.GRAY, vect(29.95, 6.79, 23.2), 0.4, EffectReeval.VISIBILITY)
    #开启左右键
    createEffect(getAllPlayers() if yidong == true and zuo_you == true else [], Effect.SPHERE, Color.GREEN, vect(31.13, 3.19, 21.54), 0.4, EffectReeval.VISIBILITY)
    #开启左右键
    createEffect(getAllPlayers() if yidong == true and zuo_you == false else [], Effect.SPHERE, Color.GRAY, vect(31.13, 3.19, 21.54), 0.4, EffectReeval.VISIBILITY)
    #开启技能
    createEffect(getAllPlayers() if yidong == true and jin_eng == true else [], Effect.SPHERE, Color.GREEN, vect(31.13, 4.39, 21.54), 0.4, EffectReeval.VISIBILITY)
    #开启技能
    createEffect(getAllPlayers() if yidong == true and jin_eng == false else [], Effect.SPHERE, Color.GRAY, vect(31.13, 4.39, 21.54), 0.4, EffectReeval.VISIBILITY)
    #开启蹲跳
    createEffect(getAllPlayers() if yidong == true and dun_tiao == false else [], Effect.SPHERE, Color.GRAY, vect(31.13, 5.59, 21.54), 0.4, EffectReeval.VISIBILITY)
    #开启蹲跳
    createEffect(getAllPlayers() if yidong == true and dun_tiao == true else [], Effect.SPHERE, Color.GREEN, vect(31.13, 5.59, 21.54), 0.4, EffectReeval.VISIBILITY)
    #开启移动
    createEffect(getAllPlayers() if yidong == true else [], Effect.SPHERE, Color.GREEN, vect(31.13, 6.79, 21.54), 0.4, EffectReeval.VISIBILITY)
    #开启移动
    createEffect(getAllPlayers() if yidong == false else [], Effect.SPHERE, Color.GRAY, vect(31.13, 6.79, 21.54), 0.4, EffectReeval.VISIBILITY)
    #开启伤害测试
    createEffect(getAllPlayers() if shanghaiceshi == false else [], Effect.SPHERE, Color.GRAY, vect(32.27, 6.79, 19.93), 0.4, EffectReeval.VISIBILITY)
    #开启伤害测试
    createEffect(getAllPlayers() if shanghaiceshi == true else [], Effect.SPHERE, Color.GREEN, vect(32.27, 6.79, 19.93), 0.4, EffectReeval.VISIBILITY)
    #开启技能
    createEffect(getAllPlayers() if jineng == false else [], Effect.SPHERE, Color.GRAY, vect(33.47, 6.79, 18.24), 0.4, EffectReeval.VISIBILITY)
    #开启技能
    createEffect(getAllPlayers() if jineng == true else [], Effect.SPHERE, Color.GREEN, vect(33.47, 6.79, 18.24), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if jineng == true else [], Effect.SPHERE, Color.GRAY, vect(35.27, 2, 18.29), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if jineng == true else [], Effect.SPHERE, Color.GRAY, vect(35.91, 2, 18.75), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if jineng == true else [], Effect.SPHERE, Color.GRAY, vect(36.54, 2, 19.21), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if jineng == true else [], Effect.SPHERE, Color.GRAY, vect(38.45, 2, 20.58), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if jineng == true else [], Effect.SPHERE, Color.GRAY, vect(31.45, 2.91, 23.99), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if jineng == true else [], Effect.SPHERE, Color.GRAY, vect(34.12, 5.2, 17.06), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if jineng == true else [], Effect.SPHERE, Color.GRAY, vect(34.12, 4.4, 17.06), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if shanghaiceshi == true else [], Effect.SPHERE, Color.GRAY, vect(36.15, 2.91, 26.04), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if shanghaiceshi == true else [], Effect.SPHERE, Color.GRAY, vect(37.31, 2.91, 24.4), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if shanghaiceshi == true else [], Effect.SPHERE, Color.GRAY, vect(38.46, 2.91, 22.77), 0.4, EffectReeval.VISIBILITY)
    #createEffect([player for player in getAllPlayers() if jineng == true], Effect.SPHERE, Color.WHITE, vect(34.44, 2.8, 16.67), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers(), Effect.RING, Color.GRAY, vect(46.98, 1, 44.58), 1.3, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if jineng == true else [], Effect.SPHERE, Color.GRAY, vect(34.12, 6, 17.06), 0.4, EffectReeval.VISIBILITY)
    #开启辅助机器人
    createEffect(getAllPlayers() if S == true else [], Effect.SPHERE, Color.GREEN, vect(34.57, 3.51, 17.93), 0.25, EffectReeval.VISIBILITY)
    #开启辅助机器人
    createEffect(getAllPlayers() if S == false else [], Effect.SPHERE, Color.GRAY, vect(34.57, 3.51, 17.93), 0.25, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and zuojian == false], Effect.SPHERE, Color.GRAY, vect(37.18, 2, 19.66), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and youjian == false], Effect.SPHERE, Color.GRAY, vect(37.82, 2, 20.11), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and zuojian == true], Effect.SPHERE, Color.GREEN, vect(37.18, 2, 19.66), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and youjian == true], Effect.SPHERE, Color.GREEN, vect(37.82, 2, 20.11), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and dunxia == false], Effect.SPHERE, Color.GRAY, vect(34.71, 2.91, 26.3), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and dunxia == true], Effect.SPHERE, Color.GREEN, vect(34.71, 2.91, 26.3), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and wj == false], Effect.SPHERE, Color.GRAY, vect(34.12, 3.6, 17.06), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and chaoxiang == false], Effect.SPHERE, Color.GRAY, vect(34.12, 2.8, 17.06), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and wj == true], Effect.SPHERE, Color.GREEN, vect(34.12, 3.6, 17.06), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and chaoxiang == true], Effect.SPHERE, Color.GREEN, vect(34.12, 2.8, 17.06), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng], Effect.SPHERE, Color.GRAY, vect(32.27, 3.19, 19.93), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if jineng == true else [], Effect.SPHERE, Color.GRAY, vect(38.2, 2, 19.55), 0.14, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers() if jineng == true else [], Effect.SPHERE, Color.GRAY, vect(37.57, 2, 19.1), 0.14, EffectReeval.VISIBILITY)
    createEffect(false if localPlayer.CD else localPlayer, Effect.SPHERE, Color.GRAY, vect(48.14, 2.4, 29.28), 0.4, EffectReeval.VISIBILITY)
    createEffect(false if localPlayer.wudi else localPlayer, Effect.SPHERE, Color.GRAY, vect(48.14, 3.4, 29.28), 0.4, EffectReeval.VISIBILITY)
    createEffect(false if localPlayer.zidan else localPlayer, Effect.SPHERE, Color.GRAY, vect(48.14, 4.4, 29.28), 0.4, EffectReeval.VISIBILITY)
    createEffect(localPlayer if localPlayer.CD else false, Effect.SPHERE, Color.GREEN, vect(48.14, 2.4, 29.28), 0.4, EffectReeval.VISIBILITY)
    createEffect(localPlayer if localPlayer.wudi else false, Effect.SPHERE, Color.GREEN, vect(48.14, 3.4, 29.28), 0.4, EffectReeval.VISIBILITY)
    createEffect(localPlayer if localPlayer.zidan else false, Effect.SPHERE, Color.GREEN, vect(48.14, 4.4, 29.28), 0.4, EffectReeval.VISIBILITY)
    createEffect(false if localPlayer.celiangyi else localPlayer, Effect.SPHERE, Color.GRAY, vect(47.24, 1.93, 31.33), 0.4, EffectReeval.VISIBILITY)
    createEffect(localPlayer if localPlayer.celiangyi else false, Effect.SPHERE, Color.GREEN, vect(47.24, 1.93, 31.33), 0.4, EffectReeval.VISIBILITY)
    createEffect(false if localPlayer.cejvyi else localPlayer, Effect.SPHERE, Color.GRAY, vect(43.24, 1.93, 33.82), 0.4, EffectReeval.VISIBILITY)
    createEffect(localPlayer if localPlayer.cejvyi else false, Effect.SPHERE, Color.GREEN, vect(43.24, 1.93, 33.82), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if localPlayer.cejvyi and not localPlayer.yincangcejvyi], Effect.SPHERE, Color.GRAY, vect(43.29, 1.93, 34.81), 0.2, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if localPlayer.cejvyi and localPlayer.yincangcejvyi], Effect.SPHERE, Color.GREEN, vect(43.29, 1.93, 34.81), 0.2, EffectReeval.VISIBILITY)
    #和尚
    createEffect(getAllPlayers() if fuzhu == true else [], Effect.SPHERE, Color.PURPLE, vect(31.71, 9.99, 20.72), 0.4, EffectReeval.VISIBILITY)
    #朱诺
    createEffect(getAllPlayers() if fuzhu == true else [], Effect.SPHERE, Color.TURQUOISE, vect(31.71, 8.39, 20.72), 0.4, EffectReeval.VISIBILITY)
    #雾子
    createEffect(getAllPlayers() if fuzhu == true else [], Effect.SPHERE, Color.GREEN, vect(30.54, 8.39, 22.37), 0.4, EffectReeval.VISIBILITY)
    #巴蒂斯特
    createEffect(getAllPlayers() if fuzhu == true else [], Effect.SPHERE, Color.AQUA, vect(30.54, 9.99, 22.37), 0.4, EffectReeval.VISIBILITY)
    #天使
    createEffect(getAllPlayers() if fuzhu == true else [], Effect.SPHERE, Color.YELLOW, vect(32.87, 8.39, 19.085), 0.4, EffectReeval.VISIBILITY)
    #安娜
    createEffect(getAllPlayers() if fuzhu == true else [], Effect.SPHERE, Color.BLUE, vect(32.87, 9.99, 19.085), 0.4, EffectReeval.VISIBILITY)
    #createEffect([player for player in getAllPlayers() if jineng == true], Effect.SPHERE, Color.WHITE, vect(34.44, 2.8, 16.67), 0.4, EffectReeval.VISIBILITY)
    createEffect(getAllPlayers(), Effect.RING, Color.GRAY, vect(50.75, 1, 43.87), 1.3, EffectReeval.VISIBILITY)
    createEffect(localPlayer if not localPlayer.dandaoyi else false, Effect.SPHERE, Color.GRAY, vect(44.69, 1.93, 31.66), 0.4, EffectReeval.VISIBILITY)
    createEffect(false if not localPlayer.dandaoyi else localPlayer, Effect.SPHERE, Color.GREEN, vect(44.69, 1.93, 31.66), 0.4, EffectReeval.VISIBILITY)
    createEffect(false if not localPlayer.dandaoyi else localPlayer, Effect.SPHERE, Color.GRAY, vect(45.18, 3.93, 30.91), 0.15, EffectReeval.VISIBILITY)
    createEffect(false if not localPlayer.dandaoyi else localPlayer, Effect.SPHERE, Color.GRAY, vect(45.18, 3.07, 30.91), 0.15, EffectReeval.VISIBILITY)
    createEffect(false if not localPlayer.dandaoyi else localPlayer, Effect.SPHERE, Color.GRAY, vect(43.94, 3.93, 31.12), 0.15, EffectReeval.VISIBILITY)
    createEffect(false if not localPlayer.dandaoyi else localPlayer, Effect.SPHERE, Color.GRAY, vect(43.94, 3.07, 31.12), 0.15, EffectReeval.VISIBILITY)
    createEffect(localPlayer if localPlayer.weineng else false, Effect.SPHERE, Color.GREEN, vect(56.37, 3.4, 27.89), 0.4, EffectReeval.VISIBILITY)
    createEffect(false if localPlayer.weineng else localPlayer, Effect.SPHERE, Color.GRAY, vect(56.37, 3.4, 27.89), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and shixian == false], Effect.SPHERE, Color.GRAY, vect(32.27, 4.39, 19.93), 0.4, EffectReeval.VISIBILITY)
    createEffect([player for player in getAllPlayers() if jineng == true and shixian == true], Effect.SPHERE, Color.GREEN, vect(32.27, 4.39, 19.93), 0.4, EffectReeval.VISIBILITY)
    #固定
    createEffect([player for player in getAllPlayers() if shanghaiceshi], Effect.SPHERE, Color.GREEN if guding else Color.GRAY, vect(32.27, 5.59, 19.93), 0.4, EffectReeval.VISIBILITY_AND_COLOR)
    #敌军
    createEffect(getAllPlayers(), Effect.SPHERE, Color.SKY_BLUE if youjun else Color.RED, vect(32.27, 11.49, 19.93), 0.4, EffectReeval.VISIBILITY_AND_COLOR)
    #开启移动
    createEffect(getAllPlayers(), Effect.SPHERE, Color.GREEN if shuang else Color.GRAY, vect(31.13, 11.49, 21.54), 0.4, EffectReeval.VISIBILITY_AND_COLOR)
    #开启移动
    createEffect(getAllPlayers(), Effect.SPHERE, Color.GREEN if localPlayer.rizhi else Color.GRAY, vect(58.76, 2, 40.13), 0.25, EffectReeval.VISIBILITY_AND_COLOR)
    #伤害测试清空副按钮
    createEffect(getAllPlayers() if shanghaiceshi == true else [], Effect.SPHERE, Color.GREEN if localPlayer.qingkong == true else Color.GRAY, vect(38.46, 2.31, 22.77), 0.2, EffectReeval.VISIBILITY_AND_COLOR)
    #createEffect([player for player in getAllPlayers() if player.isInSpawnRoom() == true], Effect.GOOD_AURA, Color.AQUA, vect(57.591, 2.6, 35.958), 1.3, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
    createEffect(getAllPlayers(), Effect.SPHERE, Color.GRAY, vect(57.54, 3.4, 28.78), 0.4, EffectReeval.VISIBILITY)
    createEffect(localPlayer if localPlayer.weineng else false, Effect.SPHERE, Color.GREEN, vect(31.62, 2.53, 14.45), 0.4, EffectReeval.VISIBILITY)
    createEffect(false if localPlayer.weineng else localPlayer, Effect.SPHERE, Color.GRAY, vect(31.62, 2.53, 14.45), 0.4, EffectReeval.VISIBILITY)


rule "文本":
    createInWorldText(getAllPlayers() if shanghaiceshi else [], "【记时: {0}秒】".format(T), vect(33.08, 8.41, 25.14), 2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if shanghaiceshi == true and youjun == false else [], "上一次伤害量: {0}".format(V), vect(33.08, 5.41, 25.14), 2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if shanghaiceshi == true and youjun == false else [], "总伤害量: {0}".format(U), vect(33.08, 6.41, 25.14), 2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if shanghaiceshi == true and youjun == false else [], "平均每秒伤害量: {0}".format(W), vect(33.08, 7.41, 25.14), 2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if shanghaiceshi == true and youjun == true else [], "上一次治疗量: {0}".format(V), vect(33.08, 5.41, 25.14), 2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if shanghaiceshi == true and youjun == true else [], "总治疗量: {0}".format(U), vect(33.08, 6.41, 25.14), 2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if shanghaiceshi == true and youjun == true else [], "平均每秒治疗量: {0}".format(W), vect(33.08, 7.41, 25.14), 2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if shanghaiceshi else [], "时长: {0} 秒".format(T1), vect(33.08, 4.41, 25.14), 2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(localPlayer if localPlayer.dandaoyi else false, "弹道速度：{0}%\n弹道引力：{1}%".format(localPlayer.dandaosudu, localPlayer.dandaoyinli), vect(44.62, 3.3, 31.21), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(localPlayer if localPlayer.dandaoyi else false, "加速", vect(45.22, 3.93, 31.09), 0.8, Clip.SURFACES, WorldTextReeval.VISIBILITY)
    createInWorldText(localPlayer if localPlayer.dandaoyi else false, "减速", vect(45.22, 3.07, 31.09), 0.8, Clip.SURFACES, WorldTextReeval.VISIBILITY)
    createInWorldText(localPlayer if localPlayer.dandaoyi else false, "加重", vect(43.98, 3.93, 31.34), 0.8, Clip.SURFACES, WorldTextReeval.VISIBILITY)
    createInWorldText(localPlayer if localPlayer.dandaoyi else false, "减重", vect(43.98, 3.07, 31.34), 0.8, Clip.SURFACES, WorldTextReeval.VISIBILITY)


rule "创建地图文本":
    createInWorldText(getAllPlayers() if jineng == true else [], "S", vect(35.27, 2, 18.29), 1.6, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "E", vect(35.91, 2, 18.75), 1.6, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "Q", vect(36.54, 2, 19.21), 1.6, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "主攻", vect(37.18, 2, 19.66), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "辅攻", vect(37.82, 2, 20.11), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "重置", vect(38.45, 2, 20.58), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "蹲", vect(34.71, 2.91, 26.3), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "跳", vect(31.45, 2.91, 23.99), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "换弹", vect(34.44, 6, 16.67), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "近战", vect(34.44, 5.2, 16.67), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "互动", vect(34.44, 4.4, 16.67), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if shanghaiceshi == true and youjun == false else [], "治疗", vect(37.31, 2.91, 24.4), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if shanghaiceshi == true else [], "清空", vect(38.46, 2.91, 22.77), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getPlayersInRadius(vect(48.854, 2.3, 44.212), 16, Team.ALL), "按[{0}]切换视角\r\r".format(inputBindingString(Button.INTERACT)), vect(46.98, 1, 44.58), 1.3, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    hudSubheader(getAllPlayers(), "{0}BY 执行官塔萨达#5234\n{0}AND 周美灵是我大姐头".format("                                                                               "), HudPosition.RIGHT, 0, Color.YELLOW, HudReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers() if fuzhu == true else [], heroIcon(Hero.ZENYATTA), vect(32.2, 9.99, 21.07), 1.3, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers(), "切换控制阵营", vect(32.88, 11.49, 20.39), 1.3, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers() if shanghaiceshi == true and youjun == true else [], "             伤害\n(长按造成最大伤害)", vect(37.31, 2.91, 24.4), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if fuzhu == true else [], heroIcon(Hero.JUNO), vect(32.2, 8.39, 21.07), 1.3, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "移动", vect(34.44, 3.6, 16.67), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "朝向", vect(34.44, 2.8, 16.67), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "切换武器", vect(32.88, 3.19, 20.39), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers(), "0CD", vect(48.55, 2.4, 29.22), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers(), "∞子弹", vect(48.55, 4.4, 29.22), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers(), "无敌", vect(48.55, 3.4, 29.22), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers(), "[测量仪]", vect(47.24, 2.1, 31.33), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers(), "[测距仪]", vect(43.24, 2.1, 33.82), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText([player for player in getAllPlayers() if localPlayer.cejvyi], "隐藏测距仪hud", vect(43.29, 2.1, 34.81), 0.8, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers() if fuzhu == true else [], heroIcon(Hero.ANA), vect(33.415, 9.99, 19.49), 1.3, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers() if fuzhu == true else [], heroIcon(Hero.MERCY), vect(33.415, 8.39, 19.49), 1.3, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers() if fuzhu == true else [], heroIcon(Hero.BAPTISTE), vect(31.15, 9.99, 22.815), 1.3, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers() if fuzhu == true else [], heroIcon(Hero.KIRIKO), vect(31.15, 8.39, 22.815), 1.3, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getPlayersInRadius(vect(48.854, 2.3, 44.212), 16, Team.ALL), "按 [{0}] 开启(自由视角)第三人称".format(inputBindingString(Button.INTERACT)), vect(50.75, 1, 43.87), 1.3, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers(), "[弹道仪]", vect(44.69, 2.1, 31.66), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers(), "威能", vect(55.97, 3.4, 27.97), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers() if jineng == true else [], "视线可视", vect(32.88, 4.39, 20.39), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers() if shanghaiceshi == true else [], "无击退", vect(32.88, 5.59, 20.39), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers(), "双机器人", vect(31.74, 11.49, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers(), "更新日志", vect(58.798, 1.9, 40.123), 1, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getAllPlayers(), "传送", vect(57.61, 3.4, 29.21), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    createInWorldText(getAllPlayers(), "威能", vect(31.91, 2.53, 14.68), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)


rule "室内按钮":
    @Disabled
    @Delimiter
    


rule "主按钮——0CD":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(48.14, 2.4, 29.28), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(48.14, 2.4, 29.28)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if eventPlayer.CD == true:
        eventPlayer.CD = false
        smallMessage(eventPlayer, "已关闭0CD模式")
        eventPlayer.setAbilityCharge(Button.ABILITY_1, 3)
        eventPlayer.setAbilityCharge(Button.ABILITY_2, 2)
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
    else:
        eventPlayer.CD = true
        smallMessage(eventPlayer, "已开启0CD模式")
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)


rule "0CD模式-0CD模式":
    @Event eachPlayer
    @Condition eventPlayer.CD == true
    
    #设置终极技能充能
    eventPlayer.setUltCharge(100)
    eventPlayer.setAbilityCooldown(Button.PRIMARY_FIRE, 0)
    eventPlayer.setAbilityCooldown(Button.SECONDARY_FIRE, 0)
    eventPlayer.setAbilityCooldown(Button.ABILITY_1, 0)
    eventPlayer.setAbilityCooldown(Button.ABILITY_2, 0)
    eventPlayer.setAbilityCooldown(Button.ULTIMATE, 0)
    eventPlayer.setAbilityCooldown(Button.INTERACT, 0)
    eventPlayer.setAbilityCooldown(Button.JUMP, 0)
    eventPlayer.setAbilityCooldown(Button.CROUCH, 0)
    eventPlayer.setAbilityCooldown(Button.MELEE, 0)
    eventPlayer.setAbilityCooldown(Button.RELOAD, 0)
    eventPlayer.setAbilityCharge(Button.ABILITY_1, 100)
    eventPlayer.setAbilityCharge(Button.ABILITY_2, 100)


rule "0CD模式-shift":
    @Event eachPlayer
    @Condition eventPlayer.CD == true
    @Condition eventPlayer.getAbilityCooldown(Button.ABILITY_1) != 0 == true
    
    if eventPlayer.getHero() == Hero.ECHO:
        wait(0.6, Wait.ABORT_WHEN_FALSE)
    if eventPlayer.getHero() == Hero.JUNO:
        wait(0.6, Wait.ABORT_WHEN_FALSE)
    wait()
    eventPlayer.setAbilityCooldown(Button.ABILITY_1, 0)
    if ruleCondition:
        loop()


rule "0CD模式-E":
    @Event eachPlayer
    @Condition eventPlayer.CD == true
    @Condition eventPlayer.getAbilityCooldown(Button.ABILITY_2) != 0 == true
    
    if eventPlayer.getHero() == Hero.DOOMFIST:
        wait(0.6, Wait.ABORT_WHEN_FALSE)
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    eventPlayer.setAbilityCooldown(Button.ABILITY_2, 0)
    if ruleCondition:
        loop()


rule "0CD模式-大招":
    @Event eachPlayer
    @Condition eventPlayer.CD == true
    @Condition eventPlayer.getUltCharge() < 100 == true
    @Condition eventPlayer.weineng != 1
    
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    eventPlayer.setUltCharge(100)
    if ruleCondition:
        loop()


rule "0CD模式-空格":
    @Event eachPlayer
    @Condition eventPlayer.CD == true
    @Condition eventPlayer.getAbilityCooldown(Button.JUMP) > 0 == true
    
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    eventPlayer.setAbilityCooldown(Button.JUMP, 0)
    if ruleCondition:
        loop()


rule "0CD模式-右键":
    @Event eachPlayer
    @Condition eventPlayer.CD == true
    @Condition eventPlayer.getAbilityCooldown(Button.SECONDARY_FIRE) > 0 == true
    
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    eventPlayer.setAbilityCooldown(Button.SECONDARY_FIRE, 0)
    if ruleCondition:
        loop()


rule "0CD模式-左键":
    @Event eachPlayer
    @Condition eventPlayer.CD == true
    @Condition eventPlayer.getAbilityCooldown(Button.PRIMARY_FIRE) > 0 == true
    
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    eventPlayer.setAbilityCooldown(Button.PRIMARY_FIRE, 0)
    if ruleCondition:
        loop()


rule "0CD模式-充能技能":
    @Event eachPlayer
    @Condition (eventPlayer.getAbilityCharge(Button.ABILITY_1) <= 1 or eventPlayer.getAbilityCharge(Button.ABILITY_2) <= 1) == true
    @Condition eventPlayer.CD == true
    
    eventPlayer.setAbilityCharge(Button.ABILITY_1, 100)
    eventPlayer.setAbilityCharge(Button.ABILITY_2, 100)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "0CD模式-蹲下":
    @Event eachPlayer
    @Condition eventPlayer.CD == true
    @Condition eventPlayer.getAbilityCooldown(Button.CROUCH) != 0 == true
    
    wait()
    eventPlayer.setAbilityCooldown(Button.CROUCH, 0)
    if ruleCondition:
        loop()


rule "0CD模式-源氏":
    @Event eachPlayer
    @Hero genji
    @Condition eventPlayer.CD == true
    
    wait(0.25)
    eventPlayer.setAbilityCooldown(Button.ABILITY_1, 0)
    if ruleCondition:
        loop()


rule "0CD模式-E":
    @Event eachPlayer
    @Hero tracer
    @Condition eventPlayer.CD == true
    
    wait(0.25)
    eventPlayer.setAbilityCooldown(Button.ABILITY_2, 0)
    if ruleCondition:
        loop()


rule "主按钮——无限子弹":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(48.14, 4.4, 29.28), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(48.14, 4.4, 29.28)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if eventPlayer.zidan == true:
        if eventPlayer.getHero() != Hero.KIRIKO or eventPlayer.getHero() != Hero.VENTURE or eventPlayer.getHero() != Hero.JUNO:
            eventPlayer.setAmmo(0, eventPlayer.getMaxAmmo())
            eventPlayer.setAmmo(1, eventPlayer.getMaxAmmo(1))
        eventPlayer.zidan = false
        smallMessage(eventPlayer, "已关闭无限子弹模式")
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
    else:
        eventPlayer.zidan = true
        smallMessage(eventPlayer, "已开启无限子弹模式")
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)


rule "无限子弹模式-弹药":
    @Event eachPlayer
    @Condition eventPlayer.zidan == true
    @Condition eventPlayer.getAmmo() < eventPlayer.getMaxAmmo() == true
    @Condition eventPlayer.getHero() != Hero.LIFEWEAVER
    @Condition eventPlayer.getHero() != Hero.KIRIKO
    @Condition eventPlayer.getHero() != Hero.ORISA
    @Condition eventPlayer.getHero() != Hero.JUNO
    
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if eventPlayer.getHero() != Hero.VENTURE:
        eventPlayer.setAmmo(0, 10000)
    else:
        eventPlayer.setAmmo(0, 8)
    if ruleCondition:
        loop()


rule "无限子弹模式-弹药":
    @Event eachPlayer
    @Condition eventPlayer.zidan == true
    @Condition eventPlayer.getAmmo(1) < eventPlayer.getMaxAmmo(1) == true
    
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if eventPlayer.getHero() != Hero.KIRIKO:
        eventPlayer.setAmmo(1, 10000)
    else:
        eventPlayer.setAmmo(1, 15)
    if ruleCondition:
        loop()


rule "主按钮——开启/关闭无敌":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(48.14, 3.4, 29.28), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(48.14, 3.4, 29.28)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if eventPlayer.wudi == true:
        eventPlayer.clearStatusEffect(Status.INVINCIBLE)
        eventPlayer.wudi = false
        smallMessage(eventPlayer, "已关闭无敌模式")
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
    else:
        eventPlayer.setStatusEffect(null, Status.INVINCIBLE, 9999)
        eventPlayer.wudi = true
        smallMessage(eventPlayer, "已开启无敌模式")
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)


rule "主按钮——测量仪":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(47.24, 1.93, 31.33), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(47.24, 1.93, 31.33)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if eventPlayer.celiangyi == true:
        eventPlayer.celiangyi = false
        smallMessage(eventPlayer, "已关闭测量仪")
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
    else:
        eventPlayer.celiangyi = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已开启测量仪")


rule "主按钮——测距仪":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(43.24, 1.93, 33.81), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(43.24, 1.93, 33.81)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if eventPlayer.cejvyi == true:
        eventPlayer.cejvyi = false
        smallMessage(eventPlayer, "已关闭测距仪")
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
    else:
        eventPlayer.cejvyi = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已开启测距仪")


rule "测距仪-A点":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == true
    @Condition eventPlayer.cejvyi == true
    
    eventPlayer.Adian = raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 1000, getAllPlayers(), eventPlayer, true).getHitPosition()
    smallMessage(eventPlayer, "已设置A点位置")


rule "测距仪-效果":
    @Event eachPlayer
    
    createEffect(eventPlayer if eventPlayer.cejvyi else false, Effect.SPHERE, Color.RED, eventPlayer.Adian, 0.1, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
    createEffect(eventPlayer if eventPlayer.cejvyi else false, Effect.SPHERE, Color.SKY_BLUE, eventPlayer.Bdian, 0.1, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
    createBeam([i for i in eventPlayer if eventPlayer.cejvyi], Beam.TORBJORN_TURRET_SIGHT, eventPlayer.Adian, eventPlayer.Bdian, Color.WHITE, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
    createInWorldText([i for i in eventPlayer if eventPlayer.cejvyi], "{0}M".format(distance(eventPlayer.Adian, eventPlayer.Bdian)), vect((eventPlayer.Adian.x + eventPlayer.Bdian.x) / 2, (eventPlayer.Adian.y + eventPlayer.Bdian.y) / 2, (eventPlayer.Adian.z + eventPlayer.Bdian.z) / 2), 1.3, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)


rule "测距仪-B点":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) == true
    @Condition eventPlayer.cejvyi == true
    
    eventPlayer.Bdian = raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 1000, getAllPlayers(), eventPlayer, true).getHitPosition()
    smallMessage(eventPlayer, "已设置B点位置")


rule "副按钮——隐藏测距仪hud":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition eventPlayer.cejvyi == true
    @Condition distance(vect(43.29, 1.93, 34.81), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(43.29, 1.93, 34.81)), null, eventPlayer, false).getHitPosition()) <= 0.2
    
    if eventPlayer.yincangcejvyi == true:
        eventPlayer.yincangcejvyi = false
        smallMessage(eventPlayer, "已隐藏测距仪")
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
    else:
        eventPlayer.yincangcejvyi = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已显示测距仪")


rule "主按钮——弹道仪":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(44.69, 1.93, 31.66), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(44.69, 1.93, 31.66)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if eventPlayer.dandaoyi == true:
        eventPlayer.setProjectileSpeed(100)
        eventPlayer.setProjectileGravity(100)
        eventPlayer.dandaoyi = false
        smallMessage(eventPlayer, "已关闭弹道仪（弹道已恢复正常）")
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
    else:
        eventPlayer.dandaoyi = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已开启弹道仪")
        eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)
        eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)


rule "副按钮——加速":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(45.18, 3.93, 30.91), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(45.18, 3.93, 30.91)), null, eventPlayer, false).getHitPosition()) <= 0.4
    @Condition eventPlayer.dandaoyi == true
    
    if eventPlayer.dandaosudu < 500:
        eventPlayer.dandaosudu++
        eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)
        wait(0.35, Wait.ABORT_WHEN_FALSE)
        while eventPlayer.isHoldingButton(Button.INTERACT) == true and eventPlayer.dandaosudu < 500:
            eventPlayer.dandaosudu += 10
            eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)
            if eventPlayer.dandaosudu > 500:
                eventPlayer.dandaosudu = 500
                eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)
            wait(0.1, Wait.ABORT_WHEN_FALSE)
        eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)
    else:
        eventPlayer.dandaosudu = 500
        eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)
    eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)


rule "副按钮——减速":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(45.18, 3.07, 30.91), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(45.18, 3.07, 30.91)), null, eventPlayer, false).getHitPosition()) <= 0.4
    @Condition eventPlayer.dandaoyi == true
    
    if eventPlayer.dandaosudu > 0:
        eventPlayer.dandaosudu--
        eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)
        wait(0.35, Wait.ABORT_WHEN_FALSE)
        while eventPlayer.isHoldingButton(Button.INTERACT) == true and eventPlayer.dandaosudu < 500:
            eventPlayer.dandaosudu -= 10
            eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)
            if eventPlayer.dandaosudu < 0:
                eventPlayer.dandaosudu = 0
                eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)
            wait(0.1, Wait.ABORT_WHEN_FALSE)
        eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)
    else:
        eventPlayer.dandaosudu = 0
        eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)
    eventPlayer.setProjectileSpeed(eventPlayer.dandaosudu)


rule "副按钮——加速":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(43.94, 3.93, 31.12), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(43.94, 3.93, 31.12)), null, eventPlayer, false).getHitPosition()) <= 0.4
    @Condition eventPlayer.dandaoyi == true
    
    if eventPlayer.dandaoyinli < 500:
        eventPlayer.dandaoyinli++
        eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)
        wait(0.35, Wait.ABORT_WHEN_FALSE)
        while eventPlayer.isHoldingButton(Button.INTERACT) == true and eventPlayer.dandaoyinli < 500:
            eventPlayer.dandaoyinli += 10
            eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)
            if eventPlayer.dandaoyinli > 500:
                eventPlayer.dandaoyinli = 500
                eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)
            wait(0.1, Wait.ABORT_WHEN_FALSE)
        eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)
    else:
        eventPlayer.dandaoyinli = 500
        eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)
    eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)


rule "副按钮——减速":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(43.94, 3.07, 31.12), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(43.94, 3.07, 31.12)), null, eventPlayer, false).getHitPosition()) <= 0.4
    @Condition eventPlayer.dandaoyi == true
    
    if eventPlayer.dandaoyinli > 0:
        eventPlayer.dandaoyinli--
        eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)
        wait(0.35, Wait.ABORT_WHEN_FALSE)
        while eventPlayer.isHoldingButton(Button.INTERACT) == true and eventPlayer.dandaoyinli < 500:
            eventPlayer.dandaoyinli -= 10
            eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)
            if eventPlayer.dandaoyinli < 0:
                eventPlayer.dandaoyinli = 0
                eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)
            wait(0.1, Wait.ABORT_WHEN_FALSE)
        eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)
    else:
        eventPlayer.dandaoyinli = 0
        eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)
    eventPlayer.setProjectileGravity(eventPlayer.dandaoyinli)


rule "玩家初始化":
    @Event eachPlayer
    
    eventPlayer.dandaosudu = 100
    eventPlayer.dandaoyinli = 100


rule "主按钮——威能":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(56.37, 3.4, 27.89), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(56.37, 3.4, 27.89)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    weineng()


rule "检测换英雄重置威能":
    @Event eachPlayer
    @Condition eventPlayer.chaoxiang_shiliang[3] != eventPlayer.getHero()
    @Condition eventPlayer.weineng == 2
    
    eventPlayer.weineng = false


rule "主按钮——随机英雄":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    #@Condition yidong == true
    @Condition distance(vect(34.57, 3.51, 17.93), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(34.57, 3.51, 17.93)), null, eventPlayer, false).getHitPosition()) <= 0.25
    
    destroyInWorldText(wenben[51])
    if S == false:
        S = true
        getPlayers(Team.2).startForcingHero(random.choice(getAllHeroes()))
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        createInWorldText(getAllPlayers(), "随机英雄", vect(34.57, 3.8, 17.93), 0.8, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
        wenben[51] = getLastCreatedText()
        smallMessage(eventPlayer, "随机英雄切换已开启")
    else:
        S = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "随机英雄切换已关闭")
        createInWorldText(getAllPlayers(), "随机英雄", vect(34.57, 3.8, 17.93), 0.8, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
        wenben[51] = getLastCreatedText()


rule "换英雄":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isCommunicating(Comms.NEED_HEALING) == true
    
    eventPlayer.huanyingxiong_chaoxiang = eventPlayer.getFacingDirection()
    eventPlayer.huanyingxiong_shiliang = eventPlayer.getPosition()
    wait()
    eventPlayer.setAllowedHeroes(getAllHeroes().exclude(eventPlayer.getHero()))
    wait(0.25)
    eventPlayer.setAllowedHeroes(getAllHeroes())
    waitUntil(eventPlayer.getHero() != false, 99999)
    eventPlayer.teleport(eventPlayer.huanyingxiong_shiliang)
    eventPlayer.setFacing(eventPlayer.huanyingxiong_chaoxiang, Relativity.TO_WORLD)


rule "开启所有英雄":
    @Event eachPlayer
    
    eventPlayer.setAllowedHeroes(getAllHeroes())


rule "使用传送器":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(57.61, 3.4, 28.78), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(57.61, 3.4, 28.78)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    smallMessage(eventPlayer, "已经传送至训练伙伴前")
    playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
    eventPlayer.teleport(vect(38.939, 2, 16.208))
    eventPlayer.setFacing(vect(-0.58, 0, 0.81), Relativity.TO_WORLD)


rule "技能功能":
    @Disabled
    @Delimiter
    


rule "变化的文本":
    createInWorldText(getAllPlayers(), "<技能> ", vect(33.95, 6.79, 18.6), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    wenben[1] = getLastCreatedText()
    createInWorldText(getAllPlayers(), "<数据>", vect(32.88, 6.79, 20.38), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    wenben[2] = getLastCreatedText()
    createInWorldText(getAllPlayers() if shanghaiceshi == true else [], "高倍HP", vect(36.15, 2.91, 26.04), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    wenben[3] = getLastCreatedText()
    createInWorldText(getAllPlayers(), " <移动>", vect(31.74, 6.79, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    wenben[4] = getLastCreatedText()
    createInWorldText(getAllPlayers() if yidong == true and dun_tiao == true else [], "蹲下 / 跳跃", vect(31.74, 5.59, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    wenben[5] = getLastCreatedText()
    createInWorldText(getAllPlayers() if yidong == true and jin_eng == false else [], "技能1 / 技能2", vect(31.74, 4.39, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    wenben[6] = getLastCreatedText()
    createInWorldText(getAllPlayers() if yidong == true and zuo_you == false else [], "左键 / 右键", vect(31.74, 3.19, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    wenben[7] = getLastCreatedText()
    createInWorldText(getAllPlayers(), "<增益>", vect(30.56, 6.79, 23.65), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
    wenben[8] = getLastCreatedText()
    createInWorldText(getAllPlayers(), "随机英雄", vect(34.57, 3.8, 17.93), 0.8, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    wenben[51] = getLastCreatedText()


rule "主按钮——开关技能":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(33.47, 6.79, 18.24), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(33.47, 6.79, 18.24)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if jineng == false:
        jineng = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已开启 <技能> 功能")
    else:
        jineng = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已关闭 <技能> 功能")
        getPlayers(Team.2).stopForcingButton(Button.PRIMARY_FIRE)
        getPlayers(Team.2).stopForcingButton(Button.SECONDARY_FIRE)
        zuojian = false
        youjian = false
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopForcingButton(Button.SECONDARY_FIRE)
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopForcingButton(Button.PRIMARY_FIRE)


rule "副按钮——切换武器":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(32.27, 3.19, 19.93), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(32.27, 3.19, 19.93)), null, eventPlayer, false).getHitPosition()) <= 0.65
    
    if youjun == false:
        if getPlayers(Team.2).getCurrentWeapon() == 2:
            getPlayers(Team.2).setWeapon(1)
        else:
            getPlayers(Team.2).setWeapon(2)
    else:
        if getPlayersInSlot(5, Team.1).getCurrentWeapon() == 2:
            getPlayersInSlot(5, Team.1).setWeapon(1)
        else:
            getPlayersInSlot(5, Team.1).setWeapon(2)


rule "副按钮——开关视线可视化":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(32.27, 4.39, 19.93), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(32.27, 4.39, 19.93)), null, eventPlayer, false).getHitPosition()) <= 0.4
    @Condition jineng == true
    
    if shixian == false:
        shixian = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已开启视线可视化")
    else:
        shixian = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已关闭视线可视化")


rule "视线":
    @Event eachPlayer
    @Team 2
    
    createBeam([player for player in getAllPlayers() if jineng == true and shixian == true], Beam.TORBJORN_TURRET_SIGHT, eventPlayer.getEyePosition(), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 100, getAllPlayers(), eventPlayer, true).getHitPosition(), Color.WHITE, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)


rule "视线":
    @Event eachPlayer
    @Team 1
    @Slot 5
    
    createBeam([player for player in getAllPlayers() if jineng == true and shixian == true], Beam.MERCY_HEAL, eventPlayer.getEyePosition(), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 100, getAllPlayers(), eventPlayer, true).getHitPosition(), Color.WHITE, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)


rule "副按钮——技能1":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(35.27, 2, 18.29), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(35.27, 2, 18.29)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if youjun == false:
        getPlayers(Team.2).forceButtonPress(Button.ABILITY_1)
    else:
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].forceButtonPress(Button.ABILITY_1)


rule "副按钮——技能2":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(35.91, 2, 18.75), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(35.91, 2, 18.75)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if youjun == false:
        getPlayers(Team.2).forceButtonPress(Button.ABILITY_2)
    else:
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].forceButtonPress(Button.ABILITY_2)


rule "副按钮——终极技能":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(36.54, 2, 19.21), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(36.54, 2, 19.21)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if youjun == false:
        getPlayers(Team.2).forceButtonPress(Button.ULTIMATE)
    else:
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].forceButtonPress(Button.ULTIMATE)


rule "机器人——大招充能":
    @Event eachPlayer
    @Team 2
    @Condition eventPlayer.getUltCharge() < 100
    
    eventPlayer.setUltCharge(100)
    wait(0.1, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "副按钮——右键":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(37.82, 2, 20.11), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(37.82, 2, 20.11)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if youjun == false:
        if youjian:
            getPlayers(Team.2).stopForcingButton(Button.SECONDARY_FIRE)
            youjian = false
        else:
            #getPlayers(Team.2).startForcingButton(Button.SECONDARY_FIRE)
            youjian = true
    else:
        if youjian:
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopForcingButton(Button.SECONDARY_FIRE)
            youjian = false
        else:
            #[i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].startForcingButton(Button.SECONDARY_FIRE)
            youjian = true


rule "副副按钮——使用右键(短按)":
    @Event eachPlayer
    @Team 1
    @Condition youjian == false
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(38.2, 2, 19.55), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(38.2, 2, 19.55)), null, eventPlayer, false).getHitPosition()) <= 0.14
    
    if youjun == false:
        getPlayers(Team.2).forceButtonPress(Button.SECONDARY_FIRE)
    else:
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].forceButtonPress(Button.SECONDARY_FIRE)


rule "副按钮——左键":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(37.18, 2, 19.66), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(37.18, 2, 19.66)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if youjun == false:
        if zuojian:
            getPlayers(Team.2).stopForcingButton(Button.PRIMARY_FIRE)
            zuojian = false
        else:
            #getPlayers(Team.2).startForcingButton(Button.PRIMARY_FIRE)
            zuojian = true
    else:
        if zuojian:
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopForcingButton(Button.PRIMARY_FIRE)
            zuojian = false
        else:
            #[i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].startForcingButton(Button.PRIMARY_FIRE)
            zuojian = true


rule "副副按钮——使用左键(短按)":
    @Event eachPlayer
    @Team 1
    @Condition zuojian == false
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(37.57, 2, 19.1), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(37.57, 2, 19.1)), null, eventPlayer, false).getHitPosition()) <= 0.14
    
    if youjun == false:
        getPlayers(Team.2).forceButtonPress(Button.PRIMARY_FIRE)
    else:
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].forceButtonPress(Button.PRIMARY_FIRE)


rule "副按钮——重置":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(38.45, 2, 20.58), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(38.45, 2, 20.58)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if youjun == false:
        zhunxing_shiliang = vect(34.24, 2.14, 22.97)
        if getPlayers(Team.2) in getPlayersInRadius(vect(34.24, 2.14, 22.97), 0.1, Team.ALL):
            goto lbl_0
        playEffect(getAllPlayers(), DynamicEffect.GOOD_PICKUP_EFFECT, Color.WHITE, getPlayers(Team.2), 1)
        lbl_0:
        getPlayers(Team.2).teleport(vect(34.24, 2.14, 22.97))
        getPlayers(Team.2).setFacing(vect(0.58, 0, -0.82), Relativity.TO_WORLD)
    else:
        zhunxing_shiliang2 = vect(34.24, 2.14, 22.97)
        if [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()] in getPlayersInRadius(vect(34.24, 2.14, 22.97), 0.1, Team.ALL):
            goto lbl_1
        playEffect(getAllPlayers(), DynamicEffect.GOOD_PICKUP_EFFECT, Color.WHITE, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], 1)
        lbl_1:
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].teleport(vect(34.24, 2.14, 22.97))
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].setFacing(vect(0.58, 0, -0.82), Relativity.TO_WORLD)


rule "副按钮——蹲下":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(34.71, 2.91, 26.3), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(34.71, 2.91, 26.3)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    tiaoyue = false
    getPlayers(Team.2).stopForcingButton(Button.JUMP)
    if dunxia == false:
        dunxia = true
        if youjun == true:
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].startForcingButton(Button.CROUCH)
        else:
            getPlayers(Team.2).startForcingButton(Button.CROUCH)
    else:
        dunxia = false
        if youjun == true:
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopForcingButton(Button.CROUCH)
        else:
            getPlayers(Team.2).stopForcingButton(Button.CROUCH)


rule "副按钮——跳跃":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(31.45, 2.91, 23.99), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(31.45, 2.91, 23.99)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    dunxia = false
    getPlayers(Team.2).stopForcingButton(Button.CROUCH)
    if dunxia == false:
        tiaoyue = true
        if youjun == true:
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].startForcingButton(Button.JUMP)
        else:
            getPlayers(Team.2).startForcingButton(Button.JUMP)
    else:
        tiaoyue = false
        if youjun == true:
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopForcingButton(Button.JUMP)
        else:
            getPlayers(Team.2).stopForcingButton(Button.JUMP)


rule "机器人——停止按下跳跃":
    @Event eachPlayer
    @Condition (getPlayers(Team.2).isOnGround() or [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].isOnGround() and youjun == true) == true
    
    tiaoyue = false
    getPlayers(Team.2).stopForcingButton(Button.JUMP)
    if youjun != true:
        goto lbl_0
    [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopForcingButton(Button.JUMP)
    lbl_0:


rule "副按钮——换弹":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(34.12, 6, 17.06), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(34.12, 6, 17.06)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if youjun == false:
        getPlayers(Team.2).forceButtonPress(Button.RELOAD)
    else:
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].forceButtonPress(Button.RELOAD)


rule "副按钮——近战":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(34.12, 5.2, 17.06), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(34.12, 5.2, 17.06)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if youjun == false:
        getPlayers(Team.2).forceButtonPress(Button.MELEE)
    else:
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].forceButtonPress(Button.MELEE)


rule "副按钮——互动":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(34.12, 4.4, 17.06), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(34.12, 4.4, 17.06)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if youjun == false:
        getPlayers(Team.2).forceButtonPress(Button.INTERACT)
    else:
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].forceButtonPress(Button.INTERACT)


rule "机器人——朝玩家移动":
    @Event eachPlayer
    @Team 2
    @Condition wj != false
    @Condition eventPlayer in getPlayersInRadius(wj.zhunxing, 0.2, Team.ALL) == false
    
    if youjun != true:
        goto lbl_0
    [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].startThrottleInDirection(directionTowards(getPlayersInSlot(5, Team.1), wj.zhunxing), 1, Relativity.TO_WORLD)
    lbl_0:
    if youjun != false:
        goto lbl_1
    eventPlayer.startThrottleInDirection(directionTowards(eventPlayer, wj.zhunxing), 1, Relativity.TO_WORLD)
    lbl_1:
    wait(0.1, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "玩家操作——长按互动键取消移动":
    @Event eachPlayer
    @Condition wj.isHoldingButton(Button.INTERACT) == true
    @Condition wj == eventPlayer
    
    wait(0.5, Wait.ABORT_WHEN_FALSE)
    if youjun == true:
        zhunxing_shiliang2 = evalOnce(eventPlayer.zhunxing)
    elif youjun == false:
        zhunxing_shiliang = evalOnce(eventPlayer.zhunxing)
    wj = false
    if youjun != true:
        goto lbl_0
    [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopThrottleInDirection()
    lbl_0:
    if youjun != false:
        goto lbl_1
    getPlayers(Team.2).stopThrottleInDirection()
    lbl_1:
    smallMessage(getAllPlayers(), "  已关闭移动跟随准星")
    destroyHudText(eventPlayer.wwenben[11])


rule "机器人——距离太小停止移动":
    @Event eachPlayer
    @Team 2
    @Condition wj != false
    @Condition eventPlayer in getPlayersInRadius(wj.zhunxing, 0.2, Team.ALL) == true
    
    getPlayers(Team.2).stopThrottleInDirection()
    wait(0.1, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "副按钮——看向准星位置":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(34.12, 2.8, 17.06), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(34.12, 2.8, 17.06)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if yidong == false:
        if chaoxiang == false:
            hudSubtext(eventPlayer, "\n \n \n \n \n \n \n \n \n \n \n【长按 [{0}] 取消视角跟随】".format(inputBindingString(Button.MELEE)), HudPosition.TOP, 0, Color.YELLOW, HudReeval.VISIBILITY_AND_STRING)
            eventPlayer.wwenben[10] = getLastCreatedText()
            chaoxiang = eventPlayer
            smallMessage(eventPlayer, "  已开启视角跟随准星")
        else:
            chaoxiang = false
            smallMessage(getAllPlayers(), "  已关闭视角跟随准星")
            destroyHudText(eventPlayer.wwenben[10])
    else:
        smallMessage(eventPlayer, "机器人随机移动中，无法控制朝向")
        playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, eventPlayer, 150)


rule "副按钮——朝准星位置移动":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition jineng == true
    @Condition distance(vect(34.12, 3.6, 17.06), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(34.12, 3.6, 17.06)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if wj == false:
        hudSubtext(eventPlayer, "\n \n \n \n \n \n \n \n \n \n \n【长按 [{1}] 使其传送至准星】\n 【长按 [{0}] 取消移动跟随】".format(inputBindingString(Button.INTERACT), inputBindingString(Button.RELOAD)), HudPosition.TOP, 0, Color.YELLOW, HudReeval.VISIBILITY_AND_STRING)
        eventPlayer.wwenben[11] = getLastCreatedText()
        wj = eventPlayer
        smallMessage(eventPlayer, "  已开启移动跟随准星")
    else:
        if youjun != true:
            goto lbl_0
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopThrottleInDirection()
        lbl_0:
        if youjun != false:
            goto lbl_1
        getPlayers(Team.2).stopThrottleInDirection()
        lbl_1:
        wj = false
        smallMessage(getAllPlayers(), "  已关闭移动跟随准星")
        destroyHudText(eventPlayer.wwenben[11])


rule "检测准星位置":
    @Event eachPlayer
    @Condition wj == eventPlayer
    
    eventPlayer.zhunxing = raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 100, null, eventPlayer, true).getHitPosition()
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "设置准星位置":
    @Event eachPlayer
    @Condition chaoxiang == eventPlayer
    
    eventPlayer.zhunxing2 = raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 100, null, eventPlayer, true).getHitPosition()
    wait()
    if ruleCondition:
        loop()


rule "设置面朝方向":
    @Event eachPlayer
    @Team 2
    @Condition chaoxiang != false
    
    if youjun != true:
        goto lbl_0
    [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].setFacing(directionTowards([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getEyePosition(), chaoxiang.zhunxing2), Relativity.TO_WORLD)
    lbl_0:
    zhunxing_chaoxiang2 = [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getFacingDirection()
    if youjun != false:
        goto lbl_1
    eventPlayer.setFacing(directionTowards(eventPlayer.getEyePosition(), chaoxiang.zhunxing2), Relativity.TO_WORLD)
    lbl_1:
    zhunxing_chaoxiang = eventPlayer.getFacingDirection()
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()
    zhunxing_chaoxiang = eventPlayer.getFacingDirection()


rule "长按近战取消朝向":
    @Event eachPlayer
    @Team 1
    @Condition chaoxiang.isHoldingButton(Button.MELEE) == true
    @Condition chaoxiang == eventPlayer
    
    wait(0.5, Wait.ABORT_WHEN_FALSE)
    chaoxiang = false
    smallMessage(getAllPlayers(), "  已关闭朝向跟随准星")
    destroyHudText(eventPlayer.wwenben[10])


rule "退出比赛后取消朝向":
    @Event playerLeft
    @Team 1
    @Condition chaoxiang == eventPlayer
    
    getPlayers(Team.2).stopFacing()
    chaoxiang = false
    smallMessage(getAllPlayers(), "  已关闭朝向跟随准星")
    destroyHudText(eventPlayer.wwenben[10])


rule "退出比赛后取消移动":
    @Event playerLeft
    @Team 1
    @Condition wj == eventPlayer
    
    wj = false
    smallMessage(getAllPlayers(), "  已关闭移动跟随准星")
    destroyHudText(eventPlayer.wwenben[11])
    getAllPlayers().stopThrottleInDirection()


rule "伤害测试功能":
    @Disabled
    @Delimiter
    


rule "主按钮——开关伤害测试功能":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(32.27, 6.79, 19.93), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(32.27, 6.79, 19.93)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if shanghaiceshi == false:
        #destroyInWorldText(wenben[2])
        #wait()
        #createInWorldText(getAllPlayers(), "开启 <数据测试> 功能", vect(32.88, 6.79, 20.38), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        #wenben[2] = getLastCreatedText()
        shanghaiceshi = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已开启 <数据测试> 功能")
        if youjun == false:
            goto lbl_0
        wait(0.25)
        #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
        #wait(0.5)
        damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getHealth() - 1)
        smallMessage(eventPlayer, "检测到<数据测试>已开启，已自动对机器人造成最高伤害")
        lbl_0:
    else:
        #destroyInWorldText(wenben[2])
        #wait()
        #createInWorldText(getAllPlayers(), "关闭 <数据测试> 功能", vect(32.88, 6.79, 20.38), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        #wenben[2] = getLastCreatedText()
        shanghaiceshi = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已关闭 <数据测试> 功能")
        stopChasingVariable(T)
        shijian = false
        T = 0
        U = 0
        V = 0
        X = 0
        W = 0
        dengdai = false
        destroyInWorldText(wenben[3])
        wait()
        createInWorldText(getAllPlayers() if shanghaiceshi == true else [], "高倍HP", vect(36.15, 2.91, 26.04), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        wenben[3] = getLastCreatedText()
        getPlayers(Team.2).setMaxHealth(100)
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].setMaxHealth(100)
        HP = false
        #playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        #smallMessage(eventPlayer, "  机器人的生命已调至 100%")
        if guding == true:
            guding = false
            getPlayers(Team.2).setKnockbackReceived(100)


rule "副按钮——无击退":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(32.27, 5.59, 19.93), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(32.27, 5.59, 19.93)), null, eventPlayer, false).getHitPosition()) <= 0.4
    @Condition shanghaiceshi == true
    
    if guding == false:
        guding = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已开启无击退")
        if youjun == false:
            getPlayers(Team.2).teleport(vect(34.24, 2.14, 22.97))
        else:
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].teleport(vect(34.24, 2.14, 22.97))
        if youjun == false:
            getPlayers(Team.2).setKnockbackReceived(0)
        else:
            getPlayersInSlot(5, Team.1).setKnockbackReceived(0)
    else:
        guding = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已关闭无击退")
        getPlayers(Team.2).stopForcingPosition()
        if youjun == false:
            getPlayers(Team.2).setKnockbackReceived(100)
        else:
            getPlayersInSlot(5, Team.1).setKnockbackReceived(100)


rule "玩家受到伤害开始计时":
    @Event playerTookDamage
    @Team 2
    @Condition shanghaiceshi == true
    @Condition dengdai == false
    @Condition youjun == false
    @Condition eventPlayer in getPlayersInRadius(vect(79.057, -2.695, 60.816), 1, Team.ALL) == false
    
    dengdai = true
    chaseAtRate(T, 10000, 1)
    wait(10000, Wait.ABORT_WHEN_FALSE)


rule "玩家受到伤害总计伤害":
    @Event playerTookDamage
    @Team 2
    @Condition shanghaiceshi == true
    @Condition youjun == false
    @Condition eventPlayer in getPlayersInRadius(vect(79.057, -2.695, 60.816), 1, Team.ALL) == false
    
    U += eventDamage
    shijian = true


rule "玩家受到伤害计算上次伤害量":
    @Event playerTookDamage
    @Team 2
    @Condition shanghaiceshi == true
    @Condition youjun == false
    @Condition eventPlayer in getPlayersInRadius(vect(79.057, -2.695, 60.816), 1, Team.ALL) == false
    
    X = T
    V = eventDamage
    T1 = evalOnce(T)


rule "玩家受到伤害后计算每秒伤害":
    @Event playerTookDamage
    @Team 2
    @Condition shanghaiceshi == true
    @Condition youjun == false
    @Condition eventPlayer in getPlayersInRadius(vect(79.057, -2.695, 60.816), 1, Team.ALL) == false
    
    W = U / X


rule "开关最大生命":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition shanghaiceshi == true
    @Condition distance(vect(36.15, 2.91, 26.04), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(36.15, 2.91, 26.04)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if HP == false:
        destroyInWorldText(wenben[3])
        wait()
        createInWorldText(getAllPlayers() if shanghaiceshi == true else [], "100%HP", vect(36.15, 2.91, 26.04), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        wenben[3] = getLastCreatedText()
        if youjun == false:
            getPlayers(Team.2).setMaxHealth(abs(100000))
        else:
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].setMaxHealth(abs(100000))
        HP = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  机器人的生命已调至 100000%")
        wait(0.03)
        heal(getPlayers(Team.2), null, 1000000)
    else:
        destroyInWorldText(wenben[3])
        wait()
        createInWorldText(getAllPlayers() if shanghaiceshi == true else [], "高倍HP", vect(36.15, 2.91, 26.04), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        wenben[3] = getLastCreatedText()
        if youjun == false:
            getPlayers(Team.2).setMaxHealth(100)
        else:
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].setMaxHealth(100)
        HP = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  机器人的生命已调至 100%")


rule "治疗":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition shanghaiceshi == true
    @Condition distance(vect(37.31, 2.91, 24.4), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(37.31, 2.91, 24.4)), null, eventPlayer, false).getHitPosition()) <= 0.4
    @Condition youjun == false
    
    smallMessage(eventPlayer, "  已治疗机器人")
    heal(getPlayers(Team.2), null, 1000000)


rule "清空":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition shanghaiceshi == true
    @Condition distance(vect(38.46, 2.91, 22.77), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(38.46, 2.91, 22.77)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    stopChasingVariable(T)
    shijian = false
    T1 = 0
    T = 0
    U = 0
    V = 0
    X = 0
    W = 0
    stopChasingVariable(T)
    dengdai = false
    if youjun == false:
        smallMessage(getAllPlayers(), "  已清空伤害测试数据")
    else:
        smallMessage(getAllPlayers(), "  已清空治疗测试数据")


rule "随机移动":
    @Disabled
    @Delimiter
    


rule "主按钮——随机移动":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(31.13, 6.79, 21.54), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(31.13, 6.79, 21.54)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if yidong == false:
        chaoxiang = false
        destroyHudText(eventPlayer.wwenben[10])
        #destroyInWorldText(wenben[4])
        #wait()
        #createInWorldText(getAllPlayers() if yidong == true else [], "关闭 <随机移动> 功能", vect(31.74, 6.79, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        #wenben[4] = getLastCreatedText()
        yidong = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已开启 <随机移动> 功能")
    else:
        getPlayers(Team.2).stopThrottleInDirection()
        #destroyInWorldText(wenben[4])
        #wait()
        #createInWorldText(getAllPlayers() if yidong == false else [], "开启 <随机移动> 功能", vect(31.74, 6.79, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        #wenben[4] = getLastCreatedText()
        yidong = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已关闭 <随机移动> 功能")
        getPlayers(Team.2).stopFacing()
        getPlayers(Team.2).stopThrottleInDirection()
        getPlayers(Team.2).stopForcingButton(Button.PRIMARY_FIRE)
        getPlayers(Team.2).stopForcingButton(Button.SECONDARY_FIRE)
        if youjun == false:
            goto lbl_0
        getPlayersInSlot(5, Team.1).stopFacing()
        getPlayersInSlot(5, Team.1).stopThrottleInDirection()
        getPlayersInSlot(5, Team.1).stopForcingButton(Button.PRIMARY_FIRE)
        getPlayersInSlot(5, Team.1).stopForcingButton(Button.SECONDARY_FIRE)
        lbl_0:
        wait(0.1)
        getPlayers(Team.2).stopThrottleInDirection()
        getPlayers(Team.2).stopForcingButton(Button.PRIMARY_FIRE)
        getPlayers(Team.2).stopForcingButton(Button.SECONDARY_FIRE)
        if youjun == false:
            goto lbl_1
        getPlayersInSlot(5, Team.1).stopFacing()
        getPlayersInSlot(5, Team.1).stopThrottleInDirection()
        getPlayersInSlot(5, Team.1).stopForcingButton(Button.PRIMARY_FIRE)
        getPlayersInSlot(5, Team.1).stopForcingButton(Button.SECONDARY_FIRE)
        lbl_1:
    if youjun == false:
        goto lbl_2
    if yidong == false:
        goto lbl_3
    #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
    #wait(0.5)
    damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getHealth() - 1)
    smallMessage(getAllPlayers(), "检测到<随机移动>已开启，已自动对机器人造成最高伤害，以方便您训练治疗")
    lbl_2:
    lbl_3:


rule "副按钮——蹲跳":
    @Event eachPlayer
    @Team 1
    @Condition yidong == true
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(31.13, 5.59, 21.54), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(31.13, 5.59, 21.54)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if dun_tiao == false:
        destroyInWorldText(wenben[5])
        wait()
        createInWorldText(getAllPlayers() if yidong == true and dun_tiao == true else [], "蹲下 / 跳跃", vect(31.74, 5.59, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        wenben[5] = getLastCreatedText()
        dun_tiao = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已开启 蹲 / 跳")
    else:
        destroyInWorldText(wenben[5])
        wait()
        createInWorldText(getAllPlayers() if yidong == true and dun_tiao == false else [], "蹲下 / 跳跃", vect(31.74, 5.59, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        wenben[5] = getLastCreatedText()
        dun_tiao = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已关闭 蹲 / 跳")


rule "副按钮——技能":
    @Event eachPlayer
    @Team 1
    @Condition yidong == true
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(31.13, 4.39, 21.54), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(31.13, 4.39, 21.54)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if jin_eng == false:
        destroyInWorldText(wenben[6])
        wait()
        createInWorldText(getAllPlayers() if yidong == true and jin_eng == true else [], "技能1 / 技能2", vect(31.74, 4.39, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        wenben[6] = getLastCreatedText()
        jin_eng = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已开启 技能1 / 技能2")
    else:
        destroyInWorldText(wenben[6])
        wait()
        createInWorldText(getAllPlayers() if yidong == true and jin_eng == false else [], "技能1 / 技能2", vect(31.74, 4.39, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        wenben[6] = getLastCreatedText()
        jin_eng = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已关闭 技能1 / 技能2")


rule "副按钮——左右键":
    @Event eachPlayer
    @Team 1
    @Condition yidong == true
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(31.13, 3.19, 21.54), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(31.13, 3.19, 21.54)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if zuo_you == false:
        destroyInWorldText(wenben[7])
        wait()
        createInWorldText(getAllPlayers() if yidong == true and zuo_you == true else [], "左键 / 右键", vect(31.74, 3.19, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        wenben[7] = getLastCreatedText()
        zuo_you = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已开启 左键 / 右键")
    else:
        destroyInWorldText(wenben[7])
        wait()
        createInWorldText(getAllPlayers() if yidong == true and zuo_you == false else [], "左键 / 右键", vect(31.74, 3.19, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        wenben[7] = getLastCreatedText()
        zuo_you = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已关闭 左键 / 右键")
        getPlayers(Team.2).stopForcingButton(Button.PRIMARY_FIRE)
        getPlayers(Team.2).stopForcingButton(Button.SECONDARY_FIRE)
        if youjun == false:
            goto lbl_0
        getPlayersInSlot(5, Team.1).stopForcingButton(Button.PRIMARY_FIRE)
        getPlayersInSlot(5, Team.1).stopForcingButton(Button.SECONDARY_FIRE)
        lbl_0:


rule "视角":
    @Disabled
    @Delimiter
    


rule "第三人称":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition eventPlayer in getPlayersInRadius(vect(46.98, 1, 44.58), 1.3, Team.ALL) == true
    
    if eventPlayer.D == 0:
        smallMessage(eventPlayer, "  当前视角模式: 第三人称")
        wait(0.3)
        eventPlayer.D = 1
        eventPlayer.startCamera(raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + Vector.UP * 0.5 - eventPlayer.getFacingDirection() * 2, getAllPlayers(), eventPlayer, true).getHitPosition(), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 1000, getAllPlayers(), eventPlayer, true).getHitPosition(), 40)
    elif eventPlayer.D == 1:
        smallMessage(eventPlayer, "  当前视角模式: 第三人称 (远距离)")
        wait(0.3)
        eventPlayer.startCamera(raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + Vector.UP - eventPlayer.getFacingDirection() * 3.3, getAllPlayers(), eventPlayer, true).getHitPosition() - eventPlayer.getFacingDirection() * 0.2, raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 1000, getAllPlayers(), eventPlayer, true).getHitPosition(), 40)
        eventPlayer.D = 2
    elif eventPlayer.D == 2:
        smallMessage(eventPlayer, "  当前视角模式: 越肩视角")
        wait(0.3)
        eventPlayer.startCamera(raycast(worldVector(vect(0, 1.6, -0.3), eventPlayer, Transform.ROTATION_AND_TRANSLATION), worldVector(vect(-0.61, 1.6, -0.3), eventPlayer, Transform.ROTATION_AND_TRANSLATION) + eventPlayer.getFacingDirection() * -0.75, null, eventPlayer, false).getHitPosition(), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 30, getPlayers(getOppositeTeam(eventPlayer.getTeam())), eventPlayer, true).getHitPosition(), 45)
        eventPlayer.D = 3
    elif eventPlayer.D == 3:
        smallMessage(eventPlayer, "  当前视角模式: 越肩视角 (高)")
        wait(0.3)
        eventPlayer.D = 4
        eventPlayer.startCamera(raycast(worldVector(vect(0, 1.6, -0.3), eventPlayer, Transform.ROTATION_AND_TRANSLATION), worldVector(vect(-0.61, 2.2, -0.3), eventPlayer, Transform.ROTATION_AND_TRANSLATION) + eventPlayer.getFacingDirection() * -0.75, null, eventPlayer, false).getHitPosition(), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 30, getPlayers(getOppositeTeam(eventPlayer.getTeam())), eventPlayer, true).getHitPosition(), 45)
    elif eventPlayer.D == 4:
        smallMessage(eventPlayer, "  当前视角模式: 第二人称")
        wait(0.3)
        eventPlayer.D = 5
        eventPlayer.startCamera(raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + vect(0, 0.001, 0) + eventPlayer.getFacingDirection() * 2, getAllPlayers(), getAllPlayers(), false).getHitPosition(), eventPlayer.getEyePosition(), 50)
    elif eventPlayer.D == 5:
        smallMessage(eventPlayer, "  当前视角模式: 第二人称 (远距离)")
        wait(0.3)
        eventPlayer.D = 6
        eventPlayer.startCamera(raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + Vector.UP * 0.001 - eventPlayer.getFacingDirection() * -3.3, getAllPlayers(), eventPlayer, true).getHitPosition() - eventPlayer.getFacingDirection() * 0.2, eventPlayer.getEyePosition(), 40)
    elif eventPlayer.D == 6:
        smallMessage(eventPlayer, "  当前视角模式: 第一人称 (默认)")
        wait(0.3)
        eventPlayer.D = 0
        eventPlayer.stopCamera()


rule "第一人称":
    @Event eachPlayer
    @Condition eventPlayer.D != 0
    @Condition eventPlayer.isCommunicating(Comms.ACKNOWLEDGE) == true
    
    smallMessage(eventPlayer, "  当前视角模式: 第一人称 (默认)")
    wait(0.3)
    eventPlayer.D = 0
    eventPlayer.stopCamera()
    eventPlayer.setAimSpeed(100)
    eventPlayer.stopTransformingThrottle()


rule "更好的第三人称——由Awe制作 (Violet#14795)":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition eventPlayer in getPlayersInRadius(vect(50.75, 1, 43.87), 1.3, Team.ALL) == true
    
    if eventPlayer.D != 7:
        eventPlayer.weineng = eventPlayer.getFacingDirection()
        eventPlayer.setAimSpeed(10)
        #eventPlayer.startCamera(raycast(updateEveryFrame(eventPlayer.getEyePosition()), updateEveryFrame(eventPlayer.getEyePosition()) + evalOnce(camera_offset.z) * eventPlayer.getFacingDirection() + evalOnce(camera_offset.x) * normalize(crossProduct(Vector.UP, eventPlayer.getFacingDirection())) + evalOnce(camera_offset.y) * normalize(crossProduct(eventPlayer.getFacingDirection(), normalize(crossProduct(Vector.UP, eventPlayer.getFacingDirection())))), null, eventPlayer, true).getHitPosition(), updateEveryFrame(updateEveryFrame(eventPlayer.getEyePosition()) + eventPlayer.getFacingDirection() * 50), 100)
        #AG = directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng))))
        #eventPlayer.startCamera(raycast(updateEveryFrame(eventPlayer.getEyePosition()), updateEveryFrame(eventPlayer.getEyePosition()) + (evalOnce(camera_offset.z) * (directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng)))))) + (evalOnce(camera_offset.x) * (normalize(crossProduct(Vector.UP, directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng)))))))) + (evalOnce(camera_offset.y) * (normalize(crossProduct(directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng)))), normalize(crossProduct(Vector.UP, directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng)))))))))), null, eventPlayer, true).getHitPosition(), updateEveryFrame(updateEveryFrame(eventPlayer.getEyePosition()) + ((directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng))))) * 50)), 100)
        eventPlayer.startCamera(raycast(updateEveryFrame(eventPlayer.getEyePosition()), updateEveryFrame(eventPlayer.getEyePosition()) + evalOnce(camera_offset.z) * eventPlayer.weineng + evalOnce(camera_offset.x) * normalize(crossProduct(Vector.UP, eventPlayer.weineng)) + evalOnce(camera_offset.y) * normalize(crossProduct(eventPlayer.weineng, normalize(crossProduct(Vector.UP, eventPlayer.weineng)))), null, eventPlayer, true).getHitPosition() if eventPlayer.BB else raycast(updateEveryFrame(eventPlayer.getEyePosition()), updateEveryFrame(eventPlayer.getEyePosition()) + (evalOnce(camera_offset.z) * (directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng)))))) + (evalOnce(camera_offset.x) * (normalize(crossProduct(Vector.UP, directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng)))))))) + (evalOnce(camera_offset.y) * (normalize(crossProduct(directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng)))), normalize(crossProduct(Vector.UP, directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng)))))))))), null, eventPlayer, true).getHitPosition(), updateEveryFrame(updateEveryFrame(eventPlayer.getEyePosition()) + eventPlayer.weineng * 50) if eventPlayer.BB else updateEveryFrame(updateEveryFrame(eventPlayer.getEyePosition()) + ((directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng))))) * 50)), 100)
        eventPlayer.startTransformingThrottle(1, 1, directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng)))))
        smallMessage(eventPlayer, "  当前视角模式: 更好的第三人称")
        eventPlayer.D = 7
    else:
        eventPlayer.setAimSpeed(100)
        smallMessage(eventPlayer, "已关闭更好的第三人称")
        eventPlayer.D = 0
        eventPlayer.stopTransformingThrottle()
        eventPlayer.stopCamera()


rule "视角矫正":
    @Event eachPlayer
    @Condition eventPlayer.D == 7
    @Condition (eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == true or eventPlayer.isHoldingButton(Button.INTERACT) == true) == true
    
    eventPlayer.weineng = directionFromAngles(horizontalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (horizontalAngleOfDirection(eventPlayer.getFacingDirection()) - horizontalAngleOfDirection(eventPlayer.weineng))), verticalAngleOfDirection(eventPlayer.getFacingDirection()) + (10 * (verticalAngleOfDirection(eventPlayer.getFacingDirection()) - verticalAngleOfDirection(eventPlayer.weineng))))
    eventPlayer.BB = true
    eventPlayer.startFacing(eventPlayer.weineng, 1000)
    wait(0.2)
    eventPlayer.stopFacing()
    eventPlayer.BB = false


rule "—————【测试靶场\"训练伙伴\"】 V3.0.6——作者：执行官塔萨达#5234——代码(国服):AAPPX————————————感谢文本修复：kite——————":
    hudText(getAllPlayers(), "", "●代码(国际服):RRRRE", "●代码(国服):AAPPX", HudPosition.LEFT, 0, Color.AQUA, Color.AQUA, Color.AQUA, HudReeval.VISIBILITY_AND_STRING)
    #createInWorldText(getPlayersInRadius(vect(54.565, 2.47, 42.147), 8, Team.ALL), "发送[需要治疗]可快捷换英雄", vect(52.16, 6, 28), 1.5, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    createInWorldText(getPlayersInRadius(vect(48.854, 2.3, 44.212), 16, Team.ALL), "发送<收到>可快捷切换第一人称", vect(49.094, 2.4, 45.661), 1.3, Clip.SURFACES, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    hudSubtext([player for player in getAllPlayers() if player.rizhi == true], "{0}".format("——欢迎查看【{1}执行官塔萨达#5234】的更新日志——".format(null, heroIcon(Hero.JUNO))), HudPosition.TOP, 0, Color.AQUA, HudReeval.VISIBILITY_AND_STRING)
    hudSubtext([player for player in getAllPlayers() if player.rizhi == true], "{0}".format("为确保您使用的是最新靶场的代码，更新该模式时我会将代码直接上传至 (国服)AAPPX 和 (国际服)RRRRE。"), HudPosition.TOP, 0, Color.AQUA, HudReeval.VISIBILITY_AND_STRING)
    hudSubtext([player for player in getAllPlayers() if player.rizhi == true], "{0}\n{1}".format("{0}使用时请直接导入代码以获取最新版本，存为预设可能无法同步更新。".format(iconString(Icon.WARNING)), " "), HudPosition.TOP, 0, Color.YELLOW, HudReeval.VISIBILITY_AND_STRING)
    #hudSubtext([player for player in getAllPlayers() if player.rizhi == true], "{0}\n{1}\n{2}".format("2025年8月10日23:23:19—测试靶场版本由2.7.8升至2.8.0\n1.【数据】里新增按钮【无击退】，开启后机器人将不会受到击退效果\n2.【威能】按钮修改了实现逻辑，不再有10s的内置CD\n ", "2025年8月12日18:31:57—测试靶场版本由2.8.0升至3.0.0\n1.新增双机器人按钮，可以同时存在一名友军机器人和敌军机器人，通过切换控制阵营可以分别对他们进行控制\n2.【技能-移动 】里，可长按[换弹]使机器人快捷传送至准星位置", "{0}\n{1}\n{2}".format("3.【技能】按钮系列里，优化了文本，使其更简洁\n4.在重生室内新增【更新日志】按钮，使用后可查看更新日志\n5.修复了猎空0CD模式下E技能冷却仍正常的问题\n ", "2025年8月13日00:12:40—测试靶场版本由3.0.0升至3.0.1\n1.修复了双机器人模式下，【技能-蹲】和【技能-跳】操控对象错误的问题\n2.修复了双机器人模式下，修复了未开启<移动>和<测试>时，友军机器人重生后血量为1的问题\n{0}".format("3.为防止回声和朱诺在0cd模式下无法取消技能引导，增加了0CD模式下回声和朱诺的shift的CD"), " \n2025年8月17日21:42:00—测试靶场由3.0.1升至3.0.2\n1.修复了【数据-无击退】的按钮在【数据】未开启时仍可以按的bug\n2.修复了在【双机器人】与【数据】同时开启的情况下，切换控制阵营时，【数据】的部分操作问题\n{0}".format(" \n{0}\n{1}\n{2}".format("2025年9月23日14:41:42—测试靶场版本由3.0.2升至3.0.3\n1.按【技能-重置】后会把机器人朝向也一起重置\n2.机器人若不在初始位置死亡，将他传送回设定的位置时，朝向将会恢复死亡前的朝向", "3.开启数据测试或测距仪时，新增数据：准星位置~眼睛位置的距离\n4.修复了开启数据测试时，按威能按钮会导致数据测试面板异常的问题", " \n2025年11月1日22:52:35——测试靶场版本由3.0.3升至3.0.4\n1.【数据-清空】里添加了新的副按钮，开启后在任意位置按互动键都会使测试数据清空\n2.修复了在原地改变机器人朝向后的机器人死亡后朝向不重置的问题")))), HudPosition.TOP, 0, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    hudSubheader([player for player in getAllPlayers() if player.rizhi == true], "{0}\r\n{1}\r\n{2}".format("{0}\r\n{1}\r\n{2}".format("{0}\r\n{1}\r\n{2}".format("2025年8月12日18:31:57—测试靶场版本由2.8.0升至3.0.0\r\n1.新增双机器人按钮，可以同时存在一名友军机器人和敌军机器人，通过切换控制阵营可以分别对他们进行控制\r\n2.【技能-移动 】里，可长按[换弹]使机器人快捷传送至准星位置", "3.【技能】按钮系列里，优化了文本，使其更简洁\r\n4.在重生室内新增【更新日志】按钮，使用后可查看更新日志\r\n5.修复了猎空0CD模式下E技能冷却仍正常的问题\r\n ", "2025年8月13日00:12:40—测试靶场版本由3.0.0升至3.0.1\r\n1.修复了双机器人模式下，【技能-蹲】和【技能-跳】操控对象错误的问题\r\n2.修复了双机器人模式下，修复了未开启<移动>和<测试>时，友军机器人重生后血量为1的问题\r"), "{0}\r\n{1}\r\n{2}".format("3.为防止回声和朱诺在0cd模式下无法取消技能引导，增加了0CD模式下回声和朱诺的shift的CD\r\n \r\n2025年8月17日21:42:00—测试靶场由3.0.1升至3.0.2\r\n1.修复了【数据-无击退】的按钮在【数据】未开启时仍可以按的bug\r", "2.修复了在【双机器人】与【数据】同时开启的情况下，切换控制阵营时，【数据】的部分操作问题\r\n \r\n2025年9月23日14:41:42—测试靶场版本由3.0.2升至3.0.3\r\n1.按【技能-重置】后会把机器人朝向也一起重置", "2.机器人若不在初始位置死亡，将他传送回设定的位置时，朝向将会恢复死亡前的朝向\r\n3.开启数据测试或测距仪时，新增数据：准星位置~眼睛位置的距离\r\n4.修复了开启数据测试时，按威能按钮会导致数据测试面板异常的问题"), "{0}\r\n{1}\r\n{2}".format(" \r\n2025年11月1日22:52:35——测试靶场版本由3.0.3升至3.0.4\r\n1.【数据-清空】里添加了新的副按钮，开启后在任意位置按互动键都会使测试数据清空", "2.修复了在原地改变机器人朝向后的机器人死亡后朝向不重置的问题\r\n3.开启【数据】时，如果准星位置距离眼睛位置大于100m将会显示\">100m\"而不是\"100m\"{0}\r\n ".format(null), "2025年11月10日18:45:08——测试靶场版本由3.0.4升至3.0.5\r\n1.按钮的颜色从白色改为灰色\r\n \r\n2026年1月6日21:58:09——测试靶场由3.0.5升至3.0.6\r\n1.修复了双机器人模式下操控友方单位时，威能按钮失效的问题")), "{0}\r\n{1}\r\n{2}".format("{0}\r\n{1}\r\n{2}".format("2.重生室内新增按钮【传送】，按下该按钮后可快捷传送至训练伙伴前\r\n3.隐藏了[需要治疗]换英雄的提示文本\r\n4.室外部分新增【威能】按钮，功能与室内的【威能】一致\r\n5.修复了小概率情况下，关闭移动后机器人仍会移动的问题", "", ""), "{0}\r\n{1}\r\n{2}".format("", "", ""), "{0}\r\n{1}\r\n{2}".format("", "", "")), "{0}\r\n{1}\r\n{2}".format("{0}\r\n{1}\r\n{2}".format("", "", ""), "{0}\r\n{1}\r\n{2}".format("", "", ""), "{0}\r\n{1}\r\n{2}".format("", "", ""))), HudPosition.TOP, 0, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)


rule "——作者(B站id)：LYHPI————讨论群：760414592———有事欢迎私信或加Q私聊——欢迎提供建议——若有bug也欢迎反馈—————上次更新时间：——2026年1月6日21:58:09————":
    @Delimiter
    


rule "——工坊作者勤勤恳恳敲代码更新便捷的自定义模式，没有一丝回报，都是在为爱发电，这个世界需要更多的英雄！所以请不要删除这三条信\z息，真的很感谢你亲爱的————————————":
    @Delimiter
    


rule "——————————————————————————特别感谢周美灵是我大姐头的鼎力支持！——————————————":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getAltitude() >= 2
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.startForcingButton(Button.JUMP)


rule "随机移动":
    @Disabled
    @Delimiter
    


rule "主按钮——切换友军机器人":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(32.27, 11.49, 19.93), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(32.27, 11.49, 19.93)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if wj == false and chaoxiang == false:
        if shanghaiceshi and true:
            shanghaiceshi = false
            stopChasingVariable(T)
            shijian = false
            T = 0
            U = 0
            V = 0
            X = 0
            W = 0
            dengdai = false
            destroyInWorldText(wenben[3])
            wait()
            createInWorldText(getAllPlayers() if shanghaiceshi == true else [], "高倍HP", vect(36.15, 2.91, 26.04), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
            wenben[3] = getLastCreatedText()
            getPlayers(Team.2).setMaxHealth(100)
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].setMaxHealth(100)
            HP = false
            wait(0.05)
            shanghaiceshi = true
            #if youjun == false:
            #                goto lbl_0
            #wait(0.25)
            #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
            #wait(0.5)
            #damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getHealth() - 1)
            #smallMessage(eventPlayer, "检测到<数据测试>已开启，已自动对机器人造成最高伤害")
            lbl_0:
        guding = false
        getPlayers(Team.2).setKnockbackReceived(100)
        getPlayersInSlot(5, Team.1).setKnockbackReceived(100)
        dunxia = false
        tiaoyue = false
        youjian = false
        zuojian = false
        getPlayers(Team.2).stopForcingButton(Button.PRIMARY_FIRE)
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopForcingButton(Button.PRIMARY_FIRE)
        getPlayers(Team.2).stopForcingButton(Button.SECONDARY_FIRE)
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopForcingButton(Button.SECONDARY_FIRE)
        if youjun == false:
            if getNumberOfPlayers(Team.1) < 6:
                youjun = true
                playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
                smallMessage(eventPlayer, "  已切换为控制友军机器人")
                if shuang == false:
                    getPlayers(Team.2).setStatusEffect(null, Status.PHASED_OUT, 9999)
                    if yidong == true:
                        goto lbl_1
                    getPlayers(Team.2).teleport(vect(34.24, 2.14, 22.97))
                    lbl_1:
                    getPlayers(Team.2).stopForcingButton(Button.PRIMARY_FIRE)
                    getPlayers(Team.2).stopForcingButton(Button.SECONDARY_FIRE)
                    #wenben[4] = getLastCreatedText()
                    createDummy(getPlayers(Team.2).getHero(), Team.1, 5, vect(34.24, 2.14, 22.97), vect(0.58, 0, -0.82))
                if yidong == false and shanghaiceshi == false:
                    goto lbl_2
                wait(0.05)
                #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
                #wait(0.5)
                damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getHealth() - 1)
                if yidong == true and shanghaiceshi == true:
                    goto lbl_3
                if shanghaiceshi == false:
                    goto lbl_4
                smallMessage(getAllPlayers(), "检测到<数据测试>已开启，已自动对机器人造成最高伤害")
                lbl_4:
                if yidong == false:
                    goto lbl_5
                lbl_3:
                smallMessage(getAllPlayers(), "检测到<随机移动>已开启，已自动对机器人造成最高伤害，以方便您训练治疗")
                lbl_2:
                lbl_5:
            else:
                #destroyInWorldText(wenben[4])
                #wait()
                #createInWorldText([player for player in getAllPlayers() if yidong == false], l"", vect(31.74, 6.79, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING, Color.WHITE, SpecVisibility.DEFAULT)
                smallMessage(eventPlayer, "  队伍槽位已满, 无法添加友军机器人")
        else:
            youjun = false
            playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
            smallMessage(eventPlayer, "  已切换为控制敌军机器人")
            if shuang == false:
                #wenben[4] = getLastCreatedText()
                destroyDummy(Team.1, 5)
                wait(0.1)
                getPlayers(Team.2).setInvisibility(Invis.NONE)
                getPlayers(Team.2).clearStatusEffect(Status.PHASED_OUT)
        stopChasingVariable(T)
        shijian = false
        T = 0
        U = 0
        V = 0
        X = 0
        W = 0
        dengdai = false
        if youjun == true:
            getPlayers(Team.2).stopFacing()
            getPlayers(Team.2).stopThrottleInDirection()
            getPlayers(Team.2).stopForcingButton(Button.PRIMARY_FIRE)
            getPlayers(Team.2).stopForcingButton(Button.SECONDARY_FIRE)
            getPlayers(Team.2).stopForcingButton(Button.CROUCH)
            getPlayers(Team.2).stopForcingButton(Button.JUMP)
        else:
            getPlayersInSlot(5, Team.1).stopFacing()
            getPlayersInSlot(5, Team.1).stopThrottleInDirection()
            getPlayersInSlot(5, Team.1).stopForcingButton(Button.PRIMARY_FIRE)
            getPlayersInSlot(5, Team.1).stopForcingButton(Button.SECONDARY_FIRE)
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopForcingButton(Button.JUMP)
            [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].stopForcingButton(Button.CROUCH)
    elif wj == true and chaoxiang == false:
        smallMessage(getAllPlayers(), "正在操控移动跟随时，无法切换控制阵营")
        playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, eventPlayer, 50)
    elif wj == false and chaoxiang == true:
        smallMessage(getAllPlayers(), "正在操控朝向跟随，无法切换控制阵营")
        playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, eventPlayer, 50)
    elif wj == true and chaoxiang == true:
        smallMessage(getAllPlayers(), "正在操控朝向和移动跟随，无法切换控制阵营")
        playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, eventPlayer, 50)


rule "主按钮——双机器人":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(31.13, 11.49, 21.54), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(31.13, 11.49, 21.54)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if shuang == false:
        shuang = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已开启双机器人模式")
        if youjun == false:
            if getNumberOfPlayers(Team.1) < 6:
                createDummy(getPlayers(Team.2).getHero(), Team.1, 5, vect(34.24, 2.14, 22.97), vect(0.58, 0, -0.82))
            else:
                #destroyInWorldText(wenben[4])
                #wait()
                #createInWorldText([player for player in getAllPlayers() if yidong == false], l"", vect(31.74, 6.79, 21.98), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING, Color.WHITE, SpecVisibility.DEFAULT)
                smallMessage(eventPlayer, "队伍槽位已满, 无法添加友军机器人")
        else:
            getPlayers(Team.2).setInvisibility(Invis.NONE)
            getPlayers(Team.2).clearStatusEffect(Status.PHASED_OUT)
    else:
        shuang = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已关闭双机器人模式")
        if youjun == false:
            #wenben[4] = getLastCreatedText()
            destroyDummy(Team.1, 5)
        else:


rule "机器人动作1":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition youjun == false
    
    eventPlayer.startFacing(directionTowards(eventPlayer.getEyePosition(), ((sorted([player for player in getLivingPlayers(Team.1) if not player.isDummy()], lambda i: distance(i, eventPlayer)))[0]).getEyePosition()), 500)
    eventPlayer.startThrottleInDirection(Vector.LEFT, 1, Relativity.TO_PLAYER)
    wait(random.uniform(0.1, 1), Wait.ABORT_WHEN_FALSE)
    eventPlayer.startThrottleInDirection(Vector.RIGHT, 1, Relativity.TO_PLAYER)
    wait(random.uniform(0.1, 1), Wait.ABORT_WHEN_FALSE)
    if random.randint(1, 100) >= 5:
        goto lbl_0
    if dun_tiao == false:
        goto lbl_1
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_1:
    if eventPlayer.getHero() != Hero.ASHE:
        goto lbl_2
    #g规则
    async(Sub8_fast, AsyncBehavior.NOOP)
    lbl_0:
    lbl_2:
    if random.randint(1, 100) >= 10:
        goto lbl_3
    if dun_tiao == false:
        goto lbl_4
    eventPlayer.forceButtonPress(Button.CROUCH)
    #子
    lbl_3:
    lbl_4:
    Sub15__iaiaia()
    if ruleCondition:
        loop()
    if dun_tiao == false:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_5:


rule "机器人动作2":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition youjun == false
    
    if random.randint(1, 100) >= 33:
        goto lbl_0
    eventPlayer.startThrottleInDirection(Vector.LEFT, 1, Relativity.TO_PLAYER)
    wait(random.uniform(0.1, 1), Wait.ABORT_WHEN_FALSE)
    lbl_0:
    if random.randint(1, 100) >= 33:
        goto lbl_1
    eventPlayer.startThrottleInDirection(Vector.RIGHT, 1, Relativity.TO_PLAYER)
    wait(random.uniform(0.1, 1), Wait.ABORT_WHEN_FALSE)
    lbl_1:
    if random.randint(1, 100) >= 5:
        goto lbl_2
    if dun_tiao == false:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_2:
    lbl_3:
    if random.randint(1, 100) >= 10:
        goto lbl_4
    if dun_tiao == false:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.CROUCH)
    #子
    lbl_4:
    lbl_5:
    Sub15__iaiaia()
    wait(0.001, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "机器人动作3":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition youjun == false
    
    eventPlayer.startThrottleInDirection(Vector.LEFT, 1, Relativity.TO_PLAYER)
    wait(0.6, Wait.ABORT_WHEN_FALSE)
    eventPlayer.startThrottleInDirection(Vector.RIGHT, 1, Relativity.TO_PLAYER)
    wait(0.6, Wait.ABORT_WHEN_FALSE)
    if random.randint(1, 100) >= 5:
        goto lbl_0
    if dun_tiao == false:
        goto lbl_1
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_0:
    lbl_1:
    if random.randint(1, 100) >= 10:
        goto lbl_2
    if dun_tiao == false:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.CROUCH)
    #子
    lbl_2:
    lbl_3:
    Sub15__iaiaia()
    if ruleCondition:
        loop()


rule "机器人动作4":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition youjun == false
    
    if random.randint(1, 100) >= 33:
        goto lbl_0
    eventPlayer.startThrottleInDirection(Vector.LEFT, 1, Relativity.TO_PLAYER)
    wait(0.6, Wait.ABORT_WHEN_FALSE)
    lbl_0:
    if random.randint(1, 100) >= 33:
        goto lbl_1
    eventPlayer.startThrottleInDirection(Vector.RIGHT, 1, Relativity.TO_PLAYER)
    wait(0.6, Wait.ABORT_WHEN_FALSE)
    lbl_1:
    if random.randint(1, 100) >= 5:
        goto lbl_2
    if dun_tiao == false:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_2:
    lbl_3:
    if random.randint(1, 100) >= 10:
        goto lbl_4
    if dun_tiao == false:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.CROUCH)
    #子
    lbl_4:
    lbl_5:
    Sub15__iaiaia()
    wait(0.001, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "机器人-比较是否越界":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition youjun == false
    @Condition distance(eventPlayer, vect(34.24, 2.14, 22.97)) < 0.5
    
    eventPlayer.teleport(vect(40.869, 3.17, 14.074))
    if S == false:
        goto lbl_0
    eventPlayer.startForcingHero(random.choice(getAllHeroes()))
    lbl_0:
    wait(0.05)
    if ruleCondition:
        loop()


def Sub15__iaiaia():
    @Name "子程序-位移更改"
    
    #比较随机
    if random.randint(1, 2) == 1:
        #随机
        eventPlayer.startThrottleInDirection(evalOnce(directionFromAngles(random.randint(-180, 180), 0)), 1, Relativity.TO_WORLD)
        #数
        if AC_ai_as[0] == 1:
            #随机
            note_offon[8] = random.randint(1, 4)
            #end
        wait(random.uniform(0.25, 1), Wait.ABORT_WHEN_FALSE)
        #end


def Sub8_fast():
    @Name "子程序-快速左右蹲"
    
    #活
    while eventPlayer.isAlive():
        if dun_tiao == false:
            goto lbl_0
        #按
        eventPlayer.startForcingButton(Button.CROUCH)
        #等待
        lbl_0:
        wait(0.15)
        if dun_tiao == false:
            goto lbl_1
        #按
        eventPlayer.stopForcingButton(Button.CROUCH)
        #随机
        lbl_1:
        wait(random.uniform(0.1, 1))
        #end


rule "机器人-衰落保护":
    @Event eachPlayer
    @Condition eventPlayer.getPosition().y <= 0
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    
    if getPlayers(Team.2) in getPlayersInRadius(vect(34.24, 2.14, 22.97), 0.1, Team.ALL):
        goto lbl_0
    playEffect(getAllPlayers(), DynamicEffect.GOOD_PICKUP_EFFECT, Color.WHITE, getPlayers(Team.2), 1)
    lbl_0:
    eventPlayer.teleport(vect(40.869, 2, 14.074))


rule "机器人-左右键":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.getHero() != Hero.MOIRA
    @Condition eventPlayer.isAlive() == true
    @Condition eventPlayer.getHero() != Hero.BAPTISTE
    @Condition eventPlayer.getHero() != Hero.HANZO
    @Condition eventPlayer.getHero() != Hero.ASHE
    @Condition eventPlayer.getHero() != Hero.DOOMFIST
    @Condition youjun == false
    
    eventPlayer.zuo_you_suiji = random.randint(1, 2)
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if eventPlayer.zuo_you_suiji != 1:
        goto lbl_0
    eventPlayer.startForcingButton(Button.PRIMARY_FIRE)
    wait(random.uniform(3, 5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
    lbl_0:
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if eventPlayer.getHero() == Hero.JUNKRAT:
        goto lbl_1
    if eventPlayer.getHero() == Hero.REAPER:
        goto lbl_2
    if eventPlayer.getHero() == Hero.HANZO:
        goto lbl_3
    if eventPlayer.getHero() == Hero.PHARAH:
        goto lbl_4
    if eventPlayer.getHero() == Hero.BAPTISTE:
        goto lbl_5
    if eventPlayer.zuo_you_suiji != 2:
        goto lbl_6
    eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
    if eventPlayer.getHero() == Hero.DOOMFIST:
        goto lbl_7
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    lbl_7:
    if eventPlayer.getHero() == Hero.DOOMFIST:
        goto lbl_8
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    lbl_8:
    if eventPlayer.getHero() == Hero.SIGMA:
        goto lbl_9
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    lbl_1:
    lbl_2:
    lbl_3:
    lbl_4:
    lbl_5:
    lbl_6:
    lbl_9:
    if eventPlayer.getHero() == Hero.DOOMFIST:
        goto lbl_10
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    lbl_10:
    wait(random.uniform(0.016, 0.017), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
    if ruleCondition:
        loop()


rule "机器人-技能":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition jin_eng == true
    @Condition eventPlayer.getHero() != Hero.DOOMFIST
    @Condition eventPlayer.getHero() != Hero.TRACER
    @Condition youjun == false
    
    eventPlayer.jineng = random.randint(0, 10)
    if eventPlayer.jineng != 1:
        goto lbl_0
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_0:
    wait(1)
    eventPlayer.stopForcingButton(Button.ABILITY_2)
    if eventPlayer.jineng != 4:
        goto lbl_1
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    lbl_1:
    if eventPlayer.jineng != 5:
        goto lbl_2
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_2:
    if eventPlayer.jineng != 6:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_3:
    if eventPlayer.jineng != 7:
        goto lbl_4
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_4:
    if eventPlayer.jineng != 8:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    lbl_5:
    wait(1.5)
    if ruleCondition:
        loop()


rule "法老之鹰-上下移动":
    @Event eachPlayer
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getHero() == Hero.PHARAH
    @Condition yidong == true
    @Condition youjun == false
    
    eventPlayer.startFacing(directionTowards(eventPlayer.getEyePosition(), getClosestPlayer(vect(60.865, 1.3, 26.734), Team.1).getEyePosition()), 500)
    if eventPlayer.getEyePosition().y >= 18:
        goto lbl_0
    eventPlayer.startForcingButton(Button.JUMP)
    wait(random.uniform(0.5, 1), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.JUMP)
    lbl_0:
    wait(random.uniform(0.3, 0.8), Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "麦克雷-六连":
    @Event eachPlayer
    @Team 2
    @Hero cassidy
    @Condition yidong == true
    @Condition zuo_you == true
    @Condition jin_eng == true
    @Condition eventPlayer.isDummy() == true
    @Condition distance(eventPlayer, getClosestPlayer(eventPlayer, Team.1)) < 4
    @Condition youjun == false
    
    wait(random.uniform(3, 7))
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    wait(0.5, Wait.ABORT_WHEN_FALSE)
    if not getClosestPlayer(eventPlayer, Team.1).hasStatus(Status.STUNNED):
        goto lbl_0
    eventPlayer.forceButtonPress(Button.SECONDARY_FIRE)
    lbl_0:
    wait(random.uniform(6, 10), Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "莫伊拉":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.getHero() == Hero.MOIRA
    @Condition youjun == false
    
    eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
    wait(random.uniform(5, 10), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
    wait(random.uniform(0.016, 1), Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "巴蒂":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.getHero() == Hero.BAPTISTE
    @Condition youjun == false
    
    eventPlayer.startForcingButton(Button.PRIMARY_FIRE)
    wait(10, Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.RELOAD)
    wait(2, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "半藏":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.getHero() == Hero.HANZO
    @Condition youjun == false
    
    eventPlayer.startForcingButton(Button.PRIMARY_FIRE)
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "艾什":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.getHero() == Hero.ASHE
    @Condition youjun == false
    
    eventPlayer.zuo_you_suiji = random.randint(1, 2)
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if eventPlayer.zuo_you_suiji != 1:
        goto lbl_0
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    lbl_0:
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(random.uniform(0.016, 0.017), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
    eventPlayer.forceButtonPress(Button.RELOAD)
    wait(3, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "铁拳":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition jin_eng == true
    @Condition eventPlayer.getHero() == Hero.DOOMFIST
    @Condition youjun == false
    
    if dun_tiao == false or jin_eng == false or zuo_you == false:
        eventPlayer.jineng = random.randint(0, 10)
        if eventPlayer.jineng != 1:
            goto lbl_0
        eventPlayer.forceButtonPress(Button.ABILITY_1)
        lbl_0:
        wait(1)
        eventPlayer.stopForcingButton(Button.ABILITY_2)
        if eventPlayer.jineng != 4:
            goto lbl_1
        eventPlayer.forceButtonPress(Button.ABILITY_2)
        lbl_1:
        if eventPlayer.jineng != 5:
            goto lbl_2
        eventPlayer.forceButtonPress(Button.ABILITY_1)
        lbl_2:
        if eventPlayer.jineng != 6:
            goto lbl_3
        eventPlayer.forceButtonPress(Button.ABILITY_1)
        lbl_3:
        if eventPlayer.jineng != 7:
            goto lbl_4
        eventPlayer.forceButtonPress(Button.ABILITY_1)
        lbl_4:
        if eventPlayer.jineng != 8:
            goto lbl_5
        eventPlayer.forceButtonPress(Button.ABILITY_2)
        lbl_5:
        wait(1.5)
        if ruleCondition:
            loop()


rule "铁拳":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.isAlive() == true
    @Condition eventPlayer.getHero() == Hero.DOOMFIST
    @Condition youjun == false
    
    if dun_tiao == false or jin_eng == false or zuo_you == false:
        eventPlayer.zuo_you_suiji = random.randint(1, 2)
        wait(0.016, Wait.ABORT_WHEN_FALSE)
        if eventPlayer.zuo_you_suiji != 1:
            goto lbl_0
        eventPlayer.startForcingButton(Button.PRIMARY_FIRE)
        wait(random.uniform(3, 5), Wait.ABORT_WHEN_FALSE)
        eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
        lbl_0:
        wait(0.016, Wait.ABORT_WHEN_FALSE)
        if eventPlayer.getHero() == Hero.JUNKRAT:
            goto lbl_1
        if eventPlayer.getHero() == Hero.REAPER:
            goto lbl_2
        if eventPlayer.getHero() == Hero.HANZO:
            goto lbl_3
        if eventPlayer.getHero() == Hero.PHARAH:
            goto lbl_4
        if eventPlayer.getHero() == Hero.BAPTISTE:
            goto lbl_5
        if eventPlayer.zuo_you_suiji != 2:
            goto lbl_6
        eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
        if eventPlayer.getHero() == Hero.DOOMFIST:
            goto lbl_7
        wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
        lbl_7:
        if eventPlayer.getHero() == Hero.DOOMFIST:
            goto lbl_8
        eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
        lbl_8:
        if eventPlayer.getHero() == Hero.SIGMA:
            goto lbl_9
        wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
        lbl_1:
        lbl_2:
        lbl_3:
        lbl_4:
        lbl_5:
        lbl_6:
        lbl_9:
        if eventPlayer.getHero() == Hero.DOOMFIST:
            goto lbl_10
        eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
        lbl_10:
        wait(random.uniform(0.016, 0.017), Wait.ABORT_WHEN_FALSE)
        eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
        if ruleCondition:
            loop()


rule "铁拳":
    @Event eachPlayer
    @Team 2
    @Hero doomfist
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition jin_eng == true
    @Condition eventPlayer.isAlive() == true
    @Condition dun_tiao == true
    @Condition youjun == false
    
    eventPlayer.startThrottleInDirection(directionTowards(eventPlayer, (sorted([player for player in getLivingPlayers(Team.1) if not player.isDummy()], lambda i: distance(eventPlayer, i)))[0]), 1, Relativity.TO_WORLD)
    eventPlayer.startForcingButton(Button.PRIMARY_FIRE)
    eventPlayer.startFacing(directionTowards(eventPlayer.getEyePosition(), ((sorted([player for player in getLivingPlayers(Team.1) if not player.isDummy()], lambda i: distance(eventPlayer, i)))[0]).getEyePosition()), 9990)
    wait(1)
    eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
    wait(1)
    eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
    wait(1)
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    eventPlayer.startFacing(directionTowards(eventPlayer.getEyePosition(), ((sorted([player for player in getLivingPlayers(Team.1) if not player.isDummy()], lambda i: -1 * distance(eventPlayer, i)))[0]).getEyePosition()), 9990)
    wait(0.5)
    eventPlayer.startFacing(directionTowards(eventPlayer.getEyePosition(), ((sorted([player for player in getLivingPlayers(Team.1) if not player.isDummy()], lambda i: distance(i, eventPlayer)))[0]).getEyePosition()), 9990)
    wait(1)
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    if yidong == true:
        goto lbl_0
    eventPlayer.stopFacing()
    eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
    lbl_0:
    if ruleCondition:
        loop()


rule "猎空-闪现":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition jin_eng == true
    @Condition eventPlayer.getHero() == Hero.TRACER
    @Condition youjun == false
    
    eventPlayer.jineng = random.randint(0, 10)
    if eventPlayer.jineng != 1:
        goto lbl_0
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_0:
    if eventPlayer.jineng != 2:
        goto lbl_1
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_1:
    if eventPlayer.jineng != 3:
        goto lbl_2
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_2:
    wait(1)
    eventPlayer.stopForcingButton(Button.ABILITY_2)
    if eventPlayer.jineng != 4:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    lbl_3:
    if eventPlayer.jineng != 5:
        goto lbl_4
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_4:
    if eventPlayer.jineng != 6:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_5:
    if eventPlayer.jineng != 7:
        goto lbl_6
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_6:
    if eventPlayer.jineng != 8:
        goto lbl_7
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    lbl_7:
    if eventPlayer.jineng != 9:
        goto lbl_8
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_8:
    if eventPlayer.jineng != 10:
        goto lbl_9
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_9:
    wait(1.5)
    if ruleCondition:
        loop()


rule "源氏-二段跳":
    @Event eachPlayer
    @Team 2
    @Condition yidong == true
    @Condition dun_tiao == true
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getHero() == Hero.GENJI
    @Condition youjun == false
    
    eventPlayer.dun = random.randint(0, 10)
    if eventPlayer.dun != 1:
        goto lbl_0
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_0:
    if eventPlayer.dun != 2:
        goto lbl_1
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_1:
    if eventPlayer.dun != 3:
        goto lbl_2
    eventPlayer.startForcingButton(Button.CROUCH)
    wait(0.5)
    eventPlayer.stopForcingButton(Button.CROUCH)
    lbl_2:
    if eventPlayer.dun != 4:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_3:
    wait(random.uniform(0.2, 0.4))
    eventPlayer.forceButtonPress(Button.JUMP)
    if eventPlayer.dun != 5:
        goto lbl_4
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_4:
    wait(random.uniform(0.2, 0.4))
    eventPlayer.forceButtonPress(Button.JUMP)
    if eventPlayer.dun != 6:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_5:
    wait(random.uniform(0.2, 0.4))
    eventPlayer.forceButtonPress(Button.JUMP)
    if eventPlayer.dun != 7:
        goto lbl_6
    eventPlayer.startForcingButton(Button.CROUCH)
    lbl_6:
    wait(0.5)
    eventPlayer.stopForcingButton(Button.CROUCH)
    #eventPlayer.forceButtonPress(Button.ABILITY_1)
    wait(1.5)
    if ruleCondition:
        loop()


rule "友军阵营":
    @Disabled
    @Delimiter
    


rule "(友军)机器人初始化":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.hasSpawned() == true
    @Condition youjun == true
    @Condition eventPlayer in getPlayersInRadius(vect(54.591, 2.249, 42.076), 5, Team.ALL) == true
    
    eventPlayer.teleport(vect(34.24, 2.14, 22.97))
    eventPlayer.setFacing(vect(0.58, 0, -0.82), Relativity.TO_WORLD)
    #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
    #wait(0.5)
    #damage(eventPlayer, null, 0.001)
    if yidong == false and shanghaiceshi == false:
        goto lbl_0
    wait(0.25)
    #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
    #wait(0.5)
    damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getHealth() - 1)
    if yidong == true and shanghaiceshi == true:
        goto lbl_1
    if shanghaiceshi == false:
        goto lbl_2
    smallMessage(getAllPlayers(), "检测到<数据测试>已开启，已自动对机器人造成最高伤害")
    lbl_2:
    if yidong == false:
        goto lbl_3
    lbl_1:
    smallMessage(getAllPlayers(), "检测到<随机移动>已开启，已自动对机器人造成最高伤害，以方便您训练治疗")
    lbl_0:
    lbl_3:


rule "(友军)机器人切换英雄":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getHero() != getPlayers(Team.2).getHero()
    @Condition youjun == true
    @Condition shuang == false
    
    #destroyDummy(Team.1, 5)
    getPlayers(Team.2).setStatusEffect(null, Status.PHASED_OUT, 9999)
    getPlayers(Team.2).setInvisibility(Invis.ALL)
    wait(0.1, Wait.ABORT_WHEN_FALSE)
    #createDummy(getPlayers(Team.2).getCurrentHero(), Team.1, 5, vect(34.24, 2.14, 22.97), vect(0.58, 0, -0.82))
    eventPlayer.startForcingHero(getPlayers(Team.2).getHero())
    eventPlayer.teleport(vect(34.24, 2.14, 22.97))
    eventPlayer.setFacing(vect(0.58, 0, -0.82), Relativity.TO_WORLD)
    #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
    #wait(0.5)
    damage(eventPlayer, null, 0.001)
    if HP == true:
        getPlayers(Team.2).setMaxHealth(abs(100000))
    else:
        getPlayers(Team.2).setMaxHealth(100)
    if yidong == false and shanghaiceshi == false:
        goto lbl_0
    wait(0.25)
    #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
    #wait(0.5)
    damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getHealth() - 1)
    if yidong == true and shanghaiceshi == true:
        goto lbl_1
    if shanghaiceshi == false:
        goto lbl_2
    smallMessage(getAllPlayers(), "检测到<数据测试>已开启，已自动对机器人造成最高伤害")
    lbl_2:
    if yidong == false:
        goto lbl_3
    lbl_1:
    smallMessage(getAllPlayers(), "检测到<随机移动>已开启，已自动对机器人造成最高伤害，以方便您训练治疗")
    lbl_0:
    lbl_3:


rule "(友军)受到治疗开始计时":
    @Event playerReceivedHealing
    @Team 1
    @Slot 5
    @Condition shanghaiceshi == true
    @Condition dengdai == false
    @Condition youjun == true
    @Condition eventPlayer.isDummy() == true
    
    dengdai = true
    chaseAtRate(T, 10000, 1)
    wait(10000, Wait.ABORT_WHEN_FALSE)


rule "(友军)受到治疗总治疗":
    @Event playerReceivedHealing
    @Team 1
    @Slot 5
    @Condition shanghaiceshi == true
    @Condition youjun == true
    @Condition eventPlayer.isDummy() == true
    
    U += eventHealing
    shijian = true


rule "(友军)受到治疗计算上次治疗量":
    @Event playerReceivedHealing
    @Team 1
    @Slot 5
    @Condition shanghaiceshi == true
    @Condition youjun == true
    @Condition eventPlayer.isDummy() == true
    
    X = T
    V = eventHealing
    T1 = evalOnce(T)


rule "(友军)受到治疗后计算每秒治疗量":
    @Event playerReceivedHealing
    @Team 1
    @Slot 5
    @Condition shanghaiceshi == true
    @Condition youjun == true
    @Condition eventPlayer.isDummy() == true
    
    W = U / X


rule "副按钮—伤害":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition shanghaiceshi == true
    @Condition distance(vect(37.31, 2.91, 24.4), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(37.31, 2.91, 24.4)), null, eventPlayer, false).getHitPosition()) <= 0.4
    @Condition youjun == true
    
    smallMessage(eventPlayer, "  已对机器人造成 10 点伤害")
    damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, 10)
    wait(1, Wait.ABORT_WHEN_FALSE)
    #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
    #wait(0.5)
    damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getHealth() - 1)
    smallMessage(eventPlayer, "  已对机器人造成最高伤害")


rule "开启友军机器人时敌军不可见":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.hasSpawned() == true
    @Condition youjun == true
    @Condition shuang == false
    
    getPlayers(Team.2).setStatusEffect(null, Status.PHASED_OUT, 9999)
    getPlayers(Team.2).setInvisibility(Invis.ALL)
    wait(0.1, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "(友军)大招充能":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition eventPlayer.getUltCharge() < 100
    @Condition eventPlayer.isDummy() == true
    
    wait(0.1, Wait.ABORT_WHEN_FALSE)
    eventPlayer.setUltCharge(100)
    if ruleCondition:
        loop()


rule "(友军)距离太小停止移动":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition wj != false
    @Condition eventPlayer in getPlayersInRadius(wj.zhunxing, 0.2, Team.ALL) == true
    @Condition eventPlayer.isDummy() == true
    @Condition youjun == true
    
    eventPlayer.stopThrottleInDirection()
    wait(0.1, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "(友军)冷却时间":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getAbilityCooldown(Button.ABILITY_1) == true
    @Condition jineng == true
    
    eventPlayer.setAbilityCooldown(Button.ABILITY_1, 0)
    eventPlayer.setAbilityCharge(Button.ABILITY_1, 1000)


rule "(友军)冷却时间":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getAbilityCooldown(Button.ABILITY_2) == true
    @Condition jineng == true
    
    eventPlayer.setAbilityCooldown(Button.ABILITY_2, 0)
    eventPlayer.setAbilityCharge(Button.ABILITY_2, 1000)


rule "(友军)冷却时间":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getAbilityCooldown(Button.JUMP) == true
    @Condition jineng == true
    
    eventPlayer.setAbilityCooldown(Button.JUMP, 0)
    eventPlayer.setAbilityCharge(Button.JUMP, 1000)


rule "(友军)冷却时间":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getAbilityCooldown(Button.SECONDARY_FIRE) == true
    @Condition jineng == true
    
    eventPlayer.setAbilityCooldown(Button.SECONDARY_FIRE, 0)
    eventPlayer.setAbilityCharge(Button.SECONDARY_FIRE, 1000)


rule "(友军)比较是否越界":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    #@Condition (distance(eventPlayer.getPosition(), vect(62.1, 8.4, -20.2)) <= 38 or distance(eventPlayer.getPosition(), vect(62.1, 8.4, -20.2)) >= 46 or distance(eventPlayer.getPosition(), vect(8.2, 3.3, -8.9)) <= 35 or distance(eventPlayer.getPosition(), vect(8.2, 3.3, -8.9)) == 46) == true
    @Condition youjun == true
    @Condition distance(eventPlayer, vect(34.24, 2.14, 22.97)) < 0.5
    
    #playEffect(getAllPlayers(), DynamicEffect.GOOD_PICKUP_EFFECT, Color.WHITE, getPlayers(Team.2), 1)
    eventPlayer.teleport(vect(40.869, 3.17, 14.074))
    #eventPlayer.startThrottleInDirection(directionTowards(eventPlayer.getPosition(), vect(40.869, 3.177, 14.074)), 1, Relativity.TO_WORLD)
    wait(0.05)
    #if yidong == true and dun_tiao == false:
    #        goto lbl_0
    #eventPlayer.forceButtonPress(Button.JUMP)
    lbl_0:
    if ruleCondition:
        loop()
    #eventPlayer.stopThrottleInDirection()


rule "(友军)机器人动作1":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition youjun == true
    
    eventPlayer.startFacing(directionTowards(eventPlayer.getEyePosition(), ((sorted([player for player in getLivingPlayers(Team.1) if not player.isDummy()], lambda i: distance(i, eventPlayer)))[0]).getEyePosition()), 500)
    eventPlayer.startThrottleInDirection(Vector.LEFT, 1, Relativity.TO_PLAYER)
    wait(random.uniform(0.1, 1), Wait.ABORT_WHEN_FALSE)
    eventPlayer.startThrottleInDirection(Vector.RIGHT, 1, Relativity.TO_PLAYER)
    wait(random.uniform(0.1, 1), Wait.ABORT_WHEN_FALSE)
    if random.randint(1, 100) >= 5:
        goto lbl_0
    if dun_tiao == false:
        goto lbl_1
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_1:
    if eventPlayer.getHero() != Hero.ASHE:
        goto lbl_2
    #g规则
    async(Sub8_fast, AsyncBehavior.NOOP)
    lbl_0:
    lbl_2:
    if random.randint(1, 100) >= 10:
        goto lbl_3
    if dun_tiao == false:
        goto lbl_4
    eventPlayer.forceButtonPress(Button.CROUCH)
    #子
    lbl_3:
    lbl_4:
    Sub15__iaiaia()
    if ruleCondition:
        loop()
    if dun_tiao == false:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_5:


rule "(友军)机器人动作2":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition youjun == true
    
    if random.randint(1, 100) >= 33:
        goto lbl_0
    eventPlayer.startThrottleInDirection(Vector.LEFT, 1, Relativity.TO_PLAYER)
    wait(random.uniform(0.1, 1), Wait.ABORT_WHEN_FALSE)
    lbl_0:
    if random.randint(1, 100) >= 33:
        goto lbl_1
    eventPlayer.startThrottleInDirection(Vector.RIGHT, 1, Relativity.TO_PLAYER)
    wait(random.uniform(0.1, 1), Wait.ABORT_WHEN_FALSE)
    lbl_1:
    if random.randint(1, 100) >= 5:
        goto lbl_2
    if dun_tiao == false:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_2:
    lbl_3:
    if random.randint(1, 100) >= 10:
        goto lbl_4
    if dun_tiao == false:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.CROUCH)
    #子
    lbl_4:
    lbl_5:
    Sub15__iaiaia()
    wait(0.001)
    if ruleCondition:
        loop()


rule "(友军)机器人动作3":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition youjun == true
    
    eventPlayer.startThrottleInDirection(Vector.LEFT, 1, Relativity.TO_PLAYER)
    wait(0.6, Wait.ABORT_WHEN_FALSE)
    eventPlayer.startThrottleInDirection(Vector.RIGHT, 1, Relativity.TO_PLAYER)
    wait(0.6, Wait.ABORT_WHEN_FALSE)
    if random.randint(1, 100) >= 5:
        goto lbl_0
    if dun_tiao == false:
        goto lbl_1
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_0:
    lbl_1:
    if random.randint(1, 100) >= 10:
        goto lbl_2
    if dun_tiao == false:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.CROUCH)
    #子
    lbl_2:
    lbl_3:
    Sub15__iaiaia()
    if ruleCondition:
        loop()


rule "(友军)机器人动作4":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition youjun == true
    
    if random.randint(1, 100) >= 33:
        goto lbl_0
    eventPlayer.startThrottleInDirection(Vector.LEFT, 1, Relativity.TO_PLAYER)
    wait(0.6, Wait.ABORT_WHEN_FALSE)
    lbl_0:
    if random.randint(1, 100) >= 33:
        goto lbl_1
    eventPlayer.startThrottleInDirection(Vector.RIGHT, 1, Relativity.TO_PLAYER)
    wait(0.6, Wait.ABORT_WHEN_FALSE)
    lbl_1:
    if random.randint(1, 100) >= 5:
        goto lbl_2
    if dun_tiao == false:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_2:
    lbl_3:
    if random.randint(1, 100) >= 10:
        goto lbl_4
    if dun_tiao == false:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.CROUCH)
    #子
    lbl_4:
    lbl_5:
    Sub15__iaiaia()
    wait(0.001)
    if ruleCondition:
        loop()


rule "(友军)法老之鹰上下移动":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getHero() == Hero.PHARAH
    @Condition yidong == true
    @Condition youjun == true
    
    eventPlayer.startFacing(directionTowards(eventPlayer.getEyePosition(), getClosestPlayer(vect(60.865, 1.3, 26.734), Team.1).getEyePosition()), 500)
    if eventPlayer.getEyePosition().y >= 18:
        goto lbl_0
    eventPlayer.startForcingButton(Button.JUMP)
    wait(random.uniform(0.5, 1), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.JUMP)
    lbl_0:
    wait(random.uniform(0.3, 0.8), Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "(友军)衰落保护":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition eventPlayer.getPosition().y <= 0
    @Condition yidong == true
    @Condition youjun == true
    @Condition eventPlayer.isDummy() == true
    
    if getPlayers(Team.2) in getPlayersInRadius(vect(34.24, 2.14, 22.97), 0.1, Team.ALL):
        goto lbl_0
    playEffect(getAllPlayers(), DynamicEffect.GOOD_PICKUP_EFFECT, Color.WHITE, getPlayers(Team.2), 1)
    lbl_0:
    #getPlayers(Team.2).teleport(vect(34.24, 2.14, 22.97))
    eventPlayer.teleport(vect(40.869, 3.17, 14.074))


rule "(友军)使用技能===":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition jin_eng == true
    @Condition eventPlayer.getHero() != Hero.DOOMFIST
    @Condition eventPlayer.getHero() != Hero.TRACER
    @Condition youjun == true
    
    eventPlayer.jineng = random.randint(0, 10)
    if eventPlayer.jineng != 1:
        goto lbl_0
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_0:
    wait(1)
    eventPlayer.stopForcingButton(Button.ABILITY_2)
    if eventPlayer.jineng != 4:
        goto lbl_1
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    lbl_1:
    if eventPlayer.jineng != 5:
        goto lbl_2
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_2:
    if eventPlayer.jineng != 6:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_3:
    if eventPlayer.jineng != 7:
        goto lbl_4
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_4:
    if eventPlayer.jineng != 8:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    lbl_5:
    wait(1.5)
    if ruleCondition:
        loop()


rule "(友军)机器人使用左右键===":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.getHero() != Hero.MOIRA
    @Condition eventPlayer.isAlive() == true
    @Condition eventPlayer.getHero() != Hero.BAPTISTE
    @Condition eventPlayer.getHero() != Hero.HANZO
    @Condition eventPlayer.getHero() != Hero.ASHE
    @Condition eventPlayer.getHero() != Hero.DOOMFIST
    @Condition youjun == true
    
    eventPlayer.zuo_you_suiji = random.randint(1, 2)
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if eventPlayer.zuo_you_suiji != 1:
        goto lbl_0
    eventPlayer.startForcingButton(Button.PRIMARY_FIRE)
    wait(random.uniform(3, 5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
    lbl_0:
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if eventPlayer.getHero() == Hero.JUNKRAT:
        goto lbl_1
    if eventPlayer.getHero() == Hero.REAPER:
        goto lbl_2
    if eventPlayer.getHero() == Hero.HANZO:
        goto lbl_3
    if eventPlayer.getHero() == Hero.PHARAH:
        goto lbl_4
    if eventPlayer.getHero() == Hero.BAPTISTE:
        goto lbl_5
    if eventPlayer.zuo_you_suiji != 2:
        goto lbl_6
    eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
    if eventPlayer.getHero() == Hero.DOOMFIST:
        goto lbl_7
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    lbl_7:
    if eventPlayer.getHero() == Hero.DOOMFIST:
        goto lbl_8
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    lbl_8:
    if eventPlayer.getHero() == Hero.SIGMA:
        goto lbl_9
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    lbl_1:
    lbl_2:
    lbl_3:
    lbl_4:
    lbl_5:
    lbl_6:
    lbl_9:
    if eventPlayer.getHero() == Hero.DOOMFIST:
        goto lbl_10
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    lbl_10:
    wait(random.uniform(0.016, 0.017), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
    if ruleCondition:
        loop()


rule "(友军)麦克雷六连":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition zuo_you == true
    @Condition jin_eng == true
    @Condition eventPlayer.isDummy() == true
    @Condition distance(eventPlayer, getClosestPlayer(eventPlayer, Team.1)) < 4
    @Condition youjun == true
    @Condition eventPlayer.getHero() == Hero.CASSIDY
    
    wait(random.uniform(3, 7))
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    wait(0.5, Wait.ABORT_WHEN_FALSE)
    if not getClosestPlayer(eventPlayer, Team.1).hasStatus(Status.STUNNED):
        goto lbl_0
    eventPlayer.forceButtonPress(Button.SECONDARY_FIRE)
    lbl_0:
    wait(random.uniform(6, 10), Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "(友军)莫伊拉":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.getHero() == Hero.MOIRA
    @Condition youjun == true
    
    eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
    wait(random.uniform(5, 10), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
    wait(random.uniform(0.016, 1), Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "(友军)巴蒂":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.getHero() == Hero.BAPTISTE
    @Condition youjun == true
    
    eventPlayer.startForcingButton(Button.PRIMARY_FIRE)
    wait(10, Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.RELOAD)
    wait(2, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "(友军)半藏":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.getHero() == Hero.HANZO
    @Condition youjun == true
    
    eventPlayer.startForcingButton(Button.PRIMARY_FIRE)
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "(友军)艾什":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.getHero() == Hero.ASHE
    @Condition youjun == true
    
    eventPlayer.zuo_you_suiji = random.randint(1, 2)
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if eventPlayer.zuo_you_suiji != 1:
        goto lbl_0
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    lbl_0:
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
    eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
    wait(random.uniform(0.016, 0.017), Wait.ABORT_WHEN_FALSE)
    eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
    eventPlayer.forceButtonPress(Button.RELOAD)
    wait(3, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "(友军)铁拳":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition jin_eng == true
    @Condition eventPlayer.getHero() == Hero.DOOMFIST
    @Condition youjun == true
    
    if dun_tiao == false or jin_eng == false or zuo_you == false:
        eventPlayer.jineng = random.randint(0, 10)
        if eventPlayer.jineng != 1:
            goto lbl_0
        eventPlayer.forceButtonPress(Button.ABILITY_1)
        lbl_0:
        wait(1)
        eventPlayer.stopForcingButton(Button.ABILITY_2)
        if eventPlayer.jineng != 4:
            goto lbl_1
        eventPlayer.forceButtonPress(Button.ABILITY_2)
        lbl_1:
        if eventPlayer.jineng != 5:
            goto lbl_2
        eventPlayer.forceButtonPress(Button.ABILITY_1)
        lbl_2:
        if eventPlayer.jineng != 6:
            goto lbl_3
        eventPlayer.forceButtonPress(Button.ABILITY_1)
        lbl_3:
        if eventPlayer.jineng != 7:
            goto lbl_4
        eventPlayer.forceButtonPress(Button.ABILITY_1)
        lbl_4:
        if eventPlayer.jineng != 8:
            goto lbl_5
        eventPlayer.forceButtonPress(Button.ABILITY_2)
        lbl_5:
        wait(1.5)
        if ruleCondition:
            loop()


rule "(友军)机器人使用左右键===铁拳":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition eventPlayer.isAlive() == true
    @Condition eventPlayer.getHero() == Hero.DOOMFIST
    @Condition youjun == true
    
    if dun_tiao == false or jin_eng == false or zuo_you == false:
        eventPlayer.zuo_you_suiji = random.randint(1, 2)
        wait(0.016, Wait.ABORT_WHEN_FALSE)
        if eventPlayer.zuo_you_suiji != 1:
            goto lbl_0
        eventPlayer.startForcingButton(Button.PRIMARY_FIRE)
        wait(random.uniform(3, 5), Wait.ABORT_WHEN_FALSE)
        eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
        lbl_0:
        wait(0.016, Wait.ABORT_WHEN_FALSE)
        if eventPlayer.getHero() == Hero.JUNKRAT:
            goto lbl_1
        if eventPlayer.getHero() == Hero.REAPER:
            goto lbl_2
        if eventPlayer.getHero() == Hero.HANZO:
            goto lbl_3
        if eventPlayer.getHero() == Hero.PHARAH:
            goto lbl_4
        if eventPlayer.getHero() == Hero.BAPTISTE:
            goto lbl_5
        if eventPlayer.zuo_you_suiji != 2:
            goto lbl_6
        eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
        if eventPlayer.getHero() == Hero.DOOMFIST:
            goto lbl_7
        wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
        lbl_7:
        if eventPlayer.getHero() == Hero.DOOMFIST:
            goto lbl_8
        eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
        lbl_8:
        if eventPlayer.getHero() == Hero.SIGMA:
            goto lbl_9
        wait(random.uniform(1, 1.5), Wait.ABORT_WHEN_FALSE)
        lbl_1:
        lbl_2:
        lbl_3:
        lbl_4:
        lbl_5:
        lbl_6:
        lbl_9:
        if eventPlayer.getHero() == Hero.DOOMFIST:
            goto lbl_10
        eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
        lbl_10:
        wait(random.uniform(0.016, 0.017), Wait.ABORT_WHEN_FALSE)
        eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
        if ruleCondition:
            loop()


rule "(友军)铁拳AI======人呢呢#5699 制作":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition zuo_you == true
    @Condition jin_eng == true
    @Condition eventPlayer.isAlive() == true
    @Condition dun_tiao == true
    @Condition youjun == true
    @Condition eventPlayer.getHero() == Hero.DOOMFIST
    
    eventPlayer.startThrottleInDirection(directionTowards(eventPlayer, (sorted([player for player in getLivingPlayers(Team.1) if not player.isDummy()], lambda i: distance(eventPlayer, i)))[0]), 1, Relativity.TO_WORLD)
    eventPlayer.startForcingButton(Button.PRIMARY_FIRE)
    eventPlayer.startFacing(directionTowards(eventPlayer.getEyePosition(), ((sorted([player for player in getLivingPlayers(Team.1) if not player.isDummy()], lambda i: distance(eventPlayer, i)))[0]).getEyePosition()), 9990)
    wait(1)
    eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
    wait(1)
    eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
    wait(1)
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    eventPlayer.startFacing(directionTowards(eventPlayer.getEyePosition(), ((sorted([player for player in getLivingPlayers(Team.1) if not player.isDummy()], lambda i: -1 * distance(eventPlayer, i)))[0]).getEyePosition()), 9990)
    wait(0.5)
    eventPlayer.startFacing(directionTowards(eventPlayer.getEyePosition(), ((sorted([player for player in getLivingPlayers(Team.1) if not player.isDummy()], lambda i: distance(i, eventPlayer)))[0]).getEyePosition()), 9990)
    wait(1)
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    if yidong == true:
        goto lbl_0
    eventPlayer.stopFacing()
    eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
    lbl_0:
    if ruleCondition:
        loop()


rule "(友军)猎空使用技能":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition eventPlayer.isDummy() == true
    @Condition jin_eng == true
    @Condition eventPlayer.getHero() == Hero.TRACER
    @Condition youjun == true
    
    eventPlayer.jineng = random.randint(0, 10)
    if eventPlayer.jineng != 1:
        goto lbl_0
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_0:
    if eventPlayer.jineng != 2:
        goto lbl_1
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_1:
    if eventPlayer.jineng != 3:
        goto lbl_2
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_2:
    wait(1)
    eventPlayer.stopForcingButton(Button.ABILITY_2)
    if eventPlayer.jineng != 4:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    lbl_3:
    if eventPlayer.jineng != 5:
        goto lbl_4
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_4:
    if eventPlayer.jineng != 6:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_5:
    if eventPlayer.jineng != 7:
        goto lbl_6
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_6:
    if eventPlayer.jineng != 8:
        goto lbl_7
    eventPlayer.forceButtonPress(Button.ABILITY_2)
    lbl_7:
    if eventPlayer.jineng != 9:
        goto lbl_8
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_8:
    if eventPlayer.jineng != 10:
        goto lbl_9
    eventPlayer.forceButtonPress(Button.ABILITY_1)
    lbl_9:
    wait(1.5)
    if ruleCondition:
        loop()


rule "(友军)源氏二段跳":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition yidong == true
    @Condition dun_tiao == true
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getHero() == Hero.GENJI
    @Condition youjun == true
    
    eventPlayer.dun = random.randint(0, 10)
    if eventPlayer.dun != 1:
        goto lbl_0
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_0:
    if eventPlayer.dun != 2:
        goto lbl_1
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_1:
    if eventPlayer.dun != 3:
        goto lbl_2
    eventPlayer.startForcingButton(Button.CROUCH)
    wait(0.5)
    eventPlayer.stopForcingButton(Button.CROUCH)
    lbl_2:
    if eventPlayer.dun != 4:
        goto lbl_3
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_3:
    wait(random.uniform(0.2, 0.4))
    eventPlayer.forceButtonPress(Button.JUMP)
    if eventPlayer.dun != 5:
        goto lbl_4
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_4:
    wait(random.uniform(0.2, 0.4))
    eventPlayer.forceButtonPress(Button.JUMP)
    if eventPlayer.dun != 6:
        goto lbl_5
    eventPlayer.forceButtonPress(Button.JUMP)
    lbl_5:
    wait(random.uniform(0.2, 0.4))
    eventPlayer.forceButtonPress(Button.JUMP)
    if eventPlayer.dun != 7:
        goto lbl_6
    eventPlayer.startForcingButton(Button.CROUCH)
    lbl_6:
    wait(0.5)
    eventPlayer.stopForcingButton(Button.CROUCH)
    #eventPlayer.forceButtonPress(Button.ABILITY_1)
    wait(1.5)
    if ruleCondition:
        loop()


rule "禁用左右键":
    @Condition youjun == true
    
    getPlayers(Team.2).disallowButton(Button.PRIMARY_FIRE)
    getPlayers(Team.2).disallowButton(Button.SECONDARY_FIRE)
    getPlayers(Team.2).disallowButton(Button.ABILITY_1)
    getPlayers(Team.2).disallowButton(Button.ABILITY_2)
    wait(0.1, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "解除左右键":
    @Condition youjun == false
    
    getPlayers(Team.2).allowButton(Button.PRIMARY_FIRE)
    getPlayers(Team.2).allowButton(Button.SECONDARY_FIRE)
    getPlayers(Team.2).allowButton(Button.ABILITY_1)
    getPlayers(Team.2).allowButton(Button.ABILITY_2)
    wait(0.1, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "冷却时间":
    @Event eachPlayer
    @Team 2
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getAbilityCooldown(Button.ABILITY_1) == true
    @Condition jineng == true
    @Condition yidong == false
    
    eventPlayer.setAbilityCooldown(Button.ABILITY_1, 0)
    eventPlayer.setAbilityCharge(Button.ABILITY_1, 1000)


rule "冷却时间":
    @Event eachPlayer
    @Team 2
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getAbilityCooldown(Button.ABILITY_2) == true
    @Condition jineng == true
    @Condition yidong == false
    
    eventPlayer.setAbilityCooldown(Button.ABILITY_2, 0)
    eventPlayer.setAbilityCharge(Button.ABILITY_2, 1000)


rule "冷却时间":
    @Event eachPlayer
    @Team 2
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getAbilityCooldown(Button.JUMP) == true
    @Condition jineng == true
    @Condition yidong == false
    
    eventPlayer.setAbilityCooldown(Button.JUMP, 0)
    eventPlayer.setAbilityCharge(Button.JUMP, 1000)


rule "冷却时间":
    @Event eachPlayer
    @Team 2
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getAbilityCooldown(Button.SECONDARY_FIRE) == true
    @Condition jineng == true
    @Condition yidong == false
    @Condition eventPlayer.getHero() != Hero.BRIGITTE
    @Condition eventPlayer.getHero() != Hero.REINHARDT
    
    eventPlayer.setAbilityCooldown(Button.SECONDARY_FIRE, 0)
    eventPlayer.setAbilityCharge(Button.SECONDARY_FIRE, 1000)


rule "辅助治疗":
    @Event eachPlayer
    @Team 1
    @Condition youjun == true
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getHealth() == eventPlayer.getMaxHealth()
    @Condition yidong == true
    
    #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
    #wait(0.5)
    damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, 0.001)
    wait(0.016, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "增益功能":
    @Disabled
    @Delimiter
    


rule "主按钮——增益":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(29.95, 6.79, 23.2), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(29.95, 6.79, 23.2)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if fuzhu == false:
        #destroyInWorldText(wenben[8])
        #wait()
        #createInWorldText(getAllPlayers() if fuzhu == true else [], "关闭 <辅助机器> 功能", vect(30.56, 6.79, 23.65), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        #wenben[8] = getLastCreatedText()
        fuzhu = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已开启 <辅助机器> 功能")
    else:
        #destroyInWorldText(wenben[8])
        #wait()
        #createInWorldText(getAllPlayers() if fuzhu == false else [], "开启 <辅助机器> 功能", vect(30.56, 6.79, 23.65), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        #wenben[8] = getLastCreatedText()
        fuzhu = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "  已关闭 <辅助机器> 功能")
        destroyDummy(Team.1, getPlayersOnHero(Hero.MERCY, Team.1).getSlot())
        P = false
        destroyDummy(Team.1, getPlayersOnHero(Hero.ANA, Team.1).getSlot())
        Z = false
        destroyDummy(Team.1, getPlayersOnHero(Hero.BAPTISTE, Team.1).getSlot())
        N = false
        destroyDummy(Team.1, getPlayersOnHero(Hero.ORISA, Team.1).getSlot())
        note_offon = false
        destroyDummy(Team.1, getPlayersOnHero(Hero.ZENYATTA, Team.1).getSlot())


rule "副按钮——安娜":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    #@Condition getNumberOfPlayers(Team.1) < 6
    @Condition fuzhu == true
    @Condition distance(vect(32.87, 9.99, 19.085), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(32.87, 9.99, 19.085)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    #if getNumberOfPlayers(Team.1) < 6:
    O = eventPlayer
    smallMessage(eventPlayer, "  获得激素倒计时: 3")
    wait(1)
    smallMessage(eventPlayer, "  获得激素倒计时: 2")
    wait(1)
    smallMessage(eventPlayer, "  获得激素倒计时: 1")
    wait(1)
    if getNumberOfPlayers(Team.1) >= 6:
        goto lbl_0
    smallMessage(eventPlayer, "  {0}: {1}".format(heroIcon(Hero.ANA), "你被强化了, 快上!"))
    createDummy(Hero.ANA, Team.1, -1, eventPlayer.getPosition() - eventPlayer.getFacingDirection(), directionTowards(eventPlayer.getPosition() - eventPlayer.getFacingDirection(), eventPlayer.getEyePosition()))
    wait(8)
    destroyDummy(Team.1, getPlayersOnHero(Hero.ANA, Team.1).getSlot())
    Z = false
    return
    lbl_0:
    smallMessage(eventPlayer, "  队伍槽位已满, 无法添加安娜机器人")
    playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, eventPlayer, 150)


rule "安娜机器人初始化":
    @Event eachPlayer
    @Team 1
    @Hero ana
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.startFacing(directionTowards(eventPlayer, O), 10000)
        wait()
        eventPlayer.setUltCharge(100)
        wait()
        eventPlayer.forceButtonPress(Button.ULTIMATE)


rule "副按钮——巴蒂":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition N == false
    @Condition fuzhu == true
    @Condition distance(vect(30.54, 9.99, 22.37), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(30.54, 9.99, 22.37)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if getNumberOfPlayers(Team.1) < 6:
        createDummy(Hero.BAPTISTE, Team.1, -2, eventPlayer.getPosition(), eventPlayer.getFacingDirection())
        N = eventPlayer
        smallMessage(eventPlayer, "  按下 {0} 使用增幅矩阵".format(inputBindingString(Button.PRIMARY_FIRE)))
        eventPlayer.disallowButton(Button.PRIMARY_FIRE)
        hudSubtext(eventPlayer, "\n \n \n \n \n \n \n \n \n \n \n \n \n \n【按 [{0}] 在准心处创建增幅矩阵】".format(inputBindingString(Button.PRIMARY_FIRE)), HudPosition.TOP, 0, Color.AQUA, HudReeval.VISIBILITY_AND_STRING)
        eventPlayer.wwenben[50] = getLastCreatedText()
        wait(10)
        getPlayers(Team.1).allowButton(Button.PRIMARY_FIRE)
        destroyHudText(eventPlayer.wwenben[50])
    else:
        smallMessage(eventPlayer, "  队伍槽位已满, 无法再添加巴蒂斯特机器人")
        playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, eventPlayer, 150)


rule "按下左键巴蒂放大":
    @Event eachPlayer
    @Team 1
    @Hero baptiste
    @Condition N.isHoldingButton(Button.PRIMARY_FIRE) == true
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
        destroyHudText(N.wwenben[50])


rule "巴蒂开不了大的提醒":
    @Event eachPlayer
    @Team 1
    @Hero baptiste
    @Condition N.isHoldingButton(Button.PRIMARY_FIRE) == true
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        wait()
        if eventPlayer.isUsingUltimate():
            goto lbl_0
        smallMessage(N, "  {0}: {1}".format(heroIcon(Hero.BAPTISTE), "无法使用终极技能"))
    lbl_0:


rule "巴蒂开大后解除召唤者的左键，并开始计时":
    @Event eachPlayer
    @Team 1
    @Hero baptiste
    @Condition eventPlayer.isUsingUltimate() == true
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.disallowButton(Button.PRIMARY_FIRE)
        wait(0.2)
        N.allowButton(Button.PRIMARY_FIRE)
        smallMessage(N, "  {0}: {1}".format(heroIcon(Hero.BAPTISTE), "矩阵启动, 开火!"))
        wait(10.5)
        destroyDummy(Team.1, getPlayersOnHero(Hero.BAPTISTE, Team.1).getSlot())
        N = false


rule "创建巴蒂的面朝方向":
    @Event eachPlayer
    @Team 1
    @Condition N == eventPlayer
    
    eventPlayer.F = raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 1000, getAllPlayers(), getAllPlayers(), true).getHitPosition()
    wait()
    if ruleCondition:
        loop()


rule "巴蒂斯特的朝向":
    @Event eachPlayer
    @Team 1
    @Hero baptiste
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.startFacing(vectorTowards(eventPlayer.getEyePosition(), N.F), 10000)
        wait()
        eventPlayer.setUltCharge(100)
        wait()
        eventPlayer.forceButtonPress(Button.ULTIMATE)


rule "10秒后巴蒂斯特强制释放终极技能":
    @Event eachPlayer
    @Team 1
    @Hero baptiste
    @Condition N == true
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        wait(10)
        if eventPlayer.isUsingUltimate():
            goto lbl_0
        eventPlayer.startFacing(vectorTowards(eventPlayer.getEyePosition(), eventPlayer.getPosition() + vect(0, -99, 0)), 10000)
        wait(0.05)
        eventPlayer.forceButtonPress(Button.PRIMARY_FIRE)
        smallMessage(N, "  {0}: {1}".format(heroIcon(Hero.BAPTISTE), "矩阵启动, 开火!"))
        wait()
        eventPlayer.startFacing(vectorTowards(eventPlayer.getEyePosition(), N.F), 10000)
        lbl_0:
        N.allowButton(Button.PRIMARY_FIRE)


rule "副按钮——天使":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition fuzhu == true
    @Condition distance(vect(32.87, 8.39, 19.085), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(32.87, 8.39, 19.085)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if getNumberOfPlayers(Team.1) >= 6 and P != eventPlayer and P == false:
        goto lbl_0
    if P == eventPlayer:
        goto lbl_1
    if P == true and P != eventPlayer:
        goto lbl_2
    P = eventPlayer
    createDummy(Hero.MERCY, Team.1, -3, P, eventPlayer)
    smallMessage(eventPlayer, "  {0}: {1}".format(heroIcon(Hero.MERCY), "已启用伤害增强"))
    return
    lbl_1:
    smallMessage(eventPlayer, "  {0}: {1}".format(heroIcon(Hero.MERCY), "已关闭伤害增强"))
    destroyDummy(Team.1, getPlayersOnHero(Hero.MERCY, Team.1).getSlot())
    P = false
    return
    lbl_2:
    smallMessage(eventPlayer, "  {0}: {1}".format(heroIcon(Hero.MERCY), "正在更新目标玩家"))
    P = eventPlayer
    smallMessage(eventPlayer, "  {0}: {1}".format(heroIcon(Hero.MERCY), "已启用伤害增强"))
    return
    lbl_0:
    smallMessage(eventPlayer, "  队伍槽位已满, 无法再添加天使机器人")
    playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, eventPlayer, 150)


rule "天使离开视野后会传送":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition (not isInLoS(eventPlayer.getEyePosition(), P.getEyePosition()) or distance(eventPlayer, eventPlayer.getPosition()) >= 100) == true
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        wait(1, Wait.ABORT_WHEN_FALSE)
        eventPlayer.teleport(P.getPosition())
        eventPlayer.stopThrottleInDirection()


rule "天使和玩家达到距离<6时停止移动":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition distance(eventPlayer, P) < 6
    @Condition fuzhu == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.stopThrottleInDirection()
    wait(1, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "天使和玩家达到距离>6时停止移动":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition distance(eventPlayer, P) >= 6
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.startThrottleInDirection(directionTowards(eventPlayer, P), 1, Relativity.TO_WORLD)


rule "距离超过15会启用shift":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition distance(eventPlayer, P) > 15
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.startForcingButton(Button.ABILITY_1)


rule "高度达到5会启用shift":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition P.getAltitude() > 5
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.startForcingButton(Button.ABILITY_1)


rule "距离shift":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition distance(eventPlayer, P) < 5
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.stopForcingButton(Button.ABILITY_1)


rule "高度差shift":
    @Event eachPlayer
    @Team 2
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition abs(P.getAltitude() - eventPlayer.getAltitude()) > 5
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.startForcingButton(Button.ABILITY_1)


rule "启用大招":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition distance(eventPlayer, P) > 30
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.setUltCharge(100)
        wait()
        eventPlayer.forceButtonPress(Button.ULTIMATE)
        wait()
        eventPlayer.setUltCharge(100)


rule "按下空格":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getAltitude() < 2
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.stopForcingButton(Button.JUMP)


rule "天使切换蓝线":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition (P.isHoldingButton(Button.PRIMARY_FIRE) or P.isHoldingButton(Button.SECONDARY_FIRE)) == true
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.startForcingButton(Button.SECONDARY_FIRE)


rule "终极技能能量状态 从黄线切换蓝线":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition P.isCommunicating(Comms.ULTIMATE_STATUS) == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.communicate(Comms.ACKNOWLEDGE)
        eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
        eventPlayer.startForcingButton(Button.SECONDARY_FIRE)


rule "终极技能能量状态 释放大招":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition P.isCommunicating(Comms.ULTIMATE_STATUS) == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.setUltCharge(100)
        eventPlayer.communicate(Comms.ULTIMATE_STATUS)
        wait()
        eventPlayer.forceButtonPress(Button.ULTIMATE)
        wait()
        eventPlayer.setUltCharge(100)


rule "你好 暂时关闭牵线":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition P.isCommunicating(Comms.HELLO) == true
    @Condition distance(eventPlayer, P) <= 4
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
        eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
        wait(0.5)
        eventPlayer.communicate(Comms.HELLO)


rule "集合 天使使用shift":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition P.isCommunicating(Comms.GROUP_UP) == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.startForcingButton(Button.ABILITY_1)
        eventPlayer.communicate(Comms.ACKNOWLEDGE)


rule "天使打需要治疗":
    @Event playerTookDamage
    @Team 1
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.communicate(Comms.NEED_HEALING)


rule "天使机器人初始化":
    @Event eachPlayer
    @Hero mercy
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.startFacing(vectorTowards(eventPlayer.getEyePosition(), P.getEyePosition()), 1000)
        #eventPlayer.startThrottleInDirection(directionTowards(eventPlayer, P), 1, Relativity.TO_WORLD, Throttle.REPLACE_EXISTING, ThrottleReeval.DIRECTION_AND_MAGNITUDE)
        eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
        wait(0.5)
        eventPlayer.startFacing(vectorTowards(eventPlayer.getEyePosition(), P.getEyePosition()), 1000)


rule "需要治疗 从蓝线切换成黄线":
    @Event eachPlayer
    @Team 1
    @Hero mercy
    #@Condition eventPlayer.isDummy() == true
    #@Condition P.isCommunicating(Comms.NEED_HEALING) == true
    #@Condition fuzhu == true
    
    #if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
    #if eventPlayer.nai == false:
    #eventPlayer.stopForcingButton(Button.SECONDARY_FIRE)
    #eventPlayer.allowButton(Button.PRIMARY_FIRE)
    #eventPlayer.communicate(Comms.ACKNOWLEDGE)
    #wait(0.025)
    #eventPlayer.disallowButton(Button.SECONDARY_FIRE)
    #eventPlayer.startForcingButton(Button.PRIMARY_FIRE)
    #eventPlayer.nai = true
    #else:
    #eventPlayer.stopForcingButton(Button.PRIMARY_FIRE)
    #eventPlayer.allowButton(Button.SECONDARY_FIRE)
    #eventPlayer.communicate(Comms.ACKNOWLEDGE)
    #wait(0.025)
    #eventPlayer.disallowButton(Button.PRIMARY_FIRE)
    #eventPlayer.startForcingButton(Button.SECONDARY_FIRE)
    #eventPlayer.nai = false
    #__end__()


rule "副按钮——雾子":
    @Event eachPlayer
    @Team 1
    @Condition fuzhu == true
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(30.54, 8.39, 22.37), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(30.54, 8.39, 22.37)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    #if getNumberOfPlayers(Team.1) < 6:
    smallMessage(eventPlayer, "  获得灵狐倒计时: 3")
    wait(1)
    smallMessage(eventPlayer, "  获得灵狐倒计时: 2")
    wait(1)
    smallMessage(eventPlayer, "  获得灵狐倒计时: 1")
    wait(1)
    if getNumberOfPlayers(Team.1) >= 6:
        goto lbl_0
    smallMessage(eventPlayer, "  {0}: {1}".format(heroIcon(Hero.KIRIKO), "灵狐, 为你引路!"))
    createDummy(Hero.KIRIKO, Team.1, -4, eventPlayer, directionTowards(eventPlayer.getPosition() - eventPlayer.getFacingDirection(), eventPlayer.getEyePosition()))
    wait(12)
    destroyDummy(Team.1, getPlayersOnHero(Hero.KIRIKO, Team.1).getSlot())
    return
    lbl_0:
    smallMessage(eventPlayer, "  队伍槽位已满, 无法添加雾子机器人")
    playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, eventPlayer, 150)


rule "雾子机器人初始化":
    @Event eachPlayer
    @Team 1
    @Hero kiriko
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        #eventPlayer.teleport(raycast(eventPlayer, eventPlayer.getSlot() + vect(0, -10000, 0), null, eventPlayer, false).getHitPosition())
        eventPlayer.setUltCharge(100)
        wait()
        eventPlayer.forceButtonPress(Button.ULTIMATE)


rule "副按钮——和尚":
    @Event eachPlayer
    @Team 1
    @Condition fuzhu == true
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(31.71, 9.99, 20.72), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(31.71, 9.99, 20.72)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    if getNumberOfPlayers(Team.1) >= 6 and note_offon == true:
        goto lbl_0
    if getNumberOfPlayers(Team.1) < 6:
        if note_offon == false:
            smallMessage(eventPlayer, "  {0}: {1}".format(heroIcon(Hero.ZENYATTA), "\"乱\" 增伤已启用"))
            createDummy(Hero.ZENYATTA, Team.1, -5, nearestWalkablePosition(getClosestPlayer(eventPlayer, Team.2)) + vect(0, 2, 0), directionTowards(eventPlayer.getPosition() - eventPlayer.getFacingDirection(), eventPlayer.getEyePosition()))
            note_offon = true
        else:
            lbl_0:
            note_offon = false
            destroyDummy(Team.1, getPlayersOnHero(Hero.ZENYATTA, Team.1).getSlot())
            smallMessage(eventPlayer, "  {0}: {1}".format(heroIcon(Hero.ZENYATTA), "\"乱\" 增伤已禁用"))
    else:
        smallMessage(eventPlayer, "  队伍槽位已满, 无法添加禅雅塔机器人")
        playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, eventPlayer, 150)


rule "和尚脚本":
    @Event eachPlayer
    @Team 1
    @Hero zenyatta
    @Condition fuzhu == true
    @Condition eventPlayer.isDummy() == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        eventPlayer.startFacing(directionTowards(eventPlayer, getClosestPlayer(eventPlayer, Team.2)), 10000)
        eventPlayer.forceButtonPress(Button.ABILITY_2)
        wait(0.25, Wait.ABORT_WHEN_FALSE)
        if ruleCondition:
            loop()


rule "和尚离开视野后会传送":
    @Event eachPlayer
    @Team 1
    @Hero zenyatta
    @Condition (not isInLoS(eventPlayer.getEyePosition(), getClosestPlayer(eventPlayer, Team.2).getEyePosition()) or distance(eventPlayer, eventPlayer.getPosition()) >= 30) == true
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        wait(1, Wait.ABORT_WHEN_FALSE)
        eventPlayer.teleport(nearestWalkablePosition(getClosestPlayer(eventPlayer, Team.2)) + vect(0, 2, 0))


rule "副按钮——朱诺":
    @Event eachPlayer
    @Team 1
    @Condition fuzhu == true
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(31.71, 8.39, 20.72), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(31.71, 8.39, 20.72)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    #if getNumberOfPlayers(Team.1) < 6:
    smallMessage(eventPlayer, "  获得轨道射线倒计时: 3")
    wait(1)
    smallMessage(eventPlayer, "  获得轨道射线倒计时: 2")
    wait(1)
    smallMessage(eventPlayer, "  获得轨道射线倒计时: 1")
    wait(1)
    if getNumberOfPlayers(Team.1) >= 6:
        goto lbl_0
    smallMessage(eventPlayer, "  {0}: {1}".format(heroIcon(Hero.JUNO), "欢迎进入轨道！"))
    createDummy(Hero.JUNO, Team.1, -4, worldVector(vect(0, 0, -10), eventPlayer, Transform.ROTATION_AND_TRANSLATION), directionTowards(eventPlayer.getPosition() - eventPlayer.getFacingDirection(), eventPlayer.getEyePosition()))
    wait(12)
    destroyDummy(Team.1, getPlayersOnHero(Hero.JUNO, Team.1).getSlot())
    return
    lbl_0:
    smallMessage(eventPlayer, "  队伍槽位已满, 无法添加朱诺机器人")
    playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, eventPlayer, 150)


rule "朱诺机器人初始化":
    @Event eachPlayer
    @Team 1
    @Hero juno
    @Condition eventPlayer.isDummy() == true
    @Condition fuzhu == true
    
    if youjun == true and eventPlayer.getSlot() != 5 or youjun == false:
        #eventPlayer.teleport(raycast(eventPlayer, eventPlayer.getSlot() + vect(0, -10000, 0), null, eventPlayer, false).getHitPosition())
        eventPlayer.setUltCharge(100)
        wait()
        eventPlayer.forceButtonPress(Button.ABILITY_1)
        eventPlayer.forceButtonPress(Button.ULTIMATE)


rule "机器人":
    @Disabled
    @Delimiter
    


rule "机器人-充能技能机器人":
    @Event eachPlayer
    @Team 2
    @Condition (eventPlayer.getAbilityCharge(Button.ABILITY_1) <= 1 or eventPlayer.getAbilityCharge(Button.ABILITY_2) <= 1) == true
    
    eventPlayer.setAbilityCharge(Button.ABILITY_1, 100)
    eventPlayer.setAbilityCharge(Button.ABILITY_2, 100)
    wait(0.25, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "机器人-换英雄时的HP":
    @Event eachPlayer
    @Team 2
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.getHero() != eventPlayer.I
    
    if guding == true:
        getPlayers(Team.2).setKnockbackReceived(0)
        eventPlayer.I = eventPlayer.getHero()
    else:
        getPlayers(Team.2).setKnockbackReceived(100)
        eventPlayer.I = eventPlayer.getHero()
    if HP == true:
        getPlayers(Team.2).setMaxHealth(abs(100000))
        HP = true
        heal(eventPlayer, null, 100000)
        eventPlayer.I = eventPlayer.getHero()
    else:
        getPlayers(Team.2).setMaxHealth(100)
        HP = false
        heal(eventPlayer, null, 100000)
        eventPlayer.I = eventPlayer.getHero()


rule "机器人-已满血时自动伤害":
    @Event playerReceivedHealing
    #@Condition shanghaiceshi == true
    @Condition youjun == true
    #@Condition eventPlayer.getHealth() == eventPlayer.getMaxHealth()
    
    if shanghaiceshi == true or yidong == true:
        if eventPlayer.getHealth() == eventPlayer.getMaxHealth():
            if S == true:
                getPlayers(Team.2).startForcingHero(random.choice(getAllHeroes()))
            if S == true:
                goto lbl_0
            #if yidong == true and shanghaiceshi == true:
            #                goto lbl_1
            #if shanghaiceshi == false:
            #                goto lbl_2
            #smallMessage(getAllPlayers(), "检测到<数据测试>已开启，已自动对机器人造成最高伤害")
            lbl_2:
            if yidong == false:
                goto lbl_3
            lbl_1:
            smallMessage(getAllPlayers(), "检测到<随机移动>已开启，已自动对机器人造成最高伤害，以方便您训练治疗")
            #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
            #wait(0.5)
            damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getHealth() - 1)
            lbl_0:
            lbl_3:


rule "机器人-随机英雄-机器人死亡":
    @Event eachPlayer
    @Team 2
    @Condition eventPlayer.isDummy() == true
    @Condition S == true
    @Condition eventPlayer.isDead() == true
    @Condition yidong == false
    
    waitUntil(eventPlayer.isDead() == false, 99999)
    eventPlayer.startForcingHero(random.choice(getAllHeroes()))
    getPlayers(Team.2).teleport(vect(34.24, 2.14, 22.97))


rule "机器人-进入重生室传送":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition eventPlayer.isDummy() == true
    @Condition eventPlayer.isInSpawnRoom() == true
    
    if yidong == true:
        eventPlayer.teleport(vect(40.869, 3.17, 14.074))
    else:
        eventPlayer.teleport(zhunxing_shiliang2)
    #getPlayers(Team.2).teleport(vect(34.24, 2.14, 22.97))
    wait(0.25)
    if shanghaiceshi == true or yidong == true:
        #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
        #wait(0.5)
        damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getHealth() - 1)
    wait(1, Wait.ABORT_WHEN_FALSE)
    if ruleCondition:
        loop()


rule "机器人-使用右键":
    @Event eachPlayer
    @Team 2
    @Condition jineng == true
    @Condition youjian == true
    @Condition youjun == false
    @Condition zuo_you == false
    
    eventPlayer.startForcingButton(Button.SECONDARY_FIRE)


rule "(友军)机器人-使用右键":
    @Event eachPlayer
    @Team 1
    @Condition jineng == true
    @Condition youjian == true
    @Condition eventPlayer.isDummy() == true
    @Condition getPlayersInSlot(5, Team.1) == eventPlayer
    @Condition youjun == true
    @Condition zuo_you == false
    
    eventPlayer.startForcingButton(Button.SECONDARY_FIRE)


rule "机器人-使用左键":
    @Event eachPlayer
    @Team 2
    @Condition jineng == true
    @Condition zuojian == true
    @Condition youjun == false
    @Condition zuo_you == false
    
    eventPlayer.startForcingButton(Button.PRIMARY_FIRE)


rule "(友军)使用左键":
    @Event eachPlayer
    @Team 1
    @Condition jineng == true
    @Condition zuojian == true
    @Condition eventPlayer.isDummy() == true
    @Condition getPlayersInSlot(5, Team.1) == eventPlayer
    @Condition youjun == true
    @Condition zuo_you == false
    
    eventPlayer.startForcingButton(Button.PRIMARY_FIRE)


rule "机器人-防止自动回血":
    @Event eachPlayer
    @Condition shanghaiceshi == true
    @Condition youjun == true
    @Condition eventPlayer.isDummy() == true
    
    wait(3, Wait.ABORT_WHEN_FALSE)
    damage(eventPlayer, null, 0.001)
    if ruleCondition:
        loop()


rule "机器人-死亡后传送至准星位置":
    @Event playerDied
    @Team 2
    @Condition distance(zhunxing_shiliang, vect(34.24, 2.14, 22.97)) > 0.5
    @Condition eventPlayer.isDummy() == true
    
    waitUntil(eventPlayer.isAlive() == true, 9999)
    eventPlayer.teleport(zhunxing_shiliang)
    #eventPlayer.setFacing(zhunxing_chaoxiang, Relativity.TO_WORLD)


rule "(友方)机器人-死亡后传送至准星位置":
    @Event playerDied
    @Team 1
    @Slot 5
    @Condition distance(zhunxing_shiliang2, vect(34.24, 2.14, 22.97)) > 0.5
    @Condition eventPlayer.isDummy() == true
    
    waitUntil(eventPlayer.isAlive() == true, 9999)
    eventPlayer.teleport(zhunxing_shiliang2)
    #eventPlayer.setFacing(zhunxing_chaoxiang2, Relativity.TO_WORLD)


rule "机器人-死亡后重置朝向":
    @Event playerDied
    @Team 2
    @Condition distance(zhunxing_shiliang, vect(34.24, 2.14, 22.97)) > 0.5
    @Condition eventPlayer.isDummy() == true
    
    waitUntil(eventPlayer.isAlive() == true, 9999)
    eventPlayer.setFacing(zhunxing_chaoxiang, Relativity.TO_WORLD)


rule "(友方)机器人-死亡后重置朝向":
    @Event playerDied
    @Team 1
    @Slot 5
    @Condition distance(zhunxing_shiliang2, vect(34.24, 2.14, 22.97)) > 0.5
    @Condition eventPlayer.isDummy() == true
    
    waitUntil(eventPlayer.isAlive() == true, 9999)
    eventPlayer.setFacing(zhunxing_chaoxiang2, Relativity.TO_WORLD)


rule "双机器人模式-机器人切换英雄":
    @Event eachPlayer
    @Team 1
    @Slot 5
    @Condition eventPlayer.isDummy() == true
    @Condition HERO != getPlayers(Team.2).getHero()
    @Condition youjun == true
    @Condition shuang == true
    
    HERO2 = getPlayers(Team.2).getHero()
    #createDummy(getPlayers(Team.2).getCurrentHero(), Team.1, 5, vect(34.24, 2.14, 22.97), vect(0.58, 0, -0.82))
    eventPlayer.startForcingHero(HERO2)
    #createDummy(getPlayers(Team.2).getCurrentHero(), Team.1, 5, vect(34.24, 2.14, 22.97), vect(0.58, 0, -0.82))
    getPlayers(Team.2).startForcingHero(HERO)
    if distance(zhunxing_shiliang, vect(34.24, 2.14, 22.97)) > 1:
        getPlayers(Team.2).teleport(zhunxing_shiliang)
    #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
    #wait(0.5)
    damage(eventPlayer, null, 0.001)
    if HP == true:
        getPlayers(Team.2).setMaxHealth(abs(100000))
    else:
        getPlayers(Team.2).setMaxHealth(100)
    if yidong == false and shanghaiceshi == false:
        goto lbl_0
    wait(0.25)
    #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
    #wait(0.5)
    damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getHealth() - 1)
    if yidong == true and shanghaiceshi == true:
        goto lbl_1
    if shanghaiceshi == false:
        goto lbl_2
    smallMessage(getAllPlayers(), "检测到<数据测试>已开启，已自动对机器人造成最高伤害")
    lbl_2:
    if yidong == false:
        goto lbl_3
    lbl_1:
    smallMessage(getAllPlayers(), "检测到<随机移动>已开启，已自动对机器人造成最高伤害，以方便您训练治疗")
    lbl_0:
    lbl_3:


rule "双机器人模式-英雄":
    @Event eachPlayer
    @Team 2
    @Condition eventPlayer.isDummy() == true
    @Condition youjun == false
    @Condition shuang == true
    
    HERO = eventPlayer.getHero()
    waitUntil(eventPlayer.getHero() != HERO, 99999)
    HERO = eventPlayer.getHero()
    if ruleCondition:
        loop()


rule "换英雄传回移动的位置":
    @Event eachPlayer
    @Team 2
    @Condition eventPlayer.isDummy() == true
    @Condition HERO != getPlayers(Team.2).getHero()
    @Condition youjun == false
    @Condition shuang == true
    @Condition distance(zhunxing_shiliang, vect(34.24, 2.14, 22.97)) > 1
    
    wait(0.25)
    eventPlayer.teleport(zhunxing_shiliang)


rule "玩家操作——长按R传送":
    @Event eachPlayer
    @Condition wj.isHoldingButton(Button.RELOAD) == true
    @Condition wj == eventPlayer
    
    wait(0.5, Wait.ABORT_WHEN_FALSE)
    if youjun == false:
        getPlayers(Team.2).teleport(eventPlayer.zhunxing)
    else:
        getPlayersInSlot(5, Team.1).teleport(eventPlayer.zhunxing)
    smallMessage(getAllPlayers(), "已将机器人传送至准星位置")
    playEffect(eventPlayer, DynamicEffect.BUFF_IMPACT_SOUND, Color.WHITE, eventPlayer, 50)


rule "主按钮——更新日志":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(58.76, 2, 40.13), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(58.76, 2, 40.13)), null, eventPlayer, false).getHitPosition()) <= 0.25
    
    if eventPlayer.rizhi == false:
        eventPlayer.rizhi = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "欢迎查看日志，有任何建议欢迎找塔萨达提供")
    else:
        eventPlayer.rizhi = false
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已关闭更新日志")


rule "全局初始化":
    zhunxing_shiliang = vect(34.24, 2.14, 22.97)
    zhunxing_shiliang2 = vect(34.24, 2.14, 22.97)


rule "规则 218":
    @Event eachPlayer
    @Disabled
    
    if shanghaiceshi and true:
        shanghaiceshi = false
        stopChasingVariable(T)
        shijian = false
        T = 0
        U = 0
        V = 0
        X = 0
        W = 0
        dengdai = false
        destroyInWorldText(wenben[3])
        wait()
        createInWorldText(getAllPlayers() if shanghaiceshi == true else [], "高倍HP", vect(36.15, 2.91, 26.04), 1.2, Clip.SURFACES, WorldTextReeval.VISIBILITY_AND_STRING)
        wenben[3] = getLastCreatedText()
        getPlayers(Team.2).setMaxHealth(100)
        [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].setMaxHealth(100)
        HP = false
        wait(0.25)
        shanghaiceshi = true
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        smallMessage(eventPlayer, "已开启 <数据测试> 功能")
        if youjun == false:
            goto lbl_0
        wait(0.25)
        #([i for i in getPlayersInSlot(5, Team.1) if eventPlayer.isDummy() == true]).resurrect()
        #wait(0.5)
        damage([i for i in getPlayersInSlot(5, Team.1) if i.isDummy()], null, [i for i in getPlayersInSlot(5, Team.1) if i.isDummy()].getHealth() - 1)
        smallMessage(eventPlayer, "检测到<数据测试>已开启，已自动对机器人造成最高伤害")
        lbl_0:


rule "清空":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition shanghaiceshi == true
    @Condition eventPlayer.qingkong == true
    
    stopChasingVariable(T)
    shijian = false
    T1 = 0
    T = 0
    U = 0
    V = 0
    X = 0
    W = 0
    stopChasingVariable(T)
    dengdai = false


rule "清空":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(38.46, 2.31, 22.77), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(38.46, 2.31, 22.77)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    eventPlayer.qingkong = not eventPlayer.qingkong
    if eventPlayer.qingkong:
        smallMessage(eventPlayer, "已开启随时清空，任意位置按[{0}]将会清空数据".format(inputBindingString(Button.INTERACT)))
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
    else:
        smallMessage(eventPlayer, "已关闭随时清空")
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)


def weineng():
    @Name "子程序-威能"
    
    if eventPlayer.weineng == 2:
        eventPlayer.weineng = false
        eventPlayer.chaoxiang_shiliang[2] = eventPlayer.getUltCharge()
        eventPlayer.chaoxiang_shiliang[3] = eventPlayer.getHero()
        eventPlayer.startForcingHero(random.choice(getAllHeroes().exclude(eventPlayer.getHero())))
        wait()
        eventPlayer.startForcingHero(eventPlayer.chaoxiang_shiliang[3])
        smallMessage(eventPlayer, "已重置威能")
        playEffect(eventPlayer, DynamicEffect.RING_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        wait()
        eventPlayer.stopForcingCurrentHero()
        eventPlayer.setUltCharge(eventPlayer.chaoxiang_shiliang[2])
    else:
        eventPlayer.chaoxiang_shiliang[2] = eventPlayer.getUltCharge()
        eventPlayer.weineng = 1
        wait()
        eventPlayer.chaoxiang_shiliang[3] = eventPlayer.getHero()
        destroyDummy(Team.2, 11)
        createDummy(Hero.MEI, Team.2, 11, vect(79.057, -2.695, 60.816))
        wait()
        getPlayersInSlot(11, Team.2).setStatusEffect(null, Status.UNKILLABLE, 9999)
        wait()
        getPlayersInSlot(11, Team.2).clearStatusEffect(Status.PHASED_OUT)
        getPlayersInSlot(11, Team.2).setMaxHealth(abs(100000))
        wait()
        heal(getPlayersInSlot(11, Team.2), null, 100000)
        waitUntil(getPlayersInSlot(11, Team.2).getMaxHealth() > 1000 and getPlayersInSlot(11, Team.2).getMaxHealth() == getPlayersInSlot(11, Team.2).getHealth(), 99999)
        damage(getPlayersInSlot(11, Team.2), eventPlayer, 100000)
        wait(0.02)
        destroyDummy(Team.2, 11)
        wait()
        eventPlayer.weineng = 2
        smallMessage(eventPlayer, "已解锁威能")
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer, 50)
        eventPlayer.setUltCharge(eventPlayer.chaoxiang_shiliang[2])


rule "主按钮——威能":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition distance(vect(31.62, 2.53, 14.15), raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * distance(eventPlayer.getEyePosition(), vect(31.62, 2.53, 14.15)), null, eventPlayer, false).getHitPosition()) <= 0.4
    
    weineng()


