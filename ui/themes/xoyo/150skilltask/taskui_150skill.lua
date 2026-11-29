IncludeLib("FILESYS")
Include("\\script\\lib\\string.lua")
Include("\\UI\\npcpos.lua")

tb150skillTask = {
	nTaskId_CurStep = 2885,
	tbTaskList = {},
}

function AddTaskInfo(g_Task, tbTask)
	if tbTask ~= nil then
		g_Task.tbTaskList[tbTask.nFact] = tbTask
	end
end

--翠烟任务线
tbTaskCuiYan = {
	szName = "翠烟",
	nFact = 5,
	nFinishStep = 6,
	tbStep = {},
}

tbTaskCuiYan.tbStep[0] = {
	szName = "150级技能任务",
	szInfo = "等级达到150级别，并且习得门派90级、120级技能即可领取150技能任务",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["若兰"] = tbNpcPosSet.RuoLan},
}

tbTaskCuiYan.tbStep[1] = {
	szName = "150级技能任务",
	szInfo = "代若兰师姐询问周云泉",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["周云泉"] = tbNpcPosSet.ZhouYunQuan},
}

tbTaskCuiYan.tbStep[2] = {
	szName = "150级技能任务",
	szInfo = "下山找周云泉为若兰姐出气",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["强人"] = tbNpcPosSet.QiangRen},
}

tbTaskCuiYan.tbStep[3] = {
	szName = "150级技能任务",
	szInfo = "周云泉竟然骗我，回武当看他还有什么话好说",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["周云泉"] = tbNpcPosSet.ZhouYunQuan},
}

tbTaskCuiYan.tbStep[4] = {
	szName = "150级技能任务",
	szInfo = "代周云泉前往襄阳，将包裹交给刘恒",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["刘恒"] = tbNpcPosSet.LiuHeng},
}

tbTaskCuiYan.tbStep[5] = {
	szName = "150级技能任务",
	szInfo = "回复若兰师姐所见所闻",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["若兰"] = tbNpcPosSet.RuoLan},
}

AddTaskInfo(tb150skillTask, tbTaskCuiYan)

--唐门任务线
tbTaskTangMen = {
	szName = "唐门",
	nFact = 2,
	nFinishStep = 7,
	tbStep = {},
}

tbTaskTangMen.tbStep[0] = {
	szName = "150级技能任务",
	szInfo = "等级达到150级别，并且习得门派90级、120级技能即可领取150技能任务",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["唐不染"] = tbNpcPosSet.DialogFightTangBuRan},
}

tbTaskTangMen.tbStep[1] = {
	szName = "150级技能任务",
	szInfo = "前往扬州寻找余空空",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["余空空"] = tbNpcPosSet.YuKongKong},
}

tbTaskTangMen.tbStep[2] = {
	szName = "150级技能任务",
	szInfo = "前去羊角洞寻找羊脂白玉",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["山贼头目"] = tbNpcPosSet.ShanZeiTouMu},
}

tbTaskTangMen.tbStep[3] = {
	szName = "150级技能任务",
	szInfo = "将羊脂白玉交给余空空",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["余空空"] = tbNpcPosSet.YuKongKong},
}

tbTaskTangMen.tbStep[4] = {
	szName = "150级技能任务",
	szInfo = "将图谱交还唐不染",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["唐不染"] = tbNpcPosSet.DialogFightTangBuRan},
}

tbTaskTangMen.tbStep[5] = {
	szName = "150级技能任务",
	szInfo = "去唐门外看看唐不染搞什么名堂",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["唐不染"] = tbNpcPosSet.FightTangBuRan},
}

tbTaskTangMen.tbStep[6] = {
	szName = "150级技能任务",
	szInfo = "唐不染竟然偷袭我，回去找他问个究竟",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["唐不染"] = tbNpcPosSet.DialogFightTangBuRan},
}

AddTaskInfo(tb150skillTask, tbTaskTangMen)

