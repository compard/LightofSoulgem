-----BLSM
local A, B, C, D, E, F = 0, 1, 2, 3, 4, 5 
local MF, MM = Merge.Functions, Merge.ModSettings
local Q = vars.Quests
local VIGT, VITP, VITX, VINPC, VSRX1, VSRY1, VSRX2, VHJ, VBEGINHOUR = 334, 1800, 2858, 1227, -23000, 20000, -7000, 0, 3

local function vEnterFee()
	local vRes = vMyQuestion(string.format(evt.str[11], 2000, "\n"),"1",2000)
	return (Res == "")
end
local function vShowMsgtoParty()
	RemoveTimer(vShowMsgtoParty)	
	Party.QBits[1796] = true
	evt.Add{"HP", Value = 0}
	vars.vFindSparkinTKG08 = 2
	Party.QBits[1795] = false
	vMyMessage(Game.NPCText[VITX + 434],1027,Game.NPCNames.M[110])
end
local function vEnterIt()
	if vCheckandMoveMonsters(90, 1, 3000, 0) > 0 then
		vMyMessage(string.format(evt.str[15],Game.MonstersTxt[144].Name,Game.MonstersTxt[288].Name))
		return false
	end
	evt.SetMonGroupBit(95, const.MonsterBits.Invisible, false)	
	return true
end
function events.AfterLoadMap(t)	
	mapvars.vFindRyan06 = (mapvars.vFindRyan06 or 0)	
																							  
	mapvars.vCanEnterZJG06 = (mapvars.vCanEnterZJG06 or 0)
	mapvars.vAskWinnertoHelp06 = mapvars.vAskWinnertoHelp06 or 0
	mapvars.vChooseItemFlag01 = 0
	mapvars.vGiveBookMsg06 = mapvars.vGiveBookMsg06 or 0
																							 
	mapvars.vNumberofGodLevelItems06 = mapvars.vNumberofGodLevelItems06 or 1	
	if Map.Refilled then
		mapvars.vGiveBookMsg06 = (Map.Refilled.vGiveBookMsg06 or 0)
		mapvars.vNumberofGodLevelItems06 = (Map.Refilled.vNumberofGodLevelItems06 or 1)
		mapvars.vAskWinnertoHelp06 = (Map.Refilled.vAskWinnertoHelp06 or 0)
		mapvars.vFindRyan06 = (Map.Refilled.vFindRyan06 or 0)
																								   
		mapvars.vCanEnterZJG06 = (Map.Refilled.vCanEnterZJG06 or 0)		
																									 
	end
	for _,m in Map.Monsters do
		m.HostileType = 4    
        m.TreasureItemPercent = 0
        m.TreasureItemLevel = 0
        m.TreasureItemType = 0
    end
	if Q.Find4GameCDs == "Done" then
		evt.SetSprite{SpriteId = 660, Visible = true}
	else
		evt.SetSprite{SpriteId = 660, Visible = false}
	end
	evt.SetMonGroupBit(95, const.MonsterBits.Invisible, false)
	if vCheckandMoveMonsters(90, 0, 300, 0) > 0 then 
		evt.SetMonGroupBit(95, const.MonsterBits.Invisible, true)
	end
	if vars.vFindSparkinTKG08 == 1 then
		XYZ(Party,-17588,-5492,4000)
		Timer(vShowMsgtoParty, const.Minute)
	end	
end
function events.DeathMap(t)
	if mapvars.vComefromMM == 6 then
		t.Name = "outd3.odm"
	elseif mapvars.vComefromMM == 7 then 
		t.Name = "7out02.odm"
	else		
		t.Name = "out02.odm"
	end		
	XYZ(Party, 0, 0, 0)
end
function events.CanCastTownPortal(t)
	TownPortalControls.GenDimDoor()
	TownPortalControls.SwitchTo(4)
end
Game.MapEvtLines:RemoveEvent(9601) --Status 
evt.hint[9601] = evt.str[1] 
evt.map[9601] = function()
	local VRDays = vCheckRemainDays(2) 
	if (Q.FindDragonRyan == "Done") and (VRDays > 0) and (Q.SaveDragonRyan == nil) then
		Game.ShowStatusText(string.format(evt.str[5],VRDays))
	else
		vSpeaktoOutDoorNPC(20)
	end	
end	
Game.MapEvtLines:RemoveEvent(9602) --Gateway 
evt.hint[9602] = Game.NPCTopic[154].." : "..Game.MapStats[208].Name
evt.map[9602] = function()	
 	evt.MoveToMap{LookAngle = 1, Icon = 8, Name="tk01.odm"}	
