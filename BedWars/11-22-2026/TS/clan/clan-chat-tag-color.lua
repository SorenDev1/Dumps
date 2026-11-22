-- https://lua.expert

local ClanUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Default = 0
t1[0] = "Default"
self.RedBlack = 1
t1[1] = "RedBlack"
self.Rainbow = 2
t1[2] = "Rainbow"
self.SolidBlue = 3
t1[3] = "SolidBlue"
self.SolidOrange = 4
t1[4] = "SolidOrange"
self.Void = 5
t1[5] = "Void"
self.RoseGold = 6
t1[6] = "RoseGold"
self.SolidScarlet = 7
t1[7] = "SolidScarlet"
self.SolidForest = 8
t1[8] = "SolidForest"
self.FireIce = 9
t1[9] = "FireIce"
self.BlackPink = 10
t1[10] = "BlackPink"
self.SolidGold = 11
t1[11] = "SolidGold"
self.SolidVoid = 12
t1[12] = "SolidVoid"
self.Aquamarine = 13
t1[13] = "Aquamarine"
self.Tropical = 14
t1[14] = "Tropical"
self.SolidBubblegum = 15
t1[15] = "SolidBubblegum"
self.SolidAzure = 16
t1[16] = "SolidAzure"
self.Flame = 17
t1[17] = "Flame"
self.Electric = 18
t1[18] = "Electric"
self.Popsicle = 19
t1[19] = "Popsicle"
self.PurpleBlueGreenNeon = 20
t1[20] = "PurpleBlueGreenNeon"
self.Pale = 21
t1[21] = "Pale"
self.SummerRush = 22
t1[22] = "SummerRush"
self.SolidMalachite = 23
t1[23] = "SolidMalachite"
self.SolidCoral = 24
t1[24] = "SolidCoral"
self.SolidLemonLime = 25
t1[25] = "SolidLemonLime"
self.SmokyRedYellow = 26
t1[26] = "SmokyRedYellow"