--峨嵋任务线
tbTaskEMei = {
	szName = "峨嵋",
	nFact = 4,
	nFinishStep = 7,
	tbStep = {},
}

tbTaskEMei.tbStep[0] = {
	szName = "150级技能任务",
	szInfo = "等级达到150级别，并且习得门派90级、120级技能即可领取150技能任务",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["妙如"] = tbNpcPosSet.MiaoRu},
}

tbTaskEMei.tbStep[1] = {
	szName = "150级技能任务",
	szInfo = "前往山门击败耶律辟离",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["耶律辟离"] = tbNpcPosSet.YelvPiLi},
}

tbTaskEMei.tbStep[2] = {
	szName = "150级技能任务",
	szInfo = "回复妙如",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["妙如"] = tbNpcPosSet.MiaoRu},
}

tbTaskEMei.tbStep[3] = {
	szName = "150级技能任务",
	szInfo = "前往穆云慈处请她为你疗伤",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["穆云慈"] = tbNpcPosSet.MuYunCi},
}

tbTaskEMei.tbStep[4] = {
	szName = "150级技能任务",
	szInfo = "前往响水洞替仙子寻找沾雪冰莲",
	szReminder = "左键点击下面寻路提示就可以自动走到目的地面前。",
	tbAutoFindPath = {["沾雪冰莲 "] = tbNpcPosSet.BingLian},
}

tbTaskEMei.tbStep[5] = {
	szName = "150级技能任务",
	szInfo = "将冰莲交给穆云慈",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["穆云慈"] = tbNpcPosSet.MuYunCi},
}

tbTaskEMei.tbStep[6] = {
	szName = "150级技能任务",
	szInfo = "前往清晓师太处评理",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["清晓师太"] = tbNpcPosSet.XiaoQingShiTai},
}


AddTaskInfo(tb150skillTask, tbTaskEMei)

--五毒任务线
tbTaskWudu = {
	szName = "五毒",
	nFact = 3,
	nFinishStep = 5,
	tbStep = {},
}

tbTaskWudu.tbStep[0] = {
	szName = "150级技能任务",
	szInfo = "等级达到150级别，并且习得门派90级、120级技能即可领取150技能任务",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["云不邪"] = tbNpcPosSet.YunBuXie},
}

tbTaskWudu.tbStep[1] = {
	szName = "150级技能任务",
	szInfo = "将计就计找白莹莹就说云不邪要传她降头蛊",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["白莹莹"] = tbNpcPosSet.BaiYingYing},
}

tbTaskWudu.tbStep[2] = {
	szName = "150级技能任务",
	szInfo = "依白莹莹说的找木无言谈谈",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["木无言"] = tbNpcPosSet.MuWuYan},
}

tbTaskWudu.tbStep[3] = {
	szName = "150级技能任务",
	szInfo = "将手筋交给云不邪，看他有什么说的",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["云不邪"] = tbNpcPosSet.YunBuXie},
}

tbTaskWudu.tbStep[4] = {
	szName = "150级技能任务",
	szInfo = "回去找白莹莹，把这件事全推在她身上",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["白莹莹"] = tbNpcPosSet.BaiYingYing},
}

AddTaskInfo(tb150skillTask, tbTaskWudu)

--丐帮任务线
tbTaskGaiBang = {
	szName = "丐帮",
	nFact = 6,
	nFinishStep = 9,
	tbStep = {},
}

tbTaskGaiBang.tbStep[0] = {
	szName = "150级技能任务",
	szInfo = "等级达到150级别，并且习得门派90级、120级技能即可领取150技能任务",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["何人我"] = tbNpcPosSet.HeRenWo},
}

tbTaskGaiBang.tbStep[1] = {
	szName = "150级技能任务",
	szInfo = "找魏了翁询问丐帮大会情形",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["魏了翁"] = tbNpcPosSet.WeiLiaoWeng},
}

