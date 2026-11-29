WLLS_TB	= 1715
WLLS_TASKID_WIN		= WLLS_TB+5	--个人胜利次数
WLLS_TASKID_TIE		= WLLS_TB+6	--个人平局次数
WLLS_TASKID_TOTAL	= WLLS_TB+7	--个人参赛次数

WLLS_TASKID_AWIN	= WLLS_TB+8	--上次领马时的胜利场数
WLLS_TASKID_ATOTAL	= WLLS_TB+9	--上次领马时的参赛场数
WLLS_TASKID_AWARD	= WLLS_TB+10	--上次已经领取了哪个马，0、无；2、120级；3、150级

--WLLS_TASKID_POINT	= 2500		--个人累计积分（越南）
WLLS_TASKID_HONOUR	= 2501		--个人荣誉点数（可消耗积分）

WLLS_TASKID_LGTYPE	= WLLS_TB+11	--战队类型
WLLS_TASKID_LGPOINT	= WLLS_TB+12	--战队积分
WLLS_TASKID_LGRANK	= WLLS_TB+13	--战队排名
WLLS_TASKID_LGWIN	= WLLS_TB+14	--战队胜利次数
WLLS_TASKID_LGTIE	= WLLS_TB+15	--战队平局次数
WLLS_TASKID_LGTOTAL	= WLLS_TB+16	--战队参赛次数
WLLS_TASKID_LGTIME	= WLLS_TB+17	--战队战斗时间

--武林联赛
function showbwtaskdesc(nTaskIdx)
	--个人战绩
	NewTask_TaskTextOut(nTaskIdx, "========== <color=red>武林联赛个人战绩<color> ==========")
	local n_total = GetTask(WLLS_TASKID_TOTAL)
	local n_win = GetTask(WLLS_TASKID_WIN)
	local n_honour = GetTask(WLLS_TASKID_HONOUR)
	NewTask_DetailTextOut(nTaskIdx, "  共参加了"..n_total.."场比赛，取得了"..n_win.."次胜利。当前可消耗荣誉点数"..n_honour.."点<enter>")
	--参与奖提示
	local n_awardtype = GetTask(WLLS_TASKID_AWARD)
	local n_newwin = GetTask(WLLS_TASKID_AWIN)
	local n_newtotal = GetTask(WLLS_TASKID_ATOTAL)
	if (n_awardtype < 2 and (n_newwin >= 48 or n_newtotal >= 144)) then
		local tb = {"初", "高"}
		NewTask_DetailTextOut(nTaskIdx, "  你现在已经可以领取"..tb[n_awardtype+1].."级参与奖励了！请到武林联赛或武林新秀联赛官员处领取。")
	elseif (n_awardtype == 0) then
		NewTask_DetailTextOut(nTaskIdx, "  再夺取<color=yellow>"..(48-n_newwin).."<color>次胜利，或再参加<color=yellow>"..(144-n_newtotal).."<color>场比赛，你就可以获得初级参与奖励了！")
	elseif (n_awardtype == 1) then
		NewTask_DetailTextOut(nTaskIdx, "  再夺取<color=yellow>"..(48-n_newwin).."<color>次武林联赛胜利，或再参加<color=yellow>"..(144-n_newtotal).."<color>场武林联赛，你就可以获得高级参与奖励了！")
	end
	--战队信息
	NewTask_TaskTextOut(nTaskIdx, "\n========== <color=red>武林联赛战队信息<color> ==========")
	local n_lgtype = GetTask(WLLS_TASKID_LGTYPE)
	tb_desc = {"武林新秀联赛", "武林联赛"}
	if (n_lgtype > 0) then
		NewTask_DetailTextOut(nTaskIdx, "  您现在加入了一个<color=red>"..tb_desc[n_lgtype].."<color>战队<enter>")
		n_win = GetTask(WLLS_TASKID_LGWIN)
		n_total = GetTask(WLLS_TASKID_LGTOTAL)
		local n_tie = GetTask(WLLS_TASKID_LGTIE)
		local n_lose = n_total - n_tie - n_win
		local n_point = GetTask(WLLS_TASKID_LGPOINT)
		local n_time = ceil(GetTask(WLLS_TASKID_LGTIME)/18)
		local f_rate = 0
		if (n_total > 0) then
			f_rate = n_win/n_total*100
		end
		local n_rank = GetTask(WLLS_TASKID_LGRANK)
		local str_rank
		if (n_rank > 1000) then
			str_rank = "<color=yellow>1000<color>名以后"
		elseif (n_rank > 0) then
			str_rank = " 第 "..point2str(n_rank, 2).." 名 "
		else
			str_rank = " 尚无排名 "
		end
		NewTask_DetailTextOut(nTaskIdx, "  已参加<color=yellow>"..n_total.."<color>场战斗： ")
		NewTask_DetailTextOut(nTaskIdx, "    胜利<color=yellow>"..n_win.."<color>场   平局<color=yellow>"..n_tie.."<color>场   失败<color=yellow>"..n_lose.."<color>场<enter>")
		NewTask_DetailTextOut(nTaskIdx, "    胜率<color=yellow>"..strsub(f_rate,1,4).."<color>%<enter>")
		NewTask_DetailTextOut(nTaskIdx, "  战队积分：<color=yellow>"..n_point.."<color>  累计战斗时间：<color=yellow>"..n_time.."<color>秒<enter>")
		NewTask_DetailTextOut(nTaskIdx, "<color=hblue>           << "..str_rank.." >>           <color>")
	else
		NewTask_DetailTextOut(nTaskIdx, "  您尚未加入战队，可以到武林联赛官员或武林新秀联赛官员处报名。<enter>")
	end
end

