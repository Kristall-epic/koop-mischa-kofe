_G.ACT_MISCHA_TORNADO = allocate_mario_action(ACT_GROUP_MOVING | ACT_FLAG_MOVING)

function act_mischa_tornado(m)
  local e = gMischaStates[0]
  
  step = perform_ground_step(m)
	
	if m.actionState == TORNADO_STATE_BOWSER then
	  local o = obj_get_nearest_object_with_behavior_id(m.marioObj, id_bhvBowser)
		
		m.actionTimer = approach_s32(m.actionTimer, 0, 2, 2)
		m.vel.x = m.vel.x * .6
		m.vel.z = m.vel.z * .6
		m.actionArg = 0
		m.invincTimer = 1
		o.oAction = 1
		
		if m.controller.buttonDown & B_BUTTON ~= 0 then
		  local fov = lerp(get_current_fov(), 30, .1)
			
			set_override_fov(fov)
		end
		
		if m.controller.buttonReleased & B_BUTTON ~= 0 then
			
			for c, obj in pairs(tornadoGrabs[network_global_index_from_local(m.playerIndex)].o) do
			  if obj == o then
				  set_override_fov(0)
				  table.remove(tornadoGrabs[network_global_index_from_local(m.playerIndex)].o, c)
					m.actionState = TORNADO_STATE_REGULAR
					o.oForwardVel = 40 + m.actionTimer
					o.oVelY = 30 + m.actionTimer*.75
				end
			end
		end
		
	end
  
  m.faceAngle.y = 0x4000
  set_mario_anim_with_accel(m, MISCHA_ANIM_TORNADO, 0x17500)
  m.particleFlags = m.particleFlags | PARTICLE_DUST
  play_sound_with_freq_scale(SOUND_MOVING_FLYING, m.marioObj.header.gfx.cameraToObject, m.actionTimer/100 + 0.35)
  
  local intendedAngX = (m.vel.x/66)*0x6000
  local intendedAngZ = (m.vel.z/66)*0x6000
  
  m.marioObj.header.gfx.angle.x = lerp(m.marioObj.header.gfx.angle.x, intendedAngX, 0.2)
  m.marioObj.header.gfx.angle.z = lerp(m.marioObj.header.gfx.angle.z, intendedAngZ, 0.2)
  
  if (m.playerIndex == 0) then
    if MISCHA_PREV_SPIN_DIR == 0 and MISCHA_SPIN_DIR ~= 0 and MISCHA_SPIN_DIR == -MISCHA_LAST_CIRCLING_DIR then
      MISCHA_TORNADO_TIMER = 12
      --djui_chat_message_create(tostring(MISCHA_LAST_CIRCLING_DIR.." Curr:"..MISCHA_SPIN_DIR))
    
    end
    
    if (MISCHA_TORNADO_TIMER < 1) then
      if (MISCHA_SPIN_DIR*MISCHA_PREV_SPIN_DIR == -1) then
        m.actionTimer = approach_s32(m.actionTimer, 0, MISCHA_TORNADO_ADD*4, MISCHA_TORNADO_ADD*4)
        MISCHA_TORNADO_TIMER = 30
      elseif (MISCHA_SPIN_DIR*MISCHA_PREV_SPIN_DIR == 0) then
        m.actionTimer = approach_s32(m.actionTimer, 0, MISCHA_TORNADO_ADD/2, MISCHA_TORNADO_ADD/2)
        else
          m.actionTimer = approach_s32(m.actionTimer, MISCHA_TORNADO_MAX, MISCHA_TORNADO_ADD*2, MISCHA_TORNADO_ADD*2)
      end
    else
        m.actionTimer = approach_s32(m.actionTimer, 0, MISCHA_TORNADO_ADD/2, MISCHA_TORNADO_ADD/2)
        MISCHA_TORNADO_TIMER = MISCHA_TORNADO_TIMER - 1
    end
  end
  
  if (m.wall ~= nil) then
    spawn_triangle_break_particles(16, 138, 3, 4)
    audio_sample_play(SOUND_BOUNCE_WALL, m.pos, .25)
    local wallAngle = atan2s(m.wall.normal.z, m.wall.normal.x)
    m.vel.x = m.vel.x + sins(wallAngle) * 100
    m.vel.z = m.vel.z + coss(wallAngle) * 100
  end
  
  local ang = (CONTROL_STICK_MAG > 0 and m.intendedYaw or atan2s(m.vel.z, m.vel.x))
  
  local intendedX = (sins(ang) * (m.actionTimer/1.25))
  local intendedZ = (coss(ang) * (m.actionTimer/1.25))

  m.vel.x = lerp(m.vel.x, intendedX, MISCHA_ACCEL_SLEERP/1.5)
  m.vel.z = lerp(m.vel.z, intendedZ, MISCHA_ACCEL_SLEERP/1.5)
  
  m.forwardVel = math.sqrt(m.vel.x^2 + m.vel.z^2)
  
  if (m.actionArg == 0 and m.actionTimer > 50) then
    m.actionArg = 1
  end
  
  if (m.controller.buttonDown & A_BUTTON ~= 0) and (m.actionState ~= TORNADO_STATE_BOWSER) then
        m.particleFlags = m.particleFlags | PARTICLE_FIRE
        play_sound_with_freq_scale(SOUND_MOVING_SLIDE_DOWN_TREE, m.pos, m.forwardVel/10)
        m.actionTimer = m.actionTimer - .5
    elseif (m.controller.buttonDown & Z_TRIG ~= 0 and m.actionArg ~= 0 and m.actionTimer > 0) then
    m.actionTimer = m.actionTimer - MISCHA_TORNADO_ADD
    end

  if (m.controller.buttonReleased & A_BUTTON ~= 0) and (m.actionState ~= TORNADO_STATE_BOWSER) then
    m.forwardVel = m.forwardVel/1.5
    m.particleFlags = m.particleFlags | PARTICLE_MIST_CIRCLE
    m.vel.y = 45 + 40/(math.max(m.forwardVel, 5))
    
    m.vel.x = m.vel.x + sins(m.floorAngle) * (100*(1-(m.floor.normal.y)))
    m.vel.z = m.vel.z + coss(m.floorAngle) * (100*(1-(m.floor.normal.y)))
    
    local timer = m.actionTimer
    set_mario_action(m, ACT_MISCHA_TORNADO_AIR, 0)
    m.actionTimer = timer
    m.vel.y = 45 + 40/(math.max(m.forwardVel, 5))
    audio_stream_set_frequency(SOUND_MISCHA_JUMP, .9 + math.random(-4, 4)/10)
		audio_stream_play(SOUND_MISCHA_JUMP, false, .7)
  end
  
  if (m.actionTimer == 100) then
    m.particleFlags = m.particleFlags | PARTICLE_DUST
    end
  
  if (m.actionTimer < 5 and m.actionArg ~= 0) then
    set_mario_action(m, ACT_MISCHA_WALK, 0)
    m.actionTimer = MISCHA_TORNADO_DEBOUNCE
  end
  
  if (step == GROUND_STEP_LEFT_GROUND) then
    MISCHA_COYOTE_TIMER = MISCHA_COYOTE_TIMER - 1
    perform_air_step(m, 0)
    if MISCHA_COYOTE_TIMER < 1 then
        local timer = m.actionTimer
				m.vel.y = MISCHA_MOVEMENT.y
      set_mario_action(m, ACT_MISCHA_TORNADO_AIR, 0)
      m.actionTimer = timer
    end
  end
  
end

hook_mario_action(ACT_MISCHA_TORNADO, act_mischa_tornado)