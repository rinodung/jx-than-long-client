
-- ====================== ÎÄ¼şĞÅÏ¢ ======================

-- ½£ÏÀÇéÔµonline ÇéÒå½­ºşÍ¬°é¾çÇé½Å±¾ÊµÌå´¦ÀíÎÄ¼ş - ¾çÇéÆªÈÎÎñÃæ°æ
-- Edited by peres
-- 2005/09/09 PM 11:19

-- Ö»ÓĞËûºÍËıÁ½¸öÈË
-- ËûÃÇÏà°®
-- Ëı¼ÇµÃ
-- ËûµÄÊÖ¸§Ä¦ÔÚËıµÄÆ¤·ôÉÏµÄÎÂÇé
-- ËûµÄÇ×ÎÇÏñÄñÈºÔÚÌì¿ÕÂÓ¹ı
-- ËûÔÚËıÉíÌåÀïÃæµÄ±©ìåºÍ·Å×İ
-- ËûÈëË¯Ê±ºòµÄÑù×Ó³äÂú´¿Õæ
-- Ëı¼ÇµÃ£¬Çå³¿ËıĞÑ¹ıÀ´µÄÒ»¿Ì£¬ËûÔÚËıµÄÉí±ß
-- ËıÕö×ÅÑÛ¾¦£¬¿´Êï¹âÍ¸¹ı´°Á±Ò»µãÒ»µãµØÕÕÉä½øÀ´
-- ËıµÄĞÄÀïÒòÎªĞÒ¸£¶øÌÛÍ´

-- ======================================================

IncludeLib("PARTNER");

MSG_TITLE = "<tab><pic=20>";

INFO_NOPARTNER = MSG_TITLE.."Ban ch­a gäi §ång hµnh ra!";


PARID_TASK_MASTER_001 = 3;      -- ¼ÇÂ¼ÊÌÀÉÖ®ËÀµÄ½øÕ¹ ID
PARID_TASK_MASTER_002 = 4;      -- ¼ÇÂ¼¿ØÉßÈËÖ®ÃØ½øÕ¹µÄ ID
PARID_TASK_MASTER_003 = 5;      -- ¼ÇÂ¼Öé±¦ÉÌÈË½øÕ¹µÄ ID
PARID_TASK_MASTER_004 = 6;      -- ¼ÇÂ¼Òì×åÎäÊ¿½øÕ¹µÄ ID
PARID_TASK_MASTER_005 = 14;     -- ¼ÇÂ¼Òş²ØÈÎÎñ½øÕ¹µÄ ID

PARID_TASK_REWIND_001 = 30;     -- ¼ÇÂ¼ÊÌÀÉÖ®ËÀĞŞÁ¶ÆªµÄ½øÕ¹ ID
PARID_TASK_REWIND_003 = 32;     -- ¼ÇÂ¼Öé±¦ÉÌÈËĞŞÁ¶ÆªµÄ½øÕ¹ ID
PARID_TASK_REWIND_004 = 33;     -- ¼ÇÂ¼Òì×åÎäÊ¿ĞŞÁ¶ÆªµÄ½øÕ¹ ID

ARY_REWIND_DATE = {
	[1] = 61, -- ¼ÇÂ¼ÊÌÀÉÖ®ËÀĞŞÁ¶ÆªµÄ¿ªÊ¼ÈÕÆÚ
	[3] = 62, -- ¼ÇÂ¼Öé±¦ÉÌÈËĞŞÁ¶ÆªµÄ¿ªÊ¼ÈÕÆÚ
	[4] = 63, -- ¼ÇÂ¼Òì×åÎäÊ¿ĞŞÁ¶ÆªµÄ¿ªÊ¼ÈÕÆÚ
}

ARY_REWIND_NUM = {
	[1] = 64, -- ¼ÇÂ¼ÊÌÀÉÖ®ËÀĞŞÁ¶ÆªµÄÍê³É´ÎÊı
	[3] = 65, -- ¼ÇÂ¼Öé±¦ÉÌÈËĞŞÁ¶ÆªµÄÍê³É´ÎÊı
	[4] = 66, -- ¼ÇÂ¼Òì×åÎäÊ¿ĞŞÁ¶ÆªµÄÍê³É´ÎÊı
}

-- Êä³öÖ÷Ïß¾çÇéµÄĞÅÏ¢
function OutMasterInfo()

