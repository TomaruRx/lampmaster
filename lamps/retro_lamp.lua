local function toggle_lamp(pos, node, clicker, itemstack)
    local player_name = clicker:get_player_name()

    if core.is_protected(pos, player_name) then
        core.record_protection_violation(pos, player_name)
        return itemstack
    end

    local next_name
    if node.name == "lampmaster:retro_lamp_off" then
        next_name = "lampmaster:retro_lamp_on"
    else
        next_name = "lampmaster:retro_lamp_off"
    end

    core.swap_node(pos, {
        name = next_name,
        param2 = node.param2,
    })

    return itemstack
end

-- 消灯
core.register_node("lampmaster:retro_lamp_off", {
    description = "Retro Lamp",
    tiles = {"../textures/retro_lamp_off.png"},
    groups = {dig_immediate = 3},
    on_rightclick = toggle_lamp,
})

-- 点灯
core.register_node("lampmaster:retro_lamp_on", {
    description = "Retro Lamp (ON)",
    tiles = {"../textures/retro_lamp_on.png"},
    paramtype = "light",
    light_source = core.LIGHT_MAX,
    groups = {dig_immediate = 3, not_in_creative_inventory = 1},
    drop = "lampmaster:retro_lamp_off",
    on_rightclick = toggle_lamp,
})