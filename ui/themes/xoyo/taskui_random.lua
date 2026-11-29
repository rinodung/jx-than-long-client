IncludeLib("FILESYS")
Include("\\script\\ui\\task\\taskguide_head.lua")

-- 任务链读取文件时的字符串定义
TL_BUYGOODS = "TaskLink_BuyGoods"
TL_FINDGOODS = "TaskLink_FindGoods"
TL_SHOWGOODS = "TaskLink_ShowGoods"
TL_FINDMAPS = "TaskLink_FindMaps"
TL_UPGROUND = "TaskLink_UpGround"
TL_WORLDMAPS = "TaskLink_WorldMaps"

ID_LINKTASK_AWARD_MONEY = 2560;
ID_LINKTASK_AWARD_EXP   = 2561;

-- 随机任务
function showrandraskdesc(nTaskIdx)
	local myTaskMainInfo,myTaskOrder,myTaskInfo1,myTaskInfo2,myTaskInfo3 -- 用以显示具体任务说明的字符
	local myTaskType = GetTask(1021)
	local myTaskCol = GetTask(1030)
	local myTaskCourse = GetTask(1028)
	local nNeedNum = 0;
	if (myTaskType == 0) then
		NewTask_TaskTextOut(nTaskIdx, "您当前还没有接受任何野叟的任务，如果您有空的话也可以去他那里试试看哦。")
		return 
	end
	if (myTaskType==1) then -- 如果是购买物品的任务
		TabFile_Load("\\settings\\task\\tasklink_buygoods.txt",TL_BUYGOODS)
		myTaskInfo1 = TabFile_GetCell(TL_BUYGOODS,myTaskCol,"TaskInfo1")
		myTaskInfo2 = TabFile_GetCell(TL_BUYGOODS,myTaskCol,"TaskInfo")
		myTaskMainInfo = "去 "..myTaskInfo2.." 处买 "..myTaskInfo1.." 给野叟。"
	elseif (myTaskType==2) then -- 如果是物品寻找的任务
		TabFile_Load("\\settings\\task\\tasklink_findgoods.txt",TL_FINDGOODS)
		-- 魔法属性
		myTaskOrder = TabFile_GetCell(TL_FINDGOODS,myTaskCol,"MagicCnName")
		-- 具体的武器类别
		myTaskInfo1 = TabFile_GetCell(TL_FINDGOODS,myTaskCol,"TaskInfo")
		-- 最小魔法属性
		myTaskInfo2 = TabFile_GetCell(TL_FINDGOODS,myTaskCol,"MinValue")
		-- 最大魔法属性
		myTaskInfo3 = TabFile_GetCell(TL_FINDGOODS,myTaskCol,"MaxValue")
		
		if (myTaskOrder=="n") then
			myTaskMainInfo = "去找 "..myTaskInfo1.." 来给我。"
		else
			myTaskMainInfo = "去找 "..myTaskOrder.." 最少为 "..myTaskInfo2.." 最大为 "..myTaskInfo3.." 的 "..myTaskInfo1.." 来给野叟。"
		end
	elseif (myTaskType==3) then
		TabFile_Load("\\settings\\task\\tasklink_showgoods.txt",TL_SHOWGOODS)
			-- 魔法属性中文名
		myTaskOrder = TabFile_GetCell(TL_SHOWGOODS,myTaskCol,"MagicCnName")
		-- 魔法属性的最小值
		myTaskInfo1 = TabFile_GetCell(TL_SHOWGOODS,myTaskCol,"MinValue")
		-- 魔法属性的最大值
		myTaskInfo2 = TabFile_GetCell(TL_SHOWGOODS,myTaskCol,"MaxValue")
		myTaskMainInfo = "去找一样 "..myTaskOrder.." 最少为 "..myTaskInfo1.." 最高为 "..myTaskInfo2.." 的装备给野叟。"
	elseif (myTaskType==4) then
		TabFile_Load("\\settings\\task\\tasklink_findmaps.txt",TL_FINDMAPS)
		-- 地图的名称
		myTaskOrder = TabFile_GetCell(TL_FINDMAPS,myTaskCol,"TaskInfo1")
		-- 所要的地图数量
		myTaskInfo1 = TabFile_GetCell(TL_FINDMAPS,myTaskCol,"Num")		
		-- 地图的类型
		myTaskInfo2 = TabFile_GetCell(TL_FINDMAPS,myTaskCol,"MapType")
		
		if (tonumber(myTaskInfo2) == 1) then
			myTaskInfo3 = "地图志"
		else
			myTaskInfo3 = "秘志"
		end
		myTaskMainInfo = "到 <color=yellow>"..myTaskOrder.."<color> 处去寻找 <color=yellow>"..myTaskInfo1.."<color> 卷"..myTaskOrder..myTaskInfo3.."来给野叟。".."你现在已经收集了 <color=yellow>"..GetTask(1025).."<color> 张"..myTaskInfo3
	elseif (myTaskType==5) then
		TabFile_Load("\\settings\\task\\tasklink_upground.txt",TL_UPGROUND)
		-- 需要提升的数值类型
		myTaskOrder = TabFile_GetCell(TL_UPGROUND,myTaskCol,"NumericType")
		-- 需要提升的数值总数
		myTaskInfo1 = TabFile_GetCell(TL_UPGROUND,myTaskCol,"NumericValue")
		if (tonumber(myTaskOrder) == 1) then
			myTaskInfo2 = "级等级"
		elseif (tonumber(myTaskOrder) == 2) then
			myTaskInfo2 = "点经验值"
		elseif (tonumber(myTaskOrder) == 3) then
			nNeedNum = (myTaskInfo1 + GetTask(1026)) - GetRepute();
			if nNeedNum<0 then nNeedNum=0; end;
			myTaskInfo2 = "点声望，你现在的声望是 "..GetRepute().." 点，还需要提升 "..nNeedNum.." 点。"
		elseif (tonumber(myTaskOrder) == 4) then
			nNeedNum = (myTaskInfo1 + GetTask(1026)) - GetTask(151);
			if nNeedNum<0 then nNeedNum=0; end;
			myTaskInfo2 = "点福缘，你现在的福缘是 "..GetTask(151).." 点，还需要提升 "..nNeedNum.." 点。"
		elseif (tonumber(myTaskOrder) == 5) then
			myTaskInfo2 = "点PK值"
		elseif (tonumber(myTaskOrder) == 6) then
			nNeedNum = (myTaskInfo1 + GetTask(1026)) - GetTask(747);
			if nNeedNum<0 then nNeedNum=0; end;
			myTaskInfo2 = "点宋金积分，你现在的积分是 "..GetTask(747).." 点，还需要提升 "..nNeedNum.." 点。"
		end
		myTaskMainInfo = "去提升 "..myTaskInfo1.." "..myTaskInfo2
	elseif (myTaskType==6) then
		TabFile_Load("\\settings\\task\\tasklink_worldmaps.txt",TL_WORLDMAPS)
		-- 需要收集的山河社稷图残片
		myTaskOrder = TabFile_GetCell(TL_WORLDMAPS,myTaskCol,"Num")
		myTaskMainInfo = "去给野叟收集 "..myTaskOrder.." 张山河社稷图的残片。".."你现在已经收集了 <color=yellow>"..GetTask(1027).."<color> 张。"
	end
	
	if (myTaskCourse==1) then
		NewTask_TaskTextOut(nTaskIdx, AEXP_TASKDESCWORKING..myTaskMainInfo)
	elseif (myTaskCourse==2) or (myTaskCourse==3) then
		NewTask_TaskTextOut(nTaskIdx, AEXP_TASKDESCCOMPLETE..myTaskMainInfo)
	end
	
	local nMainValue = 0;
	local nMin, nMax = 0,0;
	
	-- 计算钱的上下浮动
	nMainValue = GetTask(ID_LINKTASK_AWARD_MONEY);
	nMin = nMainValue * 0.6;
	nMax = nMainValue;
	
	NewTask_TaskTextOut(nTaskIdx, "<enter>");
	NewTask_TaskTextOut(nTaskIdx, "如果任务的奖励选项有银两，则野叟可能给你的数量大概为：<color=yellow>"..nMin.." - "..nMax.." 左右<color>。");
	
	-- 计算经验的上下浮动
	nMainValue = GetTask(ID_LINKTASK_AWARD_EXP);
	nMin = nMainValue * 0.8;
	nMax = nMainValue * 1.2;
		
	NewTask_TaskTextOut(nTaskIdx, "<enter>");
	NewTask_TaskTextOut(nTaskIdx, "如果任务的奖励选项有经验，则野叟可能给你的数量大概为：<color=yellow>"..nMin.." - "..nMax.." 左右<color>。");
	NewTask_TaskTextOut(nTaskIdx, "<enter>");
	NewTask_TaskTextOut(nTaskIdx, "<color=yellow>（如果有煌之章等活动进行时，实际的奖励会更丰厚）<color>");
end