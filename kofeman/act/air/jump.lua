_G.ACT_MISCHA_JUMP = allocate_mario_action(ACT_GROUP_AIRBORNE | ACT_FLAG_AIR)

function act_mischa_jump(m)
  local step = perform_air_step(m, 0)
  m.faceAngle.y = approach_s16_asymptotic(m.faceAngle.y, m.intendedYaw, 4)
  
  local intended_spd = (MISCHA_TOP_SPEED*MISCHA_AIR_DECEL)*CONTROL_STICK_MAG
  
  local intended_x = sins(m.intendedYaw) * intended_spd
  local intended_z = coss(m.intendedYaw) * intended_spd
  
  m.vel.x = lerp(m.vel.x, intended_x, MISCHA_ACCEL_SLEERP)
  m.vel.z = lerp(m.vel.z, intended_z, MISCHA_ACCEL_SLEERP)
  
  if m.vel.y < -150 and m.actionArg ~= 2 then
      m.actionArg = 2
    end
  
  if m.actionArg ~= 2 then
  
  if (step == AIR_STEP_LANDED) then
    set_mario_action(m, ACT_MISCHA_WALK, 0)
    m.actionTimer = 2
    return
  end
  
  m.marioObj.header.gfx.angle.z = approach_s16_asymptotic(m.marioObj.header.gfx.angle.z, CONTROL_TURN_DIFF, MISCHA_TILT_SPEED)
  
  if m.vel.y > 0 then
  set_mario_animation(m, CHAR_ANIM_DOUBLE_JUMP_RISE)
  else
   set_mario_animation(m, CHAR_ANIM_DOUBLE_JUMP_FALL) 
  end
  
  else
    set_mario_anim_with_accel(m, CHAR_ANIM_AIRBORNE_ON_STOMACH, 0x20000)
    
    if (step == AIR_STEP_LANDED) then
      m.particleFlags = m.particleFlags | PARTICLE_MIST_CIRCLE | PARTICLE_HORIZONTAL_STAR
      cur_obj_shake_screen(SHAKE_POS_LARGE)
      play_sound(SOUND_GENERAL2_BOBOMB_EXPLOSION, m.pos)
  return set_mario_action(m, ACT_HEAD_STUCK_IN_GROUND, 0)
  end
  end
  
  if (m.controller.buttonPressed & A_BUTTON ~= 0 and m.actionArg == 0 and m.actionTimer > 1) then
    mischa_lunge(m)
  end
  
  if (m.controller.buttonDown & Z_TRIG == 0 and m.controller.buttonDown & B_BUTTON ~= 0 and m.actionArg == 0 and m.actionTimer > 8) then
    m.vel.y = 15
    m.particleFlags = m.particleFlags | PARTICLE_MIST_CIRCLE
    audio_stream_play(SOUND_MISCHA_SLAP, false, .4)
		audio_stream_play(SOUND_MISCHA_SLAP, false, .4)
    set_mario_action(m, ACT_MISCHA_SLAP_AIR, 0)
  end
	
	if (m.controller.buttonDown & Z_TRIG ~= 0 and m.controller.buttonPressed & B_BUTTON ~= 0) then
	  m.vel.y = 10
	  set_mario_action(m, ACT_MISCHA_GROUND_SLAP_AIR, 0)
	end
  
  m.actionTimer = m.actionTimer + 1
  
end

hook_mario_action(ACT_MISCHA_JUMP, {every_frame = act_mischa_jump, gravity = mischa_gravity})