local partnerindex,partnerstate = PARTNER_GetCurPartner();       --»ñµÃÕÙ»½³öÍ¬°éµÄindex,Í¬°é×´Ì¬ÎªÕÙ³ö»òÎª²»ÕÙ³ö

local NpcCount = PARTNER_Count();

local strMain = {""};

local str_main = "";

	-- Èç¹ûÃ»ÓĞ´øÍ¬°é»òÕßÃ»ÓĞÕÙ»½Í¬°éÔòÖ±½Ó·µ»Ø
	if NpcCount==0 or partnerindex<1 then
		-- Ò»¶¨Òª·µ»ØÊı×é¸ñÊ½
		return {INFO_NOPARTNER};
	end;

	str_main = MSG_TITLE.."<color=Orange>§ång hµnh "..PARTNER_GetName(partnerindex).." th«ng qua nhiÖm vô Hoµng Kim:<color><enter><enter>";

	-- ºÏ²¢¸÷¸öÖ÷ÏßµÄÊı×é
	strMain = ConnectArray({str_main}, MasterInfo_01(),
						   MasterInfo_02(),
						   MasterInfo_03(),
						   MasterInfo_04(),
						   MasterInfo_05());
	
	return strMain;
	
end;


-- Êä³öĞŞÁ¶¾çÇéµÄĞÅÏ¢
function OutRewindInfo()

local partnerindex,partnerstate = PARTNER_GetCurPartner();       --»ñµÃÕÙ»½³öÍ¬°éµÄindex,Í¬°é×´Ì¬ÎªÕÙ³ö»òÎª²»ÕÙ³ö
local NpcCount = PARTNER_Count();
	
local strMain = {""};

local str_main = "";

	-- Èç¹ûÃ»ÓĞ´øÍ¬°é»òÕßÃ»ÓĞÕÙ»½Í¬°éÔòÖ±½Ó·µ»Ø
	if NpcCount==0 or partnerindex<1 then
		-- Ò»¶¨Òª·µ»ØÊı×é¸ñÊ½
		return {INFO_NOPARTNER};
	end;

	str_main = MSG_TITLE.."<color=Orange>§ång hµnh "..PARTNER_GetName(partnerindex).." luyÖn cÊp:<color><enter><enter>";

	-- ºÏ²¢¸÷¸öĞŞÁ¶ÈÎÎñµÄÊı×é
	strMain = ConnectArray({str_main}, RewindInfo_01(),
						   RewindInfo_03(),
						   RewindInfo_04());
	
	return strMain;
	
end;


-- ÊÌÀÉÖ®ËÀµÄ¾çÇéÈÎÎñĞÅÏ¢Êä³ö
function MasterInfo_01()

local nItem_01 = GetPartnerTask(7);
local nItem_02 = GetPartnerTask(8);
local nItem_03 = GetPartnerTask(9);
local nItem_04 = GetPartnerTask(10);
local nItem_05 = GetPartnerTask(12);


local strMain = {MSG_TITLE.."<color=green>ThŞ Lang Chi Tö<color><enter><enter>"};

local str_01 = "Long Ngò giao cho b¹n 1 sø mÖnh bİ mËt, ®Õn <color=yellow>Nam Nh¹c trÊn<color> t×m d©n trong trÊn ®iÒu tra c¸i chÕt cña ThŞ Lang.<enter><enter>";

local str_02 = "§èi tho¹i víi d©n trong trÊn, b¹n biÕt ®­îc <color=yellow>tù miÕu<color> trong trÊn cã 1 vŞ <color=yellow>S­ th¸i<color>, bµ ta biÕt ®­îc vµi chuyÖn.<enter><enter>";

local str_03 = "TŞnh Nh¹c S­ th¸i cho b¹n biÕt, thuèc gi¶i ®éc cña Kim TiÒn Xµ ph¶i vµo S¬n TÆc ®éng míi lÇy ®­îc. Thæ phØ trong ®éng nh­ m©y, b¹n muèn lÊy ®­îc thuèc gi¶i th×<enter>"..
			   "LÊy ®­îc 5 c©y §Şa Hoµng Th¶o tõ S¬n TÆc thÇn bİ: <enter>B¹n ®· lÊy ®­îc<color=yellow>"..GetPartnerTask(7).."<color> c©y<enter><enter>"..
			   "LÊy 5 c©y Phİ DiÖp tõ S¬n tÆc bµ bµ: <enter>HiÖn b¹n ®· lÊy ®­îc <color=yellow>"..GetPartnerTask(8).."<color> c©y<enter><enter>"..
			   "§Õn S¬n ®éng giÕt <color=yellow>T¶ Tr¹i chñ<color> vµ <color=yellow>H÷u Tr¹i chñ<color>, lÊy ®­îc ch×a khãa.<enter><enter>"..
			   "§Õn cæng cña Nam Nh¹c trÊn, t×m ng­êi më khãa dïng ch×a khãa më cöa. §o¹t ®­îc trong tay <color=yellow>Vua S¬n tÆc 1 chiÕc <color>NhiÔm Gi¸p Cèt.<enter><enter>";
			   
