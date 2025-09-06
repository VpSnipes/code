local TRUE = 1
local FALSE = 0
local g_FrameCount = 0
Slim = nil

function IncVal(val)
    hkbSetVariable(val, hkbGetVariable(val) + 1)
end

function IncNum(num)
    local str = nil
    if num < 10 then
        str = "DebugFloat" .. "0" .. num
    else
        str = "DebugFloat" .. num
    end
    hkbSetVariable(str, hkbGetVariable(str) + 1)
end

function DebugPrints(...)
    buff = {...}
    for f3_local0 = 1, #buff, 1 do
        hkbSetVariable("DebugFloat" .. f3_local0, buff[f3_local0])
    end

end

function DebugPrint(pos, val)
    if pos < 10 then
        hkbSetVariable("DebugFloat" .. "0" .. pos, val)
    else
        hkbSetVariable("DebugFloat" .. pos, val)
    end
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
    local obj = {Count = 0, Events = {}, State = STATE_IDLE, OrderAttack = -1, OrderAttackCancel = -1, OrderAttackCombo = -1, OrderStep = -1, OrderStepCancel = -1, OrderCallEnemy = -1, DamageState = -1, DamageDirection = -1, DamageType = -1, IsThrowed = FALSE, IsFall = FALSE, IsAttack = FALSE, ActionNumber = 0, MoveState = MOVE_STOP, StopCount = 0, IsFalling = FALSE, MAX_EVENTS_BUFFER_SIZE = 100}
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
    DebugPrint(1, action_type)
    if action_type <= 0 then
        return FALSE
    end
    if action_type >= 3000 and action_type < 4000 then
        self:ExecEvent("W_Attack" .. action_type)
        self.ActionNumber = action_type
        return TRUE
    end
    if action_type >= 700 and action_type < 800 then
        self:ExecEvent("W_Step" .. action_type)
        self.ActionNumber = action_type
        return TRUE
    end
    return FALSE
end, ExecAttackCombo = function (self)
    local action_type = env(107)
    if action_type <= 0 then
        return FALSE
    end
    if action_type >= 3000 and action_type < 4000 then
        self:ExecEvent("W_Attack" .. action_type)
        self.ActionNumber = action_type
        return TRUE
    end
    return FALSE
end, ExecAttackCancel = function (self)
    local action_type = env(120)
    if action_type <= 0 then
        return FALSE
    end
    if action_type >= 3000 and action_type < 4000 then
        self:ExecEvent("W_Attack" .. action_type)
        self.ActionNumber = action_type
        return TRUE
    end
    return FALSE
end, ExecStepCancel = function (self)
    local action_type = env(118)
    if action_type <= 0 then
        return FALSE
    end
    if action_type >= 700 and action_type < 800 then
        self.ActionNumber = action_type
        self:ExecEvent("W_Step" .. action_type)
        return TRUE
    end
    return FALSE
end, MoveStart = function (self)
    local speed = hkbGetVariable("MoveSpeedLevel")
    if speed <= 0 then
        return FALSE
    end
    if speed > 0.5 then
        self:ExecEvent("W_Run")
        self.MoveState = MOVE_RUN
    elseif speed > 0.10000000149011612 then
        local angle = hkbGetVariable("MoveAngle")
        if angle >= -45 and angle < 45 then
            self.MoveState = MOVE_WALK_FRONT
            self:ExecEvent("W_WalkFront")
        elseif angle >= 45 and angle < 135 then
            self.MoveState = MOVE_WALK_RIGHT
            self:ExecEvent("W_WalkRight")
        elseif angle >= 135 and angle <= 180 or angle >= -180 and angle <= -135 then
            self.MoveState = MOVE_WALK_BACK
            self:ExecEvent("W_WalkBack")
        elseif angle >= -135 and angle < -45 then
            self.MoveState = MOVE_WALK_LEFT
            self:ExecEvent("W_WalkLeft")
        end
    end
    return TRUE
end, MoveUpdate = function (self)
    local speed = hkbGetVariable("MoveSpeedLevel")
    if speed <= 0 then
        self.StopCount = Slim.StopCount + 1
        if self.StopCount > 0 then
            self.StopCount = 0
            self:ExecEvent("W_Idle")
            return
        end
    else
        local angle = hkbGetVariable("MoveAngle")
        if angle >= -45 and angle < 45 then
            if self.MoveState ~= MOVE_RUN and speed > 0.5 then
                self.MoveState = MOVE_RUN
                self:ExecEvent("W_Run")
            elseif self.MoveState ~= MOVE_WALK_FRONT and speed > 0 and speed < 0.5 then
                self.MoveState = MOVE_WALK_FRONT
                self:ExecEvent("W_WalkFront")
            end
        elseif self.MoveState ~= MOVE_WALK_RIGHT and angle >= 45 and angle < 135 then
            self.MoveState = MOVE_WALK_RIGHT
            self:ExecEvent("W_WalkRight")
        elseif self.MoveState ~= MOVE_WALK_BACK and (angle >= 135 and angle <= 180 or angle >= -180 and angle <= -135) then
            self.MoveState = MOVE_WALK_BACK
            self:ExecEvent("W_WalkBack")
        elseif self.MoveState ~= MOVE_WALK_LEFT and angle >= -135 and angle < -45 then
            self.MoveState = MOVE_WALK_LEFT
            self:ExecEvent("W_WalkLeft")
        end
    end
