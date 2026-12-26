-- https://lua.expert

local t1 = {}

function t1.setSpeedButKeepDistance(p1, p2, p3) -- line: 6
    local v1 = p1.Speed.Min * p1.Lifetime.Min
    local v2 = p1.Speed.Max * p1.Lifetime.Max

    p1.Speed = NumberRange.new(p2, p3)
    p1.Lifetime = NumberRange.new(v1 / p2, v2 / p3)
end

function t1.setSpeedAndDistance(p4, p5, p6, p7) -- line: 16
    p4.Speed = NumberRange.new(math.min(p5, p6), (math.max(p5, p6)))
    p4.Lifetime = NumberRange.new(p7 / p5)
end

return {
    ParticleUtil = t1
}
