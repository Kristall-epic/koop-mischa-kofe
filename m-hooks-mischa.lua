

function mischa_physics(m, step)
  if (m.playerIndex ~= 0) then return end
  
  --[[
  if (step == STEP_TYPE_AIR) then
   local forwardOffsetZ = 60
    local forwardOffsetX = 60
    
    local rayForward = collision_find_surface_on_ray(m.pos.x, m.pos.y + 35, m.pos.z, forwardOffsetX, 0, forwardOffsetZ)
    local rayFloor = collision_find_surface_on_ray(m.pos.x + sins(m.faceAngle.y) * forwardOffsetX, m.pos.y + 200, m.pos.z + coss(m.faceAngle.y) * forwardOffsetZ, 0, -80, 0)
    
    if (rayForward.surface ~= nil and rayFloor.surface ~= nil ) then
      --djui_chat_message_create(tostring(rayFloor.hitPos.y))
      MISCHA_LEDGE_Y = rayFloor.hitPos.y
      MISCHA_LEDGE_X = rayForward.hitPos.x
      MISCHA_LEDGE_Z = rayForward.hitPos.z
      set_mario_action(m, ACT_MISCHA_LEDGE, 0)
      return AIR_STEP_GRABBED_LEDGE
      end
    
    end
    --]]

end

function on_transition(t)
  if gNetworkPlayers[0] then
    if (t == WARP_TRANSITION_FADE_INTO_CIRCLE or t == WARP_TRANSITION_FADE_INTO_STAR or t == WARP_TRANSITION_FADE_INTO_COLOR) then
      MISCHA_TRANSITION = true
      audio_stream_play(SOUND_WARP, false, 1)
      return false
    end
    
    if (t == WARP_TRANSITION_FADE_FROM_CIRCLE or t == WARP_TRANSITION_FADE_FROM_STAR or t == WARP_TRANSITION_FADE_FROM_COLOR) and MISCHA_TRANSITION == true then
      MISCHA_TRANSITION = false
      return false
    end
	end
end

function on_death(m)
  if m.playerIndex == 0 then
    MISCHA_TRANSITION = true
    audio_stream_play(SOUND_RESTART, false, 1)
    if (m.numLives > 0) then
      m.numLives = m.numLives - 1
      warp_restart_level()
    else
      warp_exit_level(30)
      m.numLives = 4
    end
    m.health = 0x920
    return false
	end
end

scaleX = 1
scaleY = 1

view = {
  x = 0,
  y = 0,
  velX = 1,
  velY = 1
}

function updateGeo()
  posX = math.random(-200, 200)
  posY = math.random(-100, 100)
  
  if get_global_timer() % 100 == 0 then
    intendedSclX = math.random(6, 10)/10
    intendedSclY = math.random(6, 10)/10
  end

    viewport = geo_get_current_root()
    scaleX = math.lerp(scaleX, intendedSclX or 1, 0.1)
    scaleY = math.lerp(scaleY, intendedSclY or 1, 0.1)
    
    view.x = view.x + view.velX
    view.y = view.y + view.velY
    
    if view.x < -75 or view.x > 80 then
      view.velX = view.velX*-1
    end
    
    if view.y < -60 or view.y > 55 then
      view.velY = view.velY*-1
    end
    
    viewport.x = viewport.x + view.x
    viewport.y = viewport.y + view.y
    viewport.width = 320*.25
    viewport.height = 240*.25
end

function mischa_on_start()
  texture_override_set("texture_font_aliased", get_texture_info("font-red-guy"))
    hud_hide()
end

function mischa_dialog(id)
  local txt = smlua_text_utils_dialog_get(id).text or ""
    DIALOG_TEXT = txt
    DIALOG_GOAL = #txt
    DIALOG_CUR = 1
    curPos = gLakituState.pos
    curFocus = gLakituState.focus
    curDialog = id
    DIALOGUE_OFFSET = 192
    MISCHA_DIALOG = true
		obj = get_dialog_object()
		
		obj.oDialogResponse = 1
		obj.oDialogState = 1
		
end

function playmode(playMode)
  if gNetworkPlayers[0].currLevelNum ~= 6 then
  return 6
  end
end



function coyote_time_protect(m, class)
  
	if (m.action & ACT_GROUP_MASK) == ACT_GROUP_MOVING and MISCHA_COYOTE_TIMER > 0 then
	  return SURFACE_DEFAULT
	end

end

function set_kofe_model(o, model)
  if get_id_from_behavior(o.behavior) == id_bhvYellowCoin then
	  obj_set_model_extended(o, E_MODEL_KOFE)
	end
end