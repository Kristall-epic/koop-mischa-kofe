function mischa_update(m)
  e = gMischaStates[network_global_index_from_local(0)]
  l = gLakituState
  update_variables(m)
	
  if (m.action == ACT_MISCHA_WALK or m.action == ACT_IDLE or m.action == ACT_MISCHA_TORNADO) then 
  interact_w_door(m, e)
  end
	
	if (m.action & ACT_GROUP_MASK) == ACT_GROUP_AIRBORNE and m.controller.buttonDown & Z_TRIG ~= 0 then
		if (m.action == ACT_MISCHA_JUMP and m.actionTimer > 5) or (m.action ~= ACT_MISCHA_JUMP) then
		  local horizVel = math.sqrt(m.vel.x^2 + m.vel.z^2)
	  
			local ledge = collision_find_surface_on_ray(m.pos.x + sins(m.intendedYaw)*(200), m.pos.y + 250, m.pos.z + coss(m.intendedYaw)*(200), 0, -200, 0)
		  
		  if ledge.surface and ledge.surface ~= m.floor and math.abs(m.pos.y - m.floorHeight) > 50 then
				set_mario_action(m, ACT_MISCHA_LEDGE, 0)
			  m.pos.y = ledge.hitPos.y - 75
		  end
		end	
	end
 
 if (m.action & ACT_GROUP_MASK) == ACT_GROUP_MOVING and (math.abs(m.pos.y - m.floorHeight) < 10) then
   local floorace = atan2s(m.floor.normal.z, m.floor.normal.x)
   
   m.vel.x = m.vel.x + (MISCHA_SLOPE_DECEL*(1 - m.floor.normal.y))*sins(floorace)
   m.vel.z = m.vel.z + (MISCHA_SLOPE_DECEL*(1 - m.floor.normal.y))*coss(floorace)
  end
  
  if (m.action == ACT_IDLE and m.controller.buttonDown & A_BUTTON ~= 0) then
    mischa_jump(m)
  end
	
	if m.playerIndex ~= 0 then return end
  
	m.area.camera.yaw = cam.yaw
  
  --fov update
  MISCHA_GOAL_FOV = (math.sqrt(m.vel.x^2 + m.vel.y^2 + m.vel.z^2))
  
  MISCHA_FOV = math.lerp(MISCHA_FOV, math.min(MISCHA_GOAL_FOV, MISCHA_MAX_FOV), 0.1)
  
  --set_override_fov(MISCHA_MIN_FOV + MISCHA_FOV)
  
  --easter egg
  if gNetworkPlayers[0].currLevelNum == 16 and math.random(1, 4000000) == 1 then
    audio_stream_play(SOUND_THEME, false, 0.5)
  end
	
	if m.action ~= ACT_MISCHA_LEDGE then
	  audio_stream_stop(MISCHA_FANFARE)
	end
  
  --He uses custom dialog system, hide vanilla one
  --set_dialog_override_pos(-200, -200)
	
	if obj_count_objects_with_behavior_id(id_bhvTuxiesMother) > 0 then
	  local mom = obj_get_nearest_object_with_behavior_id(m.marioObj, id_bhvTuxiesMother)
		local baby = obj_get_nearest_object_with_behavior_id(m.marioObj, id_bhvSmallPenguin)
		
		--if there's a baby penguin object and the penguin is in mischa's tornado and mischa is less than 400 units away from the mom and the mom is
		--in her default action and the baby isn't the other baby penguin
		if baby and not obj_is_not_tornado_grabbed(baby, 0) and mom.oDistanceToMario < 400 and mom.oAction == 0 and baby.oBehParams2ndByte == 0 then
		  mom.oAction = 1 -- wow you found smol penguin
			baby.oSmallPenguinUnk88 = 1
      mom.prevObj = baby
		end
		
	end
	
end