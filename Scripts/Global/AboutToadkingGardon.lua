local A, B, C, D, E, F = 0, 1, 2, 3, 4, 5
local Q = vars.Quests
local VIGT, VITP, VITX, VINPC, VHI, vMaxCUXItemSkills, vFinishedCard = 334, 1800, 2858, 1227, 0, 3, 0
local MF, MM = Merge.Functions, Merge.ModSettings
local vGoTK07flag = 0
local vTmpStr = ""

vars.vFairyGettheMsg = vars.vFairyGettheMsg or 0
vars.vMM678FlowerSaved = vars.vMM678FlowerSaved or 0
vars.vGettheBookName = vars.vGettheBookName or 0 --0 default,-2 to 06i, 1 getthebook
vars.vMyCardItemOutd3 = vars.vMyCardItemOutd3 or {0,0,0}
vars.vFourAcesCards = vars.vFourAcesCards or {0,0,0,0,0,0}
vars.vGetComeFrom = vars.vGetComeFrom or 18
vars.vfinishedtalkwithlord = vars.vfinishedtalkwithlord or 0
vars.TTGovernorLife = vars.TTGovernorLife or 1
vars.vGot3RealWeaponsInfo = vars.vGot3RealWeaponsInfo or 0
vars.vGetRealDarkSorrow = vars.vGetRealDarkSorrow or 0
vars.vSeeTTMilitaryParade = vars.vSeeTTMilitaryParade or 0
vars.vGameInfo = vars.vGameInfo or {0,0,0,0,0,0,0,0,0} 
vars.SavePrincess = vars.SavePrincess or 0
vars.vCanUsePassporttoCave = vars.vCanUsePassporttoCave or 0
vars.Save4Mages = vars.Save4Mages or 0
vars.vTalkwithProphet = vars.vTalkwithProphet or 0
vars.vReagentRedoneRule = vars.vReagentRedoneRule or false
vars.vSeeWifeofGray = vars.vSeeWifeofGray or false
vars.vRepairQiQiFinished = vars.vRepairQiQiFinished or 0
vars.vBlessofJerry = vars.vBlessofJerry or 0
vars.vDeadCNTintk08i = vars.vDeadCNTintk08i or -1
vars.vMemoryProcess = vars.vMemoryProcess or 0
vars.vItem983SkillStr = vars.vItem983SkillStr or "-1"
vars.vItem983SkillList = vars.vItem983SkillList or {}
vars.vItem983SkillDesc = vars.vItem983SkillDesc or {}
vars.vItem984SkillStr = vars.vItem984SkillStr or "2"
vars.vItem984SkillList = vars.vItem984SkillList or {}
vars.vItem984SkillDesc = vars.vItem984SkillDesc or {}
vars.vItem985SkillStr = vars.vItem985SkillStr or "4"
vars.vItem985SkillList = vars.vItem985SkillList or {}
vars.vItem985SkillDesc = vars.vItem985SkillDesc or {}
vars.vItem986SkillStr = vars.vItem986SkillStr or "19"
vars.vItem986SkillList = vars.vItem986SkillList or {}
vars.vItem986SkillDesc = vars.vItem986SkillDesc or {}
vars.vSoulBindingBonus = vars.vSoulBindingBonus or {[const.Skills.Unarmed] = 5 ,
								[const.Skills.Dodging] = 5 ,
								[const.Skills.Staff] = 5 }

