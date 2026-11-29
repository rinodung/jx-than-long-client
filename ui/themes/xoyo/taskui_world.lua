-- 显示世界任务的过程
function showworldtaskdesc(nTaskIdx, nTaskGenre)
	local Uworld1066  = GetTask(1066)
	local Uworld1065  = GetTask(1065)
	
	local myWorldText = {
			[0]="你最近听闻传说中的西山屿重现人间，在江南西山村（205，199）的<color=red>不醒人士<color>好像知道一些关于西山屿的情况。",
			[1]="不醒人士答应会告诉你一些关于西山屿的线索，不过他先让你去收集500个<color=red>神秘卷轴<color>交给他。",
			[2]="你将500个神秘卷轴交给不醒人士，不醒人士让你去找村里（214，195）的<color=red>西山小二<color>，他会带你去西山屿。"
			}
			
	local CollectMeatText = {
			[0]="新手村获得鲜肉任务",
			[1]="你从武师那里接到了去新手村或者城市外杀怪得到鲜肉的任务，武师要求你得到"..Uworld1066.."块鲜肉。"
	}
	
	local myTaskValue = GetTask(1064)

	if (GetLevel()>=100) then		
		if (myTaskValue < 2) then
			NewTask_TaskTextOut(nTaskGenre, myWorldText[myTaskValue])
		else
			NewTask_TaskTextOut(nTaskGenre, myWorldText[2])			
		end
		NewTask_TaskTextOut(nTaskGenre, "<enter>")
	end
	
	if ( Uworld1066 ~= 0 ) then
		NewTask_TaskTextOut(nTaskGenre, CollectMeatText[0])
		NewTask_TaskTextOut(nTaskGenre, CollectMeatText[1])
		NewTask_TaskTextOut(nTaskGenre, "<enter>")
	end
	
	NewTask_TaskTextOut(nTaskGenre, "你目前有"..Uworld1065.."块鲜肉。这些肉可以拿去找各新手村的武师接买卖鲜肉的任务从而获得奖励。")

	--storm_task(nTaskIdx, nTaskGenre)		--Storm 任务面版
	--zq_mooncake_task(nTaskIdx, nTaskGenre)	--中秋月饼
end


--Storm 任务面版 ----------------------------------------------------------------------------------------------
function storm_task(nTaskIdx, nTaskGenre)
	--得到最后一次触发积分系统的日期
	local n_date = GetTask(1678)
	local str_date = floor(n_date/10000).."."..floor(mod(n_date,10000)/100).."."..mod(n_date,100)
	str_date = "<color=white>("..str_date..")<color>"
	
	if (GetTask(1661) > 275) then
		NewTask_TaskTextOut(nTaskGenre, "<enter>“<color=red>九月风暴<color>”活动已经结束！")
	else
		NewTask_TaskTextOut(nTaskGenre, "<enter>“<color=red>九月风暴<color>”今日活动情况"..str_date.."：<enter>")
		NewTask_DetailTextOut(nTaskGenre, " 活动名称   次数    状态   最高积分<enter>")
		storm_gamedetail("宋金大战", 1, 1681, 1682, 1685)
		storm_gamedetail("杀手试炼", 2, 1687, 1688, 1691)
		--storm_gamedetail("信使任务", 1, 1693, 1694, 1697)
		storm_gamedetail("野叟任务", 1, 1699, 1700, 1703)
	end
	NewTask_TaskTextOut(nTaskGenre, "<enter>“<color=red>九月风暴<color>”近期积分情况"..str_date.."：<enter>")
	NewTask_DetailTextOut(nTaskGenre, " 今日积分："..point2str(GetTask(1662)).."    昨日积分："..point2str(GetTask(1663)).."<enter>")
	NewTask_DetailTextOut(nTaskGenre, " 本周积分："..point2str(GetTask(1667)).."    上周积分："..point2str(GetTask(1668)).."<enter>")
	NewTask_DetailTextOut(nTaskGenre, " 本月积分："..point2str(GetTask(1672)).."    上月积分："..point2str(GetTask(1673)).."<enter>")
