-- 西山村 不醒人士 对话脚本 (khôi phục luồng gốc SHXT 2005 Uworld1064, #380)

Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\xishancun\\xishancun_head.lua")

COUNT_SHENMI_JUANZHOU = 100

function main()
	Uworld1064 = nt_getTask(1064)
	if (GetLevel() >= 100) then
		if (Uworld1064 == 0) then
			Describe(DescLink_BuXingRenShi .. "<#>: Hồ lô ngọt đây! Vị khách quan này trông lạ mặt, hẳn không phải người thôn Tây Sơn chúng ta.",
				2, "Hỏi thăm đường đi Tây Sơn đảo/task002", "Mua kẹo hồ lô/task001")
		elseif (Uworld1064 == 1) then
			Describe(DescLink_BuXingRenShi .. format("<#>: %d mảnh Mật đồ thần bí ngươi đã thu thập đủ chưa?", COUNT_SHENMI_JUANZHOU),
				2, "Giao 100 Mật đồ thần bí/task004", "Để ta đi tìm thêm/no")
		else
			Say("Bất Tỉnh Nhân Sĩ: Đến Tây Sơn đảo nhất định phải hết sức cẩn thận, tìm Tây Sơn Tiểu Nhị trong thôn để ra đảo.", 0)
		end
	else
		Describe(DescLink_BuXingRenShi .. "<#>: Hồ lô ngọt đây! Vị khách quan này trông lạ mặt, mua một xâu kẹo hồ lô đi!",
			1, "Mua kẹo hồ lô/task001")
	end
end

function task001()
	local name = GetName()
	Talk(1, "", name .. ": Xâu kẹo hồ lô này ngon quá đi!")
end

function task002()
	local name = GetName()
	Describe(DescLink_BuXingRenShi .. "<#>: Ngươi tìm ta có việc gì?"
		.. name .. format("<#>: Nghe nói ngươi biết đường tới Tây Sơn đảo, có thể chỉ cho ta không?<enter>Bất Tỉnh Nhân Sĩ: Chuyện này đã hàng chục năm rồi, đại hiệp phải thu thập đủ %d Mật đồ thần bí cho ta thì ta mới nhớ lại được.", COUNT_SHENMI_JUANZHOU),
		2, "Được! Ta sẽ đi tìm ngay/task003", "Ta không hứng thú/no")
end

function task003()
	nt_setTask(1064, 1)
end

function task004()
	GiveItemUI("Giao diện giao Mật đồ",
		format("Bất Tỉnh Nhân Sĩ: Hãy bỏ đúng %d Mật đồ thần bí vào ô bên dưới.", COUNT_SHENMI_JUANZHOU),
		"juanzhou", "no")
end

function juanzhou(ncount)
	local scrollcount = 0
	local scrollidx = {}
	local y = 0
	for i = 1, ncount do
		local nItemIdx = GetGiveItemUnit(i)
		local itemgenre, detailtype, parttype = GetItemProp(nItemIdx)
		if (itemgenre == 6 and detailtype == 1 and parttype == 196) then
			y = y + 1
			scrollidx[y] = nItemIdx
			scrollcount = scrollcount + GetItemStackCount(nItemIdx)
		end
	end
	if (y ~= ncount) then
		Say("Mật đồ thần bí chưa đúng, ngươi hãy kiểm tra lại xem!",
			2, "Để ta đặt lại/task004", "Để ta kiểm tra xem sao/no")
		return
	end
	if (scrollcount > COUNT_SHENMI_JUANZHOU) then
		Say(format("Ta chỉ cần %d Mật đồ thần bí, ngươi đừng đưa nhiều hơn!", COUNT_SHENMI_JUANZHOU),
			2, "Để ta đặt lại/task004", "Để ta kiểm tra xem sao/no")
		return
	end
	if (scrollcount < COUNT_SHENMI_JUANZHOU) then
		Say("Mật đồ thần bí ngươi giao chưa đủ số lượng, kiểm tra lại xem!",
			2, "Để ta đặt lại/task004", "Để ta kiểm tra xem sao/no")
		return
	end
	for i = 1, y do
		RemoveItemByIndex(scrollidx[i])
	end
	nt_setTask(1064, 2)
	task005()
end

function task005()
	local name = GetName()
	Describe(DescLink_BuXingRenShi .. format("<#>: Thật không ngờ ngươi đã thu thập đủ %d Mật đồ thần bí. Tây Sơn đảo hiểm nguy khôn lường, ngươi có chắc muốn đi?", COUNT_SHENMI_JUANZHOU)
		.. name .. "<#>: Ta đã quyết tâm rồi, xin hãy chỉ đường!<enter>Bất Tỉnh Nhân Sĩ: Hãy tìm Tây Sơn Tiểu Nhị (214, 195) trong thôn này, nói là ta bảo ngươi đi, hắn sẽ đưa ngươi ra đảo.",
		1, "Kết thúc đối thoại/no")
end

function no()
end
