--Youtube PGaming----
Include("\\script\\task\\newtask\\newtask_head.lua")
-- [stripped post-SHXT] Include("\\script\\tong\\tong_award_head.lua")
-- [stripped post-SHXT] Include("\\script\\lib\\awardtemplet.lua");	
-- [stripped post-SHXT] Include("\\script\\task\\tollgate\\killer\\mibao_head.lua")
-- [stripped post-SHXT] Include("\\script\\activitysys\\playerfunlib.lua")
-------------Phần Thưởng Hoạt Động-----------------------
-- [stripped post-SHXT] Include("\\script\\global\\pgaming\\configserver\\phanthuonghoatdong.lua")
----------------------------------------------------------

function SetMemberTask(myTaskNumber,myOrgValue,myTaskValue,fnCallback, series)

	local nPreservedPlayerIndex = PlayerIndex
	local nMemCount = GetTeamSize()
	local myMemberTask
	local myChangeMember = 0
	local Uworld1217 = nt_getTask(1217);
	--DynamicExecuteByPlayer(PlayerIndex, "\\script\\huoyuedu\\huoyuedu.lua", "tbHuoYueDu:AddHuoYueDu", "shashourenwu")
	if (nMemCount == 0 ) then
		myMemberTask = GetTask(myTaskNumber)
		if (myMemberTask == myOrgValue) then
			add_shashouling(myOrgValue, series)			
			nt_setTask(TSKID_KILLERMAXCOUNT, GetTask(TSKID_KILLERMAXCOUNT) + 1);			
			-- [stripped post-SHXT] tongaward_killer()
			nt_setTask(myTaskNumber,myTaskValue);			
			fnCallback()
		end		
	else
		myMemberTask = GetTask(myTaskNumber)
		if (myMemberTask == myOrgValue) then
			-- [stripped post-SHXT] tongaward_killer()
		end
		for i = 1, nMemCount do
			PlayerIndex = GetTeamMember(i)
			myMemberTask = GetTask(myTaskNumber)
			if (myMemberTask == myOrgValue) then		
				add_shashouling(myOrgValue, series)				
				nt_setTask(TSKID_KILLERMAXCOUNT, GetTask(TSKID_KILLERMAXCOUNT) + 1);				
				nt_setTask(myTaskNumber,myTaskValue)
				myChangeMember = myChangeMember + 1
				fnCallback();
			end			
		end		
		PlayerIndex = nPreservedPlayerIndex;		
	end	
end;

function add_shashouling(nvalue, series)
	if ( nvalue >= 1 ) and ( nvalue<= 20  ) then
		-- [stripped post-SHXT] bosssatthu2x()
		AddItem(6,1,399,20,series,0)
		Msg2Player("Bạn nhận được 1 sát thủ lệnh cấp 20")
	elseif ( nvalue >= 21 ) and ( nvalue<= 40  ) then
		-- [stripped post-SHXT] bosssatthu3x()
		AddItem(6,1,399,30,series,0)
		Msg2Player("Bạn nhận được 1 sát thủ lệnh cấp 30")
	elseif ( nvalue >= 41 ) and ( nvalue<= 60  ) then
		-- [stripped post-SHXT] bosssatthu4x()
		AddItem(6,1,399,40,series,0)
		Msg2Player("Bạn nhận được 1 sát thủ lệnh cấp 40")
	elseif ( nvalue >= 61 ) and ( nvalue<= 80  ) then
		-- [stripped post-SHXT] bosssatthu5x()
		AddItem(6,1,399,50,series,0)
		Msg2Player("Bạn nhận được 1 sát thủ lệnh cấp 50")
	elseif ( nvalue >= 81 ) and ( nvalue<= 100  ) then
		-- [stripped post-SHXT] bosssatthu6x()
		AddItem(6,1,399,60,series,0)
		Msg2Player("Bạn nhận được 1 sát thủ lệnh cấp 60")
	elseif ( nvalue >= 101 ) and ( nvalue<= 120  ) then
		-- [stripped post-SHXT] bosssatthu7x()
		AddItem(6,1,399,70,series,0)
		Msg2Player("Bạn nhận được 1 sát thủ lệnh cấp 70")
	elseif ( nvalue >= 121 ) and ( nvalue<= 140  ) then
		-- [stripped post-SHXT] bosssatthu8x()
		AddItem(6,1,399,80,series,0)
		Msg2Player("Bạn nhận được 1 sát thủ lệnh cấp 80")
	elseif ( nvalue >= 141 ) and ( nvalue<= 160  ) then
		-- [stripped post-SHXT] bosssatthu9x()
		AddItem(6,1,399,90,series,0)
		Msg2Player("Bạn nhận được 1 sát thủ lệnh cấp 90")
	end
end

function jiefangri_award()
	-- [stripped post-SHXT] 2011 event removed
end
