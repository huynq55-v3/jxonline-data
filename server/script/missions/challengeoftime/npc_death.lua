
Include("\\script\\missions\\challengeoftime\\include.lua")
Include("\\script\\missions\\challengeoftime\\npc.lua")
-- [stripped post-SHXT] IL("RELAYLADDER");
-- [stripped post-SHXT] Include("\\script\\event\\storm\\function.lua")
-- [stripped post-SHXT] Include("\\script\\event\\great_night\\huangzhizhang\\event.lua")
-- [stripped post-SHXT] Include("\\script\\activitysys\\g_activity.lua");
-- [stripped post-SHXT] Include("\\script\\activitysys\\functionlib.lua");
Include("\\script\\lib\\common.lua");
-- [stripped post-SHXT] Include("\\script\\event\\change_destiny\\mission.lua");
-- [stripped post-SHXT] Include("\\script\\task\\task_award_extend.lua")
-- [stripped post-SHXT] Include("\\script\\event\\birthday_jieri\\200905\\class.lua");
-- [stripped post-SHXT] Include("\\script\\missions\\challengeoftime\\rank_perday.lua");
-- [stripped post-SHXT] Include("\\script\\lib\\awardtemplet.lua")
-- [stripped post-SHXT] Include("\\script\\missions\\challengeoftime\\doubleexp.lua")
-- [stripped post-SHXT] Include("\\script\\activitysys\\config\\1005\\partysupport.lua")
-------------Phần Thưởng Hoạt Động-----------------------
-- [stripped post-SHXT] Include("\\script\\global\\pgaming\\configserver\\phanthuonghoatdong.lua")
----------------------------------------------------------
function award_player(player, exp, objects, time)
	local OldPlayerIndex = PlayerIndex;
	PlayerIndex = player;
	
	-- [stripped post-SHXT] storm_addpoint removed

	local experience = exp;
	if (type(exp) == "function") then
		experience = exp(time);
	end	
	if (experience ~= 0) then
		local point = experience * 10000;
		-- [stripped post-SHXT] AddExp_Skill_Extend(point);
		-- [stripped post-SHXT] greatnight_huang_event removed
		local name = GetMissionS(VARS_TEAM_NAME);
		if (GetName() == name) then
			point = point * (1 + 0.2);
		end;
		if (advanced()) then
			point = point * 2;
		end		
		-- [stripped post-SHXT] point = BigBoss:AddChuangGuanPoint(point);
		-- [stripped post-SHXT] point = Chuangguan_checkdoubleexp(point)
		AddOwnExp(point);
		Msg2Player("<#>Bạn đạt được " .. point .. " điểm kinh nghiệm.");
	end	
	if (objects ~= nil) then
		award_random_object(objects, player);
	end
	PlayerIndex = OldPlayerIndex;
end

function drop_item(index, count)
	local x, y, world = GetNpcPos(index);
	if (count ~= 0) then
		for i = 1, count do
			DropItem(world, x, y, -1, 1, 2, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0);
		end
	end
	if ( random(1,100) <= 5 ) then
		DropItem(world, x, y, -1, 6, 1, 1392, 0, 0, 0, 0, 0, 0, 0, 0, 0);
	end
end

function award_batch_item(item, npc_index, time)
	local index = 0;
	local player = 0;
	while (1) do
		index, player = GetNextPlayer(MISSION_MATCH, index, 0);
		if (player > 0) then
			award_player(player, item[1], item[3], time);
		end
		if (index == 0) then
			break;
		end	
	end
	
	drop_item(npc_index, item[2]);
end

function award_batch(batch, npc_index)
	local map = current_npc_map();
	award_batch_item(map[batch][2], npc_index, 0);

	local tbAllPlayer = {};
	while (1) do
		index, player = GetNextPlayer(MISSION_MATCH, index, 0);
		if (player > 0) then
			tbAllPlayer[getn(tbAllPlayer)+1] = player;
		end
		if (index == 0) then
			break;
		end	
	end	
	local n_level = 0;
	if (advanced()) then
		n_level = 2
	else
		n_level = 1
	end	
	-- [stripped post-SHXT] G_ACTIVITY:OnMessage("Chuanguan", batch, tbAllPlayer, n_level);
end

local tbPro = {szName="Bảo Rương Vượt ải",tbProp={6, 1, 2742, 1, 0, 0},}

function award_batch_extend(batch)
	award_batch_contribution(batch)
	local nOldPlayer = PlayerIndex;
	local index = 0;
	local player = 0;
	while (1) do
		index, player = GetNextPlayer(MISSION_MATCH, index, 0);
		if (player > 0) then
			PlayerIndex = player;
			-- [stripped post-SHXT] SetTask(tbBirthday0905.tbTask.tsk_toll_cg_passcount, batch);
			-- [stripped post-SHXT] VARV_BATCH_MODEL / xiaonieshichen award removed
			
		end
		if (index == 0) then
			break;
		end	
	end
	PlayerIndex = nOldPlayer;
end

