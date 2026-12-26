-- https://lua.expert

local Symbol = require(script.Parent.Symbol)
local createFragment = require(script.Parent.createFragment)
local createSignal = require(script.Parent.createSignal)
local Children = require(script.Parent.PropMarkers.Children)
local Component = require(script.Parent.Component)

local function createContextEntry(p1) -- line: 10
    -- upvalues: createSignal (copy)
    return {
        value = p1,
        onUpdate = createSignal()
    }
end

local function createProvider(p2) -- line: 17
    -- upvalues: createFragment (copy), createSignal (copy), Children (copy), Component (copy)
    local Provider = Component:extend("Provider")

    function Provider.init(p3, p4) -- line: 20
        -- upvalues: p2 (copy), createSignal (copy)
        p3.contextEntry = {
            value = p4.value,
            onUpdate = createSignal()
        }
        p3:__addContext(p2.key, p3.contextEntry)
    end

    function Provider.willUpdate(p5, p6) -- line: 25
        if p6.value ~= p5.props.value then
            p5.contextEntry.value = p6.value
        end
    end

    function Provider.didUpdate(p7, p8) -- line: 36
        if p8.value ~= p7.props.value then
            p7.contextEntry.onUpdate:fire(p7.props.value)
        end
    end

    function Provider.render(p9) -- line: 51
        -- upvalues: createFragment (copy), Children (copy)
        return createFragment(p9.props[Children])
    end

    return Provider
end

local function createConsumer(p10) -- line: 58
    -- upvalues: Component (copy)
    local Consumer = Component:extend("Consumer")

    function Consumer.validateProps(p11) -- line: 61
        if type(p11.render) == "function" then
            return true
        end

        return false, "Consumer expects a `render` function"
    end

    function Consumer.init(p12, _) -- line: 69
        -- upvalues: p10 (copy)
        p12.contextEntry = p12:__getContext(p10.key)
    end

    function Consumer.render(p14) -- line: 75
        -- upvalues: p10 (copy)
        local v1 = if p14.contextEntry == nil then p10.defaultValue else p14.contextEntry.value

        return p14.props.render(v1)
    end

    function Consumer.didUpdate(p15) -- line: 90
        if p15.contextEntry ~= nil then
            p15.lastValue = p15.contextEntry.value
        end
    end

    function Consumer.didMount(p16) -- line: 99
        if p16.contextEntry ~= nil then
            p16.disconnect = p16.contextEntry.onUpdate:subscribe(function(p17) -- line: 110
                -- upvalues: p16 (copy)
                if p17 ~= p16.lastValue then
                    p16:setState({})
                end
            end)
        end
    end

    function Consumer.willUnmount(p18) -- line: 119
        if p18.disconnect ~= nil then
            p18.disconnect()
            p18.disconnect = nil
        end
    end

    return Consumer
end

local t1 = {}

t1.__index = t1

function t1.new(p19) -- line: 132
    -- upvalues: Symbol (copy), t1 (copy)
    return (setmetatable({
        defaultValue = p19,
        key = Symbol.named("ContextKey")
    }, t1))
end

function t1.__tostring(_) -- line: 139
    return "RoactContext"
end

local function createContext(p21) -- line: 143
    -- upvalues: createProvider (copy), createConsumer (copy), t1 (copy)
    local v2 = t1.new(p21)

    return {
        Provider = createProvider(v2),
        Consumer = createConsumer(v2)
    }
end

return createContext
