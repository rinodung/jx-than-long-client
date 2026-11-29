-------------------------------------------------------------------------
-- FileName		:	sj_state_enhance.lua t®ng di chuy”n (TËng Kim) 		493	 skills.txt
-- Author		:	jxdocs.com
-- CreateTime	:	2005-04-06 23:17:18
-- Desc			:	jxser/server1/script/skill/battles/sj_state_enhance.lua
-------------------------------------------------------------------------

Include("\\script\\skill\\param2string.lua")

DEFAULT_ENHANCE_TIME = 30*18;	
VALUE_ENHANCE_PER_LEVEL = 100;	

function GetSkillLevelData(levelname, data, level)
		if (levelname == "lifereplenish_v") then
		return GetStatusEnhance_V(level);
	end
	if (levelname == "manareplenish_v") then
		return GetStatusEnhance_V(level);
	end
	strNull = "";
	return strNull
end

function GetStatusEnhance_V(level)
	local enhance_value = VALUE_ENHANCE_PER_LEVEL * level;
	return Param2String(enhance_value, DEFAULT_ENHANCE_TIME, 0);
end