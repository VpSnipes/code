local TRUE = 1
local FALSE = 0
local g_FrameCount = 0
BigSlim = nil

function IncVal(val)
    hkbSetVariable(val, hkbGetVariable(val) + 1)
end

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
    for f3_local0 = 1, #buff, 1 do
        hkbSetVariable("DebugFloat" .. f3_local0, buff[f3_local0])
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
    if g_DebugCounter > 10 then
        g_DebugCounter = 1
    end
    DebugPrint(g_DebugCounter, val)
end

Events = {New = function (state, frame)
    return {State = state, Frame = frame}
end}

STATE_IDLE = 0
STATE_MOVE = 1
STATE_ATTACK = 2
MOVE_STOP = 0
MOVE_WALK_FRONT = 1
MOVE_WALK_LEFT = 2
MOVE_WALK_RIGH = 3
MOVE_WALK_BACK = 4
MOVE_RUN = 5

Enemy = {New = function ()
    local obj = {Count = 0, Events = {}, State = STATE_IDLE, ActionNumber = 0, MAX_EVENTS_BUFFER_SIZE = 100}
    setmetatable(obj, {__index = Enemy})
    return obj
end, ExecEvent = function (self, state)
    self.Count = self.Count + 1
    if self.Count > self.MAX_EVENTS_BUFFER_SIZE then
        self.Count = 1
    end
    self.Events[self.Count] = Events.New(state, g_FrameCount)
    hkbFireEvent(state)
    return
end, ExecAIAction = function (self)
    local action_type = env(106)
    if action_type <= 0 then
        return FALSE
    end
    return FALSE
end, SetEventFlag = function (self)
    if env(2003, 0) == TRUE then
        act(9102)
        IncNum(1)
    else
    end
end}

function Event7000_onUpdate()
    BigSlim:SetEventFlag()
end

function Event200_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7000_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7001_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7002_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7003_onUpdate()
    BigSlim:SetEventFlag()
    hkbSetVariable("FreezeRateReal", 1 - hkbGetVariable("FreezeRate"))
end

function Event7004_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7005_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7006_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7007_onUpdate()
    BigSlim:SetEventFlag()
end

function Event9000_onUpdate()
    if env(236) > 0 and env(285) == 2 then
        BigSlim:ExecEvent("W_Event7006")
    end
    BigSlim:SetEventFlag()
end

function Event9001_onUpdate()
    if env(236) > 0 and env(285) == 2 then
        BigSlim:ExecEvent("W_Event7007")
    end
    BigSlim:SetEventFlag()
end

function Event9006_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7008_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7009_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7010_onUpdate()
    BigSlim:SetEventFlag()
    hkbSetVariable("FreezeRateReal", 1 - hkbGetVariable("FreezeRate"))
end

function Event7011_onUpdate()
    BigSlim:SetEventFlag()
    hkbSetVariable("FreezeRateReal", 1 - hkbGetVariable("FreezeRate"))
end

function Event7012_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7013_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7014_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7015_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7016_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7017_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7018_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7019_onUpdate()
    BigSlim:SetEventFlag()
end

function Event7020_onUpdate()
    BigSlim:SetEventFlag()
end

function Initialize()
    BigSlim = Enemy.New()
end

function Main()
    g_FrameCount = g_FrameCount + 1
    if g_FrameCount > 999999 then
        g_FrameCount = 0
    end
    local event_id = env(105, 1)
    if event_id >= 1000 and event_id <= 1999 then
        hkbSetVariable("StartOffset", (event_id - 1000) / 30)
    end
    act("投げ要求を設定")
end

function HandleEvent()
    if hkbGetHandleEventName() == "" then
    else
    end
end

global = {}

function dummy()
end

global.__index = function (table, element)
    return dummy
end

setmetatable(_G, global)