vars.vSoulBindingBonusValue = vars.vSoulBindingBonusValue or 5
vars.GivePageofBookFlag = vars.GivePageofBookFlag or 0
vars.vResetArtifactTime = vars.vResetArtifactTime or (Game.Time - 100 * const.Day)
vars.ProtectionArrayatTK07 = vars.ProtectionArrayatTK07 or 0 --0 HY'Quest nil,1,given,2,done
vars.vCivilLeftTK04 = vars.vCivilLeftTK04 or 0
vars.vGivetheWaytoGames10i = vars.vGivetheWaytoGames10i or 0
local vCodeStringtk10i = {"showmetheweapon","biguncle","whoisyouruncle","givemeweapon","uuddlrlrbaba","111s9d33"}
local vCodeWStringtk10i = "\n".."CD1: showmetheweapon".."\n".."CD2: biguncle".."\n".."CD3: whoisyouruncle".."\n".."CD4: givemeweapon".."\n".."CD5: uuddlrlrbaba".."\n".."CD6: 111s9d33".."\n"
vars.vCurrentIDtk10i = vars.vCurrentIDtk10i or 0
vars.vAllIDsofCDtk10i = vars.vAllIDsofCDtk10i or {0,0,0,0}
vars.vGetCDsStatus10i = vars.vGetCDsStatus10i or {0,0,0,0}
vars.vGodLevelItemsGets = vars.vGodLevelItemsGets or {{984,0},{985,0},{1355,-1}} ---Saida,SaliSa,Soulbinding,FireGodSword [0=don't get, 1 get it(1355 default,-1 no news after news would be 0)]
if #vars.vGodLevelItemsGets ~= 3 then
	vars.vGodLevelItemsGets = {{984,0},{985,0},{1355,-1}}
end
local vMutk10i = {52}
vars.vUseItem982CNT = vars.vUseItem982CNT or 5
vars.vUseItem975CNT = vars.vUseItem975CNT or 10
vars.vFindSparkinTKG08 = vars.vFindSparkinTKG08 or 0
vars.vConfirmSparkbyBD = vars.vConfirmSparkbyBD or 0
vars.vTalkwithSparkinTK01 = vars.vTalkwithSparkinTK01 or 0
vars.vTalkwithXiaoFang06 = vars.vTalkwithXiaoFang06 or 0
vars.vALJEMemoryProcess = vars.vALJEMemoryProcess or 0
vars.vPassedGammaLevel = vars.vPassedGammaLevel or 0
vars.vGammaQuestInfo = vars.vGammaQuestInfo or {0,0,0,0,0,0,0,0,0,0,0} --calc24,bigorsmall,SeeFightCNT,SoloCNT,AnswerL1,AnswerL2,AnswerL3,AnswerL4,AnswerL5,AnswerL6,
vars.vGammaQuestionDesc = vars.vGammaQuestionDesc or {"111","A111","222","A222","333","A333","444","A444","555","A555"}
vars.vTK06iOutLocation = vars.vTK06iOutLocation or {[0]={X = -17693, Y = 17880,Name = "tk01.odm"}, [1]={X = 10777, Y = 12208,Name = "tk01.odm"}}
vars.vGive638toParty = vars.vGive638toParty or 0
vars.vLostItemID = vars.vLostItemID or {{0,10000},{0,50000},{0,10000},{0,20000},{0,20000},{0,20000},{0,20000},{0,20000},{0,20000},{0,20000},{0,120000},{0,-300000},{980,150000},{0,80000},{0,80000}} --[1]=1 get it can ask seer for it,0 not yet, -1 have buy it
if (math.abs(vars.vLostItemID[1][1]) > 100) or (#vars.vLostItemID < 15) then 
	vars.vLostItemID = {{0,10000},{0,50000},{0,10000},{0,20000},{0,20000},{0,20000},{0,20000},{0,20000},{0,20000},{0,20000},{0,120000},{0,-300000},{0,150000},{0,80000},{0,80000}} --[1]=1 getit,0 not yet, -1 buy it
end
vars.vSaveWalliOK = vars.vSaveWalliOK or 0
vars.vGammaL1Answer = vars.vGammaL1Answer or 0
vars.FirstIntoKubuntu = vars.FirstIntoKubuntu or 0
vars.vKubuntuWinCard = vars.vKubuntuWinCard or {[208]=false,[210]=false,[211]=false,[220]=false} 
vars.vRemainDay = vars.vRemainDay or {{15,0},{15,Game.Time+const.Day},{30,Game.Time-const.Day},{10,Game.Time-const.Day},{-1,0},{7,Game.Time+const.Day},{7,Game.Time-8*const.Day},{7,Game.Time-8*const.Day}} ----1.Made Cruisers Days, 2.Rebuild Sulfur Gate,3.Dragon Ryan Refill, 4.Dragon5Clone, 5.Rent,6.Save Flower,7.Forget Skills,8.Nouse
if #vars.vRemainDay < 8 then
	vars.vRemainDay = {{15,Game.Time-16*const.Day},{15,Game.Time-16*const.Day},{30,Game.Time-31*const.Day},{10,Game.Time-11*const.Day},{-1,0},{7,Game.Time+const.Day},{7,Game.Time-8*const.Day},{7,Game.Time-8*const.Day}}
end	
vars.vPartyBackup1, vars.vPartyBackup2 = vars.vPartyBackup1 or {}, vars.vPartyBackup2 or {}

function vMonsterWithItems(vMID,vIt,vX,vY,vZ)
	if (Map.Monsters[vMID].Item == vIt) then
		if Map.Monsters[vMID].HP <=0 then
			Map.Monsters[vMID].AIState = const.AIState.Dead
		else
			Map.Monsters[vMID].AIState = const.AIState.Active
		end	
		Map.Monsters[vMID].X, Map.Monsters[vMID].Y, Map.Monsters[vMID].Z = vX or Map.Monsters[vMID].X, vY or Map.Monsters[vMID].Y, vZ or Map.Monsters[vMID].Z		
		Game.ShowStatusText(Game.NPCText[VITX + 5])
	end
end
function vPartyBackupandRestore(t) --0 backup, 1 restore	
	if t == 0 then
		vars.vPartyBackup1,vars.vPartyBackup2 = {},{}
		table.insert(vars.vPartyBackup1, Party.Gold)
		table.insert(vars.vPartyBackup1, Party.Food)
		table.insert(vars.vPartyBackup1, Party.Deaths)
		table.insert(vars.vPartyBackup1, Party.Count)
		table.insert(vars.vPartyBackup1, Party.Direction)
		table.insert(vars.vPartyBackup1, Party.LookAngle)
		for i = 0, Party.Count -1 do
			table.insert(vars.vPartyBackup1,Party.PlayersIndexes[i])
			local pl = Party.PlayersArray[Party.PlayersIndexes[i]]
			vars.vPartyBackup2[i + 1] = mem.string(pl, pl['?size'], true)
		end
	else
		local vPCNT,vPI = 0, 0
		if #vars.vPartyBackup1 == 0 or #vars.vPartyBackup2 == 0 then
			return
		end
		Party.Gold = vars.vPartyBackup1[1]
		Party.Food = vars.vPartyBackup1[2]
		Party.Deaths = vars.vPartyBackup1[3]
		vPCNT = vars.vPartyBackup1[4]
		Party.Direction = vars.vPartyBackup1[5]
		Party.LookAngle = vars.vPartyBackup1[6]
		for i = 0, math.min(vPCNT - 1,#vars.vPartyBackup2) do
			vPI = vars.vPartyBackup1[7 + i]
			local pl = Party.PlayersArray[vPI]
			mem.copy(pl, vars.vPartyBackup2[i + 1])
		end
	end	
end
function vCheckRemainDays(t)
	return vars.vRemainDay[t][1] - math.floor((Game.Time - vars.vRemainDay[t][2])/const.Day) 
end
function vMyTrim(vStr, vChar)
    vStr = vStr:gsub("^" .. vChar .. "*(.-)" .. vChar .. "*$", "%1")
    return vStr
end
function vMySetAdd(vSet,vElem)
	vSet[vElem] = true
end
function vMySetRemove(vSet,vElem)
	vSet[vElem] = nil
end
function vMySetIn(vSet,vElem)
	return vSet[vElem] == true
end
function vMyUnion(set1, set2)
    local vResult = {}
    for k in pairs(set1) do vResult[k] = true end
    for k in pairs(set2) do vResult[k] = true end
    return vResult
end
function vMyMerge2Table(t1,t2)
	for i=1,#t2 do
		table.insert(t1,t2[i])
	end
	return t1	
end
function vMySplit(vStr, VDeli)
	vStr = vStr or ""
	if VDeli == nil then
		VDeli ={","}
	end
	local vLastArray = {}
	for vSub in string.gmatch(vStr,"([^"..table.concat(VDeli).."]+)") do
		table.insert(vLastArray, vSub)
	end
	return vLastArray
end
local vWeightValue = {2,3,5,4,4,3,1}
vars.vMyNewNames = vMySplit(Game.NPCText[VITX + 370] ,{","}) or {}
vars.vTK01iStrings = vMySplit(Game.NPCText[VITX + 159] ,{"#"}) or {}
vars.vMyGlobalTxt = vMySplit(Game.NPCText[VITX + 369],{","})
vars.vMyXiaoBaoInfo = vMySplit(Game.NPCText[VITX + 472],{"#"}) or {}
vars.vMyQuestInfo =  vMySplit(Game.NPCText[VITX + 518].."#"..Game.NPCText[VITX + 535],{"#"}) or {}
vars.vEngChests = vars.vEngChests or {0,0,0,0}
local vRecTxt = vMySplit(Game.NPCText[VITX + 528],{"#"}) or {}
local vFlowerTxt = vMySplit(Game.NPCText[VITX + 538],{"#"}) or {}

if (Merge.vWeakMM8NPC ==1) then
	local vWeakList = {{30,6},{35,3},{15,7},{16,8},{33,1},{9,1}}
	local vt1,vt2
	for i=1,#vWeakList do
		vt1 = vWeakList[i][1]
		vt2 = vWeakList[i][2]		
		for j,v in Party.PlayersArray[vt1].Skills do
			if Party.PlayersArray[vt1].Skills[j] > 0 then
				Party.PlayersArray[vt1].Skills[j] = JoinSkill(1, 1)
			end
		end
		Party.PlayersArray[vt1].LevelBase = Party.PlayersArray[vt2].LevelBase
		Party.PlayersArray[vt1].Experience = Party.PlayersArray[vt2].Experience					
	end
	Merge.vWeakMM8NPC = -100
end
function vCheckDistance(vx,vy,vz,vd)
	if vz == 0 then
		return (math.sqrt((vx-Party.X)^2 + (vy-Party.Y)^2) < vd)
	else
		return (math.sqrt((vx-Party.X)^2 + (vy-Party.Y)^2 + (vz-Party.Z)^2) < vd)
	end	
end
function vTKSyncNPCData()
	vars.vOldVersion = vars.vOldVersion or Merge.TKVersion
	for i = VINPC,1286 do
		MF.NPCRestore(i)
	end
	--fix 49
	local pl = Party.PlayersArray[49]
	pl.SP = 1000
	pl.HP = 100
	pl.DevineInterventionCasts = 0
	pl.ArmageddonCasts = 0
	pl.AgeBonus = 0
	for i in pl.Conditions do
		pl.Conditions[i] = 0
	end	
end
vTKSyncNPCData()	

function vDamageParty(t)
	local viType
	local vDLevel={{8,0.2},{12,0.4},{18,0.6},{26,0.8}}
	t = t or math.random(1,4)
	if t < 1 then t = 1 end
	if t > 4 then t = 4 end
	evt.PlaySound{12050}
	CastSpellDirect(80,10,10)
	vAgeB = math.random(5,vDLevel[t][1])	
	evt.FaceAnimation{Game.CurrentPlayer, const.FaceAnimation.LeaveDungeon}
	for i,v in Party do
		local vC = math.random(0,t*4)
		v.HP = math.max(v.HP - math.floor(v:GetFullHP() * vDLevel[t][2]),0)
		v.SP = 0
		v.Conditions[vC] = 1000
		v.AgeBonus = math.min(v.AgeBonus + vAgeB, 80)
		for j,vx in v.Items do
			viType = Game.ItemsTxt[vx.Number].EquipStat + 1
			if (j < 30) and (viType <= 10) and (vAgeB > 8) then
				vx.Broken = true
			end	
		end
	end
	evt.DamagePlayer{Player = "All", DamageType = const.Damage.Energy, Damage = 10}		
	Party.SpellBuffs[const.PartyBuff.Invisibility].ExpireTime = 0	
end
function vMyNotGetGodLevelList()
	local vStr, vStr1 = vars.vMyGlobalTxt[6]..' : 1.'..Game.ItemsTxt[1390].Name..", 2."..Game.GlobalTxt[97].." "..tostring(30000+(vars.vGammaQuestInfo[4]-1)*6000)..".\n", ""
	local j = 0
	local js,js2 = {},{}
	for i = 1, #vars.vGodLevelItemsGets do
		if vars.vGodLevelItemsGets[i][2] == 0 then
			j = j + 1
			vStr1 = vStr1..tostring(j).."."..Game.ItemsTxt[vars.vGodLevelItemsGets[i][1]].Name..", "
			table.insert(js,vars.vGodLevelItemsGets[i][1])
		end
	end
	vStr = vStr..vars.vMyGlobalTxt[7].." : "..vStr1..tostring(j+1).."."..Game.ItemsTxt[1390].Name..", "..tostring(j+2).."."..tostring(math.floor(vars.vGammaQuestInfo[4]/2)+1).."*("..Game.ItemsTxt[1369].Name..", "..Game.ItemsTxt[1370].Name..", "..Game.ItemsTxt[1371].Name..")"..".\n"..vars.vMyGlobalTxt[8].." : "..vStr1..tostring(j+1).."."..Game.ItemsTxt[1390].Name..", "..tostring(j+2).."."..tostring(math.floor(vars.vGammaQuestInfo[4]/5)+1).."*"..Game.ItemsTxt[987].Name.."."
	vMyMerge2Table(js2,js)	
	return vStr, j, {1390},vMyMerge2Table(js, {1390,1369}), vMyMerge2Table(js2, {1390,987}) 
end
function vMyChekandSubGolds(vGold)
	vGold = vGold or 0
	if Party.Gold < vGold then
		Message(Game.NPCText[125].."( "..tostring(vGold)..")")
		return "E1"	
	elseif vGold > 0 then		
		Party.Gold = Party.Gold - vGold
		evt.PlaySound(133)		
	end	
	return ""
end
function vMyQuestion(vQStr,vAnswer,vGold)
	local Answer = Question(vQStr)
	Answer = string.gsub(Answer or "", " ", "") or ""
	vAnswer = string.gsub(vAnswer or "", " ", "") or ""
	if vAnswer == "" then
		return Answer,vAnswer
	end
	if string.find(","..string.lower(vAnswer)..",",","..string.lower(Answer)..",") then	
		if vGold > 0 then
			local vRes = vMyChekandSubGolds(vGold)
			if vRes ~= ""	then
				return vRes,Answer
			end	
		end	
		return "",Answer
	else
		return "E2",Answer
	end	
end
function vGetRNDBonus(t)
	local vRNDB2List = {{6,10,22},{10,22},{6,10,22},{6,17,22,23,24},{6,10,17,23,24},{6,10,22,23,24},{6,10,17,22,23,24},{6,10,17,23,24},{6,10,17,23,24}}
	local vX 
	if t > 12 or t < 4 then
		return -1
	end
	vX = math.random(1,#vRNDB2List[t-3])
	return vRNDB2List[t-3][vX]
end
function vGetRNDBonus2(t)
	local vRNDB2List = {{2,6,9,12,15,16,25,41,43,46,51},{2,6,9,12,15,16,25,41,43,46,51},{2,3,6,9,12,15,16,25,41,43,46,51},{2,20,23,25,43,44,50,51}, 
		{2,20,23,25,43,44,50,51},{2,20,23,25,43,44,50,51},{2,20,23,25,43,44,47,51},{2,20,23,25,43,44,47,51}, 
		{2,25,43,44,47,51},{2,25,43,44,47,51},{2,20,23,25,26,27,28,29,30,31,32,33,34,43,44,47,51},{2,20,23,25,26,27,28,29,30,31,32,33,34,43,44,47,51}} 
	local vX 
	if t > 12 or t < 1 then
		return -1
	end
	vX = math.random(1,#vRNDB2List[t])
	return vRNDB2List[t][vX]
end
function vMySpellCheck(t,vPID,vGold,vMas)
	vGold = vGold or 80000
	vMas = vMas or 4
	vPID = vPID or Game.CurrentPlayer
	local vTarget = Party.PlayersArray[Party.PlayersIndexes[vPID]]
	local sk, mas = SplitSkill(vTarget.Skills[12 + t])
	mas = math.min(vMas,mas)
	local vmasb = {4,7,10,11}
	t = t or 0
	if mas > 4 then		
		mas = 4
	elseif mas < 1 then
		Message(string.format(Game.GlobalTxt[67],vTarget.Name))
		return
	end	
	if vMyChekandSubGolds(vGold) ~= "" then
		return false
	end
	for i = 1 + ( t * 11), 11 + (t * 11) do		
		if  (i - 1 - ( t * 11)) < vmasb[mas] then
			vTarget.Spells[i] = true
		end
	end
	evt[vPID].Add{"HP", Value = 0}
	Message(Game.GlobalTxt[569])
	return true
end	
function vInitGammaQuestion()
	local vRDesc = Game.NPCText[VITX + 458]
	local vlast = vMySplit(vRDesc, {","})
	local vStr = ""
	local j
	for i = 1,#vlast do			
		if i % 4 == 0 then
			j = vars.vGammaQuestInfo[4 + math.floor(i / 4)]
			if  j == 0 then
				j = math.random(1,4)
				vars.vGammaQuestInfo[4 + math.floor(i / 4)] = j
			end	
			vStr = vStr.."4."..vlast[i]
			vars.vGammaQuestionDesc[math.floor(i / 4) * 2 - 1] = vStr
			vars.vGammaQuestionDesc[math.floor(i / 4) * 2] = vlast[(math.floor(i / 4) - 1) * 4 + j]
			vStr = ""
		else
			vStr = vStr..tostring(i % 4).."."..vlast[i]..","
		end				
	end
end
vInitGammaQuestion()	
if #vars.vMyNewNames < 20 then
	VHI = #vars.vMyNewNames
	while VHI < 20 do
		table.insert(vars.vMyNewNames, Game.NPCNames.M[200 + VHI])
		VHI = VHI + 1
	end	
end
function vPartyStronger(t)
	t = t or 1
	if t > 100 or t < 1 then
		t = 1
	end	
	for _, a in Party do
		a.SkillPoints = a.SkillPoints + t * 50
		for ir,vr in a.Resistances do
			if vr.Base < 60000 then
				vr.Base = vr.Base + t * 1000
			end
			vr.AgeBonus = 0
		end
		for ia = 0, 6 do
			a.Stats[ia].Base = a.Stats[ia].Base + t * 50
		end
		for iv in a.Conditions do
			a.Conditions[iv] = 0
		end
		a.HP = a:GetFullHP()
		a.SP = a:GetFullSP()	
		evt.All.Add{"HP" , Value = 0}
	end	
end
function vSyncSimpleDescInfo()
	local vStr1,vStr2
	vStr1 = string.sub( Game.ItemsTxt[1355].Notes,1,string.find(Game.ItemsTxt[1355].Notes, "{"))
	vStr2 = string.sub( Game.ItemsTxt[1355].Notes, string.find(Game.ItemsTxt[1355].Notes, "}"),1000)
	Game.ItemsTxt[1355].Notes = vStr1..Game.GlobalTxt[207].." +"..tostring(vars.vSoulBindingBonusValue)..vStr2
	vStr1 = string.sub( Game.ItemsTxt[982].Notes,1,string.find(Game.ItemsTxt[982].Notes, "{")).." "
	vStr2 = string.sub( Game.ItemsTxt[982].Notes, string.find(Game.ItemsTxt[982].Notes, "}"),1000)
	Game.ItemsTxt[982].Notes = vStr1..tostring(vars.vUseItem982CNT)..vStr2
	vStr1 = string.sub( Game.ItemsTxt[975].Notes,1,string.find(Game.ItemsTxt[975].Notes, "{")).." "
	vStr2 = string.sub( Game.ItemsTxt[975].Notes, string.find(Game.ItemsTxt[975].Notes, "}"),1000)	
	Game.ItemsTxt[975].Notes = vStr1..tostring(vars.vUseItem975CNT)..vStr2
end
vSyncSimpleDescInfo()
function vMyDone(t1,t2)
	t1 = t1 or 0
	t2 = t2 or 0
	local vRes = vMyNewItemsBonus() 
	if not vRes then
		evt.Add{"HP", Value = 0}
	end	
	if t1 > 0 then
		vars.vGameInfo[t1] = vars.vGameInfo[t1] + 1
	end	
	if t2 > 0 then
		vars.vGameInfo[t2] = vars.vGameInfo[t2] + 1
	end		
end
local function vCheckObeliskFinished(t)
	local vStrA, vStrB, vStr, VJ, k = Game.GlobalTxt[8]..":", "", {}, 0, 0
	local vMM7Maps, vMM8Maps ={63,64,65,66,67,99,100,68,69,70,71,72,73,98},{5,13,4,8,3,7,2,6,1}
	if t == nil or t == 6 then
		vStr, VJ = {}, 0
		for VI = 442,456 do
			if Party.AutonotesBits[VI] then
				VJ = VJ + 1
			else
				table.insert(vStr, "#"..tostring(VI - 441)..Game.MapStats[VI - 305].Name)
			end
		end
		if #vStr == 0 then
			vStrA = vStrA.."\n".."-MM6 "..vars.vMyGlobalTxt[17]..""..tostring(VJ)..", "..vars.vMyGlobalTxt[18].."(0)."
		else
			vStrB = table.concat(vStr,", ")
			vStrA = vStrA.."\n".."-MM6 "..vars.vMyGlobalTxt[17]..""..tostring(VJ)..", "..vars.vMyGlobalTxt[18]..": "..vStrB.."."
		end
	end
	if t == nil or t == 7 then
		vStr, VJ = {}, 0
		for VI = 309,322 do
			if Party.AutonotesBits[VI] then
				VJ = VJ + 1
			else
				k = vMM7Maps[VI - 308]
				table.insert(vStr, "#"..tostring(VI - 308)..Game.MapStats[k].Name)
			end
		end
		if #vStr == 0 then
			vStrA = vStrA.."\n".."-MM7 "..vars.vMyGlobalTxt[17]..""..tostring(VJ)..", "..vars.vMyGlobalTxt[18].."(0)."
		else
			vStrB = table.concat(vStr,", ")
			vStrA = vStrA.."\n".."-MM7 "..vars.vMyGlobalTxt[17]..""..tostring(VJ)..", "..vars.vMyGlobalTxt[18]..": "..vStrB.."."
		end
	end
	if t == nil or t == 8 then
		vStr, VJ = {}, 0
		for VI = 8,16 do
			if Party.AutonotesBits[VI] then
				VJ = VJ + 1
			else
				k = vMM8Maps[VI - 7]
				table.insert(vStr, "#"..tostring(VI - 7)..Game.MapStats[k].Name)
			end
		end
		if #vStr == 0 then
			vStrA = vStrA.."\n".."-MM8 "..vars.vMyGlobalTxt[17]..""..tostring(VJ)..", "..vars.vMyGlobalTxt[18].."(0)."
		else
			vStrB = table.concat(vStr,", ")
			vStrA = vStrA.."\n".."-MM8 "..vars.vMyGlobalTxt[17]..""..tostring(VJ)..", "..vars.vMyGlobalTxt[18]..": "..vStrB.."."
		end
	end
	return VJ, vStrA
end	
local function vCheckArcomageFinished(t)
	local vStrA, vStrB, vStr, VJ = Game.NPCTopic[580]..":", "", {}, 0
	if t == nil or t == 6 then
		vStr, VJ = {}, 0
		for VI = 697,717 do
			if Party.AutonotesBits[VI] then
				VJ = VJ + 1
			else
				local k = Game.HousesExtra[VI - 437].Map 
				table.insert(vStr, Game.MapStats[k].Name.."-"..Game.Houses[VI - 437].Name)
			end
		end
		if #vStr == 0 then
			vStrA = vStrA.."\n".."-MM6 "..string.format(vars.vMyGlobalTxt[14],VJ).."(0)."
		else
			vStrB = table.concat(vStr,", ")
			vStrA = vStrA.."\n".."-MM6 "..string.format(vars.vMyGlobalTxt[14],VJ)..": "..vStrB.."."
		end
	end
	if t == nil or t == 7 then
		vStr, VJ = {}, 0
		for VI = 662,674 do
			if Party.AutonotesBits[VI] then
				VJ = VJ + 1
			else
				local k = Game.HousesExtra[VI - 422].Map
				table.insert(vStr, Game.MapStats[k].Name.."-"..Game.Houses[VI - 422].Name)
			end
		end
		if #vStr == 0 then
			vStrA = vStrA.."\n".."-MM7 "..string.format(vars.vMyGlobalTxt[14],VJ).."(0)."
		else
			vStrB = table.concat(vStr,", ")
			vStrA = vStrA.."\n".."-MM7 "..string.format(vars.vMyGlobalTxt[14],VJ)..": "..vStrB.."."
		end
	end
	if t == nil or t == 8 then
		vStr, VJ = {}, 0
		for VI = 646,656 do
			if Party.AutonotesBits[VI] then
				VJ = VJ + 1
			else
				local k = Game.HousesExtra[VI - 418].Map
				table.insert(vStr, Game.MapStats[k].Name.."-"..Game.Houses[VI - 418].Name)
			end
		end
		if #vStr == 0 then
			vStrA = vStrA.."\n".."-MM8 "..string.format(vars.vMyGlobalTxt[14],VJ).."(0)."
		else
			vStrB = table.concat(vStr,", ")
			vStrA = vStrA.."\n".."-MM8 "..string.format(vars.vMyGlobalTxt[14],VJ)..": "..vStrB.."."
		end
	end
	if t == nil or t == 10 then
		vStr, VJ = {}, 0
		for k in pairs(vars.vKubuntuWinCard) do
			if vars.vKubuntuWinCard[k] then
				VJ = VJ + 1
			else
				table.insert(vStr, Game.MapStats[k].Name)
			end
		end
		if #vStr == 0 then
			vStrA = vStrA.."\n".."-"..Game.NPCTopic[VITP + 35].." "..string.format(vars.vMyGlobalTxt[14],VJ).."(0)."
		else
			vStrB = table.concat(vStr,", ")
			vStrA = vStrA.."\n".."-"..Game.NPCTopic[VITP + 35].." "..string.format(vars.vMyGlobalTxt[14],VJ)..": "..vStrB.."."
		end
	end
	return VJ, vStrA
end
local function vSyncCUXItemInfo(vItemNo,vStr,vBonus,vDefStr,vHaveDmg)
	local vStrR, vStr1 = "", ""
	vItemNo = vItemNo or 0
	vHaveDmg = vHaveDmg or 1
	if vItemNo == 0 then
		return "",{},{}
	end
	vBonus = vBonus or 15 + 10 * vars.vPassedGammaLevel
	vDefStr = vDefStr or "-1"
	if vStr == "" then
		vStr = vDefStr
	end
	vStrR1 = string.sub( Game.ItemsTxt[vItemNo].Notes,1,string.find(Game.ItemsTxt[vItemNo].Notes, "{"))
	if vHaveDmg == 1 then	
		vStrR1 = string.sub( Game.ItemsTxt[vItemNo].Notes,1,string.find(Game.ItemsTxt[vItemNo].Notes, "/"))..tostring(30 - vars.vPassedGammaLevel * 3)..Game.GlobalTxt[107].."; "
	else
		vStrR1 = string.sub( Game.ItemsTxt[vItemNo].Notes,1,string.find(Game.ItemsTxt[vItemNo].Notes, "{")).."; "
	end	
	t1 = {}
	t2 = {}		
	if (vStr == "-1") or (vStr == "") then
		vStrR1 = vStrR1.."+"..Game.GlobalTxt[205]..":"..Game.GlobalTxt[153].."}"
	else
		vStr = ","..vStr..","
		for i=0,Game.SkillNames.count - 1 do
			table.insert(t1,i) 
			if string.find(vStr,","..tostring(i)..",") then							
				t1[i] = vBonus
				table.insert(t2,Game.SkillNames[i]) 
			else
				t1[i] = 0
			end	
		end
		vStrR1 = vStrR1.."+"..tostring(vBonus).." "..table.concat(t2,",").." "..Game.GlobalTxt[205].."}"
	end
	Game.ItemsTxt[vItemNo].Notes = vStrR1
	vStrR = "{"..table.concat(t2,",").."}"
	return vStrR,t1,t2,vStr
end
vTmpStr,vars.vItem983SkillList,vars.vItem983SkillDesc,vars.vItem983SkillStr = vSyncCUXItemInfo(983,vars.vItem983SkillStr,15 + 10 * vars.vPassedGammaLevel,"-1")
vTmpStr,vars.vItem984SkillList,vars.vItem984SkillDesc,vars.vItem984SkillStr = vSyncCUXItemInfo(984,vars.vItem984SkillStr,15 + 10 * vars.vPassedGammaLevel,"2")
vTmpStr,vars.vItem985SkillList,vars.vItem985SkillDesc,vars.vItem985SkillStr = vSyncCUXItemInfo(985,vars.vItem985SkillStr,15 + 10 * vars.vPassedGammaLevel,"4")
vTmpStr,vars.vItem986SkillList,vars.vItem986SkillDesc,vars.vItem986SkillStr = vSyncCUXItemInfo(986,vars.vItem986SkillStr,15 + 10 * vars.vPassedGammaLevel,"19",0)

local function vSetupCUXItem(vItemNo,vCostItemNo,vCostGolds,vAnswer,vStrOld,vDefStr)
	if vAnswer == "" then
		return 0, vStrOld
	end
	local vStr = ""
	local i,j,k,l,voldflag = 0, 0, 0, 0, 0
	if vDefStr == "-1" or vDefStr == "" then
		vStr = vAnswer..",-100,"..vStrOld
	else
		vStr = vDefStr..","..vAnswer..",-100,"..vStrOld
	end	
	local vlast = vMySplit(vStr, {","})
	vStr = ""
	for i = 1,#vlast do
		j = tonumber(vlast[i]) or -1
		if j == -100 then
			voldflag = 1
		elseif voldflag == 0 then	
			if (j >= 0)and(j <= Game.SkillNames.count - 1) and (evt.All.Cmp("Inventory",vCostItemNo) or vCostItemNo == -1) and (k < vMaxCUXItemSkills) then
				if (not string.find(","..vStr..",",","..vlast[i]..",")) then
					k = k + 1
					vStr = vStr..","..vlast[i]
					if (not string.find(","..vStrOld..",",","..vlast[i]..",")) then
						if vCostItemNo > 0 then
							evt.Subtract("Inventory",vCostItemNo)
						end	
						l = l + 1
					end
				end	
			end
		else
			if (not string.find(","..vStr..",",","..vlast[i]..",")) and (k < vMaxCUXItemSkills) then
				k = k + 1
				vStr = vStr..","..vlast[i]			
			end
		end	
	end
	if (l > 0) and (vCostGolds > 0) then		
		Party.Gold = Party.Gold - vCostGolds
		evt.PlaySound(133)
		Game.Time = Game.Time + const.Day
	end
	return l,vStr
end

---OutDoorNPC List:1.TK01-DyingTree,2.TK01-FlowManager,3.TK01-J Compaq,4.TK03-BlackDragon,5.TK05-Cacus,6.Market-MagicStone,7.Market-RecycleSharpless,8.TK01-Forest,9.Winner,10+11.cacus in TK8i,12. TK07 Spark, 13.TT Mage-HY,14.Dragon1,15.Dragon2,16.Dragon3,17.ocean god,18.TT Mage-HY,19.ocean god,20.BlackDragon, 21.Waerdelama,22.SuolaSuo,23.7thTrading Market Women,24. 7th Trading MarketMan, 25.Girl in Picture 
---26.MM6,7,8 Flower, 27.Dragon Ryan, 28.Olin,29.Alpha, 30.Books,31.AZMDN,32.OddDragon,[removed FourCardOnwer],33.Mihai,34--Flower In Cave,35--BoneQueen,36--MM678 Crystal,37.Crystal tkg09 skill,38.Banyan Tree,39-40.Crystal tkg09 spell,41.YeFan,42:Book
local vNPCOutNameLists = {"-",Game.NPCNames.M[31],vars.vMyNewNames[1],vars.vMyNewNames[3],vars.vMyNewNames[4],Game.NPCNames.M[389],Game.NPCNames.M[399],vars.vMyNewNames[2],vars.vMyNewNames[5],vars.vMyNewNames[4],vars.vMyNewNames[4],vars.vMyNewNames[7],vars.vMyNewNames[8],vars.vMyNewNames[9],vars.vMyNewNames[10],vars.vMyNewNames[11],vars.vMyNewNames[12],vars.vMyNewNames[8],vars.vMyNewNames[12],vars.vMyNewNames[3],vars.vMyNewNames[15],vars.vMyNewNames[16],Game.NPCNames.F[11],Game.NPCNames.M[17],vars.vMyNewNames[63],
	Game.NPCNames.M[47],vars.vMyNewNames[53],vars.vMyNewNames[20],Game.NPCTopic[VITP + 146],"","","","",Game.NPCNames.F[123],vars.vMyNewNames[65],Game.NPCNames.M[234],"","","","",""}
local vNPCOutPicLists = {1138,1150,1146,1024,2932,1010,983,896,741,2932,2932,1028,838,1494,1027,1025,1137,838,1137,1024,2204,531,1011,1005,2942,
	1149,2945,1262,2201,1,995,2954,1032,1002,2953,1082,1559,2935,2935,953,2200}
local vNPCOutGreetLists = {VIGT,97,VIGT + 2,0,VIGT + 3,97,97,VIGT + 26,97,VIGT + 27,VIGT + 28,97,VIGT + 29,VIGT + 31,VIGT + 31,VIGT + 31, VIGT + 30,VIGT + 32,VIGT + 33,97,97,97,62,62,97,
	97,97,97,97, 0, 97, 97,97,97,VIGT + 49,97,VIGT + 7,VIGT + 7,97,97,VIGT + 7} 
----InHouseNPCList, 1st solt:
----41--49,Dragon9Sons, 50 WaerDelama tk06,51.Winner,52.Baer,53.SolaSo Clone,54.WaerDelama tk11i,55.Solaso tk06,56.Cynthia Luster,57.Iron Ball,58.TaiLin Li,59.TaiLong Li,60.Iron Cow,61.FTMS,62.M.Fanbasiteng,63:Ji,64.Youyu,65.WangFuGui,66.Lifugui
local vHousePicListsN = {252,252,270,298,252,253,385,385,252,297,294,252,252,252,270,385,385,251,270,270,12,299,252,299,299,299,270,445,261,294,261,251,252,385,294,294,252,270,270,252,
	255,255,443,443,443,443,443,255,255,255,255,108,255,444,443,12,12,252,252,12,12,12,252,252,252,252}
local vNPCNameListsN = {Game.GlobalTxt[744]..": "..vars.vMyNewNames[56],vars.vMyNewNames[21],vars.vMyNewNames[22],vars.vMyNewNames[23],Game.NPCNames.M[11],Game.NPCNames.M[46],Game.NPCNames.M[19],Game.NPCNames.M[20],vars.vMyNewNames[24],vars.vMyNewNames[25],Game.NPCNames.M[12],Game.NPCNames.F[16],Game.NPCNames.M[156],vars.vMyNewNames[6],vars.vMyNewNames[26],vars.vMyNewNames[27],vars.vMyNewNames[28],vars.vMyNewNames[29],Game.NPCNames.F[15],Game.NPCNames.M[15],vars.vMyNewNames[61],vars.vMyNewNames[30],Game.NPCNames.M[18],vars.vMyNewNames[31],vars.vMyNewNames[32],vars.vMyNewNames[33],Game.NPCNames.F[12],vars.vMyNewNames[34],vars.vMyNewNames[35],Game.NPCNames.M[14],vars.vMyNewNames[36],vars.vMyNewNames[37],Game.NPCNames.M[16],vars.vMyNewNames[38],Game.NPCNames.M[33],Game.NPCNames.M[13],vars.vMyNewNames[39],vars.vMyNewNames[40],vars.vMyNewNames[41],vars.vMyNewNames[42],
	vars.vMyNewNames[51],vars.vMyNewNames[50],vars.vMyNewNames[49],vars.vMyNewNames[48],vars.vMyNewNames[47],vars.vMyNewNames[46],vars.vMyNewNames[45],vars.vMyNewNames[44],vars.vMyNewNames[43],vars.vMyNewNames[15],vars.vMyNewNames[52],vars.vMyNewNames[59],vars.vMyNewNames[18],vars.vMyNewNames[15],vars.vMyNewNames[16],vars.vMyNewNames[54],vars.vMyNewNames[55],vars.vMyNewNames[57],vars.vMyNewNames[58],vars.vMyNewNames[60],vars.vMyNewNames[62],vars.vMyNewNames[64],Game.NPCNames.F[148],vars.vMyNewNames[66],vars.vMyNewNames[68],vars.vMyNewNames[69]} 
local vNPCPicListsN = {2947,1279,2937,1185,2166,2940,7029,980,97,1090,1139,315,4029,103,1323,1281,1359,1008,1354,1360,985,2931,987,2931,2931,2931,1015,1342,1018,1141,998,1021,988,4022,1082,1140,2165,979,1022,1012,
	81,180,190,206,557,1105,333,87,1005, 2204,741,2944,545,2204,531,2946,2943,1358,1429,994,2202,995,1148,4018,113,114}
local vNPCGreetListsN = {VIGT + 4,VIGT + 6,97,VIGT + 14,97,97,97,97,97,97,97,97,97,97,97,VIGT + 21,123,97,97,97,97,0,97,0,0,0,97,VIGT + 16,82,97,82,97,97,97,97,97,97,97,97,97,
	VIGT + 37,VIGT + 37,VIGT + 39,VIGT + 39,VIGT + 40,VIGT + 39,97,97,97,97,VIGT + 38,97,97,97,97,VIGT + 44,97,VIGT + 15,VIGT + 43,97,97,97,97,97,97,97}
----New inHouse,16 NPCData,Not need greetings, 1st solt in House
local vNPCDataHPicListsN = {252,92,251,252,252,445,251,289,252,316,446,271,252,280,280,445}
local vNPCDataNIDListsN = {-1,9,10,11,-1,17,28,30,-1,36,37,39,45,55,56,57}
local vNPCDataNPicListsN = {-1,2130,1343,1013,-1,312,1351,2938,-1,2941,2929,1019,581,2934,2930,2936}

vars.vLastLeftHouseManID = vars.vLastLeftHouseManID or {}
vars.vHouseIDN = 1090
vars.vOutdoorNPCID = VINPC + 2
vars.vIndoorNPCID = VINPC + 3

function events.KeyDown(t)
	if (internal.InGame)and(Game.CurrentScreen == 0) then
		if (t.Key == const.Keys.L)and(Keys.IsPressed(const.Keys.CTRL)) then
			local vID = VINPC + 51
			QuestNPC = vID 
			Greeting{
				Game.NPCText[VITX - 3],
			}
			mapvars.vChooseMM67801 = 0
			evt.SpeakNPC(vID)
		end
		if (t.Key == const.Keys.X)and(Keys.IsPressed(const.Keys.CTRL)) then
			XYZ(Party,Party.X+math.random(-10,10),Party.Y+math.random(-10,10),Party.Z+math.random(-30,30))
		end		
	end			
end
function vClearNPCTopic(vID)
	evt.SetNPCTopic{vID, 0, 0}
	evt.SetNPCTopic{vID, 1, 0}
	evt.SetNPCTopic{vID, 2, 0}
	evt.SetNPCTopic{vID, 3, 0}
	evt.SetNPCTopic{vID, 4, 0} 
end

function vIteminMainHand(vID)
	local CharID = math.min(math.max(Game.CurrentPlayer, 0), Party.count - 1)
	for i,v in Party[CharID].Items do
		if v.Number == vID then
			return true
		end
	end
	return false	
end
function vMyMessage(vstr,vNPCPIC,vNPCName)
	if Party.AutonotesBits[739] and vNPCPIC == nil then
		Message(vstr)
		return
	end	
	local vID, vPicID 
	if vNPCPIC == nil then
		vID = VINPC + 54
	else
		vID = VINPC + 53
	end
	Game.NPC[vID].Pic = vNPCPIC or 2200
	Game.NPC[vID].Name = vNPCName or vars.vMyNewNames[13] 
	QuestNPC = vID 
	Greeting{
	vstr,
	}
	evt.SpeakNPC(vID)	
end
function events.CalcTrainingTime(t)
	if Game.Houses[t.House].Type == const.HouseType.Training then
		local TKTrainingDayCostEachLevel = MM.TKTrainingDayCostEachLevel or 2
		t.Time = (TKTrainingDayCostEachLevel * const.Day) or (2 * const.Day)
	end	
end
function vResetArtifact()
	local vArcList = {0,0,0}
	vars.PlacedArtifacts =   {
		-- MM8
		[501] = -1, [502] = -1, [503] = -1, [504] = -1, [508] = -1,
		[509] = -1, [516] = -1, [519] = -1, [523] = -1, [539] = -1,
		[540] = -1, [541] = -1,
		-- MM7
		[1333] = -1, [1334] = -1, [1335] = -1, [1336] = -1,
		[1337] = -1, [1338] = -1,
		-- MM6
		[2020] = -1, [2023] = -1, [2032] = -1, [2033] = -1, [2034] = -1
	}
	Game.RecountFoundArtifacts()
	for i,v in Game.ItemsTxt do
		if (v.Material > 0) and (v.Value > 0) and (v.ChanceByLevel[6] > 0) then
			if (not vars.GotArtifact[i]) and (not vars.PlacedArtifacts[i]) then
				vArcList[1] = vArcList[1] + 1
			else
				if vars.GotArtifact[i] then
					vArcList[2] = vArcList[2] + 1
				end
				if vars.PlacedArtifacts[i] then
					vArcList[3] = vArcList[3] + 1					
				end			
			end
		end	
	end
	return vArcList
end
function vGenUniqueItems(vNum)
	local tall,t,ts = {},{1374,1377,1380,1373},{}
	local VI, VJ = 0,0
	local vStr = ""
	vNum = vNum or 4
	if vars.GotArtifact == nil or vars.GotArtifact == {} then
		return t
	end
	for i,v in Game.ItemsTxt do
		if (v.Material > 0) and (v.Value > 0) and (v.ChanceByLevel[6] > 0) and (not vars.GotArtifact[i]) and (not vars.PlacedArtifacts[i]) then
			table.insert(tall, i)
		end
	end	
	for VI = 1, math.min(vNum,#tall) do
		vStr, VJ = vGenerateRdmNo(vStr,1,#tall)
		ts[VI] = tall[VJ]
	end	
	for VI = 1, vNum - #ts do
		table.insert(ts,t[VI]) 
	end	
	return ts
end
local function vGetTableLen(t)
	local res = 0
	for i,v in pairs(t) do
		res = res + 1
	end
	return res
end
function vSpeaktoOutDoorNPC(VI,vName,vNOSpeak,vPic,vGreet)
	local vID = vars.vOutdoorNPCID 	
	mapvars.vOutNPCIndex = VI
	vNOSpeak = vNOSpeak or false
	vName = vName or ""
	Game.NPC[vID].Pic = (vPic or vNPCOutPicLists[VI])	
	if vName ~= "" then
		Game.NPC[vID].Name = vName
	else
		Game.NPC[vID].Name = vNPCOutNameLists[VI]
	end	
	vGreet = vGreet or vNPCOutGreetLists[VI] or 0
	if vGreet >= 0 then
		evt.SetNPCGreeting{vID, vGreet} 
	end
	if (not vNOSpeak) then	
		evt.SpeakNPC(vID)
	end	
end	
function vGenerateRdmNo(vRList,vRBgn,vREnd)
	local vRno = math.random(vRBgn,vREnd)
	if string.find(","..vRList..",", ","..tostring(vRno)..",") then
		vRno = vRBgn
		while string.find(","..vRList..",", ","..tostring(vRno)..",") and(vRno <= vREnd) do
			vRno = vRno + 1
		end
	end	
	if vRno > vREnd then
		return tostring(vRno), vRBgn 
	end	
	vRList = vRList..","..tostring(vRno)
	return vRList, vRno
end

function vInitTK10i1(t)
	vars.vCurrentIDtk10i = t
	vMutk10i[1] = 53 + math.random(0,4)	 	
	Game.MapMusicSets[224] = vMutk10i
end	
local function vInitTK10i2()
	local vTmp = vars.vAllIDsofCDtk10i[4] or 0
	if vTmp > 0 then
		return
	end	
	local vStr = ""
	for i = 1,4 do
		vStr,vars.vAllIDsofCDtk10i[i] = vGenerateRdmNo(vStr,1,#vCodeStringtk10i)
	end
end	
vInitTK10i2()
function vMyCurAddStatBonus(t)
	local vTarget, Stats, i
	vTarget = Party.PlayersArray[Party.PlayersIndexes[Game.CurrentPlayer]]
	Stats = vTarget.Stats
	for i = 0, 6 do
		Stats[i].Base = Stats[i].Base + t
	end
	if t > 0 then
		evt.Add{"HP", Value = 0}
	else
		evt.FaceAnimation{Game.CurrentPlayer,const.FaceAnimation.Weak}
	end	
end
function vMyCurAddResBonus(t)
	local vTarget, Stats, i
	vTarget = Party.PlayersArray[Party.PlayersIndexes[Game.CurrentPlayer]]
	for i,v in vTarget.Resistances do
		v.Base = v.Base + t
	end
	if t > 0 then
		evt.Add{"HP", Value = 0}
	else
		evt.FaceAnimation{Game.CurrentPlayer,const.FaceAnimation.Weak}
	end	
end
function vMyAllAddStatBonus(t,pct)
	pct = pct or 1
	local vi, i = 0, 0	
	local vTarget, Stats
	for vi = 0,Party.Count - 1 do
		vTarget = Party.PlayersArray[Party.PlayersIndexes[vi]]
		Stats = vTarget.Stats
		for i = 0, 6 do
			Stats[i].Base = math.floor(math.max((Stats[i].Base + t) * pct,0))
		end
	end
	if (t > 0) or (pct > 1) then
		evt.All.Add{"HP", Value = 0}
	else
		evt.All.FaceAnimation{Game.CurrentPlayer,const.FaceAnimation.Weak}
	end	
end
function vMyAllAddResBonus(t,pct)
	pct = pct or 1
	local vi, i = 0, 0	
	local vTarget, Stats
	for vi = 0,Party.Count - 1 do
		vTarget = Party.PlayersArray[Party.PlayersIndexes[vi]]
		for i,v in vTarget.Resistances do
			if v.Base < 65000 then
				v.Base = math.floor(math.max(0,math.min(v.Base + t,65000)) * pct)
			end	
		end	
	end
	if (t > 0) or (pct > 1) then
		evt.All.Add{"HP", Value = 0}
	else
		evt.All.FaceAnimation{Game.CurrentPlayer,const.FaceAnimation.Weak}
	end		
end
function vPartyAttrWhenLast1End(t)
	t = t or 0
	local vCardList = {0,0,0,0,0,0}
	for i=1,4 do
		if evt.All.Cmp("Inventory",975 + i) then
			vCardList[i] = 1
			evt.Subtract("Inventory", 975 + i)
		end				
	end		
	for i = 0, 48 do
		for j = 1, 11 * 9 do
			if (j % 11 > 2 + vCardList[4] * 2) or (j % 11 == 0) then
				Party.PlayersArray[i].Spells[j] = false
			end	
		end
	end
	vMyAllAddStatBonus(0,vCardList[1]*0.3+0.4)
	vMyAllAddResBonus(0,vCardList[2]*0.3+0.4)
	for vi = 0,Party.Count - 1 do
		vTarget = Party.PlayersArray[Party.PlayersIndexes[vi]]		
		vTarget.AgeBonus = 0
		vTarget.SkillPoints = 300
		vTarget.LevelBase = math.max(math.floor(vTarget.LevelBase * 0.3),1)
		vTarget.Experience = math.max(math.floor(vTarget.Experience * 0.4),1)
		for j,v in vTarget.Skills do
			if vTarget.Skills[j] > 0 then
				local vskills, vmastery = SplitSkill(vTarget.Skills[j])			
				vTarget.Skills[j] = JoinSkill(math.min(7 + vCardList[3] * 4,vskills), 1)
				vTarget.Attrs.ExtraQuickSpells = {}
			end			
		end
		for i= 0, 4 do
			vTarget.Beacons[i].ExpireTime = 0
		end
	end
 	evt.ForPlayer("All")
	evt.Set("MainCondition", 0)
	evt.Add("HasFullHP", 0)
	evt.Add("HasFullSP", 0)	
	vars.HiredNPC = {}	
end
function vMyNewItemsBonus()
	local vRValue, vi, i = 0,0,0	
	local vTarget, Stats
	local vRes = false
	if evt.All.Cmp("Inventory",1356) then
		vRValue = math.random(1,3)
		vMyAllAddStatBonus(vRValue)
		vRes = true
	end
	if evt.All.Cmp("Inventory",1365) then
		vRValue = math.random(1,3)
		vMyAllAddResBonus(vRValue)
		vRes = true
	end	
	return vRes
end
function vGetComeFrom(t)
	return (vars.vGetComeFrom or 8) % 10
end
local function vRepairedAllItems()
	for i,v in Party do
		for _,vx in v.Items do
			if vx.Broken then
				vx.Broken = false
			end	
		end
	end	
end	
function vPartyExpLevel(t,f)
	local VO,VL = 0, 0
	t = t or 0
	f = f or 100
	for i,v in Party do
		if i > f then
			goto LastP
		end		
		VO = VO + v.Experience
		VL = VL + v.LevelBase
	end
	::LastP::
	if t == 0 then
		return VO
	else
		return VL
	end	
end
function vMyScoValue()
	local VD,VI,VR,VL = 0,0,30000,0	
	VD = 24 - math.floor((vars.vGameInfo[2] or 0 - vars.vGameInfo[1] or 0) / (30 * const.Day))
	if VD < 0 then
		VD = 0
	end
	VR = VR + VD * 1000	
	for VI =1, 5 do
		VR = VR + (vars.vGameInfo[VI + 2] or 0) * vWeightValue[VI] * 500
	end
	VL = vPartyExpLevel(1,1)
	VL = math.floor(VL / 20) * 1000
	if VL > 10000 then
		VL = 10000
	end	
	VR = VR - VL
	VR = VR - math.max(Party.Deaths * 500, 3000)
	return VR
end
function vSetPowerofReagents(vRedonef)
	local vAllReagentsList = {200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1016,1017,1018,1019,1020,1021,1762,1763,1764}
	local vRedonepower = {15,30,50,80,100,15,30,50,80,100,15,30,50,80,100,15,30,50,80,100,15,30,50,80,100,15,30,50,80,100,15,30,50,80,100,15,30,50,80,100,100,100,100}
	local vBasepower = {1,5,10,20,50,1,5,10,20,50,1,5,10,20,50,1,5,10,20,75,1,5,10,20,50,1,5,10,20,50,1,5,10,20,50,1,5,10,20,75,1,1,1}
	for i=1,#vAllReagentsList do	
		if vRedonef then
			Game.ItemsTxt[vAllReagentsList[i]].Mod1DiceCount = vRedonepower[i]
			vars.vReagentRedoneRule = true
		else
			Game.ItemsTxt[vAllReagentsList[i]].Mod1DiceCount = vBasepower[i]
			vars.vReagentRedoneRule = false
		end
	end	
end	
vSetPowerofReagents(Party.AutonotesBits[724])
function vGetHomeHintNew(VI,VF)
	local vNName1
	VF = VF or 0
	if VF == 0 then 
		vNName1 = vNPCNameListsN[VI]
	else
		vNName1 = Game.NPC[VINPC + vNPCDataNIDListsN[VI]].Name
	end	
	return string.format(Game.NPCText[VITX + 2],vNName1)
end
function vMoveNPCToHouseNew(VI,vOtherNPC,vNewHPic,vEnter,vGreetID,vNPCName,vNPCPic) --No House Name
	local vNid = vars.vIndoorNPCID
	local vHid = vars.vHouseIDN
	local vGid = vGreetID or vNPCGreetListsN[VI]
	vEnter = vEnter or true
	vNewHPic = vNewHPic or vHousePicListsN[VI]
	Game.NPC[vNid].Name = vNPCName or vNPCNameListsN[VI]
	Game.NPC[vNid].Pic = vNPCPic or vNPCPicListsN[VI]
	evt.SetNPCGreeting{vNid, vGid} 
	mapvars.vNPCIndex = VI	
	Game.Houses[vHid].Picture = vNewHPic
	vOtherNPC = vOtherNPC or {}		
	for i=1,#vars.vLastLeftHouseManID do
		evt.MoveNPC{NPC = vars.vLastLeftHouseManID[i], HouseId = 0}
	end
	vars.vLastLeftHouseManID = {}
	
	evt.MoveNPC{NPC = vNid, HouseId = vHid}
	table.insert(vars.vLastLeftHouseManID, vNid)
	if (#vOtherNPC > 0) then
		for i=1,#vOtherNPC do
			evt.MoveNPC{NPC = vOtherNPC[i], HouseId = vHid}
			table.insert(vars.vLastLeftHouseManID, vOtherNPC[i])
		end			
	end
	if vEnter then
		evt.EnterHouse{vars.vHouseIDN}
	end
end
function vMoveNPCDataToHouseNew(VI,vOtherNPC,vNewHPic,vEnter) 
	local vHid = vars.vHouseIDN
	local vNid = VINPC + vNPCDataNIDListsN[VI]
	local vNPic = vNPCDataNPicListsN[VI]
	vEnter = vEnter or true
	Game.Houses[vHid].Picture = vNewHPic or vNPCDataHPicListsN[VI]
	Game.NPC[vNid].Pic = vNPic
	vOtherNPC = vOtherNPC or {}		
	for i=1,#vars.vLastLeftHouseManID do
		evt.MoveNPC{NPC = vars.vLastLeftHouseManID[i], HouseId = 0}
	end
	vars.vLastLeftHouseManID = {}	
	evt.MoveNPC{NPC = vNid, HouseId = vHid}
	table.insert(vars.vLastLeftHouseManID, vNid)
	if (#vOtherNPC > 0) then
		for i=1,#vOtherNPC do
			evt.MoveNPC{NPC = vOtherNPC[i], HouseId = vHid}
			table.insert(vars.vLastLeftHouseManID, vOtherNPC[i])
		end			
	end	
	if vEnter then
		evt.EnterHouse{vars.vHouseIDN}
	end	
end		
function vInitMonster(m,vItems,vGroup,vMStrong,vHostileType,vAlly,vExpireTime,vSummoner,vShowOnMap,vGuardRadius)
	m.NoFlee = true
	m.HostileType = vHostileType or 4
	m.Hostile = (m.HostileType == 4)
	m.Experience = math.floor(m.Experience / 5)
	vItems = vItems or -1
	if vGroup ~= nil then
		m.Group = vGroup
	end	
	vMStrong = vars.vKubuntuMStrong or math.max(vMStrong or 0, 0) 
	if vMStrong > 10 then 
		vMStrong = 10
	end	
	vExpireTime = vExpireTime or 0
	vSummoner = vSummoner or -1
	if vSummoner >= 0 then
		m.Summoner = vSummoner * 8 + 4
		m.Experience = 0
		vItems = -1
	end		
	if (vItems < 0) then	
		m.TreasureGold = false      
		m.TreasureItemPercent = 0
		m.TreasureItemLevel = 0
		m.TreasureItemType = 0
	elseif (vItems > 0) then
		m.Item = vItems
	end
	if vMStrong > 0 then
		m.AttackRecovery = math.max(5, m.AttackRecovery - vMStrong * 5)
		m.ArmorClass = math.min(3000, m.ArmorClass + vMStrong * 15)
		m.SpellChance = math.min(90, m.SpellChance + vMStrong * 5)
		m.SpellSkill = math.min(5000,m.SpellSkill + vMStrong * 150)
		m.Level = math.min(300, m.Level + vMStrong * 10)
		m.MoveSpeed = math.min(800, m.MoveSpeed + vMStrong * 30)
		m.FullHP = math.min(30000, m.FullHP + vMStrong * 300)
		m.HP = m.FullHP
		m.FireResistance = math.min(m.FireResistance + vMStrong * 60, 65000)  
		m.AirResistance = math.min(m.AirResistance + vMStrong * 60, 65000) 
		m.WaterResistance = math.min(m.WaterResistance + vMStrong * 60, 65000) 
		m.EarthResistance = math.min(m.EarthResistance +vMStrong * 60, 65000) 		
		m.SpiritResistance = math.min(m.SpiritResistance +vMStrong * 60, 65000)
		m.MindResistance = math.min(m.MindResistance + vMStrong * 60, 65000) 
		m.BodyResistance = math.min(m.BodyResistance + vMStrong * 60, 65000) 
		m.LightResistance = math.min(m.LightResistance + vMStrong * 60, 65000) 
		m.DarkResistance = math.min(m.DarkResistance + vMStrong * 60, 65000) 
		m.PhysResistance = math.min(m.PhysResistance + vMStrong * 60, 65000) 
	end	
	if vShowOnMap ~= nil then
		m.ShowOnMap = vShowOnMap
	end	
	if vGuardRadius ~= nil then
		m.GuardRadius = vGuardRadius
	end		
	if vAlly ~= nil then
		m.Ally = vAlly
	end		
	if vExpireTime > 0 then
		m.SpellBuffs[const.MonsterBuff.Summoned].ExpireTime = Game.Time + const.Minute * vExpireTime
	end	
end
function vCreateMonMatrix(vmid,vx,vy,vz,vGroup,vCNT,vHflag,vCleanFlag,vMStrong,vAlly)
	local VI,VJ,monx1,vBl
	vz = vz or Party.Z
	vBl = 300
	vCleanFlag = vCleanFlag or 0
	vCNT = vCNT or 1
	if vCleanFlag == 1 then
		vClearMonsters(tostring(vGroup))
	end
	for VI = 0,vCNT-1 do
		for VJ = 0,vCNT-1 do
			monx1 = SummonMonster(vmid, vx+VI*vBl, vy+VJ*vBl, vz, false)
			vInitMonster(monx1,nil,vGroup,vMStrong,vHflag,vAlly)		
		 end           	
	end
	return monx1.X, monx1.Y
end	
function vSetHostile(vMt1,vMt2,vHostileType)
	local i,j,monx1,monx2 = 0,0,0,0
	if (#vMt1 == 0) or (#vMt2 == 0) then
		return
	end	
	for i = 1,#vMt1 do
		monx1 = math.floor((vMt1[i]+2)/3)
		for j = 1,#vMt2 do			
			monx2 = math.floor((vMt2[j]+2)/3)
			if (monx1 ~= monx2) then
				Game.HostileTxt[monx1][monx2] = vHostileType	
				Game.HostileTxt[monx2][monx1] = vHostileType
			end	
		end	
	end
end
function vCreateMonster(vMonList0,vMonList1,vMonList2,vCNT,vGroup,vMStrong,vARound,vX,vY,vZ,vHostileType,vItems,vAlly,vExpireTime,vSummoner,vShowOnMap,vGuardRadius) --vMStrong,0---4
	vCNT = vCNT or 1
	if (vCNT <= 0)or(#vMonList0 == 0) then
		return
	end
	local vItemf
	vItems = vItems or -1
	vExpireTime = vExpireTime or -1
	vSummoner = vSummoner or -1
	if  (vItems >= 0) or (vSummoner < 0)  then
		vItemf = true
	else
		vItemf = false
	end	
	local VI, V0, V1, V2 = 0, 0, 0, 0
	local monx, monx1, VGROUP0, VGROUP1, VGROUP2
	local vSMonList = {}
	VGROUP0 = vMonList0 or {}
	VGROUP1 = vMonList1 or {}
	VGROUP2 = vMonList2 or {}
	vARound = vARound or 0
	vX = vX or Party.X
	vY = vY or Party.Y
	vZ = vZ or Party.Z
	vHostileType = vHostileType or 4
	vMStrong = vMStrong or 0
	if vMStrong > 10 then
		vMStrong = 10
	end	
	if (vMStrong <= 1) or (#VGROUP1 ==0) or (#VGROUP2 ==0) then
		V0 = vCNT		
	elseif vMStrong == 2 then
		V0 = math.floor(vCNT / 3)
		V1 = vCNT - V0		
	elseif vMStrong == 3 then
		V1 = math.floor(vCNT / 3)
		V2 = vCNT - V1
	else
		V2 = vCNT	
	end		
	for VI = 1,V0 do
		table.insert(vSMonList,VGROUP0[math.random(#VGROUP0)])
	end	
	for VI = 1,V1 do
		table.insert(vSMonList,VGROUP1[math.random(#VGROUP1)])
	end
	for VI = 1,V2 do
		table.insert(vSMonList,VGROUP2[math.random(#VGROUP2)])
	end
	for VI = 1, #vSMonList do
		monx = vSMonList[VI]
		if vSummoner >= 0 then
			monx1 = SummonMonster(monx)
		else
			monx1 = SummonMonster(monx, vX + math.random(-1 * vARound,vARound), vY + math.random(-1 * vARound,vARound), vZ, vItemf)
		end	
		vInitMonster(monx1,vItems,vGroup,vMStrong,vHostileType,vAlly,vExpireTime,vSummoner,vShowOnMap,vGuardRadius)
	end	
end
function vCheckandMoveMonsters(GRP, vflag, vARound, vOnlyCanSee, vX, vY, vZ,vSummoner) --vflag=1 check+move  else check , vOnlyCanSee=0 visible+hidden, vsummoner=-2 don't CNT summoner monsted  else=-1 CNT all summoned monster vSummoner>0 CNT only matched Summoner
	local vCNT,vSCNT = 0,0 
	vX = vX or Party.X
	vY = vY or Party.Y
	vZ = vZ or Party.Z
	vflag = vflag or 0	
	vARound = math.max(vARound or 50,50)
	GRP = GRP or -1
	vOnlyCanSee = vOnlyCanSee or 1
	vSummoner = vSummoner or -1
	for _,m in Map.Monsters do
		if (m.Group == GRP or GRP == -1) and (m.HP >0) and ((vOnlyCanSee == 1 and m.AIState ~= const.AIState.Invisible) or (vOnlyCanSee == 0)) and m.AIState ~= const.AIState.Removed and m.AIState ~= const.AIState.Dead then
			if m.Summoner == vSummoner * 8 + 4 or vSummoner == -1 or (vSummoner == -2 and m.Summoner == 0)  then
				if (vflag ==1)and (not vCheckDistance(m.X, m.Y, 0,math.max(vARound,500))) then
					m.X,m.Y,m.Z = vX + math.random(-1 * vARound,vARound), vY + math.random(-1 * vARound,vARound), vZ + 10
				end	
				vCNT = vCNT + 1
			end
			if m.Summoner > 0 then
				vSCNT = vSCNT + 1
			end	
		end
	end	
	return vCNT,vSCNT
end
function vClearSummonedMonsters(vPIDX) 
	vPIDX = vPIDX or 0
	vClearSummoned = vClearSummoned or 1  
	for _, m in Map.Monsters do
		if m.Summoner > 0 and (vPIDX == 0 or m.Summoner == vPIDX * 8 + 4) then
			m.HP = 0
			m.AIState = const.AIState.Dying
			m.AIState = const.AIState.Removed
		end	
	end 	
end
function vClearMonsters(vGRP,vClearSummoned) 
	vGRP = vGRP or ""
	vClearSummoned = vClearSummoned or 1  
	for _, m in Map.Monsters do
		if (vGRP == "" or string.find(","..vGRP..",",","..tostring(m.Group)..",")) and (vClearSummoned == 1 or m.Summoner == 0) then
			m.HP = 0
			m.AIState = const.AIState.Dying
			m.AIState = const.AIState.Removed
		end	
	end 	
end
function vGameBigorSmall(v)
	if (v ~= "0") and (v ~="1") then
		return 0, 0, 0, 0
	end	
	local v1, v2, v3, v4 = math.random(1, 6),math.random(1, 6),math.random(1, 6),0
	if (v1 == v2) and (v1 == v3) then
		v4 = 3
	elseif (v1 == v2) or ( v1 == v3) or (v2 == v3) then
		v4 = 2
	else
		v4 = 1
	end
	if (v == "0" and v1+v2+v3>9) or (v == "1" and v1+v2+v3<=9) then
		v4 = v4 * -1
	end	
	return v1, v2, v3, v4
end
function vissame(a,b)
	local vfound = false
	local i
	if (not b) or (#b == 0) then
		return true
	end	
	if #a ~= #b then
		return false
	end	
	for i=1,#b do
		vfound = false
		for j=1,#a do
			if tonumber(a[j]) == b[i] then
				vfound = true
			end	
		end		
		if not vfound then 
			return false
		end	 
	end
	return true
end
function vMycalc(vinput) -- vpriority default is 0, +- are 1, */ are 2
	local vnums, j, i
	local ops = {}
	for match in vinput:gmatch("[%+,%-,%*,/]") do
		table.insert( ops, #ops+1, match ) -- operators table
	end
	local nums = {}
	for match in vinput:gmatch("%d*%.?%d+") do
		table.insert( nums, #nums+1, match ) -- numbers table
	end 
	if #ops >= #nums then
			vnums = -2000
			goto vexit      
	end
	j = 1
	i = 1
	while #ops ~=0 do
		if ops[i] == "*" then
			nums[i] = nums[i] * nums[i+1]
			table.remove( nums,i+1)
			table.remove( ops, i)
		elseif ops[i] == "/" then
			nums[i] = nums[i] / nums[i+1]
			table.remove( nums,i+1)
			table.remove( ops, i)
		else
			i = i + 1
		end
		j = j + 1
		if j >6 then
			goto vNext
		end		
	end
	::vNext::
	j = 1
	while #ops ~=0 do
		if ops[1] == "+" then
			nums[1] = nums[1] + nums[2]
			table.remove( nums,2)
			table.remove( ops, 1)			
		elseif ops[1] == "-" then
			nums[1] = nums[1] - nums[2]
			table.remove( nums,2)
			table.remove( ops, 1)			
		end
		j = j + 1
		if j >200 then
			vnums = -2000
			goto vexit
		end		
	end
	vnums = nums[1] 
	::vexit::
	nums = nil
	ops = nil
	return vnums
end
function vGameCalculate(vinput,vchecknum)
	local vfound, i, j, k,v1, v2, r1
	local vstr, vstr1 = "", ""
	local nums = {}
	if vinput == "" then
		return -3000
	elseif vinput == "++" then
		j = 0
		for i=1,#vchecknum do
			j = j + vchecknum[i]
		end
		return j
	end
	for match in vinput:gmatch("%d*%.?%d+") do
		table.insert( nums, #nums+1, match ) -- numbers table
	end 
	if ((#nums == 4) and (not vissame(nums,vchecknum)))or(#nums ~= 4) then
		return -1000
	end	
  k = string.find(vinput,"[(]")
  vstr = vinput
  j = 1
  while k do  
    v2 = string.find(vstr,"[)]")
    v1 = k
    for i = k+1, v2-1 do
      if vstr:sub(i,i) == "(" then
        v1 = i
      end  
    end 
    j = j +1
    if j>20 then
      return -2000
    end  
    vstr1 = string.sub(vstr,v1+1,v2-1)
    r1 = vMycalc(vstr1)
    vstr = string.sub(vstr,1,v1-1)..tostring(r1)..string.sub(vstr,v2+1)
    k = string.find(vstr,"[(]")
  end
  return vMycalc(vstr)
end 
-----------------------Begin OutDoor NPC---------------------
QuestNPC = VINPC + 2 
vClearNPCTopic(QuestNPC)
NPCTopic{
	CanShow =|| mapvars.vOutNPCIndex == 1,   --tk01 dying Tree
	Slot 	= 0,
	Topic	= Game.NPCTopic[VITP],
	Text	= Game.NPCText[VITX+ 20],
	}
NPCTopic{
	CanShow =|| mapvars.vOutNPCIndex == 1,
	Slot 	= 1,	
	Topic	= Game.NPCTopic[VITP + 2],
	Text	= Game.NPCText[VITX + 22],
	}	
NPCTopic{
	CanShow = || (mapvars.vOutNPCIndex == 1) and (Q.GetArmisticetreaty1 == nil),
	Slot 	= 2,	
	Topic	= Game.NPCTopic[VITP + 1],
	Text	= Game.NPCText[VITX + 21],
	}
NPCTopic{
	CanShow = || (mapvars.vOutNPCIndex == 1) and (Q.GetSoulEnergytoLittleTitan == "Given"),
	Slot 	= 2,	
	Topic	= "["..Game.NPCTopic[VITP + 156].."]",
	Ungive	= function()
		if (vCheckandMoveMonsters(89,1,1000) > 0)and(mapvars.vTreeSoulGet01[mapvars.vWhichTree01] == 1) then
			return
		elseif mapvars.vTreeSoulGet01[mapvars.vWhichTree01] == 0 then
			Game.ShowStatusText(Game.NPCText[VITX + 12])
			vCreateMonster({582,582,582,582,486},{},{},6 + math.floor(mapvars.vWhichTree01 / 2),89,0,500)
			mapvars.vTreeSoulGet01[mapvars.vWhichTree01] = 1
			evt.PlaySound(160)			
		elseif (vCheckandMoveMonsters(89,1,1000) == 0) and (mapvars.vTreeSoulGet01[mapvars.vWhichTree01] == 1) then	
			ExitCurrentScreen()
			mapvars.vTreeSoulGet01[mapvars.vWhichTree01] = 2
			evt.PlaySound(332)
			evt.SetSprite{SpriteId = 140 + mapvars.vWhichTree01,Name = "tree79"}
			local vTCNT = 0
			for i = 1, #mapvars.vTreeSoulGet01 do
				if mapvars.vTreeSoulGet01[i] == 2 then
					vTCNT = vTCNT + 1
				end
			end
			Game.ShowStatusText(Game.GlobalTxt[569].."("..tostring(vTCNT)..")")
		end		
	end,
	}
NPCTopic{
	CanShow =|| mapvars.vOutNPCIndex == 2,   ----tk01 flower manager
	Slot 	= 0,	
	Topic	= Game.NPCTopic[VITP + 7],
	Text	= Game.NPCText[VITX + 30],
	}
NPCTopic{
	CanShow =|| mapvars.vOutNPCIndex == 2,
	Slot 	= 1,
	Topic	= Game.MapStats[208].Name,
	Text	= Game.NPCText[VITX + 31],
	}	
Quest{
    "KillBossTitan",
	Quest = 1771,
	Slot 	= 2,
 	CanShow = || (Q.Savethesoul ~= "Done") and (mapvars.vOutNPCIndex == 2) and (Q.FindthelittleTitan == nil),
	Exp =  15000,
	Gold = 10000,
	CheckDone = function()
		return (mapvars.vTTBossKilled01 == 1)
	end,	
	Done =  function ()
				mapvars.vEnterTTHouse01 = 0
				Party.QBits[1776] = false 
				Party.QBits[1818] = true	
				vMyDone(4)
			end,
}
.SetTexts{
    Topic = Game.NPCTopic[29],
    Give = Game.NPCText[VITX + 32],   
    Done = Game.NPCText[VITX + 33].."\n"..Game.NPCText[VITX + 104],
    Undone = Game.NPCText[VITX + 34],
	TopicDone = Game.GlobalTxt[527],
	After =  Game.NPCText[VITX + 33].."\n"..Game.NPCText[VITX + 104],
}	
Quest{ --upgrade axe to level2
	CanShow =|| mapvars.vOutNPCIndex == 2,
	Slot 	= 3,	
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 17],2),
		Done = Game.NPCText[VITX + 59],
		Undone = string.format(Game.NPCText[VITX + 1],Game.ItemsTxt[1373].Name,Game.ItemsTxt[1369].Name,Game.ItemsTxt[1370].Name,Game.ItemsTxt[1371].Name,3,15000)
	},	
	QuestItem = {
		{1369, Count = 3},  -- Soulgem 
		{1370, Count = 3},  -- Soulgem 
		{1371, Count = 3},  -- Soulgem 
		{1373, Count = 1},  -- Axe(1) 
	},  
	Done = function()
		Game.Time = Game.Time + const.Day
		vars.vGameInfo[7] = vars.vGameInfo[7] + 1
	end,	
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 15000, 
	RewardItem = 1374,
}	
NPCTopic{
	CanShow =|| (mapvars.vOutNPCIndex == 3) and (Q.FindthelittleTitan ~= "Done"),  -- tk01 john comp.
	Slot 	= 0,
	Topic	= Game.NPCTopic[VITP + 32],
	Text	= Game.NPCText[VITX + 25],
	}
Quest{ --upgrade Mace to level2
	CanShow =|| mapvars.vOutNPCIndex == 3,
	Slot 	= 1,
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 5],2),
		Done = Game.NPCText[VITX + 26],
		Undone = string.format(Game.NPCText[VITX + 1],Game.ItemsTxt[1379].Name,Game.ItemsTxt[1369].Name,Game.ItemsTxt[1370].Name,Game.ItemsTxt[1371].Name,3,12000)
	},	
	QuestItem = {
		{1369, Count = 3},  -- Soulgem 
		{1370, Count = 3},  -- Soulgem 
		{1371, Count = 3},  -- Soulgem 
		{1379, Count = 1},  -- Mace(1) 
	},
	Done = function()
		Game.Time = Game.Time + const.Day
		vars.vGameInfo[7] = vars.vGameInfo[7] + 1
	end,	
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 12000, 
	RewardItem = 1380,
}
Quest{ --upgrade Mace to level1 
	CanShow =|| mapvars.vOutNPCIndex == 3,
	Slot 	= 2,
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 5],1),
		Done = Game.NPCText[VITX + 28],
		Undone = string.format(Game.NPCText[VITX + 1],Game.ItemsTxt[1378].Name,Game.ItemsTxt[1369].Name,Game.ItemsTxt[1370].Name,Game.ItemsTxt[1371].Name,1,4000)
	},	
	QuestItem = {
		{1369, Count = 1},  -- Soulgem 
		{1370, Count = 1},  -- Soulgem 
		{1371, Count = 1},  -- Soulgem 
		{1378, Count = 1},  -- Mace(0) 
	},  
	Done = function()
		Game.Time = Game.Time + const.Day
		vars.vGameInfo[8] = vars.vGameInfo[8] + 1
	end,	
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 4000, 
	RewardItem = 1379,
}

NPCTopic{
	CanShow =|| mapvars.vOutNPCIndex == 4,
	Slot 	= 0,
	Topic	= Game.NPCTopic[VITP + 113], --tk03 dragon 
	Text	= Game.NPCText[VITX + 311],
}
Quest{
	"KillGovernorofTT",
	Quest = 1768,
	CanShow =|| mapvars.vOutNPCIndex == 4,
	Slot 	= 1,
	CheckDone = ||vars.TTGovernorLife == 0,
    Exp =  15000,
    Gold = 5000,
	Give = function()
		mapvars.vTalkwithDragon03 = 2
	end,	
	RewardItem = 1365,
	Done = function()
		Party.QBits[1823] = true
		vMyDone(3)
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 121], 
    Give = Game.NPCText[VITX + 312],
    Done = string.format(Game.NPCText[VITX + 313],"\n"),
    Undone = Game.NPCText[VITX + 314],
    TopicDone = false,
}
NPCTopic{         -------tk05 --Cacus                               
	CanShow = ||(mapvars.vOutNPCIndex == 5) and (mapvars.vDifficulty05 == 0),
	Slot 	= 0,
	Topic	= vars.vMyGlobalTxt[6],
	Ungive = function()
		mapvars.vDifficulty05 = 1
		ExitCurrentScreen()		
	end
	}	
NPCTopic{                      
	CanShow = ||(mapvars.vOutNPCIndex == 5) and (mapvars.vDifficulty05 == 0),
	Slot 	= 1,
	Topic	= vars.vMyGlobalTxt[7],
	Ungive = function()
		mapvars.vDifficulty05 = 2
		ExitCurrentScreen()	
	end
	}	
NPCTopic{                      
	CanShow = ||(mapvars.vOutNPCIndex == 5) and (mapvars.vDifficulty05 == 0),
	Slot 	= 2,
	Topic	= vars.vMyGlobalTxt[8],
	Ungive = function()
		mapvars.vDifficulty05 = 3
		ExitCurrentScreen()	
	end
	}		
	
NPCTopic{
	CanShow =|| mapvars.vOutNPCIndex == 6,
	Slot 	= 0,
	Topic	= Game.NPCTopic[VITP + 103],--  black market :conversion the kind of stone
	Text	= Game.NPCText[VITX + 269],
}
NPCTopic{
	CanShow =|| mapvars.vOutNPCIndex == 6,
	Slot 	= 1,
	Topic	= Game.NPCTopic[VITP + 54],
	Ungive	= function()
		local vf = 0		
		if Party.Gold < 1000 then
			Message(Game.NPCText[125])
			return	
		end		
		if evt[0].Cmp("Inventory", 1369) then
			evt.Add("Inventory",1370)
			evt[0].Subtract("Inventory",1369)
			vf = 1	
		elseif evt[0].Cmp("Inventory", 1370) then
			evt.Add("Inventory",1371)
			evt[0].Subtract("Inventory",1370)
			vf = 1			
		elseif evt[0].Cmp("Inventory", 1371) then
			evt.Add("Inventory",1369)
			evt[0].Subtract("Inventory",1371)
			vf = 1					
		end
		if vf == 1 then
			Party.Gold = Party.Gold - 1000
			evt.PlaySound(133)
			Message(Game.NPCText[VITX + 136].."1")
		else
			Message(Game.NPCText[VITX + 136].."0")
		end  
	end,
	}	
NPCTopic{                                  -- tk04-- black market : shapeless exchange soulgem
	CanShow =|| mapvars.vOutNPCIndex == 7,
	Slot 	= 0,
	Topic	= Game.NPCTopic[VITP + 29],
	Text	= Game.NPCText[VITX + 270],
}
NPCTopic{
	CanShow =|| mapvars.vOutNPCIndex == 7,
	Slot 	= 1,
	Topic	= Game.NPCTopic[VITP + 43],
	Ungive	= function()
		local VACTION = 0
		local vj = math.random(1369,1371)
		local vi, vStr		
		if evt[0].Cmp("Inventory", 1372) then
			evt[0].Subtract("Inventory",1372)
			VACTION = 1
		end
		if evt[0].Cmp("Inventory", 1375) then
			VACTION = 1
			evt[0].Subtract("Inventory",1375)			
		end
		if evt[0].Cmp("Inventory", 1378) then
			VACTION = 1
			evt[0].Subtract("Inventory",1378)			
		end		
		---Sharpless level1		
		if evt[0].Cmp("Inventory", 1373) then
			VACTION = 2
			evt[0].Subtract("Inventory",1373)	
		end
		if evt[0].Cmp("Inventory", 1376) then
			VACTION = 2
			evt[0].Subtract("Inventory",1376)
		end
		if evt[0].Cmp("Inventory", 1379) then
			VACTION = 2
			evt[0].Subtract("Inventory",1379)
		end
		---Sharpless level2		
		if evt[0].Cmp("Inventory", 1374) then
			VACTION = 3
			evt[0].Subtract("Inventory",1374)	
		end
		if evt[0].Cmp("Inventory", 1377) then
			VACTION = 3
			evt[0].Subtract("Inventory",1377)
		end
		if evt[0].Cmp("Inventory", 1380) then
			VACTION = 3
			evt[0].Subtract("Inventory",1380)
		end	
		vStr = Game.NPCText[VITX + 136].."0"	
		if VACTION == 1 then
			Party.Gold = Party.Gold	+ 500
			evt.PlaySound(133)
			vStr = Game.NPCText[VITX + 136].."1"
		elseif VACTION >1 then	
			for vi = 1,VACTION + 1 do
				evt.Add("Inventory",vj)
			end
			vStr = Game.NPCText[VITX + 136].."1"	
		end
		Message(vStr)	
	end,
}	
Quest{                                  -- tk01-- Forest Fairy 
    "TakeNPCApothecarytoFairy",
	CanShow = ||(mapvars.vOutNPCIndex == 8),
	Slot 	= 0,
	Quest = 1760,
    Exp =  8000,
    Gold = 3000,
	CheckDone = function ()
		local vHerbNPC, vProAlNPC  = NPCFollowers.HaveProfession(23), NPCFollowers.HaveProfession(24)  
		if vHerbNPC or vProAlNPC then
			MF.NPCDismiss(vProAlNPC, true)
			MF.NPCDismiss(vHerbNPC, true)
			return true
		end
		return false
	end,
	Done =  function ()	
				vMyDone(3)
			end,
}
.SetTexts{
    Topic = Game.NPCTopic[VITP + 124],
    Give = Game.NPCText[VITX + 357],
	TopicGiven = Game.NPCTopic[29],	
    Done = Game.NPCText[VITX + 358],
    Undone = Game.NPCText[VITX + 359],
	TopicDone = false,
}

NPCTopic{  
	CanShow = || (mapvars.vOutNPCIndex == 8) and (Q.TakeNPCApothecarytoFairy == "Done"),
	Slot 	= 0,
	Topic = Game.NPCTopic[VITP + 127],
	Ungive	= function()
		local vStr = vars.vMyGlobalTxt[2]
		if Party.AutonotesBits[724] then
			vStr = vars.vMyGlobalTxt[1]
		end	
		local Answer = vMyQuestion(string.format(Game.NPCText[VITX + 360],vStr, "\n"),"",0)
		if (Answer == "1") or (Answer == "0") then			
			Party.AutonotesBits[724] = (Answer == "1")
			vSetPowerofReagents(Answer == "1")
			evt.PlaySound(205)			
			Message(Game.GlobalTxt[569])
		end		
	end,	
}
NPCTopic{ 
	CanShow = || (mapvars.vOutNPCIndex == 8) and (Q.TakeNPCApothecarytoFairy == "Done"),
	Slot 	= 1,
	Topic = Game.NPCTopic[VITP + 128],
	Ungive	= function()
		local vStr = vars.vMyGlobalTxt[3]
		if Game.SmallerPotionBottles then
			vStr = vars.vMyGlobalTxt[4]
		end	
		local Answer = vMyQuestion(string.format(Game.NPCText[VITX + 368],vStr, "\n"),"",0)
		if (Answer == "1") or (Answer == "0") then
			Game.SmallerPotionBottles = (Answer == "0")
			evt.PlaySound(205)
			Message(Game.GlobalTxt[569]..vars.vMyGlobalTxt[5])
		end	
	end,	
}
Quest{                                  
    "FindDruidCPfromMM8NPC",
	CanShow = ||(mapvars.vOutNPCIndex == 8) and (Q.TakeNPCApothecarytoFairy == "Done"),
	Slot	= 2,
	Quest	= 1807,
	CheckDone = function ()		
		return (evt.All.Cmp("Inventory",638) and (vars.vGive638toParty == 1))
	end,	
    Exp =  10000,
    Gold = 15000,
	Done =  function ()	
				evt.Subtract("Inventory",638)
				evt.Add{"Inventory",1401}
				vMyDone(3)			
			end,
}			
.SetTexts{
	Topic	= Game.NPCTopic[29],
    TopicGiven = Game.ItemsTxt[638].Name,
	Give = Game.NPCText[VITX + 361],
    Undone = string.format(Game.NPCText[VITX + 362],"\n"),
    Done = string.format(Game.NPCText[VITX + 367],vars.vMyNewNames[2],"\n"),
	TopicDone = false,			
}
-----------------------------
NPCTopic{                  
	CanShow = ||(mapvars.vOutNPCIndex == 8) and (Q.Resurrection4IceSnowMages == "Given") and (vars.vFairyGettheMsg == 0),
	Slot 	= 3,
	Topic	= string.format(Game.NPCTopic[VITP + 98],Game.NPC[VINPC + 37].Name),
	Text	= string.format(Game.NPCText[VITX + 214],vars.vMyNewNames[2],vars.vMyNewNames[2]),
	Ungive = function()
		vars.vFairyGettheMsg = 1
	end
	}
	------------------------
NPCTopic{                      -- tk02-- Winner 
	CanShow = ||(mapvars.vOutNPCIndex == 9) and (mapvars.vWinnerResult02 == -1),
	Slot 	= 0,
	Topic	= Game.NPCTopic[VITP + 130],
	Text	= string.format(Game.NPCText[VITX + 388],Game.NPC[VINPC + 28].Name),
	Ungive = function()
		mapvars.vWinnerResult02 = 0
	end
	}
NPCTopic{                      
	CanShow = ||(mapvars.vOutNPCIndex == 9) and (Q.HelpWinertoKillMonster == nil) and (mapvars.vWinnerResult02 == 0),
	Slot 	= 1,
	Topic	= Game.NPCTopic[VITP + 68],
	Ungive = function()		
		mapvars.vWinnerResult02 = 1
		Message(Game.NPCText[VITX + 390])
		local V100CNT = vCheckandMoveMonsters(100,1,100,0,nil,nil,150)
		vCreateMonster({576,486,81,222,658,655,576,486,81,222},{},{},15 - V100CNT,100,0,10,nil,nil,150)
	end
	}
Quest{                                  
    "HelpWinertoKillMonster",
	CanShow = ||(mapvars.vOutNPCIndex == 9) and (mapvars.vWinnerResult02 == 1),
	Slot 	= 1,
	Quest = 1779,
    Exp =  10000,
    Gold = 5000,
	CheckDone = function ()
		return(vCheckandMoveMonsters(100,1,100,0,nil,nil,150) <= 0)
	end,
	Done =  function ()	
				vMyDone(3)
				evt.SetSprite(257, 1, "7dec05")
				evt.MoveToMap{X = -20485, Y = 20724, Z = 2000, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}				
			end,
}			
.SetTexts{
    Topic = Game.NPCTopic[29],
	Give = Game.NPCText[VITX + 382],
    Done = Game.NPCText[VITX + 381],
    Undone = Game.NPCText[VITX + 382],
	TopicDone = false,			
}
NPCTopic{
	CanShow = ||(mapvars.vOutNPCIndex == 9) and (Q.HelpWinertoKillMonster ~= "Done"),
	Slot 	= 2,
	Topic	= Game.NPCTopic[VITP + 131],
	Ungive = function()
		ExitCurrentScreen()
		evt.MoveToMap{X = -20485, Y = 20724, Z = 2000, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}		
	end
	}
NPCTopic{                      
	CanShow = ||(mapvars.vOutNPCIndex == 9) and (Q.RepairQiQiCruiser == "Given") and(Map.Name == "tk05.odm"),
	Slot 	= 1,
	Topic	= Game.NPCTopic[VITP + 132],
	Text	= Game.NPCText[VITX + 376],
	Ungive = function()
		if vars.vRepairQiQiFinished ~= 1 then
			vars.vRepairQiQiFinished = 1
			Game.Time = Game.Time + 5 * const.Day
		end
	end
	}
NPCTopic{                      
	CanShow = ||(mapvars.vOutNPCIndex == 9) and (Q.RepairQiQiCruiser == "Given") and(Map.Name == "tk05.odm"),
	Slot 	= 2,
	Topic	= Game.NPCTopic[VITP + 99],
	Text	= Game.NPCText[VITX + 386],
	}	
NPCTopic{                      
	CanShow = ||(mapvars.vOutNPCIndex == 9) and (Q.HelpWinertoKillMonster == "Done"),
	Slot 	= 3,
	Topic	= Game.NPCTopic[VITP + 133],
	Ungive = function()
		if vMyChekandSubGolds(10000) ~= "" then
			return
		end	
		vRepairedAllItems()
		evt.PlaySound(205)
		Message(Game.GlobalTxt[569])
	end
	}	
NPCTopic{                      
	CanShow = ||(mapvars.vOutNPCIndex == 9) and (Q.RepairQiQiCruiser == "Done") and (Map.Name == "tk01.odm"),
	Slot 	= 4,
	Topic	= Game.NPCTopic[VITP + 159],
	Text	= Game.NPCText[VITX + 454],
	}
	
vGoTK07flag = 0	
NPCTopic{ -- Civil Info  -- -- tk01&tk07 -- Spark, Ring of creation 
	CanShow = ||(mapvars.vOutNPCIndex == 12) and ((vGoTK07flag == 0) and (Q.ResurrectionAlpha == nil) or (vars.vCivilLeftTK04 == 1)) and (mapvars.vChooseItemFlag01 == 0) and (Map.Name == "tk01.odm"),
	Slot 	= 0,
	Topic	= "[ "..Game.NPCTopic[VITP + 142].." ]",
	Text	= Game.NPCText[VITX + 286],	--3144
	Ungive = function()
		vGoTK07flag = 1
	end
}
NPCTopic{ -- To Solaris0
	CanShow = ||(mapvars.vOutNPCIndex == 12) and ((vGoTK07flag == 1) and (Q.ResurrectionAlpha ~= "Done") or (vars.vCivilLeftTK04 == 0)) and (mapvars.vChooseItemFlag01 == 0) and (Map.Name == "tk01.odm"),
	Slot 	= 0,
	Topic	= string.format(Game.NPCTopic[VITP + 144],"[ "..Game.MapStats[221].Name.." ]"),
	Ungive = function()
		if evt.All.Cmp("Inventory",986) or (vars.vLostItemID[12][1] < 0) then
			Party.QBits[1783]=false
			Q.ExchangeAzmodan = "Done"		
			ExitCurrentScreen()		
			evt.MoveToMap{LookAngle = 1, Icon = 8, Name="tk07.odm"}
		else
			vars.vLostItemID[12][1] = 1
			Message(string.format(Game.NPCText[VITX + 9],Game.ItemsTxt[986].Name))			
		end			
	end
}
NPCTopic{ -- To Solaris1-sulfur Door
	CanShow = ||(mapvars.vOutNPCIndex == 12) and (Q.ResurrectionAlpha == "Done") and (mapvars.vChooseItemFlag01 == 0) and (Map.Name == "tk01.odm"),
	Slot 	= 0,
	Topic	= string.format(Game.NPCTopic[VITP + 144],"[ "..Game.MapStats[220].Name.." ]"),
	Ungive = function()	
		ExitCurrentScreen()		
		evt.MoveToMap{LookAngle = 1, Icon = 8, Name="tk06.odm"}
	end
}
NPCTopic{ -- AboutXiaoFang
	CanShow = ||(mapvars.vOutNPCIndex == 12) and (vars.vConfirmSparkbyBD == 1) and (Map.Name == "tk01.odm") and (vars.vTalkwithSparkinTK01 ~= 1),
	Slot 	= 1,
	Topic	= vars.vMyNewNames[63],
	Text	= string.format(Game.NPCText[VITX + 438], vars.vMyNewNames[7],vars.vMyNewNames[63],vars.vMyNewNames[63]),
	Ungive = function()
		mapvars.vGettheFirstMsg01 = 1
	end	
}
NPCTopic{ -- AboutXiaoFang
	CanShow = ||(mapvars.vOutNPCIndex == 12) and (vars.vConfirmSparkbyBD == 1) and (Map.Name == "tk01.odm") and (mapvars.vGettheFirstMsg01 == 1),
	Slot 	= 2,
	Topic	= string.format(Game.NPCTopic[VITP + 155],vars.vMyNewNames[63]),
	Text	= string.format(Game.NPCText[VITX + 443], vars.vMyNewNames[7],vars.vMyNewNames[7],vars.vMyNewNames[63],vars.vMyNewNames[7]),
	Ungive = function()
		vars.vTalkwithSparkinTK01 = 1
		Party.QBits[1797] = false
		Party.QBits[1817] = true
		evt.Add{"HP", Value = 0}
	end
}
Quest{  -- Exchange Azmodan
	CanShow =|| (mapvars.vOutNPCIndex == 12) and (not evt.All.Cmp("Inventory",986)) and (mapvars.vChooseItemFlag01 == 0) and (Q.LetXiaoFangGo == "Done" or Q.LetXiaoFangGo == nil) and (vars.vLostItemID[12][1] >= 0) and (Map.Name ~= "tkg09.odm"),
	"ExchangeAzmodan",		
	Quest = 1783,
	Slot = 1,
	QuestGold = 50000,
	QuestItem = {
		{1365, Count = 1},  -- B D Madel 
		{1356, Count = 1},  -- Grass Cake 
	}, 
	RewardItem = 986,
	Done = function()
		vMyDone(8)
		vSyncCUXItemInfo(986,vars.vItem986SkillStr,15 + 10 * vars.vPassedGammaLevel,"19",0)
		Q.FindtheGrassCake = "Done"	
		Party.QBits[1763] = false
		for i=0,Party.Count -1 do
			Game.CountItemBonuses(Party.PlayersIndexes[i])
		end
	end,	
}
.SetTexts{
    Topic = Game.NPCTopic[VITP + 140],
    Give =  string.format(Game.NPCText[VITX + 91],50000), 
    Undone = string.format(Game.NPCText[VITX + 76],50000),
	Done = Game.NPCText[VITX + 102],
    TopicDone = false,
}

NPCTopic{ 
	CanShow = ||(mapvars.vOutNPCIndex == 12) and (mapvars.vChooseItemFlag01 == 0) and (Q.LetXiaoFangGo == "Done" or Q.LetXiaoFangGo == nil),
	Slot 	= 2,
	Topic	= Game.NPCTopic[VITP + 139],
	Text	= string.format(Game.NPCText[VITX + 35],vMaxCUXItemSkills, Game.ItemsTxt[983].Name..", "..Game.ItemsTxt[984].Name..", "..Game.ItemsTxt[985].Name..", "..Game.ItemsTxt[986].Name,"\n"..Game.NPCText[VITX + 126].."\n",20000),	
}
NPCTopic{                      
	CanShow = ||(mapvars.vOutNPCIndex == 12) and (mapvars.vChooseItemFlag01 == 0) and (Q.LetXiaoFangGo == "Done" or Q.LetXiaoFangGo == nil),
	Slot 	= 3,
	Topic	= Game.NPCTopic[VITP + 141],
	Ungive = function()
		if Party.Gold < 20000 then
			Message(Game.NPCText[125])
			return	
		end
		if ((not evt.All.Cmp("Inventory",983)) and (not evt.All.Cmp("Inventory",984)) and (not evt.All.Cmp("Inventory",985)) and (not evt.All.Cmp("Inventory",986))) or (not evt.All.Cmp("Inventory",987)) then
			Message(Game.NPCText[VITX + 150])
			return			
		end		
		mapvars.vChooseItemFlag01 = 1
		NPCTopic{
			CanShow = ||(mapvars.vOutNPCIndex == 12) and (mapvars.vChooseItemFlag01 == 1) and evt.All.Cmp("Inventory",983) and (Q.LetXiaoFangGo == "Done" or Q.LetXiaoFangGo == nil),
			Slot	= 0,
			Topic = "."..Game.ItemsTxt[983].Name..".",
			Ungive = function()
				local vItemNo,k = 983, 0
				local vStrR = vSyncCUXItemInfo(vItemNo,vars.vItem983SkillStr,15 + 10 * vars.vPassedGammaLevel,"-1")
				local Answer = vMyQuestion(string.format(Game.NPCText[VITX + 81],vMaxCUXItemSkills,vStrR),"",0)
				if Answer == "" then
					return
				end
				k,vars.vItem983SkillStr = vSetupCUXItem(vItemNo,987,20000,Answer,vars.vItem983SkillStr,"-1")
				vStrR,vars.vItem983SkillList,vars.vItem983SkillDesc = vSyncCUXItemInfo(vItemNo,vars.vItem983SkillStr,15 + 10 * vars.vPassedGammaLevel,"-1")
				for i=0,Party.Count -1 do
					Game.CountItemBonuses(Party.PlayersIndexes[i])
				end	
				if (k > 0) then					
					vars.vGameInfo[8] = vars.vGameInfo[8] + 1
				end	
				Message(Game.GlobalTxt[569]..string.format(Game.NPCText[VITX + 110],k,Game.ItemsTxt[987].Name,Game.ItemsTxt[vItemNo].Name,vStrR))
			end	
		}		
		NPCTopic{
			CanShow = ||(mapvars.vOutNPCIndex == 12) and (mapvars.vChooseItemFlag01 == 1) and evt.All.Cmp("Inventory",984) and (Q.LetXiaoFangGo == "Done" or Q.LetXiaoFangGo == nil),
			Slot	= 1,
			Topic = "."..Game.ItemsTxt[984].Name..".",
			Ungive = function()
				local vItemNo,k = 984, 0
				local vStrR = vSyncCUXItemInfo(vItemNo,vars.vItem984SkillStr,15 + 10 * vars.vPassedGammaLevel,"2")
				local Answer = vMyQuestion(string.format(Game.NPCText[VITX + 81],vMaxCUXItemSkills,vStrR),"",0)
				if Answer == "" then
					return
				end
				k,vars.vItem984SkillStr = vSetupCUXItem(vItemNo,987,20000,Answer,vars.vItem984SkillStr,"2")
				vStrR,vars.vItem984SkillList,vars.vItem984SkillDesc = vSyncCUXItemInfo(vItemNo,vars.vItem984SkillStr,15 + 10 * vars.vPassedGammaLevel,"2")
				for i=0,Party.Count -1 do
					Game.CountItemBonuses(Party.PlayersIndexes[i])
				end	
				if (k > 0) then					
					vars.vGameInfo[8] = vars.vGameInfo[8] + 1
				end	
				Message(Game.GlobalTxt[569]..string.format(Game.NPCText[VITX + 110],k,Game.ItemsTxt[987].Name,Game.ItemsTxt[vItemNo].Name,vStrR))
			end	
		}
		NPCTopic{
			CanShow = ||(mapvars.vOutNPCIndex == 12) and (mapvars.vChooseItemFlag01 == 1) and evt.All.Cmp("Inventory",985) and (Q.LetXiaoFangGo == "Done" or Q.LetXiaoFangGo == nil),
			Slot	= 2,
			Topic = "."..Game.ItemsTxt[985].Name..".",
			Ungive = function()
				local vItemNo,k = 985, 0
				local vStrR = vSyncCUXItemInfo(vItemNo,vars.vItem985SkillStr,30,"4")
				local Answer = vMyQuestion(string.format(Game.NPCText[VITX + 81],vMaxCUXItemSkills,vStrR),"",0)
				if Answer == "" then
					return
				end
				k,vars.vItem985SkillStr = vSetupCUXItem(vItemNo,987,20000,Answer,vars.vItem985SkillStr,"4")
				vStrR,vars.vItem985SkillList,vars.vItem985SkillDesc = vSyncCUXItemInfo(vItemNo,vars.vItem985SkillStr,15 + 10 * vars.vPassedGammaLevel,"4")
				for i=0,Party.Count -1 do
					Game.CountItemBonuses(Party.PlayersIndexes[i])
				end	
				if (k > 0) then					
					vars.vGameInfo[8] = vars.vGameInfo[8] + 1
				end	
				Message(Game.GlobalTxt[569]..string.format(Game.NPCText[VITX + 110],k,Game.ItemsTxt[987].Name,Game.ItemsTxt[vItemNo].Name,vStrR))
			end		
		}
		NPCTopic{ --AZ ring
			CanShow = ||(mapvars.vOutNPCIndex == 12) and (mapvars.vChooseItemFlag01 == 1) and evt.All.Cmp("Inventory",986) and (Q.LetXiaoFangGo == "Done" or Q.LetXiaoFangGo == nil),
			Slot	= 3,
			Topic = "."..Game.ItemsTxt[986].Name..".",
			Ungive = function()
				local vItemNo,k = 986, 0
				local vStrR = vSyncCUXItemInfo(vItemNo,vars.vItem986SkillStr,30,"19",0)
				local Answer = vMyQuestion(string.format(Game.NPCText[VITX + 81],vMaxCUXItemSkills,vStrR),"",0)
				if Answer == "" then
					return
				end
				k,vars.vItem986SkillStr = vSetupCUXItem(vItemNo,987,20000,Answer,vars.vItem986SkillStr,"19")				
				vStrR,vars.vItem986SkillList,vars.vItem986SkillDesc = vSyncCUXItemInfo(vItemNo,vars.vItem986SkillStr,15 + 10 * vars.vPassedGammaLevel,"19",0)
				for i=0,Party.Count -1 do
					Game.CountItemBonuses(Party.PlayersIndexes[i])
				end	
				if (k > 0) then					
					vars.vGameInfo[8] = vars.vGameInfo[8] + 1
				end	
				Message(Game.GlobalTxt[569]..string.format(Game.NPCText[VITX + 110],k,Game.ItemsTxt[987].Name,Game.ItemsTxt[vItemNo].Name,vStrR))				
			end	
		}
	end	
	}
NPCTopic{ 
	CanShow = ||(mapvars.vOutNPCIndex == 12) and (Map.Name == "tkg09.odm") and (mapvars.vChooseItemFlag01 == 0),
	Slot 	= 4,
	Topic	= Game.NPCTopic[VITP + 161],
	Text	= Game.NPCText[VITX + 544],
}
NPCTopic{         -------tk07 --Huoyin                                 
	CanShow = ||(mapvars.vOutNPCIndex == 13) and (mapvars.vDifficulty07 == 0),
	Slot 	= 0,
	Topic	= vars.vMyGlobalTxt[6],
	Ungive = function()
		mapvars.vDifficulty07 = 1
		mapvars.vAliveRounds07 = 0
		ExitCurrentScreen()		
	end
	}	
NPCTopic{                      
	CanShow = ||(mapvars.vOutNPCIndex == 13) and (mapvars.vDifficulty07 == 0),
	Slot 	= 1,
	Topic	= vars.vMyGlobalTxt[7],
	Ungive = function()
		mapvars.vDifficulty07 = 2
		mapvars.vAliveRounds07 = 0
		ExitCurrentScreen()	
	end
	}	
NPCTopic{                      
	CanShow = ||(mapvars.vOutNPCIndex == 13) and (mapvars.vDifficulty07 == 0),
	Slot 	= 2,
	Topic	= vars.vMyGlobalTxt[8],
	Ungive = function()
		mapvars.vDifficulty07 = 3
		mapvars.vAliveRounds07 = 0
		ExitCurrentScreen()	
	end
	}		
Quest{  -------tk07 -- Ocean God 
	CanShow = ||(mapvars.vOutNPCIndex == 19) and (mapvars.vCreated94Group07 == 1) and (vCheckandMoveMonsters(94,1,500,1,Party.X, Party.Y,1) == 0) and(Q.ResurrectionAlpha == nil),
	"Kill100EnemyinTK07",		
	Quest = 1786,
	Slot = 0,
	Give = function()
		vars.vCivilLeftTK04 = 0		
		mapvars.vAliveRounds07 = 0
		mapvars.vDifficulty07 = 1
		mapvars.vMonKilled07 = 0
		evt.SetSprite{SpriteId = 708,Name = "v6fount1", Visible = true}	
		vClearMonsters("51,90,98")
		evt.SetSprite{SpriteId = 712,Name = "v6fount1", Visible = true}			
	end,	
	CheckDone = function()
		return (mapvars.vMonKilled07 >= 100) or (mapvars.vGiveUpGod07 >= 1)
	end,
	Done = function()
		vClearMonsters("90,91,92")
		Party.QBits[1825] = true
		evt.SetSprite{SpriteId = 708,Name = "planebd", Visible = true}
		evt.SetMonGroupBit(50, const.MonsterBits.Invisible, true)
		if mapvars.vMonKilled07 >= 100 then
			vars.vSoulBindingBonusValue = math.min(5 + math.floor(mapvars.vMonKilled07 / 5),500)
		else
			vars.vSoulBindingBonusValue = math.min(5 + math.floor(mapvars.vMonKilled07 / 10),500)
		end	
		vars.vSoulBindingBonus = {[const.Skills.Unarmed] = vars.vSoulBindingBonusValue,
								[const.Skills.Dodging] = vars.vSoulBindingBonusValue,
								[const.Skills.Staff] = vars.vSoulBindingBonusValue}
		vSyncSimpleDescInfo()
		vars.vGameInfo[8] = vars.vGameInfo[8] or 0 + math.min(math.floor(mapvars.vMonKilled07 / 100),10)
		for i=0,Party.Count -1 do
			Game.CountItemBonuses(Party.PlayersIndexes[i])
		end		
		vMyDone(4)
	end,
}
.SetTexts{
	Topic = Game.NPCTopic[29],
	Give =  string.format(Game.NPCText[VITX + 392],100), 
	Undone = string.format(Game.NPCText[VITX + 393],100),
	Done = Game.NPCText[VITX + 394],
	TopicDone = false,
}
Quest{  -------tk07 -- Ocean God 	
	CanShow = ||(mapvars.vOutNPCIndex == 19) and (Q.LetOceanGodLeave == "Given"),
	"ResurrectionAlpha",		
	Quest = 1785,
	Slot = 0,
	QuestItem = {
		{1369, Count = 20},  -- Soulgem 
		{1370, Count = 20},  -- Soulgem 
		{1371, Count = 20},  -- Soulgem	
			},
	Done = function()		
		vMyDone(4)
		evt.SetSprite{SpriteId = 711,Name = "plane01c", Visible = true}	
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 146],
	Give =  string.format(Game.NPCText[VITX + 395],vars.vMyNewNames[12],Game.ItemsTxt[1369].Name..", "..Game.ItemsTxt[1370].Name..", "..Game.ItemsTxt[1371].Name,20), 
	Undone = Game.NPCText[VITX + 396],
	Done = Game.NPCText[VITX + 397],
	TopicDone = false,
}	
NPCTopic{
	Slot	= 1,
	CanShow = ||(mapvars.vOutNPCIndex == 19) and (Q.Kill100EnemyinTK07 == "Done"),
	Topic	= string.format(Game.GlobalTxt[410],"[ "..Game.MapStats[221].Name.." ]"),
	Ungive	= function()
		ExitCurrentScreen()
		evt.MoveToMap{LookAngle = 1, Icon = 8, Name="tk04.odm"}
	end,
}
Quest{  -------tk07 -- BlackDragon 
	CanShow = ||(mapvars.vOutNPCIndex == 20) and (Q.Kill100EnemyinTK07 == "Done"),
	"LetOceanGodLeave",		
	Quest = 1787,
	Slot = 0,
	Exp =  10000,
	Gold = 10000,
	Give = function()
		Party.QBits[1825] = false
	end,	
	CheckDone = function()
		return (Q.ResurrectionAlpha == "Done")
	end,
	Done = function()
		vMyDone(4)	
		if (vars.vCanUsePassporttoCave == 1) then
			Message(Game.NPCText[VITX + 400])
		else
			Message(Game.NPCText[VITX + 400].."\n"..Game.NPCText[VITX + 288])
			Party.QBits[1789] = true
		end			
	end,
}	
.SetTexts{
	Topic = Game.NPCTopic[VITP + 147],
	Give =  string.format(Game.NPCText[VITX + 398],vars.vMyNewNames[3],vars.vMyNewNames[3]), 
	Undone = Game.NPCText[VITX + 399],
	TopicDone = false,
}
Quest{  -------tk06 -- BlackDragon 
	CanShow = ||(mapvars.vOutNPCIndex == 20) and (Map.Name == "tk06.odm"),
	"FindDragonRyan",		
	Quest = 1788,
	Slot = 1,
	Exp =  10000,
	Gold = 20000,	
	CheckDone = function()
		return (mapvars.vFindRyan06 == 1)
	end,
	Done = function()
		vars.vRemainDay[2][2] = Game.Time
		vMyDone(4)		
	end,
}	
.SetTexts{
	Topic = Game.NPCTopic[VITP + 145],
	Give =  Game.NPCText[VITX + 401],
	Undone = Game.NPCText[VITX + 402],
	Done = string.format(Game.NPCText[VITX + 403],vars.vRemainDay[2][1]),
	TopicDone = false,
}
Quest{ 
	CanShow = ||(mapvars.vOutNPCIndex == 20) and (Map.Name == "tk06.odm") and (Q.FindDragonRyan == "Done") and ((vCheckRemainDays(2) <= 0) or (vars.vConfirmSparkbyBD ~= 0)),
	"SaveDragonRyan",		
	Quest = 1791,
	Slot = 1,
	Exp =  10000,
	Gold = 20000,
	Give = function()	
		evt.Add{"Inventory",982}
	end,
	CheckDone = function()
		return (mapvars.vAskWinnertoHelp06 == 1)
	end,
	Done = function()
		Party.QBits[1798] = false
		vMyDone(4)	
	end,
}	
.SetTexts{
	Topic = Game.NPCTopic[VITP + 149],
	Give =  string.format(Game.NPCText[VITX + 407], "\n"),
	Undone = Game.NPCText[VITX + 408],
	Done = Game.NPCText[VITX + 409],
	After = Game.NPCText[VITX + 409],
}
NPCTopic{
	Slot	= 2,
	CanShow = ||(mapvars.vOutNPCIndex == 20) and (Q.FindDragonRyan == "Done") and (vCheckRemainDays(2) <= 0) and (Map.Name == "tk06.odm") and (mapvars.vCanEnterZJG06 ~= 1),
	Topic	= Game.NPCTopic[VITP + 10],
	Text	= string.format(Game.NPCText[VITX + 406],"\n"),
	Ungive	= function()
		mapvars.vCanEnterZJG06 = 1
		evt.All.Add{"HP", Value = 0}
		Party.QBits[1814] = true
	end,
}
NPCTopic{ 
	CanShow = ||(mapvars.vOutNPCIndex == 20) and (Q.SaveDragonRyan == "Done") and (Map.Name == "tk06.odm") and (vars.vTalkwithSparkinTK01 == 0),
	Slot	= 3,
	Topic	= vars.vMyNewNames[7]..vars.vMyGlobalTxt[11],
	Text	= Game.NPCText[VITX + 436],
	Ungive = function()
		evt.Add{"HP", Value = 0}
		vars.vConfirmSparkbyBD = 1
		Party.QBits[1797] = true 
	end	
}
NPCTopic{
	Slot	= 4,
	CanShow = ||(mapvars.vOutNPCIndex == 20) and (mapvars.vAskWinnertoHelp06 ~= 1) and (vars.vFindSparkinTKG08 > 0),
	Topic	= Game.NPCTopic[75],
	Text	= Game.NPCText[VITX + 437],
	Ungive = function()
		if not Party.QBits[1796] then
			evt.Add{"HP", Value = 0}
			Party.QBits[1796] = true
		end	
	end	
}
Quest{  -------tk09i -- Waerdelama 
	CanShow = ||(mapvars.vOutNPCIndex == 21),
	"Find4GameCDs",		
	Quest = 1792,
	Slot = 0,
	Exp =  10000,
	Gold = 20000,	
	CheckDone = function()
		for i =1,4 do
			if vars.vGetCDsStatus10i[i] == 0 then
				return false
			end	
		end
		return true
	end,
	Done = function()
		vMyDone(4)
		Party.QBits[1815] = true
	end,
}	
.SetTexts{
	Topic = Game.NPCTopic[VITP + 68],
	TopicGiven = Game.NPCTopic[29],
	Give =  Game.NPCText[VITX + 410],
	Undone = Game.NPCText[VITX + 411],
	Done = string.format(Game.NPCText[VITX + 412],"\n"),
	TopicDone = Game.NPCTopic[1437]..vars.vMyGlobalTxt[11],
	After = string.format(Game.NPCText[VITX + 412],"\n"),
}
NPCTopic{
	CanShow = ||(mapvars.vOutNPCIndex == 21) and (Party.QBits[1793]) and (Q.Find4GameCDs ~= "Done"),	
	Slot = 1,
	Topic	= Game.NPCTopic[VITP + 151],
	Text	= string.format(Game.NPCText[VITX + 414],vars.vMyNewNames[15],vCodeWStringtk10i),
	Ungive	= function()
		vars.vGivetheWaytoGames10i = 1	
	end,		
	}
NPCTopic{
	CanShow = ||(mapvars.vOutNPCIndex == 21) and (Q.Find4GameCDs == "Done"),	
	Slot = 2,
	Topic	= vars.vMyNewNames[47],
	Text	= string.format(Game.NPCText[VITX + 498],"\n"),		
	}	
NPCTopic{  ----- tk10i, SuolaSuo
	CanShow = ||(mapvars.vOutNPCIndex == 22) and (vars.vGivetheWaytoGames10i == 0)  and (vars.vCurrentIDtk10i == 1) and (vars.vGetCDsStatus10i[vars.vCurrentIDtk10i] == 0),
	Slot = 0,
	Topic	= Game.NPCTopic[VITP + 150],	
	Text	= string.format(Game.NPCText[VITX + 413],vars.vMyNewNames[16],vars.vMyNewNames[16],vars.vMyNewNames[15]),
	Ungive	= function()		
		Party.QBits[1793] = true
	end,
}	
NPCTopic{  
	CanShow = ||(mapvars.vOutNPCIndex == 22) and (vars.vGivetheWaytoGames10i == 0)  and (vars.vCurrentIDtk10i > 1) and (vars.vGetCDsStatus10i[vars.vCurrentIDtk10i] == 0),
	Slot = 0,
	Topic	= Game.NPCTopic[VITP + 150],
	Text	= string.format(Game.NPCText[VITX + 419],vars.vMyNewNames[16]),
}	
NPCTopic{   
	CanShow = ||(mapvars.vOutNPCIndex == 22) and (vars.vGivetheWaytoGames10i == 1) and (vars.vGetCDsStatus10i[vars.vCurrentIDtk10i] == 0) and (Party.QBits[1793]),	
	Slot = 1,
	Topic	= Game.NPCTopic[75],
	Ungive	= function()
		if vCheckandMoveMonsters(96,0) > 0 then
			Message(Game.NPCText[VITX + 382])
			return
		end
		if mapvars.vCanInputFlag10i == 0 then
			local Answer = vMyQuestion(string.format(Game.NPCText[VITX + 415],"CD"..tostring(vars.vAllIDsofCDtk10i[vars.vCurrentIDtk10i])),"",0)		
			if string.lower(Answer) ~= vCodeStringtk10i[vars.vAllIDsofCDtk10i[vars.vCurrentIDtk10i]] then
				Message(Game.NPCText[VITX + 417])
				vCreateMonster({670 + math.random(0,2)},{},{},6,96,1,80,0,0,0)
			else	
				vars.vGetCDsStatus10i[vars.vCurrentIDtk10i] = 1
				Party.AutonotesBits[725 + vars.vCurrentIDtk10i] = true
				local vFind = 0
				for i =1,4 do
					if vars.vGetCDsStatus10i[i] == 0 then
						vFind = vFind + 1
					end	
				end
				if vFind == 0 then
					Party.QBits[1793] = false
				end
				Message(string.format(Game.NPCText[VITX + 416],vars.vMyNewNames[15],4 - vFind))
			end	
			mapvars.vCanInputFlag10i = 1	
		end	
	end,		
	}
NPCTopic{  ----- tk10i, SuolaSuo
	CanShow = ||(mapvars.vOutNPCIndex == 22) and (vars.vGetCDsStatus10i[vars.vCurrentIDtk10i] == 1),
	Slot = 1,
	Topic	= Game.NPCTopic[38],
	Text	= Game.NPCText[VITX + 418],
}	
----------------------7th market,remain 2NPCs, ID 23, 24---------------
NPCTopic{
	CanShow = ||(mapvars.vOutNPCIndex == 23),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 45],
	Text	= string.format(Game.NPCText[VITX + 266],2000,8000),
}
NPCTopic{ -- Trade customize item
	CanShow = ||(mapvars.vOutNPCIndex == 23),
	Topic	= Game.NPCTopic[VITP + 43],
	Slot	= 1,
	Ungive	= function()
		if Party.Gold < 2000 then
			Message(Game.NPCText[125])
			return
		end	
		if not evt.All.Cmp("Inventory", 1383) then
			Message(Game.NPCText[VITX + 150])
			return
		end	
		local Answer = vMyQuestion(Game.NPCText[VITX + 121],"",0)
		local vn,vf = tonumber(Answer), 0
		if not vn then
		  vf = 0
		elseif ( vn > 0 )and(vn < #Game.ItemsTxt) then
			if (Game.ItemsTxt[vn].Value > 0) and (Game.ItemsTxt[vn].Value <= 8000) then				
				vf = 1
			end	
		end
		local VSTR = Game.NPCText[VITX + 136] --finished
		if vf == 1 then
			evt.Subtract("Inventory",1383)
			Party.Gold = Party.Gold - 2000
			evt.PlaySound(133)
			evt[0].Add{"Inventory", vn}	
			VSTR = VSTR.."1"
		else
			VSTR = VSTR.."0"	
		end
		Message(VSTR)
	end,
	}	
NPCTopic{
	CanShow = ||(mapvars.vOutNPCIndex == 24),
	Slot	= 0,
	Topic	= Game.ItemsTxt[1393].Name,
	Text	= Game.NPCText[VITX + 268],
}
NPCTopic{
	CanShow = || evt.All.Cmp("Inventory", 1393) and (mapvars.vOutNPCIndex == 24),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 43],
	Ungive	= function()
		evt.Subtract("Inventory", 1393)
		Party.Gold = Party.Gold + 3000
		evt.PlaySound(133)
	end,
}
NPCTopic{ ---XiaoFang
	CanShow = ||(mapvars.vOutNPCIndex == 25) and (vars.vTalkwithXiaoFang06 < 2) and (Q.LetXiaoFangGo == nil),
	Slot	= 0,
	Topic	= vars.vMyNewNames[63],
	Ungive	= function()
		if (not Party.QBits[1816]) then
			Party.QBits[1816] = true
			evt.Add{"HP", Value = 0}			
		end
		Message(string.format(Game.NPCText[VITX + 420],vars.vMyNewNames[63]))
	end
}
NPCTopic{
	CanShow = ||(mapvars.vOutNPCIndex == 25) and (vars.vTalkwithXiaoFang06 < 2),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 152],
	Text	= string.format(Game.NPCText[VITX + 421],vars.vMyNewNames[12],vars.vMyNewNames[63],vars.vMyNewNames[63]),
}
NPCTopic{
	CanShow = ||(mapvars.vOutNPCIndex == 25) and (Q.LetXiaoFangGo == "Given") and (vars.vTalkwithSparkinTK01 == 1),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 154],
	Text	= string.format(Game.NPCText[VITX + 439],vars.vMyNewNames[7],vars.vMyNewNames[63],"\n",vars.vMyNewNames[15]),
	Ungive	= function()
		vars.vTalkwithXiaoFang06 = 2
		evt.Add{"HP", Value = 0}
		Party.QBits[1817] = false
	end,
}

NPCTopic{  --MM6,7,8, Flower
	CanShow = || (mapvars.vOutNPCIndex == 26) and ((Party.AutonotesBits[739] and vars.vMM678FlowerSaved == 1) or not Party.AutonotesBits[739]),
	Slot	= 0,
	Topic	= Game.MapStats[208].Name,
	Text	= string.format(Game.NPCText[VITX + 58],"\n"),
}	
NPCTopic{  --MM6,7,8, Flower
	CanShow = || (mapvars.vOutNPCIndex == 26) and Party.AutonotesBits[739] and (vars.vMM678FlowerSaved ~= 1),
	Slot	= 0,
	Topic	= Game.NPCTopic[1643],
	Ungive	= function()
		local vStr, vRD = vars.vMyQuestInfo[9], vCheckRemainDays(6)
		if vars.vMM678FlowerSaved == 10 then
			if vRD > 0 then
				vStr = Game.GlobalTxt[561].."("..tostring(vRD)..")"
			else	
				vars.vMM678FlowerSaved = 1
				evt.SetSprite{SpriteId = 6356, Visible = true}
				evt.SetSprite{SpriteId = 7356, Visible = true}
				evt.SetSprite{SpriteId = 8356, Visible = true}
				return
			end	
		elseif Party.QBits[1833] then
			if evt.All.Cmp{"Inventory", 2174} then
				vars.vMM678FlowerSaved = 10
				evt.Subtract{"Inventory", 2174}
				Party.QBits[1833] = false			
				vars.vRemainDay[6][2] = Game.Time
				vStr = vars.vMyQuestInfo[10]
				vMyDone(3)	
			end
		end		
		Message(vStr)		
	end,
	}		
Quest{ --upgrade axe to level1
	CanShow = || (mapvars.vOutNPCIndex == 26) and  ((Party.AutonotesBits[739] and vars.vMM678FlowerSaved == 1) or not Party.AutonotesBits[739]),
	Slot	= 1,
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 17],1),
		Done = Game.NPCText[VITX + 61],
		Undone = string.format(Game.NPCText[VITX + 1],Game.ItemsTxt[1372].Name,Game.ItemsTxt[1369].Name,Game.ItemsTxt[1370].Name,Game.ItemsTxt[1371].Name,1,4000)
	},	
	QuestItem = {
		{1369, Count = 1},  -- Soulgem 
		{1370, Count = 1},  -- Soulgem 
		{1371, Count = 1},  -- Soulgem 
		{1372, Count = 1},  -- Axe(0) 
	},   
	Done = function()
		Game.Time = Game.Time + const.Day
		vars.vGameInfo[8] = vars.vGameInfo[8] + 1
	end,	
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 4000, 
	RewardItem = 1373,
}
Quest{ ----buy axe
	CanShow = || (mapvars.vOutNPCIndex == 26) and ((Party.AutonotesBits[739] and vars.vMM678FlowerSaved == 1) or not Party.AutonotesBits[739]),
	Slot	= 2,
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[1372].Name),
		Done = Game.NPCText[VITX + 63],
		Undone = Game.GlobalTxt[155]
	},
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 1600, 
	RewardItem = 1372,
}
NPCTopic{ -- Buy passport
	CanShow = || (mapvars.vOutNPCIndex == 26) and (not evt.All.Cmp("Inventory", 1364)) and (vars.vTalkwithProphet == 1 or Q.GetArmisticetreaty2 == "Done") and (Q.Savethesoul == "Done" or Q.KillBossTitan == "Done"), 
	Slot	= 3,
	Topic = string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[1364].Name),
	Ungive	= function()
		if Party.Gold < 1000 then
			Message(Game.GlobalTxt[155])
		else
			Party.Gold = Party.Gold - 1000
			evt.PlaySound(133)
			evt.Add("Inventory",1364)
			vars.vTalkwithProphet = 2
			Party.QBits[1818] = false
			Message(Game.NPCText[VITX + 75])
		end	
	end,	
}
NPCTopic{
	CanShow = || (vars.vGetRealDarkSorrow == 1) and (mapvars.vOutNPCIndex == 26) and ((Party.AutonotesBits[739] and vars.vMM678FlowerSaved == 1) or not Party.AutonotesBits[739]),
	Slot	= 4,
	Topic	= "[ "..Game.GlobalTxt[73]..Game.NPCTopic[731].." ]",
	Ungive = function()
		ExitCurrentScreen()
		evt.MoveToMap{X = 0,Y = 0,LookAngle = 1,Icon = 3,Name="tk06i.blv"}	
	end	
}	
NPCTopic{ --Dragon Ryan
	Slot	= 0,
	CanShow = ||(mapvars.vOutNPCIndex == 27) and (mapvars.VChooseRyan10i ~= 1),
	Topic	= Game.SpellsTxt[28].Name..":"..Game.ItemsTxt[982].Name,
	Ungive	= function()
		local vRDay = vCheckRemainDays(3)
		if (vRDay > 0) then
			Message(Game.GlobalTxt[561].."("..tostring(vRDay)..")")
			return
		end
		if vars.vUseItem982CNT < 5 then
			vars.vUseItem982CNT = 5
			vSyncSimpleDescInfo()
			vars.vRemainDay[3][2] = Game.Time
			Message(Game.GlobalTxt[569])
		else
			Message(Game.GlobalTxt[569])
		end	
	end,
}
NPCTopic{
	CanShow = || (mapvars.vOutNPCIndex == 27) and (Q.FindtheBookWroteByAlpha == "Given") and (vars.GivePageofBookFlag == 4) and (Map.Name == "tk10i.blv") and (mapvars.VChooseRyan10i == 0),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 163],
	Ungive	= function()
		Message(Game.NPCText[VITX + 491])
		mapvars.VChooseRyan10i = 1
	end,
}
NPCTopic{
	CanShow = ||(mapvars.vOutNPCIndex == 27) and (mapvars.VChooseRyan10i == 1) and (Map.Name == "tk10i.blv") and (Q.Findthe5thPage == nil),
	Slot	= 2,
	Topic	= vars.vMyGlobalTxt[9],
	Ungive	= function()
		mapvars.VChooseRyan10i = 2
	end,
}
NPCTopic{
	CanShow = ||(mapvars.vOutNPCIndex == 27) and (mapvars.VChooseRyan10i == 1) and (Map.Name == "tk10i.blv") and (Q.Findthe5thPage == nil),
	Slot	= 3,
	Topic	= vars.vMyGlobalTxt[10],
	Ungive	= function()
		mapvars.VChooseRyan10i = 0
	end,
}
Quest{   
	CanShow = ||(mapvars.vOutNPCIndex == 27) and (mapvars.VChooseRyan10i == 2) ,
	"Findthe5thPage",		
	Quest = 1813,
	Slot = 1,
	Exp =  10000,
	Gold = 20000,	
	QuestItem = {
		{1369, Count = 5},  -- Soulgem 
		{1370, Count = 5},  -- Soulgem 
		{1371, Count = 5},  -- Soulgem 
		{987, Count = 1},  -- Axe(0) 
	}, 				
	Done = function()
		vMyDone(4)	
	end,
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 163],
	Give = Game.NPCText[VITX + 492],
	Undone = Game.NPCText[VITX + 396],
	Done = Game.NPCText[VITX + 493],
	After = Game.NPCText[VITX + 493],
	TopicDone = Game.NPCTopic[VITP + 163],
}
NPCTopic{  -- Olin
	CanShow = || (mapvars.vOutNPCIndex == 28) and (Q.FindthelittleTitan == nil),
	Slot 	= 0,
	Topic	= Game.NPCTopic[VITP + 4],
	Text	= Game.NPCText[VITX + 23],
	}
NPCTopic{ -- Buy mace 
	CanShow = || (mapvars.vOutNPCIndex == 28),
	Slot 	= 1,
	Topic = string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[1378].Name),
	Ungive	= function()
		local vRes = vMyQuestion(string.format(Game.NPCText[VITX + 24],1000,vNPCOutNameLists[3]),"y",1000)
		if (vRes == "") then
			evt.Add("Inventory",1378)
		end	
	end,	
}
NPCTopic{ --Alpha
	CanShow = || (mapvars.vOutNPCIndex == 29), 
	Slot 	= 0,
	Topic = Game.NPCTopic[VITP + 164],
	Ungive	= function()
		if Party.QBits[1836] then
			local vstr = ""
			for i = 1, 5 do
				if mapvars.vVisitInfo09[i] < 2 then
					vstr = vstr..tostring(i).."."
				end
			end
			if vstr == "" then	
				mapvars.MonsterChoosedandInfo09[7], mapvars.MonsterChoosedandInfo09[9] = 2 ,1
				Party.QBits[1836], Party.QBits[1838] = false, true
				evt.All.Add{"HP", Value = 0}
				mapvars.vDeadCount09 = mapvars.vDeadCount09 + 1
				vMyDone(4)
				Message(Game.NPCText[VITX + 545])
			else
				Message(string.format(mapvars.vPagesContents09[6],vstr))
			end	
		elseif mapvars.MonsterChoosedandInfo09[7] == 0 then 
			Party.QBits[1836] = true
			mapvars.MonsterChoosedandInfo09[7] = 1
			evt.Add{"HP", Value = 0}
			Message(string.format(Game.NPCText[VITX + 541],"\n","\n"))
		elseif mapvars.MonsterChoosedandInfo09[7] == 2 then 
			Message(Game.NPCText[VITX + 545])
		end	
	end,	
}
NPCTopic{
	CanShow = ||(mapvars.vOutNPCIndex == 29),
	Slot = 1,
	Topic = Game.GlobalTxt[80],
	Ungive	= function()
		mapvars.vGetAlphainfo09 = -1
		ExitCurrentScreen()
	end,
}
local function vMonChallenge(Qflag, Px, Py, Tf, Sf, jf)
	Tf = Tf or 10
	Sf = Sf or 3
	jf = jf or 6
	if Qflag == 1 then
		if vCheckandMoveMonsters(96, 1) > 0 then
			Message(Game.NPCText[VITX + 382])
		else
			for _, a in Party do
				a.HP = a.FullHP
				a.SkillPoints = a.SkillPoints + 50
				a.AgeBonus = 0
				a.HP = a:GetFullHP()
				a.SP = a:GetFullSP()
				for i in a.Conditions do
					a.Conditions[i] = 0
				end
			end
			vMyAllAddStatBonus(50)
			vMyAllAddResBonus(500)
			table.remove(mapvars.MonsterList109,mapvars.MonsterChoosedandInfo09[3])
			table.remove(mapvars.MonsterList109,mapvars.MonsterChoosedandInfo09[2])
			vPartyStronger(1)
			Qflag = 2
			if (#mapvars.MonsterList109 == 0) and (jf > 5) then
				mapvars.vDeadCount09 = mapvars.vDeadCount09 + 1
				vMyDone(4)
				Qflag = 0				
				Message(Game.NPCText[733].."("..Game.GlobalTxt[131]..":"..tostring(mapvars.vDeadCount09)..")")
				mapvars.vVisitInfo09[7] = 0
			end
			if Party.QBits[1836] then
				Message(string.format(Game.NPCText[VITX + 542], "\n"..mapvars.vPagesContents09[mapvars.MonsterChoosedandInfo09[6]].."\n"))
				mapvars.MonsterChoosedandInfo09[6] = mapvars.MonsterChoosedandInfo09[6] + 1
			end	
		end
	elseif Qflag == 0 or (Qflag == 2 and jf > 5) then
		local vMStr = ""
		if (#mapvars.MonsterList109 == 0) then
			vGetMonsterList(Tf, Sf)
		end	
		for i = 1, #mapvars.MonsterList109 - 1 do
			j = mapvars.MonsterList109[i]
			vMStr = vMStr..tostring(i).."."..Game.MonstersTxt[j].Name..","
		end
		vMStr = vMStr..tostring(#mapvars.MonsterList109).."."..Game.MonstersTxt[mapvars.MonsterList109[#mapvars.MonsterList109]].Name	
		local Answer = vMyQuestion(string.format(vars.vTK01iStrings[12],"\n"..vMStr..".\n"),"",0)
		local vlast = vMySplit(Answer,{"-",","})
		j, k = tonumber(vlast[1]), tonumber(vlast[2])
		if j and k and #vlast == 2 and j <= #mapvars.MonsterList109 and j > 0 and k > 0 and k <= #mapvars.MonsterList109 then
			mapvars.MonsterChoosedandInfo09[2], mapvars.MonsterChoosedandInfo09[3] = math.min(j,k), math.max(j,k)
			XYZ(Party, mapvars.vLocList09[jf][1], mapvars.vLocList09[jf][2], 800)
			vCreateMonMatrix(mapvars.MonsterList109[mapvars.MonsterChoosedandInfo09[2]], Party.X+mapvars.MonsterChoosedandInfo09[4], Party.Y+mapvars.MonsterChoosedandInfo09[4], Party.Z, 96, mapvars.MonsterChoosedandInfo09[5], 0, 1)
			vCreateMonMatrix(mapvars.MonsterList109[mapvars.MonsterChoosedandInfo09[3]], Party.X+mapvars.MonsterChoosedandInfo09[4], Party.Y-mapvars.MonsterChoosedandInfo09[4], Party.Z, 96, mapvars.MonsterChoosedandInfo09[5], 0)
			vCreateMonMatrix(mapvars.MonsterList109[mapvars.MonsterChoosedandInfo09[2]], Party.X-mapvars.MonsterChoosedandInfo09[4], Party.Y+mapvars.MonsterChoosedandInfo09[4], Party.Z, 96, mapvars.MonsterChoosedandInfo09[5], 0)
			vCreateMonMatrix(mapvars.MonsterList109[mapvars.MonsterChoosedandInfo09[3]], Party.X-mapvars.MonsterChoosedandInfo09[4], Party.Y-mapvars.MonsterChoosedandInfo09[4], Party.Z, 96, mapvars.MonsterChoosedandInfo09[5], 0)
			vCreateMonMatrix(144, Party.X, Party.Y, Party.Z, 97, mapvars.MonsterChoosedandInfo09[5], 0, 1)
			evt.SetMonGroupBit(96, const.MonsterBits.Hostile, true)
			Qflag = 1
			ExitCurrentScreen()
		end
	elseif (Qflag == 2 and jf < 6) then
		Message(Game.GlobalTxt[640])
	else
		Message(Game.GlobalTxt[521])
	end
	return Qflag	
end	
NPCTopic{  ---- HV Objects
	CanShow	= ||(mapvars.vOutNPCIndex == 30) and Party.QBits[1836],
	Slot	= 0,
	Topic	= Game.NPCTopic[1313]..vars.vMyGlobalTxt[11],
	Ungive	= function()
		local j, k = mapvars.MonsterChoosedandInfo09[1], 0
		mapvars.vVisitInfo09[j] = vMonChallenge(mapvars.vVisitInfo09[j], mapvars.vLocList09[j][1], mapvars.vLocList09[j][2], 0, 0, j)
	end	
}
NPCTopic{ ---AZMDN
	CanShow = ||(mapvars.vOutNPCIndex == 31),
	Slot	= 0,
	Topic	= Game.NPCTopic[504],
	Ungive	= function()
		Message(mapvars.vPagesContents09[7])
	end,
}
NPCTopic{ --- Dragon
	CanShow = ||(mapvars.vOutNPCIndex == 32),
	Slot = 0,
	Topic = Game.NPCTopic[VITP + 68],
	Ungive	= function()
		if mapvars.MonsterChoosedandInfo09[8] < 2 and mapvars.MonsterChoosedandInfo09[12] == 0 then
			if not Party.QBits[1837] then
				mapvars.MonsterChoosedandInfo09[8] = 1
				Party.QBits[1837] = true
				evt.Add{"HP", Value = 0}
			end	
			Message(string.format(Game.NPCText[VITX + 546],"\n"))
		elseif mapvars.MonsterChoosedandInfo09[12] > 0 then
			mapvars.MonsterChoosedandInfo09[12] = 2
			mapvars.MonsterChoosedandInfo09[8] = 2
			Party.QBits[1837] = false
			evt.Add{"Inventory", 975}
			evt.Add{"HP", Value = 0}
			vars.vUseItem975CNT = 5
			vSyncSimpleDescInfo()
			evt.SetSprite{SpriteId = 933, Name="tk3vdrg1", Visible = true}
			Message(mapvars.vPagesContents09[12])			
		end	
	end,
}
NPCTopic{ -- Dragon
	Slot	= 0,
	CanShow = ||(mapvars.vOutNPCIndex == 32) and (mapvars.MonsterChoosedandInfo09[8] == 2) and (not Party.QBits[1837]),
	Topic	= Game.SpellsTxt[28].Name..":"..Game.ItemsTxt[975].Name,
	Ungive	= function()
		local vRDay = math.floor((Game.Time - mapvars.vReset975CNTTime09)/const.Day)
		if vRDay < 7 then
			Message(Game.GlobalTxt[561].."("..tostring(7 - vRDay)..")")
			return
		end
		if vars.vUseItem975CNT < 5 then
			vars.vUseItem975CNT = 5
			vSyncSimpleDescInfo()
			mapvars.vReset975CNTTime09 = Game.Time
			Message(Game.GlobalTxt[569])
		else
			Message(Game.GlobalTxt[569])
		end	
	end,
}
NPCTopic{  ---Mihai
	CanShow = || (mapvars.vOutNPCIndex == 33),
	Slot 	= 0,
	Topic	= Game.NPCTopic[504],
	Text	= string.format(Game.NPCText[VITX + 549],"\n"),
}
NPCTopic{  ---- Mihai
	CanShow	= ||(mapvars.vOutNPCIndex == 33) and (mapvars.MonsterChoosedandInfo09[9] > 0) and (mapvars.vVisitInfo09[7] == 0),
	Slot	= 1,
	Topic	= Game.NPCTopic[1313].."-"..vars.vMyGlobalTxt[6]..vars.vMyGlobalTxt[11],
	Ungive	= function()
		mapvars.MonsterList109 = {}
		mapvars.vVisitInfo09[7] = 1
	end
}
NPCTopic{  ---- Mihai
	CanShow	= ||(mapvars.vOutNPCIndex == 33) and (mapvars.MonsterChoosedandInfo09[9] > 0) and (mapvars.vVisitInfo09[7] == 0),
	Slot	= 2,
	Topic	= Game.NPCTopic[1313].."-"..vars.vMyGlobalTxt[7]..vars.vMyGlobalTxt[11],
	Ungive	= function()
		mapvars.MonsterList109 = {}
		mapvars.vVisitInfo09[7] = 2
	end
}
NPCTopic{  ---- Mihai
	CanShow	= ||(mapvars.vOutNPCIndex == 33) and (mapvars.vVisitInfo09[7] == 1),
	Slot	= 1,
	Topic	= vars.vMyGlobalTxt[6]..vars.vMyGlobalTxt[11],
	Ungive	= function()
		mapvars.vVisitInfo09[6] = vMonChallenge(mapvars.vVisitInfo09[6], mapvars.vLocList09[6][1], mapvars.vLocList09[6][2], 0, 0)
	end
}
NPCTopic{  ---- Mihai
	CanShow	= ||(mapvars.vOutNPCIndex == 33) and (mapvars.vVisitInfo09[7] == 2),
	Slot	= 2,
	Topic	= vars.vMyGlobalTxt[7]..vars.vMyGlobalTxt[11],
	Ungive	= function()
		mapvars.vVisitInfo09[6] = vMonChallenge(mapvars.vVisitInfo09[6], mapvars.vLocList09[6][1], mapvars.vLocList09[6][2], 1, 3)
	end
}
NPCTopic{  ---Mihai
	CanShow = || (mapvars.vOutNPCIndex == 33) and (mapvars.vVisitInfo09[7] > 0),
	Slot 	= 3,
	Topic	= vars.vMyGlobalTxt[10],
	Ungive	= function()
		local Res = vMyQuestion(vRecTxt[6],"y",0)
		if Res == "" then
			mapvars.vVisitInfo09[6] = 0
			mapvars.vVisitInfo09[7] = 0
			mapvars.MonsterList109 = {}
			vClearMonsters()
			ExitCurrentScreen()
		end
	end
}
NPCTopic{  ---Flower In Cave
	CanShow = || (mapvars.vOutNPCIndex == 34) and (vars.vMM678FlowerSaved == 0 and Party.AutonotesBits[739]) and (not evt.All.Cmp{"Inventory",2174}),
	Slot 	= 0,
	Topic = Game.NPCTopic[VITP + 62],
	Ungive	= function()
		evt.GiveItem(1,0,2174)
		Message(Game.NPCText[VITX + 532])		
	end
}
NPCTopic{ ---Baigujing
	CanShow = || (mapvars.vOutNPCIndex == 35),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 148],
	Text	= string.format(Game.NPCText[VITX + 36]..vRecTxt[3].."\n"..vRecTxt[8],Game.GlobalTxt[205],"\n"..Game.NPCText[VITX + 126], 3, 5000),
	}
NPCTopic{ ---Baigujing	
	CanShow = || (mapvars.vOutNPCIndex == 35),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 43],
	Ungive	= function()
		local vPNum = vCheckRemainDays(7)
		if vCheckRemainDays(7) > 0 then
			Message(Game.GlobalTxt[561].."("..tostring(vPNum)..")")
			return
		end
		local Answer, vStr = vMyQuestion(vRecTxt[2], "", 0), {}
		local vlast = vMySplit(Answer)
		if (Answer == "") or (Answer == "0") or #vlast < 2 then		
			return
		end
		if vMyChekandSubGolds(5000) ~= "" then
			return
		end			
		local j = tonumber(vlast[1]) - 1	
		if j and j >= 0 and j < Party.Count then
			local vTarget = Party[j]
			vPNum = 0
			for i = 2, math.min(4, #vlast) do
				local j = tonumber(vlast[i])
				if j and vTarget.Skills[j] > 0 then
					table.insert(vStr,Game.SkillNames[j])
					local vskills, vmastery = SplitSkill(vTarget.Skills[j])		
					vPNum = vPNum + math.min(MF.GetSkillLevelSkillpoints(vskills), 6000)
					vTarget.Skills[j] = 0
				end	
			end
			vTarget.SkillPoints = vTarget.SkillPoints + vPNum
		end
		if #vStr > 0 then			
			vars.vRemainDay[7][2] = Game.Time
			Message(string.format(vRecTxt[9],vlast[1],table.concat(vStr,","),vPNum))
		else
			Message(Game.GlobalTxt[569])
		end	
	end	
}
NPCTopic{ ---Baigujing
	CanShow = || (mapvars.vOutNPCIndex == 35),
	Slot	= 2,
	Topic	= Game.NPCTopic[1662],
	Text	= Game.NPCText[VITX + 425],
}
NPCTopic{ ---MM678 Crystal
	CanShow = || (mapvars.vOutNPCIndex == 36),
	Slot	= 0,
	Topic	= Game.MapStats[230].Name,
	Text	= string.format(Game.NPCText[VITX + 432],"\n",Game.MapStats[230].Name,"\n",vars.vMyNewNames[66]),
}

local vClassIDs = {[2]=true,[4]=true,[6]=true,[14]=true,[16]=true,[18]=true,[22]=true,[30]=true,[38]=true,[40]=true,[42]=true,[46]=true,[48]=true,[50]=true,[54]=true,[64]=true,[66]=true,[70]=true,[72]=true,[74]=true,[80]=true,[82]=true,[88]=true,[90]=true,[94]=true,[102]=true,[114]=true,[116]=true,[118]=true}
local function vGetClassName()	
	local vStr = ""
	for i,v in pairs(vClassIDs) do
		vStr = vStr..i.."."..Game.ClassNames[i]..". "
	end
	vStr = vStr.."120."..Game.ClassNames[120]..". 0."..vars.vMyGlobalTxt[24].."."
	return vStr
end
NPCTopic{ ---Crystal tkg09
	CanShow = || (mapvars.vOutNPCIndex == 37),
	Slot	= 0,
	Topic	= string.format(vRecTxt[1],Game.GlobalTxt[41]),
	Ungive	= function()
		Message(string.format(vRecTxt[3],Game.GlobalTxt[41],"\n"..vGetClassName().."\n"..vRecTxt[4]))
	end, 
}
NPCTopic{  ---Crystal tkg09
	CanShow = || (mapvars.vOutNPCIndex == 37),
	Slot 	= 1,
	Topic = Game.NPCTopic[VITP + 26],
	Ungive	= function()
		local Answer = vMyQuestion(vRecTxt[2], "", 0)
		local vlast = vMySplit(Answer)
		if (Answer == "") or #vlast < 2 then		
			return
		end
		local j, vs = tonumber(vlast[1]) - 1, 0
		if j and j >= 0 and j < Party.Count then		
			local k = tonumber(vlast[2])
			if vClassIDs[k] or k == 120 or k == 0 then
				local Char = Party[j]
				if k > 0 then Char.Class = k end
				for k1,v1 in Char.Skills do
					vs = GetMaxAvailableSkill(Char, k1)
					Char.Skills[k1] = vs > 0 and JoinSkill(20, vs) or 0
				end
				evt[j].Add{"HP", Value = 0}			
				Message(Game.GlobalTxt[569])									
			end
		end
	end,	
}
NPCTopic{ ---Tree tkg09
	CanShow = || (mapvars.vOutNPCIndex == 38),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 168],
	Text	= Game.NPCText[VITX + 550],	
}
NPCTopic{ ---Tree tkg09
	CanShow = || (mapvars.vOutNPCIndex == 38),
	Slot	= 1,
	Topic	= Game.GlobalTxt[112],
	Ungive	= function()
		if (Game.Time - mapvars.MonsterChoosedandInfo09[13]) / const.Day < 1 then
			Message(Game.GlobalTxt[561])
			return
		end	
		local vi = math.random(29,31)
		local vRes = vMyQuestion(string.format(evt.str[28],evt.str[vi]),evt.str[vi + 3],0)
		if (vRes == "") then
			evt.All.Add{"HP", Value = 0}		
			for i = 0,Party.Count - 1 do
				Party[i].SkillPoints = Party[i].SkillPoints + 100
			end		
			Message(Game.GlobalTxt[640].." +100 "..Game.GlobalTxt[207])
		else
			Message(Game.GlobalTxt[641])
		end	
		mapvars.MonsterChoosedandInfo09[13] = Game.Time
	end,
}
NPCTopic{  ---Crystal tkg09 spell
	CanShow = || (mapvars.vOutNPCIndex == 39),
	Slot 	= 0,
	Topic = Game.NPCTopic[1253],
	Ungive	= function()
		local vRes = vMyQuestion(vRecTxt[5], "1", 0)
		if (vRes == "") then
			for j = 0,Party.Count - 1 do
				for j1 = 0,8 do
					vMySpellCheck(j1,j,0,4)
				end
			end
			evt.All.Add{"HP", Value = 0}			
			Message(Game.GlobalTxt[569])
		end	
	end,	
}
NPCTopic{ ---YeFan tkg09
	CanShow = || (mapvars.vOutNPCIndex == 40),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 169],
	Text	= string.format(Game.NPCText[VITX + 551], "\n")	
}
NPCTopic{ 
	CanShow = || (mapvars.vOutNPCIndex == 40) and (mapvars.MonsterChoosedandInfo09[8] < 2),
	Slot	= 1,
	Topic	= Game.NPCTopic[19],
	Ungive	= function()
		local vstr = ""
		if mapvars.MonsterChoosedandInfo09[10] == 0 then
			Party.QBits[1839] = true
			mapvars.MonsterChoosedandInfo09[10] = 1
			vstr = string.format(Game.NPCText[VITX + 552], "\n"..mapvars.vPlayFinal09.."\n")
		elseif mapvars.MonsterChoosedandInfo09[10] == 1 then
			vstr = string.format(Game.NPCText[VITX + 552], "\n"..mapvars.vPlayFinal09.."\n")
		elseif mapvars.MonsterChoosedandInfo09[10] >= 2 then
			Party.QBits[1839] = false
			vstr = mapvars.vPagesContents09[13]
			mapvars.MonsterChoosedandInfo09[10] = 3
			evt.Add{"HP", Value = 0}
		end
		Message(vstr)
	end,
}
NPCTopic{ ---YeFan tkg09
	CanShow = || (mapvars.vOutNPCIndex == 40) and Party.QBits[1837],
	Slot	= 2,
	Topic	= Game.NPCTopic[789],
	Ungive	= function()
		if mapvars.MonsterChoosedandInfo09[10] < 3 then
			Message(mapvars.vPagesContents09[15])
			return
		end
		Message(mapvars.vPagesContents09[14])
		mapvars.MonsterChoosedandInfo09[12] = 1
	end,
}
NPCTopic{  ---- tkg09 Book
	CanShow	= ||(mapvars.vOutNPCIndex == 41),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 46],
	Ungive	= function()
		if mapvars.vVisitInfo09[8] == -1 then
			if vCheckandMoveMonsters(98, 1) > 0 then
				Message(Game.NPCText[VITX + 382])
			else
				mapvars.vVisitInfo09[8] = 20
				evt.Add{"HP", Value = 0}
				Message(mapvars.vPagesContents09[16])
			end	
		elseif mapvars.vVisitInfo09[8] == 0 then 	
			local Res1, Res2 = vMyQuestion(string.format(vRecTxt[7],"\n1."..Game.MonstersTxt[664].Name.."*3\n2."..Game.MonstersTxt[665].Name.."*2\n3."..Game.MonstersTxt[666].Name.."*1\n"),"1,2,3",0)
			if Res1 == "" then
				vCreateMonster({663 + tonumber(Res2)},{},{},4 - tonumber(Res2),98, 0, 1000)
				mapvars.vVisitInfo09[8] = -1
			end
		else
			Message(mapvars.vPagesContents09[16])	
		end	
	end
}
------------Begin InDoor NPC ---------------------
QuestNPC = vars.vIndoorNPCID
vClearNPCTopic(QuestNPC)
NPCTopic{  --prophet,friend!
	CanShow	= ||(mapvars.vNPCIndex == 1) and (not Party.AutonotesBits[722]),
	Slot 	= 0,
	Topic	= "-"..Game.NPCTopic[1793].."-",
	Ungive	= function()
		if Party.QBits[1809] then
			Party.QBits[1809] = false
			Party.Gold = Party.Gold + 2000
			evt.PlaySound(133)
			Party.AutonotesBits[722] = true	
			Message(Game.NPCText[VITX + 85])
			evt.Add{"HP", Value = 0}
		end	
	end	
	}
NPCTopic{ -- hint
	CanShow	= ||(mapvars.vNPCIndex == 1) and Party.AutonotesBits[722],
	Slot 	= 0,
	Topic = Game.NPCTopic[1359],
	Ungive	= function()
		vars.vTalkwithProphet = 1	
		if (Q.GetArmisticetreaty2 ~= "Done") then	
			if (Party.Gold < 100) then
				Message(Game.NPCText[VITX + 40].." (100)")
				return
			else			
				Party.Gold = Party.Gold - 100
				evt.PlaySound(133)
			end	
		end	
		local vStr = Game.NPCText[VITX + 85]
		if (Q.KillBossTitan ~= "Done") and (Q.Savethesoul ~= "Done") then
			vStr = Game.NPCText[VITX + 89]  --base 2947
		elseif (not evt.All.Cmp("Inventory", 1364) and (Q.GetArmisticetreaty2 ~= "Done")) or (Q.FindthelittleTitan ~= "Done") then					
			vStr = Game.NPCText[VITX + 74] 
		elseif (mapvars.vBattleVisible01 == 1) and (mapvars.vOpenFire01 ~= 1) and (Q.FindthelittleTitan == "Done") then
			vStr = Game.NPCText[VITX + 87] 
			Party.QBits[1819] = false
		elseif (Q.GetArmisticetreaty2 == "Given" ) and (mapvars.vOpenFire01 == 1) and (not evt.All.Cmp("Inventory", 1366)) then
			vStr = Game.NPCText[VITX + 6]  -- G
		elseif (Q.GetArmisticetreaty2 == "Done") and (Map.Name == "tk01.odm") and (mapvars.vGotoOtherMap01 ~= 1) then
			vStr = Game.NPCText[VITX + 86]
			Party.AutonotesBits[738] = true
		elseif (mapvars.vGotoOtherMap01 == 1) and (Q.RecaptureStrategicLocations ~= "Done") then
			vStr = Game.NPCText[VITX + 464]
		elseif (Q.RecaptureStrategicLocations == "Done") and (Q.RepairQiQiCruiser ~= "Done") then
			vStr = Game.NPCText[VITX + 465]	
		elseif (Q.RepairQiQiCruiser == "Done") and (vars.vDeadCNTintk08i < 0) then
			vStr = Game.NPCText[VITX + 466]
		elseif (vars.vDeadCNTintk08i >= 0) and (vars.ProtectionArrayatTK07 < 2) then
			vStr = Game.NPCText[VITX + 467]
		elseif (vars.ProtectionArrayatTK07 >= 2) and (Q.LetOceanGodLeave ~= "Done") then
			vStr = string.format(Game.NPCText[VITX + 468],"\n")
		elseif (Q.LetOceanGodLeave == "Done") and (Q.Find4GameCDs == nil) then
			vStr = Game.NPCText[VITX + 469]
		elseif (Q.Find4GameCDs ~= "Done") then
			vStr = string.format(Game.NPCText[VITX + 507],vars.vMyNewNames[15])	
		elseif (Q.Find4GameCDs == "Done") and (vars.vFindSparkinTKG08 < 1) then
			vStr = string.format(Game.NPCText[VITX + 470],vars.vMyNewNames[15],vars.vMyNewNames[15],vars.vMyNewNames[15])
		elseif (vars.vFindSparkinTKG08 >= 1) and (Q.LetXiaoFangGo ~= "Done") then
			vStr = string.format(Game.NPCText[VITX + 471],vars.vMyNewNames[16],vars.vMyNewNames[63],vars.vMyNewNames[63])
		elseif Q.LetXiaoFangGo == "Done" and mapvars.vCanGoTKG0901 ~= 1 then
			if Q.GettheContentofAlphaBook == "Done" then
				mapvars.vCanGoTKG0901 = 1
				if not Party.QBits[1835] then
					Party.QBits[1835] = true		
					evt.Add{"HP",Value = 0}
				end			
				vStr = string.format(Game.NPCText[VITX + 543],"\n","\n")
			else
				vStr = vars.vTK01iStrings[13]
			end
		elseif mapvars.vCanGoTKG0901 > 0 then
			vStr = string.format(Game.NPCText[VITX + 543],"\n","\n")
		end	
		Message(vStr)
	end,	
}
NPCTopic{ -- lost item
	CanShow	= ||(mapvars.vNPCIndex == 1) and (Q.LetXiaoFangGo ~= "Done" or Q.FindtheBookWroteByAlpha ~="Done") and Party.AutonotesBits[722],
	Slot 	= 2,
	Topic	= Game.NPCTopic[889],
	Ungive	= function()
		local vLostNeed = 0 
		local vLostItemslist = {1367,1366,1385,1394,1395,1396,1397,1398,1399,1400,1391,986,980} --SeeInv, Letter, Bone,1--7Start,StarHeart
		if (Q.KillBossTitan == "Given" or Q.Savethesoul == "Given") and Q.Savethesoul ~= "Done" and Q.KillBossTitan ~= "Done" and (not evt.All.Cmp("Inventory", 1367)) and (mapvars.vBuyPotion01 ==1) then
			vLostNeed = 1
		elseif (Q.GetArmisticetreaty2 == "Given" ) and (mapvars.vOpenFire01 == 1) and (not evt.All.Cmp("Inventory", 1366)) and (vars.vLostItemID[2][1] == 1) then
			vLostNeed = 2
		elseif (Q.Rebuild5thMagicFire == "Given") and (not evt.All.Cmp("Inventory", 1385)) and (vars.vLostItemID[3][1] == 1) then
			vLostNeed = 3
		elseif (Q.FindThingsonPrinceHanscom == "Given") and (not evt.All.Cmp("Inventory", 1394)) and (vars.vLostItemID[4][1] == 1) then
			vLostNeed = 4	
		elseif (Q.FindThingsonPrinceHanscom == "Given") and (not evt.All.Cmp("Inventory", 1395)) and (vars.vLostItemID[5][1] == 1) then
			vLostNeed = 5	
		elseif (Q.FindThingsonPrinceHanscom == "Given") and (not evt.All.Cmp("Inventory", 1396)) and (vars.vLostItemID[6][1] == 1) then
			vLostNeed = 6	
		elseif (Q.FindThingsonPrinceHanscom == "Given") and (not evt.All.Cmp("Inventory", 1397)) and (vars.vLostItemID[7][1] == 1) then
			vLostNeed = 7	
		elseif (Q.FindThingsonPrinceHanscom == "Given") and (not evt.All.Cmp("Inventory", 1398)) and (vars.vLostItemID[8][1] == 1) then
			vLostNeed = 8	
		elseif (Q.FindThingsonPrinceHanscom == "Given") and (not evt.All.Cmp("Inventory", 1399)) and (vars.vLostItemID[9][1] == 1) then
			vLostNeed = 9	
		elseif (Q.FindThingsonPrinceHanscom == "Given") and (not evt.All.Cmp("Inventory", 1400)) and (vars.vLostItemID[10][1] == 1) then
			vLostNeed = 10					
		elseif (Q.FindStarheartfor7stars == "Given") and (not evt.All.Cmp("Inventory", 1391)) and (vars.vLostItemID[11][1] == 1) then
			vLostNeed = 11
		elseif (vars.vDeadCNTintk08i >= 0) and (not evt.All.Cmp("Inventory", 986)) and (vars.vLostItemID[12][1] == 1) then
			vLostNeed = 12	
		elseif (Q.FindtheBookWroteByAlpha == "Given") and (vars.GivePageofBookFlag >= 5) and (not evt.CheckItemsCount{MinItemIndex = 980,MaxItemIndex = 980, Count = 5}) then
			vLostNeed = 13				
		end
		if vLostNeed == 0 then
			Message(Game.NPCText[VITX + 38])
		else
			local vID, vIV = vLostItemslist[vLostNeed], math.abs(vars.vLostItemID[vLostNeed][2])
			if vMyQuestion(string.format(Game.NPCText[VITX + 37],Game.ItemsTxt[vID].Name,vIV),"1",vIV) == "" then
				evt.Add("Inventory",vID)
				vars.vLostItemID[vLostNeed][1] = -1 * vID
			end				
		end	
	end,	
}			
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 1) and (mapvars.vCanGoTKG0901 > 1) and (mapvars.vSeetheScore01 ~= 1) and Party.AutonotesBits[722],
	Slot 	= 3,
	Topic	= Game.NPCTopic[VITP + 61],
	Ungive	= function()
		mapvars.vSeetheScore01 = 1
		Message(string.format(Game.NPCText[VITX + 345],"\n","\n","\n","\n",tostring(vMyScoValue()),"\n","\n","\n","\n"))	
	end,
}
NPCTopic{---JetFire last information
	CanShow = || (mapvars.vNPCIndex == 1) and (mapvars.vSeetheScore01 == 1) and (mapvars.vHaveTalkedwithAFS01 == 2),
	Slot 	= 2,
	Topic	= string.format(Game.NPCTopic[VITP + 98],vars.vMyNewNames[13]),
	Ungive	= function()
		Message(Game.NPCText[VITX + 505])
	end,	
	}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 1) and (mapvars.vSeetheScore01 == 1),
	Slot	= 3,
	Topic	= Game.GlobalTxt[9],
	Text	= string.format(Game.NPCText[VITX + 540],"\n"),
}
KillMonstersQuest{ --  tk01. sean.T 
	CanShow = || (mapvars.vNPCIndex == 2),
	Slot 	= 0,
	"KillClericinGlory",  -- quest name
	Quest = 1777,
	{Map = "tk01.odm", Monster = {46,47,48}},
	Exp = 15000,
	Gold = 8000,
	Done = function()
		vMyDone(3)	
	end,		
}
.SetTexts{
    Topic = Game.NPCTopic[29],
	Give = Game.NPCText[VITX + 47],  
	Done = Game.NPCText[VITX + 48],
	Undone = Game.NPCText[VITX + 49],
	TopicDone = false,  -- hide the topic when the quest is completed
	Killed = string.format(Game.NPCText[VITX + 51],Game.MonstersTxt[46].Name)
}
NPCTopic{ -- Buy bow 
	CanShow = || (mapvars.vNPCIndex == 2),
	Slot 	= 1,
	Topic = string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[1375].Name),
	Ungive	= function()
		local vRes = vMyQuestion(string.format(Game.NPCText[VITX + 52],2000),"y",2000)
		if (vRes == "") then
			evt.Add("Inventory",1375)
		end	
	end,	
}
Quest{ --upgrade BOW to level1
    CanShow = || (mapvars.vNPCIndex == 2) and (Q.KillClericinGlory == "Done"),
	Slot 	= 2,
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 15],1),
		Done = Game.NPCText[VITX + 56],
		Undone = string.format(Game.NPCText[VITX + 1],Game.ItemsTxt[1375].Name,Game.ItemsTxt[1369].Name,Game.ItemsTxt[1370].Name,Game.ItemsTxt[1371].Name,1,5000)
	},	
	QuestItem = {
		{1369, Count = 1},  -- Soulgem 
		{1370, Count = 1},  -- Soulgem 
		{1371, Count = 1},  -- Soulgem 
		{1375, Count = 1},  -- Bow(0) 
	},  
	Done = function()
		Game.Time = Game.Time + const.Day
		vars.vGameInfo[8] = vars.vGameInfo[8] + 1
	end,	
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 5000, 
	RewardItem = 1376,
}
Quest{ --upgrade BOW to level2
    CanShow = || (mapvars.vNPCIndex == 2) and (Q.KillClericinGlory == "Done"),
	Slot 	= 3,
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 15],2),
		Done = Game.NPCText[VITX + 54],
		Undone = string.format(Game.NPCText[VITX + 1],Game.ItemsTxt[1376].Name,Game.ItemsTxt[1369].Name,Game.ItemsTxt[1370].Name,Game.ItemsTxt[1371].Name,3,15000)
	},	
	QuestItem = {
		{1369, Count = 3},  -- Soulgem 
		{1370, Count = 3},  -- Soulgem 
		{1371, Count = 3},  -- Soulgem 
		{1376, Count = 1},  -- Bow(1) 
	}, 
	Done = function()
		Game.Time = Game.Time + const.Day
		vars.vGameInfo[7] = vars.vGameInfo[7] + 1
	end,	
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 15000, 
	RewardItem = 1377,
}
NPCTopic{ -- tk04-- Goofy WangCai,Dog
	CanShow = || (mapvars.vNPCIndex == 3),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 101],
	Text	= Game.NPCText[VITX + 259],
}
KillMonstersQuest{
	CanShow = || (mapvars.vNPCIndex == 3) and (Q.FindStarheartfor7stars == "Given"),
	Slot	= 1,
	"KillallLickKingsin1stCamp",  -- quest name
	Quest = 1755,
	{Map = "tk04.odm", Monster = {291}},
	RewardItem = 1400,
	Done = function()
		vars.vLostItemID[10][1] = 1
		vMyDone(3)		
	end,		
}
.SetTexts{
    Topic = Game.NPCTopic[VITP + 65],
	Give = Game.NPCText[VITX + 260],
	Done = Game.NPCText[VITX + 261],
	Undone = Game.NPCText[VITX + 262],
    TopicDone = false,  
	Killed = string.format(Game.NPCText[VITX + 51],Game.MonstersTxt[291].Name),
}
NPCTopic{---tk01.  XiaoMing
	CanShow = || (mapvars.vNPCIndex == 4),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 166],
	Text	= string.format(Game.NPCText[VITX + 511],3100,"\n","\n"),
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 4),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 43],
	Ungive	= function()
		local Answer, vStr = vMyQuestion(vRecTxt[2], "", 0), {}
		local vlast = vMySplit(Answer)
		local vRGold, vCNT, vJstr = 0, 0, ""
		if #vlast == 2 then			
			local j = tonumber(vlast[1]) - 1	
			if j and j >= 0 and j < Party.Count then 
				local Char = Party[j]
				local vItemV, vItemN = 0, 0
				local vIt = {}
				for i,v in Char.EquippedItems do
					if Char.EquippedItems[i] > 0 then
						vMySetAdd(vIt,Char.EquippedItems[i])
					end	
				end	
				for i,v in Char.Items do
					if vMySetIn(vIt,i) then goto continue end
					vItemN = v.Number
					vItemV = Char.Items[i]:GetValue()				
					if Game.ItemsTxt[vItemN].EquipStat + 1 < 18 or Game.ItemsTxt[vItemN].EquipStat + 1 == 20 then
						vJstr = tostring(Game.ItemsTxt[vItemN].EquipStat + 1)	
						if Game.ItemsTxt[vItemN].EquipStat + 1 == 20 then
							vJstr = "18"
						end
						if vJstr and vItemV > 0 and vItemV < 3100 and (vJstr == vlast[2] or vlast[2] == "0") then
							vRGold = vRGold + vItemV
							v.Number = 0
							vCNT = vCNT + 1
						end
					end
					::continue::
				end
			end	
		end
		if vRGold > 0 then
			evt.PlaySound(133)
			Party.Gold = Party.Gold + vRGold
			Message(string.format(vRecTxt[10],vCNT,vRGold))
		else
			Message(Game.GlobalTxt[569])
		end			
	end,
}
Quest{---tk01.  XiaoMing
	CanShow = || (mapvars.vNPCIndex == 4),
	Slot = 2,
	"GetSamsara",
	Quest = 1805,	
	QuestItem = {
		{1369, Count = 2},  -- Soulgem 
		{1370, Count = 2},  -- Soulgem 
		{1371, Count = 2},  -- Soulgem  
	}, 		
	RewardItem = 983,
	Done = function()
		vMyDone(3)
	end	
}
.SetTexts{	
    Topic = Game.NPCTopic[29],
    Give = string.format(Game.NPCText[VITX + 90],Game.ItemsTxt[1369].Name,Game.ItemsTxt[1370].Name,Game.ItemsTxt[1371].Name,2),
    Done = string.format(Game.NPCText[VITX + 170],"\n"),
	Undone = Game.NPCText[VITX + 134],
    TopicDone = false,
}
Quest{ -- Buy potion
    CanShow = || (mapvars.vNPCIndex == 4) and (Party.QBits[1771] or Party.QBits[1776] ) and (mapvars.vBuyPotion01 ~= 1) and (not evt.All.Cmp("Inventory",1367)), 
	Slot	= 3,
	Done = function()
		mapvars.vBuyPotion01 = 1
	end	,	
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[1367].Name),
		Done = Game.NPCText[VITX + 41],
		Undone = Game.GlobalTxt[155]
	},	
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 5000, 
	RewardItem = 1367,
}

