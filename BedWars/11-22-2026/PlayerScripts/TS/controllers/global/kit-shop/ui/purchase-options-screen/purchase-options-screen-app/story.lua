-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local PurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "purchase-button").PurchaseButton
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local PurchaseOptionsScreenApp = RuntimeLib.import(script, script.Parent, "purchase-options-screen-app").PurchaseOptionsScreenApp

return function(p1) -- line: 9
    -- upvalues: src (copy), PurchaseButton (copy), CreateRoduxApp (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), PurchaseOptionsScreenApp (copy)
    local v1 = getBedwarsKitMeta(BedwarsKit.JELLYFISH)
    local v2 = CreateRoduxApp("PurchaseOptionScreenApp", PurchaseOptionsScreenApp, {}, {
        Description = "Please select your payment method.",
        Title = "Purchase " .. v1.name .. " Kit",
        Image = v1.renderImage,
        Buttons = {
            src.createElement(PurchaseButton, {
                Size = UDim2.new(0.4, 0, 1, 0),
                Cost = {
                    {
                        robux = 100
                    }
                },
                OnClick = function() -- OnClick | line: 21
                end
            }),
            src.createElement(PurchaseButton, {
                Size = UDim2.new(0.4, 0, 1, 0),
                Cost = {
                    {
                        bedcoin = 100
                    }
                },
                OnClick = function() -- OnClick | line: 27
                end
            })
        },
        OnExit = function() -- OnExit | line: 29
            print("Exit")
        end,
        OnBack = function() -- OnBack | line: 32
            print("Back")
        end
    }, {
        Parent = p1
    })

    return function() -- line: 38
        -- upvalues: v2 (copy), src (copy)
        src.unmount(v2)
    end
end
