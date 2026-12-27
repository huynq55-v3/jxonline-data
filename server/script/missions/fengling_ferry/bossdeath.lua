Include("\\script\\missions\\fengling_ferry\\fld_head.lua")

function OnDeath(nNpcIndex)
	local str = "<color=red>Chúc mừng cao thủ <color=yellow>"..GetName().."<color> <color=red>đã nhận được phần thưởng khi tiêu diệt Thủy Tặc Đầu Lĩnh tại Phong Lăng Độ"
	AddGlobalCountNews(str, 2)
	Msg2SubWorld("Chúc mừng cao thủ <color=yellow>"..GetName().." <color=red>đã nhận được phần thưởng Tiêu diệt Thủy Tặc Đầu Lĩnh tại Phong Lăng Độ")
end