tbTaskGaiBang.tbStep[2] = {
	szName = "150级技能任务",
	szInfo = "前往孟星处找他比试",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["孟星"] = tbNpcPosSet.FightMengXing},
}

tbTaskGaiBang.tbStep[3] = {
	szName = "150级技能任务",
	szInfo = "回复魏了翁比试结果",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["魏了翁"] = tbNpcPosSet.WeiLiaoWeng},
}

tbTaskGaiBang.tbStep[4] = {
	szName = "150级技能任务",
	szInfo = "前往孟沧浪处破解打狗阵法",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["孟沧浪"] = tbNpcPosSet.MengChangLang},
}

tbTaskGaiBang.tbStep[5] = {
	szName = "150级技能任务",
	szInfo = "回复魏了翁比试结果",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["魏了翁"] = tbNpcPosSet.WeiLiaoWeng},
}

tbTaskGaiBang.tbStep[6] = {
	szName = "150级技能任务",
	szInfo = "前往孟星处协助其破阵",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["孟星"] = tbNpcPosSet.DialogMengXing},
}

tbTaskGaiBang.tbStep[7] = {
	szName = "150级技能任务",
	szInfo = "回复魏了翁结果",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["魏了翁"] = tbNpcPosSet.WeiLiaoWeng},
}

tbTaskGaiBang.tbStep[8] = {
	szName = "150级技能任务",
	szInfo = "找何人我定夺比试结果",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["何人我"] = tbNpcPosSet.HeRenWo},
}

AddTaskInfo(tb150skillTask, tbTaskGaiBang)

--天忍任务线
tbTaskTianRen = {
	szName = "天忍",
	nFact = 7,
	nFinishStep = 9,
	tbStep = {},
}

tbTaskTianRen.tbStep[0] = {
	szName = "150级技能任务",
	szInfo = "等级达到150级别，并且习得门派90级、120级技能即可领取150技能任务",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["端木睿"] = tbNpcPosSet.DuanMuRui},
}

tbTaskTianRen.tbStep[1] = {
	szName = "150级技能任务",
	szInfo = "前往临安杀死叶行俭",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["叶行俭"] = tbNpcPosSet.YeXingJian},
}

tbTaskTianRen.tbStep[2] = {
	szName = "150级技能任务",
	szInfo = "查看书信",
}

tbTaskTianRen.tbStep[3] = {
	szName = "150级技能任务",
	szInfo = "去武夷山找岳华老人",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["小颜"] = tbNpcPosSet.XiaoYan},
}

tbTaskTianRen.tbStep[4] = {
	szName = "150级技能任务",
	szInfo = "买糖果送给小颜",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["卖油货"] = tbNpcPosSet.MaiYouHuo,
										["叶小玉"] = tbNpcPosSet.YeXiaoYu,
										["苏三娘"] = tbNpcPosSet.SuSanNiang,},
}

tbTaskTianRen.tbStep[5] = {
	szName = "150级技能任务",
	szInfo = "回武夷山找小颜，给她糖果",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["小颜"] = tbNpcPosSet.XiaoYan},
}

tbTaskTianRen.tbStep[6] = {
	szName = "150级技能任务",
	szInfo = "极北的冰雪之地，先去长白山找找看吧",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["岳华老人"] = tbNpcPosSet.YueHuaLaoRen},
}

tbTaskTianRen.tbStep[7] = {
	szName = "150级技能任务",
	szInfo = "书信上说的什么不明白，不如挟持这老头的孙女逼他就范",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["小颜"] = tbNpcPosSet.XiaoYan},
}

tbTaskTianRen.tbStep[8] = {
	szName = "150级技能任务",
	szInfo = "此事只好搁下，将书信交给端木睿",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["端木睿"] = tbNpcPosSet.DuanMuRui},
}

AddTaskInfo(tb150skillTask, tbTaskTianRen)


--少林任务线
tbTaskShaoLin = {
	szName = "少林",
	nFact = 0,
	nFinishStep = 6,
	tbStep = {},
}

