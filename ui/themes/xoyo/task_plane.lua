
-- ====================== 文件信息 ======================

-- 剑侠情缘online 情义江湖同伴剧情脚本实体处理文件 - 剧情篇任务面版
-- Edited by peres
-- 2005/09/09 PM 11:19

-- 只有他和她两个人
-- 他们相爱
-- 她记得
-- 他的手抚摩在她的皮肤上的温情
-- 他的亲吻像鸟群在天空掠过
-- 他在她身体里面的暴戾和放纵
-- 他入睡时候的样子充满纯真
-- 她记得，清晨她醒过来的一刻，他在她的身边
-- 她睁着眼睛，看曙光透过窗帘一点一点地照射进来
-- 她的心里因为幸福而疼痛

-- ======================================================

IncludeLib("PARTNER");

MSG_TITLE = "<tab><pic=20>";

INFO_NOPARTNER = MSG_TITLE.."您目前还没有召换任何同伴出来哦！";


PARID_TASK_MASTER_001 = 3;      -- 记录侍郎之死的进展 ID
PARID_TASK_MASTER_002 = 4;      -- 记录控蛇人之秘进展的 ID
PARID_TASK_MASTER_003 = 5;      -- 记录珠宝商人进展的 ID
PARID_TASK_MASTER_004 = 6;      -- 记录异族武士进展的 ID
PARID_TASK_MASTER_005 = 14;     -- 记录隐藏任务进展的 ID

PARID_TASK_REWIND_001 = 30;     -- 记录侍郎之死修炼篇的进展 ID
PARID_TASK_REWIND_003 = 32;     -- 记录珠宝商人修炼篇的进展 ID
PARID_TASK_REWIND_004 = 33;     -- 记录异族武士修炼篇的进展 ID

ARY_REWIND_DATE = {
	[1] = 61, -- 记录侍郎之死修炼篇的开始日期
	[3] = 62, -- 记录珠宝商人修炼篇的开始日期
	[4] = 63, -- 记录异族武士修炼篇的开始日期
}

ARY_REWIND_NUM = {
	[1] = 64, -- 记录侍郎之死修炼篇的完成次数
	[3] = 65, -- 记录珠宝商人修炼篇的完成次数
	[4] = 66, -- 记录异族武士修炼篇的完成次数
}

-- 输出主线剧情的信息
function OutMasterInfo()

local partnerindex,partnerstate = PARTNER_GetCurPartner();       --获得召唤出同伴的index,同伴状态为召出或为不召出

local NpcCount = PARTNER_Count();

local strMain = {""};

local str_main = "";

	-- 如果没有带同伴或者没有召唤同伴则直接返回
	if NpcCount==0 or partnerindex<1 then
		-- 一定要返回数组格式
		return {INFO_NOPARTNER};
	end;

	str_main = MSG_TITLE.."<color=Orange>同伴 "..PARTNER_GetName(partnerindex).." 经历的剧情任务：<color><enter><enter>";

	-- 合并各个主线的数组
	strMain = ConnectArray({str_main}, MasterInfo_01(),
						   MasterInfo_02(),
						   MasterInfo_03(),
						   MasterInfo_04(),
						   MasterInfo_05());
	
	return strMain;
	
end;


-- 输出修炼剧情的信息
function OutRewindInfo()

local partnerindex,partnerstate = PARTNER_GetCurPartner();       --获得召唤出同伴的index,同伴状态为召出或为不召出
local NpcCount = PARTNER_Count();
	
local strMain = {""};

local str_main = "";

	-- 如果没有带同伴或者没有召唤同伴则直接返回
	if NpcCount==0 or partnerindex<1 then
		-- 一定要返回数组格式
		return {INFO_NOPARTNER};
	end;

	str_main = MSG_TITLE.."<color=Orange>同伴 "..PARTNER_GetName(partnerindex).." 经历的修炼篇：<color><enter><enter>";

	-- 合并各个修炼任务的数组
	strMain = ConnectArray({str_main}, RewindInfo_01(),
						   RewindInfo_03(),
						   RewindInfo_04());
	
	return strMain;
	
end;


-- 侍郎之死的剧情任务信息输出
function MasterInfo_01()

