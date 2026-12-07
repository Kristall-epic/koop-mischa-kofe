_G.ACT_MISCHA_WALK = allocate_mario_action(ACT_GROUP_MOVING | ACT_FLAG_MOVING)

function act_mischa_walk(m)
  
  local step = perform_ground_step(m)
  m.vel.y = 0
  
  local bouncy = sins((m.marioObj.header.gfx.animInfo.animFrame + 1)*(1650))
  
  m.marioObj.header.gfx.pos.y = m.pos.y + math.abs(bouncy)*(65) - 25
		
	if (m.actionArg <= 8) then
	  m.actionArg = 16
	  audio_stream_set_frequency(SOUND_MISCHA_STEP, 1.2 + math.random(-4, 4)/10)
	  audio_stream_play(SOUND_MISCHA_STEP, true, .4)
		--spawn_non_sync_object(id_bhvSmoke, E_MODEL_YELLOW_SPHERE, m.pos.x + math.random(-50, 50), m.pos.y + 50, m.pos.z + math.random(-50, 50), nil)
	  m.particleFlags = m.particleFlags | PARTICLE_MIST_CIRCLE
	end
	
	
	m.actionArg = m.actionArg - 1
  
  if step == GROUND_STEP_LEFT_GROUND then
    MISCHA_COYOTE_TIMER = MISCHA_COYOTE_TIMER - 1
    perform_air_step(m, 0)
    if MISCHA_COYOTE_TIMER < 1 then
      m.vel.y = 0
      set_mario_action(m, ACT_MISCHA_JUMP, 0)
    end
  elseif step == GROUND_STEP_NONE then
    if m.heldObj ~= nil then
      set_mario_anim_with_accel(m, CHAR_ANIM_WALK_WITH_LIGHT_OBJ, m.forwardVel * 0x3000)
            if m.controller.buttonPressed & B_BUTTON ~= 0 then
            set_mario_action(m, ACT_THROWING, 0)
            elseif m.controller.buttonPressed & Z_TRIG ~= 0 then
              mario_throw_held_object(m)
              end
            else
                set_mario_anim_with_accel(m, MISCHA_ANIM_RUN, 0x25000)
    end
    
  elseif step == GROUND_STEP_HIT_WALL then
    mario_set_forward_vel(m, approach_s32(m.forwardVel, 0, 5, 5))
  end
  
  if m.controller.buttonDown & A_BUTTON ~= 0 and m.actionTimer == 0 then
    m.vel.x = m.vel.x + sins(m.floorAngle) * (50*(1-(m.floor.normal.y)))
    m.vel.z = m.vel.z + coss(m.floorAngle) * (50*(1-(m.floor.normal.y)))
    mischa_jump(m)
  elseif m.controller.buttonDown & B_BUTTON ~= 0 and m.actionTimer == 0 then
    set_mario_action(m, ACT_MISCHA_SLAP, 0)
    elseif (m.controller.buttonDown & Z_TRIG ~= 0) then
      if m.heldObj ~= nil then
        m.heldObj.oForwardVel = 55
        m.heldObj.oVelY = 35
        m.heldObj.oPosY = m.pos.y + 50
              mario_throw_held_object(m)
      end
      if (m.actionTimer == 0) then
      set_mario_action(m, ACT_MISCHA_TORNADO, 0)
			audio_sample_play(SOUND_MISCHA_TORNADO, m.pos, .7)
      m.actionTimer = m.forwardVel*3
      end
    end
  
      if (m.input & INPUT_ZERO_MOVEMENT) ~= 0 then

        if math.abs(m.forwardVel) < 2 then
            if m.heldObj ~= nil then
                return set_mario_action(m, ACT_HOLD_IDLE, 0)
            else
                return set_mario_action(m, ACT_IDLE, 0)
            end
        end
      end
  
  local intended_spd = MISCHA_TOP_SPEED*CONTROL_STICK_MAG
  
  m.actionTimer = approach_s32(m.actionTimer, 0, 1, 1)
  
  
  local intended_x = sins(m.intendedYaw) * intended_spd
  local intended_z = coss(m.intendedYaw) * intended_spd
  
  m.vel.x = lerp(m.vel.x, intended_x, MISCHA_ACCEL_SLEERP)
  m.vel.z = lerp(m.vel.z, intended_z, MISCHA_ACCEL_SLEERP)
  
  m.forwardVel = math.sqrt(m.vel.x^2 + m.vel.z^2)
  
  --m.marioObj.header.gfx.angle.z = m.floor.normal.z + approach_s16_asymptotic(m.marioObj.header.gfx.angle.z, CONTROL_TURN_DIFF, MISCHA_TILT_SPEED)
  
  --m.marioObj.header.gfx.angle.x = m.floor.normal.x
	
	
  local gfx = m.marioObj.header.gfx
	
	local floorAng = m.floor.normal
	
	local floorace = atan2s(m.floor.normal.z, m.floor.normal.x)
	
	m.faceAngle.x = lerp(m.faceAngle.x, find_floor_slope(m, 0x8000), .2)
	m.faceAngle.z = lerp(m.faceAngle.z, find_floor_slope(m, 0x4000) + CONTROL_TURN_DIFF/2, .2)
	
	gfx.angle.x = m.faceAngle.x
	gfx.angle.z = m.faceAngle.z
  
  if (m.forwardVel < 20 and intended_spd > 30) then
    m.particleFlags = m.particleFlags | PARTICLE_DUST
  end
  
  if (math.abs(angle_diff(m.faceAngle.y, m.intendedYaw)) > 0x2000) then
    play_sound(SOUND_MOVING_SLIDE_DOWN_POLE, m.pos)
  end
  
      update_turning(m, 2)
  
end

hook_mario_action(ACT_MISCHA_WALK, act_mischa_walk)