function award_batch_worldcup(batch)
	if checkPayCardTime() ~= 1 then
		return 
	end;
	
	local oldPlayer = PlayerIndex
	local index = 0;
	local player = 0;
	while (1) do
		index, player = GetNextPlayer(MISSION_MATCH, index, 0);
		if (player > 0) then
			PlayerIndex = player
			if batch==20 then
				_Debug("<<未翻译>>"..batch.."<<未翻译>>");
				worldcup_challenge_addpoint(1);
			elseif batch==28 then
				_Debug("<<未翻译>>"..batch.."<<未翻译>>");
				worldcup_challenge_addpoint(1);			
			end;
		end
		if (index == 0) then
			break;
		end	
	end
	PlayerIndex = oldPlayer
end

function award_batch_contribution(batch)
	local nOldPlayer = PlayerIndex;
	local index = 0;
	local player = 0;
	while (1) do
		index, player = GetNextPlayer(MISSION_MATCH, index, 0);
		if (player > 0) then
			PlayerIndex = player;
			-- [stripped post-SHXT] tongaward_challengeoutoftime(batch);
		end
		if (index == 0) then
			break;
		end	
	end
	PlayerIndex = nOldPlayer;
end

function award_success(npc_index, time)
	local item = {};
	if (advanced()) then
		item = map_haward_success;
	else
		item = map_laward_success;
	end
	award_batch_item(item, npc_index, time);	
end

function success(npc_index)
	local time = GetMissionV(VARV_BOARD_TIMER);
	time = time + INTERVAL_BOARD * 60 - floor(GetMSRestTime(MISSION_MATCH, TIMER_BOARD) / 18);
	SetMissionV(VARV_BOARD_TIMER, time);	
	SetMissionV(VARV_MISSION_RESULT, 1);		
	award_success(npc_index, time);
	local laddertime = time;
	local teamname = GetMissionS(VARS_TEAM_NAME)
	local nLeaderFaction = GetMissionS(VARS_TEAMLEADER_FACTION)
	local nLeaderGender = GetMissionS(VARS_TEAMLEADER_GENDER)
	local MapId = SubWorldIdx2ID(SubWorld)
	local LadderId = 10179;
	if (map_isadvanced[MapId] == 1) then
		LadderId = 10180;
	end	
	local bfind = 0
	-- [stripped post-SHXT] Ladder_GetLadderInfo ranking block removed
	
	if (bfind == 0) then
		-- [stripped post-SHXT] Ladder_NewLadder(LadderId, teamname, laddertime, 1, nLeaderFaction, nLeaderGender)
	end
   	
   	-- [stripped post-SHXT] Ladder_NewLadder(DailyRankLadderId, teamname, -1 * laddertime, 1)
	if (advanced()) then
		local nOldPlayer = PlayerIndex;
		local index = 0;
		local player = 0;
		while (1) do
			index, player = GetNextPlayer(MISSION_MATCH, index, 0);
			if (player > 0) then
				PlayerIndex = player;
				ndate = tonumber(GetLocalDate("%y%m%d"));
				---------Add phần thưởng Vượt ải-------------
				-- [stripped post-SHXT] PhanThuong_VuotAi()
				---------------------------------------------
				-- [stripped post-SHXT] update_gbtask(time);
				-- [stripped post-SHXT] tsk_rank_* daily ranking removed
			end
			if (index == 0) then
				break;
			end	
		end
		PlayerIndex = nOldPlayer;		
	end
	broadcast("Nhóm của "..GetMissionS(VARS_TEAM_NAME) .. " đã thắng lợi hoàn thành nhiệm vụ đúng thời gian, đã dùng "..floor(time / 60).." phút " .. mod(time, 60) .. " giây! Vượt chỉ tiêu "..laddertime.." giây");
	kickout();
end

function award_hidden_mission()
	local index = 0;
	local player = 0;
	local OldPlayerIndex = PlayerIndex;
	while (1) do
		index, player = GetNextPlayer(MISSION_MATCH, index, 0);
		if (player > 0) then
			award_random_object(map_random_awards, player);
			PlayerIndex = player;
			-- [stripped post-SHXT] SetTask(tbBirthday0905.tbTask.tsk_toll_cg_passcount, 29);
			
			
		end
		if (index == 0) then
			break;
		end	
	end
	PlayerIndex = OldPlayerIndex;
end

function batch_finish(index)
	
	if (GetMissionV(VARV_MISSION_RESULT) == 1) then
		award_hidden_mission();
		
		kickout();
	else
		local batch = GetMissionV(VARV_NPC_BATCH);
		Msg2MSAll(MISSION_MATCH,"Nhóm của <color=yellow>"..GetMissionS(VARS_TEAM_NAME) .. "<color> đã tiêu diệt toàn bộ " .. batch .. "đám quái!");
		
		award_batch(batch, index);
    	
		if (batch >= get_batch_count()) then
			success(index);
		else
			batch = batch + 1;
			SetMissionV(VARV_NPC_BATCH, batch);
			create_batch_npc(batch);
		end
	end
end

function NpcDeathAward(index)
	local nNpcSettingIdx = GetNpcSettingIdx(index);
	-- [stripped post-SHXT] tbChangeDestiny:completeMission_NieShiChen(nNpcSettingIdx);
end

function OnDeath(index)
	NpcDeathAward(index);
	local count = GetMissionV(VARV_NPC_COUNT) - 1;	
	if (count >= 0) then
		SetMissionV(VARV_NPC_COUNT, count);
		if (count == 0) then
			batch_finish(index);
		end
	end
end