local nItem_01 = GetPartnerTask(7);
local nItem_02 = GetPartnerTask(8);
local nItem_03 = GetPartnerTask(9);
local nItem_04 = GetPartnerTask(10);
local nItem_05 = GetPartnerTask(12);


local strMain = {MSG_TITLE.."<color=green>侍郎之死<color><enter><enter>"};

local str_01 = "龙五交给你一个秘密的使命，去<color=yellow>南岳镇<color>找镇民调查侍郎的死因。<enter><enter>";

local str_02 = "通过与镇民的对话，你得知在镇内的<color=yellow>寺庙<color>中有一位<color=yellow>师太<color>，她或许知道一些东西。<enter><enter>";

local str_03 = "静岳师太告诉你，金线蛇毒的解药必须去山贼洞获得。洞内强匪云集，你需要取得的药材分别是：<enter><enter>"..
			   "从神秘山贼身上取得五十株地黄草：<enter>您目前获得了 <color=yellow>"..GetPartnerTask(7).."<color> 株<enter><enter>"..
			   "从贼婆子身上取得五十株费叶：<enter>您目前获得了 <color=yellow>"..GetPartnerTask(8).."<color> 株<enter><enter>"..
			   "去洞上方分别杀掉看守钥匙的<color=yellow>山贼左寨主<color>和<color=yellow>山贼右寨主<color>，得到两把钥匙。<enter><enter>"..
			   "去地图中央的镇岳之门，找到开锁人用钥匙开门。从<color=yellow>山贼王<color>手中夺到唯一的一支染胛骨。<enter><enter>";
			   
local str_04 = "你已经成功获得了所有的药材，可以回去找<color=yellow>静岳师太<color>了。<enter><enter>";

local str_05 = "师太开始熏制药材了，你<color=yellow>过一阵子<color>再去找她吧。<enter><enter>";

local str_06 = "师太中了极厉害的暗器，无法开口说话。看样子你只能先回去找<color=yellow>龙五爷<color>回复了。<enter><enter>";

local str_07 = "你已经完成了侍郎之死的任务。<pic=59><enter><enter>";

	if GetMasterTaskState(PARID_TASK_MASTER_001)==0 then
		return {};
	end

	if GetMasterTaskState(PARID_TASK_MASTER_001)>0 then
		rawset(strMain, 2, str_01);
	end;
	
	if GetTask(1256)==2 then
		rawset(strMain, 2, str_02);
	end;

	if GetMasterTaskState(PARID_TASK_MASTER_001)>1 then
		rawset(strMain, 2, str_03);
	end;
	
	if nItem_01>=50 and nItem_02>=50 and nItem_04>=1 then
		rawset(strMain, 2, str_04);
	end;
	
	if GetMasterTaskState(PARID_TASK_MASTER_001)>2 then
		rawset(strMain, 2, str_05);
	end;

	if GetMasterTaskState(PARID_TASK_MASTER_001)>3 then
		rawset(strMain, 2, str_06);
	end;
	
	if GetMasterTaskState(PARID_TASK_MASTER_001)>4 then
		rawset(strMain, 2, str_07);
	end;
	
	return strMain;
end;


-- 控蛇人之秘的信息输出
function MasterInfo_02()

local strMain = {MSG_TITLE.."<color=green>控蛇人之秘<color><enter><enter>"};

local str_01 = "义军首领龙五爷告诉你，前向南岳镇静岳师太已从所中剧毒中康复过来。她传来消息，那种杀害侍郎的毒蛇只有苗僵养蛇家族能够控制，所以着你去<color=yellow>大理<color>找<color=yellow>茶博士<color>[<color=red>188<color>/<color=red>198<color>]调查一下详细的情况。并表示此行凶险，你要多加小心。<enter><enter>";

local str_02 = "茶博士碍于五爷情面，决定冒死帮助你调查‘秘火之眼’的来历。他希望你将几封绝笔信分别通过各<color=yellow>城驿站的驿官<color>，从<color=yellow>风之骑<color>，<color=yellow>山神庙<color>和<color=yellow>千宝库<color>分别送给他的家人。<enter><enter>";

local str_03 = "驿官得知情况，吩咐你即刻送信：<enter><enter>";

