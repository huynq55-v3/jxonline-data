Include("\\script\\missions\\fengling_ferry\\fld_head.lua")

function OnDeath(Launcher)
	Msg2Player("Bạn không may tử vong trong lúc đi thuyền.")
	Msg2MSAll(MISSIONID, GetName().." không may tử vong trong lúc đi thuyền.")
	local camp = GetCamp()
	SetCurCamp(camp)
	SetCreateTeam(1)
	SetDeathScript("")

	DelMSPlayer(MISSIONID, 0)	--强制该玩家离开Mission
	SetLogoutRV(0)

	local mapid = SubWorldIdx2ID(SubWorld)
	if (mapid == 337) then
		NewWorld(fld_landingpos(1))
	elseif (mapid == 338) then
		NewWorld(fld_landingpos(2))
	elseif (mapid == 339) then
		NewWorld(fld_landingpos(3))
	else
		print("error:i don't know why")
	end
end
