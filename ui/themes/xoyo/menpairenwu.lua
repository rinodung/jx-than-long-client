IncludeLib("FILESYS")

local PreProcMsg = function(szMsg)
	local tb = 
	{
		{"%(", "（"},
		{"%)", "）"},
		{",", "，"}, 
		{"%s+", ""},
	}   
	for i=1, getn(tb) do
		szMsg = gsub(szMsg, tb[i][1], tb[i][2])
	end
	return szMsg 
end

local _pack = function(...)
	return arg
end

local MatchMsg = function(szMsg, szPattern)
	local tb = {}
	
	while (szMsg) do
		local tbRet =  %_pack(strfind(szMsg, szPattern))
		if tbRet[1] then
			szMsg = strsub(szMsg, tbRet[2] + 1, strlen(szMsg))
			tremove(tbRet,1)
			tremove(tbRet,1)
			tinsert(tb,  tbRet)
		else
			szMsg = nil
		end
	end
	return tb
end


local MackPosList = function(szMsg)

	local tbRet = {}
	szMsg = %PreProcMsg(szMsg)
	
	local tbTmp = %MatchMsg(szMsg, "(.-)（(.-)）")
	
	for i=1, getn(tbTmp) do 
		local tbPos = %MatchMsg(tbTmp[i][2], "(%d+)[,/](%d+)[,/](%d+)")
		
		
		
		tinsert(tbRet, {gsub(tbTmp[i][1], "，", ""), tbPos})
	end
	return tbRet
end


local tbFactionNumber2Name = 
{
 [0]="少林",
 [1]="天王",
 [2]="唐门",
 [3]="五毒",
 [4]="峨嵋",
 [5]="翠烟",
 [6]="丐帮",
 [7]="天忍",
 [8]="武当",
 [9]="昆仑",
 [10]="白名",
}

tbFactionTaskDef = 
{
	["少林"]	= {nMapId	= 103,	nTaskId	= 7},
	["天王"]	= {nMapId	= 59,	nTaskId	= 3},
	["唐门"]	= {nMapId	= 25,	nTaskId	= 2},
	["五毒"]	= {nMapId	= 183,	nTaskId	= 10},
	["峨嵋"]	= {nMapId	= 13,	nTaskId	= 1},
	["翠烟"]	= {nMapId	= 154,	nTaskId	= 6},
	["丐帮"]	= {nMapId	= 115,	nTaskId	= 8},
	["天忍"]	= {nMapId	= 45,	nTaskId	= 4},
	["武当"]	= {nMapId	= 81,	nTaskId	= 5},
	["昆仑"]	= {nMapId	= 131,	nTaskId	= 9},
	["白名"]	= {},
}



local nMaxLevel = 50

function LoadFactionFile(szPath)
	if TabFile_Load(szPath, szPath) == 0 then
		WriteLog(format("Load %s is fail", szPath))
		return 0;
	end
	
	local nCount =  TabFile_GetRowCount(szPath)
	
	
	for nRow=2, nCount do
		
		local szFactionName = TabFile_GetCell(szPath, nRow, "门派")
		local nTaskLevel = tonumber(TabFile_GetCell(szPath, nRow, "任务等级"))
		local nTaskStep = tonumber(TabFile_GetCell(szPath, nRow, "步骤"))
		local szTaskName = TabFile_GetCell(szPath, nRow, "任务名字")
		
		local szTaskContent =  TabFile_GetCell(szPath, nRow, "任务要求")
		local szAward = TabFile_GetCell(szPath, nRow, "任务奖励")
		local szPlace = TabFile_GetCell(szPath, nRow, "任务地点")
		tbFactionTaskDef[szFactionName][nTaskLevel] = tbFactionTaskDef[szFactionName][nTaskLevel] or {}
		
		
		tbFactionTaskDef[szFactionName][nTaskLevel].tbStep = tbFactionTaskDef[szFactionName][nTaskLevel].tbStep or {}
		
		tinsert(tbFactionTaskDef[szFactionName][nTaskLevel].tbStep, nTaskStep)
		
		
		tbFactionTaskDef[szFactionName][nTaskLevel][nTaskStep] = 
		{
			szTaskName = szTaskName,
			szNpcName = szNpcName,
			szTaskContent = szTaskContent,
			szAward = szAward,
			tbPlace = %MackPosList(szPlace),
		}
	end
	
