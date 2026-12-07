cheats = {
  [1] = "MASHINA",
	[2] = "SAKHAR",
	[3] = "SPUTNIK"
}

function mischa_cheatcodes(m, msg)
  msg = string.upper(msg)
	
	if m.playerIndex == 0 then
	
	  if (msg == "MASHINA") then
		  djui_popup_create("Cheat Code of Mischa: \nKart.", 2)
			set_mario_action(m, ACT_MISCHA_KART, 0)
	  end
		
		if (msg == "SAKHAR") then
		  djui_popup_create("Cheat Code of Mischa: \nSugar Rush", 2)
		  spawn_non_sync_object(id_bhvMario, E_MODEL_NONE, m.pos.x, m.pos.y, m.pos.z, function(o) o.oBehParams = m.marioObj.oBehParams end)
		end
		
		if (msg == "SPUTNIK") then
		
			if (MISCHA_GRAVITY > 2) then
			  djui_popup_create("Cheat Code of Mischa: \nMoon Gravity", 2)
			  MISCHA_GRAVITY = 1
			else
			  djui_popup_create("Cheat Code of Mischa: \nEarth Gravity", 2)
			  MISCHA_GRAVITY = 2.5
			end
			
		end
		
	end
	
	for i, v in pairs(cheats) do
	  if v == msg then return false end
	end
	
end