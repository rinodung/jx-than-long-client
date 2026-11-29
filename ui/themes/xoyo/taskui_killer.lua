IncludeLib("FILESYS")


KILLER = "\\settings\\task\\tollgate\\killer\\killer.txt"


function showkillertaskdesc(nTaskIdx, nTaskGenre)
	local Uworld1082  = GetTask(1082)
	local killernews = {"武林风波再起，昔日的160个金牌杀手在退隐多年后，因传说中的杀手令和杀手锏又重出江湖。而你要得到杀手令和杀手锏，就要成为杀手中的杀手。七大城市的昔日狠角色<color=yellow>聂弑尘<color>正在招募新一代的杀手。<enter>",
						"成都（401，310）<enter>",
						"凤翔（188，199）<enter>",
						"汴京（205，190）<enter>",
						"临安（171，188）<enter>",
						"大理（196，201）<enter>",
						"襄阳（189，200）<enter>",
						"扬州（212，185）<enter>",
						}
	if (TabFile_Load(KILLER, KILLER) == 0) then
		print("Load TabFile Error!"..KILLER)
		return
	end
	if( Uworld1082 == 0 ) then
		NewTask_TaskTextOut(nTaskGenre, killernews[1]..killernews[2]..killernews[3]..killernews[4]..killernews[5]..killernews[6]..killernews[7]..killernews[8])
	end
	if( Uworld1082 > 0 ) then
		NewTask_TaskTextOut(nTaskGenre, TabFile_GetCell(KILLER,Uworld1082+1,"BossName")..TabFile_GetCell(KILLER,Uworld1082+1,"BossInfo"))
	end
end