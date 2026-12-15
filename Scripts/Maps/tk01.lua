-----Toadking Garden
local A, B, C, D, E, F = 0, 1, 2, 3, 4, 5 
local MF, MM = Merge.Functions, Merge.ModSettings
local Q = vars.Quests
local VI = math.random(0, 10) ---chest：Quest(1,2,3),Nouse(0,6),RdmNorth(4),RdmTraining(5),Rdm(7-,-1,-1,-2) 
local vRdmNorthChest = {1372,1372,1379,1372,1379,1375,1375,1378,1378,1378,1379,1379}
local vRdmTrainChest = {931,932}--83,1607,25,40,1637,60,856,880,877,1672,1685}  --ring+armsmaster,axe+ring,STAFF,sword,drag,spear,bow,mace,plate,chain,leather,sheild
local vRdmTrainBonus2 = {135,103}--100,101,102,103,104,105,106,111,110,109,108,} 
local VIGT, VITP, VITX, VINPC, VJS = 334, 1800, 2858, 1227, 0

local function vTalkwithAFS01()
	if mapvars.vHaveTalkedwithAFS01 == 0 then
		Party.QBits[1809] = true
		mapvars.vHaveTalkedwithAFS01 = 1	
		vMyMessage(string.format(Game.NPCText[VITX + 263],"\n","\n","\n","\n"))
		evt.Add{"HP", Value = 0}
	elseif (Q.Findthe5thPage == "Done")and(vars.GivePageofBookFlag == 4) then
		evt.Add{"Inventory",980}
		vars.GivePageofBookFlag = 5
		vMyMessage(Game.NPCText[VITX + 494],2201,Game.NPCTopic[VITP + 146])
	elseif (Q.LetXiaoFangGo == "Done") and (mapvars.vHaveTalkedwithAFS01 == 1) then
		vMyMessage(string.format(Game.NPCText[VITX + 503],"\n"))
		mapvars.vHaveTalkedwithAFS01 = 2
	end
	RemoveTimer(vTalkwithAFS01)