end, SetDeathParam = function (self, state1, state2)
    hkbSetVariable("DeathState", state1)
    hkbSetVariable("DeathIdleState", state2)
end, ExecDeathEvent = function (self, state1, state2)
    hkbSetVariable("DeathState", state1)
    hkbSetVariable("DeathIdleState", state2)
    self:ExecEvent("W_DeathStart")
end, ExecDamageEvent = function (self, state1, state2)
    hkbSetVariable("DamageState", state1)
    hkbSetVariable("DamageDirection", state2)
    self:ExecEvent("W_Damage")
end, ExecDamge = function (self)
    local level = env(236)
    local kind = env(202)
    if kind == 9 or env(1000) <= 0 and (env(261) == TRUE or env(105, 0) == 1200) then
        self:ExecDeathEvent(6, 1)
        return TRUE
    elseif kind == 2 or env(1000) <= 0 then
        if g_FrameCount % 2 == 0 then
            self:ExecDeathEvent(0, 0)
            return TRUE
        else
            self:ExecDeathEvent(1, 0)
            return TRUE
        end
    elseif kind == 2 then
        if env(265) == TRUE then
            self:ExecDeathEvent(5, 0)
            return TRUE
        elseif level == 4 or level == 7 or level == 9 or level == 10 or level == 11 then
            self:ExecDeathEvent(3, 0)
            return TRUE
        elseif level == 6 then
            self:ExecDeathEvent(4, 0)
            return TRUE
        end
    elseif level >= 1 then
        if env(202) >= 1000 and env(202) <= 1010 then
            self.ActionNumber = 3500
            self:ExecEvent("W_DamageGuardBound")
            return TRUE
        end
        if env(237) == 0 then
            if level == 8 then
                if g_FrameCount % 2 == 0 then
                    self:ExecDamageEvent(4, 0)
                else
                    self:ExecDamageEvent(4, 1)
                end
            else
                local dir = env(222)
                hkbSetVariable("DamageState", self.DamageState - 1)
                hkbSetVariable("DamageDirection", dir)
                self:ExecEvent("W_Damage")
            end
            return TRUE
        end
    end
    return FALSE
end, ExecFalling = function (self)
    local height = env(224) / 100
    if self.IsFalling == TRUE and env(201) == TRUE then
        self.IsFalling = FALSE
        if height > 20 then
            self:SetDeathParam(2, 0)
            self:ExecEvent("W_DeathStart")
        elseif height > 5 then
            self:ExecEvent("W_FallHeavyLanding")
        elseif height > 2 then
            self:ExecEvent("W_FallLanding")
        else
            self:ExecEvent("W_Idle")
        end
        return
    end
end, ExecThrowed = function (self)
    if env(279) == TRUE then
        if env(1000) <= 0 then
            self:ExecEvent("W_ThrowDeath")
        else
            self:ExecEvent("W_ThrowDefault")
        end
        return TRUE
    end
    return FALSE
end, ExecTurn = function (self)
    local angle = hkbGetVariable("TurnAngle")
    if angle >= -45 and angle < 45 then
    elseif angle >= 45 and angle < 135 then
        self:ExecEvent("W_TurnLeft90")
        return TRUE
    elseif angle >= 135 and angle <= 180 then
        self:ExecEvent("W_TurnLeft80")
        return TRUE
    elseif angle >= -180 and angle <= -135 then
        self:ExecEvent("W_TurnRight180")
        return TRUE
    elseif angle >= -135 and angle < -45 then
        self:ExecEvent("W_TurnRight90")
        return TRUE
    end
    return FALSE
end, FallStart = function (self)
    if env(200) == TRUE then
        self.IsFalling = TRUE
        self:ExecEvent("W_FallBase")
        return TRUE
    end
    return FALSE
end, CallHelp = function (self)
    if self.OrderCallEnemy > 0 then
        self:ExecEvent("W_CallHelp")
        return TRUE
    end
    return FALSE
