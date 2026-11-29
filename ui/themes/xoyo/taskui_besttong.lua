if (not __TASKUI_BESTTONG_H__) then
	__TASKUI_BESTTONG_H__ = 1;

function showbwtaskbesttong(nTaskIdx)
	NewTask_TaskTextOut(nTaskIdx, "<color=red>武林第一帮赛程表:<color>");
	NewTask_TaskTextOut(nTaskIdx, "┌────┬─────┬─────┐");
	NewTask_DetailTextOut(nTaskIdx, "│本月1日 │临安VS襄阳│汴京VS扬州│");
	NewTask_TaskTextOut(nTaskIdx, "│        │成都VS大理│凤翔轮空  │");
	NewTask_DetailTextOut(nTaskIdx, "│本月2日 │凤翔VS汴京│襄阳VS扬州│");
	NewTask_TaskTextOut(nTaskIdx, "│        │临安VS大理│成都轮空  │");
	NewTask_DetailTextOut(nTaskIdx, "│本月3日 │成都VS临安│凤翔VS襄阳│");
	NewTask_TaskTextOut(nTaskIdx, "│        │扬州VS大理│汴京轮空  │");
	NewTask_DetailTextOut(nTaskIdx, "│本月4日 │汴京VS襄阳│成都VS扬州│");
	NewTask_TaskTextOut(nTaskIdx, "│        │凤翔VS大理│临安轮空  │");
	NewTask_DetailTextOut(nTaskIdx, "│本月5日 │凤翔VS成都│临安VS扬州│");
	NewTask_TaskTextOut(nTaskIdx, "│        │汴京VS大理│襄阳轮空  │");
	NewTask_DetailTextOut(nTaskIdx, "│本月6日 │成都VS汴京│凤翔VS临安│");
	NewTask_TaskTextOut(nTaskIdx, "│        │襄阳VS大理│扬州轮空  │");
	NewTask_DetailTextOut(nTaskIdx, "│本月7日 │汴京VS临安│成都VS襄阳│");
	NewTask_TaskTextOut(nTaskIdx, "│        │凤翔VS扬州│大理轮空  │");
	NewTask_TaskTextOut(nTaskIdx, "└────┴─────┴─────┘");
	NewTask_TaskTextOut(nTaskIdx, "自 <color=green>01日至07日<color>止，每天为一个比赛日（每个比赛日的晚上 <color=green>08：00~08：29<color>为准备时间，<color=green>08：30~10：30<color> 为比赛时间），一个比赛日中有三场比赛同时进行，并会有一个城市的帮会轮空。每个占领城市的帮会与其盟友都会轮流与其它 <color=green>6<color> 个城市的联盟比赛一次。在这一段时间内，所有城市的攻城战、攻城擂台全部暂停。");
end;

end;	--	//end of __TASKUI_BESTTONG_H__