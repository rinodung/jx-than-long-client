if (not __TSRWLP_H__) then
	__TSRWLP_H__ = 1;

TASK_LP_ITEMID = 1744;			--临时记录令牌的物品ID。
TASK_LP_COUNT = 1745;			--记录需要荐书的数量。
TASK_LP_ZONGGUANIDX = 1746;		--记录是那个总管。
TASK_LP_ZONGGUANLEVEL = 1756;	--记录写荐书总管需要的级别。
TASK_LP_IDX = {1747, 1748, 1749, 1750, 1751, 1752, 1753, 1754, 1755};--记录写荐书总管的帮会。
tab_LPAward = {[1] = {300000, 2}, [2] = {400000, 5}, [3] = {600000, 10}}


function show_tong_lingpaidesc(nTaskIdx)
	local tab_Workshop = {[1] = "兵甲", [2] = "天工", [3] = "面具", [4] = "试炼", [5] = "天意", [6] = "礼物", [7] = "活动"};
	local nWorkshopIdx = GetTask(1746);
	local nLevel = GetTask(1756);
	
	local nLPLvl = ceil(nLevel / 3);
	if (nLPLvl > 3) then
		nLPLvl = 3;
	elseif (nLPLvl < 1) then
		nLPLvl = 1;
	end;
	
	local nCount = GetTask(1745);
	if (nCount == 0 or nWorkshopIdx == 0) then
		NewTask_TaskTextOut(nTaskIdx, "<color=red>目前没有特殊任务令牌任务<color>。");
		return
	end;
	
	local szZGName = "<color=yellow>"..nCount.."个"..nLevel.."<color>级以上不同帮会的<color=yellow>"..tab_Workshop[nWorkshopIdx].."坊总管<color>，";

	local tab_Content = {
		"<color=yellow>特殊任务令牌任务：<color>",
		"<enter>",
		"收集"..szZGName.."荐书给本帮<color=yellow>天意坊总管<color>的任务。",
		"<enter>",
		"<color=yellow>任务概述：<color>",
		"本帮的<color=yellow>"..tab_Workshop[nWorkshopIdx].."坊总管<color>最近心绪不佳，原本打算上京赶考，求取一个功名。没成想京官要求，出仕举子需要有当地名士的荐书。越是名望满京师之人，考取功名的机会就越大。麻烦你为他去找"..szZGName.."获得他们的荐书。",
		"<enter>",
		"任务完成进度：",
		"你已经收集到了<color=yellow>"..rwlp_getjuanshucount().."封荐书<color>。",
		"<enter>",
		"任务完成后奖励：",
		"  <color=green>减少 "..tab_LPAward[nLPLvl][2].." 点PK值。<color>",
		"  增加<color=yellow>"..tab_LPAward[nLPLvl][1].."点<color>经验。"
	};
	for i = 1, getn(tab_Content) do
		NewTask_TaskTextOut(nTaskIdx, tab_Content[i]);
	end;
end;

function rwlp_getjuanshucount()
	for i = 1, getn(TASK_LP_IDX) do
		if (0 == GetTask(TASK_LP_IDX[i]) ) then
			return i - 1;
		end;
	end;
	return 9;
end;

end; --// end of __TSRWLP_H__