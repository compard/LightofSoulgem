-----Paun-1
local A, B, C, D, E, F = 0, 1, 2, 3, 4, 5 
local MF, MM = Merge.Functions, Merge.ModSettings
local Q = vars.Quests
local VIGT, VITP, VITX, VINPC, VHJ, VBEGINHOUR, vSDay = 334, 1800, 2858, 1227, 0, 3, 1
local vMonsterList = {105,129,132,507,530,531,486,500,300,222} ---EfR, fireCow, firebird, firedragon, fireEle, EYE 486,DemonFly 500,300SNAKE,222 WALK DEMON
local vLocDamage = {{-15000,20000},{14175,-19660}}

local function vSumMonster(t)
	if t <= 0 then
		return
	end	
	local vSumCNT, V96CNT = math.max((mapvars.vDifficulty05 - 1) * 5,t), 0
	V96CNT = vCheckandMoveMonsters(96,1, 1000)
	if mapvars.v96SumFlag05 and (V96CNT > 0) then		
		return
	end
	vCreateMonster(vMonsterList,{},{},vSumCNT - V96CNT,96,mapvars.vDifficulty05,1000)
	evt.SetMonGroupBit(96, const.MonsterBits.Hostile, true)
	mapvars.v96SumFlag05 = true
end
local function vVisitBigSkeleton(t)	
	local vGold,vMsg = 2000,11
	if t == 507 then
		vGold = 1000
		vMsg = 16		
	elseif t == 506 then		
		vGold = 5000
		vMsg = 15
	elseif t <= 505 then		
		vGold = 2000
		vMsg = 11
	end		
	if (not CheckMonstersKilled{Group = 96}) or (not mapvars.v96SumFlag05) then
		vSumMonster(2 + mapvars.vDifficulty05)
		Message(evt.str[14])
		return
	end
	if t <= 505 then
		vars.Save4Mages = vars.Save4Mages + 1
	elseif t == 506 then
		vars.SavePrincess = 1
	elseif t == 507 then
		Party.QBits[1790] = true
	end
	Party.Gold = Party.Gold + vGold + (mapvars.vDifficulty05 - 1) * 1000
	evt.PlaySound(133)
	if vMsg == 11 then
		vMyMessage(string.format(evt.str[vMsg],t-501),838,Game.NPCNames.F[math.random(100,200)])
	else
		Message(evt.str[vMsg])
	end
	evt.SetSprite{SpriteId = t, Visible = false}
	mapvars.v96SumFlag05 = false	
	mapvars.vBigSkeletonVisible05[t - 501] = false	
	vMyAllAddResBonus(6)
end
local function vVisitLittleSkeleton(t)	
	if Q.SaveZhiZhiMembers ~= "Given" then
		return
	end
	if (not CheckMonstersKilled{Group = 96}) or (not mapvars.v96SumFlag05) then
		vSumMonster(math.floor(mapvars.vSaveNumL05/5))
		if (mapvars.vSaveNumL05 > 8) then
			Message(evt.str[14])
			return
		end	
	end
	mapvars.vSaveNumL05 = mapvars.vSaveNumL05 + 1	
	mapvars.vEndTime05 = mapvars.vEndTime05 + 1 * const.Hour
	Party.Gold = Party.Gold + 2000 + (mapvars.vDifficulty05 - 1) * 1000
	evt.PlaySound(133)
 	vMyMessage(string.format(evt.str[12],t-509),1009,Game.NPCNames.M[math.random(200,300)])
	evt.SetSprite{SpriteId = t, Visible = false}
	mapvars.v96SumFlag05 = false
	mapvars.vLittleSkeletonVisible05[t - 509] = false
	mapvars.vLittleSListStr05 = vMyTrim(string.gsub(","..mapvars.vLittleSListStr05..",",","..tostring(t - 509)..",", ","),",")
	local vAddValue=math.random(2,4)	
	vMyAllAddResBonus(vAddValue)
end
local function vCheckPartyStatus05()
	local VHI, VLD = math.random(1,10), 0
	if Game.Time > mapvars.vEndTime05 then
		vMyMessage(evt.str[8])
		evt.All.Set{"Dead", 1}	
		return
	end
	if not mapvars.vTalkWithCKS05 then
		vSpeaktoOutDoorNPC(5)
		mapvars.vTalkWithCKS05 = true
	elseif mapvars.vDifficulty05 == 0 then
		mapvars.vDifficulty05 = 1
	end	
	Game.ShowStatusText(string.format(evt.str[9],math.ceil((mapvars.vEndTime05 - Game.Time) / const.Minute)).."(c"..tostring(mapvars.vSaveNumL05)..", t"..tostring(vars.Save4Mages)..")"..tostring(mapvars.vSeeBlackHole05))
	if vCheckDistance(vLocDamage[1][1],vLocDamage[1][2],0,5000) then
		VLD = 1
		mapvars.vSeeBlackHole05 = 1
	elseif vCheckDistance(vLocDamage[2][1],vLocDamage[2][2],0,5000) then
		VLD = 2
	end	
	if VLD > 0 then
		evt.DamagePlayer{Player = "All", DamageType = const.Damage.Energy, Damage = math.random(20,100)}		
		Game.ShowStatusText(evt.str[7])
		evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.LeaveDungeon}
		CastSpellDirect(80,10,10)
		VHJ = VHJ + 1
		if (VHI > 4) and (VHJ > 3) then
			vMyMessage(evt.str[6])
			evt.All.Set{"Dead", 1}
			return	
		end		
	elseif VHI > 6 then
		evt.DamagePlayer{Player = "All", DamageType = const.Damage.Energy, Damage = math.random(10,20)}
		Party.SpellBuffs[const.PartyBuff.Invisibility].ExpireTime = 0
	elseif VHI > 3 then
		evt.DamagePlayer{Player = "All", DamageType = const.Damage.Fire, Damage = math.random(10,20)}
		Party.Flying = false
	end	
