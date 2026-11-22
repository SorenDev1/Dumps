-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MarketplaceService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").MarketplaceService
local t1 = {}

function t1.getGamePassProductInfoAsync(p1) -- line: 7
    -- upvalues: RuntimeLib (copy), MarketplaceService (copy)
    return RuntimeLib.Promise.new(function(p2, p3) -- line: 8
        -- upvalues: p1 (copy), MarketplaceService (copy)
        local ProductInfo = MarketplaceService:GetProductInfo(p1, Enum.InfoType.GamePass)

        if ProductInfo then
            p2(ProductInfo)
        else
            p3()
        end
    end)
end

function t1.getDevProductInfoAsync(p4) -- line: 18
    -- upvalues: RuntimeLib (copy), MarketplaceService (copy)
    return RuntimeLib.Promise.new(function(p5, p6) -- line: 19
        -- upvalues: p4 (copy), MarketplaceService (copy)
        local ProductInfo = MarketplaceService:GetProductInfo(p4, Enum.InfoType.Product)

        if ProductInfo then
            p5(ProductInfo)
        else
            p6()
        end
    end)
end

return {
    MarketplaceUtil = t1
}
