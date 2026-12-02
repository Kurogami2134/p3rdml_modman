collectgarbage()
color.loadpalette()

file = io.open("VERSION", "r")
VERSION = file:read()
VERSION_NAME = file:read()
file:close()


dofile "code/atlas.lua"
dofile "code/msg_box.lua"
dofile "code/iso_patching.lua"

if not game_sel_bg then game_sel_bg=image.load("assets/game_sel_background.png") end
if not atlas.image then atlas.image=image.load("assets/atlas.png") end
if not p3rd_logo then p3rd_logo=image.load("assets/p3rd_logo.png") end
if not p3rd_hd_logo then p3rd_hd_logo=image.load("assets/p3rd_hd_logo.png") end
if not fuc_logo then fuc_logo=image.load("assets/fuc_logo.png") end

dofile "code/options_screen.lua"
dofile "code/load_options.lua"


buttons.interval(10, 10)

selection = default_game - 1

while true do
    buttons.read()

    if game_sel_bg then game_sel_bg:blit(0,0) end
    
    local input_msg = " ::triangle::"..TEXT.patch.." ::square::"..TEXT.options..(circle_to_confirm and " ::circle::"..TEXT.select.." ::cross::"..TEXT.exit or " ::cross::"..TEXT.select.." ::circle::"..TEXT.exit)
    sp_print(input_msg, 476-sp_text_width(input_msg, 0.6), 257, 0.6)

    if selection == 0 then  -- No HD
        if p3rd_hd_logo then p3rd_hd_logo:blit(246, 61, 1, 1, 222, 150) end
        if fuc_logo then fuc_logo:blit(369, 1, 1, 1, 109, 61) end
        draw.fillrect(0, 0, 480, 256, color.new(1, 1, 1, 179))
        if p3rd_logo then p3rd_logo:blit(12, 61, 1, 1, 222, 150) end
    elseif selection == 1 then  -- HD
        if p3rd_logo then p3rd_logo:blit(12, 61, 1, 1, 222, 150) end
        if fuc_logo then fuc_logo:blit(369, 1, 1, 1, 109, 61) end
        draw.fillrect(0, 0, 480, 256, color.new(1, 1, 1, 179))
        if p3rd_hd_logo then p3rd_hd_logo:blit(246, 61, 1, 1, 222, 150) end
    elseif selection == 2 then  -- FUC
        if p3rd_logo then p3rd_logo:blit(12, 61, 1, 1, 222, 150) end
        if p3rd_hd_logo then p3rd_hd_logo:blit(246, 61, 1, 1, 222, 150) end
        draw.fillrect(0, 0, 480, 256, color.new(1, 1, 1, 179))
        if fuc_logo then fuc_logo:blit(369, 1, 1, 1, 109, 61) end
    end

    screen.print(23, 257, VERSION)
    screen.print(120, 258, VERSION_NAME, 0.5)

    if buttons.right then
        selection = selection + 1
    elseif buttons.left then
        selection = selection - 1
    elseif buttons.square then
        options_screen()
        load_options()
    elseif (circle_to_confirm and buttons.cross) or (not circle_to_confirm and buttons.circle) then -- cancel button
        break
    elseif (circle_to_confirm and buttons.circle) or (not circle_to_confirm and buttons.cross) then -- confirm button
        if selection == 0 then
            game_version = "NOHD"
            modloader_root = "P3RDML"
            enabled_db = "user/nohd/enabled.ini"
            replaced_db = "user/nohd/replaced_files.ini"
            dest_ids_db = "user/nohd/dest_ids.ini"
            data_dir = "DATA"
            anim_start_offset = 0x99C0000
            MODS_DIR = "MODS/"
            dofile "code/main.lua"
        elseif selection == 1 then
            game_version = "HD"
            modloader_root = "P3RDHDML"
            enabled_db = "user/hd/enabled.ini"
            replaced_db = "user/hd/replaced_files.ini"
            dest_ids_db = "user/hd/dest_ids.ini"
            data_dir = "DATA_HD"
            anim_start_offset = 0x0B000400
            MODS_DIR = "MODS/"
            dofile "code/main.lua"
        elseif selection == 2 then
            game_version = "FUC"
            modloader_root = "PSP/SAVEDATA/FUCDAT"
            enabled_db = "user/fuc/enabled.ini"
            replaced_db = "user/fuc/replaced_files.ini"
            dest_ids_db = "user/fuc/dest_ids.ini"
            data_dir = "DATA_FU"
            anim_start_offset = 0x08800250
            MODS_DIR = "FU_MODS/"
            dofile "code/fu_main.lua"
        end
    elseif buttons.triangle then
        patch_menu()
    end

    if selection > 2 then
        selection = 0
    elseif selection < 0 then
        selection = 2
    end

    screen.flip()
end