end	
Game.MapEvtLines:RemoveEvent(9603) --Ryan 
evt.hint[9603] = evt.str[1]
evt.map[9603] = function()
	if Q.SaveDragonRyan ~= "Done" then
		evt.All.Add{"HP", Value = 0}
		mapvars.vFindRyan06 = 1
		vMyMessage(evt.str[18])	
		Party.SpellBuffs[const.PartyBuff.Invisibility].ExpireTime = 0
	end	
end	
Game.MapEvtLines:RemoveEvent(9604) --Z.J.G 
evt.hint[9604] = evt.str[2]
evt.map[9604] = function()
	if vCheckRemainDays(2) > 0 then
		vMyMessage(evt.str[4])
	elseif mapvars.vCanEnterZJG06 == 0 then
		vMyMessage(evt.str[6])
	else
		evt.MoveToMap{X = 0,Y = 0,LookAngle = 1,Icon = 3, Name="tk09i.blv"}	
	end	
end	
Game.MapEvtLines:RemoveEvent(9605) --Cave,Left
evt.hint[9605] = string.format(evt.str[3],1)
evt.map[9605] = function()
	if vCheckRemainDays(2) > 0 then
		vMyMessage(evt.str[4])
	elseif mapvars.vCanEnterZJG06 == 0 then
		vMyMessage(evt.str[6])
	else
		vInitTK10i1(1)
		evt.MoveToMap{X = 0,Y = 0, LookAngle = 1,Icon = 1, Name="tk10i.blv"}	
	end	
end	
Game.MapEvtLines:RemoveEvent(9606) --Cave,Near ZJG
evt.hint[9606] = string.format(evt.str[3],2)
evt.map[9606] = function()	
	if vCheckRemainDays(2) > 0 then
		vMyMessage(evt.str[4])
	elseif mapvars.vCanEnterZJG06 == 0 then
		vMyMessage(evt.str[6])
	else	
		vInitTK10i1(2)
		evt.MoveToMap{X = 0,Y = 0, LookAngle = 1,Icon = 1, Name="tk10i.blv"}	
	end	
end	
Game.MapEvtLines:RemoveEvent(9607) --Cave 
evt.hint[9607] = string.format(evt.str[3],3)
evt.map[9607] = function()
	if vCheckRemainDays(2) > 0 then
		vMyMessage(evt.str[4])
	elseif mapvars.vCanEnterZJG06 == 0 then
		vMyMessage(evt.str[6])
	else
		vInitTK10i1(3)
		evt.MoveToMap{X = 0,Y = 0, LookAngle = 1,Icon = 1, Name="tk10i.blv"}	
	end	
end	
Game.MapEvtLines:RemoveEvent(9608) --Cave hill
evt.hint[9608] = string.format(evt.str[3],4)
evt.map[9608] = function()	
	if vCheckRemainDays(2) > 0 then
		vMyMessage(evt.str[4])
	elseif mapvars.vCanEnterZJG06 == 0 then
		vMyMessage(evt.str[6])
	else
		vInitTK10i1(4)
		evt.MoveToMap{X = 0,Y = 0, LookAngle = 1,Icon = 1, Name="tk10i.blv"}	
	end	
end	
Game.MapEvtLines:RemoveEvent(9609) --Game Room
if Q.Find4GameCDs == "Done" then
	evt.hint[9609] = evt.str[7]
else
	evt.hint[9609] = evt.str[8]
end	
evt.map[9609] = function()
	if Q.Find4GameCDs == "Done" then
		evt.MoveToMap{X = 0,Y = 0, LookAngle = 1, Icon = 10, Name="tk11i.blv"}
	else
		evt.EnterHouse(626)
	end			
end	

evt.hint[9610] = evt.str[13]  --Inn, taven
Game.MapEvtLines:RemoveEvent(9610)
evt.map[9610] = function()
	vMoveNPCToHouseNew(41)
end
evt.hint[9611] = evt.str[12]  --magic,armor,weapon
Game.MapEvtLines:RemoveEvent(9611)
evt.map[9611] = function()
	vMoveNPCToHouseNew(42)
end
Game.MapEvtLines:RemoveEvent(9612)
evt.hint[9612] = evt.str[10]
evt.map[9612] = function()		
	evt.MoveToMap{X = -10000, Y = 19000, Z = 1000}		
