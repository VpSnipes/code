local TRUE = 1
local FALSE = 0
local g_FrameCount = 1
local g_DebugCounter = 1

function IncNum(num)
    local str = nil
    if num < 10 then
        str = "Debug0"
    else
        str = "Debug"
    end
    vector = hkbGetVariable(str .. num)
    vector[0] = vector[0] + 1
    vector[1] = g_FrameCount
    hkbSetVariable(str .. num, vector)
end

function DebugPrints(...)
    buff = {...}
    for f2_local0 = 1, #buff, 1 do
        hkbSetVariable("DebugFloat" .. f2_local0, buff[f2_local0])
    end

end

function DebugPrint(pos, val)
    local str = nil
    if pos < 10 then
        str = "Debug0"
    else
        str = "Debug"
    end
    vector = hkbGetVariable(str .. pos)
    vector[0] = val
    vector[1] = g_FrameCount
    hkbSetVariable(str .. pos, vector)
end

function DebugPrintNext(val)
    g_DebugCounter = g_DebugCounter + 1
    if g_DebugCounter > 9 then
        g_DebugCounter = 1
    end
    DebugPrint(g_DebugCounter, val)
end

local temp_time = 120
local tmp_flag = false

function Event0000_onActivate()
    tmp_flag = false
end

function Event0000_onUpdate()
    DebugPrintNext(env(236))
    if env(236) > 0 then
        act(108, 9998)
        tmp_flag = true
    end
    if tmp_flag == true then
        temp_time = temp_time - 1
        if temp_time < 0 then
            tmp_flag = false
        end
    end
end

function Initialize()
end

function Main()
    g_FrameCount = g_FrameCount + 1
    if g_FrameCount > 999999 then
        g_FrameCount = 0
    end
end

global = {}

function dummy()
end

global.__index = function (table, element)
    return dummy
end

setmetatable(_G, global)