end
function events.AfterLoadMap(t)
	if vars.vGameInfo[1] == 0 then
		vars.vGameInfo[1] = Game.Time
	end
	if (Q.FindthelittleTitan == nil) or (Q.Findthe5thPage == "Done") or (Q.LetXiaoFangGo == "Done") then
		Timer(vTalkwithAFS01, 2 * const.Minute)
	end	
	mapvars.vComefromMM = vGetComeFrom()
	if mapvars.vComefromMM == 6 then
		mapvars.vMagicStone01 = 1369		
	elseif mapvars.vComefromMM == 7 then
		mapvars.vMagicStone01 = 1370
	else
		mapvars.vMagicStone01 = 1371
	end	
	mapvars.vShowVersionMsg01 = mapvars.vShowVersionMsg01 or 0
	mapvars.vGotoOtherMap01 = mapvars.vGotoOtherMap01 or 1
	mapvars.vBeginHQKY01 = mapvars.vBeginHQKY01 or 0	
	mapvars.vHaveTalkedwithAFS01  = mapvars.vHaveTalkedwithAFS01 or 0
	mapvars.vTreeSoulGet01  = mapvars.vTreeSoulGet01 or {0,0,0,0,0,0,0}
	mapvars.vOpenChest01  = mapvars.vOpenChest01 or {0,0,0,0,0,0,0,0,0,0,mapvars.vMagicStone01,mapvars.vMagicStone01,0,0,0,0} --TT,GL,Last,E1,E2,[6]ifElfMsgT,ifE2fMsgN,null,null,[10]null,BTT1ITEM,BTT2ITEM,null,null,null,null
	mapvars.vEnterTTHouse01  = mapvars.vEnterTTHouse01 or 1		
	mapvars.vFindTT01 = (mapvars.vFindTT01 or 0)
	mapvars.vGotBless01 = (mapvars.vGotBless01 or 0)
	mapvars.vOpenFire01 = (mapvars.vOpenFire01 or 0)
	mapvars.vBattleVisible01 = (mapvars.vBattleVisible01 or 0)
	mapvars.vTT2ndVisible01 = (mapvars.vTT2ndVisible01 or 0)
	mapvars.vTTBossKilled01 = (mapvars.vTTBossKilled01 or 0)
	mapvars.vTalkWithJSCowDS01 = (mapvars.vTalkWithJSCowDS01 or 0)
	mapvars.vWhichTree01 = mapvars.vWhichTree01 or 1
	mapvars.vChooseItemFlag01 = 0
	mapvars.vSeetheScore01 = (mapvars.vSeetheScore01 or 0)
	mapvars.vCanGoTKG0901 = mapvars.vCanGoTKG0901 or 0
	if Map.Refilled then
		mapvars.vCanGoTKG0901 = Map.Refilled.vCanGoTKG0901 or 0
		mapvars.vShowVersionMsg01 = (Map.Refilled.vShowVersionMsg01 or 0)
		mapvars.vGotoOtherMap01 = (Map.Refilled.vGotoOtherMap01 or 0)
		mapvars.vHaveTalkedwithAFS01 = (Map.Refilled.vHaveTalkedwithAFS01 or 0)
		mapvars.vWhichTree01 = (Map.Refilled.vWhichTree01 or 1)
		mapvars.vFindTT01 = (Map.Refilled.vFindTT01 or 0)
		mapvars.vTreeSoulGet01  = (Map.Refilled.vTreeSoulGet01 or {0,0,0,0,0,0,0})
		mapvars.vOpenChest01  = (Map.Refilled.vOpenChest01 or {0,0,0,0,0,0,0,0,0,0,mapvars.vMagicStone01,mapvars.vMagicStone01,0,0,0,0}) --TT,GL,Last,E1,E2
		mapvars.vEnterTTHouse01 = (Map.Refilled.vEnterTTHouse01 or 1)
		mapvars.vGotBless01 = (Map.Refilled.vGotBless01 or 0)
		mapvars.vOpenFire01 = (Map.Refilled.vOpenFire01 or 0)
		mapvars.vBattleVisible01 = (Map.Refilled.vBattleVisible01 or 0)
		mapvars.vTT2ndVisible01 = (Map.Refilled.vTT2ndVisible01 or 0)
		mapvars.vTTBossKilled01 = (Map.Refilled.vTTBossKilled01 or 0)
		mapvars.vTalkWithJSCowDS01 = (Map.Refilled.vTalkWithJSCowDS01 or 0)	
		mapvars.vSeetheScore01 = (Map.Refilled.vSeetheScore01 or 0)		
	end
	
	for _,m in Map.Monsters do
		m.HostileType = 4 
        m.TreasureItemPercent = 0
        m.TreasureItemLevel = 0
        m.TreasureItemType = 0
    end
	

    Map.Monsters[0].Item = mapvars.vMagicStone01
	Map.Monsters[219].Item = mapvars.vMagicStone01
	Map.Monsters[220].Item = mapvars.vMagicStone01	
	Map.Monsters[5].Item = mapvars.vMagicStone01
	Map.Monsters[6].Item = mapvars.vMagicStone01
	Map.Monsters[10].Item = mapvars.vMagicStone01
	Map.Monsters[162].Item = mapvars.vOpenChest01[11] or mapvars.vMagicStone01
	Map.Monsters[163].Item = mapvars.vOpenChest01[12] or mapvars.vMagicStone01
	
    if not evt[0].Cmp("BaseLevel", 15) then
	    evt.SetMonGroupBit(1005, const.MonsterBits.Invisible, true)
	    evt.SetMonGroupBit(1004, const.MonsterBits.Invisible, true)
	    evt.SetMonGroupBit(1003, const.MonsterBits.Invisible, true)
		evt.SetMonGroupBit(1002, const.MonsterBits.Invisible, true)
		evt.SetMonGroupBit(1001, const.MonsterBits.Invisible, true)
		evt.SetMonGroupBit(1000, const.MonsterBits.Invisible, true)
	elseif not evt.Cmp("BaseLevel", 20) then
	    evt.SetMonGroupBit(1005, const.MonsterBits.Invisible, true)
	    evt.SetMonGroupBit(1004, const.MonsterBits.Invisible, true)
	    evt.SetMonGroupBit(1003, const.MonsterBits.Invisible, true)
		evt.SetMonGroupBit(1002, const.MonsterBits.Invisible, true)
		evt.SetMonGroupBit(1001, const.MonsterBits.Invisible, true)
	elseif not evt.Cmp("BaseLevel", 30) then
	    evt.SetMonGroupBit(1005, const.MonsterBits.Invisible, true)
	    evt.SetMonGroupBit(1004, const.MonsterBits.Invisible, true)
	    evt.SetMonGroupBit(1003, const.MonsterBits.Invisible, true)
		evt.SetMonGroupBit(1002, const.MonsterBits.Invisible, true)
    elseif not evt.Cmp("BaseLevel", 45) then
	    evt.SetMonGroupBit(1005, const.MonsterBits.Invisible, true)
	    evt.SetMonGroupBit(1004, const.MonsterBits.Invisible, true)
	    evt.SetMonGroupBit(1003, const.MonsterBits.Invisible, true)
    elseif not evt.Cmp("BaseLevel", 60) then
	    evt.SetMonGroupBit(1005, const.MonsterBits.Invisible, true)
	    evt.SetMonGroupBit(1004, const.MonsterBits.Invisible, true)
    elseif not evt.Cmp("BaseLevel", 90) then
	    evt.SetMonGroupBit(1005, const.MonsterBits.Invisible, true)
	else
        evt.SetMonGroupBit(1005, const.MonsterBits.Invisible, false) 	
    end
		
	Game.HostileTxt[137][22] = 4
	Game.HostileTxt[22][137] = 4
	
	evt.SetMonGroupBit(91, const.MonsterBits.Invisible, false)
	evt.SetMonGroupBit(95, const.MonsterBits.Invisible, true)
	if mapvars.vOpenFire01 == 1 then
		evt.SetSprite{SpriteId = 101 , Name = "stump5a"}
    end
	evt.SetSprite{SpriteId = 111,Name = "dec16"}	
	evt.hint[9111] = evt.str[2]
	if Q.GetArmisticetreaty2 == "Done" then
		evt.SetSprite{SpriteId = 101, Name = "plane01c"}			
		evt.SetNPCGreeting{VINPC + 9, VIGT + 12}
		evt.SetNPCGreeting{VINPC + 7, VIGT + 13}
		mapvars.vBattleVisible01 = 0
		evt.SetMonGroupBit(90, const.MonsterBits.Hostile, false)
	elseif Q.Savethesoul == "Done" or Q.KillBossTitan == "Done" then
        if Q.Savethesoul == "Done" then
	        evt.SetMonGroupBit(90, const.MonsterBits.Hostile, true)
            evt.SetNPCGreeting{VINPC + 7, VIGT + 10}			
        else
           	evt.SetNPCGreeting{VINPC + 7, VIGT + 9}	
        end	
		evt.SetNPCGreeting{VINPC + 9, VIGT + 11}	
	else
		evt.SetSprite{SpriteId = 111,Name = "dec09"}
		evt.hint[9111] = evt.str[9]
	    evt.SetNPCGreeting{VINPC + 7, VIGT + 5}
		evt.SetMonGroupBit(91, const.MonsterBits.Invisible, true)
	end
	
	if mapvars.vBattleVisible01 == 1 then
	    evt.SetMonGroupBit(92, const.MonsterBits.Invisible, false)
	    evt.SetMonGroupBit(96, const.MonsterBits.Invisible, false)
	else
		evt.SetMonGroupBit(92, const.MonsterBits.Invisible, true)
	    evt.SetMonGroupBit(96, const.MonsterBits.Invisible, true)
	end
	evt.SetSprite{SpriteId = 104,Name = "dec01", Visible = true}
	if vars.vDeadCNTintk08i >= 0 then
		evt.SetSprite{SpriteId = 104,Name = "7dec55", Visible = true}
	end
	for i = 1,6 do
		if mapvars.vTreeSoulGet01[i] == 2 then
			evt.SetSprite{SpriteId = 140 + i,Name = "tree79"}
		else
			mapvars.vTreeSoulGet01[i] = 0
		end
	end	
	evt.SetSprite{SpriteId = 110,Name = "scon100", Visible = true}
	if (Q.RepairQiQiCruiser == "Done") and (Q.LetOceanGodLeave ~= "Done") then
		evt.SetSprite{SpriteId = 110,Name = "dec07", Visible = true}
	end
	evt.SetSprite{SpriteId = 164, Visible = false}
	if mapvars.vCanGoTKG0901 >= 2 then
		evt.SetSprite{SpriteId = 164, Visible = true}
	end	