end
function events.AfterLoadMap(t)
	mapvars.vDifficulty05 = mapvars.vDifficulty05 or 0
	mapvars.vSeeBlackHole05 = mapvars.vSeeBlackHole05 or 0
	mapvars.vTalkWithCKS05 = mapvars.vTalkWithCKS05 or false
	mapvars.vZhiZhiTalkend05 = mapvars.vZhiZhiTalkend05 or false
	mapvars.vSaveNumL05 = mapvars.vSaveNumL05 or 0
	mapvars.v96SumFlag05 = mapvars.v96SumFlag05 or false
	mapvars.vLittleSListStr05 = mapvars.vLittleSListStr05 or "1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20"
	if Q.RepairQiQiCruiser == "Given" then
		mapvars.vEndTime05 = Game.Time + 12 * const.Day
	else
		mapvars.vEndTime05 = Game.Time + VBEGINHOUR * const.Hour
	end	
	mapvars.vBigSkeletonVisible05 = mapvars.vBigSkeletonVisible05 or {true,true,true,true,true,true,true}
	mapvars.vLittleSkeletonVisible05 = mapvars.vLittleSkeletonVisible05 or {true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true}	
	if Map.Refilled then
		mapvars.vLittleSListStr05 = Map.Refilled.vLittleSListStr05 or "1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20"
		mapvars.vDifficulty05 = (Map.Refilled.vDifficulty05 or 0)
		mapvars.vSeeBlackHole05 = (Map.Refilled.vSeeBlackHole05 or 0) 
		mapvars.vTalkWithCKS05 = (Map.Refilled.vTalkWithCKS05 or false) 
		mapvars.vSaveNumL05 = (Map.Refilled.vSaveNumL05 or 0) 
		mapvars.vZhiZhiTalkend05 = (Map.Refilled.vZhiZhiTalkend05 or false) 
		mapvars.v96SumFlag05 = (Map.Refilled.v96SumFlag05 or false)
		if Q.RepairQiQiCruiser == "Given" then
			mapvars.vEndTime05 = Game.Time + 12 * const.Day
		else
			mapvars.vEndTime05 = Game.Time + VBEGINHOUR * const.Hour 
		end		
		mapvars.vBigSkeletonVisible05 = (Map.Refilled.vBigSkeletonVisible05 or {true,true,true,true,true,true,true}) 
		mapvars.vLittleSkeletonVisible05 = (Map.Refilled.vLittleSkeletonVisible05 or {true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true})
	end	
	evt.SetNPCGreeting{VINPC + 58, VIGT + 1} 		
	Game.HostileTxt[219][0] = 0
	Game.HostileTxt[0][219] = 0
	
	if Q.RepairQiQiCruiser == "Done" then
		evt.hint[9509] = evt.str[17]
		evt.SetSprite{SpriteId = 509 , Name = "ped06"}
	else	
		evt.hint[9509] = evt.str[4]
	end
	
	for VI = 1, 7 do
		evt.SetSprite{SpriteId = 501 + VI, Visible = mapvars.vBigSkeletonVisible05[VI]}
	end
	for VI = 1, 20 do
		evt.SetSprite{SpriteId = 509 + VI, Visible = mapvars.vLittleSkeletonVisible05[VI]}
	end	
	Timer(vCheckPartyStatus05, 2*const.Minute)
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
function events.CanCastTownPortal(t)
	t.CanCast = false
end
function events.CanCastLloyd(t)
	t.Result = false
end
function events.SetOutdoorLight(t)
	t.Hour = mapvars.Hour or 19
	t.Minute = mapvars.Minute or 12
end

local function InitDaylight()
	mapvars.Hour = 19
	mapvars.Minute = 12
end
Game.MapEvtLines:RemoveEvent(9501) --star 
evt.hint[9501] = evt.str[1] 
evt.map[9501] = function()	
 	Game.ShowStatusText(evt.str[7])	
end	
evt.map[9509] = function()	
	if (Q.RepairQiQiCruiser == "Given") and (vars.vRepairQiQiFinished == 0) then
		vSDay = 5
		vSpeaktoOutDoorNPC(9)
		return
	end
	evt.MoveToMap{X = -16973, Y = 17542, Icon = 8, Name="tk04.odm"}		
end
function events.LeaveMap()
	RemoveTimer(vCheckPartyStatus05)
	Game.Time = Game.Time + vSDay * const.Day
end
--Little
for i = 0,19 do
	evt.hint[9510 + i] = evt.str[2] 
	evt.map[9510 + i] = function()	
		vVisitLittleSkeleton(510 + i)		
	end
end
--Big
for i = 0,5 do
	evt.hint[9502 + i] = evt.str[2] 
	evt.map[9502 + i] = function()
		vVisitBigSkeleton(502 + i)
	end
end
evt.hint[9530] = evt.str[3] 
evt.map[9530] = function()	
 	evt.ForPlayer("All")
	evt.Set("MainCondition", 0)
	evt.Add("HasFullHP", 0)
	evt.Add("HasFullSP", 0)
	VHJ = 0
	if Q.SaveZhiZhiMembers == "Given" then
		vMyMessage(string.format(evt.str[19],mapvars.vLittleSListStr05))
	end
end	
evt.hint[9531] = evt.str[13]
evt.map[9532] = function()	
 	evt.SpeakNPC(VINPC + 58)
end	
evt.hint[9533] = evt.str[17]  
evt.map[9533] = function()	
 	vMyMessage(evt.str[18])
end	

