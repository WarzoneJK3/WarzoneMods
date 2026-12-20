# War.app mods by [JK_3](https://war.app/Profile?p=31105111944)

This repository contains my [War.app](https://war.app/) mods. Most of the mods listed below are just concepts, since I rarely have time to work on them, but I'll try to finish all of them eventually.

This reposity makes use of [Just_A_Dutchman's ModTemplates](https://github.com/JustMe003/ModTemplates/) for the type annotations.

## Released mods

### [Press This Button](https://github.com/WarzoneJK3/WarzoneMods/tree/main/PressThisButton)

This mod adds a button that will reduce next turn's income of a player by X% if they do not press the button in their current turn. AI's will not be affected by this mod. Once the game started, you can find the button under Game > Press This Button.

**Concept**: 2022-01-13<br>
**Started**: 2022-01-13<br>
**Released**: 2022-01-22

### [Force Vote to End](https://github.com/WarzoneJK3/WarzoneMods/tree/main/VoteToEnd)

This mod deals with players that refuse to Vote To End the game after a majority of players agreed to vote.
Refusing players will be given some turns to VTE, before being forcefully eliminated.
After a forceful elimination, all the territories a player owned will be reset to neutral.

**WARNING:** Since this mod eliminates players, it might cause other mods to crash! When using this mod with other mods, test for mod compatibility!

**Concept**: 2022-11-29<br>
**Started**: 2023-03-19<br>
**Released**: 2023-03-20

### [No Income for odd/even number of territories](https://github.com/WarzoneJK3/WarzoneMods/tree/main/IncomeOnOddOrEvenTerritories)

This mod removes players/teams income if they own an odd or even number of territories.

Available settings:

* Trigger on odd or even turns
* Apply to team total or individual players (only has effect in team games)
* Remove income by a fixed number or by percentage
* Amount of income to be removed

**Concept**: 2023-06-03<br>
**Started**: 2023-06-03<br>
**Released**: 2023-06-17<br>
**Inspiration**: https://war.app/Forum/696654-forbid-even-territories

### [Private Notes](https://github.com/WarzoneJK3/WarzoneMods/tree/main/PrivateNotes)

A simple mod that allows you to create private notes in games, labeled per turn. 

It's features include: 

* Store notes per turn
* Link to territories/bonuses with the [Link] button
* Change displayed turn order (new to old / old to new) with the [↑↓] button

See the [Private Notes mod forum](https://war.app/Forum/736269-new-private-notes-mod) for more info. 

**Concept**: 2023-12-29<br>
**Started**: 2023-12-29<br>
**Released**: 2024-01-01

### [Negative base income](https://github.com/WarzoneJK3/WarzoneMods/tree/main/NegativeBaseIncome)

This mod makes the base income negative instead of positive. 
For example, for a base income of 5 armies, 5 will be subtracted from the players total income instead of being added like it normally would.
Note that the total income can never become negative, and will be at least 0 armies per turn. 

**WARNING:** With negative base income, the game could become unplayable!!
If a player is unable to capture any more territories they have no way to obtain more income to offset the negative base income, resulting in them getting stuck.
Make sure the settings give players enough options to bridge the first few turns where the bonus income is less than base income.

**Concept**: 2022-11-01<br>
**Started**: 2022-11-01<br>
**Released**: 2025-03-16 (after it finally became possible to change the turn 1 income)

## Work in progress mods

### Lottery tickets

Players can buy raffle tickets for a chance to win sometimes big and usually small prices.
Mod is commerce only.

**Concept**: 2022-10-27

### Low morale bonusses

The neutrals in each bonus have such low morale that they will immediately surrender after the first loss. This translates to the player getting the full bonus as soon as a single territory is captured. The armies on the new  player terr are set to X armies.

Maybe make a setting for yes/no converting wastelands as well.

**Concept**: 2023-11-01

### Evil spells mod

Spell ideas:

* tornado -> all territories connected to a target terr rotate 1 place to the right
* teleportation -> moves X% of the armies on a target terr to any random place on the board
* fireball -> kills X% of all units on the target terr
* poison -> kills X% of every unit on target terr, getting reduced by Y% each turn till 0
* darkness -> all orders to and from this territory will be skipped for X turns

Features:

* cooldown on spells (default cooldown 2 turns, so use once every 3 turns)
* variable cost per spell
* max number of times a spell can be bought (default : -1 for infinite)

**Concept**: 2022-11-02

### King of the Hill V2

The [original King of the Hill](https://github.com/Derfellios/King-Of-The-Hills) mod has been taken offline by Fizzer due to game-breaking bugs.
This is a rerelease of the mod, with the necessary bug fixes to get it running again.
Due to [Derfellios](https://war.app/Profile?p=6146168723) no longer having a membership, they are unable to fix it themselves. 

**Concept**: 2022-11-17<br>
**Inspiration**: [Why did mods crash my game?](https://war.app/Forum/658643-mods-crash-game-details-inside) by [Alphazomgy](https://war.app/Profile?p=50141161968)

### Independent killrate per territory

Each territory to territory has a seperate attack/defend rate. If no killrate is available from the mod settings, default to game settings killrates.

This should probably be configured using a seperate mod which allows an export of the settings from a SP game (which allows setting the killrate per territory or for entire bonuses at once), which can then be loaded into the main game.

**Concept**: 2022-12-15<br>
**Inspiration**: Suggestion from [old yeller](https://war.app/Profile?p=80121463364)

### UFO Abductions

Each turn, Some UFOs appear that abduct X armies or % from a random territory.

**Concept**: 2022-12-18

### Host powers

A mod that gives game host power to:

* eliminate players (either just set to neutral or make all their terr wastelands of size X)
* change owner of specific territory
* change army count of specific territory
* adjust player income
* adjust player gold count (if commerce game)

The territory modifications should probably remove any special units on them.

**Concept**: 2022-12-21

### Dice rolls

A dice roller embedded into WZ. Like d20s, d6s, and such.

Let me give you some context: i am hosting a RP-laden diplo game
and i make a lot of events where players can compete with each other outside of the normal wars
now, i am using the Immersive system discord who has a roll-dice bot, but many players have difficulties or simply don't want to get in to roll a dice, and since i think that games might be getting in the path of being much more RP driven (yamada's character mods helps a lot), i was thinking that maybe it wouldn't be absurd to have it in game i was thinking about the chat because it's how the discord bot works, but anything is ok

**Concept**: 2023-06-07<br>
**Started**: 2023-06-07<br>
**Inspiration**: Suggestion from [Coenquistatore](https://war.app/Profile?p=50135888788)

### Auto-eliminate losers

This mod should eliminate any player that mathematically is unlikely to win the game. 
The purpose of this is to prevent unintentional stalling from newbies and intentional stalling from assholes.
I'm not sure what the formula for this should be, but I want to idealy limit it to 1 or 2 paramaters for easy of config.

**Concept**: 2026-11-30<br>
**Inspiration**: Forum thread [Can we permanently ban players who do this crap?](https://war.app/Forum/901240-permanently-ban-players-crap?)

### Force back to back turns

This mod detects the player that caused the turn to advance, and forces that player to immideatly play their next turn instead of waiting the full boot time.
Not sure if this mod should outright eliminate the stallers or just sanction them, or do both.

**Concept**: 2026-12-20<br>
**Inspiration**: Forum thread [Can we permanently ban players who do this crap?](https://war.app/Forum/901240-permanently-ban-players-crap?)
