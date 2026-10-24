function save_options (options) --> nil
    for _, option in pairs(options) do
        ini.write("user/options.ini", option.key, option.options[option.current][2])
    end
end

function options_screen () --> nil
    local LANG = {
        en = 1,
        sp = 2
    }
    local index = 1
    local y
    local options = {}
    table.insert(options,
        {
            name = TEXT.opt_confirm_button,
            current = circle_to_confirm and 2 or 1,
            options = {
                {"X", "false"},
                {"O", "true"}
            },
            key = "circle_to_confirm"
        })
    table.insert(options,
        {
            name = TEXT.opt_default_game,
            current = default_game,
            options = {
                {"P3rd", "p3rd"},
                {"P3rdHD", "p3rdhd"}
            },
            key = "default_game"
        })
    table.insert(options,
        {
            name = TEXT.opt_language,
            current = LANG[language],
            options = {
                {"English", "en"},
                {"Español", "sp"}
            },
            key = "language"
        })
    table.insert(options,
        {
            name = TEXT.always_clear,
            current = always_clear and 2 or 1,
            options = {
                {TEXT.no, "false"},
                {TEXT.yes, "true"}
            },
            key = "always_clear"
        })
    table.insert(options,
        {
            name = TEXT.opt_install_scripts,
            current = run_install_scripts and 2 or 1,
            options = {
                {TEXT.install_script_no, "false"},
                {TEXT.install_script_ok, "true"}
            },
            key = "run_install_scripts"
        })
    table.insert(options,
        {
            name = TEXT.use_ppsspp_ver,
            current = use_ppsspp_ver and 2 or 1,
            options = {
                {TEXT.use_ppsspp_ver_no, "false"},
                {TEXT.use_ppsspp_ver_yes, "true"}
            },
            key = "use_ppsspp_ver"
        })
    table.insert(options,
        {
            name = TEXT.media_unit_option,
            current = (media_unit == "ms0:/") and 1 or 2,
            options = {
                {TEXT.media_unit_ms0, "ms0:/"},
                {TEXT.media_unit_ef0, "ef0:/"}
            },
            key = "media_unit"
        })
    table.insert(options,
        {
            name = TEXT.cached_loading,
            current = cached_loading and 2 or 1,
            options = {
                {TEXT.no, "false"},
                {TEXT.yes, "true"}
            },
            key = "cached_loading"
        })
    
    frame = 0
    while true do
        buttons.read()

        frame = (frame + 1) % 100
        if game_sel_bg then game_sel_bg:blit(0,0) end
        screen.print(240 - screen.textwidth(TEXT.options_upper, 1) / 2, 12, TEXT.options_upper, 1, color.black)

        y = 60

        alpha = (3 * frame) * (frame < 51 and 1 or -1)
        if alpha < 0 then alpha = (alpha % 150) end

        draw.fillrect(0, y+index*12-12, 480, 14, color.new(50, 232, 1, alpha + 30))
        for _, option in pairs(options) do
            screen.print(120, y, option.name, 0.6, color.black)
            screen.print(320 - screen.textwidth(option.options[option.current][1], 0.6) / 2, y, option.options[option.current][1], 0.6, color.black)
            y += 12
        end

        if buttons.down then
            index += 1
            if index > #options then
                index = 1
            end
        elseif buttons.up then
            index -= 1
            if index < 1 then
                index = #options
            end
        elseif buttons.right then
            options[index].current += 1
            if options[index].current > #options[index].options then
                options[index].current = 1
            end
        elseif buttons.left then
            options[index].current -= 1
            if options[index].current < 1 then
                options[index].current = #options[index].options
            end
        end

        if atlas.image then
            if circle_to_confirm then
                atlas:draw("circle", 380, 257)
                atlas:draw("cross", 433, 257)
            else
                atlas:draw("cross", 380, 257)
                atlas:draw("circle", 433, 257)
            end
        end
        screen.print(448, 257, TEXT.exit, 0.6)
        screen.print(394, 257, TEXT.ok, 0.6)

        sp_print(" ::select::"..TEXT.clear_mod_cache, 200, 257, 0.6)

        screen.flip()
        if (circle_to_confirm and buttons.circle) or (not circle_to_confirm and buttons.cross) then -- confirm button 
            save_options(options)
        elseif (circle_to_confirm and buttons.cross) or (not circle_to_confirm and buttons.circle) then -- cancel button
            break
        elseif (buttons.select) then
            files.delete("user/mod_data_NOHD.json")
            files.delete("user/mod_list_NOHD.json")
            files.delete("user/mod_data_HD.json")
            files.delete("user/mod_list_HD.json")
            files.delete("user/mod_data_FUC.json")
            files.delete("user/mod_list_FUC.json")
        end
    end
end
