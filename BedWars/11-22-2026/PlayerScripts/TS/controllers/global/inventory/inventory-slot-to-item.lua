-- https://lua.expert

local Workspace = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace

return {
    inventorySlotToItem = function(p1, p2, p3) -- inventorySlotToItem | line: 4
        -- upvalues: Workspace (copy)
        local v1 = if p2 == nil then {} else p2

        if not p1 then
            return nil
        end

        local v2

        for v3, v4 in v1 do
            local _ = v3 - 1

            if v4.tool == p1.tool == true then
                v2 = v4
                break
            end

            v2 = nil
        end

        if v2 == nil then
            v2 = nil

            for v5, v6 in v1 do
                local _ = v5 - 1

                if v6.itemType == p1.itemType == true then
                    v2 = v6
                    break
                end

                v2 = nil
            end
        end

        local tool = p1.tool
        local v7 = if tool ~= nil then tool elseif v2 == nil then v2 else v2.tool

        if not v7 then
            return nil
        end

        local t1 = {
            tool = v7,
            itemType = p1.itemType,
            amount = p1.amount
        }
        local v8 = if v2 == nil then v2 else v2.itemSkin

        if v8 == nil then
            v8 = v7:GetAttribute("ItemSkin")

            if v8 == nil then
                v8 = ""
            end
        end

        t1.itemSkin = v8

        if v2 ~= nil then
            v2 = v2.addedToBackpackTime
        end

        if v2 == nil then
            v2 = if p3 and p3.tool == v7 and p3.itemType == p1.itemType then p3.addedToBackpackTime else Workspace:GetServerTimeNow()
        end

        t1.addedToBackpackTime = v2

        return t1
    end
}
