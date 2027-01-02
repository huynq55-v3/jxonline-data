-- 西山村 西山小二 对话脚本 (khôi phục luồng gốc SHXT 2005 Uworld1064, #380)

Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\xishancun\\xishancun_head.lua")

function main()
	Uworld1064 = nt_getTask(1064)
	if (Uworld1064 < 2) then
		Talk(1, "", "Tây Sơn Tiểu Nhị: Mấy hôm nay trên đảo sóng gió bất thường, không có lệnh của Bất Tỉnh Nhân Sĩ ta không dám đưa khách ra khơi đâu.")
	elseif (Uworld1064 == 2) then
		Describe(DescLink_XiShanXiaoEr .. "<#>: Khách quan muốn ra Tây Sơn đảo sao? Đã có lời dặn của Bất Tỉnh Nhân Sĩ thì ta đưa ngươi đi ngay. Trên đảo hung hiểm, xin hãy cẩn thận!",
			2, "Đưa ta lên Tây Sơn đảo ngay/task007", "Để ta chuẩn bị thêm chút nữa/task006")
	elseif (Uworld1064 == 3) then
		Say("Tây Sơn Tiểu Nhị: Đại hiệp đã chuẩn bị sẵn sàng ra Tây Sơn đảo chưa?",
			2, "Đưa ta lên Tây Sơn đảo ngay/task007", "Để ta chuẩn bị thêm chút nữa/task006")
	end
end

function task006()
	nt_setTask(1064, 3)
end

function task007()
	nt_setTask(1064, 0)
	SetFightState(1)
	NewWorld(342, 1177, 2410)
	DisabledUseTownP(1)
	SetRevPos(175, 1)
end

function no()
end
