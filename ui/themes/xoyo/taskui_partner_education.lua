IncludeLib("FILESYS")
IncludeLib("PARTNER")

TabFile_Load( "\\settings\\task\\partner\\reward\\index_taskid.txt" , "taskindex");	 --获得同伴修练的表格


function showpartnerdesc(nTaskIdx, nTaskGenre) --同伴任务系统
--------------------------------------------------------------同伴修练任务------------------------------------------------------
	NewTask_TaskTextOut(nTaskGenre, "<color=red>欢迎你进入同伴任务界面:<color>")
	if ( GetTask(1237) ~= 0 ) then
		NewTask_TaskTextOut(nTaskGenre, "<color=red>你接到了同伴修练任务:<color>")
		local nRowCount = TabFile_GetRowCount("taskindex")
		for i=2, nRowCount do
			local real_taskid  = tonumber( TabFile_GetCell( "taskindex" ,i,"index_taskid"))
			if ( GetTask(1237) == real_taskid ) then
				local real_content   =	TabFile_GetCell( "taskindex" ,i , "index_content")
				NewTask_TaskTextOut(nTaskGenre, "你需要完成"..real_content.."的任务。你目前已经杀掉了"..GetTask(1236).."只。" )
				break
			end
		end
	else
		--local NpcCount = PARTNER_Count() 
		NewTask_TaskTextOut(nTaskGenre, "同伴修练任务已完成。")
		--if ( NpcCount ~= 0 ) then
			--for i=1,NpcCount do 
				--if (PARTNER_GetTaskValue(i,2) == 2) then
					--NewTask_TaskTextOut(nTaskGenre, "你已完成了"..GetTask(1241).."个同伴修练任务。可以回去领取奖励，也可以开启另一个修练卷轴了。" )
				--end		
			--end
		--end
	end	
	