tbTaskShaoLin.tbStep[0] = {
	szName = "150级技能任务",
	szInfo = "等级达到150级别，并且习得门派90级、120级技能即可领取150技能任务",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["方丈玄因"] = tbNpcPosSet.XuanYin},
}

tbTaskShaoLin.tbStep[1] = {
	szName = "150级技能任务",
	szInfo = "去山下与女子对话",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["山下女子"] = tbNpcPosSet.NvZi},
}

tbTaskShaoLin.tbStep[2] = {
	szName = "150级技能任务",
	szInfo = "回复方丈",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["方丈玄因"] = tbNpcPosSet.XuanYin},
}

tbTaskShaoLin.tbStep[3] = {
	szName = "150级技能任务",
	szInfo = "去山下与女子对话",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["山下女子"] = tbNpcPosSet.NvZi},
}

tbTaskShaoLin.tbStep[4] = {
	szName = "150级技能任务",
	szInfo = "击败匪人",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["匪人"] = tbNpcPosSet.FeiRen},
}

tbTaskShaoLin.tbStep[5] = {
	szName = "150级技能任务",
	szInfo = "回复方丈",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["方丈玄因"] = tbNpcPosSet.XuanYin},
}

AddTaskInfo(tb150skillTask, tbTaskShaoLin)

--武当任务线
tbTaskWuDang = {
	szName = "武当",
	nFact = 8,
	nFinishStep = 5,
	tbStep = {},
}

tbTaskWuDang.tbStep[0] = {
	szName = "150级技能任务",
	szInfo = "等级达到150级别，并且习得门派90级、120级技能即可领取150技能任务",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["叶继美"] = tbNpcPosSet.YeJiMei},
}

tbTaskWuDang.tbStep[1] = {
	szName = "150级技能任务",
	szInfo = "下山击退强人头领",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["强人头领"] = tbNpcPosSet.QiangRenTouLing},
}

tbTaskWuDang.tbStep[2] = {
	szName = "150级技能任务",
	szInfo = "回复叶继美",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["叶继美"] = tbNpcPosSet.YeJiMei},
}

tbTaskWuDang.tbStep[3] = {
	szName = "150级技能任务",
	szInfo = "前往襄阳找虞允文",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["虞允文"] = tbNpcPosSet.YuYunWen},
}

tbTaskWuDang.tbStep[4] = {
	szName = "150级技能任务",
	szInfo = "回复叶继美",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["叶继美"] = tbNpcPosSet.YeJiMei},
}

AddTaskInfo(tb150skillTask, tbTaskWuDang)

--天王任务线
tbTaskTianWang = {
	szName = "天王",
	nFact = 1,
	nFinishStep = 4,
	tbStep = {},
}

tbTaskTianWang.tbStep[0] = {
	szName = "150级技能任务",
	szInfo = "等级达到150级别，并且习得门派90级、120级技能即可领取150技能任务",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["杨瑛"] = tbNpcPosSet.YangYing},
}

tbTaskTianWang.tbStep[1] = {
	szName = "150级技能任务",
	szInfo = "找到叶行俭",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["叶行俭"] = tbNpcPosSet.LinAnYeXingJian},
}

tbTaskTianWang.tbStep[2] = {
	szName = "150级技能任务",
	szInfo = "击败完颜可喜",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["完颜可喜"] = tbNpcPosSet.WanYanKeXi},
}

tbTaskTianWang.tbStep[3] = {
	szName = "150级技能任务",
	szInfo = "回复杨瑛",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["杨瑛"] = tbNpcPosSet.YangYing},
}

AddTaskInfo(tb150skillTask, tbTaskTianWang)

--昆仑任务线
tbTaskKunLun = {
	szName = "昆仑",
	nFact = 9,
	nFinishStep = 5,
	tbStep = {},
}

