_G.ACT_MISCHA_DOOR = allocate_mario_action(ACT_GROUP_CUTSCENE | ACT_FLAG_INVULNERABLE)

function act_mischa_door(m)
  mischa = gMischaStates[0]
  
  local doorAngle = mischa.doorInteract.angle
  local doorPosX = mischa.doorInteract.x
  local doorPosZ = mischa.doorInteract.z
  
  perform_ground_step(m)
  if m.actionTimer < 25 then
    mario_set_forward_vel(m, lerp(m.forwardVel, 0, 0.5))
    set_mario_animation(m, MISCHA_ANIM_IDLE)
    m.faceAngle.y = approach_s16_asymptotic(m.faceAngle.y, doorAngle, MISCHA_TILT_SPEED)
    m.pos.x = lerp(m.pos.x, doorPosX, 0.2)
      m.pos.z = lerp(m.pos.z, doorPosZ, 0.2)
  elseif
    m.actionTimer < 35 and m.actionTimer > 20 then
      mario_set_forward_vel(m, lerp(m.forwardVel, 35, 0.2))
      set_mario_anim_with_accel(m, MISCHA_ANIM_RUN, 0x25000)
    elseif m.actionTimer > 35 then
      return set_mario_action(m, ACT_MISCHA_WALK, 0)
    end
  
  
  m.actionTimer = m.actionTimer + 1
end

hook_mario_action(ACT_MISCHA_DOOR, act_mischa_door)