end
function events.LeaveMap()
	if mapvars.vOpenChest01[1] == 1 then 
		mapvars.vOpenChest01[1] = 2
	elseif mapvars.vOpenChest01[2] == 1 then
		mapvars.vOpenChest01[2] = 2
	end
	if mapvars.vOpenChest01[3] == 1 then
		mapvars.vOpenChest01[3] = 2
	end	
	if Map.Monsters[162].AIState == const.AIState.Removed then 
		mapvars.vOpenChest01[11] = 0
	end	
	if Map.Monsters[163].AIState == const.AIState.Removed then 
		mapvars.vOpenChest01[12] = 0
	end		
end
function events.MonsterKilled(mon)
	if (mon.Group == 95) and (mon.Id == 642) then
		mapvars.vTTBossKilled01 = 1
		evt.All.Subtract("Inventory",1367)
	elseif (mon.Group == 94) and (mon.Id == 411) then
		vars.vLostItemID[2][1] = 1
	end	
end
function events.DeathMap(t)
	if mapvars.vComefromMM == 6 then
		t.Name = "outd3.odm"
	elseif mapvars.vComefromMM == 7 then 
		t.Name =  "7out02.odm"
    else	  
        t.Name =  "out02.odm"
	end		
    XYZ(Party, 0, 0, 0)
