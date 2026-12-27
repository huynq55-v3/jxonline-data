--AddEventItem(489)风陵渡领牌
IncludeLib("FILESYS")
MISSIONID = 15			--未定
FRAME2TIME = 18;		--18帧游戏时间相当于1秒钟
boatMAPS = {337, 338, 339};		--南岸渡船地图依顺序为，337南岸上游、338中游、339下游
boatMAP_POS = {1646, 3233}
northMAP = 336
northMAP_POS = {{1158, 2964}, {1343, 2868}, {1482, 2796}}
TNPC_THIEF = {724, 725}
TNPC_THIEF_COUNT = 30
npcthiefpos = "\\settings\\maps\\中原北区\\渡船\\渡船刷怪点.txt"
FLD_TIMER_1 = 20 * FRAME2TIME	--每20秒公布一下战况
FLD_TIMER_2 = 39 * 60 * FRAME2TIME		--从报名到进入打宝地图39分钟
ENDSIGN_TIME = 10 * 60 * FRAME2TIME / FLD_TIMER_1		--报名时间结束
UPBOSS_TIME = 25 * 60 * FRAME2TIME / FLD_TIMER_1		--开打15分钟时产生第1个BOSS
UPBOSS_TIME2 = 30 * 60 * FRAME2TIME / FLD_TIMER_1		--开打20分钟时产生第2个BOSS
UPBOSS_TIME3 = 35 * 60 * FRAME2TIME / FLD_TIMER_1		--开打25分钟时产生第3个BOSS
REPORT_TIME = 38 * 60 * FRAME2TIME / FLD_TIMER_1

MS_STATE = 1
MS_TIMEACC_1MIN = 2
MS_TIMEACC_20SEC = 3

function fld_wanttakeboat(addr)
	local MapId = boatMAPS[addr]
	if (not MapId or MapId <= 0) then
		print("error:fenglingdu script wrong! mapid is nil!")
		return
	end
	local idx = SubWorldID2Idx(MapId)
	if (idx < 0) then
		Say("Xin lỗi! Phía trước đang có nguy hiểm! Tạm thời chưa thể lên thuyền!.", 0)
		return
	end
	if (fld_haveroom() == 1) then
		return
	end
	local sz_msg = "Muốn đón thuyền đến bờ Bắc Phong Lăng Độ phải có Phong Lăng Độ lệnh bài hoặc ngươi đưa ta <color=red>200<color> cuốn Mật đồ thần bí, ta sẽ cho ngươi lên thuyền!";
	local str = {
		"Ta có lệnh bài Phong Lăng Độ/use_lingpai",
		"Ta đã thu thập đủ 200 cuốn Mật đồ thần bí/use_juanzhou",
		"Để ta suy nghĩ lại!/fld_cancel",
	};
	Say(" "..sz_msg, getn(str), str);
end

function fld_TakeBoat(plindex)
	local orgplayerindex = PlayerIndex
	PlayerIndex = plindex

	local boatmapid = boatMAPS[BOATID]
	if (not boatmapid) then
		PlayerIndex = orgplayerindex
		return 0
	end

	local oldsubworldindex = SubWorld
	SubWorld = SubWorldID2Idx(boatmapid)
	if (fld_haveroom() == 1) then
		SubWorld = oldsubworldindex
		PlayerIndex = orgplayerindex
		return 0
	end
	local t = 10 - GetMissionV(MS_TIMEACC_1MIN)
	if (t <= 0) then
		SubWorld = oldsubworldindex
		PlayerIndex = orgplayerindex
		return 0
	end
	LeaveTeam()
	if (BOATID ~= 1) then
		ForbidEnmity(1);
	end
	SetCurCamp(1);
	SetFightState(0)
	local posx, posy = fld_getadata(npcthiefpos)
	posx = floor(posx / 32)
	posy = floor(posy / 32)
	AddMSPlayer(MISSIONID, 1)
	NewWorld(boatmapid, posx, posy)
	Msg2Player("còn "..t.." phút thuyền rời bến, đến bờ Bắc Phong Lăng Độ")
	DisabledUseTownP(1)	--限制其在渡船内使用回城符
	SetRevPos(175, 1)		--设置重生点在西山村
	SetLogoutRV(1)
	SetCreateTeam(0);
	SetDeathScript("\\script\\missions\\fengling_ferry\\fld_death.lua")
	SubWorld = oldsubworldindex
	PlayerIndex = orgplayerindex
	return 1
end

function fld_haveroom()
	if (GetMSPlayerCount(MISSIONID, 1) >= 100) then
		Say("Ngươi đến trễ rồi! Thuyền đã đầy rồi, hãy chờ chuyến sau đi!", 0)
		return 1
	end
	return 0
end

function GetTabFileHeight(mapfile)
	if (TabFile_Load(mapfile, mapfile) == 0) then
		print("Load TabFileError!"..mapfile);
		return 0
	end
	return TabFile_GetRowCount(mapfile)
