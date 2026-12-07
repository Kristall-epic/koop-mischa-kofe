_G.ACT_MISCHA_GROUND_SLAP_AIR = allocate_mario_action(ACT_GROUP_AIRBORNE | ACT_FLAG_ATTACKING | ACT_FLAG_AIR)

function act_mischa_ground_slap_air(m)

  step = perform_air_step(m, 0)
	set_mario_anim_with_accel(m, MISCHA_ANIM_SLAP_POUND, 0x17500)
	
	if m.marioObj.header.gfx.animInfo.animFrame > 25 then
	  m.marioBodyState.handState = MARIO_HAND_OPEN
	end

  if step == AIR_STEP_LANDED then
	  set_mario_action(m, ACT_MISCHA_GROUND_SLAP_LAND, 0)
		m.particleFlags = m.particleFlags | PARTICLE_MIST_CIRCLE | PARTICLE_HORIZONTAL_STAR
		cur_obj_shake_screen(2)
		spawn_triangle_break_particles(16, 138, 2, 4)
	end
	
	m.vel.y = m.vel.y - .5
	
	local intendedX = (sins(m.intendedYaw) * MISCHA_TOP_SPEED/1.5)*CONTROL_STICK_MAG
  local intendedZ = (coss(m.intendedYaw) * MISCHA_TOP_SPEED/1.5)*CONTROL_STICK_MAG
  
  m.vel.x = lerp(m.vel.x, intendedX, MISCHA_ACCEL_SLEERP/2)
  m.vel.z = lerp(m.vel.z, intendedZ, MISCHA_ACCEL_SLEERP/2)
  m.faceAngle.y = approach_s16_asymptotic(m.faceAngle.y, m.intendedYaw, 32)

end

hook_mario_action(ACT_MISCHA_GROUND_SLAP_AIR, {every_frame = act_mischa_ground_slap_air, gravity = mischa_gravity})