end
Game.MapEvtLines:RemoveEvent(9101) --Gardenetree1
evt.hint[9101] = Game.NPCTopic[154]
evt.map[9101] = function()  
	if mapvars.vComefromMM == 6 then
	  evt.MoveToMap{X = 0, Y = -1024, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 8, Name = "outd3.odm"}
	elseif mapvars.vComefromMM == 7 then 
        evt.MoveToMap{X = 0, Y = -1024, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 8, Name = "7out02.odm"}
    else	  
        evt.MoveToMap{X = 13317, Y = -2550, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 8, Name = "out02.odm"}
	end
end
evt.hint[9102] = evt.str[2]  ----Olin
Game.MapEvtLines:RemoveEvent(9102) 
evt.map[9102] = function()
	vSpeaktoOutDoorNPC(28)
end
evt.hint[9104] = evt.str[2]
Game.MapEvtLines:RemoveEvent(9104) ----StoneManSpark
evt.map[9104] = function()
	mapvars.vGettheFirstMsg01 = 0
	if vars.vTalkwithSparkinTK01 == 1 then
		evt.MoveToMap{LookAngle = 1, Icon = 8,Name="tk06.odm"}		
	elseif vars.vDeadCNTintk08i >= 0 then
		mapvars.vChooseItemFlag01 = 0
		vSpeaktoOutDoorNPC(12)
	else	
		evt.PlaySound{160}
		Game.ShowStatusText(Game.NPCText[VITX + 12])
		evt.MoveToMap{X = 14453, Y = -14694, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}
	end
end
evt.hint[9105] = evt.str[2]
Game.MapEvtLines:RemoveEvent(9105) ----john cmp.
evt.map[9105] = function()
    vSpeaktoOutDoorNPC(3)
end
evt.hint[9106] = evt.str[4]  ----Gardenflower
evt.map[9106] = function()
	vSpeaktoOutDoorNPC(2)
end
evt.hint[9107] = evt.str[5]  ----Gardenwater
evt.map[9107] = function()
	evt.All.Add{"HP", Value = 0}
    for i,v in Party do
		v.HP = v:GetFullHP()
		v.SP = v:GetFullSP()
	end	
end
evt.hint[9108] = evt.str[6]  ----NearTavernChests
evt.map[9108] = function()
    if (Q.Savethesoul ~= "Done") or (mapvars.vOpenChest01[1] > 1) then
	    evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.DoorLocked}
	else
		evt.PlaySound{160}
	    evt.SetMonGroupBit(90, const.MonsterBits.Hostile, true)
		evt.SetMonGroupBit(98, const.MonsterBits.Invisible, false)
		Party.SpellBuffs[const.PartyBuff.Invisibility].ExpireTime = 0
		mapvars.vOpenChest01[1] = 1
		XYZ(Party, -12500, -20000, 1200)
	    evt.OpenChest(2)		
    end	
end
evt.hint[9109] = evt.str[6]  ----Gardenglorychests
evt.map[9109] = function()
    if (Q.KillBossTitan ~= "Done") or (mapvars.vOpenChest01[2] > 1) then
	    evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.DoorLocked}
	else
		mapvars.vOpenChest01[2] = 1
	    evt.OpenChest(1)		
    end	