local str_04 = "B¹n ®· lÊy ®­îc D­îc liÖu, h·y quay vÒ t×m <color=yellow>TŞnh Nh¹c S­ Th¸i<color>. <enter><enter>";

local str_05 = "S­ th¸i b¾t ®Çu bµo chÕ D­îc th¶o, b¹n h·y <color=yellow>quay l¹i<color> sau. <enter><enter>";

local str_06 = "S­ th¸i bŞ tróng ¸m khİ rÊt lîi h¹i, kh«ng thÓ më miÖng nãi chuyÖn. B¹n ®µnh ph¶i quay vÒ gÆp <color=yellow>Long Ngò Gia<color> phôc mÖnh.<enter><enter>";

local str_07 = "B¹n ®· hoµn thµnh nhiÖm vô ThŞ Lang Chi Tö.<pic=59><enter><enter>";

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


-- ¿ØÉßÈËÖ®ÃØµÄĞÅÏ¢Êä³ö
function MasterInfo_02()

local strMain = {MSG_TITLE.."<color=green>MËt tŞch kh«ng chÕ ng­êi r¾n<color><enter><enter>"};

local str_01 = "Ngò Gia cho b¹n biÕt, TŞnh Nh¹c S­ th¸i ®· bŞ tróng ®éc. Bµ ta chuyÓn lêi lo¹i ®éc xµ h¹i chÕt ThŞ Lang   chØ cã Miªu C­¬ng Xµ Gia téc míi cã thÓ khèng chÕ, b¹n h·y ®i <color=yellow>§¹i Lı<color> t×m <color=yellow>Trµ s­ <color> [<color=red>188<color>/<color=red>198<color>] hái th¨m t×nh h×nh.<enter><enter>";

local str_02 = "Trµ s­ gióp b¹n ®iÒu tra lai lŞch cña 'Bİ Háa Chi Nh·n'. ¤ng ta hy väng b¹n ®em vµi phong th­ tuyÖt bót th«ng qua <color=yellow>DŞch quan<color> cña DŞch tr¹m, ®Õn <color=yellow>Phong Kú<color>, <color=yellow>S¬n ThÇn miÕu<color> vµ <color=yellow>Thiªn B¶o khè<color> ®­a cho ng­êi nha cña «ng ta. <enter><enter>";

local str_03 = "DŞch quan biÕt chuyÖn, dÆn b¹n lËp tøc ®­a th­:<enter><enter>";

local str_04 = "DŞch quan cho b¹n biÕt, b¹n ®· göi th­ t¹i DŞch tr¹m, h·y quay vÒ b¸o víi <color=yellow>Trµ s­<color>.<enter><enter>";

local str_05 = "Hay lµ quay vÒ t×m <color=yellow>Long Ngò<color> th­¬ng l­îng.<enter><enter>";

local str_06 = "B¹n ®· hoµn thµnh nhiÖm vô khèng chÕ ng­êi r¾n.<pic=59><enter><enter>";

local strPass_01 = "NhiÖm vô giao th­ Phong Kú: <color=yellow>ch­a hoµn thµnh<color><enter>";
local strPass_02 = "NhiÖm vô giao th­ S¬n ThÇn miÕu: <color=yellow>ch­a hoµn thµnh<color><enter>";
local strPass_03 = "NhiÖm vô giao th­ Thiªn B¶o Khè: <color=yellow>ch­a hoµn thµnh<color><enter><enter>";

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
			strPass_01= "NhiÖm vô giao th­ Phong Kú: <color=green>®· hoµn thµnh<color><enter>";
		end;
		if nPassed_2==1 then
			strPass_02= "NhiÖm vô giao th­ S¬n ThÇn miÕu: <color=green>®· hoµn thµnh<color><enter>";
		end;
		if nPassed_3==1 then
			strPass_03= "NhiÖm vô ®­a th­ Thiªn B¶o Khè: <color=green>®· hoµn thµnh<color><enter><enter>";
		end;
		rawset(strMain, 2, str_03..strPass_01..strPass_02..strPass_03);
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


