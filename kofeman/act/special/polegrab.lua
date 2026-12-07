_G.ACT_MISCHA_POLEGRAB = allocate_mario_action(ACT_GROUP_AUTOMATIC | ACT_FLAG_AIR | ACT_FLAG_ON_POLE)

function act_mischa_pole(m)
  local pole = m.usedObj
	local poleHeight = pole.oPosY + pole.hitboxHeight
	
	set_mario_anim_with_accel(m, CHAR_ANIM_CLIMB_UP_POLE, 0x10000*(math.abs(m.vel.y)))
	
	visPos = m.marioObj.header.gfx.pos
	
	visPos.x = lerp(visPos.x, pole.oPosX, .5)
	visPos.y = lerp(visPos.y, m.pos.y, .5)
  visPos.z = lerp(visPos.z, pole.oPosZ, .5)
	
	m.marioObj.header.gfx.angle.y = m.faceAngle.y
	m.marioObj.header.gfx.angle.z = 0
	
	
	m.faceAngle.y = approach_s16_asymptotic(m.faceAngle.y, CONTROL_STICK_MAG > 0 and (m.intendedYaw + 0x8000) or m.faceAngle.y, 8)
	
	if m.pos.y > poleHeight then
	  m.vel.y = math.max(m.vel.y * 1.5, 30)
		set_mario_action(m, ACT_MISCHA_JUMP, 0)
	end
	
	if m.pos.y < m.floorHeight + 20 or m.pos.y < pole.oPosY then
	  m.forwardVel = math.abs(m.vel.y)
	  set_mario_action(m, ACT_MISCHA_WALK, 0)
	end
	
	m.vel.x = 0
	m.vel.z = 0
	m.pos.x = lerp(m.pos.x, pole.oPosX, 0.1)
	m.pos.z = lerp(m.pos.z, pole.oPosZ, 0.1)
	
	m.vel.y = lerp(m.vel.y, (m.controller.rawStickY/127) * 40, .05)
	m.pos.y = m.pos.y + m.vel.y
	
	if m.controller.buttonPressed & A_BUTTON ~= 0 then
	  m.faceAngle.y = m.faceAngle.y + 0x8000
		m.pos.x = pole.oPosX + sins(m.faceAngle.y)*50
		m.pos.z = pole.oPosZ + coss(m.faceAngle.y)*50
		m.forwardVel = math.abs(m.vel.y)
		mischa_lunge(m)
		m.vel.y = m.vel.y*2
	end
	
end

hook_mario_action(ACT_MISCHA_POLEGRAB, act_mischa_pole)