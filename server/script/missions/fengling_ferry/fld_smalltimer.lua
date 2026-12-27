Include("\\script\\missions\\fengling_ferry\\fld_head.lua")

function OnTimer()
	t = GetMissionV(MS_TIMEACC_20SEC) + 1
	SetMissionV(MS_TIMEACC_20SEC, t)
	local npcindex
	if (t == ENDSIGN_TIME) then		--报名时间结束，开船
		RunMission(MISSIONID)
		Msg2MSAll(MISSIONID, "Thuyền đi rồi! 30 phút sau sẽ đến bờ Bắc Phong Lăng Độ.")
	end

	if (mod(t, 3) == 0) then				--每分钟计数
		SetMissionV(MS_TIMEACC_1MIN, GetMissionV(MS_TIMEACC_1MIN) + 1)
	end

	if (t < ENDSIGN_TIME and mod(t, 9) == 0) then
		local bf_mint = 10 - GetMissionV(MS_TIMEACC_1MIN)
		Msg2MSAll(MISSIONID, "Còn "..bf_mint.." phút nữa thuyền sẽ rời bến")
	end

	if (t >= ENDSIGN_TIME and mod(t, 15) == 0) then
		local mint = 39 - GetMissionV(MS_TIMEACC_1MIN)
		Msg2MSAll(MISSIONID, "Còn "..mint.." phút nữa thuyền sẽ đến bờ Bắc Phong Lăng Độ")
	end

	if (t == REPORT_TIME) then
		local mint = 39 - GetMissionV(MS_TIMEACC_1MIN)
		Msg2MSAll(MISSIONID, "Còn "..mint.." phút nữa thuyền sẽ đến bờ Bắc Phong Lăng Độ")
	end

	if (t == UPBOSS_TIME) then		-- 15分钟
		posx, posy = fld_getadata(npcthiefpos)
		npcindex = AddNpc(725, 85, SubWorld, posx, posy, 1, "Thủy Tặc Đầu Lĩnh", 1)
		SetNpcDeathScript(npcindex, "\\script\\missions\\fengling_ferry\\bossdeath.lua");
		Msg2MSAll(MISSIONID, "<color=yellow>Thủy Tặc Đầu Lĩnh đã xuất hiện")
	end

	if (t == UPBOSS_TIME2) then		-- 20分钟
		posx, posy = fld_getadata(npcthiefpos)
		npcindex = AddNpc(725, 85, SubWorld, posx, posy, 1, "Thủy Tặc Đầu Lĩnh", 1)
		SetNpcDeathScript(npcindex, "\\script\\missions\\fengling_ferry\\bossdeath.lua");
		Msg2MSAll(MISSIONID, "<color=yellow>Thủy Tặc Đầu Lĩnh đã xuất hiện")
	end

	if (t == UPBOSS_TIME3) then
		posx, posy = fld_getadata(npcthiefpos)
		npcindex = AddNpc(725, 85, SubWorld, posx, posy, 1, "Thủy Tặc Đầu Lĩnh", 1)
		SetNpcDeathScript(npcindex, "\\script\\missions\\fengling_ferry\\bossdeath.lua");
		Msg2MSAll(MISSIONID, "<color=yellow>Thủy Tặc Đầu Lĩnh đã xuất hiện")
	end
end