-- Öé±¦ÉÌÈËµÄĞÅÏ¢Êä³ö
function MasterInfo_03()

local strMain = {MSG_TITLE.."<color=green>Ch©u B¶o Th­¬ng Nh©n<color><enter><enter>"};

local str_01 = "Long Ngò cho b¹n biÕt, thi thÓ cña ThŞ Lang ®· ®­îc NghÜa qu©n kiÓm nghiÖm qua. Tay tr¸i cña «ng ta gi÷ 1 viªn B¶o th¹ch thÇn bİ, chuyÖn nµy cã liªn quan ®Õn Chu B¶o Th­¬ng Nh©n <color=yellow>§inh Lîi<color> ë L©m An. Cho nªn Ngò Gia b¶o b¹n ®Õn t×m <color=yellow>§inh Lçi<color> em cña §inh Lîi [<color=red>179<color>/<color=red>202<color>] hái th¨m tin tøc.<enter><enter>";

local str_02 = "§inh Lçi cho biÕt, §inh Lîi trªn ®­êng tõ Thiªn Tróc trë vÒ bŞ ®¸m S¬n tÆc b¾t ®i, muèn cøu huynh ta ra mét lµ ph¶i tr¶ mét kho¶n tiÒn chuéc rÊt lín, hai lµ x«ng vµo <color=yellow>Tö Hµ LÜnh<color>!<enter><enter>";

local str_03 = "Môc tiªu cøu ng­êi ë Tö Hµ LÜnh lµ:<enter><enter>"..
			   "tiªu diÖt 50 tªn Th­¬ng binh NhÊt PhÈm §­êng: <enter>B¹n ®· tiªu diÖt<color=yellow>"..GetPartnerTask(20).."<color> tªn Th­¬ng binh<enter><enter>"..
			   "tiªu diÖt 30 tªn Cung binh NhÊt PhÈm §­êng: <enter>B¹n ®· tiªu diÖt ®­îc<color=yellow>"..GetPartnerTask(21).."<color> tªn Cung binh<enter><enter>"..
			   "tiªu diÖt 3 tªn §¸i §ao T­íng LÜnh: <enter>B¹n ®· tiªu diÖt<color=yellow>"..GetPartnerTask(22).."<color> tªn §¸i §ao T­íng LÜnh<enter><enter>"..
			   "Vµo trËn Viªn Vò trËn tiªu diÖt ¶nh S¸t, §ao NhËn, Th­¬ng   Nha, 2 vŞ trong Tr¹i Y, lÊy thñ cÊp cña bän chóng míi cøu ®­îc §inh Lîi. §inh Lîi bŞ bän chóng giam t¹i ng«i nhµ tre trong Viªn Vò trËn.<enter><enter>";

local str_04 = "B¹n ®· hoµn thµnh tÊt c¶ c¸c môc tiªu, ®Õn ®èi tho¹i víi <color=yellow>§inh Lîi<color>, cøu anh ta ra.<enter><enter>";

local str_05 = "B¹n cøu tho¸t §inh Lîi, ®Õn L©m An gÆp <color=yellow>§inh Lçi<color> phôc mÖnh.<enter><enter>";

local str_06 = "Huynh ®Ö hä §inh høa sÏ gi¸m ®Şnh B¶o th¹ch giïm b¹n, sau ®ã vÒ gÆp <color=yellow>Ngò Gia<color> phôc mÖnh.<enter><enter>";

local str_07 = "B¹n ®· hoµn thµnh nhiÖm vô cña Ch©u B¶o Th­¬ng Nh©n.<pic=59><enter><enter>";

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


-- Òì×åÎäÊ¿µÄĞÅÏ¢Êä³ö
function MasterInfo_04()

local strMain = {MSG_TITLE.."<color=green>Vâ sÜ dŞ téc <color><enter><enter>"};

local str_01 = "Long Ngò nãi, §inh Lîi ë L©m An cã 1 bøc th­, trong th­ nãi trªn c¸nh tay cña ThŞ Lang ®· chÕt ®i cã 2 viªn B¶o th¹ch. Mét viªn ®· ®­îc Th­¬ng nh©n hä V­¬ng mua råi, ng­êi nµy ë <color=yellow>B¸ch Hoa Cèc<color>. Xem ra, bİ mËt c¸i chÕt cña ThŞ Lang s¾p ®­îc s¸ng tá. B¹n h·y ®i B¸ch Hoa Cèc mét chuyÕn, t×m V­¬ng NhÊt hái th¨m tin tøc.<enter><enter>";