local str_04 = "驿官告诉你，你已将几封信交到了当地驿站，可以回去告诉<color=yellow>茶博士<color>[<color=red>188<color>/<color=red>198<color>]了。<enter><enter>";

local str_05 = "令人震惊的消息。圈养秘火之眼的高氏家族，近来居然与朝廷中人过从甚秘，难道你们要招惹的势力竟在庙堂之上吗？还是先回去与<color=yellow>龙五<color>做个商量吧。<enter><enter>";

local str_06 = "你已经完成了控蛇人之秘的任务。<pic=59><enter><enter>";

local strPass_01 = "风之骑送信任务：<color=yellow>未完成<color><enter>";
local strPass_02 = "山神庙送信任务：<color=yellow>未完成<color><enter>";
local strPass_03 = "千宝库送信任务：<color=yellow>未完成<color><enter><enter>";
local strPass_04 = "你需要从驿官处领取信使任务才能前往任务地图。<enter><enter>";
local strPass_05 = "你已经完成了所有的信使任务，请召唤出同伴向大理的驿官交任务吧！<enter><enter>";

local nPassed_1 = GetBit(GetTask(1262), 1);
local nPassed_2 = GetBit(GetTask(1262), 2);
local nPassed_3 = GetBit(GetTask(1262), 3);

	if GetMasterTaskState(PARID_TASK_MASTER_002)==0 then
		return {};
	end
	
	if GetMasterTaskState(PARID_TASK_MASTER_002)>0 then
		rawset(strMain, 2, str_01);
	end;
	
	if GetMasterTaskState(PARID_TASK_MASTER_002)>1 then
		rawset(strMain, 2, str_02);
	end;

	if GetMasterTaskState(PARID_TASK_MASTER_002)>2 then
		if nPassed_1==1 then
			strPass_01= "风之骑送信任务：<color=green>已完成<color><enter>";
		end;
		if nPassed_2==1 then
			strPass_02= "山神庙送信任务：<color=green>已完成<color><enter>";
		end;
		if nPassed_3==1 then
			strPass_03= "千宝库送信任务：<color=green>已完成<color><enter><enter>";
		end;
		if nPassed_1==1 and nPassed_2==1 and nPassed_3==1 then
			rawset(strMain, 2, str_03..strPass_01..strPass_02..strPass_03..strPass_05);
		else
			rawset(strMain, 2, str_03..strPass_01..strPass_02..strPass_03..strPass_04);
		end;
	end;

	if GetMasterTaskState(PARID_TASK_MASTER_002)>3 then
		rawset(strMain, 2, str_04);	
	end;

	if GetMasterTaskState(PARID_TASK_MASTER_002)>4 then
		rawset(strMain, 2, str_05);	
	end;

	if GetMasterTaskState(PARID_TASK_MASTER_002)>5 then
		rawset(strMain, 2, str_06);
	end;
	
	return strMain;

end;


-- 珠宝商人的信息输出
function MasterInfo_03()

local strMain = {MSG_TITLE.."<color=green>珠宝商人<color><enter><enter>"};

local str_01 = "从龙五处得知，前阵子横死南岳镇的侍郎尸体已被义军仵作秘密查验过了。从他的左臂内取出一颗神秘的宝石。此事也许与<color=yellow>临安<color>的大珠宝商丁利有关，所以五爷着你去临安找丁老板的弟弟<color=yellow>丁磊<color>[<color=red>179<color>/<color=red>202<color>]加以试探。<enter><enter>";

local str_02 = "丁磊如实相告，丁利在从天竺返回的途中被山匪劫持，做了肉票。如果要救他出来，一是缴纳大笔的赎金，一是上<color=yellow>紫霞岭<color>硬闯！<enter><enter>";

local str_03 = "紫霞岭救人的目标：<enter><enter>"..
			   "杀五十名一品堂的枪兵：<enter>你杀掉了 <color=yellow>"..GetPartnerTask(20).."<color> 名枪兵<enter><enter>"..
			   "杀三十名一品堂弓兵：<enter>你杀掉了 <color=yellow>"..GetPartnerTask(21).."<color> 名弓兵<enter><enter>"..
			   "杀三位一品堂的带刀将领：<enter>你杀掉了 <color=yellow>"..GetPartnerTask(22).."<color> 名带刀将领<enter><enter>"..
			   "进入到最终的圆舞之阵。通过四大柱石找出并杀掉至少影煞、风刃、枪鸦、寒衣中的两位，凭着他们的首级，才可以带领丁利逃出来。丁利被他们囚禁在圆舞之阵深处的一座小木屋。<enter><enter>";