end	
evt.hint[9613] = evt.str[14]  -- Dragon 5
Game.MapEvtLines:RemoveEvent(9613)
evt.map[9613] = function()
	if (Q.SaveGirlWalli == "Done") then
		evt.SetNPCGreeting{VINPC + 8, VIGT + 47}  
		vMoveNPCToHouseNew(45,{VINPC + 8})
	elseif ((Q.SaveGirlWalli == "Given") and (vars.vSaveWalliOK >= 0)) or (Q.Find4GameCDs == "Done") then
		vMoveNPCToHouseNew(45,nil,nil,nil,97)
	else
		evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.DoorLocked}
	end	
end
evt.hint[9620] = evt.str[9] -- Cure
evt.map[9620] = function()
	if vEnterIt() then	
		vMoveNPCToHouseNew(35)
	end	   
end

evt.hint[9621] = evt.str[14] -- WaerDelama
evt.map[9621] = function()
	if (Q.Find4GameCDs ~= "Done") or (Q.LetXiaoFangGo == "Done") then
		evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.DoorLocked}
		return
	end
	if vEnterIt() then
		Party.QBits[1816] = false		
		vMoveNPCToHouseNew(50)		
	end	
end
evt.hint[9622] = evt.str[14] --Winner
evt.map[9622] = function()
	if vEnterIt() then
		vMoveNPCToHouseNew(51)		
	end	
end
evt.hint[9623] = evt.str[17] --Spark
evt.map[9623] = function()
	if vars.vTalkwithSparkinTK01 == 0 then
		return
	end
	mapvars.vChooseItemFlag01 = 0
	vSpeaktoOutDoorNPC(12,nil,nil,nil,VIGT + 42)
end
evt.hint[9624] = evt.str[14] --Solaso3
evt.map[9624] = function()
	if (Q.Find4GameCDs ~= "Done") or (Q.LetXiaoFangGo == "Done")  then
		evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.DoorLocked}
		return
	end
	if vEnterIt() then	
		vMoveNPCToHouseNew(53)	
	end	
end

Game.MapEvtLines:RemoveEvent(9629)
evt.hint[9629] = evt.str[10]
evt.map[9629] = function()		
	evt.MoveToMap{X = -20766, Y = -5757, Z = 1000, Direction = 140, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}		
end	
Game.MapEvtLines:RemoveEvent(9630) --Game Room, 2nd floor
if Q.Find4GameCDs == "Done" then
	evt.hint[9630] = evt.str[7]
else
	evt.hint[9630] = evt.str[8]
end	
evt.map[9630] = function()   ---solaso 2nd floor
	if Q.LetXiaoFangGo == "Done" then
		vMyMessage(evt.str[16],531,vars.vMyNewNames[16])
	elseif (vars.vFindSparkinTKG08 > 0) then							   
		vMyMessage(string.format(Game.NPCText[VITX + 442],vars.vMyNewNames[16],vars.vMyNewNames[63],vars.vMyNewNames[16]),531,vars.vMyNewNames[16])
	elseif Q.LetXiaoFangGo == "Given"  then
		vMoveNPCToHouseNew(55)
	end			
end	
Game.MapEvtLines:RemoveEvent(9631)
evt.hint[9631] = Game.NPCTopic[289]
evt.map[9631] = function()
	if mapvars.vGiveBookMsg06 ~= 1 then
		evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.WontBudge}
		return
	end
	if vCheckandMoveMonsters(93,1,300) == 0 then
		evt.Add{"Inventory",980}
		evt.Add{"HP", Value = 0}
		vars.GivePageofBookFlag = 4
		vMyMessage(Game.NPCText[VITX + 490])
		mapvars.vGiveBookMsg06 = 2
	else
		Game.ShowStatusText(evt.str[21])
	end		
end		

function events.DrawShopTopics(t)
	if t.HouseType == const.HouseType.Tavern then
		t.Handled = true
		t.NewTopics[1] = const.ShopTopics.RentRoom
		t.NewTopics[2] = const.ShopTopics.BuyFood
		t.NewTopics[3] = const.ShopTopics.Learn
		t.NewTopics[4] = const.ShopTopics.PlayArcomage
	end
end
evt.hint[9633] = evt.str[19] --Altar
evt.map[9633] = function()	
	if Q.GettheContentofAlphaBook == "Given" and vars.vGettheBookName ~= 1 then		
		evt.MoveToMap{LookAngle = 180, Icon = 8, HouseId = 1614, Name="tk12i.blv"}		
	else
		vMyMessage(evt.str[20])
	end
end