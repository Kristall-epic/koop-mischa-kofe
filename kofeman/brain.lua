local thisMod = get_active_mod()
--[[
for i, file in ipairs(get_mod_files(thisMod, "anims")) do
  require((file:sub(1, -5)))
end
]]

require("anims/walk")
require("anims/idle")
require("anims/kazotsky")
require("anims/slap-pound")
require("anims/slapidle")
require("anims/slapmove")
require("anims/spin")

--air thing
require("act/air/ground-slap-air")
require("act/air/jump")
require("act/air/lunge")
require("act/air/slap")
require("act/air/spinjump")

--ground the thign
require("act/ground/ground-slap-land")
require("act/ground/kazotsky")
require("act/ground/ledge")
require("act/ground/tornado")
require("act/ground/walk")
require("act/ground/slap")

--ono i can't controsl the kofeman
require("act/cutscene/door")
require("act/cutscene/bonk")

--idk you don't fit anywhere else
require("act/special/swim")
require("act/special/kart")
require("act/special/polegrab")

--make the hook functions exist
require("hooks/every-frame/heartbeat")
require("hooks/every-frame/hud")
require("hooks/every-frame/icon")
require("hooks/every-frame/metal-cap-water")

require("hooks/special/before-act")
require("hooks/special/cheatcodes")
require("hooks/special/on-interact")
require("hooks/special/on-select")
require("hooks/special/on-warp")


function moveset_mischa()
  charSelect.character_hook_moveset(CT_MISCHA, HOOK_MARIO_UPDATE, mischa_update)
  charSelect.character_hook_moveset(CT_MISCHA, HOOK_BEFORE_SET_MARIO_ACTION, mischa_before_act)
	charSelect.character_hook_moveset(CT_MISCHA, HOOK_ON_INTERACT, mischa_interact)
  charSelect.character_hook_moveset(CT_MISCHA, HOOK_BEFORE_PHYS_STEP, mischa_physics)
  charSelect.character_hook_moveset(CT_MISCHA, HOOK_UPDATE, updateCam)
  --charSelect.character_hook_moveset(CT_MISCHA, HOOK_ON_SCREEN_TRANSITION, on_transition)
  charSelect.character_hook_moveset(CT_MISCHA, HOOK_ON_HUD_RENDER_BEHIND, mischa_hud)
  charSelect.hook_on_character_change(on_mischa_select)
  charSelect.character_hook_moveset(CT_MISCHA, HOOK_ON_WARP, mischa_warp)
  --charSelect.character_hook_moveset(CT_MISCHA, HOOK_ON_DEATH, on_death)
  --charSelect.character_hook_moveset(CT_MISCHA, HOOK_ON_DIALOG, mischa_dialog)
	charSelect.character_hook_moveset(CT_MISCHA, HOOK_ON_CHAT_MESSAGE, mischa_cheatcodes)
	charSelect.character_hook_moveset(CT_MISCHA, HOOK_ALLOW_FORCE_WATER_ACTION, mischa_metalcap)
 -- charSelect.character_hook_moveset(CT_MISCHA, HOOK_ON_MODS_LOADED, mischa_on_start)
 -- charSelect.character_hook_moveset(CT_MISCHA, HOOK_ON_PLAY_MODE_UPDATE, playmode)
  --hook_event(HOOK_ON_GEO_PROCESS, updateGeo)
	charSelect.character_hook_moveset(CT_MISCHA, HOOK_MARIO_OVERRIDE_FLOOR_CLASS, coyote_time_protect)
	--charSelect.character_hook_moveset(CT_MISCHA, HOOK_OBJECT_SET_MODEL, set_kofe_model)
end