tbTaskKunLun.tbStep[0] = {
	szName = "150级技能任务",
	szInfo = "等级达到150级别，并且习得门派90级、120级技能即可领取150技能任务",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["璇玑子"] = tbNpcPosSet.DialogXuanJiZi},
}

tbTaskKunLun.tbStep[1] = {
	szName = "150级技能任务",
	szInfo = "去殿外与掌门切磋印证自己武学",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["璇玑子"] = tbNpcPosSet.FightXuanJiZi},
}

tbTaskKunLun.tbStep[2] = {
	szName = "150级技能任务",
	szInfo = "回正殿找掌门请教",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["璇玑子"] = tbNpcPosSet.DialogXuanJiZi},
}

tbTaskKunLun.tbStep[3] = {
	szName = "150级技能任务",
	szInfo = "寻找叹息老人请教不断之剑",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["叹息老人"] = tbNpcPosSet.TanXiLaoRen},
}

tbTaskKunLun.tbStep[4] = {
	szName = "150级技能任务",
	szInfo = "回复掌门",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["璇玑子"] = tbNpcPosSet.DialogXuanJiZi},
}


AddTaskInfo(tb150skillTask, tbTaskKunLun)

--月歌岛任务线
tbTaskYueGeDao = {
	szName = "月歌岛",
	nFact = 11,
	nFinishStep = 14,
	tbStep = {},
}

tbTaskYueGeDao.tbStep[0] = {
	szName = "150级技能任务",
	szInfo = "持有月歌令前往月歌岛查探一番",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["扬州船夫"] = tbNpcPosSet.YangZhouChuanFu},
}

tbTaskYueGeDao.tbStep[1] = {
	szName = "150级技能任务",
	szInfo = "前往月歌武卫处",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["月歌武卫"] = tbNpcPosSet.YueGeWuWei1},
}

tbTaskYueGeDao.tbStep[2] = {
	szName = "150级技能任务",
	szInfo = "前往月歌岛洗剑池处",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["月歌武卫"] = tbNpcPosSet.YueGeWuWei2},
}

tbTaskYueGeDao.tbStep[3] = {
	szName = "150级技能任务",
	szInfo = "前方就是洗剑池，请上前清洗古剑。到达洗剑池后打开包裹点击古剑即可清洗",
	szReminder = "左键点击下面寻路提示就可以自动走到洗剑池面前。",
	tbAutoFindPath = {["洗剑池"] = tbNpcPosSet.XiJianChi},
}

tbTaskYueGeDao.tbStep[4] = {
	szName = "150级技能任务",
	szInfo = "询问月歌武卫如何清洗古剑",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["月歌武卫"] = tbNpcPosSet.YueGeWuWei2},
}

tbTaskYueGeDao.tbStep[5] = {
	szName = "150级技能任务",
	szInfo = "前往树林中看看有什么用得上的东西",
	szReminder = "左键点击下面寻路提示就可以自动走到树木面前。",
	tbAutoFindPath = {["树木"] = tbNpcPosSet.ShuMu},
}

tbTaskYueGeDao.tbStep[6] = {
	szName = "150级技能任务",
	szInfo = "用这树皮盛水清洗下古剑。到达洗剑池后打开包裹点击容器即可清洗",
	szReminder = "左键点击下面寻路提示就可以自动走到洗剑池面前。",
	tbAutoFindPath = {["洗剑池"] = tbNpcPosSet.XiJianChi},
}

tbTaskYueGeDao.tbStep[7] = {
	szName = "150级技能任务",
	szInfo = "古剑已经清洗干净，回复身边的武卫",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["月歌武卫"] = tbNpcPosSet.YueGeWuWei2},
}

tbTaskYueGeDao.tbStep[8] = {
	szName = "150级技能任务",
	szInfo = "前往葬剑谷",
	szReminder = "左键点击下面寻路提示就可以自动走到石碑面前。",
	tbAutoFindPath = {["石碑"] = tbNpcPosSet.ShiBei},
}

