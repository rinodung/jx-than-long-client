
-- ====================== 文件信息 ======================

-- 剑侠情缘online 安邦装备升级任务面版显示文件
-- Edited by peres
-- 2006/05/15 PM 12:13

-- 烟花。那一夜的烟花。
-- 她记得他在大雨的人群中，站在她的背后拥抱住她。
-- 他温暖的皮肤，他熟悉的味道。烟花照亮她的眼睛。
-- 一切无可挽回……

-- ======================================================

-- 任务系统库支持
IncludeLib("TASKSYS");

-- 读入任务系统的头文件
Include("\\script\\task\\system\\task_main.lua");

Include("\\script\\task\\equipex\\head.lua");

ARY_MASTER_TASK_ID = {
	602,
	603,
	604,
	605,
	606,
	607,
	608,
	609,
	610,
	611,
	612,
	613,
	614,
	615,
	616,
	617,
}

ARY_NEXT_TASK_ID = {
	618,
	619,
	620,
	621,
	622,
	623,
	624,
	625,
	626,
	627,
	628,
	629	
}

function show_equipex_taskinfo(nTaskIdx)
	-- 如果正在做主线任务，则显示主线，反之显示后续任务
	if check_show_condition()==0 then
		NewTask_TaskTextOut(nTaskIdx, show_equipex_master_info());
	else
		NewTask_TaskTextOut(nTaskIdx, show_equipex_next_info());
	end;
end;


function show_equipex_master_info()

--	local nRow, nCol = TaskTalkMatrix(taskName);
	local szTaskTitle = "";
	local szTaskInfo = "";
	
	local taskName = "";
	local nStatus = 0;
	
	for i=1, getn(ARY_MASTER_TASK_ID) do
		nStatus = GetTaskStatus(TaskName(ARY_MASTER_TASK_ID[i]));
		if nStatus==1 then
			taskName = TaskName(ARY_MASTER_TASK_ID[i]);
			break;
		end;
	end;
	
	if nStatus==0 then return ""; end;
	
	szTaskTitle = GetTaskText(taskName);
	
	if GetTaskStatus(TaskName(602))==1 then
		szTaskInfo = SetTaskPlaneColor(TaskTalk(taskName, 1, 1));
		szTaskTitle = szTaskTitle.."<enter><enter>之前明月老人与你的对话：<enter><enter>"
	else
		szTaskInfo = SetTaskPlaneColor(TaskTalk(taskName, 1, 2));
		szTaskTitle = szTaskTitle.."<enter><enter>之前神秘铁匠与你的对话：<enter><enter>"
	end;
	
	return "<color=Orange>"..szTaskTitle.."<color>"..szTaskInfo;
	
end;


function show_equipex_next_info()
	
--	local nRow, nCol = TaskTalkMatrix(taskName);
	local szTaskTitle = "";
	local szTaskInfo = "";
	
	local taskName = "";
	local nStatus = 0;
	
	for i=1, getn(ARY_NEXT_TASK_ID) do
		nStatus = GetTaskStatus(TaskName(ARY_NEXT_TASK_ID[i]));
		if nStatus==1 then
			taskName = TaskName(ARY_NEXT_TASK_ID[i]);
			break;
		end;
	end;
	
	if nStatus==0 then return ""; end;
	
	szTaskTitle = GetTaskText(taskName);
	
	szTaskInfo = SetTaskPlaneColor(TaskTalk(taskName, 1, 2));
	szTaskTitle = szTaskTitle.."<enter><enter>之前神秘铁匠与你的对话：<enter><enter>"
	
	return "<color=Orange>"..szTaskTitle.."<color>"..szTaskInfo;	
	
end;


function check_show_condition()
	local taskName = "";
	local nStatus = 0;
	
	for i=1, getn(ARY_NEXT_TASK_ID) do
		nStatus = GetTaskStatus(TaskName(ARY_NEXT_TASK_ID[i]));
		if nStatus==1 then
			return 1;
		end;
	end;
	
	return 0;
		
end;


-- 用于处理文本内的关键字，如：性别标识、同伴图像连接标识、重点颜色标识等。
function SetTaskPlaneColor(str)

	local strKey = "：";
	local strKeyLeft = "{";    -- "<color=yellow>" 简化标识
	local strKeyRight = "}";   -- "<color>" 简化标识
	local strKeySex = "<sex>"; -- 性别标识
	local strKenPan = "<pan>"; -- 同伴图像连接标识
	local strKenNpc = "<npc>"; -- 对话人物 NPC 的图像和姓名连接标识
	local strKeyDec = "<dec>";
	local strPoint = strfind(str,strKey,1);
	local strName = "";
	local strColorText = str;
	
	local strSexChange = "";
			
	-- 处理重点标识颜色
	strColorText = join(split(strColorText,strKeyLeft), "<color=yellow>");
	strColorText = join(split(strColorText,strKeyRight), "<color>");
	
	-- 处理性别标识
	strColorText = join(split(strColorText,strKeySex), strSexChange);
	
	-- 处理同伴标识
	strColorText = join(split(strColorText,strKenPan), "");
	
	-- 处理 NPC 名字标识
	strColorText = join(split(strColorText,strKenNpc), "");

	-- 处理 DEC 标识
	strColorText = join(split(strColorText,strKeyDec), "");

	str = strColorText;
	return str;
	
end;