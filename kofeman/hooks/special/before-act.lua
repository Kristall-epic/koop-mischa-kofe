function mischa_before_act(m, nextAct)
  MISCHA_COYOTE_TIMER = MISCHA_COYOTE
	
	if (nextAct == ACT_START_CROUCHING) then
	  return 1
	end
  
  if m.playerIndex == 0 and (nextAct & ACT_GROUP_AIRBORNE == 0) then
    MISCHA_WALL_SLAPS = 0
  end
  
  if (nextAct == ACT_WALKING) then
    return ACT_MISCHA_WALK
  end
  
  if (nextAct == ACT_JUMP or nextAct == ACT_FREEFALL) then
    if nextAct ~= ACT_FREEFALL then
      mischa_jump(m)
    end
    return ACT_MISCHA_JUMP
  end
  
  if (nextAct == ACT_PUNCHING or nextAct == ACT_MOVE_PUNCHING) then
    return ACT_MISCHA_SLAP
  end
	
	if (nextAct == ACT_MISCHA_SLAP_AIR) then
	  audio_stream_play(SOUND_MISCHA_SLAP, false, .4)
	end
  
  if (nextAct == ACT_MISCHA_LUNGE) then
    camera_config_set_aggression(0)
  end
	
	if (nextAct == ACT_MISCHA_GROUND_SLAP_AIR) then
	  audio_sample_play(SOUND_SLAPPOUND_START, m.pos, .7)
	end
	
	if (nextAct == ACT_MISCHA_GROUND_SLAP_LAND) then
	  audio_sample_play(SOUND_SLAPPOUND_LAND, m.pos, .7)
	end
  
  if ((nextAct == ACT_MISCHA_TORNADO and m.action ~= ACT_MISCHA_TORNADO_AIR) or (nextAct == ACT_MISCHA_TORNADO_AIR and m.action ~= ACT_MISCHA_TORNADO)) then
		if m.playerIndex ~= 0 then return end
		
    local tornado = spawn_sync_object(id_bhvMischaTornado, E_MODEL_DL_WHIRLPOOL, m.pos.x, m.pos.y, m.pos.z, function(o)
		o.oBehParams2ndByte = network_global_index_from_local(m.playerIndex)
		network_send_object(o, true)
      end)
  end
	
	if (nextAct == ACT_GRAB_POLE_SLOW or nextAct == ACT_GRAB_POLE_FAST) then
	  if m.playerIndex == 0 then
		  m.vel.y = MOVING_VEL/2
		end
	  return ACT_MISCHA_POLEGRAB
	end
  
  if ((nextAct & ACT_GROUP_MASK) == ACT_GROUP_SUBMERGED) then
	--[[
	  set_sound_bank_override(0x14)
		local seq = get_current_background_music()
		
		fadeout_background_music(seq, 240)
		play_music(SEQ_PLAYER_LEVEL, seq, 240)
		]]
		if (nextAct ~= ACT_MISCHA_SWIM and nextAct ~= ACT_DROWNING) then
      return ACT_MISCHA_SWIM
		end
	else
	--[[
		if (m.action & ACT_GROUP_MASK) == ACT_GROUP_SUBMERGED then
		  set_sound_bank_override(-1)
		  local seq = get_current_background_music()
		
		  fadeout_background_music(seq, 240)
		  play_music(SEQ_PLAYER_LEVEL, seq, 240)
		end
		]]
  end
  
end