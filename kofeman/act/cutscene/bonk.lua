_G.ACT_MISCHA_BONK = allocate_mario_action(ACT_GROUP_CUTSCENE | ACT_FLAG_AIR | ACT_FLAG_INVULNERABLE)

function act_mischa_bonk(m)
  if (m.actionTimer < 16) then
    play_sound(SOUND_ACTION_UNSTUCK_FROM_GROUND, m.marioObj.header.gfx.cameraToObject)
    set_mario_anim_with_accel(m, CHAR_ANIM_SHOCKED, 0x10000/m.actionTimer)
    mario_set_forward_vel(m, 1)
    m.marioObj.header.gfx.pos.x = m.pos.x + sins(m.faceAngle.y) * 25
      m.pos.z = m.marioObj.header.gfx.pos.z + coss(m.faceAngle.y) * 25
    m.vel.y = MISCHA_JUMP_HEIGHT/4
    if (m.wall ~= nil) then
      m.faceAngle.y = atan2s(m.wall.normal.z, m.wall.normal.x) + 0x8000
      m.marioObj.header.gfx.angle.y = m.faceAngle.y
    end
    
    if (m.controller.buttonPressed & A_BUTTON ~= 0) then
      m.actionTimer = 16
      end
    
  elseif (m.actionTimer > 15 and m.actionTimer < 25) then
   perform_air_step(m, 0)
   m.vel.x = sins(m.faceAngle.y) * -MISCHA_TOP_SPEED/2
    m.vel.z = coss(m.faceAngle.y) * -MISCHA_TOP_SPEED/2
   set_mario_animation(m, CHAR_ANIM_BACKWARD_SPINNING)
   else
     set_mario_action(m, ACT_MISCHA_JUMP, 1)
    end
  
  m.actionTimer = m.actionTimer + 1
end

hook_mario_action(ACT_MISCHA_BONK, {every_frame = act_mischa_bonk, gravity = mischa_gravity})