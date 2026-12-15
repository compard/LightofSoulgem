Top Tips:
Game Name: Light of Soulgem
Press Ctrl+L anytime to call Clark, who provides:
1. Detailed damage history per party member
2. Detail for unvisited oblinks and Unwon arcmage tavern.
3. Whether you've accessed Energy Chests.
4. Periodic date reminders (e.g., days until Sulfur Gate rebuilds)

Tips 1:
I would like to extend my sincere gratitude to the following experts, as well as to the many unsung contributors on the CelestialHeavens forum:
[ Grayface, Rodril and Cthscr ]
https://www.celestialheavens.com/forum/topic/16657: Might and Magic 6, 7, 8 merge based on MM8 engine.

[ DaveHer ]
https://www.celestialheavens.com/forum/topic/17435: Might and Magic 6, 7, 8 merge redone.

[ Echo ]
https://www.celestialheavens.com/forum/10/16079: Echo's MM8 Monstrosity Modeling v1.0

More: Light of the Soulgem is built upon DaveHer's Redone UI. I have integrated the aforementioned mods and introduced a brand-new continent—the Kubuntu Continent—featuring 9 outdoor maps and 14+ indoor maps. This expansion is designed to allow players to continue their legendary sword-and-sorcery adventures even after completing the main campaigns in the MM678 continent.

Version History:
--Light of Soulgem 1.x [Exploration of God]
--Light of Soulgem 2.x [Kingdom of God]
--Light of Soulgem 3.x [The Secrets of Spacetime], Current Release.
--Light of Soulgem 4.x [Echoes of Years], Still in development — it's a work in progress (WIP).
This project was first shared within the Chinese community, and I am deeply thankful to all its members. Thanks to their extensive testing and valuable feedback, the full version now offers a much smoother and more polished gameplay experience.