local str_02 = "Xem ra kh«ng ®¸nh b¹i tõng ng­êi mét trong V­¬ng Gia B¶o th× kh«ng thÓ moi ®­îc tin tøc g× tõ V­¬ng NhÊt. MÊy ng­êi ®ã lµ: <color=yellow>L­¬ng Miªu Miªu<color>, <color=yellow>L­u TiÕu Kho¸t<color>, <color=yellow>Lı Tinh<color>, <color=yellow>Béi C«ng tö<c";

local str_03 = "Sau khi ®¸nh b¹i 5 ng­êi, b¹n nhËn ®­îc Thiªn H¹ anh hïng thiÕp tõ tay V­¬ng NhÊt! Hãa ra tÊt c¶ lµ v× tÊm thiÖp nµy. Rèt cuéc, cßn cã bİ mËt g× ë phİa sau? Xem ra ®µnh ph¶i trë vÒ t×m <color=yellow>Long Ngò<color>.<enter><enter>";

local str_04 = "B¹n ®· hoµn thµnh nhiÖm vô Hoµng Kim cña Vâ sÜ dŞ téc!<pic=59><enter><enter>";

local PARID_MASTER04_BOSS_01 = 25;  -- Á»Ã¨Ã¨
local PARID_MASTER04_BOSS_02 = 26;  -- ÀîĞÉ
local PARID_MASTER04_BOSS_03 = 27;  -- Åå¹«×Ó
local PARID_MASTER04_BOSS_04 = 28;  -- ÌÆÓã


	if GetMasterTaskState(PARID_TASK_MASTER_004)==0 then
		return {};
	end

	if GetMasterTaskState(PARID_TASK_MASTER_004)>0 then
		rawset(strMain, 2, str_01);
	end;
	
	-- ÕâÀï½ø¶ÈÎª 0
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


-- Òş²ØÈÎÎñµÄĞÅÏ¢Êä³ö
function MasterInfo_05()

local strMain = {MSG_TITLE.."<color=green>NhiÖm vô KiÕm Hoµng B¸ch Hoa Cèc<color><enter><enter>"};

local str_01 = "KiÕm Hoµng muèn b¹n hoµn thµnh nhiÖm vô luyÖn cÊp <color=yellow>§ång hµnh<color> trong <color=yellow>15 ngµy<color>, míi cã thÓ häc mét m«n tuyÖt kü cña y.<enter><enter>"..
			   "B¹n ®· hoµn thµnh<color=yellow>"..GetPartnerTask(68).."<color> nhiÖm vô luyÖn cÊp §ång hµnh cña ngµy.";

local str_02 = "B¹n ®· hoµn thµnh nhiÖm vô cña KiÕm Hoµng giao cho, lÊy ®­îc 1 cuèn kü n¨ng §ång hµnh.<pic=59><enter><enter>";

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


-- ÊÌÀÉÖ®ËÀµÄĞŞÁ·ÈÎÎñĞÅÏ¢Êä³ö
function RewindInfo_01()

local nItem_01 = GetPartnerTask(33);
local nItem_02 = GetPartnerTask(34);
local nItem_03 = GetPartnerTask(35);
local nItem_04 = GetPartnerTask(36);
local nItem_05 = GetPartnerTask(37);


local strMain = {MSG_TITLE.."<color=green>ThŞ Lang Chi Tö<color><enter><enter>"};

local str_01 = "Long Ngò giao cho b¹n 1 sø mÖnh thÇn bİ, ®Õn Nam Nh¹c trÊn t×m d©n trong trÊn ®iÒu tra nguyªn nh©n c¸i chÕt cña ThŞ Lang.<enter>";

local str_02 = "§èi tho¹i víi d©n trong trÊn, b¹n biÕt ®­îc tù miÕu trong trÊn cã 1 vŞ S­ th¸i, bµ ta biÕt ®­îc vµi chuyÖn.<enter>";

