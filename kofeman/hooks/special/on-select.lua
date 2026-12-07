function on_mischa_select(charID)
  if (charSelect.character_get_current_number() ~= CT_MISCHA) then
    reset_dialog_override_pos()
    texture_override_reset("texture_font_aliased")
    hud_show()
  else
    texture_override_set("texture_font_aliased", get_texture_info("font-red-guy"))
    hud_hide()
  end
  
end