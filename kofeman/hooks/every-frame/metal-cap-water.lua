function mischa_metalcap(m)

  if (m.flags & MARIO_METAL_CAP ~= 0) then
	  m.vel.x = approach_f32(m.vel.x, 0, .5, .5)
		m.vel.y = approach_f32(m.vel.y, 0, .5, .5)
		m.vel.z = approach_f32(m.vel.z, 0, .5, .5)
		
		return false
	end

end