local str_03 = "TŞnh Nh¹c S­ th¸i cho b¹n biÕt, thuèc gi¶i ®éc cña Kim TiÒn Xµ ph¶i vµo S¬n TÆc ®éng míi lÊy ®­îc. Thæ phØ trong ®éng nh­ m©y, b¹n muèn lÊy ®­îc thuèc gi¶i th×:<enter>"..
			   "LÊy ®­îc 5 c©y §Şa Hoµng Th¶o tõ S¬n TÆc thÇn bİ: <enter>B¹n ®· lÊy ®­îc<color=yellow>"..GetPartnerTask(33).."<color> c©y<enter><enter>"..
			   "LÊy 5 c©y Phİ DiÖp tõ S¬n tÆc bµ bµ: <enter>HiÖn b¹n ®· lÊy ®­îc <color=yellow>"..GetPartnerTask(34).."<color> c©y<enter><enter>"..
			   "Vµo ®éng tiªu diÖt 2 tªn T¶ Tr¹i chñ vµ H÷u Tr¹i chñ gi÷ ch×a khãa, lÊy ®­îc 2 m¶nh chiÕc ch×a khãa.<enter><enter>"..
			   "§Õn cæng Nam Nh¹c trÊn ë gi÷a b¶n ®å, t×m ng­êi më khãa dïng ch×a kh¸ më cöa. LÊy ®­îc tõ tay Vua S¬n tÆc mét chiÕc NhiÔm Gi¸p Cèt.<enter><enter>";
			   
local str_04 = "B¹n ®· lÊy ®ñ D­îc th¶o, quay vÒ t×m TŞnh Nh¹c S­ th¸i.<enter><enter>";

local str_05 = "S­ th¸i b¾t ®Çu bµo chÕ thuèc, b¹n h·y quay l¹i sau!<enter><enter>";

local str_06 = "S­ th¸i bŞ tróng lo¹i ¸m khİ rÊt lîi h¹i, kh«ng thÓ më miÖng nãi chuyÖn. Xem ra tr­íc tiªn b¹n h·y quay vÒ gÆp Long Ngò phôc mÖnh.<enter><enter>";

local str_07 = "B¹n ®· hoµn thµnh nhiÖm vô ThŞ Lang Chi Tö, nhiÖm vô cña b¹n h«m nay ®· hoµn thµnh<color=yellow>"..GetPartnerTask(ARY_REWIND_NUM[1]).."<color> lÇn nhiÖm vô nµy.<pic=59><enter><enter><enter>";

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


-- Öé±¦ÉÌÈËĞŞÁ¶ÈÎÎñµÄĞÅÏ¢Êä³ö
function RewindInfo_03()

local strMain = {MSG_TITLE.."<color=green>Ch©u B¶o Th­¬ng Nh©n<color><enter><enter>"};

local str_01 = "Long Ngò cho b¹n biÕt, thi thÓ cña ThŞ Lang ®· ®­îc NghÜa qu©n kiÓm nghiÖm qua. Tay tr¸i cña «ng ta gi÷ 1 viªn B¶o th¹ch thÇn bİ, chuyÖn nµy cã liªn quan ®Õn Chu B¶o Th­¬ng Nh©n <color=yellow>§inh Lîi<color> ë L©m An. Cho nªn Ngò Gia b¶o b¹n ®Õn t×m <colo";

local str_02 = "§inh Lçi cho biÕt, §inh Lîi trªn ®­êng tõ Thiªn Tróc trë vÒ bŞ ®¸m S¬n tÆc b¾t ®i, muèn cøu huynh ta ra mét lµ ph¶i tr¶ mét kho¶n tiÒn chuéc rÊt lín, hai lµ x«ng vµo <color=yellow>Tö Hµ LÜnh<color>!<enter><enter>";

local str_03 = "Môc tiªu cøu ng­êi ë Tö Hµ LÜnh lµ:<enter><enter>"..
			   "tiªu diÖt 50 tªn Th­¬ng binh NhÊt PhÈm §­êng: <enter>B¹n ®· tiªu diÖt<color=yellow>"..GetPartnerTask(20).."<color> tªn Th­¬ng binh<enter><enter>"..
			   "tiªu diÖt 30 tªn Cung binh NhÊt PhÈm §­êng: <enter>B¹n ®· tiªu diÖt ®­îc<color=yellow>"..GetPartnerTask(21).."<color> tªn Cung binh<enter><enter>"..
			   "tiªu diÖt 3 tªn §¸i §ao T­íng LÜnh: <enter>B¹n ®· tiªu diÖt<color=yellow>"..GetPartnerTask(22).."<color> tªn §¸i §ao T­íng LÜnh<enter><enter>"..
			   "Vµo trËn Viªn Vò trËn tiªu diÖt ¶nh S¸t, §ao NhËn, Th­¬ng   Nha, 2 vŞ trong Tr¹i Y, lÊy thñ cÊp cña bän chóng míi cøu ®­îc §inh Lîi. §inh Lîi bŞ bän chóng giam t¹i ng«i nhµ tre trong Viªn Vò trËn.<enter><enter>";

