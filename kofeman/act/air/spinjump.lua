_G.ACT_MISCHA_TORNADO_AIR = allocate_mario_action(ACT_GROUP_AIRBORNE | ACT_FLAG_AIR)

function act_mischa_tornado_air(m)
  
  local step = perform_air_step(m, 0)
  
  local ang = (CONTROL_STICK_MAG > 0 and m.intendedYaw or atan2s(m.vel.z, m.vel.x))
  
	if (m.actionArg == 0) then
    intendedX = (sins(ang) * (m.actionTimer/1.5))
    intendedZ = (coss(ang) * (m.actionTimer/1.5))
	else
	  intendedX = (sins(ang) * (MISCHA_TOP_SPEED))*CONTROL_STICK_MAG
    intendedZ = (coss(ang) * (MISCHA_TOP_SPEED))*CONTROL_STICK_MAG
		m.actionTimer = 50
	end

  m.vel.x = lerp(m.vel.x, intendedX, MISCHA_ACCEL_SLEERP/4)
  m.vel.z = lerp(m.vel.z, intendedZ, MISCHA_ACCEL_SLEERP/4)
  
  m.faceAngle.y = 0x4000
  set_mario_anim_with_accel(m, MISCHA_ANIM_TORNADO, 0x17500)
  m.particleFlags = m.particleFlags | PARTICLE_DUST
  play_sound_with_freq_scale(SOUND_MOVING_FLYING, m.marioObj.header.gfx.cameraToObject, m.actionTimer/100 + 0.35)
  
  local intendedAngX = (m.vel.x/66)*0x6000
  local intendedAngZ = (m.vel.z/66)*0x6000
  
  m.marioObj.header.gfx.angle.x = lerp(m.marioObj.header.gfx.angle.x, intendedAngX, 0.1)
  m.marioObj.header.gfx.angle.z = lerp(m.marioObj.header.gfx.angle.z, intendedAngZ, 0.1)
  
  m.actionTimer = approach_s32(m.actionTimer, 0, 1, 2)
  
  if (m.vel.y < 5 and step == AIR_STEP_LANDED) then
    local timer = m.actionTimer
    set_mario_action(m, ACT_MISCHA_TORNADO, 0)
    m.actionTimer = timer + math.abs(m.vel.y)
    m.vel.y = 0
  end
	
	m.vel.y = m.vel.y - .6
  
  if (m.wall) then
    spawn_triangle_break_particles(16, 138, 3, 4)
    audio_sample_play(SOUND_BOUNCE_WALL, m.pos, .25)
    local wallAngle = atan2s(m.wall.normal.z, m.wall.normal.x)
    m.vel.x = m.vel.x + sins(wallAngle) * 100
    m.vel.z = m.vel.z + coss(wallAngle) * 100
  end
  
  if (m.controller.buttonPressed & B_BUTTON ~= 0) then
	  if (m.controller.buttonDown & Z_TRIG ~= 0) then
		  m.vel.y = 10
			set_mario_action(m, ACT_MISCHA_GROUND_SLAP_AIR, 0)
			m.faceAngle.y = m.intendedYaw
		else
      m.vel.y = 15
      m.particleFlags = m.particleFlags | PARTICLE_MIST_CIRCLE
      audio_stream_play(SOUND_MISCHA_SLAP, false, .4)
      set_mario_action(m, ACT_MISCHA_SLAP_AIR, 0)
		end
  end
  
end

hook_mario_action(ACT_MISCHA_TORNADO_AIR, {every_frame = act_mischa_tornado_air, gravity = mischa_gravity})
