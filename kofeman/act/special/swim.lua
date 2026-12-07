_G.ACT_MISCHA_SWIM = allocate_mario_action(ACT_GROUP_SUBMERGED | ACT_FLAG_SWIMMING)

function act_mischa_swim(m)
  local step = perform_water_step(m)
  
  if (math.abs(m.waterLevel - m.pos.y) < 200) then
    m.actionArg = MISCHA_SWIM_STATE_SURFACE
  else
    m.actionArg = MISCHA_SWIM_STATE_SUBMERGED
  end
  
  if m.actionArg == MISCHA_SWIM_STATE_SURFACE then
    
    m.faceAngle.x = approach_s16_asymptotic(m.faceAngle.x, 1, 8)
    local intendedX = (sins(m.intendedYaw) * MISCHA_TOP_SPEED/1.5)*CONTROL_STICK_MAG
    local intendedZ = (coss(m.intendedYaw) * MISCHA_TOP_SPEED/1.5)*CONTROL_STICK_MAG
    
    set_mario_anim_with_accel(m, CHAR_ANIM_FLUTTERKICK, 0x10000*(CONTROL_STICK_MAG + .1))
    
    m.vel.x = lerp(m.vel.x, intendedX, MISCHA_ACCEL_SLEERP/4)
    m.vel.z = lerp(m.vel.z, intendedZ, MISCHA_ACCEL_SLEERP/4)
    m.faceAngle.y = approach_s16_asymptotic(m.faceAngle.y, m.intendedYaw, 8)
    
    if (m.controller.buttonPressed & A_BUTTON ~= 0) then
      mischa_jump(m)
    end
    
    if (m.controller.buttonPressed & Z_TRIG ~= 0) then
      m.vel.y = -20
    end
    
  end
  
  if m.actionArg == MISCHA_SWIM_STATE_SUBMERGED then
    local intendedX = (sins(m.faceAngle.y) * MISCHA_TOP_SPEED/1.25)*coss(m.faceAngle.x)
    local intendedY = sins(m.faceAngle.x)*MISCHA_TOP_SPEED/1.25
    local intendedZ = (coss(m.faceAngle.y) * MISCHA_TOP_SPEED/1.25)*coss(m.faceAngle.x)
    
    if m.controller.buttonDown & A_BUTTON ~= 0 then
      m.vel.x = lerp(m.vel.x, intendedX, MISCHA_ACCEL_SLEERP/4)
      m.vel.y = lerp(m.vel.y, intendedY, MISCHA_ACCEL_SLEERP/4)
      m.vel.z = lerp(m.vel.z, intendedZ, MISCHA_ACCEL_SLEERP/4)
    elseif m.controller.buttonDown & Z_TRIG ~= 0 then
      m.vel.x = lerp(m.vel.x, -(intendedX/2), MISCHA_ACCEL_SLEERP/4)
      m.vel.y = lerp(m.vel.y, -(intendedY/2), MISCHA_ACCEL_SLEERP/4)
      m.vel.z = lerp(m.vel.z, -(intendedZ/2), MISCHA_ACCEL_SLEERP/4)
    else
      m.vel.x = lerp(m.vel.x, 0, MISCHA_ACCEL_SLEERP/4)
      m.vel.y = lerp(m.vel.y, 0, MISCHA_ACCEL_SLEERP/4)
      m.vel.z = lerp(m.vel.z, 0, MISCHA_ACCEL_SLEERP/4)
    end
    
    m.faceAngle.y = m.faceAngle.y + (m.controller.rawStickX/-127)*0x250*coss(m.faceAngle.z) + (m.controller.rawStickY/-127)*0x250*sins(m.faceAngle.z)
		
    m.faceAngle.x = m.faceAngle.x + (m.controller.rawStickY/127)*0x250*coss(m.faceAngle.z) + (m.controller.rawStickX/-127)*0x250*sins(m.faceAngle.z)
		
		m.marioObj.header.gfx.pos.x = m.pos.x + (sins(m.faceAngle.y)*50)*sins(m.faceAngle.x)
		m.marioObj.header.gfx.pos.z = m.pos.z + (coss(m.faceAngle.y)*50)*sins(m.faceAngle.x)
    
		m.health = m.health + 4
  end
  
  if m.health < 0x100 then
    set_mario_action(m, ACT_DROWNING, 0)
  end
  
end

hook_mario_action(ACT_MISCHA_SWIM, act_mischa_swim)