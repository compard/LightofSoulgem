---Game Room
local A, B, C, D, E, F = 0, 1, 2, 3, 4, 5 
local MF, MM = Merge.Functions, Merge.ModSettings
local Q = vars.Quests
local VIGT, VITP, VITX, VINPC = 334, 1800, 2858, 1227
local MF = Merge.Functions
local vChestCNT = 1
local vlastx = vMySplit(Game.NPCText[VITX + 513], {"#"})

function events.DeathMap(t)
	t.Name = "tk06.odm"	
	XYZ(Party, 0, 0, 0)
end
local function vEnterIt()
	return (Q.LetXiaoFangGo == "Done")
end
function events.AfterLoadMap(t)
	mapvars.vComefromMM = vGetComeFrom()
	Game.NPC[VINPC + 32].Pic = 986
	mapvars.VOpenChestCNT11i = mapvars.VOpenChestCNT11i or 0
	mapvars.VChooseFTMS11i = mapvars.VChooseFTMS11i or 0
	mapvars.VGiveMsgAbout6V11i = mapvars.VGiveMsgAbout6V11i or 0
	mapvars.vOpenChest11i = mapvars.vOpenChest11i or {0,0,0,0,0,0} --A,A Reset,A Times,B,B Reset,B Times
	if Map.Refilled then		
		mapvars.vOpenChest11i = (Map.Refilled.vOpenChest11i or {0,0,0,0,0,0})
		mapvars.VOpenChestCNT11i = (Map.Refilled.VOpenChestCNT11i or 0)	
		mapvars.VChooseFTMS11i = (Map.Refilled.VChooseFTMS11i or 0)		
		mapvars.VGiveMsgAbout6V11i = (Map.Refilled.VGiveMsgAbout6V11i or 0)
	end
	for _,m in Map.Monsters do
		m.FullHP = 1000
		m.HP = m.FullHP
		m.Hostile=false
		m.AIState = const.AIState.Active 
	end	
	if (Q.LetXiaoFangGo == "Done") then
		evt.SetMonGroupBit(90, const.MonsterBits.Invisible, true)
		evt.SetMonGroupBit(91, const.MonsterBits.Invisible, false)
		evt.SetDoorState{Id = 1, State = 1}	
		evt.SetDoorState{Id = 3, State = 1}
		evt.SetDoorState{Id = 4, State = 1}	
		evt.SetSprite{SpriteId = 610, Name = "flamb00"}		
	else
		evt.SetMonGroupBit(90, const.MonsterBits.Invisible, false)
		evt.SetMonGroupBit(91, const.MonsterBits.Invisible, true)	
	end	
	Party.QBits[1815] = false
end
evt.hint[9601] = evt.str[1]
Game.MapEvtLines:RemoveEvent(9601)
evt.map[9601] = function()
	evt.MoveToMap{X = -9787, Y = -11415, Z = -100, Icon = 10, LookAngle = 1, Name = "tk06.odm"}
end
--9602----9606--House
evt.hint[9602] = evt.str[5]--
evt.map[9602] = function()
	if vEnterIt() then
		vMoveNPCToHouseNew(54)		
	end	
end
evt.hint[9603] = evt.str[5]--
evt.map[9603] = function()
	if vEnterIt() then	
		vMoveNPCToHouseNew(43)	
	end	
end
evt.hint[9604] = evt.str[5]--
evt.map[9604] = function()
	if vEnterIt() then	
		vMoveNPCToHouseNew(44)		
	end	
end
evt.hint[9605] = evt.str[5]
evt.map[9605] = function()
	if vEnterIt() then	
		vMoveNPCToHouseNew(46)	
	end	
end
evt.hint[9606] = evt.str[5]  
evt.map[9606] = function()
	if vEnterIt() then
		if (mapvars.VGiveMsgAbout6V11i == 0) and (vars.vPassedGammaLevel == 4) then
			vMyMessage(Game.NPCText[VITX + 105], 944,Game.NPCNames.F[30])
			evt.Add{"Inventory", 1364}
			mapvars.VGiveMsgAbout6V11i = 1
			return
		end
		mapvars.VChooseFTMS11i = 0
		vMoveNPCToHouseNew(61)	
	end		
end
evt.hint[9610] = evt.str[4]  -- XiaoFang
Game.MapEvtLines:RemoveEvent(9610)  
evt.map[9610] = function()
	evt.SetMonGroupBit(90, const.MonsterBits.Hostile, false)
	evt.SetMonGroupBit(91, const.MonsterBits.Hostile, false)
	if Q.LetXiaoFangGo == "Done" then
		vDamageParty(2)
		Message(Game.NPCText[VITX + 144])		
		return
	end	
	vSpeaktoOutDoorNPC(25)
	evt.SetDoorState{Id = 1, State = 1}	
	evt.SetDoorState{Id = 3, State = 0}	
end
evt.hint[9611] = evt.str[3]
Game.MapEvtLines:RemoveEvent(9611) --fire 
evt.map[9611] = function()
	evt.SetDoorState{Id = 1, State = 1}
