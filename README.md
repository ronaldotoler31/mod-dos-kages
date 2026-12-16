# mod dos kages (v0.1.0)

Modpack privado para **Minecraft `1.21.1`** (**NeoForge `21.1.268`**, **Java `21`**), gerenciado com **Packwiz** para sincronização automática entre cliente e servidor dedicado (projetado para 3 jogadores em **Crafty Controller / Linux / TrueNAS** ou Windows).

---

## 1. O Que o Modpack é Capaz de Fazer

O **mod dos kages** combina **4 pilares** em um único mundo compartilhado:

1. **Sistemas de Anime & Combate:**
   - **Avatar (`av3`):** dobra dos 4 elementos (Água, Terra, Fogo, Ar), sistema de *chi*, combos de formas, bisão voador, quests de mestres e ciclo do Avatar entre jogadores.
   - **Naruto (`nse`):** sistema de chakra, afinidades elementais, clãs, dojutsu, pergaminhos de jutsu, modo combate e NPCs ninjas com IA neural (`onnx_lib`).
   - **Bleach (`bleach_mod`):** progressão opcional de Alma / Shinigami / Hollow / Quincy via `/modobleach`, Zanpakutou, Reiatsu e dimensões próprias.
   - **Better Combat:** animações e combos de armas corpo a corpo fluidos.
2. **Tecnologia, Logística & Alquimia:**
   - Automação mecânica e elétrica com **Create 6** + **Create Crafts & Additions**, indústria pesada com **Modern Industrialization** + **MI Tweaks**, geração/máquinas de **Oritech**, armazenamento digital **AE2** + **ExtendedAE**, rede sem fio **Flux Networks**, logística avançada (**LaserIO**, **XNet**, **Pipez**) e transmutação **ProjectE** integrada ao AE2 via **AppliedE**.
3. **Exploração, Chefes & Dimensões:**
   - Geração de mundo renovada com **Terralith** e **Regions Unexplored**, estruturas de **When Dungeons Arise** e **Towns and Towers**, dimensão de **The Twilight Forest** e chefes de **L_Ender's Cataclysm**, **Mowzie's Mobs** e **Bosses of Mass Destruction**.
4. **Construção, QoL & Performance:**
   - Lápides seguras com **You're in Grave Danger (YIGD)**, proteção de base com **FTB Chunks / Teams**, **FTB Ultimine**, **FTB Quests**, **Waystones**, **Sophisticated Backpacks / Storage**, **Macaw's** + **Chipped**, **Farmer's Delight**, **Xaero's Minimap / World Map** e pilha de otimização **Sodium + Iris + Lithium + ModernFix + FerriteCore + ImmediatelyFast + Entity Culling**.

---

## 2. Lista de Mods e Integrações

### Tech, Energia & Armazenamento
| Mod | Versão / Arquivo | Papel e Integração |
| :--- | :--- | :--- |
| **Create** | `6.0.10` | Automação cinética (engrenagens, trens, fábricas) com suporte a shaders via Iris Flywheel Compat. |
| **Create Crafts & Additions** | `1.7.2` | Ponte entre rotação do Create e energia elétrica FE (*Alternator*, *Electric Motor*, *Accumulator*). |
| **Modern Industrialization** + **MI Tweaks** | `2.5.14` / `1.9.8` | Indústria de alta escala em EU com integração bidirecional FE ↔ EU (`10 FE = 1 EU`), integração AE2 e KubeJS. |
| **Oritech** | `1.2.14` | Máquinas, geradores, tubos de energia e armazenamento FE integrados à rede elétrica geral. |
| **Applied Energistics 2** + **ExtendedAE** | `19.2.20` / `2.2.44` | Rede ME de armazenamento/autocrafting, alimentada por FE/EU via *Energy Acceptor*. |
| **Flux Networks** | `8.0.0` | Transporte sem fio de energia entre dimensões e ligação direta entre MI, Oritech, AE2 e Create. |
| **ProjectE** + **AppliedE** | `1.1.0` / `1.0.8-beta` | Sistema de EMC conectado diretamente à rede ME do AE2 (permite autocrafting/acesso a itens por EMC). |
| **LaserIO**, **XNet**, **Pipez**, **Building Gadgets 2** | `1.9.11` / `7.0.9` / `1.2.31` / `21.1.1` | Transporte avançado de itens, fluidos e energia e ferramentas de construção. |

