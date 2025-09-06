local TRUE = 1
local FALSE = 0
local g_FrameCount = 0
local g_DebugCounter = 0
TestPurchaise = nil
local IS_MOVE_BLEND = FALSE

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
    local obj = {Count = 0, Events = {}, State = STATE_IDLE, OrderAttack = -1, OrderAttackCancel = -1, OrderAttackCombo = -1, OrderStep = -1, OrderStepCancel = -1, OrderCallEnemy = -1, DamageState = -1, DamageDirection = -1, DamageType = -1, IsThrowed = FALSE, IsFall = FALSE, IsAttack = FALSE, IsDamage = FALSE, ActionNumber = 0, MoveState = MOVE_STOP, StopCount = 0, IsFalling = FALSE, MAX_EVENTS_BUFFER_SIZE = 100}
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
end, ExecAttack = function (self, action_type)
    self:ExecEvent("W_Attack" .. action_type)
    return
end, ExecAIAction = function (self)
    local action_type = env(106)
    if action_type <= 0 then
        return FALSE
    end
    if action_type == 9999 then
        self:ExecEvent("W_Upper")
        return TRUE
    end
    if action_type == 50 then
        self.ActionNumber = action_type
        self:ExecEvent("W_Notice")
        return TRUE
    end
    if action_type == 102 then
        self.ActionNumber = action_type
        self:ExecEvent("W_ResponseFront")
        return TRUE
    elseif action_type == 103 then
        self.ActionNumber = action_type
        self:ExecEvent("W_ResponseBack")
        return TRUE
    end
    if action_type >= 3000 and action_type < 6001 then
        self.ActionNumber = action_type
        self:ExecAttack(action_type)
        return TRUE
    end
    if action_type == 2014 then
        self.ActionNumber = action_type
        self:ExecEvent("W_Other")
        self:ExecEvent("W_Blust")
        return TRUE
    end
    if action_type >= 700 and action_type < 800 then
        self:ExecEvent("W_Step")
        self.ActionNumber = action_type
        self:ExecEvent("W_Step" .. action_type)
        return TRUE
    end
    if action_type >= 7000 and action_type < 7010 then
        self:ExecEvent("W_Common" .. action_type)
        return TRUE
    end
    if action_type == 7502 then
        self:ExecEvent("W_Tumble")
        return TRUE
    end
    return FALSE
end, ExecAttackCombo = function (self)
    local action_type = env(107)
    if action_type <= 0 then
        return FALSE
    end
    if action_type >= 3000 and action_type < 6001 then
        self.ActionNumber = action_type
        self:ExecAttack(action_type)
        return TRUE
    end
    return FALSE
end}

local g_num = 0

Enemy.CallActionState = function (self, action_type)
    g_num = g_num + 1
    if g_num > 9 then
        g_num = 1
    end
    act(9103, action_type)
end

Enemy.ExecAttackCancel = function (self)
    local action_type = env(120)
    if action_type <= 0 then
        return FALSE
    end
    if action_type >= 3000 and action_type < 6001 then
        self.ActionNumber = action_type
        self:ExecAttack(action_type)
        return TRUE
    end
    return FALSE
end

Enemy.ExecStepCancel = function (self)
    local action_type = env(118)
    if action_type <= 0 then
        return FALSE
    end
    if action_type >= 700 and action_type < 800 then
        self.ActionNumber = action_type
        self:ExecEvent("W_Step")
        self:ExecEvent("W_Step" .. action_type)
        return TRUE
    end
    return FALSE
end

Enemy.MoveStart = function (self)
    local speed = hkbGetVariable("MoveSpeedLevel")
    if speed <= 0 then
        return FALSE
    end
    IncNum(1)
    if IS_MOVE_BLEND == TRUE then
        self:ExecEvent("W_MoveBlend")
    elseif speed > 0.75 then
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
end

Enemy.MoveUpdate = function (self)
    local speed = hkbGetVariable("MoveSpeedLevel")
    if speed <= 0 then
        self:ExecEvent("W_Idle")
    elseif IS_MOVE_BLEND == FALSE then
        local angle = hkbGetVariable("MoveAngle")
        if angle >= -45 and angle < 45 then
            if self.MoveState ~= MOVE_RUN and speed > 0.75 then
                self.MoveState = MOVE_RUN
                self:ExecEvent("W_Run")
            elseif self.MoveState ~= MOVE_WALK_FRONT and speed > 0 and speed < 0.75 then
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
end

Enemy.GetThrowedDeathTiming = function (self)
    local f16_local0 = env(2003, 1)
    return f16_local0
end

Enemy.SetDeathParam = function (self, state1, state2)
    hkbSetVariable("DeathState", state1)
    hkbSetVariable("DeathIdleState", state2)
end

Enemy.ExecDeathEvent = function (self, state1, state2)
    hkbSetVariable("DeathState", state1)
    hkbSetVariable("DeathIdleState", state2)
    self:ExecEvent("W_DeathStart")
end

Enemy.ExecDamageEvent = function (self, state1, state2)
    hkbSetVariable("DamageState", state1)
    hkbSetVariable("DamageDirection", state2)
    self:ExecEvent("W_Damage")
end

Enemy.ExecDamge = function (self)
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
                if g_FrameCount % 3 == 0 then
                    self:ExecDamageEvent(4, 0)
                elseif g_FrameCount % 2 == 1 then
                    self:ExecDamageEvent(4, 1)
                else
                    self:ExecDamageEvent(4, 2)
                end
            else
                local dir = env(222)
                hkbSetVariable("DamageState", level - 1)
                hkbSetVariable("DamageDirection", dir)
                if self.IsDamage == TRUE then
                    self:ExecEvent("S_Damage")
                else
                    self:ExecEvent("W_Damage")
                end
            end
            return TRUE
        end
    end
    return FALSE