end

--显示指定活动的风暴积分参与情况
function storm_gamedetail(nTaskIdx, nTaskGenre, name, max_count, task_start, task_count, task_point)
	local trycount = GetTask(task_count)
	local str = "[<color=green>"..name.."<color>]   "..point2str(trycount,1).."/"..max_count.."   "
	if (GetTask(task_start) > 0) then
		str = str.."<color=red>进行中<color>"
	elseif (trycount <= 0) then
		str = str.."<color=blue>未进行<color>"
	elseif (trycount < max_count) then
		str = str.."<color=green>已进行<color>"
	else
		str = str.."<color=8947848>已结束<color>"
	end
	str = str.."   "..point2str(GetTask(task_point)).."<enter>"
	NewTask_DetailTextOut(nTaskGenre, str)
end


--中秋 月饼面版 --------------------------------------------------------------------------------------------------
ZQ_MOONCAKE_TYPE = {"什锦月饼", "果仁月饼", "蛋黄莲蓉月饼", "蛋黄豆沙月饼", "莲蓉月饼", "豆沙月饼"}
ZQ_MOONCAKE_LIFE = {10, 5, 3, 3, 3, 3}
ZQ_MOONCAKE_STAT = {{3,"和面",98}, {5,"包馅",77}, {7,"烘烤",104}}

function zq_mooncake_task(nTaskIdx, nTaskGenre)
	local n_taskvalue = GetTask(1569)
	local n_cake_type = floor(n_taskvalue/1000)
	local n_cake_stat = mod(n_taskvalue, 1000)
	NewTask_TaskTextOut(nTaskGenre, "<enter>中秋活动制作月饼：<enter>")
	if (n_cake_type == 0) then
		NewTask_DetailTextOut(nTaskGenre, "  还没开始做哦~~~<pic=5><enter>"
			.."    快来做吧！  好处多多<pic=59>！！<enter>")
	else
		NewTask_DetailTextOut(nTaskGenre, "  <color=green><bclr=dgreen>"..ZQ_MOONCAKE_TYPE[n_cake_type].."<bclr><color>")
		if (n_cake_stat == 1 or n_cake_stat == 2) then
			NewTask_DetailTextOut(nTaskGenre, "  哎，这个月饼已经被烤焦了~~<pic=10><enter>")
		else
			NewTask_DetailTextOut(nTaskGenre, "     <工序>    <状态><enter>")
			local str = ""
			for _, tb_stat in ZQ_MOONCAKE_STAT do
				if (n_cake_stat == tb_stat[1]-1 or n_cake_stat == tb_stat[1]) then
					str = str.."   <pic=115>"
				else
					str = str.."      "
				end
				str = str.."<color=white><bclr=fire>"..tb_stat[2].."<bclr><color>     "
				if (n_cake_stat < tb_stat[1]) then
					str = str.."<color=hblue>未进行<color>"
				elseif (n_cake_stat == tb_stat[1]) then
					str = str.."<color=yellow>进行中<color><pic=99>"
				else
					str = str.."<color=green>已完成<color><pic="..tb_stat[3]..">"
				end
				str = str.."<enter>"
			end
			if (n_cake_stat == 4 or n_cake_stat == 6 or n_cake_stat == 8) then
				str = str.."<enter>  该到<color=yellow>作坊工人<color>那里去看看了。<color><enter>"
			end
			NewTask_DetailTextOut(nTaskGenre, str)
		end
	end
end

--返回指定长度、带颜色的字符串
--len：	指定长度，nil为默认值
function point2str(point, len, color)
	if not color then
		color = "yellow"
	end
	local str = tostring(point)
	if (len == nil) then
		len = 4
	end
	
	while (strlen(str) < len) do
		str = " "..str
	end
	
	return "<color="..color..">"..str.."<color>"
end