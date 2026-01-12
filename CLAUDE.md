# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is an Overwatch Workshop scripts repository using **OverPy** - a Python-like language that compiles to Overwatch Workshop code. The project is focused on Overwatch China (https://ow.blizzard.cn/).

## Key Resources

- [Workshop script wiki](https://workshop.codes/wiki/)
- [OverPy Compiler](https://github.com/Zezombye/overpy)
- [OverPy Demo](https://zezombye.github.io/overpy/demo)
- [Workshop Discord](https://workshop.codes/discord)

## Development Workflow

### Using OverPy with VS Code

1. Install the "overpy" VS Code extension for syntax highlighting and autocompletion
2. Create files with `.opy` extension
3. Save the file (Ctrl+S) to compile to Workshop format
4. Paste the compiled output directly into Overwatch

### Decompiling existing Workshop modes

1. Copy Workshop code using "copy settings" button in Overwatch
2. In an empty .opy file, use Ctrl+Shift+P → "overpy" → "Decompile"

## Repository Structure

- `projects/` - Active Workshop game modes
  - Each project has its own subdirectory (e.g., `dj/`, `witness/`)
- `refs/` - Reference scripts decompiled from existing Workshop codes (named by Workshop code like `2c3mx_chinese_chess.opy`)
- `utils/` - Utility scripts and templates
- `docs/` - OverPy documentation and reference materials

---

## OverPy Complete Syntax Reference

### 基本语法差异 (与 Python 的区别)

- `True`/`False`/`None` → `true`/`false`/`null`
- 支持 `++` 和 `--` 后缀运算符
- 字符串拼接**不能**使用 `+`，必须用 `.format()`
- 缩进使用 4 个空格（Tab 被视为 4 个空格）
- 行注释 `#`，多行注释 `/* */`

### 编译器指令 (Compiler Directives)

```python
#!setupTags              # 启用字符串中的颜色/纹理标签
#!disableInspector       # 禁用游戏内检查器（生产必加）
#!include "file.opy"     # 包含其他文件
#!include "folder/"      # 包含整个文件夹
#!mainFile "main.opy"    # 指定主文件（模块文件开头使用）
#!suppressWarnings w_xxx # 全局禁用警告
#!optimizeForSize        # 优化代码体积
#!disableOptimizations   # 禁用优化
#!extensions ext1 ext2   # 启用扩展
#!translations en fr zh  # 启用翻译系统
```

### 变量声明

```python
# 全局变量
globalvar myVar              # 自动分配索引
globalvar myVar 5            # 指定索引 5
globalvar myVar = vect(1,2,3) # 初始化值

# 玩家变量
playervar score
playervar health = 100

# 默认变量 A-Z, AA-DX 无需声明
A = 10
eventPlayer.B = 20
```

### 规则 (Rules)

```python
rule "规则名称":
    @Event global           # 全局事件
    @Event eachPlayer       # 每个玩家事件
    @Event playerDied       # 玩家死亡
    @Event playerDealtDamage # 造成伤害

    @Team 1                 # 队伍 1
    @Team 2                 # 队伍 2
    @Team all               # 所有队伍

    @Hero ana               # 指定英雄
    @Slot 0                 # 指定槽位 (0-11)

    @Condition eventPlayer.hasSpawned()
    @Condition A == 1

    @SuppressWarnings w_xxx # 规则内禁用警告
    @Disabled               # 生成禁用状态的规则
    @Delimiter              # 防止空规则被优化掉
    @NewPage                # 添加空规则使其在新页面

    # 动作代码
    eventPlayer.teleport(vect(0, 0, 0))
```

### 子程序 (Subroutines)

```python
def mySubroutine():
    @Name "自定义名称"    # 可选：自定义显示名称
    # Workshop 限制：无参数、无返回值
    A = 10
    eventPlayer.heal(null, 100)

# 调用方式
rule "test":
    mySubroutine()                           # 同步调用
    async(mySubroutine, AsyncBehavior.NOOP)  # 异步调用
```

### 函数命名规则

| Workshop | OverPy |
|----------|--------|
| `Create Effect()` | `createEffect()` |
| `Teleport(Event Player, vect)` | `eventPlayer.teleport(vect)` |
| `Hero(Ana)` | `Hero.ANA` |
| `Map(Hanamura)` | `Map.HANAMURA` |
| `Button(Interact)` | `Button.INTERACT` |
| `Color(White)` | `Color.WHITE` |
| `Team(Team 1)` | `Team.1` |
| `Vector(1,2,3)` | `vect(1,2,3)` |
| `Global.A` | `A` |
| `Event Player.A` | `eventPlayer.A` |

### 常用函数转换表

```python
# 数学运算
A + B, A - B, A * B, A / B, A % B, A ** B
abs(), sqrt(), sin(), cos(), tan(), asin(), acos(), atan2()
sinDeg(), cosDeg(), tanDeg(), asinDeg(), acosDeg(), atan2Deg()
ceil(), floor(), round()
min(), max()

# 比较和逻辑
A == B, A != B, A < B, A > B, A <= B, A >= B
A and B, A or B, not A

# 数组操作
[a, b, c]                          # 创建数组
[]                                 # 空数组
array[0]                           # 索引
array.last()                       # 最后一个元素
len(array)                         # 长度
value in array                     # 包含检查
array.index(value)                 # 查找索引
array.concat(value)                # 追加（不修改原数组）
array.exclude(value)               # 移除（不修改原数组）
array.slice(start, count)          # 切片

# 数组修改
A.append(value)                    # 追加到数组
A.remove(value)                    # 按值移除
del A[index]                       # 按索引移除
A[i] = value                       # 修改元素

# 列表推导
[elem for elem in array if elem > 0]           # 过滤
[elem * 2 for elem in array]                   # 映射
[elem for elem, idx in array if idx > 2]       # 使用索引
sorted(array, key=lambda elem: elem.score)     # 排序
all([elem > 0 for elem in array])              # 全部满足
any([elem > 0 for elem in array])              # 任一满足

# 变量修改
A += 1, A -= 1, A *= 2, A /= 2, A %= 2, A **= 2
A max= 10    # A = max(A, 10)
A min= 0     # A = min(A, 0)

# 随机
random.randint(0, 10)      # 随机整数
random.uniform(0.0, 1.0)   # 随机小数
random.choice(array)       # 随机选择
random.shuffle(array)      # 随机排序

# 向量
vect(x, y, z)
Vector.UP, Vector.DOWN, Vector.LEFT, Vector.RIGHT, Vector.FORWARD, Vector.BACKWARD
myVect.x, myVect.y, myVect.z
magnitude(vect)

# 射线检测
raycast(start, end, include, exclude, includePlayerObjects).getHitPosition()
raycast(...).getPlayerHit()
raycast(...).getNormal()

# 玩家函数（成员函数）
eventPlayer.teleport(pos)
eventPlayer.heal(healer, amount)
eventPlayer.damage(damager, amount)
eventPlayer.setMaxHealth(percent)
eventPlayer.setMoveSpeed(percent)
eventPlayer.setDamageDealt(percent)
eventPlayer.startForcingHero(Hero.ANA)
eventPlayer.startCamera(eye, lookAt, blendSpeed)
eventPlayer.stopCamera()
eventPlayer.disablePlayerCollision()
eventPlayer.setInvisibility(Invis.ALL)
eventPlayer.setPrimaryFireEnabled(false)
eventPlayer.setSecondaryFireEnabled(false)
eventPlayer.setAbility1Enabled(false)
eventPlayer.setAbility2Enabled(false)
eventPlayer.setUltEnabled(false)
eventPlayer.isHoldingButton(Button.INTERACT)
eventPlayer.hasSpawned()
eventPlayer.isAlive()
eventPlayer.isDead()
eventPlayer.getPosition()
eventPlayer.getFacingDirection()
eventPlayer.getTeam()
eventPlayer.getHero()
eventPlayer.getScore()
eventPlayer.addToScore(amount)

# 效果
createEffect(visibleTo, Effect.SPHERE, Color.RED, position, radius, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
createBeam(visibleTo, Beam.GOOD, start, end, Color.YELLOW, EffectReeval.VISIBILITY_POSITION_AND_RADIUS)
createInWorldText(visibleTo, text, position, scale, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_AND_STRING, Color.WHITE, SpecVisibility.DEFAULT)
playEffect(visibleTo, DynamicEffect.RING_EXPLOSION, Color.GREEN, position, radius)
destroyEffect(effectId)
getLastCreatedEntity()

# HUD
hudText(visibleTo, header, subheader, text, HudPosition.LEFT, sortOrder, headerColor, subheaderColor, textColor, HudReeval.VISIBILITY_AND_STRING, SpecVisibility.DEFAULT)
hudHeader(visibleTo, text, ...)       # 只显示 header 的宏
hudSubheader(visibleTo, text, ...)    # 只显示 subheader 的宏
hudSubtext(visibleTo, text, ...)      # 只显示 subtext 的宏

# 消息
bigMessage(visibleTo, text)
smallMessage(visibleTo, text)

# 时间和等待
wait(seconds)                              # 默认 0.016, Wait.IGNORE_CONDITION
wait(1, Wait.ABORT_WHEN_FALSE)
wait(1, Wait.RESTART_WHEN_TRUE)
waitUntil(condition, timeout)              # 条件必须是布尔表达式！
getMatchTime()
setMatchTime(seconds)
getTotalTimeElapsed()

# 控制流
return                                     # Abort
if condition:
    return                                 # Abort If
loop()                                     # Loop
if condition:
    loop()                                 # Loop If

# 特殊值
ruleCondition                              # 所有规则条件的 and
evalOnce(expr)                             # 只计算一次
updateEveryFrame(expr)                     # 每帧更新
```

### 控制流

```python
# If/Elif/Else
if A == 1:
    B = 2
elif A == 2:
    B = 3
else:
    B = 4

# While 循环
while A < 10:
    A += 1
    wait()     # 循环中通常需要 wait() 防止卡死

# For 循环
for i in range(10):          # 0 到 9
for i in range(1, 10):       # 1 到 9
for i in range(0, 10, 2):    # 0, 2, 4, 6, 8

# Do-While 循环（必须在规则开头）
do:
    A += 1
    wait()
while A < 10

# Goto（不推荐，但可用）
if A == 4:
    goto lbl_skip
B = 5
lbl_skip:
C = 6

# 三元表达式
B = 3 if A == 2 else 20    # 注意优先级低，建议加括号
```

### Switch 和 Dictionary

```python
# Switch（比 if/elif 更高效，不重复计算条件）
switch hero:
    case Hero.ANA:
        damage = 70
        break               # 没有 break 会 fallthrough
    case Hero.ASHE:
        damage = 80
        break
    default:
        damage = 50

# Dictionary（更简洁）
damage = {
    Hero.ANA: 70,
    Hero.ASHE: 80,
    default: 50,           # 找不到时返回 default，否则 null
}[hero]
```

### 宏 (Macros)

```python
# 常量宏
macro BOSS_HP = 1000 + getNumberOfPlayers() * 300

# 函数宏
macro add(a, b):
    a + b

# 成员宏
macro Vector.sum = self.x + self.y + self.z

macro Player.setPowerLevel(level):
    self.setMaxHealth(level * 100)
    self.setDamageDealt(level * 50)

# 使用
hp = BOSS_HP
total = add(3, 5)
sum = vect(1, 2, 3).sum          # 6
eventPlayer.setPowerLevel(5)

# 默认参数
macro greet(name="World"):
    smallMessage(getAllPlayers(), "Hello, {}".format(name))
```

### 枚举 (Enums)

```python
enum GameState:
    IDLE = 0         # 显式值
    PLAYING          # 自动 = 1
    FINISHED         # 自动 = 2

enum Teams:
    HUMANS = Team.1
    ZOMBIES = Team.2

# 使用
if gameState == GameState.PLAYING:
    ...

# 枚举工具
len(GameState)              # 值的数量
GameState.toArray()         # 获取所有值的数组
```

### 字符串

```python
# 基本字符串
"Hello World"
'Hello World'

# 格式化（必须用 .format()，不能用 +）
"Score: {}".format(score)
"Player {} has {} HP".format(name, hp)
"{0} vs {1}: {0} wins".format(player1, player2)

# 字符串连接
"Hello " "World"                    # 自动连接
"Version: " MY_VERSION              # 宏连接

# 转义序列
"\n"        # 换行
"\t"        # Tab
"\r"        # 回车
"\z"        # 零宽空格
"\xHH"      # 字节转义
"\uHHHH"    # Unicode 转义
"\&black_square;"  # 字符串实体 (■)

# 字符串修饰符（放在字符串前）
l"Hello"    # 本地化字符串（不推荐）
w"Hello"    # 全角字符
b"Hello"    # 大字体 (Blizzard Global)
c"Hello"    # 大小写敏感
t"Hello"    # 翻译字符串
f"Score: {score}"  # 内联格式化

# 字符串操作
"abc".replace("a", "d")      # "dbc"
"abc".substring(1, 2)        # "bc"
"a,b,c".split(",")           # ["a", "b", "c"]
strLen("abc")                # 3
strContains("abc", "b")      # true
"abc".charAt(1)              # "b"
"abc".strIndex("b")          # 1

# 限制：单个字符串最多 128 字符，3 个占位符（OverPy 自动拆分）
```

### 颜色和纹理标签（需要 #!setupTags）

```python
#!setupTags

# 颜色标签 <fgRRGGBBAA>
print('<fgFF0000FF>Red text</fg>')

# 纹理标签 <TX纹理ID>
print('<TXC0000000002DD21>')    # 鼠标光标

# 使用 Texture 枚举
"{}".format(Texture.MOUSE_CURSOR)
```

### 自定义游戏设置

```python
settings {
    "main": {
        "modeName": "My Mode",
        "description": "Description here"
    },
    "lobby": {
        "allowPlayersInQueue": false
    },
    "gamemodes": {
        "skirmish": {
            "enabledMaps": ["workshopIsland"]
        },
        "general": {
            "heroLimit": "off",
            "respawnTime%": 50,
            "gamemodeStartTrigger": "immediately"
        }
    },
    "heroes": {
        "allTeams": {
            "enabledHeroes": ["ana", "soldier76"]
        },
        "team1": {
            "ana": {
                "damageDealt%": 150
            }
        }
    }
}

# 或使用外部 JSON 文件
settings "gamesettings.opy.json"
```

### 多文件项目

```python
# main.opy
#!include "macros.opy"
#!include "rules/"

# macros.opy
#!mainFile "main.opy"    # 必须在文件开头
macro GAME_VERSION = "1.0"
```

### 内置宏和工具函数

```python
# 调试
print(value)                         # 橙色 HUD 调试
debug(A + 2)                         # 显示 "A + 2 = 4"

# 数学常量
Math.INFINITY
Math.PI
Math.E

# 其他工具
getSign(x)                           # 返回 -1, 0, 或 1
Player.getOppositeTeam()             # 获取相反队伍
Player.getEffectiveHero()            # Echo 复制时返回复制的英雄
lineIntersectsSphere(...)            # 检查线是否与球相交
timeToString(seconds)                # 转换为 H:MM:SS 格式
Array.reverse()                      # 反转数组
Array.unique()                       # 去重
hsl(h, s, l)                         # HSL 颜色
log(x)                               # 自然对数

# 压缩
compressed([vect(...), vect(...)])   # 压缩大数组
```

### 常见错误和警告

```python
# w_wait_until - waitUntil 条件必须是布尔表达式
# 错误:
waitUntil(A, 99999)           # A 是数字
# 正确:
waitUntil(A == true, 99999)
waitUntil(A > 0, 99999)

# w_ow2_rule_condition_chase - 变量 chase 时规则条件检查 bug
# 解决：在需要检查规则条件前停止 chase

# 空规则会被优化掉，使用 @Delimiter 保留
rule "分隔线":
    @Delimiter
    @Disabled
```

---

## Notes

- Rule names and comments can be in Chinese (规则名和注释可以用中文)
- Always add `#!disableInspector` to production gamemodes (生产环境必加)
- Do not constantly switch between Workshop and OverPy - commit to OverPy once decompiled
- 编译警告不要忽略，可能导致游戏内 bug
- Workshop Settings 建议在游戏内编辑后反编译获取

## OverPy 源码参考

如果遇到不熟悉的 OverPy 函数或常量，可以查阅 OverPy 源码：

- **源码位置**: https://github.com/Zezombye/overpy/tree/master/src/data
- **主要文件**:
  - `actions.ts` - 所有 Workshop Actions（动作）
  - `values.ts` - 所有 Workshop Values（值）
  - `constants.ts` - 常量枚举（Color, Effect, Button 等）
  - `heroes.ts` - 英雄定义
  - `maps.ts` - 地图定义
  - `gamemodes.ts` - 游戏模式
  - `customGameSettings.ts` - 自定义游戏设置
  - `localizedStrings.ts` - 本地化字符串
  - `other.ts` - 其他定义
- **OverPy 内置函数**: `src/data/opy/` 目录下的文件包含 OverPy 特有的宏和工具函数