-------------------------------------------------------------同伴教育任务---------------------------------------------------------
	if ( GetTask(1226) == 10 ) then
		NewTask_TaskTextOut(nTaskGenre, "<color=red>你接到了同伴教育任务:<color>")
		NewTask_TaskTextOut(nTaskGenre, "<color=yellow>同伴教育任务在卢青，唐影，黑白双煞，秋衣水几人处进行。你去找过谁了？:<color>")
		
		-------------------------------------------------卢青处-----------------------------------
		if ( GetTask(1227) == 10 ) then
			
			if ( GetTask(1232) == 255 ) and ( GetTask(1227) == 10 ) then
				NewTask_TaskTextOut(nTaskGenre, "你已经完成了所有武士处的任务，将草药带去给卢青。")
			else
				if ( GetBit(GetTask(1232),1) == 1 ) and ( GetBit(GetTask(1232),2) == 0 )  then
					NewTask_TaskTextOut(nTaskGenre, "完成了书生莫笑风处的对话，得到了草药。可以找莫笑风领取奖励了。")
				elseif ( GetBit(GetTask(1232),2) == 1 ) then
					NewTask_TaskTextOut(nTaskGenre, "奖励发放完毕。莫笑风处任务完成，可以去找其他武士拿药草了。")
				end
				
				if ( GetBit(GetTask(1232),3) == 1 )  and ( GetBit(GetTask(1232),4) == 0 )  then
					NewTask_TaskTextOut(nTaskGenre, "赌赢了与屠夫牛满满的猜谜游戏。得到了草药。可以找牛满满领取奖励。")
				elseif ( GetBit(GetTask(1232),4) == 1 ) then
					NewTask_TaskTextOut(nTaskGenre, "奖励发放完毕。牛满满处任务完成，可以去找其他武士拿药草了。")
				end
				
				if ( GetBit(GetTask(1232),5) == 1 )  and ( GetBit(GetTask(1232),6) == 0 )  then
					NewTask_TaskTextOut(nTaskGenre, "完成了采花公子小丁处的对话，得到了草药。可以找小丁领取奖励了。")
				elseif ( GetBit(GetTask(1232),6) == 1 ) then
					NewTask_TaskTextOut(nTaskGenre, "奖励发放完毕。小丁处任务完成，可以去找其他武士拿药草了。")
				end
			
				if ( GetBit(GetTask(1232),7) == 1 )  and ( GetBit(GetTask(1232),8) == 0 )  then
					NewTask_TaskTextOut(nTaskGenre, "赌赢了与可爱女侠云雀儿的猜枚游戏。得到了草药。可以找云雀儿领取奖励了。")
				elseif ( GetBit(GetTask(1232),8) == 1 ) then
					NewTask_TaskTextOut(nTaskGenre, "奖励发放完毕。云雀儿处任务完成，可以去找其他武士拿药草了。")
				end
			end
			
		elseif ( GetTask(1227) == 20 ) then
			NewTask_TaskTextOut(nTaskGenre, "<color=red>你已经完成了卢青处的学习，可以去找其他人了。<color>")
		end
		
		------------------------------------------唐影-------------------------------------
		if ( GetTask(1228) == 20 ) then
			NewTask_TaskTextOut(nTaskGenre, "<color=red>唐影处任务已完成。<color>")
		elseif ( GetTask(1228) == 8191 ) then
			NewTask_TaskTextOut(nTaskGenre, "唐影知道小秋衣马上回来的消息以后喜不自胜，告诉了你许多与同伴相关的秘密。你可以再次与他对话领取奖励了。<color>")
		elseif ( GetBit(GetTask(1228),13) == 1 ) then
			NewTask_TaskTextOut(nTaskGenre, "唐秋衣说你可以回去找他父亲了。他随后就回来。")
		elseif ( GetBit(GetTask(1228),12) == 1 ) then
			NewTask_TaskTextOut(nTaskGenre, "小秋衣说卓叔叔不陪他玩了。你好言相劝，他总算答应了回去。再次和他对话领取奖励吧。")
		elseif ( GetBit(GetTask(1228),11) == 1 ) then
			NewTask_TaskTextOut(nTaskGenre, "卓非凡说山后有个小孩可能是唐秋衣，过去看看吧。")
		elseif ( GetBit(GetTask(1228),10) == 1 ) then
			NewTask_TaskTextOut(nTaskGenre, "卓非凡非常奇怪的对话让人感觉有什么事情刺激，使得他发了疯。再与他对话，看看他有什么奖励给你吧。<color>")
		elseif ( GetTask(1228) == 511 ) then
			NewTask_TaskTextOut(nTaskGenre, "机关人处对话已结束，可以去找怪人卓非凡对话一试究竟了。")
		elseif ( GetBit(GetTask(1228),1) == 1 ) then
			NewTask_TaskTextOut(nTaskGenre, "唐影让你去右边一个神秘的通道里救出他的儿子唐秋衣。")
			
			if ( GetBit(GetTask(1228),2) == 1 )  and ( GetBit(GetTask(1228),3) == 0 )  then
				NewTask_TaskTextOut(nTaskGenre, "完成机关人1处问题，再次与它对话领奖。")
			elseif ( GetBit(GetTask(1228),3) == 1 ) then
				NewTask_TaskTextOut(nTaskGenre, "领取了机关人1处的奖励，可以与其他机关人对话了。")
			end
				
			if ( GetBit(GetTask(1228),4) == 1 ) and ( GetBit(GetTask(1228),5) == 0 )  then
				NewTask_TaskTextOut(nTaskGenre, "完成机关人2处问题，再次与它对话领奖。")
			elseif ( GetBit(GetTask(1228),5) == 1 ) then
				NewTask_TaskTextOut(nTaskGenre, "领取了机关人2处的奖励，可以与其他机关人对话了。")
			end
				
			if ( GetBit(GetTask(1228),6) == 1 ) and ( GetBit(GetTask(1228),7) == 0 )  then
				NewTask_TaskTextOut(nTaskGenre, "完成机关人3处问题，再次与它对话领奖。")
			elseif ( GetBit(GetTask(1228),7) == 1 ) then
				NewTask_TaskTextOut(nTaskGenre, "领取了机关人3处的奖励，可以与其他机关人对话了。")
			end
				
			if ( GetBit(GetTask(1228),8) == 1 ) and ( GetBit(GetTask(1228),9) == 0 )  then
				NewTask_TaskTextOut(nTaskGenre, "完成机关人4处问题，再次与它对话领奖。")
			elseif ( GetBit(GetTask(1228),9) == 1 ) then
				NewTask_TaskTextOut(nTaskGenre, "领取了机关人4处的奖励，可以与其他机关人对话了。")
			end
		end
		
		------------------------------------------------白煞-------------------------------------------
			if ( GetTask(1229) == 20 ) then
				NewTask_TaskTextOut(nTaskGenre, "<color=red>白煞处任务已完成。<color>")
			elseif ( GetTask(1229) == 31 ) then
				NewTask_TaskTextOut(nTaskGenre, "可以回去找白煞对话了。")
			elseif (  GetBit(GetTask(1229),1) == 1 ) then
				NewTask_TaskTextOut(nTaskGenre, "白煞让你去云中镇南面的三道士塔和谢寡妇牌坊找他的两位徒弟。")
				
				if (  GetBit(GetTask(1229),2) == 1 ) and  (  GetBit(GetTask(1229),3) == 0 ) then
					NewTask_TaskTextOut(nTaskGenre, "热心的白煞弟子曲万告诉了你许多与同伴相关的知识。你可以再次与他对话领取奖励了。")
				elseif (  GetBit(GetTask(1229),3) == 1 ) then
					NewTask_TaskTextOut(nTaskGenre, "曲万处对话已经结束。可以去找白煞的另一位弟子谢清儿了。她在谢寡妇牌坊那里。")
				end
				
				if (  GetBit(GetTask(1229),4) == 1 ) and  (  GetBit(GetTask(1229),5) == 0 ) then
					NewTask_TaskTextOut(nTaskGenre, "谢清儿是个坚强的女孩子。她依然在这世间挣扎着，绝不屈服于命运。相信你也会如此吧，再次于她对话领取奖励吧。")
				elseif (  GetBit(GetTask(1229),5) == 1 ) then
					NewTask_TaskTextOut(nTaskGenre, "谢清儿处任务结束，可以去找白煞的另一位弟子门神曲万了。他在三道士塔等你。")
				end
			end
			
			-------------------------------------------黑煞----------------------------------
			if ( GetTask(1230) == 20 ) then
				NewTask_TaskTextOut(nTaskGenre, "<color=red>黑煞处任务已完成。<color>")
			elseif ( GetTask(1230) == 16 ) then
				NewTask_TaskTextOut(nTaskGenre, "黑煞虽然极端严厉，但是赏罚分明。再次领取了奖励后，你该和他对话告别了。")
			elseif ( GetTask(1230) == 15 ) then
				NewTask_TaskTextOut(nTaskGenre, "搞定了沙袋，可以回去找老爷子对话咯。")
			elseif ( GetTask(1230) == 14 ) then
				NewTask_TaskTextOut(nTaskGenre, "老爷子让你在校武场里打沙袋。看来不打一定次数是交不了差了。")	
			elseif ( GetTask(1230) == 13 ) then
				NewTask_TaskTextOut(nTaskGenre, "老爷子很高兴，给了你一本神秘的秘籍《南冥三段击》。再次与他对话，看他还有什么考验吧。")			
			elseif ( GetTask(1230) == 12 ) then
				NewTask_TaskTextOut(nTaskGenre, "成功获得了秘籍，你可以去找黑煞回话了。")	
			elseif ( GetTask(1230) == 10 ) then
				NewTask_TaskTextOut(nTaskGenre, "老爷子让你从校武场找出携带他秘籍的徒弟来。")	
			end
			
			
			------------------------------------------秋衣水-----------------------------------------
			if ( GetTask(1231) == 20 ) then
				NewTask_TaskTextOut(nTaskGenre, "<color=red>秋衣水处任务已完成。<color>")
			elseif ( GetTask(1231) == 18 ) then
				NewTask_TaskTextOut(nTaskGenre, "龙八处任务已经完成，回去找秋大姐吧。")
			elseif ( GetTask(1231) == 17 ) then
				NewTask_TaskTextOut(nTaskGenre, "成功回答了龙八提出的问题，可以找他领奖了。")
			elseif ( GetTask(1231) == 16 ) then
				NewTask_TaskTextOut(nTaskGenre, "从龙八处领取了奖励，再看他有何话说。")	
			elseif ( GetTask(1231) == 15 ) then
				NewTask_TaskTextOut(nTaskGenre, "你已经完成了打木桩任务，请去与龙八对话。")			
			elseif ( GetTask(1231) == 10 ) then
				NewTask_TaskTextOut(nTaskGenre, "秋衣水让你去龙王台找一个叫龙八的男人获得修练卷轴，启动它并打木桩来学习修练方法了。<color>")	
			end
		elseif ( GetTask(1226) == 20 ) and (  GetBit(GetTask(1232),20) == 0 ) then		
			NewTask_TaskTextOut(nTaskGenre, "与剑皇弟子对话吧。")	
		elseif  ( GetTask(1226) == 20 ) and (  GetBit(GetTask(1232),20) == 1 ) then		
			NewTask_TaskTextOut(nTaskGenre, "成功回答了剑皇弟子的问题，可以找他领取奖励了。")	
	end

end