local str_04 = "B¹n ®· hoµn thµnh tÊt c¶ môc tiªu, ®Õn ®èi tho¹i víi §inh Lîi cøu anh ta ®i.<enter><enter>";

local str_05 = "B¹n ®· cøu tho¸t §inh Lîi, ®Õn L©m An gÆp §inh Lçi phôc mÖnh.<enter><enter>";

local str_06 = "Huynh ®Ö hä §inh høa sÏ gi¸m ®Şnh B¶o th¹ch giïm b¹n, sau ®ã quay l¹i t×m Ngò Gia phôc mÖnh.<enter><enter>";

local str_07 = "B¹n ®· hoµn thµnh nhiÖm vô Ch©u B¶o Th­¬ng Nh©n, b¹n ®· hoµn thµnh tÊt c¶ c¸c nhiÖm vô<color=yellow>"..GetPartnerTask(ARY_REWIND_NUM[3]).."<color> nhiÖm vô lÇn nµy.<pic=59><enter><enter>";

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


-- Òì×åÎäÊ¿ĞŞÁ¶ÈÎÎñµÄĞÅÏ¢Êä³ö
function RewindInfo_04()

local strMain = {MSG_TITLE.."<color=green>Vâ sÜ dŞ téc <color><enter><enter>"};

local str_01 = "Long Ngò nãi, §inh Lîi ë L©m An cã 1 bøc th­, trong th­ nãi trªn c¸nh tay cña ThŞ Lang ®· chÕt ®i cã 2 viªn B¶o th¹ch. Mét viªn ®· ®­îc Th­¬ng nh©n hä V­¬ng mua råi, ng­êi nµy ë <color=yellow>B¸ch Hoa Cèc<color>. Xem ra, bİ mËt c¸i chÕt cña ThŞ Lang s¾p ®­îc s¸ng tá. B¹n h·y ®i B¸ch Hoa Cèc mét chuyÕn, t×m V­¬ng NhÊt hái th¨m tin tøc.<enter><enter>";

local str_02 = "Sau khi ®¸nh b¹i 5 ng­êi, b¹n nhËn ®­îc Thiªn H¹ anh hïng thiÕp tõ tay V­¬ng NhÊt! Hãa ra tÊt c¶ lµ v× tÊm thiÖp nµy. Rèt cuéc, cßn cã bİ mËt g× ë phİa sau? Xem ra ®µnh ph¶i trë vÒ t×m <color=yellow>Long Ngò<color>.<enter><enter>";

local str_03 = "Sau khi ®¸nh b¹i 5 ng­êi, b¹n nhËn ®­îc Thiªn H¹ anh hïng thiÕp tõ tay V­¬ng NhÊt! Hãa ra tÊt c¶ lµ v× tÊm thiÖp nµy. Rèt cuéc, cßn cã bİ mËt g× ë phİa sau? Xem ra ®µnh ph¶i trë vÒ t×m <color=yellow>Long Ngò<color>.<enter><enter>";

local str_04 = "B¹n ®· hoµn thµnh nhiÖm vô luyÖn cÊp cña Vâ sÜ dŞ téc<color=yellow>"..GetPartnerTask(ARY_REWIND_NUM[4]).."<color> nhiÖm vô lÇn nµy.<pic=59><enter><enter>";

	if GetRewindTaskState(PARID_TASK_REWIND_004)==0 then
		return {};
	end;

	if GetRewindTaskState(PARID_TASK_REWIND_004)>0 then
		rawset(strMain, 2, str_01);
	end;
	
	-- ÕâÀï½ø¶ÈÎª 0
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


