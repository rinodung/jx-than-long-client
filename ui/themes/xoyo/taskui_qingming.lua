
-- ====================== 文件信息 ======================

-- 剑侠情缘online 大陆清明节活动客户端任务面版处理文件
-- Edited by peres
-- 2006/03/28 PM 14:50

-- 烟花。那一夜的烟花。
-- 她记得他在大雨的人群中，站在她的背后拥抱住她。
-- 他温暖的皮肤，他熟悉的味道。烟花照亮她的眼睛。
-- 一切无可挽回……

-- ======================================================

-- 清明节活动头文件
-- Include("\\script\\event\\qingming_2006\\head.lua");

ARY_GRAVESTONE = {
	
	{11,  2944, 5177, "孤独刀",     "成都南门外不远的地方"},
	{11,  3358, 5115, "南宫小雨",   "成都东门外第一个路口左拐处"},
	{1,   1543, 2769, "南宫飞仙",   "凤翔北边码头附近"},
	{1,   1868, 3258, "孤独长枪",   "凤翔东边去秦岭的路上"},
	{37,  1397, 2883, "诸葛红花",   "离汴京西门最近的破庙旁"},
	{162, 1364, 3309, "南宫下雨",   "大理南面的小池塘边"},
	{78,  1821, 3283, "西方求败",   "襄阳东边的墓群中"},			
	{78,  1320, 3445, "笑笑生",     "襄阳南边的码头附近"},	
	{176, 1647, 2644, "衣白鹤",     "出了临安北门的不远处"},	
	{80,  1571, 2934, "欣欣子",     "扬州西面，去蜀冈山的路上"},
					
}

ID_GSDATA_START = 1606;  -- 记录墓碑数据的开始变量：1606、1607、1608

ID_GSINDEX = 1609;       -- 记录玩家应该拜祭的墓碑索引
ID_GSDATE  = 1610;       -- 记录玩家拜祭墓碑的日期

GS_ISAWARD = 100;        -- 如果某 BYTE 值为 100，则表示已经发过奖了
GS_TOTALNUM = 10;        -- 墓碑的总数
GS_MAXTIME = 6;          -- 每天最多祭拜的次数


-- 输出清明节活动的信息
function QingMingEventInfo()
	
	local szTitle = "<color=Orange>清明时节又到了，一直以来有不少英雄侠客为了武林盟的昌盛而付出了自己的生命，武林盟主希望大家能去他们的墓前祭拜一下，对于诚信祭拜的人盟主自然会给与奖励。至于祭拜用的花可以在明月镇里收集到。和各大城市的武林盟传人对话就可以得到更多的信息。<color><enter><enter>";
	local szMain = "";
	
	local nNowTask = GetTask(ID_GSINDEX);
	local nNowState = 0;

	local aryEmpty = {}; -- 剩余多少空墓碑数组
	local nEmpty, nRemain = 0, 0;  -- 剩余空墓碑数量
	
		if nNowTask~=0 then
			
			nNowState = getStateForIndex(nNowTask);
			
			aryEmpty = checkGraveStoneState();  -- 检查是否还有空余的墓碑点
			nEmpty = getn(aryEmpty);
			
			nRemain = GS_MAXTIME - (GS_TOTALNUM - nEmpty);
			
			if nNowState==0 then
				
				szMain = szTitle.."武林盟传人让你去拜祭的墓碑地址是位于<color=yellow>"..
								  ARY_GRAVESTONE[nNowTask][5].."<color>的<color=yellow>"..
								  ARY_GRAVESTONE[nNowTask][4].."之墓<color>，为了表示你的诚意，还是找些时间去明月镇采些鲜花去祭拜吧！";
								  
			elseif nNowState>0 and nNowState<100 then
				
				szMain = szTitle.."你已经祭拜了位于"..
								  ARY_GRAVESTONE[nNowTask][5].."的"..
								  ARY_GRAVESTONE[nNowTask][4].."之墓，<color=yellow>回到武林盟传人那里<color>可以领取一份小礼物哦！";
								  
			elseif nNowState==100 then
				
				szMain = szTitle.."<color=yellow>你已经从武林盟传人处领取了一份礼物<color>，如果有诚意的话，可以再试试去祭拜别的英雄墓碑哦！";
				
			end;
			
			szMain = szMain.."<enter><enter>由于时辰原因，你今天还可以祭拜 <color=yellow>"..nRemain.."<color> 个墓碑。";
			
		else
			
			szMain = szTitle.."你还没有向武林盟传人请教祭拜的方法哦！他会提示你具体的墓碑位置的。";
			
		end;
		
		return szMain;

end;


-- 得到任意一个墓碑当前的状况
function getStateForIndex(nIndex)
	local nTaskID, nBytePos = getTaskValuePos(nIndex, ID_GSDATA_START, 4);
		return GetByte(GetTask(nTaskID), nBytePos);
end;

-- 功能函数，如果遇到需要将一个变量拆分成多个存储空间的
-- 则可以用此函数计算出某个数据所应在的变量空间
function getTaskValuePos(nIndex, nStart, nNum)
	if nIndex<=nNum then
		return nStart, nIndex;
	end;
	
	if mod(nIndex, nNum)==0 then
		return nStart + nIndex / nNum - 1, 4;
	else
		return nStart + floor(nIndex/nNum), mod(nIndex, nNum);
	end;
end;


-- 得到所有墓碑状态的数组
function getGraveStoneData()
	
	local aryData = {};
	local nTaskID, nBytePos = 0, 0;
	local nByteData = 0;
	local i=0;

		for i=1, 10 do
			nTaskID, nBytePos = getTaskValuePos(i, ID_GSDATA_START, 4);
			nByteData = GetByte(GetTask(nTaskID), nBytePos);
			tinsert(aryData, nByteData);
		end;
		
		return aryData;
end;

-- 检查玩家是否还能拜墓，如果没满，则返回一个数组，包含了所有的空位置
function checkGraveStoneState()
	
	local aryData = getGraveStoneData();
	local aryEmpty = {};
	local nPoint = 0;
	
	for i=1, getn(aryData) do
		if aryData[i]==0 then 
			tinsert(aryEmpty, i);
			nPoint = nPoint + 1;
		end;
	end;
	
	return aryEmpty;
	
end;

function showqingmingeventdesc(nTaskIdx)
	local szMain = QingMingEventInfo();
	NewTask_TaskTextOut(nTaskIdx, szMain);
end;