### Anime & Combate
| Mod | Versão / Arquivo | Papel e Integração |
| :--- | :--- | :--- |
| **Avatar: Legend Reforged (`av3`)** | `1.3.2` | Dobra elemental com física Jolt (nativos Windows/Linux embutidos) e restauração automática de blocos destruídos. |
| **Naruto: New Shinobi Era (`nse`)** | `0.1.4` *(patcheado)* | Jutsus, clãs, chakra e NPCs; requer `onnx_lib` para os modelos `.onnx` de IA. |
| **ONNX Lib** | `1.0.0` | Fornece `onnxruntime-1.16.3` (Windows/Linux) exigido pelo `nse`. |
| **Virskorj Bleach Mod** | `3.0.0` | Progressão espiritual opcional controlada no servidor pelo script KubeJS `bleach_no_soul.js`. |
| **Better Combat**, **playerAnimator**, **Player Animation Library**, **Geckolib** | `2.4.0` / `2.0.4` / `1.1.6` / `4.9.6` | Base de animações e combate corpo a corpo. |

### Exploração, Chefes, QoL & Construção
- **Mundo & Estruturas:** `Terralith` (`2.5.8`), `Regions Unexplored` (`0.6.3`), `Towns and Towers` (`1.13.11`), `When Dungeons Arise` (`2.1.68`), `The Twilight Forest` (`4.8.3345`), `Lootr` (`1.11.38.127`), `Explorer's Compass` (`3.4.0`), `Treasure Map Tweaks` (`1.0`).
- **Chefes & Mobs:** `L_Ender's Cataclysm` (`3.33`), `Mowzie's Mobs` (`1.8.2`), `Bosses of Mass Destruction` (`1.3.3`), `Illager Invasion` (`21.1.6`), `Naturalist` (`2.0.7`), `Critters and Companions` (`2.7.0`), `Doggy Talents Next` (`1.19.3`).
- **QoL, Mapas & RPG:** `You're in Grave Danger` (`2.0.13`), `Curios API` (`9.6.1`), `FTB Chunks` (`2101.1.24`), `FTB Teams` (`2101.1.12`), `FTB Quests` (`2101.1.39`), `FTB Ultimine` (`2101.1.15`), `Waystones` (`21.1.47`), `Sophisticated Backpacks` (`3.26.23.2263`), `Sophisticated Storage` (`1.6.24.2256`), `Carry On` (`2.2.6.13`), `Bountiful` (`8.0.0-beta.2`), `JEI` (`19.76.1.484`), `Polymorph` (`1.2.0`), `Crafting Tweaks` (`21.1.11`), `KubeJS` (`2101.7.2-build.381`).
- **Construção & Culinária:** `Farmer's Delight` (`1.3.4`), `Supplementaries` (`4.1.4`), `Chipped` (`4.0.2`), `Ultimate Car Mod` (`1.0.46`), linha `Macaw's` (`Bridges`, `Doors`, `Fences and Walls`, `Furniture`, `Roofs`, `Windows`).
- **Exclusivos de Cliente (`side = "client"`):** `Sodium` (`0.8.14-beta.3`), `Iris Shaders` (`1.8.14-beta.1`), `Iris & Oculus Flywheel Compat` (`2.4.0`), `ImmediatelyFast` (`1.6.15`), `Entity Culling` (`1.12.2`), `[EMF] Entity Model Features` (`3.3.15`), `[ETF] Entity Texture Features` (`7.2.8`), `Not Enough Animations` (`1.12.7`), `Xaero's Minimap` (`26.6.0`), `Xaero's World Map` (`1.47.0`), `Controlling` (`19.0.7`), `Searchables` (`1.0.2`), `KeyBind Bundles` (`1.5.0`), `Default Options` (`21.1.8`), `Athena` (`4.0.6`), `Better Advanced Tooltips` (`2101.1.0-build.5`), além dos packs `Fresh Animations` e `Complementary Shaders - Reimagined`.

---

## 3. O Que Foi Feito para Compatibilidade e Estabilidade

Todas as correções abaixo foram aplicadas e validadas em jogo e no servidor dedicado:

1. **Correção da física da água no Naruto NSE (`mods/nse-0.1.4.jar`):**
   - O `WaterWalkingMixin` tornava a superfície da água sólida para qualquer jogador sem Shift. O `.jar` foi patcheado removendo apenas `"WaterWalkingMixin"` de `mixins.nse.json` (mantendo `"KamuiBlockCollisionMixin"`).
   - O `onnx_lib-1.0.0.jar` (`78,98 MB`) foi incluído diretamente em `mods/` para viabilizar o carregamento da IA neural do mod.
