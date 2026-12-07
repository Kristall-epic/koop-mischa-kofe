_G.ACT_MISCHA_KICK = allocate_mario_action(ACT_GROUP_MOVING | ACT_FLAG_MOVING | ACT_FLAG_SHORT_HITBOX)

function act_mischa_kick(m)
  
  local step = perform_ground_step(m)
  
  set_mario_animation(m, MISCHA_ANIM_KAZOTSKY)
  
  m.actionState = m.actionState + 1
  
   local bouncy = math.abs(sins(m.actionState*(11400/4)))
  
  m.marioObj.header.gfx.pos.y = m.pos.y + bouncy*(25) - 7
  
   m.marioBodyState.handState = MARIO_HAND_OPEN
  
  local intendedX = (sins(m.intendedYaw) * MISCHA_TOP_SPEED/5)*CONTROL_STICK_MAG
  local intendedZ = (coss(m.intendedYaw) * MISCHA_TOP_SPEED/5)*CONTROL_STICK_MAG
  
  m.vel.x = lerp(m.vel.x, intendedX, MISCHA_ACCEL_SLEERP/2)
  m.vel.z = lerp(m.vel.z, intendedZ, MISCHA_ACCEL_SLEERP/2)
  m.faceAngle.y = approach_s16_asymptotic(m.faceAngle.y, m.intendedYaw, 8)
  
  m.forwardVel = math.sqrt(m.vel.x^2 + m.vel.z^2)
  
  if (m.controller.buttonDown & Z_TRIG == 0 or m.controller.buttonDown & B_BUTTON == 0) then
    set_mario_action(m, ACT_MISCHA_WALK, 0)
    m.actionTimer = 20
  end
	
	if step == AIR_STEP_LEFT_GROUND then
	  set_mario_action(m, ACT_MISCHA_JUMP, 0)
	end
  
end

hook_mario_action(ACT_MISCHA_KICK, act_mischa_kick, INT_PUNCH)