end, WrapIdleCommon = function (self)
    if self:ExecDamge() == TRUE then
        return
    end
    if self:ExecThrowed() == TRUE then
        return
    end
    if self:FallStart() == TRUE then
        return
    end
    if self:ExecTurn() == TRUE then
        return
    end
    if self:ExecAIAction() == TRUE then
        return
    end
    if self:MoveStart() == TRUE then
        return
    end
end, WrapDamageCommon = function (self)
    if self:ExecDamge() == TRUE then
        return
    end
    if self:ExecThrowed() == TRUE then
        return
    end
    if self:FallStart() == TRUE then
        return
    end
    if self:ExecAIAction() == TRUE then
        return
    end
    if self:MoveStart() == TRUE then
        return
    end
end, WrapMoveCommon = function (self)
    if self:ExecDamge() == TRUE then
        return
    end
    if self:ExecThrowed() == TRUE then
        return
    end
    if self:FallStart() == TRUE then
        return
    end
    if self:ExecTurn() == TRUE then
        return
    end
    if self:ExecAIAction() == TRUE then
        return
    end
    self:MoveUpdate()
end, WrapStepCommon = function (self)
    self:WrapAttackCommon()
end, WrapAttackCommon = function (self)
    act(9103, self.ActionNumber)
    if self:ExecDamge() == TRUE then
        return
    end
    if self:FallStart() == TRUE then
        return
    end
    if self:ExecAttackCombo() == TRUE then
        return
    end
    if self:ExecAttackCancel() == TRUE then
        return
    end
    if self:ExecStepCancel() == TRUE then
        return
    end
    if self:MoveStart() == TRUE then
        return
    end
end, WrapTurnCommon = function (self)
    if self:ExecDamge() == TRUE then
        return
    end
    if self:FallStart() == TRUE then
        return
    end
    if self:MoveStart() == TRUE then
        return
    end
end}

function Idle_onActivate()
    act(102, TRUE)
    Slim.StopCount = 0
end

function IdleBase_onUpdate()
    Slim:WrapIdleCommon()
end

function Run_onUpdate()
    Slim:WrapMoveCommon()
end

function WalkFront_onUpdate()
    Slim:WrapMoveCommon()
end

function WalkRight_onUpdate()
    Slim:WrapMoveCommon()
end

function WalkLeft_onUpdate()
    Slim:WrapMoveCommon()
end

function WalkBack_onUpdate()
    Slim:WrapMoveCommon()
end

function Step700_onUpdate()
    Slim:WrapStepCommon()
end

function Step701_onUpdate()
    Slim:WrapStepCommon()
end

function Step702_onUpdate()
    Slim:WrapStepCommon()
end

function Step703_onUpdate()
    Slim:WrapStepCommon()
end

function TurnRight90_onUpdate()
    Slim:WrapTurnCommon()
end

function TurnLeft90_onUpdate()
    Slim:WrapTurnCommon()
end

function TurnLeft180_onUpdate()
    Slim:WrapTurnCommon()
end

function TurnRight180_onUpdate()
    Slim:WrapTurnCommon()
end

function Attack3000_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3001_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3002_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3003_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3004_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3005_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3006_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3007_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3008_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3009_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3010_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3011_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3012_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3013_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3014_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3015_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3016_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3017_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3018_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3020_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3021_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3022_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3023_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3024_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3300_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3301_onUpdate()
    Slim:WrapAttackCommon()
end

function Attack3302_onUpdate()
    Slim:WrapAttackCommon()
end

function DeathStart_onActivate()
    act(9101)
    act(100, FALSE)
end

function DeathStart_onDeactivate()
    act(100, TRUE)
end

function DeathAirFalling_onUpdate()
    if env(201) == TRUE then
        Slim:ExecEvent("DeathAirLanding")
    end
end

function DeathStart_onActivate()
    act(100, FALSE)
    act(1101, TRUE)
    act(126, TRUE)
end

function DeathStart_onDeactivate()
    act(100, TRUE)
    act(1101, FALSE)
    act(126, FALSE)
end

function DeathIdle_onActivate()
    act(9101)
    act(126, TRUE)
end

function DeathIdle_onDeactivate()
    act(126, FALSE)
end

function Damage_onActivate()
    act(9101)
    act(143)
end

function Damage_onDeactivate()
    act(100, TRUE)
end

function FallBase_onUpdate()
    Slim:ExecFalling()
end

function Initialize()
    Slim = Enemy.New()
end

function Main()
    g_FrameCount = g_FrameCount + 1
    if g_FrameCount > 999999 then
        g_FrameCount = 0
    end
    local tmp = env(251)
    if tmp > 0 then
        DebugPrint(1, tmp)
    end
    act("投げ要求を設定")
end

global = {}

function dummy()
end

global.__index = function (table, element)
    return dummy
end

setmetatable(_G, global)
