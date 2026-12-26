-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, RandomUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, TweenService, Workspace = services.Debris, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "FireballController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "FireballController"
end

function self.KnitStart(_) -- line: 38
    -- upvalues: default (copy), AudioCategory (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), make (copy), Debris (copy), TweenService (copy), Workspace (copy), default2 (copy), GameSound (copy), images (copy)
    default2.Client:WaitFor("FireballExplode"):andThen(function(p3) -- line: 40
        -- upvalues: default (copy), AudioCategory (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), make (copy), Debris (copy), TweenService (copy), Workspace (copy), GameSound (copy), images (copy)
        p3:Connect(function(p4) -- line: 41
            -- upvalues: default (copy), AudioCategory (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), make (copy), Debris (copy), TweenService (copy), Workspace (copy), GameSound (copy), images (copy)
            AudioManager:playAudio(RandomUtil.fromList(GameSound.TNT_EXPLODE_1, GameSound.FIREBALL_EXPLODE), {
                rollOffMaxDistance = 220,
                position = p4.position,
                category = AudioCategory.EFFECTS
            })

            local v3 = Workspace:WaitForChild("Explosions", 3)

            if not v3 then
                default.Warn("FireballController: \"Explosions\" did not appear under " .. Workspace:GetFullName())

                return nil
            end

            local v4 = make("Part", {
                Size = Vector3.new(1, 1, 1),
                Anchored = true,
                CanCollide = false,
                Transparency = 1,
                CFrame = CFrame.new(p4.position),
                Parent = v3
            })

            GameQueryUtil:setQueryIgnored(v4, true)
            Debris:AddItem(v4, 3)

            local t4 = {
                images.weapons.fireball.fireball_texture_1,
                images.weapons.fireball.fireball_texture_2,
                images.weapons.fireball.fireball_texture_3,
                images.weapons.fireball.fireball_texture_4,
                images.weapons.fireball.fireball_texture_5,
                images.weapons.fireball.fireball_texture_6,
                images.weapons.fireball.fireball_texture_7
            }
            local n1 = 0
            local v5 = false

            while true do
                if v5 then
                    n1 += 1
                else
                    v5 = true
                end

                if n1 < 20 then
                    local v8 = make("BillboardGui", {
                        AlwaysOnTop = true,
                        LightInfluence = 0,
                        Adornee = v4,
                        StudsOffsetWorldSpace = Vector3.new(math.random(-7, 7), math.random(-7, 7), math.random(-7, 7)),
                        Size = UDim2.fromScale(math.random(4, 8), math.random(4, 8)),
                        Parent = v4,
                        Children = {
                            make("ImageLabel", {
                                BorderSizePixel = 0,
                                BackgroundTransparency = 1,
                                Image = RandomUtil.fromList(unpack(t4)),
                                Size = UDim2.fromScale(1, 1)
                            })
                        }
                    })

                    TweenService:Create(v8, TweenInfo.new(math.random(6, 10)), {
                        StudsOffset = v8.StudsOffsetWorldSpace + Vector3.new(0, 8, 0)
                    }):Play()
                    Debris:AddItem(v8, math.random(3, 9) / 10)
                    continue
                end

                break
            end
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
