-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local ActionButton = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ActionButton
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local MountMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-meta").MountMeta
local MountUsedActionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-type").MountUsedActionType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "MountController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MountController"

    local EnumItems = Enum.KeyCode:GetEnumItems()

    local function v3(p2) -- line: 38
        return p2.Name
    end

    local v5 = table.create(#EnumItems)

    for v6, v7 in EnumItems do
        local _ = v6 - 1

        v5[v6] = v7.Name
    end

    p1.keycodeNames = v5
    p1.activeMounts = {}
end

function self.KnitStart(p3) -- line: 50
    -- upvalues: Flamework (copy), ActionButton (copy), Maid (copy), src (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), MountMeta (copy), MountUsedActionType (copy), default2 (copy)
    KnitController.KnitStart(p3)
    RunService.Heartbeat:Connect(function() -- line: 52
        -- upvalues: p3 (copy), Workspace (copy)
        debug.profilebegin("mount-controller")

        for v8, v9 in p3:getActiveMounts() do
            if not v9.model:IsDescendantOf(Workspace) then
                p3:removeMount(v8, v9.mountType)
            end
        end

        debug.profileend()
    end)
    default2.Client:OnEvent("MountUsed", function(p4, p5, p6, p7) -- line: 61
        -- upvalues: p3 (copy), Flamework (copy), ActionButton (copy), Maid (copy), src (copy), Players (copy), ClientSyncEvents (copy), MountMeta (copy), MountUsedActionType (copy), default2 (copy)
        local v10 = MountMeta[p5]
        local Character = p6.Character

        if Character == nil then
            return nil
        end

        if p4 == MountUsedActionType.MOUNT then
            local v11 = Maid.new()
            local v12 = p3:weldMountToCharacter(p5, Character)

            if not v12 then
                return nil
            end

            v11:GiveTask(v12)

            if p6 == Players.LocalPlayer and not p7 then
                local Dismount = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("Dismount")

                if Dismount ~= nil then
                    local t4 = {}
                    local n1 = 0

                    for v13, v14 in Dismount do
                        local _ = v13 - 1
                        local keycodeNames = p3.keycodeNames
                        local Name = v14.Name

                        if table.find(keycodeNames, Name) ~= nil == true then
                            n1 += 1
                            t4[n1] = v14
                        end
                    end

                    Dismount = if t4 ~= nil then table.remove(t4, 1) else t4
                end

                v11:GiveTask((Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(ActionButton, {
                    actionName = "dismount-" .. p5,
                    interactionKey = Dismount,
                    onActivated = function() -- onActivated | line: 103
                        -- upvalues: default2 (copy)
                        default2.Client:Get("Dismount"):SendToServer()
                    end,
                    text = "Dismount " .. v10.displayName
                }))))
            end

            p3.activeMounts[p6] = {
                maid = v11,
                mountType = p5,
                model = v12
            }
            ClientSyncEvents.GenericMountMounted:fire(p6, p5, v12, Character)
        elseif p4 == MountUsedActionType.DISMOUNT then
            p3:removeMount(p6, p5)
        end
    end)
end

function self.removeMount(p8, p9, p10) -- line: 125
    -- upvalues: ClientSyncEvents (copy), MountMeta (copy)
    local v15 = p8.activeMounts[p9]

    if not v15 then
        return
    end

    if p10 and p10 ~= v15.mountType then
        return nil
    end

    local v16 = MountMeta[v15.mountType]

    ClientSyncEvents.GenericMountDismounted:fire(p9, if v15 == nil then v15 else v15.mountType)

    local modelParent = v15.model.Parent

    if modelParent ~= nil then
        modelParent = modelParent:FindFirstChildOfClass("Humanoid")
    end

    if modelParent then
        if v16.mountHipYOffset ~= nil then
            modelParent.HipHeight -= v16.mountHipYOffset
        elseif v15.model.PrimaryPart then
            modelParent.HipHeight -= v15.model.PrimaryPart.Size.Y / 2 - 0.1
        end
    end

    if v15 ~= nil then
        v15.maid:DoCleaning()
    end

    local v17

    if p10 then
        local v18 = p8.activeMounts[p9]

        if v18 ~= nil then
            v18 = v18.mountType
        end

        v17 = v18 ~= p10
    else
        v17 = p10
    end

    if v17 then
        return nil
    end

    p8.activeMounts[p9] = nil
end

function self.getActiveMounts(p11) -- line: 176
    return p11.activeMounts
end

function self.getMountModelFromPlayer(p12, p13) -- line: 179
    local v19 = p12.activeMounts[p13]

    if v19 ~= nil then
        v19 = v19.model
    end

    return v19
end

function self.getMountTypeFromPlayer(p14, p15) -- line: 189
    local v20 = p14.activeMounts[p15]

    if v20 ~= nil then
        v20 = v20.mountType
    end

    return v20
end

function self.getMountModel(_, p17) -- line: 199
    -- upvalues: ReplicatedStorage (copy), MountMeta (copy)
    local v21 = MountMeta[p17]

    if type(v21.model) ~= "string" then
        return (v21.model())
    end

    local v22 = ReplicatedStorage.Assets.Mounts:FindFirstChild(v21.model)

    if v22 ~= nil then
        v22 = v22:Clone()
    end

    return v22
end

function self.weldMountToCharacter(p18, p19, p20) -- line: 214
    -- upvalues: default (copy), make (copy), MountMeta (copy)
    local v23 = MountMeta[p19]
    local v24 = p18:getMountModel(p19)

    if v24 ~= nil and v24.PrimaryPart ~= nil then
        v24:PivotTo(p20:GetPivot() * CFrame.new(0, -v24.PrimaryPart.Size.Y, 0))

        local mountHipYOffset = v23.mountHipYOffset

        if mountHipYOffset == nil then
            mountHipYOffset = v24.PrimaryPart.Size.Y / 2 - 0.1
        end

        p20.Humanoid.HipHeight += mountHipYOffset
        make("WeldConstraint", {
            Part0 = p20.HumanoidRootPart,
            Part1 = v24.PrimaryPart,
            Parent = v24.PrimaryPart
        })
        v24.Parent = p20

        return v24
    end

    default.Error("Error creating mount {mountType}. model not found", p19)

    return nil
end

KnitClient.CreateController(self.new())

return nil
