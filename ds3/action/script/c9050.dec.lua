local TRUE = 1
local FALSE = 0
local g_FrameCount = 0
local EnemyCommon = nil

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

Enemy = {New = function ()
    local obj = {Count = 0, Events = {}, OrderAttack = -1, OrderAttackCancel = -1, OrderAttackCombo = -1, OrderStep = -1, OrderStepCancel = -1, OrderCallEnemy = -1, DamageState = -1, DamageDirection = -1, DamageType = -1, IsThrowed = FALSE, IsFall = FALSE, IsDeath = FALSE, IsFalling = FALSE, MAX_EVENTS_BUFFER_SIZE = 100}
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
end, CheckOrder = function (self)
    local action_type = env(106)
    if action_type >= 700 and action_type <= 723 then
        self.OrderAttack = -1
        self.OrderStep = action_type
        self.OrderCallEnemy = -1
    elseif action_type < 7000 then
        self.OrderAttack = action_type
        self.OrderStep = -1
        self.OrderCallEnemy = -1
    elseif action_type < 8000 then
        self.OrderAttack = -1
        self.OrderStep = -1
        self.OrderCallEnemy = action_type
    end
    self.OrderAttackCancel = env("通常キャンセル攻撃命令")
    self.OrderAttackCombo = env(107)
    self.OrderStepCancel = env(118)
    self.DamageState = env(236)
    self.DamageType = env(202)
    self.IsThrowed = env(279)
    self.IsFall = env(200)
    return
end, Attack = function (self)
    if self.OrderAttack >= 3000 then
        act(102, 0)
        self:ExecEvent("W_Attack" .. self.OrderAttack)
        self.OrderAttack = -1
        return TRUE
    end
    return FALSE
end, AttackCancel = function (self)
    if self.OrderAttackCancel > 3000 then
        act(102, 0)
        self.OrderAttackCancel = -1
        self:ExecEvent("W_Attack" .. self.OrderAttack)
        return TRUE
    end
    return FALSE
end, AttackCombo = function (self)
    if self.OrderAttackCombo > 3000 then
        act(132)
        act(102, 0)
        self:ExecEvent("W_Attack" .. self.OrderAttack)
        self.OrderAttackCombo = -1
        return TRUE
    end
    return FALSE
end, AttackStep = function (self)
    if 700 <= self.OrderStep and self.OrderStep <= 723 then
        act(132)
        act(102, 0)
        if self.OrderStep == 701 then
            self:ExecEvent("W_StepBack")
        elseif self.OrderStep == 702 then
            self:ExecEvent("W_StepLeft")
        elseif self.OrderStep == 703 then
            self:ExecEvent("W_StepRight")
        end
        return TRUE
    end
    return FALSE
end, MoveStart = function (self)
    IncNum(1)
    if math.abs(hkbGetVariable("MoveAngle")) < 45 then
        if hkbGetVariable("MoveSpeedLevel") > 0.5 then
            hkbSetVariable("MoveState", 1)
            self:ExecEvent("W_Run")
            return TRUE
        elseif hkbGetVariable("MoveSpeedLevel") >= 0.10000000149011612 then
            hkbSetVariable("MoveState", 0)
            self:ExecEvent("W_Walk")
            return TRUE
        end
    elseif hkbGetVariable("MoveSpeedLevel") > 0.10000000149011612 then
        self:ExecEvent("W_SideWalk")
        return TRUE
    end
    return FALSE
end, MoveUpdate = function (self)
    local speed = hkbGetVariable("MoveSpeedLevel")
    if speed <= 0 then
        self:ExecEvent("W_Idle")
    else
        local state = hkbGetVariable("MoveState")
        if state == 0 then
            if speed > 0.5 then
                hkbSetVariable("MoveState", 1)
                self:ExecEvent("W_Run")
            end
        elseif state == 1 and speed <= 0.5 then
            hkbSetVariable("MoveState", 0)
            self:ExecEvent("W_Walk")
        end
    end
end, Damge = function (self)
    if self.IsDeath == FALSE and env(1000) <= 0 or DamageType == 2 then
        self.IsDeath = TRUE
        self:ExecEvent("W_DeathDamage")
    elseif self.DamageState >= 1 then
        self.DamageDirection = env(222)
        hkbSetVariable("DamageState", self.DamageState - 1)
        hkbSetVariable("DamageDirection", self.DamageDirection)
        self:ExecEvent("W_Damage")
    end
end, Throwed = function (self)
    if self.IsThrowed == TRUE then
        if env(1000) <= 0 then
            self:ExecEvent("W_ThrowDeath")
        else
            self:ExecEvent("W_ThrowDefault")
        end
        return TRUE
    end
    return FALSE
end, Fall = function (self)
    if self.IsFall == TRUE then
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
end}