-- »ñÈ¡Í¬°éµÄÈÎÎñ±äÁ¿
-- ´«Èë²ÎÊı£ºint:nTaskID ÈÎÎñ±äÁ¿ºÅ
function GetPartnerTask(nTaskID)

	local partnerindex,partnerstate = PARTNER_GetCurPartner();       --»ñµÃÕÙ»½³öÍ¬°éµÄindex,Í¬°é×´Ì¬ÎªÕÙ³ö»òÎª²»ÕÙ³ö
	local NpcCount = PARTNER_Count();
	
	-- Èç¹ûÃ»ÓĞ´øÍ¬°é»òÕßÃ»ÓĞÕÙ»½Í¬°éÔòÖ±½Ó·µ»Ø nil
	if NpcCount==0 or partnerindex<1 then return nil; end;
	
	return PARTNER_GetTaskValue(partnerindex, nTaskID);
	
end;



-- »ñÈ¡Ö÷Ïß¾çÇéÈÎÎñµÄ½øÕ¹×´Ì¬
-- ´«Èë²ÎÊı£ºint:nMaster µÚ¼¸ÌõÖ÷Ïß
-- ·µ»ØÖµ£ºint:State ÈÎÎñµÄ×´Ì¬
function GetMasterTaskState(nMaster)

	local partnerindex,partnerstate = PARTNER_GetCurPartner();       --»ñµÃÕÙ»½³öÍ¬°éµÄindex,Í¬°é×´Ì¬ÎªÕÙ³ö»òÎª²»ÕÙ³ö
	local NpcCount = PARTNER_Count();
	
	-- Èç¹ûÃ»ÓĞ´øÍ¬°é»òÕßÃ»ÓĞÕÙ»½Í¬°éÔòÖ±½Ó·µ»Ø nil
	if NpcCount==0 or partnerindex<1 then return nil; end;
	
	return PARTNER_GetTaskValue(partnerindex, nMaster);

end;



-- »ñÈ¡Ö÷ÏßĞŞÁ¶ÈÎÎñµÄ½øÕ¹×´Ì¬
-- ´«Èë²ÎÊı£ºint:nRewind µÚ¼¸ÌõÖ÷Ïß
-- ·µ»ØÖµ£ºint:State ÈÎÎñµÄ×´Ì¬
function GetRewindTaskState(nRewind)

	local partnerindex,partnerstate = PARTNER_GetCurPartner();       --»ñµÃÕÙ»½³öÍ¬°éµÄindex,Í¬°é×´Ì¬ÎªÕÙ³ö»òÎª²»ÕÙ³ö
	local NpcCount = PARTNER_Count();
	
	-- Èç¹ûÃ»ÓĞ´øÍ¬°é»òÕßÃ»ÓĞÕÙ»½Í¬°éÔòÖ±½Ó·µ»Ø nil
	if NpcCount==0 or partnerindex<1 then return nil; end;
	
	return PARTNER_GetTaskValue(partnerindex, nRewind);

end;



-- »ñÈ¡Í¬°éµÄÈÎÎñ±äÁ¿
-- ´«Èë²ÎÊı£ºint:nTaskID ÈÎÎñ±äÁ¿ºÅ
function GetPartnerTask(nTaskID)

	local partnerindex,partnerstate = PARTNER_GetCurPartner();       --»ñµÃÕÙ»½³öÍ¬°éµÄindex,Í¬°é×´Ì¬ÎªÕÙ³ö»òÎª²»ÕÙ³ö
	local NpcCount = PARTNER_Count();
	
	-- Èç¹ûÃ»ÓĞ´øÍ¬°é»òÕßÃ»ÓĞÕÙ»½Í¬°éÔòÖ±½Ó·µ»Ø nil
	if NpcCount==0 or partnerindex<1 then return nil; end;
	
	return PARTNER_GetTaskValue(partnerindex, nTaskID);
	
end;


-- ½«Ò»¶ÑÊı×éºÏ²¢³ÉÒ»¸öÊı×é
function ConnectArray(...)

local nNum = getn(arg); -- »ñÈ¡´«Èë²ÎÊıµÄÊıÁ¿
local aryReturn = {};   -- ×îºóÕûºÏµÄÊı×é
local i, j = 0;
	
	-- ¼ì²éÃ¿¸ö´«Èë²ÎÊıµÄºÏ·¨ĞÔ
	-- for i=1, nNum do if type(arg[i])~="table" then return nil; end; end;
	
	-- Èç¹ûÖ»ÓĞÒ»¸öÊı×éÔòÖ±½Ó·µ»Ø
	-- if arg==1 then return arg; end;
	
	for i=1, nNum do
		for j=1, getn(arg[i]) do
			tinsert(aryReturn, arg[i][j]);
		end;
	end;
	
	return aryReturn;
	
end;
