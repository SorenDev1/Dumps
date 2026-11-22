-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local t1 = {
    openedPositionX = 0.5,
    closedPositionX = 1.5,
    openedPositionY = 0.1,
    closedPositionY = 0.1,
    maxRowSizeX = 650,
    maxRowSizeY = 36,
    heightScale = DeviceUtil.isSmallScreen() and 0.8 or 0.6,
    widthScale = DeviceUtil.isSmallScreen() and 0.6 or 0.6,
    maxRowSize = Vector2.new(650, 36),
    visible = {
        columnHeaders = true,
        teamCards = true
    },
    bgTransparency = {
        columnHeaders = 0.5,
        cardHeader = 0.4,
        playerRow = 0.4
    },
    columns = {
        left = {
            totalWidth = 0.9,
            avatar = {
                width = 36 - (DeviceUtil.isSmallScreen() and 8 or 0)
            },
            players = {
                leftPadding = 0.05
            }
        },
        right = {
            totalWidth = 0.1,
            stats = {
                width = 0.7
            },
            kills = {
                width = 0.1
            }
        }
    },
    rows = {
        columnHeaders = {
            bottomBorderHeight = 1
        },
        cards = {
            height = 0.93,
            scrollingHeight = 1,
            card = {
                height = 0,
                cardHeader = {
                    height = 0.07
                },
                playerRow = {
                    height = 0.07,
                    bottomBorderHeight = 1
                }
            }
        }
    }
}

return {
    calcCardsDimensions = function() -- line: 6
        -- upvalues: Workspace (copy), t1 (copy)
        local v1 = Workspace.CurrentCamera.ViewportSize.X * t1.widthScale
        local v2 = Workspace.CurrentCamera.ViewportSize.Y * t1.heightScale

        return {
            v1 / 2,
            v2 * t1.rows.cards.height
        }
    end,
    tabListLayout = t1
}
