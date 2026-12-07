function mischa_interact(m, o, intType)

  if intType & INTERACT_COIN ~= 0 and m.playerIndex == 0 then
	  mischaUI.kofe.goalRot = 0x600*random_sign()
		mischaUI.kofe.scl = mischaUI.kofe.scl + 0.2
	end

  if intType & INTERACT_GRABBABLE ~= 0 then
    if m.action == ACT_MISCHA_SLAP then
      o.oFaceAngleYaw = obj_angle_to_object(o, m.marioObj) + 0x8000
      o.oMoveAngleYaw = obj_angle_to_object(o, m.marioObj) + 0x8000
      o.oPosY = m.pos.y + 50
      o.oVelY = 35
      o.oForwardVel = 25
      m.forwardVel = -65
      if obj_has_behavior_id(o, id_bhvKingBobomb) ~= 0 or obj_has_behavior_id(o, id_bhvChuckya) ~= 0 or obj_has_behavior_id(o, id_bhvPenguinBaby) ~= 0 then
        o.oAction = 4
      elseif obj_has_behavior_id(o, id_bhvBowser) ~= 0 and o.oAction ~= 1 then
        o.oAction = 1
        o.oForwardVel = 65
      end
      
      if obj_has_behavior_id(o, id_bhvMips) ~= 0 then
        m.input = m.input | INPUT_INTERACT_OBJ_GRABBABLE
        if o.oSyncID ~= 0 then
              network_send_object(o, true)
        end
      end
			
    end
     end
end