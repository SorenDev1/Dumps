-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

return {
    ClanPodiumBannerIcon = function(p1) -- ClanPodiumBannerIcon | line: 5
        -- upvalues: src (copy), Theme (copy)
        return src.createFragment({
            ClanPodiumBannerIconSurface = src.createElement("SurfaceGui", {
                LightInfluence = 1,
                ResetOnSpawn = false,
                Adornee = p1.Adornee,
                Face = Enum.NormalId.Front,
                SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
            }, {
                ClanEmblem = src.createElement("ImageLabel", {
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundTransparency = p1.Image == "" and 0 or 1,
                    BackgroundColor3 = Theme.backgroundTertiary,
                    Image = p1.Image,
                    ScaleType = Enum.ScaleType.Fit
                })
            })
        })
    end
}