return {
    ClanChatTagColorOptions = self,
    ChatTagColorDefinition = {
        [self.Default] = {
            kind = "Color",
            name = "White Clan Tag (Default)",
            color = ClanUtil.DEFAULT_CLAN_TAG_COLOR
        },
        [self.RedBlack] = {
            kind = "Gradient",
            name = "Red-Black Gradient Clan Tag",
            gradient = ColorSequence.new(Color3.fromHex("D31B0D"), Color3.fromHex("0A0908"))
        },
        [self.Rainbow] = {
            kind = "Gradient",
            name = "Rainbow Gradient",
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 2, 234)),
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 226, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(69, 255, 0))
            })
        },
        [self.SolidBlue] = {
            kind = "Color",
            name = "Blue Clan Tag",
            color = Color3.fromHex("7EC0DD")
        },
        [self.SolidOrange] = {
            kind = "Color",
            name = "Orange Clan Tag",
            color = Color3.fromHex("E99835")
        },
        [self.Void] = {
            kind = "Gradient",
            name = "Void Gradient",
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("620278")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("3D3B30"))
            })
        },
        [self.RoseGold] = {
            kind = "Gradient",
            name = "Rose-Gold Gradient",
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("E9B449")),
                ColorSequenceKeypoint.new(0.25, Color3.fromHex("E9B449")),
                ColorSequenceKeypoint.new(0.5, Color3.fromHex("E4D6A7")),
                ColorSequenceKeypoint.new(0.75, Color3.fromHex("E0607E")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("E0607E"))
            })
        },
        [self.SolidScarlet] = {
            kind = "Color",
            name = "Scarlet Clan Tag",
            color = Color3.fromHex("DB4345")
        },
        [self.SolidForest] = {
            kind = "Color",
            name = "Forest Clan Tag",
            color = Color3.fromHex("008F24")
        },
        [self.FireIce] = {
            kind = "Gradient",
            name = "Fire & Ice Gradient",
            rotation = 15,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("FF5666")),
                ColorSequenceKeypoint.new(0.25, Color3.fromHex("FF5666")),
                ColorSequenceKeypoint.new(0.5, Color3.fromHex("FFCCC9")),
                ColorSequenceKeypoint.new(0.75, Color3.fromHex("75DDDD")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("75DDDD"))
            })
        },
        [self.BlackPink] = {
            kind = "Gradient",
            name = "Black-Pink Gradient",
            rotation = 90,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("F76F8E")),
                ColorSequenceKeypoint.new(0.4, Color3.fromHex("F76F8E")),
                ColorSequenceKeypoint.new(0.45, Color3.fromHex("2D2E2E")),
                ColorSequenceKeypoint.new(0.55, Color3.fromHex("2D2E2E")),
                ColorSequenceKeypoint.new(0.6, Color3.fromHex("F76F8E")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("F76F8E"))
            })
        },
        [self.SolidGold] = {
            kind = "Color",
            name = "Gold Clan Tag",
            color = Color3.fromHex("FFBF48")
        },
        [self.SolidVoid] = {
            kind = "Color",
            name = "Void Clan Tag",
            color = Color3.fromHex("620278")
        },
        [self.Aquamarine] = {
            kind = "Gradient",
            name = "Aquamarine Gradient",
            rotation = 15,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("4059AD")),
                ColorSequenceKeypoint.new(0.25, Color3.fromHex("4059AD")),
                ColorSequenceKeypoint.new(0.5, Color3.fromHex("6BC7AB")),
                ColorSequenceKeypoint.new(0.75, Color3.fromHex("6D9CC5")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("6D9CC5"))
            })
        },
        [self.Tropical] = {
            kind = "Gradient",
            name = "Tropical Gradient",
            rotation = 15,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("0F7173")),
                ColorSequenceKeypoint.new(0.25, Color3.fromHex("0F7173")),
                ColorSequenceKeypoint.new(0.5, Color3.fromHex("E7ECEF")),
                ColorSequenceKeypoint.new(0.75, Color3.fromHex("F05D5E")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("F05D5E"))
            })
        },
        [self.SolidBubblegum] = {
            kind = "Color",
            name = "Bubblegum Clan Tag",
            color = Color3.fromHex("F76F8E")
        },
        [self.SolidAzure] = {
            kind = "Color",
            name = "Azure Clan Tag",
            color = Color3.fromHex("084887")
        },
        [self.Flame] = {
            kind = "Gradient",
            name = "Fire Gradient",
            rotation = 15,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("FF9633")),
                ColorSequenceKeypoint.new(0.25, Color3.fromHex("FF9633")),
                ColorSequenceKeypoint.new(0.5, Color3.fromHex("FFEE33")),
                ColorSequenceKeypoint.new(0.75, Color3.fromHex("BF211E")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("BF211E"))
            })
        },
        [self.Electric] = {
            kind = "Gradient",
            name = "Electric Gradient",
            rotation = 25,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("1BE7FF")),
                ColorSequenceKeypoint.new(0.25, Color3.fromHex("1BE7FF")),
                ColorSequenceKeypoint.new(0.5, Color3.fromHex("6EEB83")),
                ColorSequenceKeypoint.new(0.75, Color3.fromHex("E4FF1A")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("E4FF1A"))
            })
        },
        [self.Popsicle] = {
            kind = "Gradient",
            name = "Popsicle Gradient",
            rotation = 90,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("FE4A49")),
                ColorSequenceKeypoint.new(0.25, Color3.fromHex("FE4A49")),
                ColorSequenceKeypoint.new(0.5, Color3.fromHex("FED766")),
                ColorSequenceKeypoint.new(0.75, Color3.fromHex("2AB7CA")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("2AB7CA"))
            })
        },
        [self.PurpleBlueGreenNeon] = {
            kind = "Gradient",
            name = "Blue-Green Neon Gradient",
            rotation = 25,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("92D5E6")),
                ColorSequenceKeypoint.new(0.25, Color3.fromHex("92D5E6")),
                ColorSequenceKeypoint.new(0.5, Color3.fromHex("772D8B")),
                ColorSequenceKeypoint.new(0.75, Color3.fromHex("A1EF8B")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("A1EF8B"))
            })
        },
        [self.Pale] = {
            kind = "Gradient",
            name = "Liquid Silver Gradient",
            rotation = 35,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("828A95")),
                ColorSequenceKeypoint.new(0.25, Color3.fromHex("828A95")),
                ColorSequenceKeypoint.new(0.5, Color3.fromHex("CEEAF7")),
                ColorSequenceKeypoint.new(0.75, Color3.fromHex("CCD7E4")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("CCD7E4"))
            })
        },
        [self.SummerRush] = {
            kind = "Gradient",
            name = "Summer Rush Gradient",
            rotation = 35,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("F5B700")),
                ColorSequenceKeypoint.new(0.25, Color3.fromHex("F5B700")),
                ColorSequenceKeypoint.new(0.5, Color3.fromHex("04E762")),
                ColorSequenceKeypoint.new(0.75, Color3.fromHex("00A1E4")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("00A1E4"))
            })
        },
        [self.SolidMalachite] = {
            kind = "Color",
            name = "Malachite Clan Tag",
            color = Color3.fromHex("04E762")
        },
        [self.SolidCoral] = {
            kind = "Color",
            name = "Coral Clan Tag",
            color = Color3.fromHex("F97068")
        },
        [self.SolidLemonLime] = {
            kind = "Color",
            name = "Lemon Lime Clan Tag",
            color = Color3.fromHex("D1D646")
        },
        [self.SmokyRedYellow] = {
            kind = "Gradient",
            name = "Smoky Red-Yellow Gradient",
            rotation = 15,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("F97068")),
                ColorSequenceKeypoint.new(0.25, Color3.fromHex("F97068")),
                ColorSequenceKeypoint.new(0.5, Color3.fromHex("212738")),
                ColorSequenceKeypoint.new(0.75, Color3.fromHex("D1D646")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("D1D646"))
            })
        }
    }
}