local str_04 = "你已完成所有目标，可以与<color=yellow>丁利<color>对话，救他出去了。<enter><enter>";

local str_05 = "你已救出丁利，可到临安找<color=yellow>丁磊<color>回复。<enter><enter>";

local str_06 = "丁氏兄弟答应了帮你鉴定宝石，终于能回去向<color=yellow>五爷<color>复命了。<enter><enter>";

local str_07 = "你已经完成了珠宝商人的剧情任务。<pic=59><enter><enter>";

local nNum_1 = GetPartnerTask(20);
local nNum_2 = GetPartnerTask(21);
local nNum_3 = GetPartnerTask(22);
local nNum_4 = GetPartnerTask(23);

	if GetMasterTaskState(PARID_TASK_MASTER_003)==0 then
		return {};
	end

	if GetMasterTaskState(PARID_TASK_MASTER_003)>0 then
		rawset(strMain, 2, str_01);
	end;
	
	if GetMasterTaskState(PARID_TASK_MASTER_003)>1 then
		rawset(strMain, 2, str_02..str_03);
	end;
	
	if GetMasterTaskState(PARID_TASK_MASTER_003)>1 and nNum_1>=50 and nNum_2>=30 and nNum_3>=3 and nNum_4>=2 then
		rawset(strMain, 2, str_04);	
	end;
	
	if GetMasterTaskState(PARID_TASK_MASTER_003)>2 then
		rawset(strMain, 2, str_05);
	end;

	if GetMasterTaskState(PARID_TASK_MASTER_003)>3 then
		rawset(strMain, 2, str_06);
	end;

	if GetMasterTaskState(PARID_TASK_MASTER_003)>4 then
		rawset(strMain, 2, str_07);
	end;
	
	return strMain;
end;


-- 异族武士的信息输出
function MasterInfo_04()

local strMain = {MSG_TITLE.."<color=green>异族武士<color><enter><enter>"};

local str_01 = "龙五说，临安的珠宝商人丁利近日送来了一封书信。信上讲，隐藏在死去侍郎手臂内的宝石共有两颗。另一颗被王姓商人买走，此人隐居在<color=yellow>百花谷<color>中。看来，侍郎之死的最终迷团即将解开了。你去一趟百花谷，找到王一详细打探吧。<enter><enter>";

local str_02 = "看来不一一打败那些围攻王家堡的人，是无法从王一口中问出些什么了。这些人分别是：<color=yellow>梁猫猫<color>，<color=yellow>刘啸阔<color>，<color=yellow>李猩<color>，<color=yellow>佩公子<color>和<color=yellow>唐鱼<color>。<enter><enter>";

local str_03 = "打败五人后，你意外从王一处获得了天下英雄帖！原来，所有的一切都是为了这张邀帖。究竟这次武林会盟的背后，有着怎样的秘密呢？看来只能先回去找<color=yellow>龙五<color>了。<enter><enter>";

local str_04 = "你已经完成了异族武士的剧情任务！<pic=59><enter><enter>";

local PARID_MASTER04_BOSS_01 = 25;  -- 粱猫猫
local PARID_MASTER04_BOSS_02 = 26;  -- 李猩
local PARID_MASTER04_BOSS_03 = 27;  -- 佩公子
local PARID_MASTER04_BOSS_04 = 28;  -- 唐鱼


	if GetMasterTaskState(PARID_TASK_MASTER_004)==0 then
		return {};
	end

	if GetMasterTaskState(PARID_TASK_MASTER_004)>0 then
		rawset(strMain, 2, str_01);
	end;
	
	-- 这里进度为 0
	if GetMasterTaskState(PARID_TASK_MASTER_004)>0 then
		rawset(strMain, 2, str_02);
	end;
	
	if GetMasterTaskState(PARID_TASK_MASTER_004)>1 then
		rawset(strMain, 2, str_03);
	end;
	
	if GetMasterTaskState(PARID_TASK_MASTER_004)>2 then
		rawset(strMain, 2, str_04);
	end;
	
	return strMain;
