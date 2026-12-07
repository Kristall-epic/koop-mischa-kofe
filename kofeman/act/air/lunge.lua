_G.ACT_MISCHA_LUNGE = allocate_mario_action(ACT_GROUP_AIRBORNE | ACT_FLAG_DIVING| ACT_FLAG_AIR | ACT_FLAG_SHORT_HITBOX)

function act_mischa_lunge(m)
  
  step = perform_air_step(m, 0)
  
  if (step == AIR_STEP_LANDED) then
    set_mario_action(m, ACT_MISCHA_WALK, 0)
    m.actionTimer = 2
    return
  elseif (step == AIR_STEP_HIT_WALL) then
    return mischa_bonk(m)
  end
  
  local intendedX = (sins(m.faceAngle.y) * m.forwardVel/1.5) + (sins(m.intendedYaw) * m.forwardVel)
  local intendedZ = (coss(m.faceAngle.y) * m.forwardVel/1.5) + (coss(m.intendedYaw) * m.forwardVel)
  
  m.vel.x = lerp(m.vel.x, intendedX, MISCHA_ACCEL_SLEERP/2)
  m.vel.z = lerp(m.vel.z, intendedZ, MISCHA_ACCEL_SLEERP/2)
  
  if (m.forwardVel < MISCHA_FORWARD_LUNGE_VEL/2.5) then
    set_mario_animation(m, CHAR_ANIM_FORWARD_SPINNING)
  if (m.forwardVel < MISCHA_FORWARD_LUNGE_VEL/3.5) then
    set_mario_action(m, ACT_MISCHA_JUMP, 1)
  end
  else
    set_mario_anim_with_accel(m, CHAR_ANIM_FORWARD_SPINNING_FLIP, 0x15000)
  end
	
	if (m.flags & MARIO_WING_CAP ~= 0 and m.controller.buttonPressed & A_BUTTON ~= 0) then
	  m.particleFlags = m.particleFlags & PARTICLE_MIST_CIRCLE
	  set_mario_action(m, ACT_FLYING_TRIPLE_JUMP, 0)
		m.vel.y = 0
	end
  
  m.forwardVel = approach_s32(m.forwardVel, 0, MISCHA_LUNGE_DECEL, MISCHA_LUNGE_DECEL)
  
end

hook_mario_action(ACT_MISCHA_LUNGE, {every_frame = act_mischa_lunge, gravity = mischa_gravity})
