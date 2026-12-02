EQUIPMENT_NAMES = {
    GS = TEXT.gs,
    SNS = TEXT.sns,
    HMR = TEXT.hmr,
    LNC = TEXT.lnc,
    LS = TEXT.ls,
    SAXE = TEXT.saxe,
    HH = TEXT.hh,
    DB = TEXT.db,
    GL = TEXT.gl,
    HBG = TEXT.hbg,
    LBG = TEXT.lbg,
    BOW = TEXT.bow,
    CATHELM = TEXT.cat_helm,
    CATWPN = TEXT.cat_wpn,
    CATPLATE = TEXT.cat_plate,
    ARMS = TEXT.arms,
    LEGS = TEXT.legs,
    BODY = TEXT.chest,
    WAIST = TEXT.waist,
    HEAD = TEXT.head,
}
function load_equipment (eq_type) --> table[int], table[str], int
    file_list = {}
    names = {}
    parts = ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files2", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files3", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files4", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files5", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files6", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files7", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files8", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files9", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files10", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files11", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files12", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files13", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files14", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files15", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files16", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files17", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files18", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files19", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files20", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files21", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files22", "")
    parts = parts..ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/"..eq_type..".ini", "files23", "")
    count = 0
    for file in string.gmatch(parts, "([^;]+)") do
        table.insert(file_list, string.sub(file, -4, -1))
        table.insert(names, string.sub(file, 1, -5))
        count += 1
    end
    return file_list, names, count
end

function load_cat_set_list() --> table[str], int
    names = {}
    count = 0
    sets = ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/CATSET.ini", "sets", "")
    for set in string.gmatch(sets, "([^,]+)") do
        table.insert(names, set)
        count += 1
    end
    return names, count
end

function load_set_list() --> table[str], int
    category_ids = ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/SET.ini", "categories", "")
    categories = {}
    local category_names = {}
    for category_id in string.gmatch(category_ids, "([^,]+)") do
        local cat_info = {}
        for field in string.gmatch(category_id, "([^|]+)") do
            table.insert(cat_info, field)
        end
        table.insert(category_names, cat_info[2])
        categories[cat_info[2]] = {
            names = {},
            count = 0
        }
        sets = ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/SET.ini", cat_info[1], "")
        for set in string.gmatch(sets, "([^,]+)") do
            table.insert(categories[cat_info[2]]["names"], set)
            categories[cat_info[2]]["count"] += 1
        end
    end
    return categories, category_names
end

function load_cat_set (name) --> str
    return ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/CATSET.ini", name, "")
end

function load_cat_set_from_id (id) --> str
    local names, count = load_cat_set_list()
    return load_cat_set(names[id+1])
end

function load_set (name) --> str
    return ini.read(data_dir.."/"..language.."/EQUIPMENT_LIST/SET.ini", name, "")
end

function select_replace (equip_type) --> nil
    local set_names, set_count, categories, cat_names, cat_idx, parts
    if equip_type == "SET" then
        categories, cat_names = load_set_list()
        cat_human_names = cat_names
    elseif equip_type == "CATSET" then
        set_names, set_count = load_cat_set_list()
        cat_names = {"Cat"}
        cat_human_names = {"Felyne"}
        categories = {
            Cat = {
                names = set_names,
                count = set_count
            }
        }
    else
        parts, set_names, set_count = load_equipment(equip_type)
        cat_names = {EQUIPMENT_NAMES[equip_type]}
        cat_human_names = {EQUIPMENT_NAMES[equip_type]}
        categories = {}
        categories[EQUIPMENT_NAMES[equip_type]] = {
            names = set_names,
            count = set_count
        }
    end

    cat_idx = 1
    set_names = categories[cat_names[cat_idx]]["names"]
    set_count = categories[cat_names[cat_idx]]["count"]

    local index_s, y_s = 1, 17

    while true do
    buttons.read()

    if game_sel_bg then game_sel_bg:blit(0,0) end
    if atlas.image then
        if circle_to_confirm then
            atlas:draw("circle", 381, 257)
            atlas:draw("cross", 433, 257)
        else
            atlas:draw("cross", 381, 257)
            atlas:draw("circle", 433, 257)
        end
    end

    screen.print(448, 257, TEXT.exit, 0.6)
    screen.print(394, 257, TEXT.select, 0.6)

    if #cat_names > 1 and atlas.image then
        atlas:draw("l_button", 100, 12)
        atlas:draw("r_button", 362, 12)
    end
    
    screen.print(240 - screen.textwidth(cat_human_names[cat_idx], 1) / 2, 12, cat_human_names[cat_idx]:gsub("_", " "), 1, color.black)
    local max = set_count < 15+index_s and set_count or 15+index_s
    y_s = 40
    screen.print(25, y_s, ">", 0.6, color.black)
    screen.print(12, 257, index_s.."/"..set_count, 0.6, color.white)
    for i=index_s, max do
        screen.print(35, y_s, set_names[i], 0.6, color.black)
        y_s = y_s + 12
    end

    if buttons.down then
        index_s += 1
    elseif buttons.up then
        index_s -= 1
    elseif buttons.right then
        index_s = math.min(set_count, index_s+10)
    elseif buttons.left then
        index_s = math.max(1, index_s-10)
    elseif buttons.r then
        cat_idx += 1
    elseif buttons.l then
        cat_idx -= 1
    end
    
    if cat_idx < 1 then
        cat_idx = #cat_names
    elseif cat_idx > #cat_names then
        cat_idx = 1
    end

    if buttons.l or buttons.r then
        set_names = categories[cat_names[cat_idx]]["names"]
        set_count = categories[cat_names[cat_idx]]["count"]
        index_s = math.min(set_count, index_s)
    end

    if index_s < 1 then
        index_s, y_s = set_count, set_count*12+22
    end

    if index_s > set_count then
        index_s = 1
    end

    if (circle_to_confirm and buttons.circle) or (not circle_to_confirm and buttons.cross) then -- confirm button
        if equip_type == "SET" then
            return load_set(set_names[index_s]), set_names[index_s]
        elseif equip_type == "CATSET" then
            return load_cat_set(set_names[index_s]), index_s - 1
        else
            return parts[index_s], index_s - 1
        end
    elseif (circle_to_confirm and buttons.cross) or (not circle_to_confirm and buttons.circle) then -- cancel button
        return nil
    end

    screen.flip()
    end
end