NPCTopic{  --tk01. Alian
	CanShow = || (mapvars.vNPCIndex == 5) and (Q.FindthelittleTitan ~= "Done") and (Q.GetArmisticetreaty2 ~= "Done"),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 107],
	Text	= Game.NPCText[VITX + 279],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 5) and (Q.FindthelittleTitan == "Done") and (Q.GetArmisticetreaty2 ~= "Done"),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 107],
	Text	= Game.NPCText[VITX + 280],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 5),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 16],
	Text	= Game.NPCText[VITX + 13],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 5),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 126],
	Text	= Game.NPCText[VITX + 366],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 5) and (Q.FindtheBookWroteByAlpha == "Given"),
	Slot	= 3,
	Topic	= Game.NPCTopic[VITP + 163],
	Ungive	= function()
		if vars.GivePageofBookFlag == 0 then			
			vars.GivePageofBookFlag = 1
			evt.Add{"Inventory",980}
		end
		Message(string.format(Game.NPCText[VITX + 484],"\n"))	
	end,
}
NPCTopic{ -- tk01. Black Bull
	CanShow = ||(mapvars.vNPCIndex == 6),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 78],
	Text	= Game.NPCText[VITX + 334],
}
Quest{
	"FindtheGrassCake",	
	Quest = 1763,
	CanShow = || (mapvars.vNPCIndex == 6) and (Q.GetArmisticetreaty2 == "Done") and (Q.ExchangeAzmodan ~= "Done"),
	QuestItem = 1356,
	Slot	= 1,
    Exp = 5000,
    Gold = 1000,	
	RewardItem = 1356,
	Done = function()
		vMyDone(3)
	end	
}
.SetTexts{	
    Topic = Game.NPCTopic[29],
    Give = Game.NPCText[VITX + 335],
    Done = Game.NPCText[VITX + 336],
	Undone = Game.NPCText[VITX + 337],
    TopicDone = false,
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 6) and (Q.GetArmisticetreaty2 == "Done") and (Party.QBits[1789]),
	Slot	= 1,
	Topic	= vars.vMyNewNames[3],
	Ungive = function()
		local vStr = string.format(Game.NPCText[VITX + 405],vars.vMyNewNames[3])
		Party.Gold = Party.Gold + 30000
		evt.PlaySound(133)
		if vars.vCanUsePassporttoCave ~= 1 then
			vStr = vStr..Game.NPCText[VITX + 404]
			vars.vCanUsePassporttoCave = 1
			Party.AutonotesBits[725] = true
			evt.Add{"HP", Value = 0}
		end	
		Party.QBits[1789] = false
		Message(vStr)
	end	
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 6) and (Q.GetArmisticetreaty2 == "Done") and (Party.QBits[1790]),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 115],
	Ungive = function()
		local vStr = Game.NPCText[VITX + 323]
		Party.Gold = Party.Gold + 30000
		evt.PlaySound(133)		
		if vars.vCanUsePassporttoCave ~= 1 then
			vStr = vStr..Game.NPCText[VITX + 404]
			vars.vCanUsePassporttoCave = 1
			Party.AutonotesBits[725] = true
			evt.Add{"HP", Value = 0}
		end
		Party.QBits[1790] = false
		Message(vStr)
	end	
}
NPCTopic{ --JS,AiErDun
	CanShow = || (mapvars.vNPCIndex == 7),
	Slot	= 0,
	Topic	= Game.GlobalTxt[744],
	Text	= Game.NPCText[VITX + 71],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 7) and (Q.FindthelittleTitan ~= "Done"),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 24],
	Text	= Game.NPCText[VITX + 327],
}

NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 7) and (Q.FindthelittleTitan == "Done"),
	Slot	= 1,
	Topic	= Game.NPCTopic[1778],
	Text	= Game.NPCText[VITX + 328],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 7) and (Q.GetArmisticetreaty2 == "Done"),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 31],
	Text	= Game.NPCText[VITX + 306],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 7) and (vars.vGot3RealWeaponsInfo == 1) and (vars.vGetRealDarkSorrow ~= 1),
	Slot	= 2,
	Topic	= Game.ItemsTxt[1374].Name..vars.vMyGlobalTxt[11],
	Ungive = function()
		mapvars.vTalkWithJSCowDS01 = 1
		Message(Game.NPCText[VITX + 330])
	end		
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 7) and (vars.vGetRealDarkSorrow == 1),
	Slot	= 2,
	Topic	= "[ "..Game.GlobalTxt[73]..Game.NPCTopic[731].." ]",
	Ungive = function()
		ExitCurrentScreen()
		evt.MoveToMap{X = 0,Y = 0, LookAngle = 1, Icon = 3,Name="tk06i.blv"}				
	end	
}
NPCTopic{ ---tk01. TT 
	CanShow = || (mapvars.vNPCIndex == 8) and (Q.Savethesoul == "Done"),
	Slot	= 0,
	Topic	= Game.GlobalTxt[527],
	Text	= Game.NPCText[VITX + 331],
	Ungive = function()
		mapvars.vEnterTTHouse01 = 0
	end	
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 8) and (Q.Savethesoul ~= "Done"),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 78],
	Text	= Game.NPCText[VITX + 332],
}

NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 8),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 23],
	Text	= Game.NPCText[VITX + 333],
}
Quest{ -- tk04-- Big Zhuang
	"GettheGrassCake",	
	CanShow = || (mapvars.vNPCIndex == 9) and (Q.FindtheGrassCake == "Given"),
	Slot	= 0,
	Quest = 1761,
	QuestItem = {
		{1374, Count = 1}, 
		{1377, Count = 1}, 
		{1380, Count = 1}, 
	},
    Exp = 10000,
    Gold = 0,
	RewardItem = 1356,	
	Done = function()
		vMyDone(3,6)
	end,
}
.SetTexts{	    
	Topic = Game.ItemsTxt[1356].Name, 
    Give = Game.NPCText[VITX + 302],
	TopicGiven = Game.NPCTopic[29], 
    Done = Game.NPCText[VITX + 303],
	Undone = Game.NPCText[VITX + 304],
    TopicDone = false,
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 9),
	Slot	= 1,
	Topic = Game.ItemsTxt[1362].Name,
	Text = Game.NPCText[VITX + 15],
}
Quest{ -- tk02.Shop right ring
	CanShow = || (mapvars.vNPCIndex == 10) and evt.All.Cmp("Inventory", 1362) and vars.vSeeWifeofGray,
	Slot	= 0,
	QuestItem = {
		{1362, Count = 1},
		{1393, Count = 1},		
	},
	Quest = 1762,
	RewardItem = 1361,
	QuestGold = 10000,
	Done = function()
		vMyDone(3,7)
		Game.Time = Game.Time + 1 * const.Day
	end,	
	Texts = {
		Topic = Game.ItemsTxt[1362].Name,
		Give = Game.NPCText[VITX + 297],
		Done = Game.NPCText[VITX + 298],
		Undone = Game.NPCText[VITX + 299],
		TopicDone = false,
	},	
}
NPCTopic{         -------------wrong ring 
	CanShow = || (mapvars.vNPCIndex == 10) and evt.All.Cmp("Inventory", 1362) and (not vars.vSeeWifeofGray),
	Slot	= 0,
	Topic = Game.ItemsTxt[1362].Name,
	Text = Game.NPCText[VITX + 296],
}
Quest{  -- get aeolus's wrath
	CanShow = || (mapvars.vNPCIndex == 10),
	"GetAeolusWrath",	
	Slot	= 1,
	Quest = 1749,
    Exp =  10000,
    QuestGoldGold = 20000,
	QuestItem = {
		{1384, Count = 1},
		{1386, Count = 1},
		{1387, Count = 1},
		{1388, Count = 1},		
	},
	RewardItem = 1389,
	Done = function()
		vMyDone(3,5)
		Game.Time = Game.Time + 3 * const.Day
	end,	
}
.SetTexts{
    Topic = Game.ItemsTxt[1389].Name,
    Give = Game.NPCText[VITX + 153],   	
    Done = string.format(Game.NPCText[VITX + 167],"\n\n"),
    Undone = Game.NPCText[VITX + 168],
    TopicDone = false, 
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 10),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 45],
	Text	= string.format(Game.NPCText[VITX + 137],500,2000,Game.NPC[VINPC + 10].Name), 
}
NPCTopic{ -- Trade customize item
	CanShow = || (mapvars.vNPCIndex == 10),
	Slot	= 3,
	Topic	= Game.NPCTopic[VITP + 43],
	Ungive	= function()
		if Party.Gold < 500 then
			Message(Game.NPCText[125])
			return
		end
		if not evt.All.Cmp("Inventory", 1383) then
			Message(Game.NPCText[VITX + 150])
			return
		end	
		local Answer = vMyQuestion(Game.NPCText[VITX + 121],"",0)
		local vn,vf = tonumber(Answer), 0
		if not vn then
		  vf = 0
		elseif ( vn > 0 )and(vn < #Game.ItemsTxt) then
			if (Game.ItemsTxt[vn].Value) > 0 and (Game.ItemsTxt[vn].Value <= 2000) then				
				vf = 1
			else
				vf = 2
			end				
		end
		local VSTR = Game.NPCText[VITX + 136] --finished
		if vf == 2 then
			VSTR = VSTR.."0"			
		elseif vf == 1 then
			evt.Subtract("Inventory",1383)
			Party.Gold = Party.Gold - 500
			evt.PlaySound(133)
			evt[0].Add{"Inventory", vn}	
			VSTR = VSTR.."1"
			if Game.ItemsTxt[vn].Value >= 1500 then
				mapvars.vTTVisible02 = 1
				evt.SetMonGroupBit(55, const.MonsterBits.Invisible, false) 
				VSTR = VSTR.."\n"..Game.NPCText[VITX + 149]
			end
		else
			VSTR = VSTR.."0"	
		end
		Message(VSTR)
	end,
	}

NPCTopic{ -- Cure
	CanShow = || (mapvars.vNPCIndex == 11 or mapvars.vNPCIndex == 36 or mapvars.vNPCIndex == 30 or mapvars.vNPCIndex == 35),
	Slot	= 0,
	Topic	= Game.NPCTopic[1714].." "..Game.NPCTopic[192],
	Ungive	= function()
		if Party.Gold < 500 then
			Message(Game.GlobalTxt[155])
			return
		end
		evt.PlaySound(133)
		Party.Gold = Party.Gold - 500
		evt.ForPlayer("All")
		evt.Set("MainCondition", 0)
		evt.Add("HasFullHP", 0)
		evt.Add("HasFullSP", 0)			
	end,
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 11 or mapvars.vNPCIndex == 36 or mapvars.vNPCIndex == 30 or mapvars.vNPCIndex == 35),
	Slot	= 1,
	Topic	= Game.GlobalTxt[68],
	Ungive	= function()
		if Party.Gold > 50 then			
			Party.Gold = Party.Gold - 50
			local VI = math.random(1,6)
			if VI >=5 then
				CastSpellDirect(51,10,10)
			else
				evt.PlaySound(133)
			end			
		end		
	end,
	}	

NPCTopic{  -- reset artifact
	CanShow = || (mapvars.vNPCIndex == 12) and (Q.FindStarheartfor7stars == "Given"),
	Slot	= 0,
	Topic = Game.NPCTopic[VITP + 71],
	Text = Game.NPCText[VITX + 305],
}
NPCTopic{                      
	CanShow = || (mapvars.vNPCIndex == 12) and (Game.Time - vars.vResetArtifactTime> 1 * const.Month),
	Slot 	= 1,
	Topic	= Game.NPCTopic[VITP + 143],
	Ungive = function()
		local vRes = vMyQuestion(string.format(Game.NPCText[VITX + 391],36000,"\n"),"1",36000)
		if vRes ~= "" then
			return
		end
		local vAC = vResetArtifact()
		vars.vResetArtifactTime = Game.Time
		Message(string.format(Game.GlobalTxt[569]..Game.NPCText[VITX + 27],Game.NPCNames.F[16],23,vAC[1]))	
	end
	}
NPCTopic{
	CanShow = ||(mapvars.vNPCIndex == 12),
	Slot	= 2,
	Topic = Game.NPCTopic[VITP + 42]..Game.NPCTopic[196],
	Ungive = function()
		local vMMENLan
		vMMENLan = vMyisEN(Game.NPCTopic[218])
		if vMyChekandSubGolds(1000) ~= "" then
			return
		end	
		local Answer = vMyQuestion(Game.NPCText[VITX + 17],"",1000)
		if vMMENLan and (not vMyisEN(Answer)) then
			Message("Multi-byte text is not allowed in the English language environment!")
			return
		end
		if #Answer > 0 then
			if vMyisEN(Answer) then
				Party[Party.CurrentPlayer].Name = Answer
			else	
				DBCS.setPlayerName(Party.CurrentPlayer + 1, Answer)
			end	
			Message(Game.GlobalTxt[569])
		end
	end
}
NPCTopic{ -- tk04--  Governor Douglas
	CanShow = || (mapvars.vNPCIndex == 13) and (Q.TakeMessagetoGovernorofCK == "Given"),
	Slot	= 0,
	Topic	= string.format(Game.NPCTopic[VITP + 98],Game.NPC[VINPC + 56].Name),
	Ungive	= function()
		Q.TakeMessagetoGovernorofCK = "Done"
		Party.QBits[1753] = false
		Party.Gold = Party.Gold + 3000
		evt.PlaySound(133)
		Message(Game.NPCText[VITX + 295])	
	end,
}
Quest{
	CanShow = || (mapvars.vNPCIndex == 13) and (Q.TakeMessagetoGovernorofCK == "Done"),
	"FindoutWhatinthe1stCamp",
	Slot	= 0,	
	Quest = 1756,
    Exp = 15000,
    Gold = 5000,
	CheckDone = function()
		return (vCheckandMoveMonsters(91, 0, 2000, 0) == 0)
	end,
	Done = function()
		vMyDone(3)
	end,	
}
.SetTexts{
    Topic = Game.NPCTopic[29],  
    Give = Game.NPCText[VITX + 250],
    Done = Game.NPCText[VITX + 251],
    Undone = Game.NPCText[VITX + 252],
    TopicDone = false,
}
Quest{
	"TellCKLordMsgof1stCamp",
	Slot	= 0,
	CanShow = || (mapvars.vNPCIndex == 13) and (Q.FindoutWhatinthe1stCamp == "Done"),
	Quest = 1757,	
	CheckDone = false,
	Gold = 0,
	Done = function()
		vMyDone(3)
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[1778],
    TopicGiven = Game.NPCTopic[29], 
	Give = Game.NPCText[VITX + 253],
	Undone = Game.NPCText[VITX + 254],
	TopicDone = false,   	
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 13) and (vars.vGot3RealWeaponsInfo == 1) and (not evt.All.Cmp("Inventory", 1358)) and (Map.Name == "tk04.odm"),
	Slot	= 1,
	Topic	= Game.ItemsTxt[1358].Name,
	Ungive	= function()
		mapvars.TalkwithGovernoro04 = 1
		Message(Game.NPCText[VITX + 340])
	end,
}

NPCTopic{ -- A Rong
	CanShow = || (mapvars.vNPCIndex == 14) and (Map.Name == "outd3.odm"),
	Slot	= 0,
	Topic = Game.NPCTopic[597],
	Ungive	= function()
		if (mapvars.vFinishedArcomageOutd3 ==2) and (mapvars.vChooseCardItemsOutd3 > 0) then
			Message(Game.NPCText[VITX + 373])             --Done			
			return
		end
		if mapvars.vFinishedArcomageOutd3 == 0 then
			Message(string.format(Game.NPCText[VITX + 371],Game.NPCTopic[1784],21)) --Give
			Party.QBits[1782] = true
			mapvars.vFinishedArcomageOutd3 = 1
		elseif mapvars.vFinishedArcomageOutd3 == 1 then
			vFinishedCard, mapvars.vNotFinishedCardStrOutd3 = vCheckArcomageFinished(6)
			if (vFinishedCard == 21) then
				if (mapvars.vFinishedArcomageOutd3 < 2) then
					Party.QBits[1782] = false
					if vars.vMyCardItemOutd3[1] + vars.vMyCardItemOutd3[2] + vars.vMyCardItemOutd3[3] == 0 then	
						vars.vMyCardItemOutd3 = vGenUniqueItems(3)
						evt.All.Add("Experience", 15000)
						Party.Gold = Party.Gold + 10000											   
						evt.PlaySound(133)
						evt.Add{"HP", Value = 0}	
					end	
					mapvars.vChooseCardItemsOutd3 = 0							 
					Message(Game.NPCText[VITX + 373])             --Done				
				end	
				if (mapvars.vChooseCardItemsOutd3 == 0) then	
					NPCTopic{
						CanShow = || (mapvars.vNPCIndex == 14) and (Map.Name == "outd3.odm") and (mapvars.vChooseCardItemsOutd3 == 0),
						Slot	= 0,
						Topic = "1. "..Game.ItemsTxt[vars.vMyCardItemOutd3[1]].Name..".",
						Ungive = function()
							Map.Chests[11].Items[1].Identified = true
							Map.Chests[11].Items[1].Number = vars.vMyCardItemOutd3[1]
							mapvars.vChooseCardItemsOutd3 = vars.vMyCardItemOutd3[1]
							mapvars.vFinishedArcomageOutd3 = 2															
							evt.PlaySound(205)
						end
					}
					NPCTopic{
						CanShow = || (mapvars.vNPCIndex == 14) and (Map.Name == "outd3.odm") and (mapvars.vChooseCardItemsOutd3 == 0),
						Slot	= 1,
						Topic = "2. "..Game.ItemsTxt[vars.vMyCardItemOutd3[2]].Name..".",
						Ungive = function()
							Map.Chests[11].Items[1].Identified = true
							Map.Chests[11].Items[1].Number = vars.vMyCardItemOutd3[2]
							mapvars.vChooseCardItemsOutd3 = vars.vMyCardItemOutd3[2]
							mapvars.vFinishedArcomageOutd3 = 2								
							evt.PlaySound(205)
						end
					}
					NPCTopic{
						CanShow = || (mapvars.vNPCIndex == 14) and (Map.Name == "outd3.odm") and (mapvars.vChooseCardItemsOutd3 == 0),
						Slot	= 3,
						Topic = "3. "..Game.ItemsTxt[vars.vMyCardItemOutd3[3]].Name..".",
						Ungive = function()
							Map.Chests[11].Items[1].Identified = true
							Map.Chests[11].Items[1].Number = vars.vMyCardItemOutd3[3]
							mapvars.vChooseCardItemsOutd3 = vars.vMyCardItemOutd3[3]
							mapvars.vFinishedArcomageOutd3 = 2														
							evt.PlaySound(205)
						end
					}
				else
					Message(Game.NPCText[VITX + 373])             --Done
				end
			else
				Message(string.format(Game.NPCText[VITX + 372], 21, mapvars.vNotFinishedCardStrOutd3)) --Undone
			end
		end
	end
}

NPCTopic{ --AWS
	CanShow = || (mapvars.vNPCIndex == 15) and (mapvars.vTalkwithCow02 == 0),
	Slot	= 0,
	Topic	= Game.NPCTopic[1437],  
	Ungive	= function()				
		Message(string.format(Game.NPCText[VITX + 147],Game.NPC[VINPC + 12].Name))
		Party.Gold = Party.Gold + 5000
		evt.PlaySound(133)
		mapvars.vTalkwithCow02 = 1
	end,
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 15)and (mapvars.vTalkwithCow02 > 0),
	Slot	= 0,
	Topic	= Game.MapStats[208].Name,
	Ungive	= function()
		mapvars.vTalkwithCow02 = 2
		Message(Game.NPCText[VITX + 148])
	end,
}

Quest{ -- Buy passport for toadking room  
    CanShow = || (mapvars.vNPCIndex == 15) and (mapvars.vTalkwithCow02 > 0),
	Slot	= 1,
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[1364].Name),
		Undone = Game.GlobalTxt[155]
	},
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 3000, 
	RewardItem = 1364,
}

KillMonstersQuest{ ---Xuesong Lord
	CanShow = || (mapvars.vNPCIndex == 16),
	Slot	= 0,
	"KillAllGoruMage",  -- quest name
	Quest = 1743,
	{Map = "tk02.odm", Monster = {652}},
	Exp = 15000,
	Gold = 8000,
	Done = function()
		vMyDone(3)
	end,	
}
.SetTexts{
    Topic = Game.NPCTopic[29],
	Give = Game.NPCText[VITX + 127],  
	Done = Game.NPCText[VITX + 128],
	Undone = Game.NPCText[VITX + 129],
	TopicDone = Game.NPCTopic[186],  	
	Killed = string.format(Game.NPCText[VITX + 51],Game.MonstersTxt[652].Name),
	After =  Game.NPCText[VITX + 138], --2937
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 16),
	Slot	= 1,
	Topic	= Game.MapStats[211].Name, --1843
	Text	= Game.NPCText[VITX + 141], --2940
}	
Quest{  --farmer under2, lord
	CanShow = || (mapvars.vNPCIndex == 17),
	"Find5thWatchtower",	
	Quest = 1746,
    Exp =  15000,
    Gold = 5000,	
	CheckDone = || (mapvars.vFind5thWT02 == 1),
	Slot	= 0,
	Done = function()
		vMyDone(3)
	end,	
}
.SetTexts{
    Topic = Game.NPCTopic[29],  
    Give = Game.NPCText[VITX + 156],   	
    Done = Game.NPCText[VITX + 157],
    Undone = Game.NPCText[VITX + 158],
    TopicDone = false,  
}
Quest{
	CanShow = || (mapvars.vNPCIndex == 17) and (Q.Find5thWatchtower == "Done"),
	Slot	= 1,
	"Rebuild5thMagicFire",	
	Quest = 1747,
    Exp =  15000,
    Gold = 5000,
	RewardItem = 1388,
	CheckDone = || mapvars.vRebuild5thWT02 == 1,
	Done = function()
		vMyDone(3)
	end,	
}
.SetTexts{
    Topic = Game.NPCTopic[29],  
    Give = Game.NPCText[VITX + 160],   	
    Done = Game.NPCText[VITX + 161],
    Undone = Game.NPCText[VITX + 162],
    TopicDone = Game.NPCTopic[38],  
    After = Game.NPCText[VITX + 164], 
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 17),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 51],  
	Text	= Game.NPCText[VITX + 146],  
}
NPCTopic{ --MGNM 
	CanShow = || (mapvars.vNPCIndex == 18),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 105],
	Text	= Game.NPCText[VITX + 277],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 18) and (Q.GiveFoodClothestoNPC == "Done") and (not vars.vSeeWifeofGray),
	Slot	= 1, 
	Topic	= Game.NPCTopic[VITP + 69],
	Text	= string.format(Game.NPCText[VITX + 278],Game.NPC[VINPC + 52].Name)
}

NPCTopic{ --Gril Message
	CanShow = || (mapvars.vNPCIndex == 19),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 52],
	Text	= string.format(Game.NPCText[VITX + 151],2000), 
}
NPCTopic{ --Man Message
	CanShow = || (mapvars.vNPCIndex == 20),
	Slot	= 0,
	Topic	= Game.MapStats[216].Name,
	Text	= Game.NPCText[VITX + 287],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 20),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 86],
	Text	= Game.NPCText[VITX + 247],
}

NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 14 or mapvars.vNPCIndex == 19 or mapvars.vNPCIndex == 20), 
	Slot	= 3,
	Topic = Game.NPCTopic[VITP + 16],
	Text = Game.NPCText[VITX + 14], 
}
NPCTopic{  --- Gamma academy L3 
	CanShow = || (mapvars.vNPCIndex == 21) and (mapvars.vGammaHRKY04 ~= 1),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 158],
	Ungive = function()
		if vars.vPassedGammaLevel < 2 then
			Message(string.format(Game.NPCText[VITX + 130],Game.GlobalTxt[433]))
		else
			Message(string.format(Game.NPCText[VITX + 210],Game.GlobalTxt[432]))	
		end
	end,	
}
NPCTopic{  
	CanShow = || (mapvars.vNPCIndex == 21) and (mapvars.vGammaHRKY04 < 1) and (vars.vPassedGammaLevel >= 2) ,
	Slot	= 1,
	Topic	= Game.GlobalTxt[174]..vars.vMyGlobalTxt[11],
	Ungive = function()
		if (Q.Get3CreationStones == "Done") and (Q.FindTheFireSword == "Done")and (vars.vPassedGammaLevel < 3) then			
			evt.Add{"HP", Value = 0}			
			vars.vPassedGammaLevel = 3
			vars.vGameInfo[6] = vars.vGameInfo[6] + 1		
			vTmpStr,vars.vItem983SkillList,vars.vItem983SkillDesc,vars.vItem983SkillStr = vSyncCUXItemInfo(983,vars.vItem983SkillStr,15 + 10 * vars.vPassedGammaLevel,"-1")
			vTmpStr,vars.vItem984SkillList,vars.vItem984SkillDesc,vars.vItem984SkillStr = vSyncCUXItemInfo(984,vars.vItem984SkillStr,15 + 10 * vars.vPassedGammaLevel,"2")
			vTmpStr,vars.vItem985SkillList,vars.vItem985SkillDesc,vars.vItem985SkillStr = vSyncCUXItemInfo(985,vars.vItem985SkillStr,15 + 10 * vars.vPassedGammaLevel,"4")
			vTmpStr,vars.vItem986SkillList,vars.vItem986SkillDesc,vars.vItem986SkillStr = vSyncCUXItemInfo(986,vars.vItem986SkillStr,15 + 10 * vars.vPassedGammaLevel,"19",0)
			for i=0,Party.Count -1 do
				Game.CountItemBonuses(Party.PlayersIndexes[i])
			end
			Party.AutonotesBits[733] = true
			Message(string.format(Game.NPCText[VITX + 457],Game.GlobalTxt[432],Game.GlobalTxt[432]))	
			Game.Time = Game.Time + const.Day
			mapvars.vGammaHRKY04 = 2
		elseif vars.vPassedGammaLevel >= 3 then
			Message(string.format(Game.NPCText[VITX + 480],Game.GlobalTxt[432],Game.MapStats[216].Name,vars.vMyNewNames[60]))
		elseif mapvars.vGammaHRKY04 < 2 then
			mapvars.vGammaHRKY04 = 1
		end
	end,
}
NPCTopic{  
	CanShow = || (mapvars.vNPCIndex == 21) and (mapvars.vGammaHRKY04 == 2) and (vars.vPassedGammaLevel == 3),
	Slot	= 1,
	Topic	= Game.GlobalTxt[174]..vars.vMyGlobalTxt[11],
	Text	= string.format(Game.NPCText[VITX + 480],Game.GlobalTxt[432],Game.MapStats[216].Name,vars.vMyNewNames[60]),
}
Quest{   
	CanShow = ||(mapvars.vNPCIndex == 21) and (Map.Name == "tk04.odm") and (mapvars.vGammaHRKY04 == 1),
	"Get3CreationStones",		
	Quest = 1810,
	Slot = 2,
	Exp =  5000,
	Gold = 5000,	
	QuestItem = {987, Count = 3},
	Done = function()
		vMyDone(4)	
		mapvars.vGammaHRKY04 = 0
	end,
	}	
	.SetTexts{
		Topic = Game.NPCTopic[29].."1",
		Give =  string.format(Game.NPCText[VITX + 481],3,Game.ItemsTxt[987].Name),
		Undone = Game.NPCText[VITX + 450],
		Done = Game.NPCText[VITX + 451],
		TopicDone = false,
}
Quest{   
	CanShow = ||(mapvars.vNPCIndex == 21) and (Map.Name == "tk04.odm") and (mapvars.vGammaHRKY04 == 1),
	"FindTheFireSword",		
	Quest = 1811,
	Slot = 3,
	Exp =  5000,
	Gold = 5000,	
	QuestItem = 1390,
	Done = function()
		vMyDone(4)	
		mapvars.vGammaHRKY04 = 0
	end,
	}	
	.SetTexts{
		Topic = Game.NPCTopic[29].."2",
		Give =  string.format(Game.NPCText[VITX + 482],Game.ItemsTxt[1390].Name),
		Undone = Game.NPCText[VITX + 450],
		Done = Game.NPCText[VITX + 451],
		TopicDone = false,
}
NPCTopic{ -- 1243-24
	CanShow = || (mapvars.vNPCIndex == 22),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 36],
	Text	= string.format(Game.NPCText[VITX + 93],"\n","\n"),
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 22),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 34],
	Ungive	= function()
		if Party.Gold < 1000 then
			Message(Game.GlobalTxt[155])
			return	
		end	
		local v1, v2, v3, v4 = math.random(1, 10), math.random(1, 10), math.random(1, 10), math.random(1, 10)
		local Answer = vMyQuestion(string.format(Game.NPCText[VITX + 98],v1,v2,v3,v4),"",0)
		local vStr = ""
		Answer = Answer or ""
		local vstatus,vresult1 = pcall(vGameCalculate,Answer,{v1,v2,v3,v4})
		local vresult = tonumber(vresult1)
		if (not vstatus) then
			vStr = "[E5] "..Game.NPCText[1660].."  -1000"..Game.GlobalTxt[97]
		elseif (vresult >= 20)and(vresult <= 24) then
			local vWinG = math.min((math.floor(mapvars.vContinentalWin02 / 3)+ 1) * 500,2000)
			if vresult == 24 then
				vWinG = vWinG + 1000
			end	
			mapvars.vContinentalWin02 = mapvars.vContinentalWin02 + 1 
			Party.Gold = Party.Gold + vWinG
			evt.PlaySound(133)
			if Q.Win3WGoldCalc24inTK02 == "Given" then
				vars.vGammaQuestInfo[1] = vars.vGammaQuestInfo[1] + vWinG
				Message(string.format(Game.NPCText[VITX + 99],vresult,vWinG).."("..tostring(mapvars.vContinentalWin02)..", G: "..tostring(vars.vGammaQuestInfo[1])..")")
			else
				Message(string.format(Game.NPCText[VITX + 99],vresult,vWinG).."("..tostring(mapvars.vContinentalWin02)..")")
			end	
			return	
		end
		mapvars.vContinentalWin02 = 0
		Party.Gold = Party.Gold - 1000			
		evt.PlaySound(133)
		if vStr == "" then			
			if vresult == -1000 then
				vStr = "[E1] "..Game.NPCText[VITX + 101].."  -1000"..Game.GlobalTxt[97]
			else
				if vresult > 0 then
					vStr = "["..tostring(vresult).."] "..Game.NPCText[1660].."  -1000"..Game.GlobalTxt[97]
				elseif vStr == "" then
					vStr = "[E2] "..Game.NPCText[1660].."  -1000"..Game.GlobalTxt[97]
				end	
			end	
		end
		Message(vStr)	
	end,
	}
NPCTopic{ --tk03 bur mine
	CanShow = || (mapvars.vNPCIndex == 23),
	Slot	= 0,
	Topic	= Game.ItemsTxt[1393].Name,
	Text	= Game.NPCText[VITX + 267],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 23) and evt.All.Cmp("Inventory", 1393),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 43],
	Ungive	= function()
		evt.Subtract("Inventory", 1393)
		Party.Gold = Party.Gold + 2200
		evt.PlaySound(133)
	end,
}
NPCTopic{ --  1234 Colosseum
	CanShow = || (mapvars.vNPCIndex == 24),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 37],
	Text	= string.format(Game.NPCText[VITX + 94], "\n", "\n"),
}
NPCTopic{	
	CanShow = || (mapvars.vNPCIndex == 24),
	Slot	= 1,
	Topic	= string.format(Game.NPCTopic[VITP + 144],Game.MapStats[212].Name)..vars.vMyGlobalTxt[11],
	Ungive	= function()
		ExitCurrentScreen()
		evt.MoveToMap{X = 3840, Y = 2880, Z = 32, Direction = 540, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 9, Name = "tk01i.blv"}
	end,
	}

NPCTopic{ --  1234 Fate-Pandora
	CanShow = || (mapvars.vNPCIndex == 25) and (mapvars.vGetFCard02 == 1),
	Slot	= 0,	
	Topic	= Game.NPCTopic[VITP + 57],
	Text	= Game.NPCText[VITX + 155],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 25) and (mapvars.vGetFCard02 == 1),
	Slot	= 1,	
	Topic	= Game.NPCTopic[VITP + 58],
	Ungive	= function()		
		local v1, v2, v3, VHI = math.random(0, 15), math.random(240, 290), math.random(1, 190), math.random(1, 10)
		mapvars.vGetFCard02 = 0
		evt.SetMonGroupBit(91, const.MonsterBits.Invisible, true)
		evt.SetMonGroupBit(96, const.MonsterBits.Invisible, true)
		evt.SetMonGroupBit(55, const.MonsterBits.Invisible, true)		
		if evt.All.Cmp("Inventory", 1381) then
			evt.Subtract("Inventory",1381)
			evt.PlaySound(145)					
		else
			Message(string.format(Game.NPCText[VITX + 103],Game.ItemsTxt[1381].Name))
			return
		end			
		if (v1 == 9) and (vars.vGodLevelItemsGets[3][2] >= 0) then
			v1 = 13
		end
		local VSTR = Game.NPCText[VITX + 177 + v1]		
		if (v1 <=13) and (v1~=5) then
			local vlastF = vMySplit(VSTR.."#AA#", {"#"})
			VSTR = vlastF[1]
			if (VHI > 5) and (vlastF[2] ~= "AA") then
				VSTR = vlastF[2]
			end
			Message(VSTR)	
		end	
		if v1 == 0 then			
			Party.Gold = 3000
			evt.PlaySound(133)
		elseif v1 == 1 then
			Party.Gold = 0
			evt.PlaySound(133)
		elseif v1 == 2 then
			Party.Gold = math.floor(Party.Gold/2)
			evt.PlaySound(133)
		elseif v1 == 3 then
			evt[0].Add{"Inventory", v2}
		elseif v1 == 4 then 	
			evt[0].Add{"Inventory", v3}
		elseif (v1 == 5) and (VHI < 2 or not evt.All.Cmp("Inventory", 1387)) then
			Message(VSTR)
			evt[0].Add{"Inventory",1387}	
		elseif v1 == 6 then
			mapvars.vSeeAngle02 = 1 --Angel		
		elseif (v1 == 7)or(v1 == 8)or(v1 == 9)or(v1 == 10)or(v1 == 11) then
			if (v1 == 9) and (vars.vGodLevelItemsGets[3][2] < 0) then
				vars.vGodLevelItemsGets[3][2] = 0
			end
		elseif (v1 == 12) then
			if VHI > 5 then
				for i,v in Party do
					v.AgeBonus = 0
				end
				CastSpellDirect(51,10,10)	
			else
				evt.ForPlayer("All")
				evt.Set("MainCondition", 0)
				evt.Add("HasFullHP", 0)
				evt.Add("HasFullSP", 0)	
				CastSpellDirect(46,10,10)				
			end			
		elseif (v1 == 13) then
			evt.All.Set{"Dead", 1}
		else
			if (v3 < 100) and (evt.All.Cmp("Inventory",986) or (vars.vLostItemID[12][1] < 0)) then
				vars.vDeadCNTintk08i = -1000
				ExitCurrentScreen()
				evt.MoveToMap{X = 0, Y = 0, Direction = 540,Icon = 8, Name="tkg08i.blv"}
			else
				VSTR = Game.NPCText[VITX + 191] ---Suddenly, you are surrounded by monsters.
				if v3 < 130 then
					evt.SetMonGroupBit(96, const.MonsterBits.Invisible, false)
					if (mapvars.vSeeAngle02 == 1)and(VHI > 5) then
						Sleep(1000, 1000)
						VSTR = VSTR..Game.NPCText[VITX + 192]
						evt.SetMonGroupBit(91, const.MonsterBits.Invisible, false)
						mapvars.vSeeAngle02 = 0
					end	
					ExitCurrentScreen()
					evt.MoveToMap{X = 20984, Y = 9229, Z = 0, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0} --Go 5th WatchTower
				elseif v3 < 160 then	
					ExitCurrentScreen()
					evt.MoveToMap{X = 3840, Y = 2880, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0, Name = "tk01i.blv"} 			
				else
					evt.SetMonGroupBit(55, const.MonsterBits.Invisible, false)
					if (mapvars.vSeeAngle02 == 1)and(VHI > 5) then
						Sleep(1000, 1000)
						VSTR = VSTR..Game.NPCText[VITX + 192]					
						evt.SetMonGroupBit(92, const.MonsterBits.Invisible, false)
						mapvars.vSeeAngle02 = 0
					end	
					ExitCurrentScreen()	
					evt.MoveToMap{X = 16184, Y = -12295, Z = 5000, Direction = 640, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0} --Go blue castle
				end			
				Game.ShowStatusText(VSTR)
			end
		end	
	end,
	}	

NPCTopic{  --  1234-bigsmall
	CanShow = || (mapvars.vNPCIndex == 26),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 33],
	Text	= string.format(Game.NPCText[VITX + 92],"\n","\n",200), --2891
}
NPCTopic{  --  1234-bigsmall
	CanShow = || (mapvars.vNPCIndex == 26),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 157],
	Ungive	= function()
		local Answer = vMyQuestion(string.format(Game.NPCText[VITX + 88],200,600).."-="..tostring(mapvars.vBigorSmallYZ02).."=-","",0)
		local j = tonumber(Answer)
		if j then
			if (j < 200) or (j > 600) then
				Message(Game.NPCText[1660])
				return
			end
			if (Party.Gold < j * 3) then
				Message(Game.GlobalTxt[155])
				return	
			end
		else
			return
		end
		mapvars.vBigorSmallYZ02 = j
	end,
	}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 26),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 34],
	Ungive	= function()
		if mapvars.vBigorSmallYZ02 == 0 then
			Message(Game.NPCText[VITX + 120])
			return	
		end	
		if (Party.Gold < mapvars.vBigorSmallYZ02 * 3) then
			Message(Game.GlobalTxt[155])
			return	
		end
		local Answer = vMyQuestion(Game.NPCText[VITX + 95].."-="..tostring(mapvars.vBigorSmallYZ02).."=-","",0)
		if (Answer~= "0" and Answer~= "1") then
			return
		end
		local vStrG = ""
		local v1, v2, v3, v4 = vGameBigorSmall(Answer)
		if v4 > 0 then
			if Q.Win3WGoldBigorSmallinTK02 == "Given" then
				vars.vGammaQuestInfo[2] = vars.vGammaQuestInfo[2] + v4*mapvars.vBigorSmallYZ02
				vStrG = "(G: "..tostring(vars.vGammaQuestInfo[2])..")"
			end	
			Message(string.format(Game.NPCText[VITX + 96]..vStrG,v1+v2+v3,v1,v2,v3,v4*mapvars.vBigorSmallYZ02)) 
		elseif v4 < 0 then
			Message(string.format(Game.NPCText[VITX + 97]..vStrG,v1+v2+v3,v1,v2,v3,-1*v4*mapvars.vBigorSmallYZ02)) 
		end	
		Party.Gold = Party.Gold + v4*mapvars.vBigorSmallYZ02
		evt.PlaySound(133)	
	end,
	}	
local VWPRICE, VCSTR2    ---closthes women
if Game.Month > 8 then
	VWPRICE = 2300
	VCSTR2 = Game.NPCText[VITX + 264]
else
	VWPRICE = 500
	VCSTR2 = Game.NPCText[VITX + 265]
end		
NPCTopic{ 
	CanShow = || (mapvars.vNPCIndex == 27),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 102],
	Text	= VCSTR2,
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 27) and evt.All.Cmp("Inventory", 1392),
	Slot	= 1,	
	Topic	= Game.NPCTopic[VITP + 43],
	Ungive	= function()		
		evt.Subtract("Inventory", 1392)
		Party.Gold = Party.Gold + VWPRICE
		evt.PlaySound(133)
	end,
}

NPCTopic{   ----- tk03. house3 buy clothes
	CanShow = || (mapvars.vNPCIndex == 29),
	Slot	= 0,
	Topic	= string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[1392].Name),
	Ungive	= function()
			if Party.Gold > 2000 then
				Party.Gold = Party.Gold - 2000
				evt.PlaySound(133)
				evt[0].Add{"Inventory",1392}
			else
				Message(Game.GlobalTxt[155])
			end
		end,	 
}

NPCTopic{ --- tk03. buy mine stone
	CanShow = || (mapvars.vNPCIndex == 31),
	Slot	= 0,
	Topic	= string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[1393].Name),
	Ungive	= function()
			if Party.Gold > 2000 then
				Party.Gold = Party.Gold - 2000
				evt.PlaySound(133)
				evt[0].Add{"Inventory",1393}
			else
				Message(Game.GlobalTxt[155])
			end
		end,	
}

NPCTopic{  --tk03. Wolf
	CanShow = || (mapvars.vNPCIndex == 32) and (mapvars.vKillWolfFlag03 ~= 1),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 94],
	Text	= Game.NPCText[VITX + 244],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 32) and (Q.FindStarheartfor7stars == "Given") and (not evt.All.Cmp("Inventory", 1399)),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 95],
	Ungive	= function()
		if mapvars.vGiveWolfMoney03 ==1 then
			Message(string.format(Game.NPCText[VITX + 293],Game.NPC[VINPC + 46].Name))	
		else	
			local vRes = vMyQuestion(string.format(Game.NPCText[VITX + 245],"\n"),"1",50000)
			if (vRes == "")then
				mapvars.vGiveWolfMoney03 = 1
				Message(string.format(Game.NPCText[VITX + 293],Game.NPC[VINPC + 46].Name))
			end
		end	
	end,
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 32) and (Q.FindStarheartfor7stars == "Given") and evt.All.Cmp("Inventory", 1399) and (mapvars.vTalkwithWolf03 ~= 1) and (mapvars.vKillWolfFlag03 ~= 1) and (mapvars.vKillWolfFlag03 ~= 2),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 96],
	Text	= Game.NPCText[VITX + 246],
	Ungive	= function()
		mapvars.vTalkwithWolf03 = 1
	end,
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 32) and (Q.FindStarheartfor7stars == "Given") and evt.All.Cmp("Inventory", 1399) and (mapvars.vKillWolfFlag03 ~= 1) and (mapvars.vKillWolfFlag03 ~= 2)and (mapvars.vTalkwithWolf03 == 1),
	Slot	= 2,
	Topic	= string.format(Game.NPCTopic[VITP + 110],Game.NPC[VINPC + 46].Name),
	Ungive	= function()
		mapvars.vKillWolfFlag03 = 1
	end,
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 32) and (Q.FindStarheartfor7stars == "Given") and evt.All.Cmp("Inventory", 1399) and (mapvars.vKillWolfFlag03 ~= 1) and (mapvars.vKillWolfFlag03 ~= 2)and (mapvars.vTalkwithWolf03 == 1),
	Slot	= 3,
	Topic	= string.format(Game.NPCTopic[VITP + 111],Game.NPC[VINPC + 46].Name),
	Ungive	= function()
		Party.Gold = Party.Gold + 25000
		evt.PlaySound(133)
		mapvars.vKillWolfFlag03 = 2
		Message(Game.NPCText[VITX + 294])		
	end,
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 32) and (mapvars.vKillWolfFlag03 ~= 1),
	Slot	= 4,
	Topic	= Game.NPCTopic[VITP + 86],
	Text	= Game.NPCText[VITX + 247],
}
NPCTopic{ -- tk03. Message Man
	CanShow = || (mapvars.vNPCIndex == 33 or mapvars.vNPCIndex == 38) and (Q.Activethe7StarsDefenseNetwork == nil),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 108],
	Text	= Game.NPCText[VITX + 284],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 33),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 109],
	Text	= Game.NPCText[VITX + 285],
}

NPCTopic{ --HLR Manager
	CanShow = || (mapvars.vNPCIndex == 34) and (mapvars.vGetBuyhouse03 ~= 1),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 83],
	Text	= Game.NPCText[VITX + 225],
}

NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 34) and (mapvars.vGetBuyhouse03 ~= 1),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 84], ----buy house
	Ungive	= function()
			if Party.Gold > 40000 then
				Party.Gold = Party.Gold - 40000
				mapvars.vGetBuyhouse03 = 1
				evt.PlaySound(133)
				Message(Game.NPCText[VITX + 292])
			else
				Message(Game.GlobalTxt[155])
			end
		end,
}

NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 34),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 89],
	Text	= Game.NPCText[VITX + 226],
}	

NPCTopic{     -- tk03-- Message MAN,find job to make money
	CanShow = || (mapvars.vNPCIndex == 37),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 70],
	Text	= Game.NPCText[VITX + 216],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 37),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 71],
	Text	= Game.NPCText[VITX + 217],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 37) and (Q.Activethe7StarsDefenseNetwork ~= "Done"),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 72],
	Text	= Game.NPCText[VITX + 218],
}
NPCTopic{  --- tk03. Manager, Ra
	CanShow = || (mapvars.vNPCIndex == 38) and (Q.Activethe7StarsDefenseNetwork == "Done"),
	Slot	= 0, 
	Topic	= Game.NPCTopic[VITP + 112],
	Ungive	= function()
		Message(Game.NPCText[VITX + 338])
		mapvars.vTalkAboutRealWeapon03 = 1
	end		
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 38) and (Q.TakeMessageTo3Lordtotk03 == nil),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 75],
	Text	= Game.NPCText[VITX + 220],
}
Quest{
	CanShow = || (mapvars.vNPCIndex == 38) and Party.QBits[1739] and mapvars.vWeNeedaBow03 ~= 1,
	Slot	= 2,
	"GettheMaterialofBow",
	Quest = 1740,
	QuestItem = {{204, Count =5},
		{209, Count =5},
		{214, Count =5},
		{219, Count =5},
		{1006, Count =5},
		{1011, Count =5},
		{1016, Count =5},
		{1021, Count =5},
		{1762, Count =5},
		{1763, Count =5},
		{1764, Count =5},},
    Exp =  20000,
    Gold = 20000,
	Done = function()
		vMyDone(3)		
	end,	
}
.SetTexts{
    Topic = Game.ItemsTxt[1360].Name..vars.vMyGlobalTxt[11], 
    Give = Game.NPCText[VITX + 42],
    Done = Game.NPCText[VITX + 46],
	After = Game.NPCText[VITX + 46], 
    Undone = Game.NPCText[VITX + 50],
    TopicDone = Game.GlobalTxt[527],
}
Quest{
	"GetaBowforParty",
	CanShow	= || (mapvars.vNPCIndex == 38) and (mapvars.vWeNeedaBow03 == 1),
	Slot	= 2, 
	Quest	= 1748,
	QuestItem	= {{204, Count =5},
		{209, Count =5},
		{214, Count =5},
		{219, Count =5},
		{1006, Count =5},
		{1011, Count =5},
		{1016, Count =5},
		{1021, Count =5},
		{1762, Count =5},
		{1763, Count =5},
		{1764, Count =5},},
	RewardItem = 1360,
	Done = function()
		vMyDone(3,5)
		Party.QBits[1739] = false
		Game.Time = Game.Time + 2 * const.Day
	end	
}
.SetTexts{
    Topic = Game.NPCTopic[VITP + 22], 
    Give = Game.NPCText[VITX + 55],
    Done = Game.NPCText[VITX + 57],
    Undone = Game.NPCText[VITX + 60], 
	TopicDone = false,
}
Quest{
	"FindUFOinTK03",
	CanShow = || (mapvars.vNPCIndex == 38) and (Q.TakeMessageTo3Lordtotk03 == "Done"),
	Slot	= 4, 
	Quest = 1767,
	Give = function()
		evt.SetSprite{SpriteId = 320,Name = "plane01a", Visible = true}
		evt.SetSprite{SpriteId = 326, Visible = true}	
		for i=1,3 do
			evt[0].Add{"Inventory", 341} --fly
			evt[0].Add{"Inventory", 320}
		end
		Party.QBits[1822] = false
	end,
	Exp =  5000,
    Gold = 5000,
	CheckDone = ||mapvars.vTalkwithDragon03 >0,
	Done = function()
		vMyDone(3)
	end,	
}
.SetTexts{
    Topic = string.format(Game.NPCTopic[VITP + 98], "UFO"),  
    Give = Game.NPCText[VITX + 308],
    Done = Game.NPCText[VITX + 309],
    Undone = Game.NPCText[VITX + 310],
	TopicDone = false,
}
 
NPCTopic{  ----tk03 HLR cow
	CanShow = || (mapvars.vNPCIndex == 39) and (mapvars.vTalkwithCow03 ~= 1),
	Slot	= 0,
	Topic	= Game.NPCTopic[1437],  
	Ungive	= function()				
		Message(string.format(Game.NPCText[VITX + 147],Game.NPC[VINPC + 41].Name))
		Party.Gold = Party.Gold + 5000
		evt.PlaySound(133)
		mapvars.vTalkwithCow03 = 1
	end,
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 39) and (mapvars.vTalkwithCow03 == 1),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 77],
	Text	= Game.NPCText[VITX + 221],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 39) and (mapvars.vTalkwithCow03 == 1),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 78],
	Text	= Game.NPCText[VITX + 222],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 39) and (mapvars.vTalkwithCow03 == 1),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 79],
	Text	= Game.NPCText[VITX + 223],
}

NPCTopic{  -- tk03. HLR TuoerJin
	CanShow = || (mapvars.vNPCIndex == 40),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 80],
	Text	= Game.NPCText[VITX + 224],
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 40) and (mapvars.vHouseCanWork03 ~= 1) and (mapvars.vGetBuyhouse03 == 1),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 81], 
	Ungive	= function()
			if Party.Gold < 3000 then
				Message(Game.NPCText[125])
				return
			end
			Party.Gold = Party.Gold - 3000
			evt.PlaySound(133)
			mapvars.vHouseCanWork03 = 1
			vars.vRemainDay[5][1] = 1	
			vars.vRemainDay[5][2] = Game.Month - 1
			Message(Game.NPCText[VITX + 290])
		end,
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 40) and (vars.vRemainDay[5][2] ~= Game.Month) and (mapvars.vGetBuyhouse03 == 1) and (mapvars.vHouseCanWork03 == 1),
	Slot	= 2, 
	Topic	= Game.NPCTopic[VITP + 82], 
	Ungive	= function()				
			local VRG = math.random(1500,2000)
			local VRCNT = Game.Month - vars.vRemainDay[5][2]
			if VRCNT < 0 then 
				VRCNT = VRCNT + 12
			end	
			Party.Gold = Party.Gold + VRCNT * VRG
			evt.PlaySound(133)
			vars.vRemainDay[5][2] = Game.Month
			Message(string.format(Game.NPCText[VITX + 291].."("..tostring(VRCNT)..")",VRCNT * VRG))
		end,
}
local vTreeHouseTopic = vMySplit(Game.NPCText[VITX + 423] ,{","}) or {}
NPCTopic{  ---Dragon 9
	CanShow = ||(mapvars.vNPCIndex == 41),
	Slot	= 0,
	Topic	= vTreeHouseTopic[1],
	Ungive = function()
		if vMyChekandSubGolds(3000) == "" then
			ReloadHouse(1607)
		end	
	end,
}
NPCTopic{  
	CanShow = ||(mapvars.vNPCIndex == 41),
	Slot	= 1,
	Topic	= vTreeHouseTopic[2],
	Ungive = function()
		if vMyChekandSubGolds(3000) == "" then
			ReloadHouse(1615)
		end	
	end,
}

NPCTopic{  ---Dragon 8
	CanShow = ||(mapvars.vNPCIndex == 42),
	Slot	= 0,
	Topic	= vTreeHouseTopic[3],
	Ungive = function()
		if vMyChekandSubGolds(3000) == "" then
			ReloadHouse(1613)
		end	
	end,
}
NPCTopic{  
	CanShow = ||(mapvars.vNPCIndex == 42),
	Slot	= 1,
	Topic	= vTreeHouseTopic[4],
	Ungive = function()
		if vMyChekandSubGolds(3000) == "" then
			ReloadHouse(1611)
		end	
	end,
}
NPCTopic{  
	CanShow = ||(mapvars.vNPCIndex == 42),
	Slot	= 2,
	Topic	= vTreeHouseTopic[5],
	Ungive = function()
		if vMyChekandSubGolds(3000) == "" then
			ReloadHouse(1609)
		end	
	end,
}

NPCTopic{  ---Dragon 7
	CanShow = ||(mapvars.vNPCIndex == 43),
	Slot	= 0,
	Topic	= Game.GlobalTxt[283],
	Ungive = function()
		vMySpellCheck(0)
	end,
}
NPCTopic{  
	CanShow = ||(mapvars.vNPCIndex == 43),
	Slot	= 1,
	Topic	= Game.GlobalTxt[284],
	Ungive = function()
		vMySpellCheck(1)
	end,
}

NPCTopic{  
	CanShow = ||(mapvars.vNPCIndex == 43),
	Slot	= 2,
	Topic	= Game.GlobalTxt[285],
	Ungive = function()
		vMySpellCheck(2)
	end,
}

NPCTopic{  
	CanShow = ||(mapvars.vNPCIndex == 43),
	Slot	= 3,
	Topic	= Game.GlobalTxt[286],
	Ungive = function()
		vMySpellCheck(3)
	end,
}

NPCTopic{  ---Dragon 6
	CanShow = ||(mapvars.vNPCIndex == 44),
	Slot	= 0,
	Topic	= Game.GlobalTxt[289],
	Ungive = function()
		vMySpellCheck(4)
	end,
}

NPCTopic{  
	CanShow = ||(mapvars.vNPCIndex == 44),
	Slot	= 1,
	Topic	= Game.GlobalTxt[290],
	Ungive = function()
		vMySpellCheck(5)
	end,
}
NPCTopic{  
	CanShow = ||(mapvars.vNPCIndex == 44),
	Slot	= 2,
	Topic	= Game.GlobalTxt[291],
	Ungive = function()
		vMySpellCheck(6)
	end,
}
Quest{ ---Dragon 5
	CanShow = ||(mapvars.vNPCIndex == 45),
	Slot	= 0,
	"SaveGirlWalli",
	Quest = 1808,
    Exp =  5000,
    Gold = 10000,
	CheckDone = || (vars.vSaveWalliOK == 1),
	Done = function()
		vMyDone(4)
		ExitCurrentScreen()
	end,	
}
.SetTexts{
	Topic = Game.NPC[VINPC + 8].Name,
	TopicGiven = Game.NPCTopic[29],
    Give = Game.NPCText[VITX + 474],
	Undone = Game.NPCText[VITX + 475],
    Done = Game.NPCText[VITX + 476],    
    TopicDone = false,
}
NPCTopic{  ---Dragon 5
	CanShow = ||(mapvars.vNPCIndex == 45) and (Q.SaveGirlWalli == "Done"),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 43],
	Ungive = function()
		local vD = vCheckRemainDays(4) 
		if vD > 0 then
			Message(Game.GlobalTxt[561].."("..tostring(vD)..")")
			return
		end			
		local vStr = "1."..Game.ItemsTxt[983].Name.." 2."..Game.ItemsTxt[984].Name.." 3."..Game.ItemsTxt[985].Name.." 4."..Game.ItemsTxt[986].Name.." ( +"..tostring(mapvars.vNumberofGodLevelItems06).." "..Game.ItemsTxt[987].Name..")\n"..Game.NPCText[VITX + 121] 
		local Answer = vMyQuestion(vStr,"",0)
		local vJ = tonumber(Answer)	
		if vJ and (vJ > 0) and (vJ < 5) then	
			if vMyChekandSubGolds(300000) ~= "" then
				return
			end	
			mapvars.vNumberofGodLevelItems06 = math.min(mapvars.vNumberofGodLevelItems06 or 1,8)
			if not evt.CheckItemsCount{MinItemIndex = 987,MaxItemIndex = 987, Count = mapvars.vNumberofGodLevelItems06} then
				Message(string.format(Game.NPCText[VITX + 103],Game.ItemsTxt[987].Name))
				return			
			end			
			evt.Add("Inventory",982 + vJ)
			Game.Time = Game.Time + const.Day
			vars.vRemainDay[4][2] = Game.Time
			evt.RemoveItems{MinItemIndex = 987,MaxItemIndex = 987, Count = mapvars.vNumberofGodLevelItems06}
			mapvars.vNumberofGodLevelItems06 = mapvars.vNumberofGodLevelItems06 + 2
		end
	end,
}
NPCTopic{  ---Dragon 4
	CanShow = ||(mapvars.vNPCIndex == 46),
	Slot	= 0,
	Topic	= Game.GlobalTxt[287],
	Ungive = function()
		vMySpellCheck(7)
	end,
}

NPCTopic{  
	CanShow = ||(mapvars.vNPCIndex == 46),
	Slot	= 1,
	Topic	= Game.GlobalTxt[288],
	Ungive = function()
		vMySpellCheck(8)
	end,
}
Quest{  ---WaerDelama
	CanShow = || (mapvars.vNPCIndex == 50 or mapvars.vNPCIndex == 54) and (Q.Find4GameCDs == "Done"),
	Slot	= 0,
	"LetXiaoFangGo",
	Quest = 1794,
    Exp =  20000,
    Gold = 20000,
	CheckDone = || (vars.vTalkwithXiaoFang06 == 2),
	Give = function()
		Party.QBits[1795] = true
	end,
	Done = function()
		Party.AutonotesBits[735] = true			
		vMyDone(4)				
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 68],
	TopicGiven = Game.NPCTopic[29],
    Give = string.format(Game.NPCText[VITX + 424],vars.vMyNewNames[63],"\n",vars.vMyNewNames[16],vars.vMyNewNames[16],vars.vMyNewNames[16]),
    Done = Game.NPCText[VITX + 426],
	After = string.format(Game.NPCText[VITX + 428],"\n"),
    Undone = string.format(Game.NPCText[VITX + 424],vars.vMyNewNames[63],"\n",vars.vMyNewNames[16],vars.vMyNewNames[16],vars.vMyNewNames[16]),
    TopicDone = Game.NPCTopic[297],
}
NPCTopic{  --- Win tk06
	CanShow = || (mapvars.vNPCIndex == 51),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 133],
	Ungive = function()
		if vMyChekandSubGolds(8000) ~= "" then
			return
		end	
		vRepairedAllItems()
		evt.PlaySound(205)
		Message(Game.GlobalTxt[569])
	end	
}
NPCTopic{  --- Win tk06
	CanShow = || (mapvars.vNPCIndex == 51) and (mapvars.vAskWinnertoHelp06 ~= 1) and (vars.vFindSparkinTKG08 > 0),
	Slot	= 1,
	Topic	= "["..Game.NPCTopic[1714].."]",
	Text	= Game.NPCText[VITX + 435],
	Ungive = function()
		for i,v in Party do
			v.AgeBonus = 0
		end
		evt.All.Add{"HP", Value = 0}	
		Game.Time = Game.Time + (2 * const.Day)			
		Party.RestAndHeal()					
		mapvars.vAskWinnertoHelp06 = 1
		Party.QBits[1796] = false
		Party.QBits[1798] = true	
	end	
}
NPCTopic{  --- Solaso3
	CanShow = || (mapvars.vNPCIndex == 53),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 92],
	Text	= string.format(Game.NPCText[VITX + 429],vars.vMyNewNames[15], vars.vMyNewNames[18])
}
NPCTopic{  
	CanShow = || (mapvars.vNPCIndex == 53) and (Q.LetXiaoFangGo == "Given"),
	Slot	= 1,
	Topic	= vars.vMyNewNames[16]..vars.vMyGlobalTxt[11],
	Ungive	= function()
		evt.Add{"HP", Value = 0}
		Message(string.format(Game.NPCText[VITX + 427],vars.vMyNewNames[16],vars.vMyNewNames[15]))
	end,	
}
NPCTopic{  --- Solaso tk06
	CanShow = || (mapvars.vNPCIndex == 55) and (Q.LetXiaoFangGo == "Given"),
	Slot	= 0,
	Topic	= vars.vMyNewNames[63],
	Ungive	= function()
		Party.AutonotesBits[730] = true
		evt.Add{"HP", Value = 0}
		Message(string.format(Game.NPCText[VITX + 430],vars.vMyNewNames[63], vars.vMyNewNames[16], vars.vMyNewNames[63]))
	end,	
}
NPCTopic{  
	CanShow = || (mapvars.vNPCIndex == 55) and (Q.LetXiaoFangGo == "Given") and (vars.vFindSparkinTKG08 == 0) and (Party.AutonotesBits[730]),
	Slot	= 1,
	Topic	= string.format(Game.NPCTopic[VITP + 144],"[ "..Game.MapStats[226].Name.." ]"),
	Ungive = function()
		if Game.Hour < 2 or Game.Hour > 4 or (Game.DayOfMonth % 7 ~= 6) then
			Message(Game.GlobalTxt[561])
			return
		end
		ExitCurrentScreen()
		evt.MoveToMap{LookAngle = 1, Icon = 8, Name = "tkg08.odm"}
	end
}
NPCTopic{  --- tk01 Gamma academy L1, HuangQuan
	CanShow = || (mapvars.vNPCIndex == 56) and (mapvars.vBeginHQKY01 ~= 1) and (vars.vGammaL1Answer == 0) and(vars.vPassedGammaLevel == 0),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 160],
	Ungive = function()
		if vars.vGammaL1Answer == 0 then
			local vTNum = math.random(0,1)
			local vRes = vMyQuestion(Game.NPCText[VITX + 459].."\n"..vars.vGammaQuestionDesc[vTNum * 2 + 1],tostring(vars.vGammaQuestInfo[vTNum + 5]),0)
			if (vRes == "") then
				vars.vGammaL1Answer = 1
				Message("OK!")
			else			
				XYZ(Party,0,0,0)
				ExitCurrentScreen()	
			end	
		end	
	end
}	
NPCTopic{  --- tk01 Gamma academy L1, HuangQuan
	CanShow = || (mapvars.vNPCIndex == 56) and (mapvars.vBeginHQKY01 ~= 1) and (vars.vGammaL1Answer == 1),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 158],
	Text	= string.format(Game.NPCText[VITX + 125],Game.GlobalTxt[431]),	
}
NPCTopic{
	CanShow = || (mapvars.vNPCIndex == 56) and (mapvars.vBeginHQKY01 < 1) and ((vars.vGammaL1Answer == 1)or(vars.vPassedGammaLevel > 0)),
	Slot	= 1,
	Topic	= Game.GlobalTxt[174]..vars.vMyGlobalTxt[11],
	Ungive = function()
		if (Q.Find3EnerySources == "Done") and (Q.WatchtheTopMonstersFight10Times == "Done") and (Q.Win3WGoldBigorSmallinTK02 == "Done") and (vars.vPassedGammaLevel < 1) then			
			evt.Add{"HP", Value = 0}
			vars.vPassedGammaLevel = 1
			vars.vGameInfo[6] = vars.vGameInfo[6] + 1		
			vTmpStr,vars.vItem983SkillList,vars.vItem983SkillDesc,vars.vItem983SkillStr = vSyncCUXItemInfo(983,vars.vItem983SkillStr,15 + 10 * vars.vPassedGammaLevel,"-1")
			vTmpStr,vars.vItem984SkillList,vars.vItem984SkillDesc,vars.vItem984SkillStr = vSyncCUXItemInfo(984,vars.vItem984SkillStr,15 + 10 * vars.vPassedGammaLevel,"2")
			vTmpStr,vars.vItem985SkillList,vars.vItem985SkillDesc,vars.vItem985SkillStr = vSyncCUXItemInfo(985,vars.vItem985SkillStr,15 + 10 * vars.vPassedGammaLevel,"4")
			vTmpStr,vars.vItem986SkillList,vars.vItem986SkillDesc,vars.vItem986SkillStr = vSyncCUXItemInfo(986,vars.vItem986SkillStr,15 + 10 * vars.vPassedGammaLevel,"19",0)
			for i=0,Party.Count -1 do
				Game.CountItemBonuses(Party.PlayersIndexes[i])
			end
			Party.AutonotesBits[731] = true
			Message(string.format(Game.NPCText[VITX + 452],Game.GlobalTxt[431]))				
			Game.Time = Game.Time + const.Day
			mapvars.vBeginHQKY01 = 2
		elseif vars.vPassedGammaLevel >= 1 then
			Message(string.format(Game.NPCText[VITX + 480],Game.GlobalTxt[431],Game.MapStats[210].Name,vars.vMyNewNames[55]))
		elseif mapvars.vBeginHQKY01 < 2 then
			mapvars.vBeginHQKY01 = 1
		end
	end,
}
NPCTopic{  
	CanShow = || (mapvars.vNPCIndex == 56) and (mapvars.vBeginHQKY01 == 2) and (vars.vPassedGammaLevel == 1),
	Slot	= 1,
	Topic	= Game.GlobalTxt[174]..vars.vMyGlobalTxt[11],
	Text	= string.format(Game.NPCText[VITX + 480],Game.GlobalTxt[431],Game.MapStats[210].Name,vars.vMyNewNames[55]),	
}
Quest{   
	CanShow = ||(mapvars.vNPCIndex == 56) and (Map.Name == "tk01.odm") and (mapvars.vBeginHQKY01 == 1),
	"Find3EnerySources",		
	Quest = 1800,
	Slot = 2,
	Exp =  10000,
	Gold = 20000,	
	QuestItem = {981, Count = 3},
	Done = function()
		vMyDone(3)	
		mapvars.vBeginHQKY01 = 0
	end,
	}	
	.SetTexts{
		Topic = Game.NPCTopic[29].."1",
		Give =  Game.NPCText[VITX + 447],
		Undone = Game.NPCText[VITX + 450],
		Done = Game.NPCText[VITX + 451],
		TopicDone = false,
}
Quest{   
	CanShow = ||(mapvars.vNPCIndex == 56) and (Map.Name == "tk01.odm") and (mapvars.vBeginHQKY01 == 1),
	"WatchtheTopMonstersFight10Times",		
	Quest = 1801,
	Slot = 3,
	Exp =  5000,
	Gold = 5000,	
	CheckDone = function()
		return vars.vGammaQuestInfo[3] >= 10
	end,	
	Done = function()
		vMyDone(3)
		mapvars.vBeginHQKY01 = 0
	end,
	}	
	.SetTexts{
		Topic = Game.NPCTopic[29].."2",
		Give =  Game.NPCText[VITX + 455],
		Undone = Game.NPCText[VITX + 450],
		Done = Game.NPCText[VITX + 451],
		TopicDone = false,
}
Quest{   
	CanShow = ||(mapvars.vNPCIndex == 56) and (Map.Name == "tk01.odm") and (mapvars.vBeginHQKY01 == 1),
	"Win3WGoldBigorSmallinTK02",		
	Quest = 1802,
	Slot = 4,
	Exp =  5000,
	Gold = 5000,	
	CheckDone = function()
		return vars.vGammaQuestInfo[2] >= 30000
	end,	
	Done = function()
		vMyDone(3)	
		mapvars.vBeginHQKY01 = 0
	end,
	}	
	.SetTexts{
		Topic = Game.NPCTopic[29].."3",
		Give =  Game.NPCText[VITX + 449],
		Undone = Game.NPCText[VITX + 450],
		Done = Game.NPCText[VITX + 451],
		TopicDone = false,
}
Quest{ ----buy Eng bottle
	CanShow = || (mapvars.vNPCIndex == 56) and (Q.BuyOneEneryBox == "Given") and (vars.vLostItemID[14][1] == 0),
	Slot	= 4,
	Done = function()
		vars.vLostItemID[14][1] = 1
	end,	
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[981].Name),
	},
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 10000, 
	RewardItem = 981,
}