2. **Resolução do `AbstractMethodError` entre EMI e JEI:**
   - A ponte JEMI do EMI quebrava com `JEI >= 19.52` (exigido por `polymorph`, `sophisticatedcore` e `kubejs`). O EMI foi removido e o **JEI `19.76.1.484`** foi mantido com `0` erros.
3. **Controle opcional do Bleach Mod (`kubejs/server_scripts/bleach_no_soul.js`):**
   - Por padrão, o Bleach cancela a 1ª morte de Humanos e transforma o jogador em Alma, quebrando o fluxo normal de lápide do YIGD para quem não joga de Bleach.
   - O script usa `com.bleachmod.player.PlayerRaceHandler` (`consumeMugetsu` / `resetCharacterState`) e `inventoryMenu.sendAllDataToRemote()` para manter todos os jogadores como Humanos mortais por padrão (gerando lápide YIGD na 1ª morte), enquanto libera a progressão completa de Bleach via:
     - `/modobleach ativar` — ativa o modo Bleach no jogador (passa a virar Alma/Shinigami ao morrer).
     - `/modobleach desativar` — reseta o personagem para Humano normal e sincroniza a hotbar sem dessincronização.
4. **Energia Bidirecional & Balanceamento de EMC:**
   - `config/modern_industrialization-startup.toml`: `bidirectionalEnergyCompat = true`, `forgeEnergyPerEu = 10`, `ae2Integration = true`. Testado nos dois sentidos entre MI, Flux Networks, Oritech, AE2 e Create C&A.
   - `config/ProjectE/custom_emc.json`: valores travados para `oritech:nickel_ingot` (`1017`) e `oritech:platinum_ingot` (`4095`).
5. **Configurações de Servidor, Claims & Lápides:**
   - `defaultconfigs/av3-server.toml`: seção `[avatarCycle]` com `avatarOfflineTimeoutHours = 0` (ninguém perde o Avatar por ficar offline) e `restoreDestroyedBlocks = true`.
   - `config/ftbchunks-client.snbt` e `ftbchunks-world.snbt`: minimapa do FTB Chunks desativado (`enabled: false`) para evitar duplicidade com o Xaero's Minimap, `500` chunks claimed / `25` force-loaded e proteção contra explosões ativa.
   - `config/yigd.json`: compatibilidade com Curios, Soulbound e geração de túmulo no Void ativas.
6. **Atalhos sem conflitos (`config/defaultoptions/keybindings.txt`):**
   - No `Default Options 21.1.8`, atalhos `key_` devem ficar em `keybindings.txt` (não em `options.txt`).
   - Foram eliminadas todas as colisões de gameplay (incluindo `Left Alt`, `R`, `V`, `G`, `B`, `C`, `H`, `I`, `M`, `O`, `P`, `Z`):
     - **Mapa & Claims:** `M` (World Map), `Z` (Zoom), `N` (Waypoint), `U` (Waypoints), `Y` (Config Minimapa), `F7` (FTB Chunks Claims).
     - **Mochila & Utilidades:** `B` (Mochila), `Right Ctrl` (KeyBind Bundles), `Right Alt` (Create Tool Menu), `` ` `` (FTB Ultimine).
     - **Shaders & Tech:** `F8`/`F9`/`F10` (Iris), `R`/`U`/`Ctrl+O` (JEI), `V` (MI Flight), `G` (Oritech Augment).
     - **Avatar (`av3`):** `.` (Toggle Bending), `K` (Skills), `O` (Select Target), `R`/`C` (Rotate/Shape), `H`/`J` (Bison).
     - **Naruto (`nse`):** `I` (Stats), `Numpad 0` (Modo Combate / Nature), `Numpad 1` (Switch Jutsu), `Numpad 2` (Mostrar Jutsu), `Numpad 3` (Use Jutsu), `Numpad 4` (Toggle Dojutsu).
     - **Bleach (`bleach_mod`):** `P` (Menu), `Numpad 5` (Change Skill), `Numpad 6` (Charge Reiatsu), `Numpad 7` (Spiritual Tech 1), `Numpad 8` (Use Skill), `Numpad 9` (Awake).
7. **Separação Cliente vs Servidor:**
   - `16` mods visuais/performance de cliente + `Fresh Animations` + `Complementary Shaders` marcados como `side = "client"`, mantendo o servidor dedicado com `87` JARs limpos e `0` erros `Dist.CLIENT` no boot.

---

## 4. Como Rodar o Cliente (Jogadores)

### Pré-requisitos
- **Java 21** (64-bit)
- **Modrinth App** (ou launcher compatível com NeoForge `21.1.268` + `packwiz-installer-bootstrap.jar`)
- **RAM recomendada:** `6 GB` a `8 GB` alocados na instância.

### Passo a passo no Modrinth App
1. Crie uma nova instância para **Minecraft `1.21.1`** com **NeoForge `21.1.268`**.
2. Coloque o `packwiz-installer-bootstrap.jar` na pasta da instância.
3. Em **Settings → Java and memory → Custom launch hooks → Pre-launch command**, adicione:
   ```text
   java -jar packwiz-installer-bootstrap.jar https://raw.githubusercontent.com/ronaldotoler31/mod-dos-kages/main/pack.toml
   ```
   > **Nota sobre repositório privado:** o `packwiz-installer-bootstrap.jar` faz download sem autenticação. Enquanto este repositório estiver **privado** no GitHub, os jogadores não conseguirão baixar `pack.toml` diretamente pelo link raw (retornará `404`). Para uso com os 3 jogadores, deixe o repositório **Público** no GitHub (ele não contém senhas nem IPs) ou rode `packwiz serve` localmente apontando para `http://localhost:8080/pack.toml`.
