_G.ACT_MISCHA_SLAP_AIR = allocate_mario_action(ACT_GROUP_AIRBORNE | ACT_FLAG_ATTACKING | ACT_FLAG_AIR)

function act_mischa_slap_air(m)
  
   local step = perform_air_step(m, 0)
   local prevWallangle
   
   if (m.wall) then
     prevWallangle = MISCHA_PREV_WALLACE
    else
       prevWallangle = m.faceAngle.y
    end
   
   m.actionTimer = m.actionTimer + 1
  
  set_mario_animation(m, MISCHA_ANIM_SLAP_IDLE)
  
   m.marioBodyState.handState = MARIO_HAND_RIGHT_OPEN
  
  local intendedX = (sins(m.intendedYaw) * MISCHA_TOP_SPEED/1.5)*CONTROL_STICK_MAG
  local intendedZ = (coss(m.intendedYaw) * MISCHA_TOP_SPEED/1.5)*CONTROL_STICK_MAG
  
  m.vel.x = lerp(m.vel.x, intendedX, MISCHA_ACCEL_SLEERP/2)
  m.vel.z = lerp(m.vel.z, intendedZ, MISCHA_ACCEL_SLEERP/2)
  m.faceAngle.y = m.faceAngle.y - 0x100*(2^((15 - m.actionTimer)/2))
  
  m.marioObj.header.gfx.angle.y = m.faceAngle.y + 0x4000
  
  m.forwardVel = math.sqrt(m.vel.x^2 + m.vel.z^2)
  
  if (is_anim_past_end(m) ~= 0) then
    set_mario_action(m, ACT_MISCHA_JUMP, 0)
    m.faceAngle.y = m.intendedYaw
  end
  
  if (m.wall) then
    local curWallAngle = atan2s(m.wall.normal.z, m.wall.normal.x)
    local wallDiff = math.abs(angle_diff(MISCHA_PREV_WALLACE, curWallAngle))
		
		--djui_chat_message_create(tostring(wallDiff))
    
    if (m.playerIndex == 0) then
        if (wallDiff < 0x6000) then
          MISCHA_WALL_SLAPS = MISCHA_WALL_SLAPS + 1
					audio_sample_play(SOUND_BAD_SLAP, m.pos, .65)
					
					if not MISCHA_PREV_WALLSLAP_POS.x or MISCHA_WALL_SLAPS < 2 then
					  MISCHA_PREV_WALLSLAP_POS = {
						  x = m.pos.x,
							y = m.pos.y,
							z = m.pos.z
						}
					end
					
					local lastSlapDist = vec3f_hdist(MISCHA_PREV_WALLSLAP_POS, m.pos)
					--make mischa fall down quicker if he tries to slap along a wall, doing that
					--allows him to have too much air time
					local slapDistPunish = (lastSlapDist > 200) and math.round(lastSlapDist/300) or 0
					MISCHA_WALL_SLAPS = MISCHA_WALL_SLAPS + slapDistPunish
					
					--djui_chat_message_create(tostring(slapDistPunish))
					
        else
          MISCHA_WALL_SLAPS = approach_s32(MISCHA_WALL_SLAPS, 1, 1, 1)
					audio_sample_play(SOUND_GOOD_SLAP, m.pos, .65)
					set_mario_action(m, ACT_MISCHA_SLAP_AIR, 0)
        end
    end
		
		MISCHA_PREV_WALLACE = curWallAngle
		
		MISCHA_PREV_WALLSLAP_POS = {
		  x = m.pos.x,
			y = m.pos.y,
			z = m.pos.z
		}
    
    spawn_triangle_break_particles(16, 138, 2, 4)
     
    local wallAngle = atan2s(m.wall.normal.z, m.wall.normal.x)
    m.vel.x = m.vel.x + sins(wallAngle) * 75
    m.vel.z = m.vel.z + coss(wallAngle) * 75
    
    m.vel.y = m.forwardVel/1.5 + -6*MISCHA_WALL_SLAPS + 25
    m.marioObj.header.gfx.animInfo.animFrame = 0
  end
  
  if (step == AIR_STEP_LANDED) then
    set_mario_action(m, ACT_MISCHA_SLAP, 0)
  end
  
end

hook_mario_action(ACT_MISCHA_SLAP_AIR, {every_frame = act_mischa_slap_air, gravity = mischa_gravity}, INT_KICK)
