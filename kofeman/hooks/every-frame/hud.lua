function mischa_hud()
  m = gMarioStates[0]
  djui_hud_set_resolution(RESOLUTION_N64)
  
  DIALOG_MARGIN_LEFT = djui_hud_get_screen_width()/2 - djui_hud_get_screen_width()/3
  DIALOG_WIDTH = djui_hud_get_screen_width()*(2/3)
  --[[
  if (not is_game_paused() and get_dialog_box_state() ~= 0 and MISCHA_DIALOG ~= true) then
    MISCHA_DIALOG = true
    curDialog = get_dialog_id()
    local txt = smlua_text_utils_dialog_get(curDialog).text or ""
    
    DIALOG_TEXT = txt
    DIALOG_GOAL = #txt
    DIALOG_CUR = 1
    
    curPos = gLakituState.pos
    curFocus = gLakituState.focus
    DIALOGUE_OFFSET = 192
  end
	]]
  
  if (MISCHA_TRANSITION == true) then
    MISCHA_TRANSITION_CURTAIN_SCALE = lerp(MISCHA_TRANSITION_CURTAIN_SCALE, 1.25, .075)
  
  else
    MISCHA_TRANSITION_CURTAIN_SCALE = lerp(MISCHA_TRANSITION_CURTAIN_SCALE, 0, .075)
  end
  
  render_mischa_hud()
  
  djui_hud_render_texture(TEX_CURTAIN, 0, -5, 2.05, MISCHA_TRANSITION_CURTAIN_SCALE*2)
  
  if (cam.pos.y < m.waterLevel and charSelect.get_options_status(MISCHA_KOFECAM) == 1) then
    djui_hud_set_color(32, 32, 192, 92)
    djui_hud_render_rect(-20, -20, djui_hud_get_screen_width() + 40, djui_hud_get_screen_height() + 40)
    djui_hud_reset_color()
  end
  
  if (MISCHA_DIALOG == true) then
    set_mario_action(m, ACT_READING_NPC_DIALOG, 0)
    set_mario_animation(m, CHAR_ANIM_IDLE_HEAD_CENTER)
    camera_freeze()
    
    intendedPos = {
      x = m.pos.x - 400*sins(m.faceAngle.y - 0x2000),
      y = m.pos.y + 300,
      z = m.pos.z - 400*coss(m.faceAngle.y - 0x2000),
    }
    
    intendedFocus = {
      x = m.pos.x + 250*sins(m.faceAngle.y),
      y = m.pos.y,
      z = m.pos.z + 250*coss(m.faceAngle.y),
    }
    
    curPos = {
      x = lerp(curPos.x, intendedPos.x, .1),
      y = lerp(curPos.y, intendedPos.y, .1),
      z = lerp(curPos.z, intendedPos.z, .1)
    }
    
    curFocus = {
      x = lerp(curFocus.x, intendedFocus.x, .1),
      y = lerp(curFocus.y, intendedFocus.y, .1),
      z = lerp(curFocus.z, intendedFocus.z, .1)
    }
    
    vec3f_copy(gLakituState.focus, curFocus)
    vec3f_copy(gLakituState.pos, curPos)
    
    DIALOGUE_OFFSET = lerp(DIALOGUE_OFFSET, 0, .1)
    
    DIALOG_TIMER = DIALOG_TIMER - 1
    
    if m.controller.buttonDown & Z_TRIG ~= 0 then
      DIALOG_TIMER = DIALOG_TIMER + 1
    end
    
    if (DIALOG_TIMER < 1 and DIALOG_CUR <= DIALOG_GOAL) then
      local curLetter = string.sub(DIALOG_TEXT, DIALOG_CUR, DIALOG_CUR)
      local debounce = 1
      local skip = 0
      
      if curLetter == "!" or curLetter == "." or curLetter == "," or curLetter == "?" then
        debounce = 15
      end
      
      if m.controller.buttonDown & A_BUTTON ~= 0 then
        skip = 2
        debounce = debounce/2
      end
      
      DIALOG_TIMER = debounce
      
      DIALOG_CUR = DIALOG_CUR + 1 + skip
      play_sound_with_freq_scale(SOUND_MENU_MESSAGE_APPEAR, m.marioObj.header.gfx.cameraToObject, math.random(3, 10)/5 + skip/2)
      
    end
    
    local visText = string.sub(DIALOG_TEXT, 0, DIALOG_CUR)
    
    local textBox = string_to_lines(visText, djui_hud_get_screen_width()*1.5)
    
    djui_hud_set_color(64, 64, 64, 128)
    
    djui_hud_render_rect(DIALOG_MARGIN_LEFT, djui_hud_get_screen_height()*(2/3) - 32 + DIALOGUE_OFFSET, DIALOG_WIDTH, djui_hud_get_screen_height()/3 + 16)
    djui_hud_reset_color()
    djui_hud_set_font(FONT_ALIASED)
    
    for i, v in pairs(textBox) do
      local transparency = math.max(-6*(#textBox - i + 1)^2 + 255, 0)
      
      djui_hud_set_color(255, 255, 255, transparency)
      djui_hud_print_text(v, djui_hud_get_screen_width()/2 - (djui_hud_measure_text(v)*.5)/2, djui_hud_get_screen_height()*(2/3) + 12 + 12*i - 8*#textBox + DIALOGUE_OFFSET, .5)
      djui_hud_reset_color()
    end
    
    djui_hud_print_text("[Message Panel]", DIALOG_MARGIN_LEFT + 8, djui_hud_get_screen_height()*(2/3) - 32 + DIALOGUE_OFFSET, .6)
    
    djui_hud_print_text("[Z]II / [A]>>", DIALOG_MARGIN_LEFT + DIALOG_WIDTH - djui_hud_measure_text("[Z]II / [A]>>")*.35 - 8, djui_hud_get_screen_height() - 30 + DIALOGUE_OFFSET, .35)
    
    if (DIALOG_CUR >= DIALOG_GOAL) then
      if (get_global_timer() % 30 < 15) then
      djui_hud_print_text("[B]->", DIALOG_MARGIN_LEFT + 8, djui_hud_get_screen_height() - 30 + DIALOGUE_OFFSET, .35)
      end
      
      if m.controller.buttonPressed & B_BUTTON ~= 0 or m.controller.buttonPressed & A_BUTTON ~= 0 then
        MISCHA_DIALOG = false
        handle_special_dialog_text(curDialog)
        set_mario_action(m, ACT_IDLE, 0)
        reset_dialog_render_state()
        camera_unfreeze()
        disable_time_stop()
      end
    end
    
  end
  
end