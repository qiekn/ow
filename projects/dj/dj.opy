#OverPy starter pack

#!setupTags
#!disableInspector

playervar savedPos
playervar circleEffect

settings {
    "main": {
        "modeName": "Teleportation Demo",
        "description": "Created by Claude code Opus 4.5"
    },
    "gamemodes": {
        "skirmish": {
            "enabledMaps": [
                "workshopIsland"
            ]
        },
        "general": {
            "heroLimit": "off",
            "respawnTime%": 30
        }
    }
}


rule "Press Interact to set teleport point":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT)

    destroyEffect(eventPlayer.circleEffect)

    eventPlayer.savedPos = eventPlayer.getPosition()

    createEffect(
        getAllPlayers(),
        Effect.RING,
        Color.GREEN,
        eventPlayer.savedPos,
        1,
        EffectReeval.VISIBILITY_POSITION_AND_RADIUS
    )
    eventPlayer.circleEffect = getLastCreatedEntity()

rule "Press Need Healing to teleport back":
    @Event eachPlayer
    @Condition eventPlayer.isCommunicating(Comms.NEED_HEALING)
    @Condition eventPlayer.savedPos != null

    eventPlayer.teleport(eventPlayer.savedPos)
