function showmessengerdesc(nTaskIdx, nTaskGenre) --闯关任务之信使任务
	Uworld1201 = GetTask(1201)
	Uworld1202 = GetTask(1202)
	Uworld1203 = GetTask(1203)
	Uworld1204 = GetTask(1204)
	Uworld1205 = GetTask(1205)
	Uworld1206 = GetTask(1206)
	Uworld1207 = GetTask(1207)
	Uworld1208 = GetTask(1208)
	Uworld1209 = GetTask(1209)
	Uworld1210 = GetTask(1210)
	Uworld1211 = GetTask(1211)
	Uworld1212 = GetTask(1212)
	Uworld1213 = GetTask(1213)
	Uworld1214 = GetTask(1214)
	Uworld1215 = GetTask(1215)
	Uworld1216 = GetTask(1216)
	Uworld1218 = GetTask(1218)
	
	NewTask_TaskTextOut(nTaskGenre, "<color=orange>闯关任务之信使任务:<color>")
	NewTask_TaskTextOut(nTaskGenre, "你在风之骑地图中累积触碰的标志为："..Uworld1208)
	NewTask_TaskTextOut(nTaskGenre, "你在山神庙地图中累积干掉的刀妖为："..Uworld1209)
	NewTask_TaskTextOut(nTaskGenre, "你在千宝库地图中累积开启的宝箱为："..Uworld1210)
	NewTask_TaskTextOut(nTaskGenre, "你目前的信使积分为："..Uworld1205)
	NewTask_TaskTextOut(nTaskGenre, "  <enter>")
	
	if ( Uworld1204 ~= 0 ) then
			NewTask_TaskTextOut(nTaskGenre, "你已经接到了信使任务,如果你是在今天接到的任务，那么你还剩下的任务时间是<color=red>"..GetTask(1222).."<color>秒。")
			
		if ( Uworld1201 ~= 0 ) then -- 风之骑任务
			if ( Uworld1201 == 10 ) then
				NewTask_TaskTextOut(nTaskGenre, "你可以去找<color=red>车夫<color>，从他那里经过进入快捷地图<color=red>风之骑<color>到达送信地点。")
				NewTask_TaskTextOut(nTaskGenre, "<enter>")
			elseif ( Uworld1201 == 20 ) then
				NewTask_TaskTextOut(nTaskGenre, "你在该关卡需要触碰<color=red>5枚斥候标志<color>便可顺利通过。当然，你可以自由选择留在本关的时间，只要在规定时限内通过，并将信笺交到目标城市驿官处即可。")
				NewTask_TaskTextOut(nTaskGenre, "<enter>")
			elseif ( Uworld1201 == 30 ) then
				NewTask_TaskTextOut(nTaskGenre, "你已<color=red>达到<color>本关的过关要求，请尽快与信使联系。")
				NewTask_TaskTextOut(nTaskGenre, "<enter>")
			end
			NewTask_TaskTextOut(nTaskGenre, "你需要触碰<color=red>5枚斥候标志<color>，目前你已触发了<color=red>"..Uworld1207.."<color>枚")
		end
		
		if ( Uworld1202 ~= 0 ) then -- 山神庙任务
			if ( Uworld1202 == 10 ) then
				NewTask_TaskTextOut(nTaskGenre, "你可以去找<color=red>车夫<color>，从他那里经过进入快捷地图<color=red>山神庙<color>到达送信地点。")
				NewTask_TaskTextOut(nTaskGenre, "<enter>")
			elseif ( Uworld1202 == 20 ) then
				NewTask_TaskTextOut(nTaskGenre, "你在该关卡需要干掉<color=red>两名刀妖<color>便可顺利通过。当然，你可以自由选择留在本关的时间，只要在规定时限内通过，并将信笺交到目标城市驿官处即可。")
				NewTask_TaskTextOut(nTaskGenre, "<enter>")
			elseif ( Uworld1202 == 30 ) then
				NewTask_TaskTextOut(nTaskGenre, "你已<color=red>达到<color>本关的过关要求，请尽快与信使联系。")
				NewTask_TaskTextOut(nTaskGenre, "<enter>")
			end
			NewTask_TaskTextOut(nTaskGenre, "你需要干掉<color=red>两名刀妖<color>，目前你已杀死了<color=red>"..Uworld1207.."<color>名")
		end
		
		if ( Uworld1203 ~= 0 ) then -- 千宝库任务
			if ( Uworld1203 == 10 ) then
				NewTask_TaskTextOut(nTaskGenre, "你可以去找<color=red>车夫<color>，从他那里经过进入快捷地图<color=red>千宝库<color>到达送信地点。")
				NewTask_TaskTextOut(nTaskGenre, "<enter>")
			elseif ( Uworld1203 == 20 ) then
				NewTask_TaskTextOut(nTaskGenre, "你在该关卡需要开启<color=red>三个宝箱<color>便可顺利通过。当然，你可以自由选择留在本关的时间，只要在规定时限内通过，并将信笺交到目标城市驿官处即可。")
				NewTask_TaskTextOut(nTaskGenre, "<enter>")
			elseif ( Uworld1203 == 30 ) then
				NewTask_TaskTextOut(nTaskGenre, "你已<color=red>达到<color>本关的过关要求，请尽快与信使联系。")
				NewTask_TaskTextOut(nTaskGenre, "<enter>")
			end
			NewTask_TaskTextOut(nTaskGenre, "你需要开启<color=red>三个宝箱<color>，目前你已开启了<color=red>"..Uworld1207.."<color>个")
		end
	end
	
	NewTask_TaskTextOut(nTaskGenre, "  <enter>")
	NewTask_TaskTextOut(nTaskGenre, "<color=orange>闯关任务之时间的挑战:<color>")
	
	local Uworld1551 = GetTask(1551);		-- 最后次参加日期
	local n_year = floor(Uworld1551 / 10000);
	local n_month = floor(mod(Uworld1551, 10000) / 100);
	local n_date = mod(Uworld1551, 100);
	if (n_date~= 0 and (n_year == 0 or n_month == 0)) then
		n_year = tonumber(date("%Y"));
		n_month = tonumber(date("%m"));
	elseif (Uworld1551 == 0) then
		NewTask_TaskTextOut(nTaskGenre, "你尚未参加过<color=orange>闯关任务之时间的挑战<color>。想不想要挑战自己的能力呢？带上3到7个好友，组队到各城市<color=orange>聂弑尘<color>处报名接受挑战吧！");
		return
	end
	
	local Uworld1550 = GetTask(1550);		-- 参加次数
	NewTask_TaskTextOut(nTaskGenre, format("进行挑战的日期：<color=orange>%d-%d-%d<color>", n_year, n_month, n_date));
	NewTask_TaskTextOut(nTaskGenre, format("完成挑战的次数：<color=orange>%d<color>", Uworld1550));
end