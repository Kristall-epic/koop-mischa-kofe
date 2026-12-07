-- name: [CS] \\#f73c2c\\Mischa Kofe
-- description: KOFE BREAK!!!! Straight from 1998, Mischa Kofe is a character from the N64 Arcade-Platformer game "Kofe Break 64" which is about brewing as much coffee as possible under a time limit. His moveset is built from the ground up, giving him a more unique experience

require("kofeman/brain")

function on_char_select_load()
  
CT_MISCHA = charSelect.character_add(
        "Mischa",
        {'KOFE BREAK!!!!'},
        "Kristall",
        "aa0000", 
        E_MODEL_MISCHA,
        CT_MARIO, 
        nil,
        1.5
    )
    
    anims_mischa = {
    [CHAR_ANIM_IDLE_HEAD_LEFT] = 'mischa_idle',
    [CHAR_ANIM_IDLE_HEAD_RIGHT] = 'mischa_idle',
    [CHAR_ANIM_IDLE_HEAD_CENTER] = 'mischa_idle',
		[MISCHA_ANIM_IDLE] = "mischa_idle",
    [MISCHA_ANIM_SLAP_IDLE] = "mischa_slapidle",
    [MISCHA_ANIM_SLAP_MOVE] = "mischa_slapmove",
    [MISCHA_ANIM_TORNADO] = "mischa_spin",
    [MISCHA_ANIM_KAZOTSKY] = "mischa_kazotsky",
    [MISCHA_ANIM_RUN] = "mischa-walk",
		[MISCHA_ANIM_SLAP_POUND] = "mischa-slap-pound",
		[0xD2] = "mischa_kazotsky"
  }
  
local PALETTE_ATTIRE_OF_GRACE = {
  	[PANTS] = "425974", 
  	[SHIRT] = "f73c2c", 
  	[GLOVES] = "ffffff", 
  	[SHOES] = "82000d", 
  	[HAIR] = "321e1e", 
  	[SKIN] = "ffdca8", 
  	[CAP] = "f73c2c", 
  	[EMBLEM] = "1c1c1c"
}
charSelect.character_add_palette_preset(E_MODEL_MISCHA, PALETTE_ATTIRE_OF_GRACE, "Attire of Grace")

local PALETTE_BLUE_ALLIANCE = {
  	[PANTS] = "3a3334", 
  	[SHIRT] = "4848ff", 
  	[GLOVES] = "afafaf", 
  	[SHOES] = "2b3ba2", 
  	[HAIR] = "ffd959", 
  	[SKIN] = "ffc796", 
  	[CAP] = "4848ff", 
  	[EMBLEM] = "ffe539"
}
charSelect.character_add_palette_preset(E_MODEL_MISCHA, PALETTE_BLUE_ALLIANCE, "Blue Alliance")

local PALETTE_DESTINY_FOREST = {
  	[PANTS] = "13101e", 
  	[SHIRT] = "85bd81", 
  	[GLOVES] = "d2cabd", 
  	[SHOES] = "729750", 
  	[HAIR] = "790613", 
  	[SKIN] = "ffb284", 
  	[CAP] = "85bd81", 
  	[EMBLEM] = "780c28"
}
charSelect.character_add_palette_preset(E_MODEL_MISCHA, PALETTE_DESTINY_FOREST, "Destiny Forest")

local PALETTE_EASTERN_CAVERNS = {
  	[PANTS] = "33394d", 
  	[SHIRT] = "4d1677", 
  	[GLOVES] = "916cca", 
  	[SHOES] = "271c45", 
  	[HAIR] = "090c09", 
  	[SKIN] = "ffdca8", 
  	[CAP] = "390e52", 
  	[EMBLEM] = "2e1f42"
}
charSelect.character_add_palette_preset(E_MODEL_MISCHA, PALETTE_EASTERN_CAVERNS, "Eastern Caverns")

local PALETTE_FRIENDLY_COLLEAGUE = {
  	[PANTS] = "ff44ff", 
  	[SHIRT] = "930090", 
  	[GLOVES] = "ff99ff", 
  	[SHOES] = "aa2c66",
  	[HAIR] = "f365da", 
  	[SKIN] = "ffdbbf", 
  	[CAP] = "930090", 
  	[EMBLEM] = "812b8b"
}
charSelect.character_add_palette_preset(E_MODEL_MISCHA, PALETTE_FRIENDLY_COLLEAGUE, "Friendly Colleague")