end;


-- 隐藏任务的信息输出
function MasterInfo_05()

local strMain = {MSG_TITLE.."<color=green>百花谷剑皇任务<color><enter><enter>"};

local str_01 = "楚剑皇要求你必须将<color=yellow>同伴修练任务<color>全完成<color=yellow>十五日<color>，才有资格向他学习一门决技。<enter><enter>"..
			   "你现在已经完成了 <color=yellow>"..GetPartnerTask(68).."<color> 天的同伴修炼任务。";

local str_02 = "你已经完成了剑皇给你的任务，并拿到了一本同伴技能书。<pic=59><enter><enter>";

	if GetMasterTaskState(PARID_TASK_MASTER_005)==0 then
		return {};
	end

	if GetMasterTaskState(PARID_TASK_MASTER_005)>0 then
		rawset(strMain, 2, str_01);
	end;

	if GetMasterTaskState(PARID_TASK_MASTER_005)>1 then
		rawset(strMain, 2, str_02);
	end;
	
	return strMain;

end;


-- 侍郎之死的修练任务信息输出
function RewindInfo_01()

local nItem_01 = GetPartnerTask(33);
local nItem_02 = GetPartnerTask(34);
local nItem_03 = GetPartnerTask(35);
local nItem_04 = GetPartnerTask(36);
local nItem_05 = GetPartnerTask(37);


local strMain = {MSG_TITLE.."<color=green>侍郎之死<color><enter><enter>"};

local str_01 = "龙五交给你一个秘密的使命，去南岳镇找镇民调查侍郎的死因。<enter>";

local str_02 = "通过与镇民的对话，你得知在镇内的寺庙中有一位师太，她或许知道一些东西。<enter>";

local str_03 = "静岳师太告诉你，金线蛇毒的解药必须去山贼洞获得。洞内强匪云集，你需要取得的药材分别是：<enter>"..
			   "从神秘山贼身上取得五十株地黄草：<enter>您目前获得了 <color=yellow>"..GetPartnerTask(33).."<color> 株<enter><enter>"..
			   "从贼婆子身上取得五十株费叶：<enter>您目前获得了 <color=yellow>"..GetPartnerTask(34).."<color> 株<enter><enter>"..
			   "去洞上方分别杀掉看守钥匙的山贼左寨主和山贼右寨主，得到两把钥匙。<enter><enter>"..
			   "去地图中央的镇岳之门，找到开锁人用钥匙开门。从山贼王手中夺到唯一的一支染胛骨。<enter><enter>";
			   
local str_04 = "你已经成功获得了所有的药材，可以回去找静岳师太了。<enter><enter>";

local str_05 = "师太开始熏制药材了，你过一阵子再去找她吧。<enter><enter>";

local str_06 = "师太中了极厉害的暗器，无法开口说话。看样子你只能先回去找龙五爷回复了。<enter><enter>";

local str_07 = "你已经完成了侍郎之死的修炼任务，你今天一共完成了 <color=yellow>"..GetPartnerTask(ARY_REWIND_NUM[1]).."<color> 次此任务。<pic=59><enter><enter><enter>";

	if GetRewindTaskState(PARID_TASK_REWIND_001)==0 then
		return {};
	end;

	if GetRewindTaskState(PARID_TASK_REWIND_001)>0 then
		rawset(strMain, 2, str_01);
	end;
	
	if GetTask(1256)==2 then
		rawset(strMain, 2, str_02);
	end;

	if GetRewindTaskState(PARID_TASK_REWIND_001)>1 then
		rawset(strMain, 2, str_03);
	end;
	
	if nItem_01>=50 and nItem_02>=50 and nItem_04>=1 then
		rawset(strMain, 2, str_04);
	end;
	
	if GetRewindTaskState(PARID_TASK_REWIND_001)>2 then
		rawset(strMain, 2, str_05);
	end;

	if GetRewindTaskState(PARID_TASK_REWIND_001)>3 then
		rawset(strMain, 2, str_06);
	end;
	
	if GetRewindTaskState(PARID_TASK_REWIND_001)>4 then
		rawset(strMain, 2, str_07);
	end;
	
	return strMain;

end;


