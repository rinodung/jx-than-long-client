IncludeLib("FILESYS");
Include("\\script\\lib\\string.lua");
Include("\\script\\ui\\task\\taskguide_head.lua")

TB_SKILLTASK_DES = {}
function LOAD_SKILLTASK_DES()
	local bp = TabFile_Load("\\settings\\task\\120skill\\newskilldesc.txt", "NewSkillTask");
	if (bp ~= 1) then
		return
	end
	local nRowCount = TabFile_GetRowCount("NewSkillTask");
	for i = 2, nRowCount do
		local nValue = tonumber(TabFile_GetCell("NewSkillTask", i, "VALUE"));
		TB_SKILLTASK_DES[nValue] = {};
		TB_SKILLTASK_DES[nValue].szdesc1 = TabFile_GetCell("NewSkillTask", i, "DESC1");
		local szFact = tonumber(TabFile_GetCell("NewSkillTask", i, "FACT1"));
		if (szFact ~= nil) then
			TB_SKILLTASK_DES[nValue].nfact = szFact;
			TB_SKILLTASK_DES[nValue].szdesc2 = TabFile_GetCell("NewSkillTask", i, "DESC2");
		end;
	end;
	--TabFile_UnLoad("NewSkillTask");
end
LOAD_SKILLTASK_DES();

TSKID_SKILLTASK = 2450;
AEXP_SKILL_COMPLETE = 19;

function show_120skill_taskinfo(nTaskIdx)

	local nMyTaskValue = GetTask(TSKID_SKILLTASK);
	NewTask_DetailTextOut(nTaskIdx, "汴京一夜");
	NewTask_DetailTextOut(nTaskIdx, "数日之前，武林盟主独孤剑突然以安定武林、调解十大门派纷争为由，宣布盟内事务交由座下弟子打理，自己则闭关潜修, 以求早日寻找到调和纷乱局势之策。此一不同寻常的举动引来纷纷猜疑，各色传闻不胫而走。而曾与独孤大侠有过不少交往的你压抑不住内心的好奇与责任，决意亲赴衡山大厅打探一番……<enter><enter>");
	
	if (nMyTaskValue == 0 or nMyTaskValue == 1) then
		return
	end;

	for nval, tbdesc in TB_SKILLTASK_DES do
		local nMyFactN = GetLastFactionNumber();
		if (not TB_SKILLTASK_DES[nval].nfact or (TB_SKILLTASK_DES[nval].nfact and nMyFactN == TB_SKILLTASK_DES[nval].nfact)) then
			szStr = TB_SKILLTASK_DES[nval].szdesc1;
		elseif (TB_SKILLTASK_DES[nval].nfact and nMyFactN ~= TB_SKILLTASK_DES[nval].nfact) then
			szStr = TB_SKILLTASK_DES[nval].szdesc2;
		end;
		local szTemp = getHierarchTitle(nMyFactN);
		if (szTemp ~= "掌门") then
			szStr = replace(szStr,"掌门", szTemp);
		end;
		if (nMyTaskValue == nval and nMyTaskValue ~= AEXP_SKILL_COMPLETE) then
			NewTask_TaskTextOut(nTaskIdx, (AEXP_TASKDESCWORKING..szStr));
			break
		else
			NewTask_TaskTextOut(nTaskIdx, (AEXP_TASKDESCCOMPLETE..szStr));
		end;
	end;
end

function getHierarchTitle(nfact)
	local tTitle = {
						[0] = "方丈",
						[1] = "帮主",
						[2] = "掌门",
						[3] = "教主",
						[4] = "掌门",
						[5] = "掌门",
						[6] = "帮主",
						[7] = "教主",
						[8] = "掌门",
						[9] = "掌门",
	};
	if (not tTitle[nfact]) then
		return "掌门";
	end;
	return tTitle[nfact];
end