_G.ACT_MISCHA_KART = allocate_mario_action(ACT_GROUP_MOVING | ACT_FLAG_AIR | ACT_FLAG_MOVING | ACT_FLAG_SWIMMING)

function act_mischa_kart(m)
  local stepAir = perform_air_step(m, 0)
  local air
  local vel = math.sqrt(m.vel.x^2 + m.vel.z^2)
  local inertiaDir = atan2s(m.vel.z, m.vel.x)
  if (stepAir == AIR_STEP_LANDED) then
    local stepGround = perform_ground_step(m)
    air = false
  else
    air = true
  end
	
	local decelForce = math.abs(sins(angle_diff(m.faceAngle.y, inertiaDir)))
	
	--djui_chat_message_create(tostring(decelForce))
	
	m.forwardVel = math.sqrt(m.vel.x^2 + m.vel.z^2)
  
  m.marioObj.header.gfx.angle.x = approach_s16_asymptotic(m.marioObj.header.gfx.angle.x, math.clamp(MISCHA_MOVEMENT.y*-0x200, -0x8000, 0x8000), 8)
	
	m.faceAngle.x = MISCHA_MOVEMENT.y*10
	
  set_mario_animation(m, MISCHA_ANIM_KAZOTSKY)
  set_anim_to_frame(m, (m.controller.rawStickX/127)*5 + 5)
  
	m.marioObj.header.gfx.angle.z = approach_s16_asymptotic(m.marioObj.header.gfx.angle.z, (m.controller.rawStickX/127)*0x4000, 8)
	
  if (m.wall) then
    local wallace = atan2s(m.wall.normal.z, m.wall.normal.x)
    
    m.vel.x = m.vel.x + sins(wallace)*(vel)
    m.vel.z = m.vel.z + coss(wallace)*(vel)
  end
  
  if (air == false) then
    m.vel.y = MISCHA_MOVEMENT.y
  end
  
  if (math.abs(m.pos.y - m.floorHeight) < 25) then
    if (m.controller.buttonPressed & B_BUTTON ~= 0) then
      m.vel.y = m.vel.y + vel/2
			audio_sample_play(SOUND_KART_HONK, m.pos, .25)
    end
  end
  
  if (m.controller.buttonDown & A_BUTTON ~= 0) then
    m.vel.x = m.vel.x + sins(m.faceAngle.y)*KART_MISCHA_ACCEL
    m.vel.z = m.vel.z + coss(m.faceAngle.y)*KART_MISCHA_ACCEL
    
    if vel > KART_FORWARD_MAX/2 then
      local slower = approach_f32(vel, KART_FORWARD_MAX/2, 5, 5)
      local scale = slower / vel
      m.vel.x = m.vel.x * scale
      m.vel.z = m.vel.z * scale
    end
  else
    if vel > 0 then
      local slower = approach_f32(vel, 0, KART_DECEL, KART_DECEL)
      local scale = slower / vel
      m.vel.x = m.vel.x * scale
      m.vel.z = m.vel.z * scale
    end
  end
  
  if (m.controller.buttonDown & Z_TRIG ~= 0) then
    
    if (vel < 15) then
      m.vel.x = m.vel.x + sins(m.faceAngle.y)*-(KART_MISCHA_ACCEL/2)
    m.vel.z = m.vel.z + coss(m.faceAngle.y)*-(KART_MISCHA_ACCEL/2)
    else
      m.vel.x = m.vel.x*.97
      m.vel.z = m.vel.z*.97
      -- play_sound(SOUND_ACTION_METAL_JUMP, m.marioObj.header.gfx.cameraToObject)
	  audio_stream_play(SOUND_KART_BRAKE, false, .15)
      m.particleFlags = m.particleFlags | PARTICLE_FIRE
    end
  end
  
  if (m.controller.buttonReleased & Z_TRIG ~= 0) then
	  audio_stream_stop(SOUND_KART_BRAKE)
  end
  
  if (math.abs(m.faceAngle.y - inertiaDir) > 0x1500 and math.abs(m.pos.y - m.floorHeight) < 25 and vel > 10) then
    --  play_sound_with_freq_scale(SOUND_MOVING_LAVA_BURN, m.marioObj.header.gfx.cameraToObject, KART_FORWARD_MAX/vel)
	  audio_stream_play(SOUND_KART_DRIFT, false, .25)
    m.particleFlags = m.particleFlags | PARTICLE_DIRT
		
		m.vel.x = m.vel.x + (sins(m.faceAngle.y)*KART_MISCHA_ACCEL)*decelForce - (sins(inertiaDir)*KART_MISCHA_ACCEL/2)*decelForce
		m.vel.z = m.vel.z + (coss(m.faceAngle.y)*KART_MISCHA_ACCEL)*decelForce - (coss(inertiaDir)*KART_MISCHA_ACCEL/2)*decelForce
		
  else
    audio_stream_stop(SOUND_KART_DRIFT)
  end

  local turnMag = (vel/(KART_FORWARD_MAX))*(math.abs(m.controller.rawStickX)/127)
  
  if (m.controller.rawStickX < 0) then
    m.faceAngle.y = m.faceAngle.y + math.min((KART_TURN_VEL*turnMag), 0x2000)
  end
  
  if (m.controller.rawStickX > 0) then
    m.faceAngle.y = m.faceAngle.y - math.max((KART_TURN_VEL*turnMag), -0x2000)
  end
  
  --play_sound_with_freq_scale(SOUND_MOVING_SHOCKED, m.marioObj.header.gfx.cameraToObject, math.max(vel/(KART_FORWARD_MAX/2), 20/KART_FORWARD_MAX))
  audio_stream_set_frequency(SOUND_KART_ENG, math.max(1 + vel/5, 2))
  audio_stream_play(SOUND_KART_ENG, false, .1)
	
	if m.playerIndex == 0 then
	  MISCHA_KART_DIST_DRIVEN = MISCHA_KART_DIST_DRIVEN + MOVING_VEL
    
	  m.actionTimer = m.actionTimer + 1
	  
	  if m.actionTimer > 30 then
			m.actionTimer = 0
		  mod_storage_save_number("MISCHA-DRIVE-DIST", MISCHA_KART_DIST_DRIVEN)
	  end
	end
	
	
end

hook_mario_action(ACT_MISCHA_KART, {every_frame = act_mischa_kart, gravity = mischa_gravity})