NPCTopic{  --- Gamma academy L2 
	CanShow = || (mapvars.vNPCIndex == 57) and (mapvars.vGammaHRKY03 ~= 1),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 158],
	Ungive = function()
		if vars.vPassedGammaLevel < 1 then
			Message(string.format(Game.NPCText[VITX + 130],Game.GlobalTxt[431]))
		else
			Message(string.format(Game.NPCText[VITX + 210],Game.GlobalTxt[433]))	
		end
	end,	
}
NPCTopic{  
	CanShow = || (mapvars.vNPCIndex == 57) and (mapvars.vGammaHRKY03 < 1) and (vars.vPassedGammaLevel >= 1),
	Slot	= 1,
	Topic	= Game.GlobalTxt[174]..vars.vMyGlobalTxt[11],
	Ungive = function()
		if (Q.Win3WGoldCalc24inTK02 == "Done") and (Q.SoloPassChallenge2TimesTK02 == "Done") and (vars.vPassedGammaLevel < 2) then			
			evt.Add{"HP", Value = 0}
			vars.vPassedGammaLevel = 2
			vars.vGameInfo[6] = vars.vGameInfo[6] + 1		
			vTmpStr,vars.vItem983SkillList,vars.vItem983SkillDesc,vars.vItem983SkillStr = vSyncCUXItemInfo(983,vars.vItem983SkillStr,15 + 10 * vars.vPassedGammaLevel,"-1")
			vTmpStr,vars.vItem984SkillList,vars.vItem984SkillDesc,vars.vItem984SkillStr = vSyncCUXItemInfo(984,vars.vItem984SkillStr,15 + 10 * vars.vPassedGammaLevel,"2")
			vTmpStr,vars.vItem985SkillList,vars.vItem985SkillDesc,vars.vItem985SkillStr = vSyncCUXItemInfo(985,vars.vItem985SkillStr,15 + 10 * vars.vPassedGammaLevel,"4")
			vTmpStr,vars.vItem986SkillList,vars.vItem986SkillDesc,vars.vItem986SkillStr = vSyncCUXItemInfo(986,vars.vItem986SkillStr,15 + 10 * vars.vPassedGammaLevel,"19",0)
			for i=0,Party.Count -1 do
				Game.CountItemBonuses(Party.PlayersIndexes[i])
			end	
			Party.AutonotesBits[732] = true
			Message(string.format(Game.NPCText[VITX + 457],Game.GlobalTxt[433],Game.GlobalTxt[433]))	
			Game.Time = Game.Time + const.Day
			mapvars.vGammaHRKY03 = 2
		elseif vars.vPassedGammaLevel >= 2 then
			Message(string.format(Game.NPCText[VITX + 480],Game.GlobalTxt[433],Game.MapStats[211].Name,vars.vMyNewNames[61]))
		elseif mapvars.vGammaHRKY03 < 2 then
			mapvars.vGammaHRKY03 = 1
		end
	end,
}
NPCTopic{  
	CanShow = || (mapvars.vNPCIndex == 57) and (mapvars.vGammaHRKY03 == 2) and (vars.vPassedGammaLevel == 2),
	Slot	= 1,
	Topic	= Game.GlobalTxt[174]..vars.vMyGlobalTxt[11],
	Text	= string.format(Game.NPCText[VITX + 480],Game.GlobalTxt[433],Game.MapStats[211].Name,vars.vMyNewNames[61]),	
}
Quest{   
	CanShow = ||(mapvars.vNPCIndex == 57) and (Map.Name == "tk03.odm") and (mapvars.vGammaHRKY03 == 1),
	"Win3WGoldCalc24inTK02",		
	Quest = 1803,
	Slot = 2,
	Exp =  5000,
	Gold = 5000,	
	CheckDone = function()
		return vars.vGammaQuestInfo[1] >= 30000
	end,
	Done = function()
		vMyDone(3)	
		mapvars.vGammaHRKY03 = 0
	end,
	}	
	.SetTexts{
		Topic = Game.NPCTopic[29].."1",
		Give =  Game.NPCText[VITX + 448],
		Undone = Game.NPCText[VITX + 450],
		Done = Game.NPCText[VITX + 451],
		TopicDone = false,
}
Quest{   
	CanShow = ||(mapvars.vNPCIndex == 57) and (Map.Name == "tk03.odm") and (mapvars.vGammaHRKY03 == 1),
	"SoloPassChallenge2TimesTK02",		
	Quest = 1804,
	Slot = 3,
	Exp =  10000,
	Gold = 20000,	
	CheckDone = function()
		return vars.vGammaQuestInfo[4] >= 2
	end,	
	Done = function()
		vMyDone(4)	
		mapvars.vGammaHRKY03 = 0
	end,
	}	
	.SetTexts{
		Topic = Game.NPCTopic[29].."2",
		Give =  Game.NPCText[VITX + 456],
		Undone = Game.NPCText[VITX + 450],
		Done = Game.NPCText[VITX + 451],
		TopicDone = false,
}

----------------------------
NPCTopic{   -- Colosseum Master - 1
	CanShow = ||(mapvars.vNPCIndex == 58) and (Map.Name == "tk01i.blv"),
	Topic	= vars.vTK01iStrings[1],
	Slot = 0,
	Ungive	= function()		
		if mapvars.VSEECNT < 5  and mapvars.VSEECNT >=0 and mapvars.VSEEFLAG == 1 then
			local vRes = vMyQuestion(string.format(Game.NPCText[VITX + 106],5-mapvars.VSEECNT,"\n"),"1",0)
			if vRes ~= "" then
				return
			end	
		else 	
			local vRes = vMyQuestion(string.format(Game.NPCText[VITX + 107],"\n"),"1",0)
			if vRes ~= "" then
				return	
			end
		end	
		if not evt.All.Cmp("Inventory",1381) then
			Message(string.format(Game.NPCText[VITX + 103],Game.ItemsTxt[1381].Name))
		else
			evt.Subtract("Inventory",1381)
			evt.PlaySound(145)
			mapvars.VSEECNT = 0
			mapvars.VSEEFLAG = 1
			vClearMonsters()	
			Message(Game.NPCText[VITX + 108])
		end	
	end,
	}
NPCTopic{
	CanShow = ||(mapvars.vNPCIndex == 58) and (Map.Name == "tk01i.blv"),
	Topic	= vars.vTK01iStrings[2],
	Slot = 1,
	Ungive	= function()
		local Answer = vMyQuestion(string.format(Game.NPCText[VITX + 109],"\n"),"",0)
		if Answer ~= "0" then
			local vlast = vMySplit(Answer, {"-"})
			if #vlast ~= 2 then
				return
			end
			if not evt.All.Cmp("Inventory",1381) then
				Message(string.format(Game.NPCText[VITX + 103],Game.ItemsTxt[1381].Name))
			else
				evt.Subtract("Inventory",1381)
				evt.PlaySound(145)
				mapvars.VSEEFLAG = 2
				mapvars.VSEECNT = 0
				vClearMonsters()	
				mapvars.MonAttack01ia, mapvars.MonAttack01ib = tonumber(vlast[1]), tonumber(vlast[2])
				Message(Game.NPCText[VITX + 108])
			end	
		end
	end,		
	}	

NPCTopic{
	CanShow = ||(mapvars.vNPCIndex == 58) and (Map.Name == "tk01i.blv"),
	Topic	= "[ "..Game.GlobalTxt[80].." ]",
	Slot = 2,
	Ungive	= function()
		ExitCurrentScreen()
		evt.MoveToMap{X = 5333, Y = -3921, Z = 32, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 6, Name = "tk02.odm"}
	end,
	}
NPCTopic{ -- Colosseum Master2
	CanShow = ||(mapvars.vNPCIndex == 59) and (Map.Name == "tk01i.blv"),
	Topic	= vars.vTK01iStrings[4],
	Slot = 0,
	Ungive	= function()		
		if (Game.DayOfMonth ~= 4) and (Game.DayOfMonth ~= 14) and (Game.DayOfMonth ~= 24) then
			Message(Game.GlobalTxt[561].."(5th,15th,25th)")
			return
		end	
		if (mapvars.VWINCNT1 >= mapvars.VWINMAX1 ) then
			if vGet01 ~= 1 then
				Message(Game.NPCText[VITX + 176])
			else
				Message(Game.NPCText[VITX + 172])
			end
		elseif mapvars.VWINCNT1 < 0 then
			if not evt.All.Cmp("Inventory",1381) then
				Message(string.format(Game.NPCText[VITX + 103],Game.ItemsTxt[1381].Name))
				return
			end		
			local vRes = vMyQuestion(string.format(Game.NPCText[VITX + 165],mapvars.VWINMAX1,"\n"),"1",0)  
			if  vRes ~= "" then
				return
			end
			evt.Subtract("Inventory",1381)
			evt.PlaySound(145)
			mapvars.VWINCNT1 = 0
			mapvars.VSEEFLAG = 3			
			Message(Game.NPCText[VITX + 108])	
		else
			mapvars.VSEEFLAG = 3
			Message(Game.NPCText[VITX + 174].."("..tostring(mapvars.VWINCNT1)..")")
		end
	end,		
	}		
NPCTopic{
	CanShow = ||(mapvars.vNPCIndex == 59) and (Map.Name == "tk01i.blv"),
	Topic	= vars.vTK01iStrings[5],
	Slot = 1,
	Ungive	= function()
		if (Game.DayOfMonth ~= 1) and (Game.DayOfMonth ~= 11) and (Game.DayOfMonth ~= 21) then
			Message(Game.GlobalTxt[561].."(2nd,12th,22nd)")
			return
		end	
		if (mapvars.VWINCNT2 >= mapvars.VWINMAX2 ) then
			if vGet02 ~= 1 then
				Message(Game.NPCText[VITX + 176])
			else
				Message(Game.NPCText[VITX + 172])
			end
		elseif mapvars.VWINCNT2 < 0 then
			if not evt.All.Cmp("Inventory",1381) then
				Message(string.format(Game.NPCText[VITX + 103],Game.ItemsTxt[1381].Name))
				return
			end			
			local Answer = vMyQuestion(string.format(Game.NPCText[VITX + 154],mapvars.VWINMAX2,"(1."..vars.vMyGlobalTxt[6]..", 2."..vars.vMyGlobalTxt[7]..", 3."..vars.vMyGlobalTxt[8]..", 0."..vars.vMyGlobalTxt[10]..")"),"",0) 
			mapvars.vsoloCDlevel01i = tonumber(Answer) or 0
			if mapvars.vsoloCDlevel01i > 3 or mapvars.vsoloCDlevel01i < 1 then
				return
			end
			evt.Subtract("Inventory",1381)
			evt.PlaySound(145)
			mapvars.VWINCNT2 = 0
			mapvars.VSEEFLAG = 4
			Game.CurrentPlayer = 0	
			if Party.count > 1 then
				for i = Party.Count-1,1,-1 do
					pcall(DismissCharacter(i))
				end	
			end				
			Message(Game.NPCText[VITX + 108].."\n".."=== "..vars.vTK01iStrings[6].." ===")	
		else
			mapvars.VSEEFLAG = 4
			Message(Game.NPCText[VITX + 174].."("..tostring(mapvars.VWINCNT2)..")")
		end
	end,		
}
NPCTopic{
	CanShow = ||(mapvars.vNPCIndex == 59) and (Map.Name == "tk01i.blv"),
	Topic	= vars.vTK01iStrings[10],
	Slot	= 2,
	Ungive	= function()
		local vCItemStr = vMyNotGetGodLevelList()
		if vars.vGammaQuestInfo[4] <= 2 then
			Message(vCItemStr.."\n".."--=( "..Game.GlobalTxt[640]..tostring(vars.vGammaQuestInfo[4]).." )=--")
		else
			Message(vCItemStr)
		end	
	end,
	}
Quest{ ----buy tokenstone 
	CanShow = ||(mapvars.vNPCIndex == 59) and (Map.Name == "tk01i.blv"),
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[1381].Name),
		Undone = Game.GlobalTxt[155]
	},
	Slot = 3,
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 3000, 
	RewardItem = 1381,
}	
NPCTopic{  --- Gamma academy L4 
	CanShow = || (mapvars.vNPCIndex == 60) and (mapvars.vGammaHRKY05i ~= 1),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 158],
	Ungive = function()
		if vars.vPassedGammaLevel < 3 then
			Message(string.format(Game.NPCText[VITX + 130],Game.GlobalTxt[432]))
		else
			Message(string.format(Game.NPCText[VITX + 210],Game.GlobalTxt[225]))	
		end
	end,	
}
NPCTopic{  
	CanShow = || (mapvars.vNPCIndex == 60) and (mapvars.vGammaHRKY05i < 1) and (vars.vPassedGammaLevel >= 3),
	Slot	= 1,
	Topic	= Game.GlobalTxt[174]..vars.vMyGlobalTxt[11],
	Ungive = function()
		if (Q.FindtheBookWroteByAlpha == "Done") and (vars.vPassedGammaLevel < 4) then				
			evt.Add{"HP", Value = 0}
			vars.vPassedGammaLevel = 4
			vars.vGameInfo[6] = vars.vGameInfo[6] + 1		
			vTmpStr,vars.vItem983SkillList,vars.vItem983SkillDesc,vars.vItem983SkillStr = vSyncCUXItemInfo(983,vars.vItem983SkillStr,15 + 10 * vars.vPassedGammaLevel,"-1")
			vTmpStr,vars.vItem984SkillList,vars.vItem984SkillDesc,vars.vItem984SkillStr = vSyncCUXItemInfo(984,vars.vItem984SkillStr,15 + 10 * vars.vPassedGammaLevel,"2")
			vTmpStr,vars.vItem985SkillList,vars.vItem985SkillDesc,vars.vItem985SkillStr = vSyncCUXItemInfo(985,vars.vItem985SkillStr,15 + 10 * vars.vPassedGammaLevel,"4")
			vTmpStr,vars.vItem986SkillList,vars.vItem986SkillDesc,vars.vItem986SkillStr = vSyncCUXItemInfo(986,vars.vItem986SkillStr,15 + 10 * vars.vPassedGammaLevel,"19",0)
			for i=0,Party.Count -1 do
				Game.CountItemBonuses(Party.PlayersIndexes[i])
			end	
			Party.AutonotesBits[734] = true
			Message(string.format(Game.NPCText[VITX + 457],Game.GlobalTxt[225],Game.GlobalTxt[225]))	
			Game.Time = Game.Time + const.Day
			mapvars.vGammaHRKY05i = 2
		elseif vars.vPassedGammaLevel >= 4 then
			Message(string.format(Game.NPCText[VITX + 480],Game.GlobalTxt[225],Game.MapStats[220].Name,vars.vMyNewNames[62]))
		elseif mapvars.vGammaHRKY05i < 2 then
			mapvars.vGammaHRKY05i = 1
		end
	end,
}
NPCTopic{  
	CanShow = || (mapvars.vNPCIndex == 60) and (mapvars.vGammaHRKY05i == 2) and (vars.vPassedGammaLevel == 4),
	Slot	= 1,
	Topic	= Game.GlobalTxt[174]..vars.vMyGlobalTxt[11],
	Text	= string.format(Game.NPCText[VITX + 480],Game.GlobalTxt[225],Game.MapStats[220].Name,vars.vMyNewNames[62]),	
}
Quest{   
	CanShow = ||(mapvars.vNPCIndex == 60) and (Map.Name == "tk05i.blv") and (mapvars.vGammaHRKY05i == 1),
	"FindtheBookWroteByAlpha",		
	Quest = 1812,
	Slot = 1,
	Exp =  10000,
	Gold = 20000,
	QuestItem = {980, Count = 5},
	Done = function()
		vMyDone(4)	
		mapvars.vGammaHRKY05i = 0
	end,
	}	
	.SetTexts{
		Topic = Game.NPCTopic[29].."1",
		Give =  Game.NPCText[VITX + 483],
		Undone = Game.NPCText[VITX + 450],
		Done = Game.NPCText[VITX + 451],
		TopicDone = false,
}
NPCTopic{ --- Gamma academy L5, FTMS 
	CanShow = || (mapvars.vNPCIndex == 61) and (mapvars.VChooseFTMS11i < 1) and (vars.vPassedGammaLevel == 4),
	Slot	= 0,
	Topic	= Game.GlobalTxt[174]..vars.vMyGlobalTxt[11],
	Ungive = function()
		if (Q.GettheContentofAlphaBook == "Done") and (vars.vPassedGammaLevel < 5) then	
			evt.Add{"HP", Value = 0}
			vars.vPassedGammaLevel = 5			
			vars.vGameInfo[6] = vars.vGameInfo[6] + 1
			vTmpStr,vars.vItem983SkillList,vars.vItem983SkillDesc,vars.vItem983SkillStr = vSyncCUXItemInfo(983,vars.vItem983SkillStr,15 + 10 * vars.vPassedGammaLevel,"-1")
			vTmpStr,vars.vItem984SkillList,vars.vItem984SkillDesc,vars.vItem984SkillStr = vSyncCUXItemInfo(984,vars.vItem984SkillStr,15 + 10 * vars.vPassedGammaLevel,"2")
			vTmpStr,vars.vItem985SkillList,vars.vItem985SkillDesc,vars.vItem985SkillStr = vSyncCUXItemInfo(985,vars.vItem985SkillStr,15 + 10 * vars.vPassedGammaLevel,"4")
			vTmpStr,vars.vItem986SkillList,vars.vItem986SkillDesc,vars.vItem986SkillStr = vSyncCUXItemInfo(986,vars.vItem986SkillStr,15 + 10 * vars.vPassedGammaLevel,"19",0)
			for i=0,Party.Count -1 do
				Game.CountItemBonuses(Party.PlayersIndexes[i])
			end
			Party.AutonotesBits[737] = true
			Message(Game.NPCText[VITX + 501])			
			Game.Time = Game.Time + const.Day
			mapvars.VChooseFTMS11i = 2
		elseif mapvars.VChooseFTMS11i < 2 then
			mapvars.VChooseFTMS11i = 1
		end
	end,
}
Quest{   
	CanShow = ||(mapvars.vNPCIndex == 61) and (Map.Name == "tk11i.blv") and (mapvars.VChooseFTMS11i == 1),
	"GettheContentofAlphaBook",		
	Quest = 1826,
	Slot = 2,
	Exp =  10000,
	Gold = 20000,
	CheckDone = function()
		return vars.vGettheBookName == 1
	end,
	Done = function()
		vMyDone(4)	
		mapvars.VChooseFTMS11i = 0
	end,
	}	
	.SetTexts{
		Topic = Game.NPCTopic[29].."1",
		Give =  Game.NPCText[VITX + 499],
		Undone = Game.NPCText[VITX + 508],
		Done = Game.NPCText[VITX + 502],
		TopicDone = false,
}
NPCTopic{ 
	CanShow = || (mapvars.vNPCIndex == 61) and (vars.vPassedGammaLevel >= 4) and (mapvars.VChooseFTMS11i ~= 1),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 8],
	Text	= Game.NPCText[VITX + 502],
}

----------------------Special NPC in NPCdata-------------
QuestNPC = 32  -- Wamhog Guthirc 
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{32, 97} 
Quest{
	CanShow = ||(vars.vGive638toParty ~= 1),
	Slot	= 0,
    "FindtheDriudCirclePower",
	Quest = 1806,
	QuestItem = 638,  -- Druid Circle Power
    Exp =  5000,
    Gold = 8000,
	Done = function()
		vMyDone(4)	
		ExitCurrentScreen()
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[1793],
	Give = Game.NPCText[VITX + 460], 
	TopicGiven = Game.NPCTopic[29],	
	Done = Game.NPCText[VITX + 462],
	Undone = Game.NPCText[VITX + 461],
	TopicDone = Game.GlobalTxt[527],
	After = Game.NPCText[VITX + 463],
}
NPCTopic{
	CanShow = || (Q.FindtheDriudCirclePower == "Done") and ( Q.FindDruidCPfromMM8NPC ~= nil),
	Slot	= 1,
	Topic	= Game.ItemsTxt[638].Name,
	Ungive	= function()		
		if vars.vGive638toParty == 0 then
			local vRes = vMyQuestion(string.format(Game.NPCText[VITX + 140], 50000,"\n"),"1",50000) --error
			if (vRes == "") then
				vars.vGive638toParty = 1
				evt.Add{"Inventory",638}
			end
		else
			Message(string.format(Game.NPCText[VITX + 145], Game.ItemsTxt[638].Name))
		end	
	end,
}
QuestNPC = VINPC + 13 --Roc
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 13, 97} 
NPCTopic{---tk01.  XiaoPeng
	CanShow = ||(vars.vPassedGammaLevel < 1),
	Slot 	= 0,
	Topic	= Game.NPCTopic[VITP + 158]..": "..Game.NPCTopic[VITP + 160],
	Ungive	= function()
		Message(string.format(Game.NPCText[VITX + 422],vars.vGammaQuestionDesc[2], vars.vGammaQuestionDesc[4]))
	end,
	}
NPCTopic{ -- hint
	Slot 	= 1,
	Topic = Game.NPCTopic[VITP + 158]..": "..Game.GlobalTxt[317],
	Ungive	= function()
		local vMesg = ""
		if vars.vPassedGammaLevel == 0 then
			vMesg = Game.MapStats[208].Name.."-"..vars.vMyNewNames[54].."( "..Game.GlobalTxt[431]..")"
		elseif vars.vPassedGammaLevel == 1 then
			vMesg = Game.MapStats[210].Name.."-"..vars.vMyNewNames[55].."( "..Game.GlobalTxt[433]..")"
		elseif vars.vPassedGammaLevel == 2 then
			vMesg = Game.MapStats[211].Name.."-"..vars.vMyNewNames[61].."( "..Game.GlobalTxt[432]..")"
		elseif vars.vPassedGammaLevel == 3 then
			vMesg = Game.MapStats[216].Name.."-"..vars.vMyNewNames[60].."( "..Game.GlobalTxt[225]..")"
		elseif (vars.vPassedGammaLevel == 4) then
			vMesg = Game.MapStats[220].Name..Game.MapStats[225].Name.."-"..vars.vMyNewNames[62].."( "..vars.vMyGlobalTxt[13]..")"
		end
		if vMesg == "" then
			vMesg = Game.GlobalTxt[536]
		else	
			vMesg = Game.NPCText[VITX + 497]..vMesg
		end	
		Message(vMesg)
	end,	
}
QuestNPC = VINPC + 40 --352 --Governor of TT
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 40, 97} 
NPCTopic{
	CanShow = ||(Q.KillGovernorofTT == "Given") and (not mapvars.vChooseFight7i) and (Map.Name== "tk07i.blv"),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 117],
	Ungive	= function()	
		Message(Game.NPCText[VITX + 339])
		mapvars.vChooseFight7i = true
	end,
}
NPCTopic{
	Slot	= 1,
	CanShow = || (Q.KillGovernorofTT == "Given") and mapvars.vChooseFight7i and (Map.Name== "tk07i.blv"),
	Topic	= Game.NPCTopic[VITP + 118],
	Ungive	= function()
		ExitCurrentScreen()
		evt.MoveToMap{LookAngle = 1, Icon = 10, Name="tk04.odm"}
	end,
}
NPCTopic{
	CanShow = || (Q.KillGovernorofTT == "Given") and mapvars.vChooseFight7i and (Map.Name== "tk07i.blv"),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 119],
	Ungive	= function()
		ExitCurrentScreen()
		Game.HostileTxt[137][0] = 4
		Game.HostileTxt[0][137] = 4			
		evt.SetMonGroupBit(95, const.MonsterBits.Invisible, false)		
	end,
}
QuestNPC = VINPC + 51  --xiaobao
vClearNPCTopic(QuestNPC)
NPCTopic{ -- Arcomage Card
	CanShow = ||mapvars.vChooseMM67801 == 0,
	Slot 	= 0,
	Topic = Game.GlobalTxt[611],
	Ungive	= function()
		mapvars.vChooseMM67801 = 1
	end,	
}
NPCTopic{ -- Arcomage Card
	CanShow = ||mapvars.vChooseMM67801 == 1,
	Slot 	= 0,
	Topic = Game.NPCTopic[1784],
	Ungive	= function()
		local VJ,vStr = vCheckArcomageFinished(6)
		Message(vStr)
	end,	
}
NPCTopic{ -- Arcomage Card
	CanShow = ||mapvars.vChooseMM67801 == 1,
	Slot 	= 1,
	Topic = Game.NPCTopic[1783],
	Ungive	= function()
		local VJ,vStr = vCheckArcomageFinished(7)
		Message(vStr)
	end,	
}
NPCTopic{ -- Arcomage Card
	CanShow = ||mapvars.vChooseMM67801 == 1,
	Slot 	= 2,
	Topic = Game.NPCTopic[1782],
	Ungive	= function()
		local VJ,vStr = vCheckArcomageFinished(8)
		Message(vStr)
	end,	
}
NPCTopic{ --Visit
	CanShow = ||mapvars.vChooseMM67801 == 0,
	Slot 	= 1,
	Topic = vars.vMyGlobalTxt[15],
	Ungive	= function()
		local VJ,vStrA = vCheckObeliskFinished()
		vStrA = vStrA.."\n".."\n"..Game.GlobalTxt[123]
		local vStr = {vars.vMyGlobalTxt[18], vars.vMyGlobalTxt[18], vars.vMyGlobalTxt[18], vars.vMyGlobalTxt[18]}
		for i =1,4 do
			if Game.Month + Game.Year == vars.vEngChests[i] then
				vStr[i] = vars.vMyGlobalTxt[17]
			end
		end	
		vStrA = vStrA..":\n"..string.format(vars.vMyXiaoBaoInfo[3],vStr[1],"\n",vStr[2],"\n",vStr[3],"\n",vStr[4],"\n")
		Message(vStrA)	
	end,	
}
NPCTopic{ -- Dissmiss Pet
	CanShow = ||mapvars.vChooseMM67801 == 0,
	Slot 	= 2,
	Topic = vars.vMyGlobalTxt[16],
	Ungive	= function()
		vClearSummonedMonsters()
		Message(Game.GlobalTxt[569])		
	end,	
}
NPCTopic{ --  Mix
	CanShow = ||mapvars.vChooseMM67801 == 0,
	Slot 	= 3,
	Topic = Game.GlobalTxt[745],
	Ungive	= function()
		local vRD = {vCheckRemainDays(1),vCheckRemainDays(2),vCheckRemainDays(3),vCheckRemainDays(4),vCheckRemainDays(6),vCheckRemainDays(7)}
		local vStr = "-"..Game.MapStats[209].Name.."-"..Game.MapStats[212].Name..":".."\n".."----"..vars.vTK01iStrings[4]..": 5th,15th,25th("..Game.GlobalTxt[146]..")".."\n".."----"..vars.vTK01iStrings[5]..": 2nd,12th,22nd("..Game.GlobalTxt[146]..")"
		if (Q.RepairQiQiCruiser == "Done" and vars.vDeadCNTintk08i == -1) then
			if vRD[1] < 0 then vRD[1] = 0 end
			vStr = vStr.."\n"..string.format(vars.vMyXiaoBaoInfo[4],vRD[1])
		elseif (Q.FindDragonRyan == "Done" and Q.SaveDragonRyan  == nil) then
			if vRD[2] < 0 then vRD[2] = 0 end
			vStr = vStr.."\n"..string.format(vars.vMyXiaoBaoInfo[5],vRD[2])	
		elseif (Q.SaveDragonRyan == "Done") then
			if vRD[3] < 0 then vRD[3] = 0 end
			vStr = vStr.."\n"..string.format(vars.vMyXiaoBaoInfo[6],vRD[3])
		end
		if vars.vMM678FlowerSaved == 10 then
			if vRD[5] < 0 then vRD[5] = 0 end
			vStr = vStr.."\n"..string.format(vars.vMyXiaoBaoInfo[8],vRD[5])
		end	
		if (Q.SaveGirlWalli == "Done") then
			if vRD[4] < 0 then vRD[4] = 0 end
			vStr = vStr.."\n"..string.format(vars.vMyXiaoBaoInfo[7],vRD[4])
		end
		if (vars.vRemainDay[5][1] > 0) and (vars.vRemainDay[5][2] ~= Game.Month) then
			vStr = vStr.."\n"..vars.vMyXiaoBaoInfo[2]
		end
		local vStr = vStr.."\n-"..string.format(Game.NPCText[VITX + 433], #vars.HiredNPC, NPCFollowers.GetTotalFee())
		Message(vStr)	
	end,
}

QuestNPC = VINPC + 54  --AFS
vClearNPCTopic(QuestNPC)	
NPCTopic{	
	CanShow = ||(mapvars.vShowVersionMsg01 == 0),
	Slot 	= 0,
	Topic	= Game.NPCTopic[VITP + 162],
	Ungive	= function()
		Message(string.format(Game.NPCText[VITX + 163],"\n*/ "..Merge.TKVersion.." /*\n"))
		mapvars.vShowVersionMsg01 = 1
	end,
	}	
QuestNPC = VINPC + 7  -- titan's soul 
vClearNPCTopic(QuestNPC)
Quest{
    "Savethesoul",
	CanShow = || (Q.KillBossTitan ~= "Done")  and (Q.FindthelittleTitan == nil),
	Quest = 1776,
	QuestItem = 1367,  -- potion
    Exp =  15000,
    Gold = 5000,
	Done =  function ()				 	    
				Party.QBits[1771] = false
				Party.QBits[1818] = true	
				vMyDone(3)
			end,
}
.SetTexts{
    Topic = Game.NPCTopic[1643],
    Give = Game.NPCText[VITX + 43],   
    Done = string.format(Game.NPCText[VITX + 44],"\n").."\n"..Game.NPCText[VITX + 104],
    Undone = Game.NPCText[VITX + 45],
	TopicDone = Game.GlobalTxt[527],
	After = string.format(Game.NPCText[VITX + 44],"\n").."\n"..Game.NPCText[VITX + 104],
}
Quest{
    "GetSoulEnergytoLittleTitan",
	CanShow = || (Q.GetArmisticetreaty1 == "Given"),
	Quest = 1799,
    Exp =  15000,
    Gold = 5000,
	CheckDone = function()
		for i = 1,7 do
			if mapvars.vTreeSoulGet01[i] ~= 2 then
				return false
			end	
		end
		return true
	end,
	Done =  function ()
				vMyDone(3)
			end,
}
.SetTexts{
    Topic = Game.NPCTopic[VITP + 25], --1821
	TopicGiven = Game.NPCTopic[29],
    Give =  Game.NPCText[VITX + 444],   
    Done = Game.NPCText[VITX + 445],
    Undone = Game.NPCText[VITX + 446],
	TopicDone = false
}
NPCTopic{ --TT feedback1
	CanShow = ||(Q.GetSoulEnergytoLittleTitan == "Done") and (mapvars.vOpenFire01 ~=1),
	Topic = Game.NPCTopic[VITP + 25], --1821 
	Text = Game.NPCText[VITX + 83],
	Ungive	= function()
		Q.GetArmisticetreaty1 = "Done"		
	end,	
}

NPCTopic{ --TT feedback2
	CanShow = || (Q.GetArmisticetreaty2 == "Given") and (mapvars.vOpenFire01 == 1) and (not evt.All.Cmp("Inventory",1366)),
	Topic =  Game.NPCTopic[VITP + 25],
	Text = Game.NPCText[VITX + 84],
	Ungive	= function()
		mapvars.vTT2ndVisible01 = 1		
	end,		
}
-----end TT soul-----
QuestNPC = VINPC + 9 -- Toadking 
vClearNPCTopic(QuestNPC)
NPCTopic{
    CanShow = || (Q.KillBossTitan == "Done" and Q.GetArmisticetreaty1 ~= "Done"),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 20],
	Text	= Game.NPCText[VITX + 65],
	}
NPCTopic{
    CanShow = ||(Q.Savethesoul == "Done" and Q.GetArmisticetreaty1 ~= "Done"), 
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 20],
	Text	= Game.NPCText[VITX + 66],
	}	
Quest{
	"FindthelittleTitan",
	CanShow = || (Q.KillBossTitan == "Done" or Q.Savethesoul == "Done") and Q.GetArmisticetreaty1 == nil,
	Done =  function ()				 	    
				vars.vTalkwithProphet = 2 
				Party.QBits[1819] = true
				vMyDone(3)
			end,		
	Slot = 2,
	Quest = 1778,
    Exp =  15000,
    Gold = 5000,	
	CheckDone = function()
		return (mapvars.vFindTT01 == 1)
	end
}
.SetTexts{
    Topic = Game.NPCTopic[29],
    Give = Game.NPCText[VITX + 68],  --2867
    Done = string.format(Game.NPCText[VITX + 69], "\n"),  
    Undone = Game.NPCText[VITX + 70],
    TopicDone = Game.GlobalTxt[527],
	After = string.format(Game.NPCText[VITX + 69], "\n"), 
}	
NPCTopic{
    CanShow = || (Q.KillBossTitan == "Done" or Q.Savethesoul == "Done") and (Q.GetArmisticetreaty2 ~= "Done" ) ,
	Topic	= Game.NPCTopic[VITP + 21],
	Text	= Game.NPCText[VITX + 67],
	}
Quest{
	"GetArmisticetreaty1",
	CanShow = ||(Q.FindthelittleTitan == "Done") and (vars.vTalkwithProphet == 1),
	Quest = 1738,
	Slot	= 2,
	Exp =  0,
	Gold = 0,
	CheckDone = false,
	Texts = {
		Topic = Game.NPCTopic[29],
		Give = Game.NPCText[VITX + 72],
		Undone = Game.NPCText[VITX + 73],
		TopicDone = false,
	},
}
Quest{
	"GetArmisticetreaty2",
	CanShow = || (Q.GetArmisticetreaty1 == "Done"),	
	Slot	= 2,
	Quest = 1741,
	QuestItem = 1366,  -- Armistice treaty
    Exp =  15000,
    Gold = 5000,
	Give = function ()
		Party.QBits[1738] = false
	end,
	Done = function()
		Party.AutonotesBits[719] = true
		evt.SetNPCGreeting{VINPC + 7, VIGT + 13}
		vMyDone(3)
	end
}
.SetTexts{
    Topic = Game.NPCTopic[29],   
    Give = Game.NPCText[VITX + 77],
    Done = string.format(Game.NPCText[VITX + 78],"\n"),
    Undone = Game.NPCText[VITX + 79],
	After = string.format(Game.NPCText[VITX + 80],"\n"),
    TopicDone = Game.NPCTopic[218],
}
NPCTopic{
	CanShow = || (Q.GetArmisticetreaty2 == "Done"),
	Slot	= 3,
	Topic	= Game.NPCTopic[VITP + 31],
	Text	= Game.NPCText[VITX + 306],
}
--------------end of toadking
-----------------------------
QuestNPC = VINPC + 44  --Waiter in Game Room 
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 44, VIGT + 41}	
NPCTopic{
	Topic	= Game.NPCTopic[VITP + 153],
	Text	= Game.NPCText[VITX + 431],
}

----Ravenshore
QuestNPC = VINPC + 1  -- strong bull
evt.SetNPCGreeting{VINPC + 1, VIGT + 8}	
------------------Blue World--------------
QuestNPC = VINPC + 30 --lord of blue
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 30, VIGT + 18} --352
NPCTopic{
	Topic	= Game.NPCTopic[VITP + 30],
	Text	= Game.NPCText[VITX + 115], --2914
}
Quest{
	"Active5WatchTowers",
	Quest = 1742,
    Exp =  15000,
    Gold = 5000,
	RewardItem = 1384,	
	CheckDone = || (mapvars.vActiveTower02[1] == 1) and (mapvars.vActiveTower02[2] == 1) and (mapvars.vActiveTower02[3] == 1) and (mapvars.vActiveTower02[4] == 1) and (mapvars.vActiveTower02[5] == 1),  
	Done = function()
		Party.AutonotesBits[720] = true
		vMyDone(3)
	end
}
.SetTexts{
    Topic = Game.NPCTopic[29], --1827
    Give = Game.NPCText[VITX + 116],  --2915
    Done = Game.NPCText[VITX + 117],
    Undone = Game.NPCText[VITX + 118],
    TopicDone = false,
}
NPCTopic{
	CanShow = || (Q.TakeMessageTo3Lordtotk03 == "Given") and (vars.vfinishedtalkwithlord % 10 ~= 1),
	Topic = string.format(Game.NPCTopic[VITP + 98],Game.NPC[VINPC + 56].Name),
	Ungive = function()
		vars.vfinishedtalkwithlord = 1 + vars.vfinishedtalkwithlord
		evt[Game.CurrentPlayer].Add{"HP", Value = 0}
		Message(string.format(Game.NPCText[VITX + 341],Game.NPC[VINPC + 30].Name))
	end
}
QuestNPC = VINPC + 15   --Lea
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 15, VIGT + 48} 
NPCTopic{
	Topic	= Game.NPCTopic[VITP + 27],
	Text	= string.format(Game.NPCText[VITX + 529],"\n"),
}
NPCTopic{
	Topic	= Game.NPCTopic[VITP + 165],
	Text	= Game.NPCText[VITX + 530],
}
NPCTopic{
	Topic	= Game.NPCTopic[29],
	Ungive	= function()
		if not Party.QBits[1833] then 
			Party.QBits[1833] = true
			evt.Add{"HP", Value = 0}
			Party.Gold = Party.Gold + 20000
			evt.PlaySound(133)
		end	
		Message(string.format(Game.NPCText[VITX + 531],"\n"))
	end,
}		
QuestNPC = VINPC + 17   --NaNa
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 17, VIGT + 23} 
Quest{ ----buy tokenstone 
	Texts = {
		Topic = string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[1381].Name),
		Undone = Game.GlobalTxt[155],
	},
	NeverGiven = true,  
	NeverDone = true, 
	QuestGold = 3000, 
	RewardItem = 1381,
}
NPCTopic{	--recycle token
	Topic	= Game.NPCTopic[VITP + 56],
	Ungive	= function()
		if evt.All.Cmp("Inventory", 1381) then
			evt.Subtract("Inventory",1381)					
			Party.Gold = Party.Gold + 1500
			evt.PlaySound(133)
		else
			Message(string.format(Game.NPCText[VITX + 103],Game.ItemsTxt[1381].Name))	
		end	
	end,
	}