Tips 2:
1. Default Game Settings(Refer to cthscr's revamp):
--In MM6, the promotion for High Druids and Wisdom Druids is scheduled for Sunday and Saturday.
--High Druids in MM7 who promot to Warlocks or Archdruids will no longer judge which route to take.
--Max base attribute value: 300+
--Max attribute bonus: 300+
--Max magic resistance value: 10,000
--Max magic resistance bonus: 10,000
--Skill point cap (base + bonus): 1000
--Max number of non-combat NPCs that can be hired: 6 (achievable based on reward acquisition rate)
--Druid summon toggle: default is 1 (1: ON, 0: OFF)
2. About +1 Skill Mastery Equipment
--+1 equipment can be found in the training ground chests in Toadking Garden. It boosts mastery in: all magic skills (elemental, light, dark, self-magic), axe skill, and armsmaster skill.
--Note from Cthscr: The game calculates skill levels in many places, so +1 equipment may not always apply. For example, a master water mage wearing +1 gear can learn "Lloyd's Beacon," but some spells may not gain grandmaster-level effects—they may remain at master level. Future updates may refine this system.
3. Class and Monster Name Adjustments
--The first promotion title for Druids was "Great Druid," which sounded more powerful than the second promotion title, so it has been renamed to "High Druid."
--Some monsters with identical names but different attributes—such as "Great Wyrm" (flying vs. ground)—have been distinguished by name. Details are available in the "Monster Rename" sheet of InformationoftheGame.xlsx.
4. New Parameters in This Version:
--TKMinimalRangedAttackDelay: default 2, sets minimum bow recovery time. Can be set as low as 0.
--TKMinimalBlasterAttackDelay: default 2, sets minimum blaster recovery time. Minimum is 0.
--TKTrainingDayCostEachLevel: default 2, sets training days per level. Minimum 0 means instant training.
--TKRedoneTransportLocations: default 0, uses base version vehicle/vessel settings; 1 uses Redone settings (denser daily transport points).
--TKStealKeyUseALT: default 1, uses Alt for stealing; set to 0 to use Ctrl instead.
--TKStealKeyCode: Default 0 (disabled), key code for the Steal shortcut. Higher priority than TKStealKeyUseALT.
--TKMaxLogFileSizebytes: log file size limit in bytes, default 200,000,000. Logs are deleted when exceeded.
--TKItemonKubuntuWorksEverywhere: default 0, disables Kubuntu's god-tier weapon effects (e.g., casting during attacks) in MM678 worlds. Set to 1 to enable on all continents.
--TKQuickSpellFromF5Limit: number of quick-cast shortcut keys. Default first key is F5, value 8 means keys F5-F12. (QuickSave shortcut changed to "K".)
--TKAllowDismissMercenariesinInn: default 0, prevents dismissing non-party mercenaries in Adventurer's Inn. Party members can still be dismissed as usual.
--TKPreventDeathFromNegativeEndurance: default 0. If set to 1, party members will no longer instantly die from certain events (e.g. resting) while their Endurance is negative due to equipped items.

Changing Tips:
--In MM7, the barrels in the Mist of Walls? map provide stat boosts. Since the map refills each time the player enters, placing a Lloyd's Beacon? inside allowed players to farm it indefinitely. Now, the use of Lloyd's Beacon has been disabled within the map to prevent this exploit.
--Ordinary dragons deal fire-based damage, which proves ineffective in the Fire Elemental Plane. Now, their attacks have been converted to energy damage.
--Background musics are set to loop on all maps and new musics are used in.
--Some maps on the new continent feature new music, welcome to appreciate.
--Many voice line errors have been fixed—for example, shopkeepers no longer say "Thanks, come again" when you aren't selling anything.
--Wilderness chest loot in Redone has been reverted: instead of all being preset, it now follows the vanilla system—random where it should be, fixed where it was meant to be.
--Minotaur farmers can be promoted to minotaur at the Axe Instructor, but this option is only available for Minotaur Farmers—other races cannot become Minotaurs.
--Summoning: after obtaining the activated Druid's Circle of Power, any character with Earth Magic can summon as Druid. If you obtain the "Totem of Giants" in-game, Air Magic summons also become available.
--Playing Arcomage in MM6 now rewards prizes. The quest NPC is in Ironfist Castle, and the prize lets you choose one of three artifacts your party hasn't obtained yet.
--Quest of the Kubuntu Arcomage Matches from Kathleen is an EverQuest. There are four taverns across the Kubuntu continent, located in the Toadking Garden, Crimson Kingdom, Solaris, and Ice Valley. After winning all tavern matches, return to Kathleen to claim a badge. Present this badge to enter the "Dream Estate," where you can work hard to earn money.
--One recruitable NPC (RosterID=49) is functional—if he is dead, cursed, or suffering other negative statuses, non-combat NPCs cannot cast spells. Therefore, this NPC has been removed from the recruitable list.
--Dragons in the Emerald Island Dragon Cave in MM7 have been replaced with Hydras. Defeating it guarantees a drop of "Soulgem-b", which is quite a worthwhile reward.
--The top-tier Elemental Magic books in MM8 shops have been removed, you can find them within their respective elemental planes.
--Several quests in MM8 could remain stuck in the quest log if completed in the wrong order or under certain conditions (e.g., the dragon-slaying quest becoming incomparable after allying with dragons). Light of the Soulgem now includes checks to prevent such leftover quests from cluttering the log.
--The Knight's promotion quest item "Sword in the Stone" in MM8 has been enhanced: it now deals 10–20 Earth damage and grants +15 to armsmaster Skill.
--Liches in MM8 can now make Black Potion.
--The way to upgrade Elf (0) to Elf (2) cannot be found, preventing them from learning the Dark Elf Master skill, so I modify the code to ensure that the Elf race can only learn Dark Elf Expert-level skills.
--In the Light of Soulgem, duplicate item names are distinguished by adding -a, -b, etc., so that all item names are unique. Now, all the items are visually distinct in the pictures. For example, Dragon Spitter, Ebonest,? and Dragon Harpoon Spear? no longer look the same.
--The total number of monsters on the map has been capped at 480 to reduce game difficulty. This also resolves issues such as being unable to summon monsters when the limit is exceeded, as well as attribute overwriting.
--Once Minotaur race reach Axe Expert, or non-Minotaur race reach Axe Master, they can wield an axe in each hand to attack their enemies(There are dedicated trainers? in the game who teach this skill).
--Summoned monster duration increased from 60/300/900/900 to 300/600/1000/1200.
--A lot of melee weapons can now be dual-wielded, including the Energy Pistol. Axes require Expert Axe skill or higher, while other weapons like maces, clubs, and blasters need mastery (so blasters upgrades are finally worth it now!) This is a massive buff to any "melee chopper" build.
Note: the Blaster Rifle becomes a two-handed weapon — equipping it means you can't hold anything in your left hand.) 

Quick tip:​ When equipping a two-handed weapon, if the game says you can't pick it up, you need to drop the weapons in both​ hands first, then try again.