-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LIGHT = "Light"
t1.Light = "LIGHT"
self.VOID = "Void"
t1.Void = "VOID"

local t4 = {
    ANGEL_TIERS = {
        {
            level = 0,
            damageToLevelUp = 100,
            lightShieldAmount = 0,
            voidDecayMaxValue = 0,
            voidDecayMaxStacks = 0
        },
        {
            level = 1,
            damageToLevelUp = 150,
            lightShieldAmount = 2,
            voidDecayMaxValue = 0.25,
            voidDecayMaxStacks = 6
        },
        {
            level = 2,
            damageToLevelUp = 200,
            lightShieldAmount = 3,
            voidDecayMaxValue = 0.35,
            voidDecayMaxStacks = 6
        },
        {
            level = 3,
            damageToLevelUp = 250,
            lightShieldAmount = 4,
            voidDecayMaxValue = 0.45,
            voidDecayMaxStacks = 6
        },
        {
            level = 4,
            damageToLevelUp = 500,
            lightShieldAmount = 6,
            voidDecayMaxValue = 0.6,
            voidDecayMaxStacks = 6
        }
    }
}
local t5 = {
    Base = {
        texture = images.kits.angel.angel_base_texture
    },
    [self.LIGHT] = {
        texture = images.environments.lighting.light_texture,
        neon = {
            color = Color3.fromRGB(117, 161, 255)
        },
        beams = {
            colorSequence = ColorSequence.new(Color3.fromRGB(90, 170, 255), Color3.fromRGB(56, 186, 255))
        },
        halos = {
            color = Color3.fromRGB(255, 126, 75)
        }
    },
    [self.VOID] = {
        texture = images.kits.angel.angel_void_texture,
        neon = {
            color = Color3.fromRGB(255, 94, 89)
        },
        beams = {
            colorSequence = ColorSequence.new(Color3.fromRGB(255, 62, 62), Color3.fromRGB(255, 80, 80))
        }
    }
}

local function setClothingFolderVisibility(p1, p2) -- line: 79
    for _, descendant in p1:GetDescendants() do
        if descendant:IsA("MeshPart") then
            descendant.Transparency = p2 and 0 or 1
        elseif descendant:IsA("Beam") or descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p2
            descendant:SetAttribute("FirstPersonVisible_UpdateDisabled", not p2)
        elseif descendant:IsA("Decal") then
            descendant.Transparency = p2 and 0.35 or 1
        end
    end
end

function t4.changeAngelAppearance(p3, p4) -- line: 95
    -- upvalues: BedwarsKitSkin (copy), self (copy), t5 (copy), setClothingFolderVisibility (copy)
    if p3:GetAttribute("KitSkin") == BedwarsKitSkin.TRINITY_FALLEN or p3:GetAttribute("KitSkin") == BedwarsKitSkin.TRINITY_ICECREAM then
        local v2 = p3:FindFirstChild("3DClothing")
        local v3 = p3:FindFirstChild("3DClothing_Light")
        local v4 = p3:FindFirstChild("3DClothing_Dark")

        if v2 == nil or v3 == nil or v4 == nil then
            return nil
        end

        if p4 == self.LIGHT then
            setClothingFolderVisibility(v2, false)
            setClothingFolderVisibility(v3, true)
            setClothingFolderVisibility(v4, false)
        elseif p4 == self.VOID then
            setClothingFolderVisibility(v2, false)
            setClothingFolderVisibility(v3, false)
            setClothingFolderVisibility(v4, true)
        else
            setClothingFolderVisibility(v2, true)
            setClothingFolderVisibility(v3, false)
            setClothingFolderVisibility(v4, false)
        end
    else
        local v5 = t5[p4]

        for _, descendant in p3:GetDescendants() do
            if descendant:IsA("MeshPart") then
                if descendant.Name == "Mesh/Neon" then
                    if v5.neon then
                        descendant.TextureID = ""
                        descendant.Color = v5.neon.color
                    else
                        descendant.TextureID = v5.texture
                    end
                elseif descendant.Name == "Mesh/NeonException" then
                    if v5.neon then
                        descendant.Transparency = 0
                        descendant.Color = v5.neon.color
                    else
                        descendant.Transparency = 1
                    end
                elseif descendant.Name == "Mesh/Halo" then
                    if v5.halos then
                        descendant.Transparency = 0
                        descendant.Color = v5.halos.color
                    else
                        descendant.Transparency = 1
                    end
                else
                    local TextureID = descendant.TextureID

                    if TextureID ~= "" and TextureID then
                        descendant.TextureID = v5.texture
                    end
                end
            elseif descendant:IsA("Beam") then
                if v5.beams then
                    descendant:SetAttribute("FirstPersonVisible", false)
                    descendant.Enabled = true
                    descendant.Color = v5.beams.colorSequence
                else
                    descendant:SetAttribute("FirstPersonVisible", nil)
                    descendant.Enabled = false
                end
            end
        end
    end
end

return {
    AngelType = self,
    AngelKitUtil = t4
}
