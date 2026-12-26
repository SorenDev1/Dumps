-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local EmptyButton = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").EmptyButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "misc", "kit-viewport").KitViewport
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds

local function v1(p1, p2) -- line: 10
    -- upvalues: Flamework (copy), EmptyButton (copy), src (copy), KitViewport (copy), ClientStore (copy), BedwarsAppIds (copy)
    local _ = p2.useState

    local function v2() -- line: 12
        -- upvalues: Flamework (copy), ClientStore (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_SHOP_APP, {
            SelectedKit = ClientStore:getState().Bedwars.kit
        })
    end

    local kit = p1.store.Bedwars.kit
    local v3 = if kit and p1.store.Bedwars.equippedKitSkins then p1.store.Bedwars.equippedKitSkins[kit] else nil

    return src.createElement(EmptyButton, {
        Size = p1.Size or UDim2.fromScale(1, 1),
        AnchorPoint = p1.AnchorPoint,
        Position = p1.Position,
        SizeConstraint = "RelativeYY",
        [src.Event.MouseButton1Click] = function() -- line: 27
            -- upvalues: Flamework (copy), ClientStore (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_SHOP_APP, {
                SelectedKit = ClientStore:getState().Bedwars.kit
            })
        end
    }, {
        src.createElement(KitViewport, {
            Kit = kit,
            Skin = v3,
            Size = UDim2.fromScale(1, 1)
        })
    })
end

return {
    HotbarKitViewport = src2.new(src)(v1)
}
