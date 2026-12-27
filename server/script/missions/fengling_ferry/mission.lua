Include("\\script\\missions\\fengling_ferry\\fld_head.lua")

function InitMission()
	for i = 1, 100 do
		SetMissionV(i , 0);
	end
	worldid = SubWorldIdx2ID(SubWorld)
	ClearMapNpc(worldid)
	ClearMapTrap(worldid)
	ClearMapObj(worldid)
	StartMissionTimer(MISSIONID, 29, FLD_TIMER_1)		--20秒计时
	StartMissionTimer(MISSIONID, 28, FLD_TIMER_2)		--全场
end

function RunMission()
	for i = 1, 30 do
		posx, posy = fld_getadata(npcthiefpos)
		local npcindex = AddNpc(724, 95, SubWorld, posx, posy, 0, "Thủy Tặc");
		SetNpcDeathScript(npcindex, "\\script\\missions\\fengling_ferry\\shuizeideath.lua");
	end
	idx = 0
	for i = 1, 100 do
		idx, pidx = GetNextPlayer(MISSIONID, idx, 0);
		if (pidx > 0) then
			PlayerIndex = pidx;
			SetFightState(1)
			PutMessage("Thuyền đi rồi! 30 phút sau sẽ đến bờ Bắc Phong Lăng Độ.")
		end
		if (idx == 0) then
			break
		end
	end
end

function EndMission()
	StopMissionTimer(MISSIONID, 28)
	StopMissionTimer(MISSIONID, 29)
	Landing()
	for i = 1, 100 do
		SetMissionV(i , 0);
	end
end

function OnLeave(RoleIndex)
	oldPlayerIndex = PlayerIndex
	PlayerIndex = RoleIndex
	Msg2MSAll(MISSIONID, GetName().." không may tử vong trong lúc đi thuyền.")
	SetCreateTeam(1)
	ForbidEnmity(0);
	SetDeathScript("")
	SetFightState(0)
	ForbidChangePK(0)
	SetPKFlag(0)
	PlayerIndex = oldPlayerIndex
end

function Landing()
	Msg2MSAll(MISSIONID, "Đã đến bờ Bắc Phong Lăng Độ.")

	local tbPlayer = {}
	idx = 0
	for i = 1, 100 do
		idx, pidx = GetNextPlayer(MISSIONID, idx, 0)
		if (pidx > 0) then
			tbPlayer[getn(tbPlayer) + 1] = pidx;
		end
		if (idx == 0) then
			break
		end
	end

	worldid = SubWorldIdx2ID(SubWorld)

	for i = 1, getn(tbPlayer) do
		PlayerIndex = tbPlayer[i]
		camp = GetCamp()
		SetCurCamp(camp)
		SetCreateTeam(1)
		SetDeathScript("")
		ForbidEnmity(0);

		local mapid = SubWorldIdx2ID(SubWorld)
		if (mapid == 337) then
			SetLogoutRV(0)
			NewWorld(fld_landingpos(1))
			SetFightState(1)
			DisabledUseTownP(1) -- 限制其进入风陵渡北岸使用回城符
			SetRevPos(175, 1)	--设定死亡重生点为西山村
		elseif (mapid == 338) then
			SetLogoutRV(0)
			NewWorld(fld_landingpos(2))
			SetFightState(1)
			DisabledUseTownP(1) -- 限制其进入风陵渡北岸使用回城符
			SetRevPos(175, 1)	--设定死亡重生点为西山村
		elseif (mapid == 339) then
			SetLogoutRV(0)
			NewWorld(fld_landingpos(3))
			SetFightState(1)
			DisabledUseTownP(1) -- 限制其进入风陵渡北岸使用回城符
			SetRevPos(175, 1)	--设定死亡重生点为西山村
		else
			print("error:i don't know why")
		end
	end

	ClearMapNpc(worldid)
	ClearMapTrap(worldid)
	ClearMapObj(worldid)
end