end

function GetTabFileData(mapfile, row, col)
	if (TabFile_Load(mapfile, mapfile) == 0) then
		print("Load TabFile Error!"..mapfile)
		return 0
	else
		return tonumber(TabFile_GetCell(mapfile, row, col))
	end
end

function fld_landingpos(posation)
	if (posation <= 0 or posation > 3) then
		print("error: i still not know why!")
		return
	end
	return northMAP, northMAP_POS[posation][1], northMAP_POS[posation][2]
end

function fld_getadata(file)
	local totalcount = GetTabFileHeight(file) - 1;
	local id = random(totalcount);
	local x = GetTabFileData(file, id + 1, 1);
	local y = GetTabFileData(file, id + 1, 2);
	return x, y
end

-- 神秘卷轴交付界面
function use_juanzhou()
	GiveItemUI("Giao Mật đồ thần bí ", "Đặt 200 cuốn Mật đồ thần bí vào ô phía dưới, bạn phải chú ý, nếu Mật đồ thần bí trong ô ít hơn hoặc nhiều hơn 200 cuốn ta sẽ không nhận.", "exchange_juanzhou", "no");
end

-- 确定神秘卷轴数量函数
function exchange_juanzhou(ncount)
	local scrollarray = {}
	local scrollcount = 0
	local scrollidx = {}
	local y = 0
	for i = 1, ncount do
		local nItemIdx = GetGiveItemUnit(i);
		local itemgenre, detailtype, parttype = GetItemProp(nItemIdx)
		if (itemgenre == 6 and detailtype == 1 and parttype == 196) then
			y = y + 1
			scrollidx[y] = nItemIdx;
			scrollarray[i] = GetItemStackCount(nItemIdx)
			scrollcount = scrollcount + scrollarray[i]
		end
	end
	if (y ~= ncount) then
		Say("Mật đồ thần bí hình như không đúng! Hãy kiểm tra lại xem.", 2, "à! Thì ra đặt nhầm để ta thử lại./use_juanzhou", "Để ta kiểm tra xem sao/no")
		return
	end
	if (scrollcount > 200) then
		Say("Ta chỉ cần 200 cuốn Mật đồ thần bí, còn lại ngươi đem về đi!", 2, "à! Thì ra đặt nhầm để ta thử lại./use_juanzhou", "Để ta kiểm tra xem sao/no")
		return
	end
	if (scrollcount < 200) then
		Say("Mật đồ thần bí chưa đủ! Hãy thử lại xem!", 2, "à! Thì ra đặt nhầm để ta thử lại./use_juanzhou", "Để ta kiểm tra xem sao/no")
		return
	end
	if (scrollcount == 200) then
		if (fld_TakeBoat(PlayerIndex) ~= 1) then
			Say("Thời gian không đợi ai cả! Thuyền đã đi rồi, lần sau ngươi hãy quay lại!", 0)
			return
		end
		for i = 1, y do
			RemoveItemByIndex(scrollidx[i])
		end
	end
end

-- 风陵渡令牌交付界面
function use_lingpai()
	GiveItemUI("Giao diện giao phí Lệnh bài Phong Lăng Độ", "Dùng 1 cái Lệnh bài Phong Lăng Độ đặt vào ô trống phía dưới. Nếu ngươi lấy những thứ rác rưởi khác đặt vào, ta sẽ không thèm nhận", "exchange_lingpai_1", "no");
end

function exchange_lingpai_1(ncount)
	exchange_lingpai(ncount)
end

-- 确定
function exchange_lingpai(ncount)
	if (ncount == 0) then
		Say("Hừ! Không có lệnh bài mà muốn ngồi thuyền?", 0)
		return
	end
	if (ncount > 1) then
		Say("Không phải ta bảo ngươi đừng đặt lung tung hay sao?", 0)
		return
	end

	local nItemIdx = GetGiveItemUnit(1);
	local nStackCount = GetItemStackCount(nItemIdx);
	if (nStackCount > 1) then
		Say("Thuyền Phu Bờ Nam: Ta chỉ cần một cái Lệnh Bài, những thứ khác ta không cần", 0)
		return
	end

	local itemgenre, detailtype, particular = GetItemProp(nItemIdx);
	if (itemgenre ~= 4 or detailtype ~= 489) then
		Say("Thuyền Phu Bờ Nam: Ta chỉ cần một cái Lệnh Bài, những thứ khác ta không cần", 2, "à! Thì ra đặt nhầm để ta thử lại./use_lingpai", "Để ta kiểm tra xem sao/no")
		return
	end

	if (fld_TakeBoat(PlayerIndex) ~= 1) then
		Say("Thời gian không đợi ai cả! Thuyền đã đi rồi, lần sau ngươi hãy quay lại!", 0)
		return
	end

	RemoveItemByIndex(nItemIdx);
end

function fld_cancel()
end

function no()
end