end


function menpairenwu(nTaskIdx, nTaskGenre)
	
	
	
	
	
	local nLastFactionNumber = GetLastFactionNumber()
	
	if nLastFactionNumber >= 10 or nLastFactionNumber < 0 then
		NewTask_DetailTextOut(nTaskGenre, "你还没有加入门派。");
		return 
	end
	
	local szFactionName = %tbFactionNumber2Name[nLastFactionNumber]
	
	if not szFactionName then
		--Msg2Player("not szFactionName")
		return
	end
	
	local pTaskDef =  tbFactionTaskDef[szFactionName]
	
	if not pTaskDef  then
		--Msg2Player("not pTaskDef")
		return 
	end
	
	local nTaskValue = GetTask(pTaskDef.nTaskId)
	
	
	local nTaskLevel = floor(nTaskValue /256)
	local nTaskStep = mod(nTaskValue, 256)
	
	if nTaskLevel >= 70 then
		NewTask_DetailTextOut(nTaskGenre, format("恭喜你已经完成了所有%s门派任务。", szFactionName));
		return 
	end
	
	
	if GetLevel() < nTaskLevel and nTaskLevel < %nMaxLevel then
		NewTask_DetailTextOut(nTaskGenre, format("请升级到%s级。", nTaskLevel));
		return 
	end

	local pTask = pTaskDef[nTaskLevel]
	if not pTask then
		--Msg2Player("not pTaskDef "..nTaskLevel)
		return
	end
	
	
	
	local pTaskStep = pTask[nTaskStep]
	
	if not pTaskStep then
		
		for i=getn(pTask.tbStep), 1, -1  do
			local nStep = pTask.tbStep[i]
			if nStep < nTaskStep then
				pTaskStep = pTask[nStep]
				break
			end
		end
	end
	
	if not pTaskStep then
		--Msg2Player("not pTaskStep"..nTaskStep)
	end
	
	local nRow = 0
	NewTask_DetailTextOut(nTaskGenre, format("<color=green>任务名称<color>：%s", pTaskStep.szTaskName));
	nRow = nRow + 1
	NewTask_DetailTextOut(nTaskGenre, format("<color=green>任务要求<color>：<enter>    %s", pTaskStep.szTaskContent));		
	nRow = nRow + 1
	NewTask_DetailTextOut(nTaskGenre, "<color=green>任务地点：");
	nRow = nRow + 1
	local mapfile = "\\settings\\maplist.ini"
	if (IniFile_Load(mapfile, mapfile) == 0) then 
		print("Load IniFile Error!"..mapfile)
		return
	end
	
	
	
	
	for i=1, getn(pTaskStep.tbPlace) do
		local szName = pTaskStep.tbPlace[i][1]
		local tbPosList = pTaskStep.tbPlace[i][2]
		for j=1, getn(tbPosList) do
			local pPos = tbPosList[j]
		
			local szMapName = IniFile_GetData(mapfile, "List", pPos[1].."_name")	
			
			
			NewTask_DetailTextOut(nTaskGenre, format("%s<color=gold>%s %s(%d, %d)<color>",  AEXP_TASKDESCCOMPLETE, szName, szMapName, pPos[2], pPos[3]));	
			NewTask_AddNpcFindPath(nTaskGenre, nRow, pPos[1], pPos[2] * 8, pPos[3] * 16)
			nRow = nRow + 1
		end		
	end	
	NewTask_DetailTextOut(nTaskGenre, format("<color=green>任务奖励<color>：<enter>    %s", pTaskStep.szAward));
	
	
	
	
end

LoadFactionFile("\\settings\\task\\faction_task_def.txt")