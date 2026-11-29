IncludeLib("FILESYS");
Include("\\script\\lib\\string.lua");
Include("\\UI\\npcpos.lua");

-- 新手任务
tbFreshTask = 
{
	nTaskID_CurStep		=	1797,				
	nTaskID_StepState	=	1798,				
	nTaskID_Count		=	1800,	
	nFreshFinish		=   12,
	nAllFinish			=   26,
	tbStep = {},
};

for i = 0, 26 do
	tbFreshTask.tbStep[i] = {};
end

tbFreshTask.tbStep[0][0]=
{
	szName = "与包十八对话",
	szInfo = "四月的江南绿草如茵，熏风和煦。你想起两年前救助过被人追杀身负重伤的剑客，剑客伤势痊愈后，为了报答你的救命之恩，传授给你一些玄门的呼吸吐纳之法、静坐敛虑之术，以及基本的拳脚功夫。临走的时候还告诉你可以来这里寻找一个叫包十八的人。于是这一天，你来了。等待你的会是什么呢......",
	szReminder = "左键点击下面寻路提示就可以自动走到那人面前。",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[1][0]=
{
	szName = "初见包十八",
	szInfo = "拾起大石头（先走到大石头旁边，然后左键点击地上的大石头）",
	szAward = "最高3600经验值",
	szReminder = "鼠标左键点击地上可以进行移动，鼠标左键点击屏幕右上的小地图后会自动走到指定地点，点击F12面板可以看到新手任务的当前步骤。",
	tbAutoFindPath = {["大石头"] = tbNpcPosSet.DaShiTou},
};

tbFreshTask.tbStep[1][1]=
{
	szName = "初见包十八",
	szInfo = "拾起大石头后回去找包十八",
	szAward = "最高3600经验值",
	szReminder = "鼠标左键点击地上可以进行移动，鼠标左键点击屏幕右上的小地图后会自动走到指定地点，点击F12面板可以看到新手任务的当前步骤。",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[2][0]=
{
	szName = "包十八的试炼",
	szInfo = "同包十八对话",
	szAward = "最高28500经验值，神行符，青驹令一个",
	szReminder = "屏幕最下方中间有一排按钮，点击第一个按钮打开人物界面，点击第二个按钮打开背包，左键点击背包里的武器可以把它拖动到人物界面的武器栏里，按左键选中怪物，会自动开始攻击。",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[2][1]=
{
	szName = "包十八的试炼",
	szInfo = "杀死两只白猪",
	szAward = "最高28500经验值，神行符，青驹令一个",
	szReminder = "屏幕最下方中间有一排按钮，点击第一个按钮打开人物界面，点击第二个按钮打开背包，左键点击背包里的武器可以把它拖动到人物界面的武器栏里，按左键选中怪物，会自动开始攻击。",
	tbAutoFindPath = {["白猪"] = tbNpcPosSet.BaiZhu},
};

tbFreshTask.tbStep[2][2]=
{
	szName = "包十八的试炼",
	szInfo = "回去找包十八复命",
	szAward = "最高28500经验值，神行符，青驹令一个",
	szReminder = "屏幕最下方中间有一排按钮，点击第一个按钮打开人物界面，点击第二个按钮打开背包，左键点击背包里的武器可以把它拖动到人物界面的武器栏里，按左键选中怪物，会自动开始攻击。",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[3][0]=
{
	szName = "加入门派",
	szAward = "最高80500经验值，500两银子，青驹令一个",
	szReminder = "剑网总共有10个门派，天王少林属金系、五毒唐门属木系、峨眉翠烟属水系、天忍丐帮属火系、昆仑武当属土系，五行相生相克，奥妙无穷。学习10级门派技能先要完成门派10级任务。",
	szInfo = "在新手村找到门派接引弟子加入门派，根据指引进行技能加点后，再和包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[4][0]=
{
	szName = "修理武器",
	szAward = "最高175500经验值，100两银子，劣白马一匹，青驹令一个",
	szReminder = "所有店铺NPC都可以修理装备，点击“交易”选项再点击界面下方的“修”字按钮就可以修理装备了。修理装备需要花费银两，如果银两不够的话可以到野外打怪获得。按ESC出现游戏相关选项，其中在“游戏选项”中可以对游戏亮度音效和快捷键进行设置，如果快捷键选择默认配置则会使用字母键进行技能操作，如果是配置模式1则会使用F2-F10等键进行操作。学习20级门派技能先要完成门派20级任务。",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[4][1]=
{
	szName = "修理武器",
	szAward = "最高175500经验值，100两银子，劣白马一匹，青驹令一个",
	szReminder = "所有店铺NPC都可以修理装备，点击“交易”选项再点击界面下方的“修”字按钮就可以修理装备了。修理装备需要花费银两，如果银两不够的话可以到野外打怪获得。按ESC出现游戏相关选项，其中在“游戏选项”中可以对游戏亮度音效和快捷键进行设置，如果快捷键选择默认配置则会使用字母键进行技能操作，如果是配置模式1则会使用F2-F10等键进行操作。学习20级门派技能先要完成门派20级任务。",
	szInfo = "找到商店修理武器后和包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["铁匠铺"] = tbNpcPosSet.TieJiangPu},
};

tbFreshTask.tbStep[5][0]=
{
	szName = "疗伤之药",
	szAward = "最高860000经验值，低级辉煌之果一个，青驹令一个，初级药包一个",
	szReminder = "屏幕最下方中间的第4个按钮是技能面板，点击该按钮打开技能面板可以看到你已经学到的技能和你的技能点数，左键点击技能图标给技能加点，加点之后左键点击屏幕右下角的技能快捷栏会出现可以使用的技能，左键点击你想使用的技能就可以把该技能设到左键。学习30级门派技能先要完成门派30级任务。",
	szInfo = "找到药铺购买2个金创药（小）后和包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["药铺"] = tbNpcPosSet.YaoPu},
};

tbFreshTask.tbStep[6][0]=
{
	szName = "初显神通",
	szAward = "最高2080000经验值，青驹令一个，中级药包一个",
	szReminder = "点击屏幕最下方中间的第1个按钮，打开属性装备界面是技能面板，可以看到左下角红色的潜能点数，如果你有尚未加点的潜能点数，可以相应地加到上力量、身法、外功、内功，点击力量、身法、外功、内功后面的小加号就能把潜能点加上。学习40级门派技能先要完成门派40级任务。",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[6][1]=
{
	szName = "初显神通",
	szAward = "最高2080000经验值，青驹令一个，中级药包一个",
	szReminder = "点击屏幕最下方中间的第1个按钮，打开属性装备界面是技能面板，可以看到左下角红色的潜能点数，如果你有尚未加点的潜能点数，可以相应地加到上力量、身法、外功、内功，点击力量、身法、外功、内功后面的小加号就能把潜能点加上。学习40级门派技能先要完成门派40级任务。",
	szInfo = "杀死武陵山（可从巴陵县前往武陵山，推荐使用神行符）的苍鹰1个",
    tbAutoFindPath = {["武陵山入口点"] = tbNpcPosSet.WuLingShan}
--	tbAutoFindPath = {["武陵山入口点"] = tbNpcPosSet.WuLingShan, ["白水洞迷宫入口点"] = tbNpcPosSet.BaiShuiDong},
};

tbFreshTask.tbStep[6][2]=
{
	szName = "初显神通",
	szAward = "最高2080000经验值，青驹令一个，中级药包一个",
	szReminder = "点击屏幕最下方中间的第1个按钮，打开属性装备界面是技能面板，可以看到左下角红色的潜能点数，如果你有尚未加点的潜能点数，可以相应地加到上力量、身法、外功、内功，点击力量、身法、外功、内功后面的小加号就能把潜能点加上。学习40级门派技能先要完成门派40级任务。",
	szInfo = "回去找包十八复命",
	tbAutoFindPath = {["巴陵县入口点"] = tbNpcPosSet.BaLingXian, ["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[7][0]=
{
	szName = "寻回佩剑",
	szAward = "最高4500000经验值，青驹令一个，高级药包一个，修炼锦囊一个",
	szReminder = "屏幕最上方有绿红蓝三条，分别对应体力、生命和内力，使用轻功会消耗体力，体力耗尽则行动速度降低，打坐可以恢复体力。学习50级门派技能先要完成门派50级任务。",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[7][1]=
{
	szName = "寻回佩剑",
	szAward = "最高4500000经验值，青驹令一个，高级药包一个，修炼锦囊一个",
	szReminder = "屏幕最上方有绿红蓝三条，分别对应体力、生命和内力，使用轻功会消耗体力，体力耗尽则行动速度降低，打坐可以恢复体力。学习50级门派技能先要完成门派50级任务。",
	szInfo = "击败燕子洞（可从巴陵县经苗岭到达燕子洞）的强盗首领豹子头，夺回包十八的佩剑",
	tbAutoFindPath = {["豹子头"] = tbNpcPosSet.BaoZhiTou},
};

tbFreshTask.tbStep[7][2]=
{
	szName = "寻回佩剑",
	szAward = "最高4500000经验值，青驹令一个，高级药包一个，修炼锦囊一个",
	szReminder = "屏幕最上方有绿红蓝三条，分别对应体力、生命和内力，使用轻功会消耗体力，体力耗尽则行动速度降低，打坐可以恢复体力。学习50级门派技能先要完成门派50级任务。",
	szInfo = "将包十八的佩剑还给包十八",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[8][0]=
{
	szName = "出师任务",
	szAward = "最高88000000经验值，青驹令一个",
	szReminder = "完成所有门派任务学到前50级门派技能以及完成出师任务后回来找包十八。",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[8][1]=
{
	szName = "出师任务",
	szAward = "最高88000000经验值，青驹令",
	szReminder = "完成所有门派任务学到前50级门派技能以及完成出师任务后回来找包十八。",
	szInfo = "依次完成以下任务后再回来找包十八",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[9][0]=
{
	szName = "加入帮会",
	szAward = "最高471240000经验值，神秘锦囊一个，90级技能书一本，青驹令一个",
	szReminder = "屏幕右下角，技能快捷键的左边是奇珍阁按钮，可以在新手村或者城市点击奇珍阁按钮打开奇珍阁界面购买各种稀世珍品。",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[9][1]=
{
	szName = "加入帮会",
	szAward = "最高471240000经验值，神秘锦囊一个，90级技能书一本，青驹令一个",
	szReminder = "屏幕右上角，小地图的左边是奇珍阁按钮，可以在新手村或者城市点击奇珍阁按钮打开奇珍阁界面购买各种稀世珍品。",
	szInfo = "找门派掌门重新返回师门，再与其对话，第二次出师，并加入一个帮会后回来找包十八;可以到新手村帮会接引人处查看正在招募新人的帮会。（加入帮派不可回师）",
	tbAutoFindPath = {["帮会接引人"] = tbNpcPosSet.TongJieYin, ["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[10][0]=
{
	szName = "学习轻功",
	szAward = "100000经验值",
	szReminder = "将轻功设置为右键技能，在屏幕上右键点击你要使用轻功到达的地点，即可使用轻功。",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa,},
}

tbFreshTask.tbStep[10][1] = 
{
	szName = "学习轻功",
	szAward = "100000经验值",
	szReminder = "将轻功设置为右键技能，在屏幕上右键点击你要使用轻功到达的地点，即可使用轻功。",
	szInfo = "去找新手村外的武师学习轻功后回来找包十八",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["武师"] = tbNpcPosSet.WuShi},
}

tbFreshTask.tbStep[11][0]=
{
	szName = "临别赠语",
	szAward = "一次免费洗点机会",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
};

tbFreshTask.tbStep[12][0] = 
{
	szName = "江湖福利",
	szAward = "未转生奖励:最高3000000经验值，云鹿令1个; 转生后奖励:回天再造锦囊1个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa,},
}

tbFreshTask.tbStep[12][1] = 
{
	szName = "江湖福利",
	szAward = "未转生奖励:最高3000000经验值，云鹿令1个; 转生后奖励:回天再造锦囊1个",
	szReminder = "每天可到礼官处领取2个行侠令；还可到礼官旁的龙儿处领取并完成日常任务获得行侠令；参加宋金、风陵渡、闯关、联赛等活动也可获得",
	szInfo = "设法获得4个行侠令后回来找包十八",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["礼官"] = tbNpcPosSet.LiGuan},
}

tbFreshTask.tbStep[13][0] = 
{
	szName = "混元灵露",
	szAward = "未转生奖励:最高1000000经验值，火之结晶1个; 转生后奖励:火之结晶2个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, },
}

tbFreshTask.tbStep[13][1] = 
{
	szName = "混元灵露",
	szAward = "未转生奖励:最高1000000经验值，火之结晶1个; 转生后奖励:火之结晶2个",
	szInfo = "到各大主城铁匠处打听一下混元灵露后回来找包十八",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["铁匠"] = tbNpcPosSet.CityTieJiangPu},
}

tbFreshTask.tbStep[14][0] = 
{
	szName = "杀手任务",
	szAward = "未转生奖励:最高3000000经验值，杀手锏1个; 转生后奖励:杀手锏2个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
}

tbFreshTask.tbStep[14][1] = 
{
	szName = "杀手任务",
	szAward = "未转生奖励:最高3000000经验值，杀手锏1个; 转生后奖励:杀手锏2个",
	szInfo = "完成一次杀手任务后回来找包十八。注意杀手任务风险重重，需要做好充足准备",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["聂弑尘"] = tbNpcPosSet.NieShiChen},
}

tbFreshTask.tbStep[15][0] = 
{
	szName = "重重关卡",
	szAward = "未转生奖励:最高1000000经验值，云鹿令1个; 转生后奖励:回天再造锦囊1个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
}

tbFreshTask.tbStep[15][1] = 
{
	szName = "重重关卡",
	szAward = "未转生奖励:最高1000000经验值，云鹿令1个; 转生后奖励:回天再造锦囊1个",
	szInfo = "拜访聂弑尘了解杀手的试炼后回来找包十八",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["聂弑尘"] = tbNpcPosSet.NieShiChen},
}

tbFreshTask.tbStep[16][0] = 
{
	szName = "试炼堂",
	szAward = "未转生奖励:最高1000000经验值，云鹿令1个; 转生后奖励:回天再造锦囊1个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
}

tbFreshTask.tbStep[16][1] = 
{
	szName = "试炼堂",
	szAward = "未转生奖励:最高1000000经验值，云鹿令1个; 转生后奖励:回天再造锦囊1个",
	szInfo = "去各大主城试炼堂接引人处了解下试炼堂挑战后回来找包十八",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["试炼堂接引人"] = tbNpcPosSet.ShiLianTang},
}

tbFreshTask.tbStep[17][0] = 
{
	szName = "野叟任务",
	szAward = "未转生奖励:最高3000000经验值，云鹿令1个，野叟秘宝3个，取消任务的机会3次; 转生后奖励:野叟秘宝3个，取消任务的机会3次",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
}

tbFreshTask.tbStep[17][1] = 
{
	szName = "野叟任务",
	szAward = "未转生奖励:最高3000000经验值，云鹿令1个，野叟秘宝3个，取消任务的机会3次; 转生后奖励:野叟秘宝3个，取消任务的机会3次",
	szInfo = "去各大主城找野叟对话，了解任务并完成一次后回来找包十八",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["野叟"] = tbNpcPosSet.YeSou},
}

tbFreshTask.tbStep[18][0] = 
{
	szName = "炎帝宝藏",
	szAward = "未转生奖励:最高1000000经验值，云鹿令1个，英雄帖3个; 转生后奖励:英雄帖3个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
}

tbFreshTask.tbStep[18][1] = 
{
	szName = "炎帝宝藏",
	szAward = "未转生奖励:最高1000000经验值，云鹿令1个，英雄帖3个; 转生后奖励:英雄帖3个",
	szInfo = "到汴京的平平姑娘处打听下炎帝宝藏后回来找包十八",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["平平姑娘"] = tbNpcPosSet.PingPing},
}

tbFreshTask.tbStep[19][0] = 
{
	szName = "皇城司训练营",
	szAward = "未转生奖励:最高1000000经验值，云鹿令1个; 转生后奖励:回天再造锦囊1个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
}

tbFreshTask.tbStep[19][1] = 
{
	szName = "皇城司训练营",
	szAward = "未转生奖励:最高1000000经验值，云鹿令1个; 转生后奖励:回天再造锦囊1个",
	szInfo = "去临安拜访一次皇城司提点官后回来找包十八",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["皇城司提点官"] = tbNpcPosSet.HuangChengSi},
}

tbFreshTask.tbStep[20][0] = 
{
	szName = "宋金战场",
	szAward = "未转生奖励:最高3000000经验值，宋金战诏书3个; 转生后奖励:回天再造锦囊2个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa,},
}

tbFreshTask.tbStep[20][1] = 
{
	szName = "宋金战场",
	szAward = "未转生奖励:最高3000000经验值，宋金战诏书3个; 转生后奖励:回天再造锦囊2个",
	szReminder = "可以和各大主城城门卫士对话或者通过襄阳和朱仙镇进入宋金报名点",
	szInfo = "参加一场宋金后回来找包十八。宋金战场风起云涌，请做好充足准备",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["宋金战场入口点"] = tbNpcPosSet.SongJinEntrance},
}

tbFreshTask.tbStep[21][0] = 
{
	szName = "风陵渡渡船",
	szAward = "未转生奖励:最高3000000经验值，云鹿令1个，善恶果2个; 转生后奖励:善恶果2个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa,},
}

tbFreshTask.tbStep[21][1] = 
{
	szName = "风陵渡渡船",
	szAward = "未转生奖励:最高3000000经验值，云鹿令1个，善恶果2个; 转生后奖励:善恶果2个",
	szReminder = "可由龙门镇前往风陵渡",
	szInfo = "上渡船走一趟看看渡船情况后回来找包十八。渡船上龙蛇混杂，凶险万分，要多加小心",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["风陵渡入口点"] = tbNpcPosSet.FLDEntrance},
}

tbFreshTask.tbStep[22][0] = 
{
	szName = "武林联赛",
	szAward = "未转生奖励:最高1000000经验值，火之结晶1个，黑铁武林荣誉令2个; 转生后奖励:火之结晶2个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
}

tbFreshTask.tbStep[22][1] = 
{
	szName = "武林联赛",
	szAward = "未转生奖励:最高1000000经验值，火之结晶1个，黑铁武林荣誉令2个; 转生后奖励:火之结晶2个",
	szInfo = "前往扬州或大理武林联赛官员处了解武林联赛规则后回来找包十八",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["武林联赛官员"] = tbNpcPosSet.WLLSOfficer},
}

tbFreshTask.tbStep[23][0] = 
{
	szName = "天池秘境",
	szAward = "未转生奖励:最高3000000经验值，云鹿令1个，通行令牌1个; 转生后奖励:通行令牌1个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
}

tbFreshTask.tbStep[23][1] = 
{
	szName = "天池秘境",
	szAward = "未转生奖励:最高3000000经验值，云鹿令1个，通行令牌1个; 转生后奖励:通行令牌1个",
	szReminder = "可由襄阳神秘商人柳乙传送到长白山顶，然后与长白山顶的天池秘境接引人对话进入天池秘境1层",
	szInfo = "进入天池秘境一层打探一下后回来找包十八。秘境中风险重重，要多加小心",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["襄阳神秘商人柳乙"] = tbNpcPosSet.LiuYi},
}

tbFreshTask.tbStep[24][0] = 
{
	szName = "离线托管",
	szAward = "未转生奖励:最高1000000经验值，高级辉煌之果1个; 转生后奖励:回天再造锦囊1个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
}

tbFreshTask.tbStep[24][1] = 
{
	szName = "离线托管",
	szAward = "未转生奖励:最高1000000经验值，高级辉煌之果1个; 转生后奖励:回天再造锦囊1个",
	szInfo = "只要有离线时间，在退出游戏时选择离线托管，即使下线后，仍然处于修炼状态，可通过消耗离线时间持续获得经验",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
}

tbFreshTask.tbStep[25][0] = 
{
	szName = "行走江湖",
	szAward = "未转生奖励:最高25000000经验值，苍狼令2个，百年辉煌之果5个; 转生后奖励:百年辉煌之果5个",
	szInfo = "同包十八对话",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa},
}

tbFreshTask.tbStep[25][1] = 
{
	szName = "行走江湖",
	szAward = "未转生奖励:最高25000000经验值，苍狼令2个，百年辉煌之果5个; 转生后奖励:百年辉煌之果5个",
	szReminder = "",
	szInfo = "完成包十八给的试炼后回来找他",
	tbAutoFindPath = {["包十八"] = tbNpcPosSet.BaoShiBa, ["宋金战场入口点"] = tbNpcPosSet.SongJinEntrance, ["聂弑尘"] = tbNpcPosSet.NieShiChen, ["野叟"] = tbNpcPosSet.YeSou, ["皇城司提点官"] = tbNpcPosSet.HuangChengSi, ["平平姑娘"] = tbNpcPosSet.PingPing, ["襄阳神秘商人柳乙"] = tbNpcPosSet.LiuYi, ["武林联赛官员"] = tbNpcPosSet.WLLSOfficer},
	tbReminderInfo =
	{
		{szInfo = "参加1场宋金并获得500点以上的积分(%s)<enter>", nMaxCount = 1, nDivisor = 1,},
		{szInfo = "完成一次90级杀手任务(%s)<enter>", nMaxCount = 1, nDivisor = 10,},
		{szInfo = "参加一次闯关并通过最少10关(%s)<enter>", nMaxCount = 1, nDivisor = 100,},
		{szInfo = "完成5次野叟任务(%s)<enter>", nMaxCount = 5, nDivisor = 1000,},
		{szInfo = "参与皇城司傀儡木人活动1次(%s)<enter>", nMaxCount = 1, nDivisor = 10000,},
		{szInfo = "参加一次炎帝宝藏并进入到正式比赛区域(%s)<enter>", nMaxCount = 1, nDivisor = 100000,},
		{szInfo = "击杀5个天池秘境3层的怪物(%s)<enter>", nMaxCount = 5, nDivisor = 1000000,},
		{szInfo = "参加5场联赛(%s)", nMaxCount = 5, nDivisor = 10000000,},
	}, 
}

function show_fresh_taskinfo(nTaskIdx, nTaskGenre)

	local nTaskCurStep 		= GetTask(tbFreshTask.nTaskID_CurStep);
	local nTaskStepState 	= GetTask(tbFreshTask.nTaskID_StepState);
	local nTaskCount 			= GetTask(tbFreshTask.nTaskID_Count);
	local tbStepInfo			= tbFreshTask.tbStep[nTaskCurStep];
	local nMsgIndex				= 0;
	
	--  任务结束
	if tbFreshTask.nFinish == nTaskCurStep and nTaskStepState == 0 and GetLevel() < 120 then
		NewTask_DetailTextOut(nTaskGenre, "<color=gold>恭喜侠士已经完成了全部新手任务，等达到120级后还可以在包十八处领取行走江湖任务哦<color>");
		return
	end
	
	if tbFreshTask.nAllFinish == nTaskCurStep then
		NewTask_DetailTextOut(nTaskGenre, "<color=gold>恭喜侠士已经完成了全部行走江湖任务<color>")
		NewTask_SetFinishedTask(nTaskGenre, nTaskIdx)
		return
	end
	-- 出错处理
	if tbStepInfo == nil then
		NewTask_DetailTextOut(nTaskGenre, "系统错误，请联系游戏客服！");
		return
	end
	tbStepInfo = tbStepInfo[nTaskStepState];
	
	if tbStepInfo == nil then
		NewTask_DetailTextOut(nTaskGenre, "系统错误，请联系游戏客服！");
		return
	end
	
	-- 打印任务名称
	if tbStepInfo.szName ~= nil then
		NewTask_DetailTextOut(nTaskGenre, format("<color=green>任务名称<color>: %s", tbStepInfo.szName));
		nMsgIndex = nMsgIndex + 1;
	end
	
	-- 打印任务简介
	if tbStepInfo.szInfo ~= nil then
		local szInfo = tbStepInfo.szInfo
		if (nTaskCurStep == 8 and nTaskStepState == 1) then
			local szTempInfo = getfactionstring()
			szInfo = format("%s%s", szInfo, szTempInfo)
		end
		NewTask_DetailTextOut(nTaskGenre, format("<color=green>当前步骤<color>: %s", szInfo));
		nMsgIndex = nMsgIndex + 1;
	end
	
	-- 打印任务奖励
	if tbStepInfo.szAward ~= nil then
		NewTask_DetailTextOut(nTaskGenre, format("<color=green>任务奖励<color>: %s", tbStepInfo.szAward));
		nMsgIndex = nMsgIndex + 1;
	end	
	
	-- 打印提示信息
	if tbStepInfo.szReminder ~= nil then
		local szReminder = tbStepInfo.szReminder
		if nTaskCurStep == 25 and nTaskStepState == 1 then
			szReminder = get_xingzoujianghu_info(tbStepInfo.tbReminderInfo)
		end
		NewTask_DetailTextOut(nTaskGenre, format("<color=green>新手提示<color>: %s", szReminder));
		nMsgIndex = nMsgIndex + 1;
	end	
	
	-- 打印自动寻路
	if tbStepInfo.tbAutoFindPath ~= nil then
		--如果是出师任务，加入10-50级门派任务和出师任务的领取npc的寻路
		if (nTaskCurStep == 8 and nTaskStepState == 1) then
			local nFactionId = GetLastFactionNumber()
			if tbNpcPosSet.Faction[nFactionId] ~= nil then
				for key, tbNpcPos in tbNpcPosSet.Faction[nFactionId] do
					if type(key) == "number" then
						tbStepInfo.tbAutoFindPath[tbNpcPos.szName] = tbNpcPos
					end
				end
			end
		end
		
		NewTask_DetailTextOut(nTaskGenre, "<enter>");
		nMsgIndex = nMsgIndex + 1;
		
		local nWorld, _, _ = GetWorldPos();
		for szNpcName, tbNpcPos in tbStepInfo.tbAutoFindPath do
			if szNpcName ~= "包十八" then
				addnpcfindpath(tbNpcPos, nWorld, nTaskGenre, nMsgIndex, szNpcName)
				nMsgIndex = nMsgIndex + 1;
			end
		end
		if tbStepInfo.tbAutoFindPath["包十八"] ~= nil then
			addnpcfindpath(tbStepInfo.tbAutoFindPath["包十八"], nWorld, nTaskGenre, nMsgIndex, "包十八")
			nMsgIndex = nMsgIndex + 1;
		end
	end
end

function addnpcfindpath(tbNpcPos, nWorld, nTaskGenre, nMsgIndex, szNpcName)
	-- 查找NPC位置
	local bMapIndex = -1;
	for i =1, getn(tbNpcPos.tbPosSet) do
		if nWorld == tbNpcPos.tbPosSet[i][1] then
			bMapIndex = i;
		end
	end
	
	-- 登记寻路位置
	if bMapIndex >= 0 then
		NewTask_AddNpcFindPath(nTaskGenre, nMsgIndex, tbNpcPos.tbPosSet[bMapIndex][1], tbNpcPos.tbPosSet[bMapIndex][2], tbNpcPos.tbPosSet[bMapIndex][3])
	end
	
	-- 输出信息
	local szMsg = format("%s <color=green>带我去找 <color><color=gold>%s<color>", AEXP_TASKDESCCOMPLETE, szNpcName);
	if bMapIndex < 0 then
		szMsg = format("%s <color=red>请打开背包点击使用背包中的神行符回到%s再开启自动寻路<color>", AEXP_TASKDESCCOMPLETE, tbNpcPos.szMapName);
	end
	NewTask_DetailTextOut(nTaskGenre, szMsg);
end

function getfactionstring()
	local nFactionId = GetLastFactionNumber()
	local szResult = ""
	if tbNpcPosSet.Faction[nFactionId] == nil then
		szResult = "<enter>您还未加入任务门派，请先加入门派再来做出师任务"
		return szResult
	end
	local nTaskId = tbNpcPosSet.Faction[nFactionId]["nTaskId"]
	for i = 10, 60, 10 do
		local nFinishValue = (i + 10) * 256
		local szNpcName = tbNpcPosSet.Faction[nFactionId][i]["szName"]
		if GetTask(nTaskId) <  nFinishValue then
			if i == 60 then
				szResult = format("%s<enter>%s任务(未完成,领取处:%s)", szResult, "出师", szNpcName)
			else
				szResult = format("%s<enter>%d级门派任务(未完成,领取处:%s)", szResult, i, szNpcName)
			end
		else
			if i == 60 then
				szResult = format("%s<enter>%s任务(已完成,领取处:%s)", szResult, "出师", szNpcName)
			else
				szResult = format("%s<enter>%d级门派任务(已完成,领取处:%s)", szResult, i, szNpcName)
			end
		end
	end
	return szResult
end

function get_xingzoujianghu_info(tbReminderInfo)
	local szInfo = "<enter>"
	local nTaskValue = GetTask(1800)
	for i = 1, getn(tbReminderInfo) do
		local nNumber = floor(nTaskValue / tbReminderInfo[i].nDivisor)
		nNumber = mod(nNumber, 10)
		local szTempInfo = format("已完成%d次", nNumber)
		szTempInfo = format(tbReminderInfo[i].szInfo, szTempInfo)
		szInfo = format("%s%s", szInfo, szTempInfo)
	end
	return szInfo
end
