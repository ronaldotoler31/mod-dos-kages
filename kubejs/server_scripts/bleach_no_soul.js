const PlayerRaceHandler = Java.loadClass('com.bleachmod.player.PlayerRaceHandler')

function aplicarModoBleach(player) {
  if (player.tags.contains('bleach_ativo')) {
    if (PlayerRaceHandler.reiatsuGone(player)) {
      PlayerRaceHandler.resetCharacterState(player)
      console.info('[BleachGuard] ' + player.name.string + ' -> bleach_ativo (BleachReiatsuDestroyed=false)')
    }
  } else {
    if (!PlayerRaceHandler.reiatsuGone(player) || !PlayerRaceHandler.isHuman(player)) {
      PlayerRaceHandler.consumeMugetsu(player)
      console.info('[BleachGuard] ' + player.name.string + ' -> modo normal (BleachReiatsuDestroyed=true)')
    }
  }
}

PlayerEvents.loggedIn(event => {
  const player = event.player
  aplicarModoBleach(player)
  event.server.scheduleInTicks(20, () => {
    if (player.isAlive()) {
      aplicarModoBleach(player)
    }
  })
})

PlayerEvents.respawned(event => {
  const player = event.player
  aplicarModoBleach(player)
  if (!player.tags.contains('bleach_ativo')) {
    event.server.scheduleInTicks(2, () => {
      if (player.isAlive()) {
        aplicarModoBleach(player)
      }
    })
  }
})

ServerEvents.commandRegistry(event => {
  const { commands: Commands } = event

  event.register(
    Commands.literal('modobleach')
      .then(Commands.literal('ativar').executes(ctx => {
        const player = ctx.source.player
        if (!player) return 0
        player.addTag('bleach_ativo')
        if (PlayerRaceHandler.reiatsuGone(player)) {
          PlayerRaceHandler.resetCharacterState(player)
        }
        player.tell('§b[Bleach] Modo Bleach ATIVADO. Ao morrer, você seguirá a progressão normal de Alma/Shinigami.')
        return 1
      }))
      .then(Commands.literal('desativar').executes(ctx => {
        const player = ctx.source.player
        if (!player) return 0
        player.removeTag('bleach_ativo')
        const nick = player.name.string
        ctx.source.server.runCommandSilent('execute as ' + nick + ' run bleachreset character confirm')
        PlayerRaceHandler.consumeMugetsu(player)
        player.inventoryMenu.sendAllDataToRemote()
        ctx.source.server.scheduleInTicks(2, () => {
          if (!player.isAlive()) return
          PlayerRaceHandler.consumeMugetsu(player)
          player.inventoryMenu.sendAllDataToRemote()
        })
        player.tell('§a[Bleach] Modo Bleach DESATIVADO. Você voltou a ser Humano e não virará Alma ao morrer.')
        return 1
      }))
  )
})
