-- https://lua.expert

local t1 = {}

function t1.setVisualsHidden(p1, p2) -- line: 6
    for _, descendant in p1:GetDescendants() do
        if descendant:IsA("BasePart") then
            local ItemDropOriginalTransparency = descendant:GetAttribute("ItemDropOriginalTransparency")

            if p2 then
                if type(ItemDropOriginalTransparency) ~= "number" then
                    descendant:SetAttribute("ItemDropOriginalTransparency", descendant.Transparency)
                end

                descendant.Transparency = 1
            elseif type(ItemDropOriginalTransparency) == "number" then
                descendant.Transparency = ItemDropOriginalTransparency
                descendant:SetAttribute("ItemDropOriginalTransparency", nil)
            end
        end
    end
end

return {
    ItemDropUtil = t1
}
