local gc = {}

local entity_path = "__Warehousing__/graphics/entity/"

gc.connector_sprite = function(scale, shift, shift_shadow)
    local connector_sprite_data = {
        connector_main = {
            filename = entity_path .. "connector.png",
            width = 84,
            height = 136,
            shift = shift,
            scale = scale,
        },
        connector_shadow = {
            filename = entity_path .. "connector-shadow.png",
            width = 68,
            height = 33,
            draw_as_shadow = true,
            shift = shift_shadow,
            scale = scale,
        },
        led_blue = { filename = "__core__/graphics/empty.png", size = 1 },
        led_green = { filename = "__core__/graphics/empty.png", size = 1 },
        led_red = { filename = "__core__/graphics/empty.png", size = 1 },
        led_light = { type = "basic", intensity = 0, size = 0 }
    }
    return connector_sprite_data
end

gc.warehouse_basic_picture = function(scale, shift_shadow)
    local picture = {
        layers = {
            {
                filename = entity_path .. "warehouse/warehouse-basic.png",
                width = 520,
                height = 480,
                scale = scale,
            },
            {
                filename = entity_path .. "warehouse/warehouse-basic-shadow.png",
                width = 520,
                height = 480,
                shift = shift_shadow,
                scale = scale,
                draw_as_shadow = true,
            },
        }
    }
    return picture
end

gc.storehouse_basic_picture = function(scale, shift_shadow)
    local picture = {
        layers = {
            {
                filename = entity_path .. "storehouse/storehouse-basic.png",
                width = 256,
                height = 256,
                scale = scale,
            },
            {
                filename = entity_path .. "storehouse/storehouse-basic-shadow.png",
                width = 256,
                height = 256,
                shift = shift_shadow,
                scale = scale,
                draw_as_shadow = true,
            },
        }
    }
    return picture
end

gc.chest_animation_warehouse = function(logistic_type, scale, chest_animation_scale, chest_animation_scale, chest_shift, shadow_shift)
    local warehouse_animation = {
        layers = {
            {
                filename = "__Warehousing__/graphics/entity/warehouse/warehouse-" .. logistic_type .. ".png",
                width = 520,
                height = 480,
                repeat_count = 7,
                scale = scale,
            },
            {
                filename = "__Warehousing__/graphics/entity/warehouse/warehouse-chest-anim.png",
                width = 44,
                height = 44,
                frame_count = 7,
                shift = chest_shift,
                scale = chest_animation_scale,
            },
            {
                filename = "__Warehousing__/graphics/entity/warehouse/warehouse-basic-shadow.png",
                width = 520,
                height = 480,
                shift = shadow_shift,
                scale = scale,
                repeat_count = 7,
                draw_as_shadow = true,
            },
        },
    }
    return warehouse_animation
end

gc.chest_animation_storehouse = function(logistic_type, scale, chest_animation_scale, chest_animation_scale, chest_shift, shadow_shift)
    local storehouse_animation = {
        layers = {
            {
                filename = "__Warehousing__/graphics/entity/storehouse/storehouse-" .. logistic_type .. ".png",
                width = 256,
                height = 256,
                repeat_count = 7,
                scale = scale,
            },
            {
                filename = "__Warehousing__/graphics/entity/storehouse/storehouse-chest-anim.png",
                width = 74,
                height = 74,
                frame_count = 7,
                shift = chest_shift,
                scale = chest_animation_scale,
            },
            {
                filename = "__Warehousing__/graphics/entity/storehouse/storehouse-basic-shadow.png",
                width = 256,
                height = 256,
                shift = shadow_shift,
                scale = scale,
                repeat_count = 7,
                draw_as_shadow = true,
            },
        },
    }
    return storehouse_animation
end

return gc
