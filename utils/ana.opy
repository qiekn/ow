#!setupTags
#!disableInspector

settings {
    "main": {
        "modeName": "我们都非常喜欢安娜",
        "description": "爱来自铁拳"
    },
    "gamemodes": {
        "skirmish": {
            "enabledMaps": [
                "workshopIsland"
            ]
        },
        "general": {
            "heroLimit": "off",
            "respawnTime%": 10
        }
    }
}

rule "按下互动键在面前 5m 生成一只安娜":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT)

    createDummy(
        Hero.ANA,
        getOppositeTeam(eventPlayer.getTeam()),
        -1,
        eventPlayer.getPosition() + eventPlayer.getFacingDirection() * 5,
        directionTowards(
            eventPlayer.getPosition() + eventPlayer.getFacingDirection() * 5,
            eventPlayer.getEyePosition()
        )
    )

rule "安娜(电脑)死亡时销毁":
    @Event playerDied
    @Condition victim.isDummy()
    @Condition victim.getCurrentHero() == Hero.ANA

    destroyDummy(victim.getTeam(), victim.getSlot())
