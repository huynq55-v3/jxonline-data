Include("\\script\\missions\\fengling_ferry\\fld_head.lua");
Include("\\script\\lib\\common.lua");
local tbNpcname	= {"Thuyền phu Giáp", "Thuyền phu Ất", "Thuyền phu Bính"};

function south_boatman_main(BOATID)
	local MapId = boatMAPS[ BOATID ]
	if (MapId > 0) then
		local idx = SubWorldID2Idx(MapId)
		if (idx < 0) then
			Say("Xin lỗi! Phía trước đang có nguy hiểm! Tạm thời chưa thể lên thuyền!.", 0)
			print("ERROR !!!BoatMap[%d] Must In Same Server!", MapId);
			return
		end
		local orgworld = SubWorld
		SubWorld = idx

		boatstate = GetMissionV(MS_STATE)
		nowtime = GetMissionV(MS_TIMEACC_1MIN)

		SubWorld = orgworld

		local szNpcname = %tbNpcname[BOATID];
		if (boatstate == 1) then
			remaintime = 10 - nowtime
			if (remaintime > 0) then
				tbBoatmanDialog = {format("Lên thuyền/#fld_wanttakeboat(%d)", BOATID), "Lát nữa sẽ quay lại/fld_cancel"};
				Say(format("%s: Lên thuyền thích thật đó! Còn %d phút là thuyền bắt đầu chạy rồi.", szNpcname, remaintime), getn(tbBoatmanDialog), unpack(tbBoatmanDialog));
			else
				Say(format("%s: Thật không may, thuyền đã xuất phát rồi, ngồi đợi chuyến sau vậy nhé.", szNpcname), 0)
			end
		else
			Say(format("%s: Thời gian đợt thuyền này vẫn chưa đến, hãy đợi thêm tí nữa hoặc đi bến khác thử xem.", szNpcname), 0)
		end
		SubWorld = orgworld
	end
end