end
evt.hint[9612] = evt.str[3]
Game.MapEvtLines:RemoveEvent(9612) --fire 
evt.map[9612] = function()
	evt.SetDoorState{Id =2, State = 1}
end
evt.hint[9613] = evt.str[3]
Game.MapEvtLines:RemoveEvent(9613) --fire 
evt.map[9613] = function()
	evt.SetDoorState{Id =3, State = 1}
end
evt.hint[9614] = evt.str[3]
Game.MapEvtLines:RemoveEvent(9614) --fire 
evt.map[9614] = function()
	evt.SetDoorState{Id =4, State = 1}
end
evt.hint[9615] = evt.str[2]
Game.MapEvtLines:RemoveEvent(9615) --Chests Near XiaoFang,Empty 
evt.map[9615] = function()
	local vCID, vx = 3, 0
	if (mapvars.vOpenChest11i[5] == Game.Month + Game.Year) and (mapvars.vOpenChest11i[6] <= 0) then
		evt.OpenChest(vCID)
		Game.ShowStatusText(vlastx[3])
		return
	end
	if mapvars.vOpenChest11i[4] == 0 then
		mapvars.vOpenChest11i[4] = 1
		mapvars.vOpenChest11i[6] = 3
		vMyMessage(string.format(vlastx[1],1200,"\n",""),math.random(171,175),Game.NPCNames.F[39])
		return
	end	
	local vStr = Game.GlobalTxt[528]
	local v = Map.Chests[vCID].Items[1]
	if v and v.Number > 0 then		
		vx = vGetRNDBonus2(Game.ItemsTxt[v.Number].EquipStat + 1)
		if (vx > 0) then
			Map.Chests[vCID].Items[1].Bonus2 = vx		
			Party.Gold = Party.Gold - 1200
			evt.PlaySound(133)
			vStr = Game.GlobalTxt[569]
			mapvars.vOpenChest11i[6] = mapvars.vOpenChest11i[6] - 1
			mapvars.vOpenChest11i[5] = Game.Month + Game.Year
		end
	end	
	evt.OpenChest(vCID)
	Game.ShowStatusText(vStr.."("..tostring(     mapvars.vOpenChest11i[6])..")")
end
evt.hint[9616] = evt.str[2]
Game.MapEvtLines:RemoveEvent(9616) --Chests Near the Door 
evt.map[9616] = function()
	local vCID, vx = 4, 0
	if (mapvars.vOpenChest11i[2] == Game.Month + Game.Year) and (mapvars.vOpenChest11i[3] <= 0) then
		evt.OpenChest(vCID)
		Game.ShowStatusText(vlastx[3])		
		return
	end
	if mapvars.vOpenChest11i[1] == 0 then
		mapvars.vOpenChest11i[1] = 1
		mapvars.vOpenChest11i[3] = 3
		vMyMessage(string.format(vlastx[1],1200,"\n",vlastx[2]),math.random(150,155),Game.NPCNames.F[29])
		return
	end	
	local vStr = Game.GlobalTxt[528]	
	local v = Map.Chests[vCID].Items[1]
	if v and v.Number > 0 then			
		vx = vGetRNDBonus(Game.ItemsTxt[v.Number].EquipStat + 1)
		if (vx > 0) then
			Map.Chests[vCID].Items[1].Bonus2 = 0
			Map.Chests[vCID].Items[1].Bonus = vx
			Map.Chests[vCID].Items[1].BonusStrength = math.random(10,25)
			Party.Gold = Party.Gold - 1200
			evt.PlaySound(133)
			vStr = Game.GlobalTxt[569]
			mapvars.vOpenChest11i[3] = mapvars.vOpenChest11i[3] - 1
			mapvars.vOpenChest11i[2] = Game.Month + Game.Year
		end	
	end		
	evt.OpenChest(vCID)
	Game.ShowStatusText(vStr.."("..tostring(mapvars.vOpenChest11i[3])..")")
end
function events.EnterNPC(NPCid)
	if NPCid == VINPC + 32 then
		if Party.X > 1200 then
			Game.NPC[NPCid].Pic = 988
			evt.SetNPCGreeting(NPCid, VIGT + 34)
			evt.SetDoorState{Id = 3, State = 1}
			evt.SetDoorState{Id = 4, State = 0}	
		elseif Party.X < -1000 then
			Game.NPC[NPCid].Pic = 449
			evt.SetNPCGreeting(NPCid, VIGT + 35)
			evt.SetDoorState{Id = 4, State = 1}	
			evt.SetDoorState{Id = 1, State = 0}	
		else
			Game.NPC[NPCid].Pic = 986
			evt.SetNPCGreeting(NPCid, VIGT + 36)
		end	
	elseif NPCid == VINPC + 44 then
		evt.SetDoorState{Id = 1, State = 1}	
		evt.SetDoorState{Id = 3, State = 1}
		evt.SetDoorState{Id = 4, State = 1}			
	end
end
function events.CanCastTownPortal(t)
	TownPortalControls.GenDimDoor()
	TownPortalControls.SwitchTo(4)
end
function events.PickCorpse(t)
	t.Allow = false
end		