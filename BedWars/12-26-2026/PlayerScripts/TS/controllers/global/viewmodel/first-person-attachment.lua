-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents

return {
    bindFirstPersonAttachment = function(p1, p2, p3) -- bindFirstPersonAttachment | line: 6
        -- upvalues: KnitClient (copy), Maid (copy), ClientSyncEvents (copy)
        local v1 = Maid.new()
        local v2 = Maid.new()

        v1:GiveTask(v2)

        local function v3() -- line: 10
            -- upvalues: p1 (copy), p2 (copy), p3 (copy), v2 (copy), KnitClient (copy)
            v2:DoCleaning()

            local v4, v5, v6

            if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
                v4 = KnitClient.Controllers.ViewmodelController:getFirstPersonHandItem()

                if v4 then
                    v5 = p2(v4, v2) or p1
                    v6 = v5
                    v2:GiveTask(v4.Destroying:Connect(function() -- line: 17
                        -- upvalues: p1 (copy), p3 (copy)
                        return p3(p1)
                    end))
                else
                    v6 = p1
                end
            else
                v6 = p1
            end

            p3(v6)
        end

        v1:GiveTask(KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(v3))
        v1:GiveTask(ClientSyncEvents.ViewModelItemAdded:connect(v3))
        v3()

        return v1
    end
}