-- 珠宝商人修炼任务的信息输出
function RewindInfo_03()

local strMain = {MSG_TITLE.."<color=green>珠宝商人<color><enter><enter>"};

local str_01 = "从龙五处得知，前阵子横死南岳镇的侍郎尸体已被义军仵作秘密查验过了。从他的左臂内启处一颗神秘的宝石。此事也许与<color=yellow>临安<color>的大珠宝商丁利有关，所以五爷着你去临安找丁老板的弟弟<color=yellow>丁磊<color>[179/202]加以试探。<enter><enter>";

local str_02 = "丁磊如实相告，丁利在从天竺返回的途中被山匪劫持，做了肉票。如果要救他出来，一是缴纳大笔的赎金，一是上紫霞岭硬闯！<enter><enter>";

local str_03 = "紫霞岭救人的目标：<enter><enter>"..
			   "杀五十名一品堂的枪兵：<enter>你杀掉了 <color=yellow>"..GetPartnerTask(20).."<color> 名枪兵<enter><enter>"..
			   "杀三十名一品堂弓兵：<enter>你杀掉了 <color=yellow>"..GetPartnerTask(21).."<color> 名弓兵<enter><enter>"..
			   "杀三位一品堂的带刀将领：<enter>你杀掉了 <color=yellow>"..GetPartnerTask(22).."<color> 名带刀将领<enter><enter>"..
			   "进入到最终的圆舞之阵。通过四大柱石找出并杀掉至少影煞、风刃、枪鸦、寒衣中的两位，凭着他们的首级，才可以带领丁利逃出来。丁利被他们囚禁在圆舞之阵深处的一座小木屋。<enter><enter>";

local str_04 = "你已完成所有目标，可以与丁利对话，救他出去了。<enter><enter>";

local str_05 = "你已救出丁利，可到临安找丁磊[179/202]回复。<enter><enter>";

local str_06 = "丁氏兄弟答应了帮你鉴定宝石，终于能回去向五爷复命了。<enter><enter>";

local str_07 = "你已经完成了珠宝商人的修炼任务，你今天一共完成了 <color=yellow>"..GetPartnerTask(ARY_REWIND_NUM[3]).."<color> 次此任务。<pic=59><enter><enter>";

local nNum_1 = GetPartnerTask(39);
local nNum_2 = GetPartnerTask(40);
local nNum_3 = GetPartnerTask(41);
local nNum_4 = GetPartnerTask(42);

	if GetRewindTaskState(PARID_TASK_REWIND_003)==0 then
		return {};
	end;

	if GetRewindTaskState(PARID_TASK_REWIND_003)>0 then
		rawset(strMain, 2, str_01);
	end;
	
	if GetRewindTaskState(PARID_TASK_REWIND_003)>1 then
		rawset(strMain, 2, str_02..str_03);
	end;
	
	if GetRewindTaskState(PARID_TASK_REWIND_003)>1 and nNum_1>=50 and nNum_2>=30 and nNum_3>=3 and nNum_4>=2 then
		rawset(strMain, 2, str_04);	
	end;
	
	if GetRewindTaskState(PARID_TASK_REWIND_003)>2 then
		rawset(strMain, 2, str_05);
	end;

	if GetRewindTaskState(PARID_TASK_REWIND_003)>3 then
		rawset(strMain, 2, str_06);
	end;

	if GetRewindTaskState(PARID_TASK_REWIND_003)>4 then
		rawset(strMain, 2, str_07);
	end;
	
	return strMain;

end;


-- 异族武士修炼任务的信息输出
function RewindInfo_04()

local strMain = {MSG_TITLE.."<color=green>异族武士<color><enter><enter>"};

local str_01 = "龙五说，临安的珠宝商人丁利近日送来了一封书信。信上讲，隐藏在死去侍郎手臂内的宝石共有两颗。另一颗被王姓商人买走，此人隐居在百花谷中。看来，侍郎之死的最终迷团即将解开了。你去一趟百花谷，找到王一详细打探吧。<enter><enter>";

local str_02 = "看来不一一打败那些围攻王家堡的人，是无法从王一口中问出些什么了。这些人分别是<color=yellow>梁猫猫<color>，<color=yellow>刘啸阔<color>，<color=yellow>李猩<color>，<color=yellow>佩公子<color>和<color=yellow>唐鱼<color>。<enter><enter>";