end
Game.MapEvtLines:RemoveEvent(9110) ---Gardentemp
evt.hint[9110] = evt.str[8] 
evt.map[9110] = function()     
	if (mapvars.vCanGoTKG0901 == 1) and evt.All.Cmp("Inventory", 987) then
		Game.ShowStatusText(evt.str[17])
		mapvars.vCanGoTKG0901 = 2
		Party.QBits[1835] = false
		vPartyBackupandRestore(0)
		evt.MoveToMap{Name="tkg09.odm"}
		return
	end	 
	if (mapvars.vGotBless01 == 0)and(not evt[0].Cmp("BaseLevel", 50)) then
		vMyAllAddStatBonus(10)
		vMyAllAddResBonus(20)
		mapvars.vGotBless01 = 1
		Game.ShowStatusText(string.format(Game.NPCText[VITX + 18],10)..string.format(Game.NPCText[VITX + 19],20))
	elseif (Q.RepairQiQiCruiser == "Done") and (Q.LetOceanGodLeave ~= "Done") then
		vSpeaktoOutDoorNPC(9)
	else	
		Game.ShowStatusText(evt.str[18])
	end
end
Game.MapEvtLines:RemoveEvent(9111) ---Gardentitansoul1 
evt.map[9111] = function()
	if (Q.GetArmisticetreaty2 == "Done")or(Q.KillBossTitan == "Done") then
		return
	end	
    if Q.Savethesoul == "Done" then
	    Game.ShowStatusText(evt.str[20])	
	    evt.SetMonGroupBit(90, const.MonsterBits.Hostile, true)
	    return
	end  
	Game.ShowStatusText(evt.str[21])		
    evt.SpeakNPC{VINPC + 7}	
end	
Game.MapEvtLines:RemoveEvent(9112) ---Tavern
evt.hint[9112] = evt.str[10]
evt.map[9112] = function()
	evt.EnterHouse{269}
end	
Game.MapEvtLines:RemoveEvent(9113) ---prophet
evt.hint[9113] = evt.str[39]
evt.map[9113] = function()	
	vMoveNPCToHouseNew(1)
end	
Game.MapEvtLines:RemoveEvent(9114) ---  A Lan
evt.hint[9114] = vGetHomeHintNew(5)
evt.map[9114] = function()
	vMoveNPCToHouseNew(5)
end	
Game.MapEvtLines:RemoveEvent(9115) ---toadkingroom
evt.Hint[9115] = evt.str[12]
evt.map[9115] = function()
    if evt.All.Cmp("Inventory", 1364) or (Q.GetArmisticetreaty2 == "Done") then		
		vMoveNPCDataToHouseNew(2)		
	elseif not (Q.KillBossTitan == "Done" or Q.Savethesoul == "Done")  then
		evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.DoorLocked}
		Game.ShowStatusText(evt.str[23])
	else
		vMyMessage(evt.str[29])
	end
end	
Game.MapEvtLines:RemoveEvent(9116) ---soan.T bow
evt.hint[9116] = vGetHomeHintNew(2)
evt.map[9116] = function()
	vMoveNPCToHouseNew(2)
end
Game.MapEvtLines:RemoveEvent(9117) ---Gardenmagicball
evt.hint[9117] = evt.str[13]
evt.map[9117] = function()
	if (Q.GetArmisticetreaty2 == "Done")or(evt.All.Cmp("Inventory", 1368)) then
		return
	elseif Q.Savethesoul == "Done" then
	    Game.ShowStatusText(evt.str[25])
	    evt.SetMonGroupBit(90, const.MonsterBits.Hostile, true)
	elseif (evt.All.Cmp("Inventory", 1367)) and (Q.KillBossTitan == "Given") then
		evt.SetMonGroupBit(95, const.MonsterBits.Invisible, false)		
	end	