QuestNPC = VINPC + 28  --  Jack Ridder
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 28, VIGT + 20} 
NPCTopic{
	CanShow = || evt.All.Cmp("Inventory", 2088),
	Topic	= Game.NPCTopic[VITP + 40],
	Ungive	= function() 
			evt.Subtract("Inventory",2088)
			Party.Gold = Party.Gold + 500
			evt.PlaySound(133)	
		end,
}
NPCTopic{
	CanShow = || (Q.KillAllGoruMage == "Done") and (not evt.All.Cmp("Inventory", 2088)) and (Q.Active5WatchTowers =="Given"),
	Topic	= Game.NPCTopic[VITP + 41].."1000",
	Ungive	= function()				
			if Party.Gold < 1000 then
				Message(Game.GlobalTxt[155])
				return
			end	
			Party.Gold = Party.Gold - 1000
			evt.PlaySound(133)
			evt.GiveItem(1,0,2088)
		end,
}
Quest{
	CanShow = || Q.KillAllGoruMage == "Done",
	"FindBrotherLaz",	
	Quest = 1744,
    Exp =  0,
    Gold = 0,	
	CheckDone = || Q.SaveLazRidder == "Done",  
	Done = function()
		vMyDone(3)
	end,	
}
.SetTexts{
    Topic = Game.NPCTopic[29],  
    Give = Game.NPCText[VITX + 122],   	
    Done = Game.NPCText[VITX + 123],
    Undone = Game.NPCText[VITX + 124],
    TopicDone = Game.NPCTopic[38],  
	After = Game.NPCText[VITX + 142],
}
NPCTopic{
	CanShow = || (Q.FindMasterWinner == "Given") and (Q.HelpWinertoKillMonster ~="Done"),
	Topic	= Game.NPCTopic[VITP + 135],
	Text	= Game.NPCText[VITX + 384],
}

QuestNPC = VINPC + 31 --Goru Lord1
evt.SetNPCGreeting{VINPC + 31, VIGT + 19} --353

QuestNPC = VINPC + 34 --Goru Lord2
evt.SetNPCGreeting{VINPC + 34, VIGT + 22} --356

QuestNPC = VINPC + 47 --  tk02,otherone for star
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 47, 97} 
NPCTopic{
	Topic	= Game.NPCTopic[VITP + 64],
	Text	= Game.NPCText[VITX + 193],
}
NPCTopic{
	CanShow = ||(Q.FindStarheartfor7stars == "Given") and evt.All.Cmp("Inventory", 1395),
	Topic	= Game.NPCTopic[VITP + 65],
	Give	= function()		
		evt.SetMonGroupBit(99, const.MonsterBits.Hostile, true)	
	end,
}
QuestNPC = VINPC + 50 --  tk14i, Pet,mapvars.vPlantCNT14i 1:exists+gold, 2:1key shifei,3.1keygold.4.get all:some monster(angle,devil+gold or -gold, or -planet)
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 50, 97}
NPCTopic{
	Slot 	= 0,
	Topic	= string.format(Game.NPCTopic[VITP + 98],Game.NPCTopic[VITP + 85]),
	Text	= vFlowerTxt[5],
} 
NPCTopic{
	CanShow = || mapvars.vPlantCNT14i >= mapvars.vEachLevel14i, 
	Slot 	= 1,
	Topic	= Game.GlobalTxt[564]..vars.vMyGlobalTxt[21],
	Ungive	= function()
		local vSumGold = 0
		for i = 1, mapvars.vMaxFlowerCNT14i do
			vSumGold = vSumGold + vActionAffect(i,5,0)
		end
		if vSumGold > 0 then
			Party.Gold = Party.Gold + vSumGold
			evt.PlaySound(133)
			Message(Game.GlobalTxt[569].."("..Game.GlobalTxt[97].."+"..tostring(vSumGold)..")")
		else
			Message(Game.GlobalTxt[561])			
		end	
	end,
}
NPCTopic{
	CanShow = || mapvars.vPlantCNT14i >= mapvars.vEachLevel14i * 2,
	Slot 	= 2,
	Topic	= Game.GlobalTxt[564]..vars.vMyGlobalTxt[22],
	Ungive	= function()
		local vSumGold = 0
		for i = 1, mapvars.vMaxFlowerCNT14i do
			vSumGold = vSumGold + vActionAffect(i,10,0)
		end
		if vSumGold > 0 then
			Party.Gold = Party.Gold + vSumGold
			evt.PlaySound(133)
			Message(Game.GlobalTxt[569].."("..Game.GlobalTxt[97].."+"..tostring(vSumGold)..")")
		else
			Message(Game.GlobalTxt[561])
		end	
	end,
}
NPCTopic{
	CanShow = || mapvars.vPlantCNT14i >= mapvars.vEachLevel14i * 3,
	Slot 	= 3,
	Topic	= Game.GlobalTxt[221],
	Ungive	= function()
		if Game.DayOfMonth ~= 9 then
			Message(vFlowerTxt[6])
			return
		end
		vPetLevel4Event()
		mapvars.vEventIDHere14i = 0
	end,
}
QuestNPC = VINPC + 57 -- tk02-- tomcat
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 57, 97} 
NPCTopic{
	CanShow = || mapvars.vGuessfinished02 ~= 1,
	Topic	= Game.NPCTopic[VITP + 65],
	Text	= Game.NPCText[VITX + 194],
}
NPCTopic{
	CanShow = || not mapvars.VCatChoose02,
	Topic	= Game.NPCTopic[VITP + 66],
	Ungive	= function()
		Message(Game.NPCText[VITX + 195])
		mapvars.VCatChoose02 = true
	end,
}
NPCTopic{
	CanShow = || mapvars.VCatChoose02 and ((mapvars.vGuessfinished02 ~= 1)),
	Topic	= Game.NPCTopic[VITP + 67],
	Ungive	= function()
		local vRDesc, vlast, v3OK
		v3OK = true
		if (mapvars.vGuessfinished02 == 1) then
			Message(Game.NPCText[2263])
			return
		end
		
		local vTXTNo
		local vTXTList = ","
		for i=1,3 do
			vTXTList, vTXTNo = vGenerateRdmNo(vTXTList,VITX + 198,VITX + 208)
			vRDesc = Game.NPCText[vTXTNo]
			local vlast = vMySplit(vRDesc, {"#"})
			local vRes = vMyQuestion(vlast[1].."\n"..vlast[2],vlast[3],0)
			if (vRes ~= "") then
				v3OK = false
				break	
			end	
		end
		if v3OK then
			Map.Monsters[78].HP = 0
			Map.Monsters[78].Z = 1000
			Map.Monsters[78].AIState = const.AIState.Dying			
			Message(Game.NPCText[VITX + 196])
		else
			Message(Game.NPCText[VITX + 197])
		end
		evt.MoveNPC{NPC = VINPC + 57, HouseId = 0}
		mapvars.vGuessfinished02 = 1
		Map.Monsters[78].AIState = not const.AIState.Invisible
	end,
}
QuestNPC = VINPC + 10  --  Laz Ridder
vClearNPCTopic(QuestNPC)
Quest{	
    "SaveLazRidder",
	CanShow = || Q.FindBrotherLaz == "Given" and Q.SaveLazRidder ~="Done",
	Quest = 1745,
	QuestItem = 1382,  -- Key
    Exp =  15000,
    Gold = 500,
	TopicDone = false,
	Done = function()
		evt.SetSprite(220, 1, "7dec05")
		Q.FindBrotherLaz = "Done"
		Party.QBits[1744] = false
		vMyDone(3)
	end	
}
.SetTexts{
    Topic = Game.NPCTopic[1643],
    Give = Game.NPCText[VITX + 131],   
    Done = Game.NPCText[VITX + 132],
    Undone = Game.NPCText[VITX + 133],
}
NPCTopic{
	CanShow = || mapvars.vBacktoHome02 == 1,
	Topic	= Game.ItemsTxt[1381].Name,
	Text	= Game.NPCText[VITX + 135], 
}
NPCTopic{
	CanShow = || mapvars.vBacktoHome02 == 1,
	Topic	= Game.MapStats[211].Name, --1844
	Text	= Game.NPCText[VITX + 143], -- 2942
}
NPCTopic{
	CanShow = || mapvars.vBacktoHome02 == 1,
	Topic	= string.format(Game.NPCTopic[VITP + 3],Game.ItemsTxt[1383].Name),
	Ungive	= function()
				local vRes = vMyQuestion(string.format(Game.NPCText[VITX + 307],200,"\n"),"1",200)
				if vRes ~="" then
					return
				end	
				evt.GiveItem(1,0,1383)
				Game.Time = Game.Time + const.Day
		end,
}
QuestNPC = VINPC + 24 -- tk02 -- supply the info about Gray's wife
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 24, VIGT + 24}
Quest{
	"GiveFoodClothestoNPC",
	CanShow = || (Q.TakeBackGraysWife == "Done"),
	Slot = 0,
	Quest = 1759,
    Exp =  15000,
    Gold = 5000,	
	CheckDone = function()
		if evt.All.Cmp("Inventory", 1392) and (Party.Food > 0) then
			return true
		else
			return false
		end
	end,
	Done = function()
		evt.Subtract("Inventory", 1392)
		Party.Food  = 0
		vMyDone(3)
	end	
}
.SetTexts{
    Topic = Game.NPCTopic[VITP + 68], 
    Give = Game.NPCText[VITX + 211],  
    Done = Game.NPCText[VITX + 212],
    Undone = Game.NPCText[VITX + 213],
    TopicDone = false,
}
NPCTopic{
	CanShow = || (Q.GiveFoodClothestoNPC == "Done"),
	Slot = 1,
	Topic	= Game.NPCTopic[VITP + 69],
	Text	= string.format(Game.NPCText[VITX + 215],Game.NPC[VINPC + 52].Name)
}
NPCTopic{
	CanShow = ||(Q.FindtheBookWroteByAlpha == "Given") and (vars.GivePageofBookFlag >= 1),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 163],
	Ungive	= function()
		if mapvars.vGiveBookMsg02 < 1 then
			mapvars.vGiveBookMsg02 = 1
		end	
		Message(Game.NPCText[VITX + 485])
	end,
}
----------------------------------ice Valley-------------------
QuestNPC = VINPC + 36 -- tk03 --ice lord
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 36, VIGT + 18}
NPCTopic{
	Topic = Game.NPCTopic[VITP + 16],
	Text = Game.NPCText[VITX + 300],
}
NPCTopic{
	CanShow = || Q.GettheMaterialofBow ~= "Done",
	Topic = Game.ItemsTxt[1360].Name..vars.vMyGlobalTxt[11],
	Ungive = function()
		Message(string.format(Game.NPCText[VITX + 29],"\n"))
		if not Party.QBits[1739] then
			Party.QBits[1739] = true
			evt.Add{"HP", Value = 0}
		end	
	end,
}
NPCTopic{
	CanShow = ||(Q.GettheMaterialofBow  == "Done") and (Q.GetaBowforParty ~= "Done"),
	Topic	= Game.NPCTopic[VITP + 22], 
	Ungive	= function()	
		Message(Game.NPCText[VITX + 62])
		mapvars.vWeNeedaBow03 = 1
	end	
}

QuestNPC = VINPC + 39 --   protection money
vClearNPCTopic(QuestNPC)
if Q.Activethe7StarsDefenseNetwork == "Done" then
	evt.SetNPCGreeting{VINPC + 39, VIGT + 17} 
else
	evt.SetNPCGreeting{VINPC + 39, 97}
end
NPCTopic{
	CanShow = || (Q.Activethe7StarsDefenseNetwork ~= "Done"),
	Topic	= Game.NPCTopic[VITP + 73],
	Text	= string.format(Game.NPCText[VITX + 219],2000), 
}
NPCTopic{
	CanShow = ||(mapvars.vProtectFeeMonth03 ~= Game.Month + Game.Year) and (Q.Activethe7StarsDefenseNetwork ~= "Done"),
	Topic	= Game.NPCTopic[VITP + 74], ----Protection money
	Ungive	= function()
			if Party.Gold < Party.Count * 2000 then
				Message(Game.GlobalTxt[155])
			else
				Party.Gold = Party.Gold - Party.Count * 2000
				evt.PlaySound(133)
				mapvars.vProtectFeeMonth03 = Game.Month + Game.Year
				Game.HostileTxt[137][0] = 0
				Game.HostileTxt[0][137] = 0
				Message(string.format(Game.NPCText[VITX + 289],Game.NPC[VINPC + 39].Name))
			end
		end,
}
NPCTopic{
	CanShow = || (mapvars.vTalkAboutRealWeapon03 == 1),
	Topic	= Game.NPCTopic[VITP + 112],
	Ungive = function()
		evt.Add{"HP", Value = 0}
		vars.vGot3RealWeaponsInfo = 1
		Party.AutonotesBits[723] = true
		Message(Game.NPCText[VITX + 342])
	end	
}
NPCTopic{
	Topic	= Game.NPCTopic[VITP + 76],
	Ungive = function()
		ExitCurrentScreen()
		evt.MoveToMap{X = -8017, Y = 11286, Z = 6241, Direction = 0, LookAngle = 0, SpeedZ = 0, HouseId = 0, Icon = 0}
	end
}

QuestNPC = VINPC + 56 -- tk03-- Sir Civil
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 56, 97}  --351
NPCTopic{
	CanShow = || (Q.FindThingsonPrinceHanscom == "Done") and (Q.KillGovernorofTT == nil),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 113],
	Text	= Game.NPCText[VITX + 315],
}
Quest{
	"FindThingsonPrinceHanscom",
	Quest = 1750,
	Slot	= 1,
	QuestItem = 1391,  -- star heart
    Exp =  15000,
    Gold = 5000,
	Done = function()
		vMyDone(4)		
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 72],
	TopicGiven = Game.NPCTopic[29], 
    Give = Game.NPCText[VITX + 227],
    Done = Game.NPCText[VITX + 228],
    Undone = Game.NPCText[VITX + 229],
    TopicDone = false,
}
Quest{
	"Activethe7StarsDefenseNetwork",
	Slot	= 1,
	CanShow = || (Q.FindThingsonPrinceHanscom == "Done")and(Q.TakeMessagetoGovernorofCK == nil),
	Quest = 1752,
    Exp = 15000,
    Gold = 5000,
	CheckDone = || return (mapvars.vActive7Stars03[1] == 1) and (mapvars.vActive7Stars03[2] == 1) and (mapvars.vActive7Stars03[3] == 1) and (mapvars.vActive7Stars03[4] == 1) and (mapvars.vActive7Stars03[5] == 1) and (mapvars.vActive7Stars03[6] == 1) and (mapvars.vActive7Stars03[7] == 1),
	Done = function()
		Game.HostileTxt[137][0] = 0
		Game.HostileTxt[0][137] = 0
		Party.AutonotesBits[721] = true
		vMyDone(3)
	end	
}
.SetTexts{
    Topic = Game.NPCTopic[29], 
    Give = Game.NPCText[VITX + 230],  
    Done = Game.NPCText[VITX + 231],
    Undone = Game.NPCText[VITX + 232],
    TopicDone = false,
}
Quest{
	"TakeMessagetoGovernorofCK",
	Slot	= 1,
	CanShow = || (Q.Activethe7StarsDefenseNetwork == "Done"),
	Quest = 1753,
	CheckDone = false,
	Done = function()
		vMyDone(3)
	end,	
}
.SetTexts{
    Topic = string.format(Game.NPCTopic[VITP + 98], "UFO"),  
    Give = Game.NPCText[VITX + 233],
    Done = false,
    Undone = Game.NPCText[VITX + 235],
	TopicDone = false,
}
NPCTopic{
	CanShow = || (Q.TellCiviltheMsgofEnemy =="Given"),
	Topic = string.format(Game.NPCTopic[VITP + 98], Game.NPC[VINPC + 37].Name), 
	Ungive	= function()			
			if Q.Active5WatchTowers == "Done" then
				Q.TellCiviltheMsgofEnemy  = "Done"
				Party.QBits[1766] = false	
				Message(Game.NPCText[VITX + 234])
				Party.Gold = Party.Gold + 3000
				evt.PlaySound(133)
			else
				Message(Game.NPCText[VITX + 255])
			end	
		end,	
}
Quest{	
	"Find10MagicStonesEachKind",
	Slot	= 1,
	CanShow = || (Q.TellCiviltheMsgofEnemy  == "Done") and  (Q.Active5WatchTowers  == "Done"),
	Quest = 1754,
	QuestItem = {{1369, Count = 10},
				{1370, Count = 10},
				{1371, Count = 10},}, 
    Exp =  15000,
	Done = function()
		vMyDone(3)
	end,	
}
.SetTexts{
    Topic = Game.NPCTopic[VITP + 122],  
	Give = Game.NPCText[VITX + 236],
    Done = Game.NPCText[VITX + 237],
    Undone = Game.NPCText[VITX + 238],
    TopicDone = false,
}

Quest{	
	"TakeMessageTo3Lordtotk03",
	Slot	= 2,
	CanShow = || (Q.Find10MagicStonesEachKind == "Done")and(vars.vSeeTTMilitaryParade ~=1) and (Map.Name == "tk03.odm"),
	Quest = 1764,
	CheckDone = function()
		return (vars.vfinishedtalkwithlord >10)
	end	,
    Exp =  10000,
	Done = function()
		Party.QBits[1822] = true
		vMyDone(3)		
	end,	
}
.SetTexts{
    Topic = Game.NPCTopic[VITP + 114],  
    Give = Game.NPCText[VITX + 316],
    Done = Game.NPCText[VITX + 317],
    Undone = Game.NPCText[VITX + 318],
    After = Game.NPCText[VITX + 319],
	TopicDone = Game.NPCTopic[504]..vars.vMyGlobalTxt[11],
}
NPCTopic{
	Slot	= 2,
	CanShow = || (Q.KillGovernorofTT == "Done") and (vars.vSeeTTMilitaryParade ~= 1) and (Map.Name == "tk03.odm"),
	Topic	= Game.NPCTopic[VITP + 18], 
	Ungive	= function()
			Party.QBits[1823] = false			
			vars.vSeeTTMilitaryParade = 1
			evt.ShowMovie{1,0,"tklastwar1"}						
		end,
} 
NPCTopic{  --- Real Weapon
	CanShow = || (Q.Activethe7StarsDefenseNetwork == "Done") and (Q.TakeMessageTo3Lordtotk03 == nil),
	Slot	= 3, 
	Topic	= Game.NPCTopic[VITP + 112],
	Ungive	= function()
		Message(Game.NPCText[VITX + 338])
		mapvars.vTalkAboutRealWeapon03 = 1
	end		
}
Quest{	
	"BreaktheDarkSky",
	Slot	= 4,
	CanShow = || (Q.RecaptureStrategicLocations ~= nil) and (Map.Name == "tk04.odm") and (Q.FindMasterWinner ~= "Done"),
	Quest = 1770,	
	CheckDone = || (Map.Name == "tk04.odm") and (mapvars.vVisittheDarklight04 >= 5000),
    Exp =  10000,
	Gold = 10000,	
	Done = function()		
		vMyDone(4)	
		ExitCurrentScreen()
		evt.MoveToMap{LookAngle = 1, Icon = 0, Name = "tk04.odm"}		
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 88],
	Give = Game.NPCText[VITX + 343],
    Undone = Game.NPCText[VITX + 344],
    TopicDone = false,
}
Quest{	
	"RecaptureStrategicLocations",
	Slot	= 0,
	CanShow = || (vars.vSeeTTMilitaryParade == 1) and (Q.RepairQiQiCruiser == nil),
	Quest = 1769,	
	CheckDone = || (Map.Name == "tk04.odm") and (mapvars.vGetallLocation04[1] == 1) and (mapvars.vGetallLocation04[2] == 1) and (mapvars.vGetallLocation04[3] == 1),
    Exp =  10000,
	RewardItem = 1359,	
	Done = function()		
		Party.QBits[1767] = false
		Q.FindUFOinTK03 = "Done"
		vMyDone(4,5)
		vinitFightingLocation()
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 106], 
	Give = string.format(Game.NPCText[VITX + 320],"\n","\n","\n","\n","\n","\n","\n","\n"),
    Done = string.format(Game.NPCText[VITX + 321],"\n"),
    Undone = Game.NPCText[VITX + 322],
	TopicDone = false, 
}
NPCTopic{
	Slot	= 1,
	CanShow = || (Q.RecaptureStrategicLocations == "Given") and (Map.Name == "tk03.odm"),
	Topic	= Game.NPCTopic[VITP + 104], 
	Ungive	= function()
		ExitCurrentScreen(false, true)
		evt.MoveToMap{LookAngle = 1, Icon = 8, Name = "tk04.odm"}		
	end,
}

Quest{	
	"FindMasterWinner",
	Slot	= 2,
	CanShow = || (Q.RecaptureStrategicLocations == "Done") and (Map.Name == "tk04.odm"),
	Quest = 1780,	
	CheckDone = || (Q.HelpWinertoKillMonster == "Done"),
    Exp =  10000,
	Gold = 5000,	
	Done = function()	
		Q.BreaktheDarkSky = "Done"
		Party.QBits[1770] = false
		vMyDone(3)
	end,
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 135],
	Give = string.format(Game.NPCText[VITX + 389],Game.NPC[VINPC + 28].Name),
    TopicGiven = Game.NPCTopic[29],
	Done = Game.NPCText[VITX + 380],
    Undone = Game.NPCText[VITX + 385],
    TopicDone = false,
}
Quest{	
	"RepairQiQiCruiser",
	Slot	= 2,
	CanShow = || (Q.FindMasterWinner == "Done") and (Map.Name == "tk04.odm"),
	Quest = 1781,	
	CheckDone = || (vars.vRepairQiQiFinished == 1), 
    Exp =  10000,
	Gold = 5000,	
	Done = function()		
		vMyDone(3)
		vars.vRemainDay[1][2] = Game.Time
	end,
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 138],
	Give = Game.NPCText[VITX + 383],
    TopicGiven = Game.NPCTopic[29],
	Done = string.format(Game.NPCText[VITX + 387], vars.vRemainDay[1][1]),
    Undone = Game.NPCText[VITX + 383],
    TopicDone = false,
}
NPCTopic{
	Slot	= 0,
	CanShow = || (Q.RepairQiQiCruiser == "Done") and (vars.vDeadCNTintk08i < 0) and (Map.Name == "tk04.odm") and (vCheckRemainDays(1) <= 0),
	Topic	= Game.NPCTopic[VITP + 136],
	Text	= Game.NPCText[VITX + 378],
	Ungive	= function()
		if not Party.QBits[1820] then
			Party.QBits[1820] = true
			evt[Game.CurrentPlayer].Add{"HP", Value = 0}
		end	
		mapvars.vGoForExpeditiontk04 = 1
		evt.SetSprite{SpriteId = 428,Visible = true}	
	end,
}
NPCTopic{
	Slot	= 1,
	CanShow = || (Q.RepairQiQiCruiser == "Done") and (vars.vDeadCNTintk08i >= 0) and (Map.Name == "tk04.odm") and (vCheckRemainDays(1) <= 0) and (vars.ProtectionArrayatTK07 == 0),
	Topic	= Game.NPCTopic[VITP + 136],
	Text	= Game.NPCText[VITX + 377],
	Ungive	= function()
		if not Party.QBits[1821] then
			Party.QBits[1821] = true
			evt[Game.CurrentPlayer].Add{"HP", Value = 0}
		end	
		mapvars.vGoForExpeditiontk04 = 2
	end,
}
NPCTopic{
	Slot	= 0,
	CanShow = || (Map.Name == "tk07.odm") and (mapvars.vCreated94Group07 == 0),
	Topic	= Game.NPCTopic[VITP + 136],
	Text	= string.format(Game.NPCText[VITX + 281], "\n"),
	Ungive	= function()
		mapvars.vGoForExpeditiontk04 = 2
		Party.QBits[1824] = true
		evt.Add{"HP", Value = 0}
	end,	
}
NPCTopic{
	Slot	= 1,
	CanShow = ||(Map.Name == "tk07.odm"),
	Topic	= string.format(Game.GlobalTxt[410],"[ "..Game.MapStats[221].Name.." ]"),
	Ungive	= function()
		ExitCurrentScreen()	
		evt.MoveToMap{LookAngle = 1, Icon = 8, Name = "tk04.odm"}	
	end,
}
NPCTopic{
	Slot	= 0,
	CanShow = ||(Map.Name == "tk04.odm") and (Q.Kill100EnemyinTK07 ~= nil),
	Topic	= Game.ItemsTxt[1363].Name,
	Ungive	= function()
		if mapvars.vGive1363toParty04 == 0 then
			evt.Add{"Inventory",1363}
			mapvars.vGive1363toParty04 = 1
		end	
		Message(string.format(Game.NPCText[VITX + 39],"\n"))
	end,
}
NPCTopic{
	CanShow = || (Map.Name == "tk04.odm") and (Q.Kill100EnemyinTK07 ~= nil),
	Slot	= 1,
	Topic	= Game.MapStats[208].Name,
	Text	= string.format(Game.NPCText[VITX + 506], "\n")
}
----end civil

QuestNPC = VINPC + 55 -- tk03-- titan prince wang zi
vClearNPCTopic(QuestNPC)
NPCTopic{
	CanShow = || (Q.FindStarheartfor7stars ~= "Done"),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 92],
	Text	= Game.NPCText[VITX + 239],
}
NPCTopic{
	CanShow = || (Q.FindStarheartfor7stars == "Done") and (Q.Save4IceSnowMages ~= "Given"),
	Slot	= 0,
	Topic	= Game.ItemsTxt[1391].Name,
	Text	= Game.NPCText[VITX + 240],
}
Quest{	
	"FindStarheartfor7stars",
	CanShow = ||Party.QBits[1750],
	Slot	= 1,
	Quest = 1751,
	QuestItem = {{1394, Count = 1},
				{1395, Count = 1},
				{1396, Count = 1},
				{1397, Count = 1},
				{1398, Count = 1},
				{1399, Count = 1},
				{1400, Count = 1}, }, -- star heart
    Exp =  15000,
    Gold = 5000,
	RewardItem = 1391,
	Done = function()
		vMyDone(3)
		vars.vLostItemID[11][1] = 1	
	end,	
}
.SetTexts{
    Topic = Game.NPCTopic[29], 
    Give = Game.NPCText[VITX + 241],
    Done = string.format(Game.NPCText[VITX + 242],"\n"),
    Undone = Game.NPCText[VITX + 243],
    TopicDone = false,
}
Quest{	
	"SaveSoulofPrincess",
	CanShow = ||Q.Save4IceSnowMages ~= nil,
	Slot	= 1,
	Quest = 1773,
    Exp =  10000,
    Gold = 15000,
	CheckDone = function()
		return (vars.SavePrincess == 1)
	end,	
	Done = function()
		vMyDone(4)
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 47],
    TopicGiven = Game.NPCTopic[29], 
    Give = Game.NPCText[VITX + 346],
    Done = Game.NPCText[VITX + 347],
    Undone = Game.NPCText[VITX + 348],
    TopicDone = false,
}
NPCTopic{
	CanShow = ||(vars.SavePrincess ~= 1) and (Q.Save4IceSnowMages == "Given") and (Q.SaveSoulofPrincess == "Given") ,
	Slot	= 2,
	Topic	= string.format(Game.NPCTopic[VITP + 144],"[ "..Game.MapStats[219].Name.." ]"), 
	Ungive	= function()
		ExitCurrentScreen()
		evt.MoveToMap{LookAngle = 1, Icon = 8, Name = "tk05.odm"}		
	end,
}

QuestNPC = VINPC + 45 -- tk03-- gray's wife
vClearNPCTopic(QuestNPC)
NPCTopic{
	CanShow = || (Map.Name == "tk03.odm")and(not vars.vSeeWifeofGray),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 97],
	Text	= string.format(Game.NPCText[VITX + 248],"\n"),
	Ungive = function()
		vars.vSeeWifeofGray = true
		evt.SetSprite{SpriteId = 323, Visible = false}
		vars.vGameInfo[3] = vars.vGameInfo[3] + 1
	end,	
	}
NPCTopic{
	CanShow = || Map.Name == "tk04.odm",
	Slot	= 0,
	Topic	= Game.NPCTopic[297],
	Text	= Game.NPCText[VITX + 249],
}	

-----------------------CK--------------------
QuestNPC = VINPC + 4 --TK04 Message NPC
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 4, 97}
NPCTopic{ --- tk04 Message NPC
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 71],
	Text	= Game.NPCText[VITX + 282],
}
NPCTopic{
	Slot	= 1,
	Topic	= Game.MapStats[216].Name,
	Text	= Game.NPCText[VITX + 283],
}
NPCTopic{
	CanShow = || (Q.FindtheBookWroteByAlpha == "Given") and (vars.GivePageofBookFlag >= 2),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 163],
	Ungive	= function()
		if mapvars.vGiveBookMsg04 < 1 then
			mapvars.vGiveBookMsg04 = 1
		end
		Message(Game.NPCText[VITX + 487])
	end,
}
QuestNPC = VINPC + 37 -- tk04-- CK Lord
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 37, VIGT + 18}
NPCTopic{
	Topic = Game.NPCTopic[VITP + 116],
	Text = Game.NPCText[VITX + 324],
}
NPCTopic{
	CanShow = || (Q.TakeMessageTo3Lordtotk03 == "Given") and (vars.vfinishedtalkwithlord < 10),
	Topic = string.format(Game.NPCTopic[VITP + 98],Game.NPC[VINPC + 56].Name),
	Ungive = function()
		vars.vfinishedtalkwithlord = 10 + vars.vfinishedtalkwithlord
		evt[Game.CurrentPlayer].Add{"HP", Value = 0}
		Message(string.format(Game.NPCText[VITX + 341],Game.NPC[VINPC + 37].Name))
	end
}
NPCTopic{
	CanShow = || (Q.TellCKLordMsgof1stCamp == "Given"),
	Topic = string.format(Game.NPCTopic[VITP + 98], Game.NPCNames.M[156]),  
	Ungive	= function()
			Q.TellCKLordMsgof1stCamp  = "Done"
			Party.QBits[1757] = false
			Party.Gold = Party.Gold + 3000
			evt.PlaySound(133)
			Message(Game.NPCText[VITX + 325])
		end,	
}
Quest{
	CanShow = || Q.TellCKLordMsgof1stCamp == "Done",
	"TellCiviltheMsgofEnemy",	
	Quest = 1766,
	CheckDone = false,
}
.SetTexts{
    Topic = Game.NPCTopic[29],  
    Give = Game.NPCText[VITX + 325],
    Done = false,
    Undone = Game.NPCText[VITX + 326],
    TopicDone = false,
}
Quest{	
	"Save4IceSnowMages",
	CanShow = || Q.FindStarheartfor7stars == "Done",
	Quest = 1772,
    Exp =  10000,
    Gold = 15000,
	CheckDone = function()
		return (vars.Save4Mages >= 4)
	end,
	Done = function()
		vMyDone(4)
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 49],
    TopicGiven = Game.NPCTopic[29], 
    Give = string.format(Game.NPCText[VITX + 349],6),
    Done = Game.NPCText[VITX + 350],
    Undone = Game.NPCText[VITX + 351],
    TopicDone = false,
}
Quest{
	CanShow = || Q.Save4IceSnowMages == "Done",
	"Resurrection4IceSnowMages",	
	Quest = 1765,
    Exp =  8000,
    Gold = 10000,	
	CheckDone = function()
		return(vars.vFairyGettheMsg == 1)
	end,
	Done = function()
		vMyDone(3)
	end,		
}
.SetTexts{
    Topic = Game.NPCTopic[VITP + 125],
	TopicGiven = Game.NPCTopic[29],	
    Give = Game.NPCText[VITX + 363],
    Done = Game.NPCText[VITX + 364],
    Undone = Game.NPCText[VITX + 365],
    TopicDone = false,
}

QuestNPC = VINPC + 58 -- tk04-- Jerry ZhiZhi
vClearNPCTopic(QuestNPC)
NPCTopic{
	CanShow = ||Map.Name == "tk04i.blv",
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 99],
	Text	= Game.NPCText[VITX + 256],
}
NPCTopic{
	CanShow = || (mapvars.vTalkwithMR04i == 1) and (not mapvars.VMouseChoose4i) and (Map.Name == "tk04i.blv"),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 65],
	Text	= Game.NPCText[VITX + 257],
	Ungive	= function()
		mapvars.VMouseChoose4i = true
	end	
}
NPCTopic{
	CanShow = || (mapvars.vTalkwithMR04i == 1) and mapvars.VMouseChoose4i and (Map.Name == "tk04i.blv"),
	Slot	= 1,
	Topic	= Game.NPCTopic[VITP + 100],
	Text	= Game.NPCText[VITX + 258],
	Ungive	= function()
		vClearMonsters()
		Map.Monsters[0].FullHP = 100
		Map.Monsters[0].HP = Map.Monsters[0].FullHP
		Map.Monsters[0].Ally = 9999
		Map.Monsters[0].AIState = const.AIState.Active
	end,
}
NPCTopic{
	CanShow = ||(Map.Name == "tk05.odm"),
	Slot	= 0,
	Topic	= Game.NPCTopic[VITP + 50],
	Text	= Game.NPCText[VITX + 352],
	Ungive	= function()
		mapvars.vZhiZhiTalkend05 = true
	end,
}

Quest{
	"SaveZhiZhiMembers",
	Slot	= 1,
	CanShow = || (Map.Name == "tk05.odm") and mapvars.vZhiZhiTalkend05,
	Quest = 1775,	
	Gold = 10000,
	CheckDone = function()
		return (mapvars.vSaveNumL05 >= 20)
	end,	
	RewardItem = 1360,
	Done = function()
		vMyNewItemsBonus()
		vMyDone(4,5)
		vars.vGameInfo[4] = vars.vGameInfo[4] + mapvars.vDifficulty05 * 2
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 62],
    TopicGiven = Game.NPCTopic[29], 
	Give = string.format(Game.NPCText[VITX + 353],20,2,4,60),
	Undone = Game.NPCText[VITX + 354],
	Done = Game.NPCText[VITX + 355],
	TopicDone = false,
}
Quest{
	"FindRootCauseHere",
	Slot	= 2,
	CanShow = || (Map.Name == "tk05.odm") and mapvars.vZhiZhiTalkend05,
	Quest = 1774,	
	Gold = 10000,
	Exp = 5000,
	CheckDone = function()
		return (mapvars.vSeeBlackHole05 == 1)
	end,	
	Done = function()
		vMyDone(3)
	end,	
}
.SetTexts{
	Topic = Game.NPCTopic[VITP + 123],
    TopicGiven = Game.NPCTopic[29], 
	Give = Game.NPCText[VITX + 356],
	Undone = Game.NPCText[VITX + 329],
	Done = Game.NPCText[VITX + 301],
	TopicDone = false,
}
NPCTopic{                      
	CanShow = ||(Q.RepairQiQiCruiser == "Given") and(Map.Name == "tk05.odm"),
	Slot 	= 3,
	Topic	= Game.NPCTopic[VITP + 137],
	Text	= Game.NPCText[VITX + 379],
	Ungive	= function()
		vars.vBlessofJerry = 1
	end	
	}	
QuestNPC = VINPC + 11 -- tk04-- Jiali
vClearNPCTopic(QuestNPC)
evt.SetNPCGreeting{VINPC + 11, 97} 
Quest{
	"TakeBackGraysWife",	
	Quest = 1758,
	CanShow = || not vars.vSeeWifeofGray,
	QuestItem = 1362,
    Exp = 5000,
    Gold = 2000,	
	Done = function()
		vMyDone(3)	
	end	
}
.SetTexts{	
    Topic = Game.NPCTopic[29],
    Give = Game.NPCText[VITX + 271],
    Done = string.format(Game.NPCText[VITX + 272],Game.NPC[VINPC + 11].Name)..Game.NPCText[VITX + 274],
	After = Game.NPCText[VITX + 274],
	Undone = Game.NPCText[VITX + 273],
    TopicDone = Game.NPCTopic[74],
}
NPCTopic{
	CanShow = || vars.vSeeWifeofGray and (mapvars.vGiveRing04 ~= 1),
	Topic	= Game.NPCTopic[218],
	Text	= string.format(Game.NPCText[VITX + 275],"\n"),
	Ungive	= function()
		evt[0].Add{"Inventory", 1362}
		mapvars.vGiveRing04 = 1			
	end,
}
NPCTopic{
	CanShow = || vars.vSeeWifeofGray and (mapvars.vGiveRing04 == 1),
	Topic	= Game.NPCTopic[218],
	Text	= Game.NPCText[VITX + 276],
}
QuestNPC = VINPC + 8 -- tk06-- Wanli
vClearNPCTopic(QuestNPC)
NPCTopic{
	CanShow = || (Q.SaveGirlWalli ~= "Done") and (vars.vSaveWalliOK >= 0),
	Slot	= 0,
	Topic	= Game.NPCTopic[1643],
	Ungive	= function()
		evt.SetMonGroupBit(99, const.MonsterBits.Invisible, true)
		evt.SetMonGroupBit(93, const.MonsterBits.Invisible, true)
		evt.SetMonGroupBit(94, const.MonsterBits.Invisible, true)
		vars.vSaveWalliOK = 1
		Message(Game.NPCTopic[744].." "..Game.NPC[1235].Name.." "..Game.NPCTopic[29].." "..Game.GlobalTxt[569])
	end,
}
NPCTopic{
	CanShow = || (Q.SaveGirlWalli == "Done"),
	Slot	= 1,
	Topic	= Game.NPCTopic[148],
	Text	= Game.NPCText[VITX + 479],
}
NPCTopic{
	CanShow = || (Q.FindtheBookWroteByAlpha == "Given") and (vars.GivePageofBookFlag >= 3) and (Map.Name == "tk06.odm"),
	Slot	= 2,
	Topic	= Game.NPCTopic[VITP + 163],
	Ungive	= function()
		if mapvars.vGiveBookMsg06 == 0 then
			mapvars.vGiveBookMsg06 = 1
			evt.SetMonGroupBit(93, const.MonsterBits.Invisible, false)
		end		
		Message(string.format(Game.NPCText[VITX + 489],"\n"))
	end,
}