function Idle_onActivate()
    act(102, TRUE)
end

function Idle_onUpdate()
    if EnemyCommon:Throwed() == TRUE then
        return
    end
    if EnemyCommon:Attack() == TRUE then
        return
    end
    if EnemyCommon:AttackStep() == TRUE then
        return
    end
    if EnemyCommon:Damge() == TRUE then
        return
    end
    if EnemyCommon:Fall() == TRUE then
        return
    end
    IncNum(1)
    if EnemyCommon:MoveStart() == TRUE then
        return
    end
end

function Move_onUpdate()
    if EnemyCommon:Attack() == TRUE then
        return
    end
    if EnemyCommon:AttackStep() == TRUE then
        return
    end
    if EnemyCommon:Damge() == TRUE then
        return
    end
    if EnemyCommon:Fall() == TRUE then
        return
    end
    EnemyCommon:MoveUpdate()
end

function SideWalk_onUpdate()
    if hkbGetVariable("MoveSpeedLevel") <= 0 then
        EnemyCommon:ExecEvent("W_Idle")
    end
    if math.abs(hkbGetVariable("MoveAngle")) < 45 then
        if hkbGetVariable("MoveSpeedLevel") > 0.5 then
            hkbSetVariable("MoveState", 1)
            self:ExecEvent("W_Run")
        elseif hkbGetVariable("MoveSpeedLevel") >= 0.10000000149011612 then
            hkbSetVariable("MoveState", 0)
            self:ExecEvent("W_Walk")
        end
    end
end

function Attack_onUpdate()
    EnemyCommon:AttackCancel()
    EnemyCommon:AttackCombo()
    if EnemyCommon:Fall() == TRUE then
        return
    end
    if EnemyCommon:Damge() == TRUE then
        return
    end
end

function Step_onUpdate()
    if EnemyCommon:Damge() == TRUE then
        return
    end
    if EnemyCommon:Fall() == TRUE then
        return
    end
end

function DeathDamage_onActivate()
    act(100, 0)
end

function DeathDamage_onDeactivate()
    act(100, 1)
end

function DeathIdle_onActivate()
    act(126, TRUE)
end

function DeathIdle_onDeactivate()
    act(126, FALSE)
end

function Throw_onUpdate()
    if env(301, 0) == TRUE and env(1000) <= 0 then
        act(102, FALSE)
        EnemyCommon:ExecEvent("W_DeathIdle")
    end
end

function Fall_onActivate()
    EnemyCommon.IsFalling = TRUE
end

function Fall_onUpdate()
    local height = env(224) / 100
    if EnemyCommon.IsFalling == TRUE and env(201) == TRUE then
        EnemyCommon.IsFalling = FALSE
        if height > 20 then
            EnemyCommon:ExecEvent("W_FallDeath")
        elseif height > 5 then
            EnemyCommon:ExecEvent("W_FallHeavyLanding")
        elseif height > 2 then
            EnemyCommon:ExecEvent("W_FallLanding")
        else
            EnemyCommon:ExecEvent("W_Idle")
        end
        return
    end
end

function initialize()
    EnemyCommon = Enemy.New()
end

function main()
    g_FrameCount = g_FrameCount + 1
    EnemyCommon:CheckOrder()
end

global = {}

function dummy()
end

global.__index = function (table, element)
    return dummy
end

setmetatable(_G, global)
