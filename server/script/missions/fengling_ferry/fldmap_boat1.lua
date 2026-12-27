Include("\\script\\missions\\fengling_ferry\\fld_head.lua");

function fenglingdu_main()
	orgworld = SubWorld
	for i = 1, getn( boatMAPS ) do
		mapid = boatMAPS[ i ]

		boatidx = SubWorldID2Idx(mapid)
		if (boatidx < 0) then
			print("ERROR !!!BoatMap1 Is Not In This Server!", mapid);
			SubWorld = orgworld;
			return
		end
		SubWorld = boatidx
		CloseMission(MISSIONID);
		OpenMission(MISSIONID)
		SetMissionV(MS_STATE, 1)
	end
	SubWorld = orgworld
	str = "Cuộc đua thuyền ở Phong Lăng Độ chuẩn bị khai cuộc, hãy mau đến bờ phía Nam ở Phong Lăng Độ gặp Thuyền phu nộp Lệnh bài Phong Lăng Độ hoặc 200 quyển Mật đồ thần bí để tham gia lên thuyền!"
	AddGlobalCountNews(str, 3)
end
