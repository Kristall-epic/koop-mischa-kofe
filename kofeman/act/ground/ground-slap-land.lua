_G.ACT_MISCHA_GROUND_SLAP_LAND = allocate_mario_action(ACT_GROUP_STATIONARY | ACT_FLAG_ATTACKING)

function act_mischa_ground_slap_land(m)

  m.vel.x = 0
	m.vel.z = 0
	m.pos.y = lerp(m.pos.y, m.floorHeight, .2)
	m.marioObj.header.gfx.pos.y = m.pos.y
	
	if m.controller.buttonDown & A_BUTTON ~= 0 then
	  m.vel.y = math.abs(m.vel.y)*.65
		set_mario_action(m, ACT_MISCHA_TORNADO_AIR, 2)
	end

  if m.actionTimer > 10 then
	  set_mario_action(m, ACT_MISCHA_WALK, 0)
	end
	
  m.actionTimer = m.actionTimer + 1
end

hook_mario_action(ACT_MISCHA_GROUND_SLAP_LAND, act_mischa_ground_slap_land, INT_GROUND_POUND)