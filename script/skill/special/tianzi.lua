-------------------------------------------------------------------------
-- FileName		:	tianzi.lua
-- Author		:	jxdocs.com
-- CreateTime	:	2005-04-06 23:17:18
-- Desc			:	jxser/server1/script/skill/special/tianzi.lua
-------------------------------------------------------------------------
TAB_SKILL = {
	-- Thiªn Tö
	emperor =
	{
		allres_p 	= {5, -1, -1},		-- Kh¸ng tÊt c¶ 5%
		allskill_v  = {1, -1, 0},		-- Céng kü n¨ng vèn cã + 1
	},
	-- Hoµng §Õ
	king =
	{
		allskill_v = {1, -1, 0},		-- Céng kü n¨ng vèn cã + 1
	},
	-- Thõa T­íng
	minister =
	{
		lifemax_p = {3, -1, -1},		-- Sinh lùc tèi ®a +3%
		manamax_p = {3, -1, -1},		-- Néi lùc tèi ®a +%
	},
	--  Nguyªn So¸i
	marshal =
	{
		physicsres_p = {20, -1, -1},	-- Phßng thñ vËt lý 20%
		allskill_v	 = {1, -1, 0},		-- Céng kü n¨ng vèn cã + 1
	},
	-- Tiªn PhongÙ
	pioneer =
	{
		allskill_v	= {1, -1, 0},		-- Céng kü n¨ng vèn cã + 1
	},
}


function GetSkillLevelData(levelname, data, level)
	local skill = TAB_SKILL[data]
	if (not skill) then
		return ""
	end
	local tb = skill[levelname]
	if (not tb) then
		return ""
	end
	return format("%d,%d,%d", tb[1], tb[2], tb[3])
end