end
evt.hint[9118] = evt.str[7]  ----Gardenrandomchests North
evt.map[9118] = function() 
	if mapvars.vOpenChest01[4] == Game.Month + Game.Year then
		Game.ShowStatusText(evt.str[11])
		return
	elseif mapvars.vOpenChest01[7] == 0 then		
		mapvars.vOpenChest01[7] = 1
		vMyMessage(Game.NPCText[VITX + 478],1352,Game.NPCNames.F[21])
		return
	end	
	if VI > 8 then
	    evt.MoveToMap{X = 14453, Y = -14694, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}
		Party.SpellBuffs[const.PartyBuff.Invisibility].ExpireTime = 0
	elseif VI == 8 then
	    evt.MoveToMap{X = 0, Y = 0, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}
	elseif VI < 3 then
		evt.OpenChest(7)	
	else	
		Map.Chests[4].Items[1].Identified = true
		Map.Chests[4].Items[1].Number = vRdmNorthChest[math.random(#vRdmNorthChest)]	    
		evt.OpenChest(4)
	end
	mapvars.vOpenChest01[4] = Game.Month + Game.Year
	mapvars.vOpenChest01[7] = 0
end
Game.MapEvtLines:RemoveEvent(9119) ---tree near toadking room
if Q.GetArmisticetreaty2 == "Done" then
	evt.hint[9119] = Game.NPCTopic[154]
else	
	evt.hint[9119] = evt.str[1]
end
evt.map[9119] = function()
    if Q.GetArmisticetreaty2 == "Done" then
		mapvars.vGotoOtherMap01 = 1
		evt.MoveToMap{X = -15102, Y = -18545, Z = 1000, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 8, Name = "tk02.odm"}			
	else
		if mapvars.vOpenFire01 == 1 then
			return
		elseif Q.GetArmisticetreaty2 == "Given" then
			evt.CastSpell{6, 3, 7, Party.X, Party.Y, Party.Z + 100, Party.X, Party.Y, Party.Z + 60}	
			evt.DamagePlayer{Player = "All", DamageType = const.Damage.Energy, Damage = 100}			
			evt.SetMonGroupBit(92, const.MonsterBits.Invisible, true)
			evt.SetMonGroupBit(96, const.MonsterBits.Invisible, true)	    
			vMyMessage(Game.NPCText[VITX + 82])
			evt.SetSprite{SpriteId = 101, Name = "stump5a"}
			evt.SetSprite{SpriteId = 103, Visible = true}			
			mapvars.vOpenFire01 = 1
			mapvars.vBattleVisible01 = 0
		end	
    end	
end
Game.MapEvtLines:RemoveEvent(9120) ---Gardentitansoul2
evt.hint[9120] = evt.str[9]
evt.map[9120] = function()
    if (mapvars.vOpenFire01 ~= 1)and(Q.GetArmisticetreaty2 ~= "Done") then	
		evt.SetMonGroupBit(92, const.MonsterBits.Invisible, false)
		evt.SetMonGroupBit(96, const.MonsterBits.Invisible, false)
		mapvars.vBattleVisible01 = 1
	end	
	if (Q.FindthelittleTitan == "Given")  then
	    mapvars.vFindTT01 = 1		
    end
    evt.SpeakNPC{VINPC + 7}	
end
Game.MapEvtLines:RemoveEvent(9121) ---flower near Titan
evt.hint[9121] = evt.str[28]
evt.map[9121] = function() 
    if (Q.GetArmisticetreaty2 == "Done") then
		evt.SetMonGroupBit(97, const.MonsterBits.Invisible, true)
		return
	end	
	if (mapvars.vTT2ndVisible01 == 1) then
	    evt.SetMonGroupBit(97, const.MonsterBits.Invisible, false)
		Map.Monsters[159].X, Map.Monsters[159].Y, Map.Monsters[159].Z = -13586, 17594, 150
	end
	if (Q.Savethesoul == "Done" or Q.KillBossTitan == "Done") and (Q.FindthelittleTitan ~= nil) then
		evt.SetSprite{SpriteId = 102, Visible = true}
    end	
end
Game.MapEvtLines:RemoveEvent(9122) ---chestonToadkingroom
evt.hint[9122] = evt.str[6]
evt.map[9122] = function()
    if (Q.GetArmisticetreaty2 == "Done")and (mapvars.vOpenChest01[3] <= 1) then		
		Game.ShowStatusText(evt.str[30])
		evt.SetSprite{Name = "potery07", Visible = true}
		evt.SetSprite{SpriteId = 101, Name = "plane01c"}
		mapvars.vOpenChest01[3] = 1
		evt.SetMonGroupBit(92, const.MonsterBits.Invisible, true)
	    evt.SetMonGroupBit(96, const.MonsterBits.Invisible, true)	
		evt.SetMonGroupBit(90, const.MonsterBits.Hostile, false) 
		evt.SetMonGroupBit(97, const.MonsterBits.Invisible, true)
		evt.OpenChest(3)
	else
		evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.DoorLocked}
    end	
end
Game.MapEvtLines:RemoveEvent(9123) ---XiaoMing
evt.hint[9123] = vGetHomeHintNew(4)
evt.map[9123] = function()
	vMoveNPCToHouseNew(4,{VINPC + 13})
end

evt.hint[9125] = evt.str[2]
Game.MapEvtLines:RemoveEvent(9125) ----RACT tower
evt.map[9125] = function()
    evt.PlaySound{160}
	Game.ShowStatusText(Game.NPCText[VITX + 12])
	evt.MoveToMap{X = 10777, Y = 12208, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}
end
evt.hint[9126] = evt.str[5]
Game.MapEvtLines:RemoveEvent(9126)
evt.map[9126] = function()
	evt.ForPlayer("All")
	evt.Set("MainCondition", 0)
	evt.Add("HasFullHP", 0)
	evt.Add("HasFullSP", 0)
end
evt.hint[9127] = evt.str[8]
Game.MapEvtLines:RemoveEvent(9127)
evt.map[9127] = function()
	if Q.GetArmisticetreaty2 == "Done" then
		if mapvars.vComefromMM == 6 then
			evt.MoveToMap{X = 0, Y = -1024, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 8, Name = "outd3.odm"}
		elseif mapvars.vComefromMM == 7 then 
			evt.MoveToMap{X = 0, Y = -1024, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 8, Name = "7out02.odm"}
		else	  
			evt.MoveToMap{X = 13317, Y = -2550, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 8, Name = "out02.odm"}
		end
	end	
end	
Game.MapEvtLines:RemoveEvent(9128) --highest statue
evt.map[9128] = function()
	if (Game.Month == 2) or (Game.Month == 7) then
		vSpeaktoOutDoorNPC(8)
	end	
end
evt.hint[9129] = evt.str[33] --- real weapons
Game.MapEvtLines:RemoveEvent(9129)
evt.map[9129] = function()
	local vCanInf = false
	if (mapvars.vTalkWithJSCowDS01 ~= 1) and (vars.vGetRealDarkSorrow == 0) then
		evt.DamagePlayer{Damage = 300}
		return
	end
	if evt.All.Cmp("Inventory", 1356) or (vars.vGetRealDarkSorrow == 1) then
		vCanInf = true
	else
		local vRDesc = Game.NPCText[math.random(VITX + 198,VITX + 209)]
		local vlast = vMySplit(vRDesc, {"#"})
		local vRes = vMyQuestion(vlast[1].."\n"..vlast[2],vlast[3],0)
		if vRes == ""  then
			vCanInf = true
		end		
	end
	if vCanInf then
		evt.MoveToMap{X = 0,Y = 0,Name="tk06i.blv"}
	else	
		evt.MoveToMap{X = 14453, Y = -14694, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}		
	end		
end
evt.hint[9130] = evt.str[34] --Black Bull
Game.MapEvtLines:RemoveEvent(9130)
evt.map[9130] = function()
	if Q.GetArmisticetreaty2 ~= "Done" then
		Game.ShowStatusText(evt.str[38])
		return
	end
	vMoveNPCToHouseNew(6)
end
evt.hint[9131] = evt.str[35] -- Military Adviser
Game.MapEvtLines:RemoveEvent(9131)
evt.map[9131] = function()
	vMoveNPCToHouseNew(7)
end
evt.hint[9132] = evt.str[36]
Game.MapEvtLines:RemoveEvent(9132) --adj
evt.map[9132] = function()
	if (Q.KillBossTitan == "Done") or (Q.FindthelittleTitan == "Done") or (mapvars.vTTBossKilled01 == 1) then
		mapvars.vEnterTTHouse01 = 0
	end	
	if mapvars.vEnterTTHouse01 == 0 then
		Game.ShowStatusText(evt.str[37])
		return
	end
	vMoveNPCToHouseNew(8)
end
evt.hint[9133] = evt.str[7]  ----Gardenrandomchests 5,6 Training
evt.map[9133] = function() 	
	if mapvars.vOpenChest01[5] == Game.Month + Game.Year then
		Game.ShowStatusText(evt.str[11])
		return
	elseif mapvars.vOpenChest01[6] == 0 then
		mapvars.vOpenChest01[6] = 1
		vMyMessage(Game.NPCText[VITX + 171],1352,Game.NPCNames.F[21])
		return
	end	
	if VI > 7 then
		if Party.SpellBuffs[const.PartyBuff.Invisibility].ExpireTime > 0 then
			Game.ShowStatusText(evt.str[41])
			evt.CastSpell{6, 3, 7, Party.X, Party.Y, Party.Z + 100, Party.X, Party.Y, Party.Z + 60}	
		else
			evt.MoveToMap{X = 0, Y = 0, Z = 100, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}
		end	
    elseif VI > 3 then		
		evt.OpenChest(8)
	elseif VI == 3 then	
		local VJ = math.random(#vRdmTrainChest)
		Map.Chests[5].Items[1].Identified = true
		Map.Chests[5].Items[1].Number = vRdmTrainChest[VJ]
		Map.Chests[5].Items[1].Bonus2 = vRdmTrainBonus2[VJ]
		evt.OpenChest(5)
	else
		Map.Chests[5].Items[1].Identified = true
		Map.Chests[5].Items[1].Number = math.random(1722,1731)
		Map.Chests[5].Items[1].Bonus2 = math.random(112,120)	    
		evt.OpenChest(5)
	end
	mapvars.vOpenChest01[5] = Game.Month + Game.Year
	mapvars.vOpenChest01[6] = 0	
end
function events.CanCastTownPortal(t)
	TownPortalControls.GenDimDoor()
	TownPortalControls.SwitchTo(4)
end
function events.DrawShopTopics(t)
	if t.HouseType == const.HouseType.Tavern then
		t.Handled = true
		t.NewTopics[1] = const.ShopTopics.RentRoom
		t.NewTopics[2] = const.ShopTopics.BuyFood
	end
end
evt.hint[9140] = evt.str[1]
Game.MapEvtLines:RemoveEvent(9140) ----GardeneSPCitems
evt.map[9140] = function()
    evt.PlaySound{160}
	Game.ShowStatusText(Game.NPCText[VITX + 12])
	Party.SpellBuffs[const.PartyBuff.Invisibility].ExpireTime = 0
	evt.MoveToMap{X = 14453, Y = -14694, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}
end
for i = 1,6 do
	evt.hint[9140 + i] = evt.str[1]
	Game.MapEvtLines:RemoveEvent(9140 + i) ----Gardenetrees2
	evt.map[9140 + i] = function()
		if mapvars.vTreeSoulGet01[i] ~= 2 then
			mapvars.vWhichTree01 = i									
			vSpeaktoOutDoorNPC(1,evt.str[1])
		end	
	end
end
evt.hint[9150] = evt.str[2]
Game.MapEvtLines:RemoveEvent(9150) ----GardeneSPCitems
evt.map[9150] = function()
	if mapvars.vTreeSoulGet01[7] ~= 2 then
		mapvars.vWhichTree01 = 7			
		vSpeaktoOutDoorNPC(1,evt.str[2])
	end	
end
for i = 1,3 do
	evt.hint[9150 + i] = evt.str[2]
	Game.MapEvtLines:RemoveEvent(9150 + i) ----GardeneSPCitems
	evt.map[9150 + i] = function()
		evt.PlaySound{160}
		Game.ShowStatusText(Game.NPCText[VITX + 12])
		Party.SpellBuffs[const.PartyBuff.Invisibility].ExpireTime = 0
		evt.MoveToMap{X = 14453, Y = -14694, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}
	end
end
evt.hint[9160] = evt.str[39]  --------Gamma HR
Game.MapEvtLines:RemoveEvent(9160)
evt.map[9160] = function() 
	if vCheckandMoveMonsters(81, 1, 1000, 0) > 0 then
		vMyMessage(string.format(evt.str[40],Game.MonstersTxt[567].Name))
		return
	end
	mapvars.vBeginHQKY01 = 0	
	vMoveNPCToHouseNew(56)
end	
Game.MapEvtLines:RemoveEvent(9161)
evt.map[9161] = function()
	evt.CastSpell{6, 3, 7, Party.X, Party.Y, Party.Z + 100, Party.X, Party.Y, Party.Z + 60}	
	evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.Afraid}
	Game.ShowStatusText(evt.str[41])
end	
Game.MapEvtLines:RemoveEvent(9162)
evt.map[9162] = function()
	evt.CastSpell{6, 3, 7, Party.X, Party.Y, Party.Z + 100, Party.X, Party.Y, Party.Z + 60}	
	evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.Afraid}
	Game.ShowStatusText(evt.str[41])
end
evt.hint[9163] = evt.str[4]	
evt.map[9163] = function()
	vMoveNPCToHouseNew(63)
end
evt.hint[9164] = evt.str[42]	
evt.map[9164] = function()
	if VJS % 8 == 0 then
		evt.PlaySound(31201)
		Sleep(500,500)
		Message(evt.str[43])
	else	
		evt.PlaySound(math.random(332,350))
	end
	VJS = VJS + 1
end