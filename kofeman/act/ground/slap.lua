_G.ACT_MISCHA_SLAP = allocate_mario_action(ACT_GROUP_MOVING | ACT_FLAG_MOVING)

function act_mischa_slap(m)
  step = perform_ground_step(m)
  
  if (m.forwardVel ~= 0) then
  set_mario_anim_with_accel(m, MISCHA_ANIM_SLAP_MOVE, 0x60000)
    else
  set_mario_animation(m, MISCHA_ANIM_SLAP_IDLE)
  end
  m.marioBodyState.handState = MARIO_HAND_RIGHT_OPEN
  
  local intendedX = (sins(m.intendedYaw) * MISCHA_TOP_SPEED/1.5)*CONTROL_STICK_MAG
  local intendedZ = (coss(m.intendedYaw) * MISCHA_TOP_SPEED/1.5)*CONTROL_STICK_MAG
  
  m.vel.x = lerp(m.vel.x, intendedX, MISCHA_ACCEL_SLEERP/2)
  m.vel.z = lerp(m.vel.z, intendedZ, MISCHA_ACCEL_SLEERP/2)
  m.faceAngle.y = approach_s16_asymptotic(m.faceAngle.y, m.intendedYaw, 16)
  
  m.forwardVel = math.sqrt(m.vel.x^2 + m.vel.z^2)
  
  if (is_anim_past_end(m) ~= 0) then
    set_mario_action(m, ACT_MISCHA_WALK, 0)
  end
  
  if (m.controller.buttonDown & A_BUTTON ~= 0) then
    m.vel.y = 40
    m.particleFlags = m.particleFlags | PARTICLE_MIST_CIRCLE
    audio_stream_play(SOUND_MISCHA_SLAP, false, .4)
    set_mario_action(m, ACT_MISCHA_SLAP_AIR, 0)
  end
  
  if (m.controller.buttonDown & Z_TRIG ~= 0) then
    set_mario_action(m, ACT_MISCHA_KICK, 0)
  end
  
  if (step == GROUND_STEP_LEFT_GROUND) then
    MISCHA_COYOTE_TIMER = MISCHA_COYOTE_TIMER - 1
    perform_air_step(m, 0)
    if MISCHA_COYOTE_TIMER < 1 then
      set_mario_action(m, ACT_MISCHA_SLAP_AIR, 0)
    end
  end
	
	if m.wall then
	  set_mario_action(m, ACT_MISCHA_SLAP_AIR, 0)
		m.particleFlags = m.particleFlags | PARTICLE_MIST_CIRCLE
		m.vel.y = 15
	end
  
end

hook_mario_action(ACT_MISCHA_SLAP, act_mischa_slap, INT_KICK)