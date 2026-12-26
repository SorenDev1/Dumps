-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ConfirmationModalApp = RuntimeLib.import(script, script.Parent, "confirmation-modal-base").ConfirmationModalApp

return function(p1) -- line: 8
    -- upvalues: src (copy), CreateRoduxApp (copy), BedwarsImageId (copy), Theme (copy), ConfirmationModalApp (copy)
    local v1 = CreateRoduxApp("ConfirmationModal", ConfirmationModalApp, {
        Title = "Rent Kit?",
        Body = "You don't have any kit rental passes for TRIXIE. You can receive rental passes by opening crates",
        PreviouslySelected = nil,
        PrimaryBtnProps = {
            Text = "USE RENTAL PASS",
            BackgroundColor3 = Theme.backgroundSuccess
        },
        PrimaryBtnChildren = {
            src.createElement("UIListLayout", {
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                SizeConstraint = "RelativeYY",
                Image = BedwarsImageId.KIT_RENTAL_PASS_ALL,
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(1, 0.7),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0.34, 0.5)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        },
        SecondaryBtnProps = {
            Text = "CANCEL"
        },
        OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 39
        end,
        OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 40
        end,
        AdditionalButtons = {
            {
                buttonProps = {
                    Text = "RENT",
                    LayoutOrder = -3
                },
                onClick = function() -- onClick | line: 46
                    return true
                end,
                childElements = {
                    src.createElement("UIListLayout", {
                        HorizontalAlignment = "Center",
                        VerticalAlignment = "Center",
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0.05, 0)
                    }),
                    src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        SizeConstraint = "RelativeYY",
                        Image = BedwarsImageId.BED_COIN_ICON,
                        ImageColor3 = Color3.fromRGB(255, 255, 255),
                        Size = UDim2.fromScale(1, 0.7),
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.fromScale(0.34, 0.5)
                    }, {
                        src.createElement("UIAspectRatioConstraint", {
                            AspectRatio = 1
                        })
                    })
                }
            }
        }
    }, {}, {
        Parent = p1
    })

    return function() -- line: 72
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