4. Abra o jogo normalmente: na primeira inicialização, o Packwiz baixa todos os mods, configs e `keybindings.txt`.

---

## 5. Como Rodar o Servidor Dedicado

A pasta [`server/`](server/) contém todos os scripts e configurações prontos para subir o servidor dedicado sem misturar nada no pacote de cliente (`.packwizignore` ignora `server/`).

### Arquivos em `server/`
- `install_and_sync_linux.sh` — instala o NeoForge `21.1.268` (`--installServer`), baixa o `packwiz-installer-bootstrap.jar` e sincroniza os `87` JARs de servidor (`-g -s server`).
- `start_server.sh` — inicia o servidor no Linux com `@user_jvm_args.txt`.
- `install_and_sync_windows.ps1` / `start_server.bat` — equivalentes para Windows.
- `user_jvm_args.txt` — flags G1GC para Java 21 (`-Xms6G -Xmx8G`; ajuste para `-Xms4G -Xmx6G` se necessário).
- `server.properties` — configurado para 3 jogadores (`white-list=true`, `enforce-whitelist=true`, `allow-flight=true`, `view-distance=10`, `simulation-distance=8`, `max-tick-time=120000`).
- `eula.txt` — `eula=true`.

### Subindo no Linux / Crafty Controller (TrueNAS)
1. Crie um servidor **Minecraft Java (Java 21)** no Crafty Controller e copie os arquivos da pasta `server/` para o diretório raiz do servidor.
2. No terminal do servidor, execute:
   ```bash
   chmod +x install_and_sync_linux.sh start_server.sh
   ./install_and_sync_linux.sh
   ```
   *(Se o repositório ainda estiver privado no GitHub, publique-o ou passe `PACK_URL=http://<ip-local>:8080/pack.toml ./install_and_sync_linux.sh` usando `packwiz serve`.)*
3. No Crafty Controller, configure o comando de inicialização para usar `start_server.sh` (ou `java @user_jvm_args.txt @libraries/net/neoforged/neoforge/21.1.268/unix_args.txt nogui`).
4. No **1º boot**, confira no `logs/latest.log`:
   - `CaliberPhysics: Starting Server Physics Thread` (nativo Linux `libjoltjni.so` do Avatar)
   - `NSE Neural AI model loaded successfully.` (nativo Linux `libonnxruntime*.so` do Naruto)
   - `Loaded script server_scripts:bleach_no_soul.js ... with 0 errors and 0 warnings`
5. Adicione os 3 jogadores à whitelist pelo console:
   ```text
   whitelist add <nick>
   ```

### Subindo no Windows (para testes locais)
1. Copie o conteúdo de `server/` para uma pasta vazia (ex.: `C:\ServidorKages`).
2. Execute no PowerShell:
   ```powershell
   .\install_and_sync_windows.ps1
   ```
3. Inicie com `.\start_server.bat`.
