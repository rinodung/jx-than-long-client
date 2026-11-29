-------------------------------------------------------------------------
-- FileName		:	sj_state_enhance.lua t®ng di chuy”n (TËng Kim) 		493	 skills.txt
-- Author		:	jxdocs.com
-- CreateTime	:	2005-04-06 23:17:18
-- Desc			:	jxser/server1/script/skill/battles/sj_state_enhance.lua
-------------------------------------------------------------------------
Include("\\script\\skill\\param2string.lua");

DEFAULT_ENHANCE_TIME = 3* 60 * 18;	
VALUE_ENHANCE_PER_LEVEL = 10;		
PERCENT_ENHANCE_PER_LEVEL = 10;		

function GetSkillLevelData(levelname, data, level)
	if (levelname == "fastwalkrun_p") then
	 		return GetStatusEnhance_P(level);
	end
	if (levelname == "adddefense_v") then
	 		return GetStatusEnhance_V(level);
	end
	if (levelname == "attackratingenhance_v") then
	 		return GetStatusEnhance_V(level);
	end
	if (levelname == "attackspeed_v") then
	 		return GetStatusEnhance_V(level);
	end
	if (levelname == "castspeed_v") then
	 		return GetStatusEnhance_V(level);
	end	
	strNull = "";
	return strNull
end


function GetStatusEnhance_P(level)
	local enhance_percent = PERCENT_ENHANCE_PER_LEVEL * level;
	return Param2String(enhance_percent, DEFAULT_ENHANCE_TIME, 0);
end


function GetStatusEnhance_V(level)
	local enhance_value = VALUE_ENHANCE_PER_LEVEL * level;
	return Param2String(enhance_value, DEFAULT_ENHANCE_TIME, 0);
end