local str_03 = "打败五人后，你意外从王一处获得了天下英雄帖！原来，所有的一切都是为了这张邀帖。究竟这次武林会盟的背后，有着怎样的秘密呢？看来只能先回去找龙五了。<enter><enter>";

local str_04 = "你已经完成了异族武士的修炼任务，你今天一共完成了 <color=yellow>"..GetPartnerTask(ARY_REWIND_NUM[4]).."<color> 次此任务。<pic=59><enter><enter>";

	if GetRewindTaskState(PARID_TASK_REWIND_004)==0 then
		return {};
	end;

	if GetRewindTaskState(PARID_TASK_REWIND_004)>0 then
		rawset(strMain, 2, str_01);
	end;
	
	-- 这里进度为 0
	if GetRewindTaskState(PARID_TASK_REWIND_004)>0 then
		rawset(strMain, 2, str_02);
	end;
	
	if GetRewindTaskState(PARID_TASK_REWIND_004)>1 then
		rawset(strMain, 2, str_03);
	end;
	
	if GetRewindTaskState(PARID_TASK_REWIND_004)>2 then
		rawset(strMain, 2, str_04);
	end;
	
	return strMain;

end;


-- 获取同伴的任务变量
-- 传入参数：int:nTaskID 任务变量号
function GetPartnerTask(nTaskID)

	local partnerindex,partnerstate = PARTNER_GetCurPartner();       --获得召唤出同伴的index,同伴状态为召出或为不召出
	local NpcCount = PARTNER_Count();
	
	-- 如果没有带同伴或者没有召唤同伴则直接返回 nil
	if NpcCount==0 or partnerindex<1 then return nil; end;
	
	return PARTNER_GetTaskValue(partnerindex, nTaskID);
	
end;



-- 获取主线剧情任务的进展状态
-- 传入参数：int:nMaster 第几条主线
-- 返回值：int:State 任务的状态
function GetMasterTaskState(nMaster)

	local partnerindex,partnerstate = PARTNER_GetCurPartner();       --获得召唤出同伴的index,同伴状态为召出或为不召出
	local NpcCount = PARTNER_Count();
	
	-- 如果没有带同伴或者没有召唤同伴则直接返回 nil
	if NpcCount==0 or partnerindex<1 then return nil; end;
	
	return PARTNER_GetTaskValue(partnerindex, nMaster);

end;



-- 获取主线修炼任务的进展状态
-- 传入参数：int:nRewind 第几条主线
-- 返回值：int:State 任务的状态
function GetRewindTaskState(nRewind)

	local partnerindex,partnerstate = PARTNER_GetCurPartner();       --获得召唤出同伴的index,同伴状态为召出或为不召出
	local NpcCount = PARTNER_Count();
	
	-- 如果没有带同伴或者没有召唤同伴则直接返回 nil
	if NpcCount==0 or partnerindex<1 then return nil; end;
	
	return PARTNER_GetTaskValue(partnerindex, nRewind);

end;



-- 获取同伴的任务变量
-- 传入参数：int:nTaskID 任务变量号
function GetPartnerTask(nTaskID)

	local partnerindex,partnerstate = PARTNER_GetCurPartner();       --获得召唤出同伴的index,同伴状态为召出或为不召出
	local NpcCount = PARTNER_Count();
	
	-- 如果没有带同伴或者没有召唤同伴则直接返回 nil
	if NpcCount==0 or partnerindex<1 then return nil; end;
	
	return PARTNER_GetTaskValue(partnerindex, nTaskID);
	
end;


-- 将一堆数组合并成一个数组
function ConnectArray(...)

local nNum = getn(arg); -- 获取传入参数的数量
local aryReturn = {};   -- 最后整合的数组
local i, j = 0;
	
	-- 检查每个传入参数的合法性
	-- for i=1, nNum do if type(arg[i])~="table" then return nil; end; end;
	
	-- 如果只有一个数组则直接返回
	-- if arg==1 then return arg; end;
	
	for i=1, nNum do
		for j=1, getn(arg[i]) do
			tinsert(aryReturn, arg[i][j]);
		end;
	end;
	
	return aryReturn;
	
end;