charSelect.character_add_animations(E_MODEL_MISCHA, anims_mischa)
    
    voice_mischa = {
      [800] = SOUND_MISCHA_STEP,
    }
    
   -- charSelect.character_add_voice(E_MODEL_MISCHA, voice_mischa)
    
    MISCHA_KOFECAM = charSelect.add_option("Camera of Mischa Kofe", 0, 1, {"Vanilla Cam", "Kofe Kamepa"}, true)
    
    charSelect.character_add_texture_replacement(CT_MISCHA, "texture_font_aliased", get_texture_info("font-red-guy"))
    
		--charSelect.character_add_menu_instrumental(CT_MISCHA, SOUND_THEME)
		
		--charSelect.character_add_model_replacement(CT_MISCHA, E_MODEL_YELLOW_COIN, E_MODEL_KOFE, true)
		--charSelect.character_add_model_replacement(CT_MISCHA, E_MODEL_YELLOW_COIN_NO_SHADOW, E_MODEL_KOFE, true)
		
		--charSelect.character_add_model_replacement(CT_MISCHA, E_MODEL_RED_COIN, E_MODEL_RED_KOFE, true)
		--charSelect.character_add_model_replacement(CT_MISCHA, E_MODEL_RED_COIN_NO_SHADOW, E_MODEL_RED_KOFE, true)
		
		--charSelect.character_add_model_replacement(CT_MISCHA, E_MODEL_STAR, E_MODEL_BIG_KOFE, true)
		
		charSelect.character_add_graffiti(CT_MISCHA, TEX_MISCHA_GRAFFITI)
		
		charSelect.character_add_menu_instrumental(CT_MISCHA, MISCHA_THEME)
		
    moveset_mischa()
    
	charSelect.character_add_moveset_tutorial(CT_MISCHA, "Rinut'sya", "Press A in the air to lunge forward! You'll cover more distance the faster you're falling.", ACT_MISCHA_LUNGE)
	
	charSelect.character_add_moveset_tutorial(CT_MISCHA, "Shlepok", "Press B in the ground or air to SLAP", function() m = gMarioStates[0] return (m.action == ACT_MISCHA_SLAP or m.action == ACT_MISCHA_SLAP_AIR) end)
	
	charSelect.character_add_moveset_tutorial(CT_MISCHA, "Stena Shlepok", "Approach a wall while slapping to thrust yourself upwards! You can climb opposite facing walls with it.", function() m = gMarioStates[0] return (m.action == ACT_MISCHA_SLAP_AIR and m.wall ~= nil) end)
	
	charSelect.character_add_moveset_tutorial(CT_MISCHA, "Tornado", "Press Z on the ground to start a tornado, you'll have to SPIN your JOYSTICK in CIRCLES to keep the tornado going!", function() m = gMarioStates[0] return (m.action == ACT_MISCHA_TORNADO and m.actionTimer > 90) end)
	
	charSelect.character_add_moveset_tutorial(CT_MISCHA, "Whirlpooling", "You can grab up to 5 small enemies and grabbles\nwith your tornado! You can stop by\npressing A then air Slapping", function() m = gMarioStates[0] return (#tornadoGrabs[network_global_index_from_local(0)].o > 0) end)

  charSelect.character_add_moveset_tutorial(CT_MISCHA, "Slap Pound", "Press B while holding Z on the air to start falling with force!", ACT_MISCHA_GROUND_SLAP_AIR)
	
	charSelect.character_add_moveset_tutorial(CT_MISCHA, "Slap Pound Bounce", "Great! Now try holding A as you land a slap pound!", function() m = gMarioStates[0] return (m.action == ACT_MISCHA_TORNADO_AIR and m.prevAction == ACT_MISCHA_GROUND_SLAP_LAND) end)

  charSelect.character_add_moveset_tutorial(CT_MISCHA, "Ledge Climbing", "Hold Z in the air near a ledge\nto begin climbing! Continue \nholding Z while on the ledge! You can move your\njoystick around to move!", function() m = gMarioStates[0] return m.action == ACT_MISCHA_LEDGE and m.actionTimer > 70 end)
	
	charSelect.character_add_moveset_tutorial(CT_MISCHA, "Charged Wall slap", "Ok, time for the COOL strats\n\nWhile on a tornado, spin in circles to build up speed, then\n start moving towards a wall, then Jump [A] and\n Slap [B] right before you meet the wall.\nIf done correctly you should gain WAYY more height.", function() m = gMarioStates[0] return (m.action == ACT_MISCHA_SLAP_AIR and m.prevAction == ACT_MISCHA_TORNADO_AIR and m.wall and m.vel.y > 50) end)

  charSelect.character_add_moveset_tutorial(CT_MISCHA, "Slap Pound Wall Boost", "Ok now, try starting a slap pound\nand move so you're touching a wall, then hold [A] as you land.\nYou should gain a bunch of horizontal velocity.", function() m = gMarioStates[0] return m.wall ~= nil and m.action == ACT_MISCHA_TORNADO_AIR and m.prevAction == ACT_MISCHA_GROUND_SLAP_LAND end)
	
	charSelect.character_add_moveset_tutorial(CT_MISCHA, "Kazotsky Kick", "Mischa's russian, so he's required by archetype law\nto know how to do the silly dance.\nHold both [B] and [Z] on the ground to dance!", ACT_MISCHA_KICK)
end

hook_event(HOOK_ON_MODS_LOADED, on_char_select_load)