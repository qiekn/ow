settings {
    "main": {
        "description": "中国象棋 V210306beta 代码:2C3MX 帅作者:死寂天空#5559",
        "modeName": "中国象棋"
    },
    "lobby": {
        "allowPlayersInQueue": true,
        "mapRotation": "paused",
        "spectatorSlots": 12,
        "team1Slots": 12,
        "team2Slots": 0,
        "returnToLobby": "never"
    },
    "gamemodes": {
        "assault": {
            "enabledMaps": []
        },
        "control": {
            "enabledMaps": []
        },
        "escort": {
            "enabledMaps": []
        },
        "hybrid": {
            "enabledMaps": []
        },
        "tdm": {
            "enabledMaps": [
                "workshopExpanse"
            ],
            "gameLengthInMn": 15,
            "scoreToWin": 200
        },
        "general": {
            "gamemodeStartTrigger": "immediately",
            "heroLimit": "off"
        }
    },
    "heroes": {
        "allTeams": {
            "general": {
                "abilityCooldown%": 0
            }
        }
    }
}

#Global variables

globalvar row 0
globalvar column 1
globalvar playerviewlist0 2
globalvar playerviewlist1 3
globalvar playerviewlist2 4
globalvar pieceinfo 5
globalvar who 6
globalvar board 7
globalvar player1 9
globalvar player2 10
globalvar positionid 11
globalvar selectpieceid 14
globalvar startpositionid 15
globalvar endpositionid 16
globalvar selecttypeid 17
globalvar startcolumn 18
globalvar startrow 19
globalvar endcolumn 20
globalvar endrow 21
globalvar temp 22
globalvar distancetomove_xy 26
globalvar ismoving 27
globalvar pieceonwaycount 28
globalvar time 29
globalvar gamestat 30
globalvar player1name 31
globalvar player2name 32
globalvar isdrawing 33
globalvar isretracting 34
globalvar ischeckcalc 35
globalvar overtime_time 36
globalvar iscustoming 38
globalvar pieceinfofcustom 39
globalvar boardforcustom 40
globalvar piecestartposition 41
globalvar vstextid 42
globalvar varvs 43
globalvar kingdisplaymode 44
globalvar isqueuemode 45
globalvar queueplayerarray 46
globalvar queueplayerlist 47
globalvar showselectherolist 48


#Player variables

playervar myviewid 0
playervar myid 1
playervar myovertimecount 2
playervar mylastsidechoosetime 3
playervar mywincount 4
playervar mylosecount 5
playervar mypieceinfoforretract 6
playervar myboardforretract 7
playervar mydrawcount 9
playervar ismynoteshow 10
playervar mymousespeed 11
playervar isstartpositionshow 14


#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict


rule "持续-全局":
    hudSubtext(getAllPlayers(), "已运行时间   {0}：{1}：{2}   ".format(floor(getTotalTimeElapsed() / 3600), ("{0}".format(floor(getTotalTimeElapsed() / 60) % 60 + 100)).substring(1, 3), ("{0}".format(floor(getTotalTimeElapsed()) % 60 + 100)).substring(1, 3)), HudPosition.RIGHT, -9, Color.BLUE if getTotalTimeElapsed() < 14400 else Color.YELLOW if getTotalTimeElapsed() < 15000 else rgb(255, 255, 255, 0) if getTotalTimeElapsed() > 15600 and getTotalTimeElapsed() * 4 % 2 > 1 else Color.RED, HudReeval.VISIBILITY_STRING_AND_COLOR)
    playerviewlist0 = []
    playerviewlist1 = []
    playerviewlist2 = []
    for I in range(9):
        #竖线
        if I > 0 and I < 8:
            createBeam(playerviewlist0, Beam.GRAPPLE, vect(-8 + I * 2, 0, -9), vect(-8 + I * 2, 0, -1), Color.WHITE, EffectReeval.VISIBILITY)
            createBeam(playerviewlist0, Beam.GRAPPLE, vect(-8 + I * 2, 0, 1), vect(-8 + I * 2, 0, 9), Color.WHITE, EffectReeval.VISIBILITY)
        else:
            createBeam(playerviewlist0, Beam.GRAPPLE, vect(-8 + I * 2, 0, -9), vect(-8 + I * 2, 0, 9), Color.WHITE, EffectReeval.VISIBILITY)
        createBeam(playerviewlist0, Beam.GRAPPLE, vect(-8, 0, -9 + I * 2), vect(8, 0, -9 + I * 2), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist0, Beam.GRAPPLE, vect(-8, 0, 9), vect(8, 0, 9), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist0, Beam.GRAPPLE, vect(-2, 0, 9), vect(2, 0, 5), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist0, Beam.GRAPPLE, vect(-2, 0, 5), vect(2, 0, 9), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist0, Beam.GRAPPLE, vect(2, 0, -9), vect(-2, 0, -5), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist0, Beam.GRAPPLE, vect(2, 0, -5), vect(-2, 0, -9), Color.WHITE, EffectReeval.VISIBILITY)
    for I in range(9):
        #竖线
        if I > 0 and I < 8:
            createBeam(playerviewlist1, Beam.GRAPPLE, vect(-8 + I * 2, 0, -9 - 0.65), vect(-8 + I * 2, 0, -1 - 0.65), Color.WHITE, EffectReeval.VISIBILITY)
            createBeam(playerviewlist1, Beam.GRAPPLE, vect(-8 + I * 2, 0, 1 - 0.65), vect(-8 + I * 2, 0, 9 - 0.65), Color.WHITE, EffectReeval.VISIBILITY)
        else:
            createBeam(playerviewlist1, Beam.GRAPPLE, vect(-8 + I * 2, 0, -9 - 0.65), vect(-8 + I * 2, 0, 9 - 0.65), Color.WHITE, EffectReeval.VISIBILITY)
        createBeam(playerviewlist1, Beam.GRAPPLE, vect(-8, 0, -9 + I * 2 - 0.65), vect(8, 0, -9 + I * 2 - 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist1, Beam.GRAPPLE, vect(-8, 0, 9 - 0.65), vect(8, 0, 9 - 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist1, Beam.GRAPPLE, vect(-2, 0, 9 - 0.65), vect(2, 0, 5 - 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist1, Beam.GRAPPLE, vect(-2, 0, 5 - 0.65), vect(2, 0, 9 - 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist1, Beam.GRAPPLE, vect(2, 0, -9 - 0.65), vect(-2, 0, -5 - 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist1, Beam.GRAPPLE, vect(2, 0, -5 - 0.65), vect(-2, 0, -9 - 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    for I in range(9):
        #竖线
        if I > 0 and I < 8:
            createBeam(playerviewlist2, Beam.GRAPPLE, vect(-8 + I * 2, 0, -9 + 0.65), vect(-8 + I * 2, 0, -1 + 0.65), Color.WHITE, EffectReeval.VISIBILITY)
            createBeam(playerviewlist2, Beam.GRAPPLE, vect(-8 + I * 2, 0, 1 + 0.65), vect(-8 + I * 2, 0, 9 + 0.65), Color.WHITE, EffectReeval.VISIBILITY)
        else:
            createBeam(playerviewlist2, Beam.GRAPPLE, vect(-8 + I * 2, 0, -9 + 0.65), vect(-8 + I * 2, 0, 9 + 0.65), Color.WHITE, EffectReeval.VISIBILITY)
        createBeam(playerviewlist2, Beam.GRAPPLE, vect(-8, 0, -9 + I * 2 + 0.65), vect(8, 0, -9 + I * 2 + 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist2, Beam.GRAPPLE, vect(-8, 0, 9 + 0.65), vect(8, 0, 9 + 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist2, Beam.GRAPPLE, vect(-2, 0, 9 + 0.65), vect(2, 0, 5 + 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist2, Beam.GRAPPLE, vect(-2, 0, 5 + 0.65), vect(2, 0, 9 + 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist2, Beam.GRAPPLE, vect(2, 0, -9 + 0.65), vect(-2, 0, -5 + 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    createBeam(playerviewlist2, Beam.GRAPPLE, vect(2, 0, -5 + 0.65), vect(-2, 0, -9 + 0.65), Color.WHITE, EffectReeval.VISIBILITY)
    async(Sub2, AsyncBehavior.RESTART)
    hudSubtext(getAllPlayers(), "中国象棋 V210306beta\r\n代码：2C3MX\r\n帅作者：死寂天空#5559", HudPosition.RIGHT, -10, Color.BLUE, HudReeval.VISIBILITY)
    progressBarHud(getAllPlayers() if gamestat != "等待对局" else null, time * (100 / overtime_time if gamestat == "对局中" else 20), "剩余思考时间: {0} 秒".format(time) if gamestat == "对局中" else "{0} 秒后准备下一局".format(time), HudPosition.TOP, -200, Color.GREEN if gamestat == "对局完成" else Color.RED if who == 1 else rgb(0, 0, 128))
    hudSubtext(getAllPlayers(), "观战时按V切换视角 长按V切换英雄\r\n对弈时若找不到鼠标可按右键重置\r\n按住Q显示帮助及更多功能", HudPosition.LEFT, -190, Color.BLUE, HudReeval.VISIBILITY_AND_STRING)
    gamestat = "等待对局"
    overtime_time = 30
    hudSubtext(getAllPlayers(), "\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n", HudPosition.TOP, -1, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    setMatchTime(1)
    kingdisplaymode = "文字"
    isqueuemode = 1
    queueplayerarray = []
    hudSubtext(getAllPlayers() if isqueuemode else null, "排队列表:\r\n{0}".format(queueplayerlist), HudPosition.RIGHT, 20, Color.BLUE, HudReeval.VISIBILITY_AND_STRING)
    showselectherolist = []
    queueplayerlist = ""
    #hudHeader(getAllPlayers(), "正在测试排队模式 可能有bug 蹲+左排队", HudPosition.TOP, -200, Color.BLUE, HudReeval.VISIBILITY_AND_STRING)
    disableGamemodeCompletion()
    disableScoring()
    disableAnnouncer()
    disableMusic()


rule "持续-全局 1":
    createInWorldText(getAllPlayers(), "╋", vect(updateEveryFrame(0 - player1.getHorizontalFacingAngle() * player1.mymousespeed), 0, player1.getVerticalFacingAngle() * player1.mymousespeed), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(255 if player1 != player2 else 0, 50 if player1 != player2 else 192, 145 if player1 != player2 else 0))
    #不知为何修改可见会影响显示优先级 只能用透明度来代替了
    createInWorldText(getAllPlayers(), "╋", vect(updateEveryFrame(player2.getHorizontalFacingAngle() * player2.mymousespeed), 0, 0 - player2.getVerticalFacingAngle() * player2.mymousespeed), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(39, 170, 255, 255 if player1 != player2 else 0))
    createInWorldText(getAllPlayers(), "求和" if isdrawing == 0 else "求和中", vect(12, 0, -9), 1.5, Clip.NONE, WorldTextReeval.VISIBILITY_STRING_AND_COLOR, Color.WHITE if isdrawing == 0 else Color.ROSE if isdrawing == 1 else Color.BLUE)
    createInWorldText(getAllPlayers(), "认输", vect(14, 0, -9), 1.5, Clip.NONE, WorldTextReeval.VISIBILITY)
    createInWorldText(getAllPlayers(), "悔棋" if isretracting == 0 else "悔棋中", vect(16, 0, -9), 1.5, Clip.NONE, WorldTextReeval.VISIBILITY_STRING_AND_COLOR, Color.WHITE if isretracting == 0 else Color.ROSE if isretracting == 1 else Color.BLUE)
    createInWorldText(getAllPlayers(), "摆子" if abs(iscustoming) < 5 else "摆子中", vect(18, 0, -9), 1.5, Clip.NONE, WorldTextReeval.VISIBILITY_STRING_AND_COLOR, Color.WHITE if iscustoming == 0 else Color.ROSE if iscustoming > 0 else Color.BLUE)
    hudText(getAllPlayers(), "红方: {0}".format("{0}{1}".format(heroIcon(player1.getHero()), player1) if player1 else "当前无人 请按蹲+左键排队" if isqueuemode else "当前无人 请按蹲+左键选座"), null, ("加时{0}{1}{2}".format("○" if player1.myovertimecount > 2 else "●", "○" if player1.myovertimecount > 1 else "●", "○" if player1.myovertimecount > 0 else "●")) if player1 else "", HudPosition.LEFT, -139, Color.RED, Color.WHITE, Color.ORANGE, HudReeval.VISIBILITY_AND_STRING)
    hudText(getAllPlayers(), "黑方: {0}".format("{0}{1}".format(heroIcon(player2.getHero()), player2) if player2 else "当前无人 请按蹲+左键排队" if isqueuemode else "当前无人 请按蹲+右键选座"), null, ("加时{0}{1}{2}".format("○" if player2.myovertimecount > 2 else "●", "○" if player2.myovertimecount > 1 else "●", "○" if player2.myovertimecount > 0 else "●")) if player2 else "", HudPosition.LEFT, -138, rgb(64, 64, 255), Color.WHITE, Color.ORANGE, HudReeval.VISIBILITY_AND_STRING)
    #hudText(getAllPlayers(), "红方: {0}".format("{0}{1}".format(heroIcon(player1.getHero()), player1) if player1 else "当前无人 请按Ctrl+左键排队" if isqueuemode else "当前无人 请按Ctrl+左键选座"), null, ("加时{0}{1}{2}".format("○" if player1.myovertimecount > 2 else "●", "○" if player1.myovertimecount > 1 else "●", "○" if player1.myovertimecount > 0 else "●")) if player1 else "", HudPosition.LEFT, -139, Color.RED, Color.WHITE, Color.ORANGE, HudReeval.VISIBILITY_AND_STRING)
    #hudText(getAllPlayers(), "黑方: {0}".format("{0}{1}".format(heroIcon(player2.getHero()), player2) if player2 else "当前无人 请按Ctrl+左键排队" if isqueuemode else "当前无人 请按Ctrl+右键选座"), null, ("加时{0}{1}{2}".format("○" if player2.myovertimecount > 2 else "●", "○" if player2.myovertimecount > 1 else "●", "○" if player2.myovertimecount > 0 else "●")) if player2 else "", HudPosition.LEFT, -138, rgb(64, 64, 255), Color.WHITE, Color.ORANGE, HudReeval.VISIBILITY_AND_STRING)
    #红方
    createInWorldText(getAllPlayers() if pieceinfo[1][4] else null, "帥" if entityExists(player1) == false or kingdisplaymode == "文字" else heroIcon(player1.getHero()), vect(pieceinfo[1][2] * 2 - 8, 0, 9 - pieceinfo[1][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.RED if selectpieceid != 1 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[2][4] else null, "仕", vect(pieceinfo[2][2] * 2 - 8, 0, 9 - pieceinfo[2][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 2 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[3][4] else null, "仕", vect(pieceinfo[3][2] * 2 - 8, 0, 9 - pieceinfo[3][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 3 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[4][4] else null, "相", vect(pieceinfo[4][2] * 2 - 8, 0, 9 - pieceinfo[4][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 4 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[5][4] else null, "相", vect(pieceinfo[5][2] * 2 - 8, 0, 9 - pieceinfo[5][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 5 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[6][4] else null, "俥", vect(pieceinfo[6][2] * 2 - 8, 0, 9 - pieceinfo[6][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 6 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[7][4] else null, "俥", vect(pieceinfo[7][2] * 2 - 8, 0, 9 - pieceinfo[7][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 7 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[8][4] else null, "傌", vect(pieceinfo[8][2] * 2 - 8, 0, 9 - pieceinfo[8][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 8 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[9][4] else null, "傌", vect(pieceinfo[9][2] * 2 - 8, 0, 9 - pieceinfo[9][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 9 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[10][4] else null, "炮", vect(pieceinfo[10][2] * 2 - 8, 0, 9 - pieceinfo[10][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 10 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[11][4] else null, "炮", vect(pieceinfo[11][2] * 2 - 8, 0, 9 - pieceinfo[11][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 11 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[12][4] else null, "兵", vect(pieceinfo[12][2] * 2 - 8, 0, 9 - pieceinfo[12][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 12 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[13][4] else null, "兵", vect(pieceinfo[13][2] * 2 - 8, 0, 9 - pieceinfo[13][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 13 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[14][4] else null, "兵", vect(pieceinfo[14][2] * 2 - 8, 0, 9 - pieceinfo[14][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 14 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[15][4] else null, "兵", vect(pieceinfo[15][2] * 2 - 8, 0, 9 - pieceinfo[15][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 15 else rgb(236, 33, 102))
    createInWorldText(getAllPlayers() if pieceinfo[16][4] else null, "兵", vect(pieceinfo[16][2] * 2 - 8, 0, 9 - pieceinfo[16][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, Color.RED if selectpieceid != 16 else rgb(236, 33, 102))
    #黑方
    createInWorldText(getAllPlayers() if pieceinfo[17][4] else null, "將" if entityExists(player2) == false or kingdisplaymode == "文字" else heroIcon(player2.getHero()), vect(pieceinfo[17][2] * 2 - 8, 0, 9 - pieceinfo[17][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -1 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[18][4] else null, "士", vect(pieceinfo[18][2] * 2 - 8, 0, 9 - pieceinfo[18][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -2 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[19][4] else null, "士", vect(pieceinfo[19][2] * 2 - 8, 0, 9 - pieceinfo[19][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -3 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[20][4] else null, "象", vect(pieceinfo[20][2] * 2 - 8, 0, 9 - pieceinfo[20][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -4 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[21][4] else null, "象", vect(pieceinfo[21][2] * 2 - 8, 0, 9 - pieceinfo[21][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -5 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[22][4] else null, "車", vect(pieceinfo[22][2] * 2 - 8, 0, 9 - pieceinfo[22][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -6 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[23][4] else null, "車", vect(pieceinfo[23][2] * 2 - 8, 0, 9 - pieceinfo[23][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -7 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[24][4] else null, "馬", vect(pieceinfo[24][2] * 2 - 8, 0, 9 - pieceinfo[24][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -8 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[25][4] else null, "馬", vect(pieceinfo[25][2] * 2 - 8, 0, 9 - pieceinfo[25][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -9 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[26][4] else null, "砲", vect(pieceinfo[26][2] * 2 - 8, 0, 9 - pieceinfo[26][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -10 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[27][4] else null, "砲", vect(pieceinfo[27][2] * 2 - 8, 0, 9 - pieceinfo[27][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -11 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[28][4] else null, "卒", vect(pieceinfo[28][2] * 2 - 8, 0, 9 - pieceinfo[28][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -12 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[29][4] else null, "卒", vect(pieceinfo[29][2] * 2 - 8, 0, 9 - pieceinfo[29][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -13 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[30][4] else null, "卒", vect(pieceinfo[30][2] * 2 - 8, 0, 9 - pieceinfo[30][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -14 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[31][4] else null, "卒", vect(pieceinfo[31][2] * 2 - 8, 0, 9 - pieceinfo[31][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -15 else rgb(19, 85, 223))
    createInWorldText(getAllPlayers() if pieceinfo[32][4] else null, "卒", vect(pieceinfo[32][2] * 2 - 8, 0, 9 - pieceinfo[32][3] * 2), 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_COLOR, rgb(0, 0, 192) if selectpieceid != -16 else rgb(19, 85, 223))


rule "持续-玩家":
    @Event eachPlayer
    
    wait(0.25)
    eventPlayer.myviewid = 1
    playerviewlist1.append(eventPlayer)
    eventPlayer.startCamera(vect(0, 18, -1), vect(0, 0, -1.001))
    hudText(getAllPlayers(), null, "{0}{1}".format(heroIcon(eventPlayer.getHero()), eventPlayer), "胜{0} 负{1} 和{2}".format(eventPlayer.mywincount, eventPlayer.mylosecount, eventPlayer.mydrawcount), HudPosition.LEFT, 200 - eventPlayer.mywincount, Color.WHITE, Color.SKY_BLUE, Color.GREEN, HudReeval.VISIBILITY_SORT_ORDER_AND_STRING)
    hudHeader(eventPlayer if eventPlayer.ismynoteshow else null, "以下左/右均指鼠标键\r\n抢座模式: 蹲+左/右对应选择红/黑方\r\n排队模式: 蹲+左排队 蹲+右顺延一位\r\n对弈开始前同时按左右键离座\r\n按Q+左/右键调整鼠标灵敏度 当前: {0} % \r\n按Q+R显/隐棋子移动前的位置 当前: {1}\r\n\r\n{2}".format(round(eventPlayer.mymousespeed * 100), "显示" if eventPlayer.isstartpositionshow == 1 else "隐藏", "当前房主: {0}\r\n房主按蹲+Q终止当前对局\r\n房主按Q+F修改游戏模式 当前: {1}\r\n{2}".format("{0}{1}".format(hostPlayer, " (本人)" if eventPlayer == hostPlayer else ""), "排队" if isqueuemode else "抢座", "房主按Q+E+左/右键修改步时 当前: {0} 秒\r\n房主按Q+V切换将/帅显示模式 当前: {1}".format(overtime_time, kingdisplaymode))), HudPosition.TOP, -100, Color.BLUE, HudReeval.VISIBILITY_AND_STRING)
    eventPlayer.mymousespeed = 1
    eventPlayer.isstartpositionshow = 2
    #hudSubtext(eventPlayer, "\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n{0}".format("我的位置: {0}".format(queueplayerarray.index(eventPlayer) + 1) if isqueuemode and eventPlayer in queueplayerarray else ""), HudPosition.RIGHT, 19, Color.GREEN if queueplayerarray.index(eventPlayer) <= 1 else Color.TURQUOISE, HudReeval.VISIBILITY_STRING_AND_COLOR)
    hudSubtext(eventPlayer, "\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n{0}".format("我的位置: {0}".format(queueplayerarray.index(eventPlayer) + 1) if isqueuemode and eventPlayer in queueplayerarray else ""), HudPosition.RIGHT, 19, Color.GREEN if queueplayerarray.index(eventPlayer) <= 1 else Color.TURQUOISE, HudReeval.VISIBILITY_STRING_AND_COLOR)


def Sub2():
    @Name "棋子初始化-SUB2"
    
    board = [6, 8, 4, 2, 1, 3, 5, 9, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 11, 0, 12, 0, 13, 0, 14, 0, 15, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -12, 0, -13, 0, -14, 0, -15, 0, -16, 0, -10, 0, 0, 0, 0, 0, -11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6, -8, -4, -2, -1, -3, -5, -9, -7]
    pieceinfo[1] = [1, 1, 4, 0, 1]
    pieceinfo[2] = [2, 2, 3, 0, 1]
    pieceinfo[3] = [3, 2, 5, 0, 1]
    pieceinfo[4] = [4, 3, 2, 0, 1]
    pieceinfo[5] = [5, 3, 6, 0, 1]
    pieceinfo[6] = [6, 4, 0, 0, 1]
    pieceinfo[7] = [7, 4, 8, 0, 1]
    pieceinfo[8] = [8, 5, 1, 0, 1]
    pieceinfo[9] = [9, 5, 7, 0, 1]
    pieceinfo[10] = [10, 6, 1, 2, 1]
    pieceinfo[11] = [11, 6, 7, 2, 1]
    pieceinfo[12] = [12, 7, 0, 3, 1]
    pieceinfo[13] = [13, 7, 2, 3, 1]
    pieceinfo[14] = [14, 7, 4, 3, 1]
    pieceinfo[15] = [15, 7, 6, 3, 1]
    pieceinfo[16] = [16, 7, 8, 3, 1]
    pieceinfo[17] = [-1, 1, 4, 9, 1]
    pieceinfo[18] = [-2, 2, 3, 9, 1]
    pieceinfo[19] = [-3, 2, 5, 9, 1]
    pieceinfo[20] = [-4, 3, 2, 9, 1]
    pieceinfo[21] = [-5, 3, 6, 9, 1]
    pieceinfo[22] = [-6, 4, 0, 9, 1]
    pieceinfo[23] = [-7, 4, 8, 9, 1]
    pieceinfo[24] = [-8, 5, 1, 9, 1]
    pieceinfo[25] = [-9, 5, 7, 9, 1]
    pieceinfo[26] = [-10, 6, 1, 7, 1]
    pieceinfo[27] = [-11, 6, 7, 7, 1]
    pieceinfo[28] = [-12, 7, 0, 6, 1]
    pieceinfo[29] = [-13, 7, 2, 6, 1]
    pieceinfo[30] = [-14, 7, 4, 6, 1]
    pieceinfo[31] = [-15, 7, 6, 6, 1]
    pieceinfo[32] = [-16, 7, 8, 6, 1]


rule "选择棋子":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == true
    #@Condition who == eventPlayer.myid
    @Condition eventPlayer.myid != 0
    #@Condition ismoving == 0
    
    column = round(4 - eventPlayer.getHorizontalFacingAngle() * eventPlayer.mymousespeed / 2)
    row = round((9 - eventPlayer.getVerticalFacingAngle() * eventPlayer.mymousespeed) / 2)
    if eventPlayer.myid == -1 and player1 != player2:
        column = 8 - column
        row = 9 - row
    #smallMessage(getAllPlayers(), "{0},{1}".format(column, row))
    positionid = column + row * 9
    #正在自定义
    if abs(iscustoming) > 5 and ((column >= 10 and column <= 13 and row == 9) == false):
        #选择棋盘上的棋子
        #if board[positionid] and column >= 0 and column <= 8 and row >= 0 and row <= 9:
        if board[positionid] and column >= 0 and column <= 8 and row >= 0 and row <= 9 or column >= 10 and column <= 13 and row >= 3 and row <= 6 and 1 + ((6 - row) * 4) + ((column - 10) % 4) in board == false or column >= -5 and column <= -2 and row >= 3 and row <= 6 and (row - 3) * -4 + column + 1 in board == false:
            if board[positionid] and column >= 0 and column <= 8 and row >= 0 and row <= 9:
                selectpieceid = board[positionid]
                startcolumn = column
                startrow = row
                startpositionid = positionid
                #红
            elif column >= 10 and column <= 13 and row >= 3 and row <= 6 and 1 + ((6 - row) * 4) + ((column - 10) % 4) in board == false:
                selectpieceid = (pieceinfo[1 + ((6 - row) * 4) + ((column - 10) % 4)])[0]
                startpositionid = positionid
                #黑
            elif column >= -5 and column <= -2 and row >= 3 and row <= 6 and (row - 3) * -4 + column + 1 in board == false:
                selectpieceid = (pieceinfo[16 - ((row - 3) * -4 + column + 1)])[0]
                startpositionid = positionid
            #移动棋子
        elif selectpieceid:
            endcolumn = column
            endrow = row
            endpositionid = positionid
            #移动棋盘上的棋子
            #if selectpieceid in board:
            #在棋盘上移动
            if endcolumn >= 0 and endcolumn <= 8 and endrow >= 0 and endrow <= 9 and selectpieceid in board:
                if (selectpieceid == 1 and endpositionid in [3, 4, 5, 12, 13, 14, 21, 22, 23] == false) == false and ((selectpieceid == -1 and endpositionid in [66, 67, 68, 75, 76, 77, 84, 85, 86] == false) == false):
                    if (((selectpieceid == 2 or selectpieceid == 3) and endpositionid in [3, 5, 13, 21, 23] == false) == false) and (((selectpieceid == -2 or selectpieceid == -3) and endpositionid in [66, 68, 76, 84, 86] == false) == false):
                        if (((selectpieceid == 4 or selectpieceid == 5) and endpositionid in [2, 6, 18, 22, 26, 38, 42] == false) == false) and (((selectpieceid == -4 or selectpieceid == -5) and endpositionid in [47, 51, 63, 67, 71, 83, 87] == false) == false):
                            #smallMessage(getAllPlayers(), "移动")
                            board[startpositionid] = 0
                            temp = pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid]
                            temp[2] = endcolumn
                            temp[3] = endrow
                            pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid] = temp
                            board[endpositionid] = (pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid])[0]
                            selectpieceid = 0
                #上场
            elif endcolumn >= 0 and endcolumn <= 8 and endrow >= 0 and endrow <= 9 and selectpieceid in board == false:
                if (selectpieceid == 1 and endpositionid in [3, 4, 5, 12, 13, 14, 21, 22, 23] == false) == false and ((selectpieceid == -1 and endpositionid in [66, 67, 68, 75, 76, 77, 84, 85, 86] == false) == false):
                    if (((selectpieceid == 2 or selectpieceid == 3) and endpositionid in [3, 5, 13, 21, 23] == false) == false) and (((selectpieceid == -2 or selectpieceid == -3) and endpositionid in [66, 68, 76, 84, 86] == false) == false):
                        if (((selectpieceid == 4 or selectpieceid == 5) and endpositionid in [2, 6, 18, 22, 26, 38, 42] == false) == false) and (((selectpieceid == -4 or selectpieceid == -5) and endpositionid in [47, 51, 63, 67, 71, 83, 87] == false) == false):
                            #smallMessage(getAllPlayers(), "上场")
                            temp = pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid]
                            temp[2] = endcolumn
                            temp[3] = endrow
                            pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid] = temp
                            board[endpositionid] = (pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid])[0]
                            selectpieceid = 0
                #下场
            elif (endcolumn >= 0 and endcolumn <= 8 and endrow >= 0 and endrow <= 9) == false and selectpieceid in board == true and abs(selectpieceid) != 1:
                #smallMessage(getAllPlayers(), "下场")
                board[startpositionid] = 0
                temp = pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid]
                temp[2] = 10 + ((temp[0] - 1) % 4) if temp[0] > 0 else -5 + ((temp[0] + 16) % 4)
                temp[3] = 6 - (floor((temp[0] - 1) / 4)) if temp[0] > 0 else 6 - (floor((temp[0] + 16) / 4))
                pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid] = temp
        return
    if column < 0 or column > 8 or row < 0 or row > 9:
        if gamestat == "对局中":
            async(Sub3, AsyncBehavior.RESTART)
        return
    if who != eventPlayer.myid or ismoving != 0:
        return
    if gamestat != "对局中":
        return
    #smallMessage(getAllPlayers(), "{0}----{1}----{2}".format(board[positionid], 0, 0))
    #smallMessage(getAllPlayers(), "{0}----{1}----{2}".format(column, row, positionid))
    #column = round((player1.getHorizontalFacingAngle() + 8) / 2)
    #row = round((9 - player1.getVerticalFacingAngle()) / 2)
    #选定己方棋子
    if board[positionid] * eventPlayer.myid > 0:
        selectpieceid = board[positionid][0]
        startpositionid = positionid
        startcolumn = column
        startrow = row
        selecttypeid = (pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid])[1]
        #走棋
    elif selectpieceid * eventPlayer.myid > 0:
        endpositionid = positionid
        endcolumn = column
        endrow = row
        async(Sub0, AsyncBehavior.RESTART)
        #smallMessage(getAllPlayers(), "走")


def Sub0():
    @Name "判断允许走棋-SUB0"
    
    #将
    if selecttypeid == 1:
        #田字格
        if (abs(startcolumn - endcolumn) + (abs(startrow - endrow)) == 1 and (endrow <= 2 or endrow >= 7)) and abs(endcolumn - 4) <= 1:
            async(Sub1, AsyncBehavior.RESTART)
        #飞将
        if startcolumn == endcolumn and board[endpositionid] == 0 - eventPlayer.myid:
            for I in range(min(startpositionid, endpositionid) + 9, max(startpositionid, endpositionid), 9):
                if board[I] != 0:
                    return
            async(Sub1, AsyncBehavior.RESTART)
        #士
    elif selecttypeid == 2:
        #田字格
        if (abs((startcolumn - endcolumn) * (startrow - endrow)) == 1 and (endrow <= 2 or endrow >= 7)) and abs(endcolumn - 4) <= 1:
            async(Sub1, AsyncBehavior.RESTART)
        #象
    elif selecttypeid == 3:
        if abs(startcolumn - endcolumn) == 2 and abs(startrow - endrow) == 2 and endrow != 6 and endrow != 3:
            #堵象眼
            if board[(startpositionid + endpositionid) / 2] != 0:
                return
            async(Sub1, AsyncBehavior.RESTART)
        #车
    elif selecttypeid == 4:
        #横
        if startrow == endrow:
            for I in range(min(startpositionid, endpositionid) + 1, max(startpositionid, endpositionid)):
                if board[I] != 0:
                    return
            async(Sub1, AsyncBehavior.RESTART)
            #竖
        elif startcolumn == endcolumn:
            for I in range(min(startpositionid, endpositionid) + 9, max(startpositionid, endpositionid), 9):
                if board[I] != 0:
                    return
            async(Sub1, AsyncBehavior.RESTART)
        #马
    elif selecttypeid == 5:
        if abs((startcolumn - endcolumn) * (startrow - endrow)) == 2:
            #蹩马腿
            if board[round(startcolumn + ((endcolumn - startcolumn) * 0.4)) + ((round(startrow + ((endrow - startrow) * 0.4))) * 9)] != 0:
                return
            async(Sub1, AsyncBehavior.RESTART)
        #炮
    elif selecttypeid == 6:
        #横
        if startrow == endrow:
            pieceonwaycount = 0
            for I in range(min(startpositionid, endpositionid) + 1, max(startpositionid, endpositionid)):
                if board[I] != 0:
                    pieceonwaycount++
            #不能吃
            if pieceonwaycount == 1:
                if board[endpositionid] == 0:
                    return
                #不能走
            elif pieceonwaycount > 0 or board[endpositionid] != 0:
                return
            async(Sub1, AsyncBehavior.RESTART)
            #竖
        elif startcolumn == endcolumn:
            pieceonwaycount = 0
            for I in range(min(startpositionid, endpositionid) + 9, max(startpositionid, endpositionid), 9):
                if board[I] != 0:
                    pieceonwaycount++
            #不能吃
            if pieceonwaycount == 1:
                if board[endpositionid] == 0:
                    return
                #不能走
            elif pieceonwaycount > 0 or board[endpositionid] != 0:
                return
            async(Sub1, AsyncBehavior.RESTART)
        #卒
    elif selecttypeid == 7:
        #直走
        if startcolumn == endcolumn and endrow - startrow == eventPlayer.myid:
            async(Sub1, AsyncBehavior.RESTART)
            return
        #横走
        if startrow == endrow and abs(endcolumn - startcolumn) == 1:
            if startrow >= 5 and eventPlayer.myid == 1 or startrow <= 4 and eventPlayer.myid == -1:
                async(Sub1, AsyncBehavior.RESTART)
                return


def Sub1():
    @Name "棋子移动-SUB1 不知为何直接调用子程序有变量延迟问题 所以这里为了判断将军把SUB0简单修改后放进来"
    
    if eventPlayer.myid == isdrawing:
        isdrawing = 0
    if eventPlayer.myid == isretracting:
        isretracting = 0
    if eventPlayer.myid * iscustoming > 0:
        iscustoming = 0
    (player1 if who == 1 else player2).mypieceinfoforretract = pieceinfo
    (player1 if who == 1 else player2).myboardforretract = board
    piecestartposition = vect((startcolumn - 4) * 2, 0, (4.5 - startrow) * 2)
    playEffect(getAllPlayers(), DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, vect(0, 0, 0), 80)
    chaseAtRate(time, 0, 0)
    ismoving = eventPlayer.myid
    #smallMessage(getAllPlayers(), "可走")
    distancetomove_xy = sqrt((endcolumn - startcolumn) * (endcolumn - startcolumn) + ((endrow - startrow) * (endrow - startrow)))
    disableInspector()
    for I in range(0, distancetomove_xy, 0.12):
        temp = pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid]
        temp[2] = startcolumn + (((endcolumn - startcolumn) * I) / distancetomove_xy)
        temp[3] = startrow + (((endrow - startrow) * I) / distancetomove_xy)
        pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid] = temp
        wait()
    enableInspector()
    temp[2] = endcolumn
    temp[3] = endrow
    pieceinfo[selectpieceid if selectpieceid > 0 else 16 - selectpieceid] = temp
    ismoving = 0
    board[startpositionid] = 0
    #吃子
    if board[endpositionid] != 0:
        playEffect(getAllPlayers(), DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, vect(0, 0, 0), 100)
        temp = pieceinfo[board[endpositionid] if board[endpositionid] > 0 else 16 - board[endpositionid]]
        temp[2] = ((1000 + random.uniform(-200, 200)) * who) * -1
        temp[2] = 10 + ((temp[0] - 1) % 4) if temp[0] > 0 else -5 + ((temp[0] + 16) % 4)
        temp[3] = 6 - (floor((temp[0] - 1) / 4)) if temp[0] > 0 else 6 - (floor((temp[0] + 16) / 4))
        temp[4] = 0
        pieceinfo[board[endpositionid] if board[endpositionid] > 0 else 16 - board[endpositionid]] = temp
        #吃将
        if abs(temp[0]) == 1:
            if temp[0] == 1:
                bigMessage(getAllPlayers(), "{0} 获胜！".format(player2))
                if player1 != player2:
                    player1.mylosecount++
                    player2.mywincount++
            else:
                bigMessage(getAllPlayers(), "{0} 获胜！".format(player1))
                if player1 != player2:
                    player1.mywincount++
                    player2.mylosecount++
            gamestat = "对局完成"
            return
    board[endpositionid] = selectpieceid
    #开始检测将军
    endcolumn = (pieceinfo[17 if eventPlayer.myid == 1 else 1])[2]
    endrow = (pieceinfo[17 if eventPlayer.myid == 1 else 1])[3]
    endpositionid = endcolumn + endrow * 9
    ischeckcalc = eventPlayer.myid
    disableInspector()
    for M in range(1, 17):
        #跳过士象
        if M == 2:
            M = 6
        selecttypeid = (pieceinfo[M if eventPlayer.myid == 1 else M + 16])[1]
        startcolumn = (pieceinfo[M if eventPlayer.myid == 1 else M + 16])[2]
        startrow = (pieceinfo[M if eventPlayer.myid == 1 else M + 16])[3]
        startpositionid = startcolumn + startrow * 9
        ischeckcalc = eventPlayer.myid
        #将
        if selecttypeid == 1:
            #飞将
            if startcolumn == endcolumn and board[endpositionid] == 0 - who:
                for I in range(min(startpositionid, endpositionid) + 9, max(startpositionid, endpositionid), 9):
                    if board[I] != 0:
                        ischeckcalc = -666 if ischeckcalc != 666 else ischeckcalc
                ischeckcalc = 666 if ischeckcalc != -666 else ischeckcalc
            #车
        elif selecttypeid == 4:
            #横
            if startrow == endrow:
                for I in range(min(startpositionid, endpositionid) + 1, max(startpositionid, endpositionid)):
                    if board[I] != 0:
                        ischeckcalc = -666 if ischeckcalc != 666 else ischeckcalc
                ischeckcalc = 666 if ischeckcalc != -666 else ischeckcalc
                #竖
            elif startcolumn == endcolumn:
                for I in range(min(startpositionid, endpositionid) + 9, max(startpositionid, endpositionid), 9):
                    if board[I] != 0:
                        ischeckcalc = -666 if ischeckcalc != 666 else ischeckcalc
                ischeckcalc = 666 if ischeckcalc != -666 else ischeckcalc
            #马
        elif selecttypeid == 5:
            if abs((startcolumn - endcolumn) * (startrow - endrow)) == 2:
                #蹩马腿
                if board[round(startcolumn + ((endcolumn - startcolumn) * 0.4)) + ((round(startrow + ((endrow - startrow) * 0.4))) * 9)] != 0:
                    ischeckcalc = -666 if ischeckcalc != 666 else ischeckcalc
                ischeckcalc = 666 if ischeckcalc != -666 else ischeckcalc
            #炮
        elif selecttypeid == 6:
            #横
            if startrow == endrow:
                pieceonwaycount = 0
                for I in range(min(startpositionid, endpositionid) + 1, max(startpositionid, endpositionid)):
                    if board[I] != 0:
                        pieceonwaycount++
                #不能吃
                if pieceonwaycount == 1:
                    if board[endpositionid] == 0:
                        ischeckcalc = -666 if ischeckcalc != 666 else ischeckcalc
                    #不能走
                elif pieceonwaycount > 0 or board[endpositionid] != 0:
                    ischeckcalc = -666 if ischeckcalc != 666 else ischeckcalc
                ischeckcalc = 666 if ischeckcalc != -666 else ischeckcalc
                #竖
            elif startcolumn == endcolumn:
                pieceonwaycount = 0
                for I in range(min(startpositionid, endpositionid) + 9, max(startpositionid, endpositionid), 9):
                    if board[I] != 0:
                        pieceonwaycount++
                #不能吃
                if pieceonwaycount == 1:
                    if board[endpositionid] == 0:
                        ischeckcalc = -666 if ischeckcalc != 666 else ischeckcalc
                    #不能走
                elif pieceonwaycount > 0 or board[endpositionid] != 0:
                    ischeckcalc = -666 if ischeckcalc != 666 else ischeckcalc
                ischeckcalc = 666 if ischeckcalc != -666 else ischeckcalc
            #卒
        elif selecttypeid == 7:
            #直走
            if startcolumn == endcolumn and endrow - startrow == eventPlayer.myid:
                ischeckcalc = 666 if ischeckcalc != -666 else ischeckcalc
                ischeckcalc = -666 if ischeckcalc != 666 else ischeckcalc
            #横走
            if startrow == endrow and abs(endcolumn - startcolumn) == 1:
                if startrow >= 5 and eventPlayer.myid == 1 or startrow <= 4 and eventPlayer.myid == -1:
                    ischeckcalc = 666 if ischeckcalc != -666 else ischeckcalc
                    ischeckcalc = -666 if ischeckcalc != 666 else ischeckcalc
        if ischeckcalc == 666:
            break
    enableInspector()
    #wait(0.05)
    if ischeckcalc == 666:
        bigMessage(getAllPlayers(), " 将！")
        #bigMessage(getAllPlayers(), "{0}---{1}----{2}".format("{0}, {1}".format(startcolumn, startrow), "{0}, {1}".format(endcolumn, endrow), selecttypeid))
        playEffect(getAllPlayers(), DynamicEffect.EXPLOSION_SOUND, Color.WHITE, vect(0, 0, 0), 100)
    ischeckcalc = 0
    who *= -1
    if player1 == player2:
        eventPlayer.myid *= -1


rule "红方回合":
    @Condition who == 1
    @Condition gamestat == "对局中"
    
    #if player1 == player2:
    #playerviewlist0 = playerviewlist0.exclude(player1)
    #playerviewlist2 = playerviewlist2.exclude(player1)
    #playerviewlist1 = playerviewlist1.concat(player1)
    #player1.startCamera(vect(0, 18, -1), vect(0, 0, -1.001))
    #__end__()
    time = overtime_time
    chaseAtRate(time, 0, 1)
    ismoving = 0


rule "黑方回合":
    @Condition who == -1
    @Condition gamestat == "对局中"
    
    #if player1 == player2:
    #playerviewlist0 = playerviewlist0.exclude(player2)
    #playerviewlist1 = playerviewlist1.exclude(player2)
    #playerviewlist2 = playerviewlist2.concat(player2)
    #player2.startCamera(vect(0, 18, 1), vect(0, 0, 1.001))
    #__end__()
    time = overtime_time
    chaseAtRate(time, 0, 1)
    ismoving = 0


rule "test":
    @Event eachPlayer
    
    eventPlayer.startScalingSize(20)
    eventPlayer.setMoveSpeed(1000)
    wait(10)
    if "{0}".format(eventPlayer) == "死寂天空":
        eventPlayer.startForcingHero(Hero.SOLDIER)
    eventPlayer.stopForcingCurrentHero()


rule "切换视角/英雄":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.MELEE) == true
    @Condition eventPlayer.isHoldingButton(Button.ULTIMATE) == false
    @Condition eventPlayer.myid == 0
    
    playerviewlist0 = playerviewlist0.exclude(eventPlayer)
    playerviewlist1 = playerviewlist1.exclude(eventPlayer)
    playerviewlist2 = playerviewlist2.exclude(eventPlayer)
    eventPlayer.myviewid = (eventPlayer.myviewid + 1) % 3
    if eventPlayer.myviewid == 1:
        playerviewlist1 = playerviewlist1.concat(eventPlayer)
        eventPlayer.startCamera(vect(0, 18, -1), vect(0, 0, -1.001))
    elif eventPlayer.myviewid == 2:
        playerviewlist2 = playerviewlist2.concat(eventPlayer)
        eventPlayer.startCamera(vect(0, 18, 1), vect(0, 0, 1.001))
    else:
        playerviewlist0 = playerviewlist0.concat(eventPlayer)
        eventPlayer.stopCamera()
    waitUntil(eventPlayer.isHoldingButton(Button.MELEE) == false, 0.8)
    if eventPlayer.isHoldingButton(Button.MELEE) == false:
        return
    showselectherolist = showselectherolist.concat(eventPlayer)
    playerviewlist0 = playerviewlist0.concat(eventPlayer)
    playerviewlist1 = playerviewlist1.exclude(eventPlayer)
    playerviewlist2 = playerviewlist2.exclude(eventPlayer)
    eventPlayer.stopCamera()
    eventPlayer.teleport(vect(0, 0, 0))
    eventPlayer.setFacing(vect(cosDeg(360 / len(getAllHeroes()) * getAllHeroes().index(eventPlayer.getHero())), 0, sinDeg(360 / len(getAllHeroes()) * getAllHeroes().index(eventPlayer.getHero()))), Relativity.TO_WORLD)
    bigMessage(eventPlayer, "松开近战键时切换为面对的英雄")
    waitUntil(eventPlayer.isHoldingButton(Button.MELEE) == false, 99999)
    eventPlayer.startForcingHero(getAllHeroes()[floor((((450 - eventPlayer.getHorizontalFacingAngle() + 180 / len(getAllHeroes())) % 360) / 360) * len(getAllHeroes()))])
    eventPlayer.stopForcingCurrentHero()
    showselectherolist = showselectherolist.exclude(eventPlayer)
    eventPlayer.myviewid = 0


rule "隐藏英雄HUD":
    @Event eachPlayer
    @Condition eventPlayer in playerviewlist0 == false
    
    eventPlayer.disableHeroHud()


rule "恢复英雄HUD":
    @Event eachPlayer
    @Condition eventPlayer in playerviewlist0 == true
    
    eventPlayer.enableHeroHud()


rule "重置视角":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) == true
    @Condition eventPlayer.myid != 0
    
    eventPlayer.setFacing(Vector.FORWARD, Relativity.TO_WORLD)


rule "禁用武器":
    @Event eachPlayer
    @Condition eventPlayer.myid != 0
    
    eventPlayer.setPrimaryFireEnabled(false)
    eventPlayer.setSecondaryFireEnabled(false)
    eventPlayer.setAbility1Enabled(false)
    eventPlayer.setAbility2Enabled(false)


rule "启用武器":
    @Event eachPlayer
    @Condition eventPlayer.myid == 0
    
    eventPlayer.setPrimaryFireEnabled(true)
    eventPlayer.setSecondaryFireEnabled(true)
    eventPlayer.setAbility1Enabled(true)
    eventPlayer.setAbility2Enabled(true)


rule "选红方":
    @Event eachPlayer
    @Condition gamestat == "等待对局"
    @Condition isqueuemode == 0
    @Condition eventPlayer.isHoldingButton(Button.CROUCH) == true
    @Condition eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == true
    
    if getNumberOfPlayers(Team.1) > 1 and getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime < 10 and entityExists(player2):
        bigMessage(eventPlayer, "由于还有另外 {0} 名玩家，请等待 {1} 秒继续选边".format(getNumberOfPlayers(Team.1) - 1, 10 - (getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime)))
        wait(min(3, 10 - (getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime)))
        return
    if entityExists(player1) == false:
        player1 = eventPlayer
        player1name = "{0}".format(eventPlayer)
        eventPlayer.mylastsidechoosetime = getTotalTimeElapsed()


rule "选黑方":
    @Event eachPlayer
    @Condition gamestat == "等待对局"
    @Condition isqueuemode == 0
    @Condition eventPlayer.isHoldingButton(Button.CROUCH) == true
    @Condition eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) == true
    
    if getNumberOfPlayers(Team.1) > 1 and getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime < 10 and entityExists(player1):
        bigMessage(eventPlayer, "由于还有另外 {0} 名玩家，请等待 {1} 秒继续选边".format(getNumberOfPlayers(Team.1) - 1, 10 - (getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime)))
        wait(min(3, 10 - (getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime)))
        return
    if entityExists(player2) == false:
        player2 = eventPlayer
        player2name = "{0}".format(eventPlayer)
        eventPlayer.mylastsidechoosetime = getTotalTimeElapsed()


rule "开始对局":
    @Condition gamestat == "等待对局"
    @Condition (player1 and player2) == true
    #@Condition (player1 or player2) == true
    
    gamestat = "开局动画"
    isdrawing = 0
    isretracting = 0
    iscustoming = 0
    selectpieceid = 0
    #双人模式
    if player1 != player2:
        playerviewlist0 = playerviewlist0.exclude(player1)
        playerviewlist1 = playerviewlist1.exclude(player1)
        playerviewlist2 = playerviewlist2.exclude(player1)
        playerviewlist1 = playerviewlist1.concat(player1)
        playerviewlist0 = playerviewlist0.exclude(player2)
        playerviewlist1 = playerviewlist1.exclude(player2)
        playerviewlist2 = playerviewlist2.exclude(player2)
        playerviewlist2 = playerviewlist2.concat(player2)
        player1.startCamera(vect(0, 18, -1), vect(0, 0, -1.001))
        player2.startCamera(vect(0, 18, 1), vect(0, 0, 1.001))
        disableInspector()
        for N in range(1, 33):
            temp = pieceinfo[N]
            temp[4] = 0
            pieceinfo[N] = temp
        enableInspector()
        varvs = -2.4
        chaseAtRate(varvs, 2.4, 2, ChaseRateReeval.NONE)
        createInWorldText(getAllPlayers(), "{0}{1}".format(heroIcon(player1.getHero()), player1), vect(varvs * 2 + ((abs(varvs) / varvs * ((abs(varvs) - 0.8) ** 2)) * 12 if abs(varvs) >= 0.8 else 0), 0, 4), 6, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_STRING, Color.RED)
        vstextid[0] = getLastCreatedText()
        createInWorldText(getAllPlayers(), "ＶＳ．", vect(0, 0, 0), 6, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
        vstextid[1] = getLastCreatedText()
        createInWorldText(getAllPlayers(), "{0}{1}".format(heroIcon(player2.getHero()), player2), vect(varvs * -2 - ((abs(varvs) / varvs * ((abs(varvs) - 0.8) ** 2)) * 12 if abs(varvs) >= 0.8 else 0), 0, -4), 6, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_STRING, rgb(0, 0, 192))
        vstextid[2] = getLastCreatedText()
        wait(2.4)
        destroyInWorldText(vstextid[0])
        destroyInWorldText(vstextid[1])
        destroyInWorldText(vstextid[2])
        who = 1
        player1.myid = 1
        player2.myid = -1
        #单人模式
    else:
        bigMessage(getAllPlayers(), "{0} 单人模式".format(player1))
        who = 1
        player1.myid = 1
        playerviewlist0 = playerviewlist0.exclude(player1)
        playerviewlist1 = playerviewlist1.exclude(player1)
        playerviewlist2 = playerviewlist2.exclude(player1)
        playerviewlist1 = playerviewlist1.concat(player1)
        player1.startCamera(vect(0, 18, -1), vect(0, 0, -1.001))
    async(Sub2, AsyncBehavior.RESTART)
    time = overtime_time
    gamestat = "对局中"
    player1.setFacing(Vector.FORWARD, Relativity.TO_WORLD)
    player2.setFacing(Vector.FORWARD, Relativity.TO_WORLD)
    player1.myovertimecount = 0
    player2.myovertimecount = 0
    piecestartposition = vect(1000, -20, 1000)


rule "对局完成":
    @Condition gamestat == "对局完成"
    
    playEffect(getAllPlayers(), DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, vect(0, 0, 0), 100)
    time = 5
    who = 0
    chaseAtRate(time, 0, 1)
    wait(5)
    player1.myid = 0
    player2.myid = 0
    player1 = null
    player2 = null
    if getTotalTimeElapsed() < 15600:
        gamestat = "等待对局"
    else:
        bigMessage(getAllPlayers(), "服务器即将自动重启 ( 1 / 3 )")
        wait(2)
        bigMessage(getAllPlayers(), "服务器即将自动重启 ( 2 / 3 )")
        wait(2)
        bigMessage(getAllPlayers(), "服务器即将自动重启 ( 3 / 3 )")
        wait(2)
        restartMatch()


rule "超时负":
    @Condition time == 0
    @Condition gamestat == "对局中"
    
    if ((player1 if who == 1 else player2).myovertimecount) < 3:
        (player1 if who == 1 else player2).myovertimecount++
        time = 10
        wait(0.05)
        bigMessage(getAllPlayers(), "{0} 正在使用第 {1} 次加时".format(player1 if who == 1 else player2, (player1 if who == 1 else player2).myovertimecount))
        return
    if player1 != player2:
        if who == 1:
            bigMessage(getAllPlayers(), "{0} 超时， {1} 获胜！".format(player1, player2))
            player1.mylosecount++
            player2.mywincount++
        else:
            bigMessage(getAllPlayers(), "{0} 超时， {1} 获胜！".format(player2, player1))
            player1.mywincount++
            player2.mylosecount++
    else:
        bigMessage(getAllPlayers(), "{0} 超时， 退出对局".format(player1))
    gamestat = "对局完成"


rule "玩家退出":
    @Event playerLeft
    
    if gamestat == "对局中":
        if player1 != player2:
            if entityExists(player1) == false:
                gamestat = "对局完成"
                bigMessage(getAllPlayers(), "{0} 逃跑， {1} 获胜！".format(player1name, player2))
                player2.mywincount++
            elif entityExists(player2) == false:
                gamestat = "对局完成"
                bigMessage(getAllPlayers(), "{0} 逃跑， {1} 获胜！".format(player2name, player1))
                player1.mywincount++
        elif entityExists(player1) == false:
            gamestat = "对局完成"
            bigMessage(getAllPlayers(), "{0} 逃跑！".format(player1name))
    if entityExists(player1) == false:
        player1 = null
        if gamestat == "开局动画":
            gamestat = "对局完成"
            bigMessage(getAllPlayers(), "{0} 逃跑！".format(player1name))
    if entityExists(player2) == false:
        player2 = null
        if gamestat == "开局动画":
            gamestat = "对局完成"
            bigMessage(getAllPlayers(), "{0} 逃跑！".format(player2name))
    queueplayerarray = [player for player in queueplayerarray if entityExists(player)]
    async(Sub4, AsyncBehavior.RESTART)
    #setMatchTime(3599)


rule "房主终止对局":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer == hostPlayer
    @Condition eventPlayer.isHoldingButton(Button.CROUCH) == true
    @Condition eventPlayer.isHoldingButton(Button.ULTIMATE) == true
    
    bigMessage(getAllPlayers(), "房主终止了对局！")
    gamestat = "对局完成"


rule "玩家接近棋盘范围":
    @Event eachPlayer
    @Condition distance(eventPlayer, vect(0, 0, 0)) <= 24
    
    #eventPlayer.teleport(vect(random.uniform(-40, 40), 0, random.uniform(-40, 40)))
    #eventPlayer.setFacing(vectorTowards(eventPlayer.getEyePosition(), vect(0, 0, 0)), Relativity.TO_WORLD)
    #wait(0.25)
    #if ruleCondition:
    #        loop()
    eventPlayer.setInvisibility(Invis.ALL)
    smallMessage(eventPlayer, "进入隐身模式")
    waitUntil(distance(eventPlayer, vect(0, 0, 0)) > 24, 99999)
    eventPlayer.setInvisibility(Invis.NONE)
    smallMessage(eventPlayer, "离开隐身模式")


rule "10秒倒计时提 示":
    @Condition gamestat == "对局中"
    @Condition time <= 10
    
    playEffect(player1 if who == 1 else player2, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, player1 if who == 1 else player2, 103 - time * 3)
    wait(1)
    if ruleCondition:
        loop()


def Sub3():
    @Name "求和/认输/悔棋/摆子-SUB3"
    
    #求和
    if column == 10 and row == 9 and gamestat == "对局中":
        #smallMessage(getAllPlayers(), "求和")
        #提出和棋
        if isdrawing == 0:
            #双人和棋
            if player1 != player2:
                bigMessage(getAllPlayers(), "{0} 提议和棋\r\n同意请点击对应按钮".format(eventPlayer))
                isdrawing = eventPlayer.myid
                #单人和棋
            else:
                bigMessage(getAllPlayers(), "{0} 不玩了".format(eventPlayer))
                gamestat = "对局完成"
            #同意和棋
        elif eventPlayer.myid == isdrawing * -1:
            isdrawing = 0
            bigMessage(getAllPlayers(), "{0} 同意和棋，对局结束。".format(eventPlayer))
            gamestat = "对局完成"
            player1.mydrawcount++
            player2.mydrawcount++
        #认输
    elif column == 11 and row == 9 and gamestat == "对局中":
        #smallMessage(getAllPlayers(), "认输")
        #双人认输
        if player1 != player2:
            bigMessage(getAllPlayers(), "{0} 认输， {1} 获胜！".format(eventPlayer, player2 if eventPlayer.myid == 1 else player1))
            (player2 if eventPlayer.myid == 1 else player1).mywincount++
            (player1 if eventPlayer.myid == 1 else player2).mylosecount++
            gamestat = "对局完成"
            #单人认输
        else:
            bigMessage(getAllPlayers(), "{0} 不玩了".format(eventPlayer))
            gamestat = "对局完成"
        #悔棋
    elif column == 12 and row == 9 and gamestat == "对局中":
        #smallMessage(getAllPlayers(), "悔棋")
        #提出悔棋
        if isretracting == 0:
            #双人悔棋
            if player1 != player2:
                #可悔棋
                if eventPlayer.mypieceinfoforretract != 0:
                    bigMessage(getAllPlayers(), "{0} 申请悔棋\r\n同意请点击对应按钮".format(eventPlayer))
                    isretracting = eventPlayer.myid
                else:
                    bigMessage(eventPlayer, "现在还不能悔棋")
                #单人悔棋
            else:
                if eventPlayer.mypieceinfoforretract != 0:
                    pieceinfo = eventPlayer.mypieceinfoforretract
                    board = eventPlayer.myboardforretract
                    eventPlayer.mypieceinfoforretract = 0
                    eventPlayer.myboardforretract = 0
                    who *= -1
                    eventPlayer.myid *= -1
                else:
                    bigMessage(eventPlayer, "现在还不能悔棋")
            #同意悔棋
        elif eventPlayer.myid == isretracting * -1:
            bigMessage(getAllPlayers(), "{0} 同意悔棋".format(eventPlayer))
            pieceinfo = (player2 if eventPlayer.myid == 1 else player1).mypieceinfoforretract
            board = (player2 if eventPlayer.myid == 1 else player1).myboardforretract
            (player2 if eventPlayer.myid == 1 else player1).mypieceinfoforretract = 0
            (player2 if eventPlayer.myid == 1 else player1).myboardforretract = 0
            who = eventPlayer.myid * -1
            time = overtime_time
            isretracting = 0
        #摆子
    elif column == 13 and row == 9 and gamestat == "对局中":
        #双人摆子
        if player1 != player2:
            if iscustoming == 0:
                iscustoming = eventPlayer.myid
                bigMessage(getAllPlayers(), "{0} 申请摆子\r\n同意请点击对应按钮".format(eventPlayer))
            elif iscustoming == eventPlayer.myid * -1:
                pieceinfofcustom = pieceinfo
                boardforcustom = board
                bigMessage(getAllPlayers(), "{0} 同意摆子\r\n接受方再次点击对应按钮确认\r\n任意方按右键取消".format(eventPlayer))
                iscustoming = eventPlayer.myid * -10
                time = 60
                for N in range(1, 33):
                    temp = pieceinfo[N]
                    temp[4] = 1
                    pieceinfo[N] = temp
            elif iscustoming == eventPlayer.myid * -10:
                bigMessage(getAllPlayers(), "{0} 确认了摆子状态".format(eventPlayer))
                iscustoming = 0
                for N in range(1, 33):
                    temp = pieceinfo[N]
                    if temp[2] <= -1 or temp[2] >= 9:
                        temp[4] = 0
                        pieceinfo[N] = temp
            elif iscustoming == eventPlayer.myid:
                bigMessage(getAllPlayers(), "{0} 完成摆子，等待对方确认".format(eventPlayer))
            #单人摆子
        else:
            if iscustoming == 0:
                pieceinfofcustom = pieceinfo
                boardforcustom = board
                iscustoming = eventPlayer.myid * 10
                time = 60
                bigMessage(getAllPlayers(), "正在摆子\r\n右键可取消\r\n再次点击摆子按钮退出")
                for N in range(1, 33):
                    temp = pieceinfo[N]
                    temp[4] = 1
                    pieceinfo[N] = temp
            else:
                iscustoming = 0
                time = min(overtime_time, time)
                bigMessage(getAllPlayers(), "已完成摆子")
                for N in range(1, 33):
                    temp = pieceinfo[N]
                    if temp[2] <= -1 or temp[2] >= 9:
                        temp[4] = 0
                        pieceinfo[N] = temp


rule "显示更多功能":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.ULTIMATE) == true
    
    eventPlayer.ismynoteshow = 1
    waitUntil(eventPlayer.isHoldingButton(Button.ULTIMATE) == false, 99999)
    eventPlayer.ismynoteshow = 0


rule "修改鼠标速度":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.ULTIMATE) == true
    @Condition (eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) or eventPlayer.isHoldingButton(Button.SECONDARY_FIRE)) == true
    @Condition eventPlayer.isHoldingButton(Button.ABILITY_2) == false
    
    if eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == true:
        eventPlayer.mymousespeed = max(eventPlayer.mymousespeed - 0.1, 0.2)
    elif eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) == true:
        eventPlayer.mymousespeed = min(eventPlayer.mymousespeed + 0.1, 3)
    wait(0.25)
    if eventPlayer.isHoldingButton(Button.ULTIMATE) and eventPlayer.isHoldingButton(Button.ABILITY_2) == false:
        loop()
    bigMessage(eventPlayer, "已将鼠标速度修改为 {0} %".format(round(eventPlayer.mymousespeed * 100)))


rule "显示/隐藏棋子起始位置":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.ULTIMATE) == true
    @Condition eventPlayer.isHoldingButton(Button.RELOAD) == true
    
    if eventPlayer.isstartpositionshow == 2:
        createInWorldText(eventPlayer if gamestat != "等待对局" and eventPlayer.isstartpositionshow else null, "◇", piecestartposition, 4, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_STRING, Color.GREEN)
    eventPlayer.isstartpositionshow = abs(eventPlayer.isstartpositionshow - 1)
    wait(0.03)
    bigMessage(eventPlayer, "已 {0} 棋子移动前的位置".format("显示" if eventPlayer.isstartpositionshow == 1 else "隐藏"))


rule "房主修改步时":
    @Event eachPlayer
    @Condition eventPlayer == hostPlayer
    @Condition eventPlayer.isHoldingButton(Button.ULTIMATE) == true
    @Condition (eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) or eventPlayer.isHoldingButton(Button.SECONDARY_FIRE)) == true
    @Condition eventPlayer.isHoldingButton(Button.ABILITY_2) == true
    
    if eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == true:
        overtime_time = max(overtime_time - 5, 10)
    elif eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) == true:
        overtime_time = min(overtime_time + 5, 120)
    wait(0.25)
    if eventPlayer.isHoldingButton(Button.ULTIMATE) and eventPlayer.isHoldingButton(Button.ABILITY_2):
        loop()
    bigMessage(getAllPlayers(), "房主将步时修改为 {0} 秒".format(overtime_time))


rule "房主修改排队模式":
    @Event eachPlayer
    @Condition eventPlayer == hostPlayer
    @Condition eventPlayer.isHoldingButton(Button.ULTIMATE) == true
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    
    isqueuemode = abs(isqueuemode - 1)
    wait(0.05)
    bigMessage(getAllPlayers(), "房主将游戏修改为 {0} 模式".format("排队" if isqueuemode else "抢座"))


rule "右键取消摆子":
    @Event eachPlayer
    @Condition abs(iscustoming) > 2
    @Condition eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) == true
    @Condition (player1 == eventPlayer or player2 == eventPlayer) == true
    
    bigMessage(getAllPlayers(), "{0} 取消了摆子".format(eventPlayer))
    iscustoming = 0
    pieceinfo = pieceinfofcustom
    board = boardforcustom
    for N in range(1, 33):
        temp = pieceinfo[N]
        if temp[2] <= -1 or temp[2] >= 9:
            temp[4] = 0
            pieceinfo[N] = temp


rule "切换将帅显示模式":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.MELEE) == true
    @Condition eventPlayer.isHoldingButton(Button.ULTIMATE) == true
    @Condition eventPlayer == hostPlayer
    
    if kingdisplaymode == "文字":
        kingdisplaymode = "头像"
    else:
        kingdisplaymode = "文字"
    wait(0.03)
    bigMessage(getAllPlayers(), "房主将将/帅显示模式切换为 {0}".format(kingdisplaymode))


rule "下座":
    @Event eachPlayer
    @Condition (eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) and eventPlayer.isHoldingButton(Button.SECONDARY_FIRE)) == true
    @Condition eventPlayer.isHoldingButton(Button.CROUCH) == false
    @Condition gamestat == "等待对局"
    @Condition (player1 and player2) == false
    
    if eventPlayer == player1:
        player1 = null
    elif eventPlayer == player2:
        player2 = null


rule "debug":
    @Event eachPlayer
    @Disabled
    
    hudHeader(eventPlayer, "{0}----{1}".format(raycast(eventPlayer.getEyePosition(), eventPlayer.getEyePosition() + eventPlayer.getFacingDirection() * 100, null, eventPlayer, false).getHitPosition(), eventPlayer.getFacingDirection()), HudPosition.LEFT, -199, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    #createInWorldText(getAllPlayers(), "帥 仕 相 俥 傌 炮 兵\r\n將 士 象 車 馬 包 卒", vect(40, 40, 40), 3, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_STRING)
    hudHeader(eventPlayer, "{0}----{1}----{2}".format(startpositionid, endpositionid, selectpieceid), HudPosition.LEFT, -198, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)


rule "规则 30":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.RELOAD) == true
    @Disabled
    
    for I in range(2, 17):
        temp = pieceinfo[I]
        board[pieceinfo[I][2] + pieceinfo[I][3] * 8] = 0
        temp[2] = ((1000 + random.uniform(-200, 200)) * who) * -1
        temp[2] = 10 + ((temp[0] - 1) % 4) if temp[0] > 0 else -5 + ((temp[0] + 16) % 4)
        temp[3] = 6 - (floor((temp[0] - 1) / 4)) if temp[0] > 0 else 6 - (floor((temp[0] + 16) / 4))
        pieceinfo[I] = temp
    for I in range(-2, -17, -1):
        temp = pieceinfo[16 - I]
        board[(pieceinfo[16 - I])[2] + (((pieceinfo[16 - I])[3]) * 8)] = 0
        temp[2] = ((1000 + random.uniform(-200, 200)) * who) * -1
        temp[2] = 10 + ((temp[0] - 1) % 4) if temp[0] > 0 else -5 + ((temp[0] + 16) % 4)
        temp[3] = 6 - (floor((temp[0] - 1) / 4)) if temp[0] > 0 else 6 - (floor((temp[0] + 16) / 4))
        pieceinfo[16 - I] = temp
    board = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]


rule "规则 31":
    @Disabled
    
    wait(3)
    overtime_time = 9999


rule "规则 33":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.JUMP) == true
    @Disabled
    
    #修改全局
    who *= -1


rule "规则 34":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.ULTIMATE) == true
    @Disabled
    
    eventPlayer.myid *= -1


rule "添加至排队名单":
    @Event eachPlayer
    @Condition isqueuemode == 1
    @Condition (eventPlayer.isHoldingButton(Button.CROUCH) and eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) and eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) == false) == true
    
    if player1 == false:
        if getNumberOfPlayers(Team.1) > 1 and getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime < 10 and entityExists(player2):
            bigMessage(eventPlayer, "由于还有另外 {0} 名玩家，请等待 {1} 秒继续排队".format(getNumberOfPlayers(Team.1) - 1, 10 - (getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime)))
            wait(min(3, 10 - (getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime)))
            return
        player1 = eventPlayer
        player1name = "{0}".format(eventPlayer)
        eventPlayer.mylastsidechoosetime = getTotalTimeElapsed()
        return
    elif player2 == false:
        if getNumberOfPlayers(Team.1) > 1 and getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime < 10 and entityExists(player1):
            bigMessage(eventPlayer, "由于还有另外 {0} 名玩家，请等待 {1} 秒继续排队".format(getNumberOfPlayers(Team.1) - 1, 10 - (getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime)))
            wait(min(3, 10 - (getTotalTimeElapsed() - eventPlayer.mylastsidechoosetime)))
            return
        player2 = eventPlayer
        player2name = "{0}".format(eventPlayer)
        eventPlayer.mylastsidechoosetime = getTotalTimeElapsed()
        return
    if player1 == eventPlayer or player2 == eventPlayer:
        return
    if eventPlayer in queueplayerarray == false:
        queueplayerarray = queueplayerarray.concat(eventPlayer)
        async(Sub4, AsyncBehavior.RESTART)


rule "下移排队位置":
    @Event eachPlayer
    @Condition isqueuemode == 1
    @Condition (eventPlayer.isHoldingButton(Button.CROUCH) and eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) and eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) == false) == true
    
    if eventPlayer in queueplayerarray == false:
        return
    if queueplayerarray.last() == eventPlayer:
        queueplayerarray = queueplayerarray.slice(0, len(queueplayerarray) - 1)
    else:
        queueplayerarray = (queueplayerarray.exclude(eventPlayer).slice(0, queueplayerarray.index(eventPlayer) + 1)).concat(eventPlayer.concat(queueplayerarray.slice(queueplayerarray.index(eventPlayer) + 2, len(queueplayerarray))))
    async(Sub4, AsyncBehavior.RESTART)


rule "排队模式自动填坑":
    @Condition isqueuemode == 1
    @Condition gamestat == "等待对局"
    @Condition (player1 == false or player2 == false) == true
    
    if player1 == false:
        if queueplayerarray[0] == true:
            player1 = queueplayerarray[0]
            player1name = "{0}".format(queueplayerarray[0])
            queueplayerarray = queueplayerarray.slice(1, len(queueplayerarray))
    if player2 == false:
        if queueplayerarray[0] == true:
            player2 = queueplayerarray[0]
            player2name = "{0}".format(queueplayerarray[0])
            queueplayerarray = queueplayerarray.slice(1, len(queueplayerarray))
    async(Sub4, AsyncBehavior.RESTART)


def Sub4():
    @Name "刷新列表字符串-SUB4"
    
    queueplayerlist = ""
    for X in range(len(queueplayerarray)):
        queueplayerlist = "{0}\r\n{1}".format(queueplayerlist, queueplayerarray[X])


rule "创建英雄池":
    wait(1.5)
    for I in range(len(getAllHeroes())):
        createInWorldText(showselectherolist, "      {0}\r\n{1}{2}".format(I + 1, heroIcon(getAllHeroes()[I]), getAllHeroes()[I]), vect(cosDeg(360 / len(getAllHeroes()) * I) * 1000, 0, sinDeg(360 / len(getAllHeroes()) * I) * 1000), 2, Clip.NONE, WorldTextReeval.VISIBILITY)


rule "限制光标位置":
    @Event eachPlayer
    @Condition eventPlayer.myid == true
    #@Condition abs(eventPlayer.getFacingDirection().x) > 0.38 == true
    #@Condition (abs(eventPlayer.getFacingDirection().x) > 0.38 or eventPlayer.getFacingDirection().y > 0.211 or eventPlayer.getFacingDirection().y < -0.223) == true
    #@Condition (abs(eventPlayer.getFacingDirection().x) > 0.48 / eventPlayer.mymousespeed or eventPlayer.getFacingDirection().y > 0.311 or eventPlayer.getFacingDirection().y < -0.323) == true
    @Condition (abs(eventPlayer.getHorizontalFacingAngle() * eventPlayer.mymousespeed) > 28 or abs(eventPlayer.getVerticalFacingAngle() * eventPlayer.mymousespeed) > 15) == true
    
    #bigMessage(getAllPlayers(), "12312321")
    #eventPlayer.setFacing(vect(eventPlayer.getFacingDirection().x, eventPlayer.getFacingDirection().y, eventPlayer.getFacingDirection().z), Relativity.TO_WORLD)
    #eventPlayer.setFacing(vect(0.379 if eventPlayer.getFacingDirection().x > 0.38 else -0.379 if eventPlayer.getFacingDirection().x < -0.38 else eventPlayer.getFacingDirection().x, 0.21 if eventPlayer.getFacingDirection().y > 0.211 else -0.222 if eventPlayer.getFacingDirection().y < -0.223 else eventPlayer.getFacingDirection().y, eventPlayer.getFacingDirection().z), Relativity.TO_WORLD)
    #eventPlayer.setFacing(vect(eventPlayer.getFacingDirection().x, eventPlayer.getFacingDirection().y, eventPlayer.getFacingDirection().z * 1.05), Relativity.TO_WORLD)
    #eventPlayer.setFacing(vect(eventPlayer.getFacingDirection().x, eventPlayer.getFacingDirection().y, abs(eventPlayer.getFacingDirection().z) * 1.05), Relativity.TO_WORLD)
    eventPlayer.setFacing(Vector.FORWARD, Relativity.TO_WORLD)
    wait(0.033)
    if ruleCondition:
        loop()
    smallMessage(eventPlayer, "提示:按住大招键+鼠标左右键可调整灵敏度")


rule "LOG":
    #2020-12-30 较早的可考版本
    return
    #2021-06-03 尝试解决一个引起游戏无法正常运行的bug(可能是由服务器未正常更新ismoving变量导致)
    return
    #2021-06-14 增加了限制对局时光标位置的功能
    return
    #2021-06-17 尝试修正之前版本在调整鼠标灵敏度后有时会引起鼠标异常归位的bug
    return
    #2021-07-12 加入计时
    return
    #2021-07-19 增加及时随时间变色及接近关门时自动重启功能
    return
    #2022-03-29 关闭游戏4预设(去掉游戏自带的一些声音提示)
    return
    return


rule "横幅":
    @Event eachPlayer
    @Team 1
    @Condition "{0}".format(eventPlayer) == "周美灵是我大姐头"
    
    createInWorldText(localPlayer if localPlayer in playerviewlist0 == false else null, "欢迎周美灵是我大姐头莅临指导！", (vect(30 - getTotalTimeElapsed() * 5 % 60, 0, -12)) * (1 if localPlayer in playerviewlist1 else -1), 2, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, rgb((abs(getTotalTimeElapsed() / 4 - floor(getTotalTimeElapsed() / 4) - 0.5)) * 510, 255, 255 - ((abs(getTotalTimeElapsed() / 4 - floor(getTotalTimeElapsed() / 4) - 0.5)) * 510)))