end

Enemy.ExecFalling = function (self)
    local height = env(224) / 100
    if env(106) == 2014 then
        self:ExecEvent("W_Other")
        self:ExecEvent("W_Blust")
        return TRUE
    end
    if self.IsFalling == TRUE then
        if env(201) == TRUE then
            self.IsFalling = FALSE
            if hkbGetVariable("IsBridge") > 0 and height > 2.5 then
                self:SetDeathParam(2, 0)
                self:ExecEvent("W_DeathStart")
            elseif height > 8.5 then
                self:SetDeathParam(2, 0)
                self:ExecEvent("W_DeathStart")
            elseif height > 5 then
                self:ExecEvent("W_Fall")
                self:ExecEvent("W_FallHeavyLanding")
            elseif height > 2 then
                self:ExecEvent("W_Fall")
                self:ExecEvent("W_FallLanding")
            else
                self:ExecEvent("W_Idle")
            end
            self.IsFalling = FALSE
            return
        elseif hkbGetVariable("IsBridge") > 0 and height > 4.5 then
            self:SetDeathParam(2, 0)
            self:ExecEvent("W_DeathStart")
        end
    end
end

Enemy.ExecTurn = function (self)
    local angle = hkbGetVariable("TurnAngle")
    if math.abs(angle) > 75 then
        self:ExecEvent("W_QuickTurn")
        return TRUE
    end
    return FALSE
end

Enemy.FallStart = function (self)
    if env(200) == TRUE then
        self.IsFalling = TRUE
        if hkbGetVariable("FallStyle") == 0 then
            self:ExecEvent("W_FallBase")
        else
            self:ExecEvent("W_FallStart")
        end
        return TRUE
    end
    return FALSE
end

Enemy.CallHelp = function (self)
    if self.OrderCallEnemy > 0 then
        self:ExecEvent("W_CallHelp")
        return TRUE
    end
    return FALSE
end

Enemy.WrapIdleCommon = function (self)
    if env(1112) == TRUE then
        return
    end
    if self:ExecAIAction() == TRUE then
        return
    end
    if self:ExecDamge() == TRUE then
        return
    end
    if self:FallStart() == TRUE then
        return
    end
    if self:ExecTurn() == TRUE then
        return
    end
    if self:MoveStart() == TRUE then
        return
    end
end

Enemy.WrapDamageCommon = function (self)
    if env(1112) == TRUE then
        return
    end
    self.IsDamage = TRUE
    if self:ExecDamge() == TRUE then
        return
    end
    self.IsDamage = FALSE
    if self:FallStart() == TRUE then
        return
    end
    if self:ExecAIAction() == TRUE then
        return
    end
    if self:MoveStart() == TRUE then
        return
    end
end

Enemy.WrapMoveCommon = function (self)
    if env(1112) == TRUE then
        return
    end
    self:MoveUpdate()
    if self:ExecDamge() == TRUE then
        return
    end
    if self:FallStart() == TRUE then
        return
    end
    if self:ExecAIAction() == TRUE then
        return
    end
end

Enemy.WrapStepCommon = function (self)
    if env(1112) == TRUE then
        return
    end
    self:CallActionState(self.ActionNumber)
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
    if self:ExecTurn() == TREU then
        return
    end
end

Enemy.WrapAttackCommon = function (self)
    if env(1112) == TRUE then
        return
    end
    if env(106) == 9999 then
        Zombie:ExecEvent("W_Upper")
        return
    end
    self:CallActionState(self.ActionNumber)
    if self:ExecDamge() == TRUE then
        return
    end
    if env(2003, 0) == TRUE then
    elseif self:FallStart() == TRUE then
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
end

Enemy.WrapTurnCommon = function (self)
    if env(1112) == TRUE then
        return
    end
    if self:ExecDamge() == TRUE then
        return
    end
    if self:FallStart() == TRUE then
        return
    end
    local angle = hkbGetVariable("TurnAngle")
    if math.abs(angle) < 30 and self:MoveStart() == TRUE then
        return
    end
end

function Idle_onActivate()
    IncNum(1)
    act(133, -1)
    act(111, FALSE)
    act(101, TRUE)
    act(109, -1)
    act(102, 1)
    act(135)
    act(139)
    Zombie:CallActionState(0)
    Zombie.StopCount = 0
    hkbSetVariable("RunIndex", env(251))
end

function Idle_onUpdate()
    IncNum(1)
    TestPurchaise:WrapIdleCommon()
end

function Idle_onDeactivate()
    act(111, TRUE)
    act(101, FALSE)
end

function Move_onActivate()
    TestPurchaise:CallActionState(0)
end

function Run_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function WalkFront_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function WalkRight_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function WalkLeft_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function WalkBack_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function Attack3000_onActivate()
    TestPurchaise:CallActionState(TestPurchaise.ActionNumber)
end

function Attack3000_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3001_onActivate()
    TestPurchaise:CallActionState(TestPurchaise.ActionNumber)
end

function Attack3001_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3002_onActivate()
    TestPurchaise:CallActionState(TestPurchaise.ActionNumber)
end

function Attack3002_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3003_onActivate()
    TestPurchaise:CallActionState(TestPurchaise.ActionNumber)
end

function Attack3003_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3004_onActivate()
    TestPurchaise:CallActionState(TestPurchaise.ActionNumber)
end

function Attack3004_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Initialize()
    TestPurchaise = Enemy.New()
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