tbTaskYueGeDao.tbStep[9] = {
	szName = "150级技能任务",
	szInfo = "为自己的兵器制作空冢",
	szReminder = "左键点击下面寻路提示就可以自动走到石碑面前。",
	tbAutoFindPath = {["可制作剑冢的石碑"] = tbNpcPosSet.ShiBeiEx},
}

tbTaskYueGeDao.tbStep[10] = {
	szName = "150级技能任务",
	szInfo = "继续上山查探",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["月歌剑侍"] = tbNpcPosSet.YueGeJianShi},
}

tbTaskYueGeDao.tbStep[11] = {
	szName = "150级技能任务",
	szInfo = "前往论剑锋找寻岛主",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["月歌岛主"] = tbNpcPosSet.YueGeDaoZhu},
}

tbTaskYueGeDao.tbStep[12] = {
	szName = "150级技能任务",
	szInfo = "准备好后可向岛主挑战",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["月歌岛主"] = tbNpcPosSet.YueGeDaoZhu},
}

tbTaskYueGeDao.tbStep[13] = {
	szName = "150级技能任务",
	szInfo = "与岛主对话，任凭其处置",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["月歌岛主"] = tbNpcPosSet.YueGeDaoZhu},
}


AddTaskInfo(tb150skillTask, tbTaskYueGeDao)

tbFactSkill = {
	[0] = {[90] = {318, 319, 321}, [120] = {709},},
	[1] = {[90] = {322, 325, 323}, [120] = {708},},
	[2] = {[90] = {339, 302, 342, 351,}, [120] = {710},},
	[3] = {[90] = {353, 355, 390}, [120] = {711},},
	[4] = {[90] = {380, 328, 332}, [120] = {712},},
	[5] = {[90] = {336, 337}, [120] = {713},},
	[6] = {[90] = {357, 359}, [120] = {714},},
	[7] = {[90] = {361, 362, 391}, [120] = {715},},
	[8] = {[90] = {365, 368}, [120] = {716},},
	[9] = {[90] = {372, 375, 394}, [120] = {717},},
}

function checkcondition()
	if GetLevel() < 150 then
		return
	end
	local nFact = GetLastFactionNumber()
	if nFact == nil then
		return
	end
	local tbFact = tbFactSkill[nFact]
	if tbFact == nil then
		return
	end
	local nFlag = 0
	for i = 1, getn(tbFact[90]) do
		if HaveMagic(tbFact[90][i]) >= 0 then
			nFlag = 1
			break
		end
	end
	if nFlag == 0 then
		return
	end
	if HaveMagic(tbFact[120][1]) < 0 then
		return
	end
	return 1
end

