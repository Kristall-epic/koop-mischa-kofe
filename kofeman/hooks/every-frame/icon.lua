--unfortunately has to be regular hook and not cs hook, if not the icon will not move while not playing as mischa (-500 cool points)
function update_life_icon_anim()
  
  MISCHA_LIVES_ANIM_TIMER = MISCHA_LIVES_ANIM_TIMER + 1
	
  if (MISCHA_LIVES_ANIM_TIMER > 1) then
	
    MISCHA_LIVES_ANIM_TIMER = 0
    MISCHA_LIVES_ANIM = MISCHA_LIVES_ANIM + 1
		
		--he has 12 sprites (counting 0), loop back to 0 once the max is reached
    if (MISCHA_LIVES_ANIM > 11) then
      MISCHA_LIVES_ANIM = 0
    end
		
		charSelect.character_edit(CT_MISCHA, nil, nil, nil, nil, nil, nil, get_cur_mischa_icon())
		
  end
	
	if saveMischaScoreOnThisModAndNotCharacterSelect == true then
	  mod_storage_save_integer("MISCHA_TETRIS_SCORE", score)
		score = 0
		saveMischaScoreOnThisModAndNotCharacterSelect = false
	end
	
end

hook_event(HOOK_UPDATE, update_life_icon_anim)