function show_150skill_taskinfo(nTaskIdx, nTaskGenre)

	local nTaskCurStep = GetTask(tb150skillTask.nTaskId_CurStep)
	if floor(nTaskCurStep/100) >= 14 then
		local szFinishMsg = "<color=gold>恭喜侠士已经完成了150技能任务，祝您名震江湖！\n<color>"
		szFinishMsg = format("%s150级技能的修炼方式如下：\n",szFinishMsg)
		szFinishMsg = format("%s前往<color=green>“桃花源”<color>（巴陵县→武陵山→伏流洞→桃花源），寻找<color=green>“无名僧”<color>送您前往<color=green>“无名秘境”<color>提升对150级技能的修炼度。\n",szFinishMsg)
		szFinishMsg = format("%s注：还可通过购买奇珍阁的道具<color=green>“速效150级技能白驹丸”<color>来提升150级技能的修炼度。",szFinishMsg)
		NewTask_DetailTextOut(nTaskGenre, szFinishMsg)
		NewTask_SetFinishedTask(nTaskGenre, nTaskIdx)	
		return
	end
	
	if checkcondition() ~= 1 then
		NewTask_DetailTextOut(nTaskGenre, "<enter><color=orange>您必须达到150级而且学会90级和120级技能才能接到150级技能任务。<color><enter>")
		return
	end


	local nFact = GetLastFactionNumber()
	local nMsgIndex = 0
	if tb150skillTask.tbTaskList[nFact] == nil then
		NewTask_DetailTextOut(nTaskGenre, format("系统错误，请联系游戏客服！"))
		return
	end
	
	if tb150skillTask.tbTaskList[nFact].tbStep == nil then
		NewTask_DetailTextOut(nTaskGenre, "系统错误，请联系游戏客服！")
		return
	end
	
	local nFinishStep = tb150skillTask.tbTaskList[nFact].nFinishStep
	if nFinishStep <= nTaskCurStep then
		nFact = 11
		nTaskCurStep = floor(nTaskCurStep/100)
		nFinishStep = tb150skillTask.tbTaskList[nFact].nFinishStep
		if nFinishStep <= nTaskCurStep then
			NewTask_DetailTextOut(nTaskGenre, "<color=gold>恭喜侠士已经完成了150技能任务，祝您名震江湖！<color>")
			NewTask_SetFinishedTask(nTaskGenre, nTaskIdx)	
			return
		end
	end
	
	local tbStepInfo = tb150skillTask.tbTaskList[nFact].tbStep[nTaskCurStep]
	if tbStepInfo == nil then
		NewTask_DetailTextOut(nTaskGenre, format("系统错误，请联系游戏客服！"))
		return
	end
	
	if tbStepInfo.szName ~= nil then
		NewTask_DetailTextOut(nTaskGenre, format("<color=green>任务名称<color>: %s", tbStepInfo.szName))
		nMsgIndex = nMsgIndex + 1
	end 
	
	if tbStepInfo.szInfo ~= nil then
		NewTask_DetailTextOut(nTaskGenre, format("<color=green>当前步骤<color>: %s", tbStepInfo.szInfo))
		nMsgIndex = nMsgIndex + 1
	end
	
	if tbStepInfo.szAward ~= nil then
		NewTask_DetailTextOut(nTaskGenre, format("<color=green>任务奖励<color>: %s", tbStepInfo.szAward))
		nMsgIndex = nMsgIndex + 1
	end	
	
	if tbStepInfo.szReminder ~= nil then
		NewTask_DetailTextOut(nTaskGenre, format("<color=green>任务提示<color>: %s", tbStepInfo.szReminder))
		nMsgIndex = nMsgIndex + 1
	end	
	
	if tbStepInfo.tbAutoFindPath ~= nil then
		NewTask_DetailTextOut(nTaskGenre, "<enter>")
		nMsgIndex = nMsgIndex + 1
		
		local w, x, y = GetWorldPos()
		for szNpcName, tbNpcPos in tbStepInfo.tbAutoFindPath do
			local bMapIndex = -1
			for i =1, getn(tbNpcPos.tbPosSet) do
				if w == tbNpcPos.tbPosSet[i][1] then
					bMapIndex = i
				end
			end
			local szMsg = ""
			if bMapIndex >= 0 then
				NewTask_AddNpcFindPath(nTaskGenre, nMsgIndex, tbNpcPos.tbPosSet[bMapIndex][1], tbNpcPos.tbPosSet[bMapIndex][2], tbNpcPos.tbPosSet[bMapIndex][3])
				szMsg = format("%s <color=green>带我去找 <color><color=gold>%s<color>", AEXP_TASKDESCCOMPLETE, szNpcName)
				szMsg = format("%s <color><color=gold>(%d,%d)<color>", szMsg, tbNpcPos.tbPosSet[bMapIndex][2]/8, tbNpcPos.tbPosSet[bMapIndex][3]/16)
			else
				szMsg = format("%s <color=red>请先到%s再进行寻路<color>", AEXP_TASKDESCCOMPLETE, tbNpcPos.szMapName)
			end
			NewTask_DetailTextOut(nTaskGenre, szMsg)
			nMsgIndex = nMsgIndex + 1
		end	
	end
	
end