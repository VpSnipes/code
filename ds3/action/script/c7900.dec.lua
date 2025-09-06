local TRUE = 1
local FALSE = 0
local g_FrameCount = 0
local g_DebugCounter = 0
TestPurchaise = nil
local IS_MOVE_BLEND = FALSE
local g_AsuraSenku = false
local g_IsIgnoreDamage = FALSE
ATTACK_SPIN_SPEED = 1200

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
    if action_type >= 710 and action_type <= 711 then
        if action_type == 711 then
            hkbSetVariable("TurnIndex", 0)
        else
            hkbSetVariable("TurnIndex", 1)
        end
        self.ActionNumber = action_type
        self:ExecEvent("W_Turn")
        return TRUE
    end
    if action_type >= 500 and action_type < 800 then
        self.ActionNumber = action_type
        self:ExecEvent("W_AsuraStep")
        return TRUE
    end
    if action_type >= 3000 and action_type < 6001 or action_type == 7012 or action_type == 7014 or action_type == 7015 then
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
    if action_type >= 7000 and action_type < 8000 then
        g_IsIgnoreDamage = TRUE
        self:ExecEvent("W_Event" .. action_type)
        return TRUE
    end
    return FALSE
end, ExecAttackCombo = function (self)
    local action_type = env(107)
    if action_type <= 0 then
        return FALSE
    end
    if action_type >= 3000 and action_type < 6001 or action_type >= 7012 and action_type <= 7015 then
        self.ActionNumber = action_type
        self:ExecAttack(action_type)
        return TRUE
    end
    if action_type == 7020 then
        g_IsIgnoreDamage = TRUE
        self:ExecEvent("W_Event" .. action_type)
        return TRUE
    end
    return FALSE
end, CallActionState = function (self, action_type)
    act(9103, action_type)
end, ExecAttackCancel = function (self)
    local action_type = env(120)
    if action_type <= 0 then
        return FALSE
    end
    if action_type >= 3000 and action_type < 6001 or action_type >= 7012 and action_type <= 7015 then
        self.ActionNumber = action_type
        self:ExecAttack(action_type)
        return TRUE
    end
    if action_type == 7020 then
        g_IsIgnoreDamage = TRUE
        self:ExecEvent("W_Event" .. action_type)
        return TRUE
    end
    return FALSE
end, ExecStepCancel = function (self)
    local action_type = env(118)
    if action_type <= 0 then
        return FALSE
    end
    if action_type >= 500 and action_type < 800 then
        self.ActionNumber = action_type
        self:ExecEvent("W_AsuraStep")
        return TRUE
    end
    return FALSE
end, MoveStart = function (self)
    local speed = hkbGetVariable("MoveSpeedLevel")
    if speed <= 0 then
        return FALSE
    end
    g_AsuraSenku = hkbGetVariable("IsAsuraSenku")
    local flag = hkbGetVariable("IsLeaveTarget")
    if g_AsuraSenku == true then
        self:ExecEvent("W_AsuraSenku")
    elseif IS_MOVE_BLEND == TRUE then
        self:ExecEvent("W_MoveBlend")
    else
        local back_flag = hkbGetVariable("IsBackMove")
        if speed > 0.75 then
            self:ExecEvent("W_MoveStart")
            self.MoveState = MOVE_RUN
        elseif speed > 0.10000000149011612 then
            local angle = hkbGetVariable("MoveAngle")
            if angle >= -45 and angle < 45 then
                self.MoveState = MOVE_WALK_FRONT
                self:ExecEvent("W_WalkFront")
            elseif angle >= 45 and angle < 135 and flag == true then
                self.MoveState = MOVE_WALK_RIGHT
                if back_flag == 0 then
                    self:ExecEvent("W_WalkRight")
                else
                    self:ExecEvent("W_WalkBack")
                end
            elseif flag == true and (angle >= 135 and angle <= 180 or angle >= -180 and angle <= -135) then
                self.MoveState = MOVE_WALK_BACK
                self:ExecEvent("W_WalkBack")
            elseif flag == true and angle >= -135 and angle < -45 then
                self.MoveState = MOVE_WALK_LEFT
                if back_flag == 0 then
                    self:ExecEvent("W_WalkLeft")
                else
                    self:ExecEvent("W_WalkBack")
                end
            end
        end
    end
    return TRUE
end, MoveUpdate = function (self)
    local speed = hkbGetVariable("MoveSpeedLevel")
    local flag = hkbGetVariable("IsLeaveTarget")
    if g_AsuraSenku == true then
        g_AsuraSenku = hkbGetVariable("IsAsuraSenku")
        if g_AsuraSenku == false then
            self:ExecEvent("AsuraSenku_End")
        end
    else
        g_AsuraSenku = hkbGetVariable("IsAsuraSenku")
        if g_AsuraSenku == true then
            self:ExecEvent("W_AsuraSenku")
        elseif speed <= 0 then
            self:ExecEvent("W_Idle")
        elseif IS_MOVE_BLEND == FALSE then
            local angle = hkbGetVariable("MoveAngle")
            local back_flag = hkbGetVariable("IsBackMove")
            if angle >= -45 and angle < 45 then
                if self.MoveState ~= MOVE_RUN and speed > 0.75 then
                    self.MoveState = MOVE_RUN
                    self:ExecEvent("W_Run")
                elseif self.MoveState ~= MOVE_WALK_FRONT and speed > 0 and speed < 0.75 then
                    self.MoveState = MOVE_WALK_FRONT
                    self:ExecEvent("W_WalkFront")
                end
            elseif flag == true and self.MoveState ~= MOVE_WALK_RIGHT and angle >= 45 and angle < 135 then
                self.MoveState = MOVE_WALK_RIGHT
                if back_flag == 0 then
                    self:ExecEvent("W_WalkRight")
                else
                    self:ExecEvent("W_WalkBack")
                end
            elseif flag == true and self.MoveState ~= MOVE_WALK_BACK and (angle >= 135 and angle <= 180 or angle >= -180 and angle <= -135) then
                self.MoveState = MOVE_WALK_BACK
                self:ExecEvent("W_WalkBack")
            elseif flag == true and self.MoveState ~= MOVE_WALK_LEFT and angle >= -135 and angle < -45 then
                self.MoveState = MOVE_WALK_LEFT
                if back_flag == 0 then
                    self:ExecEvent("W_WalkLeft")
                else
                    self:ExecEvent("W_WalkBack")
                end
            end
        end
    end
end, GetThrowedDeathTiming = function (self)
    local f16_local0 = env(2003, 1)
    return f16_local0
end, SetDeathParam = function (self, state1, state2)
    hkbSetVariable("DeathState", state1)
    hkbSetVariable("DeathIdleState", state2)
end, ExecDeathEvent = function (self, state1, state2)
    self:ExecEvent("W_Death")
end, ExecDamageEvent = function (self, state1, state2)
    hkbSetVariable("DamageState", state1)
    hkbSetVariable("DamageDirection", state2)
    self:ExecEvent("W_Damage")
end}

local SUPER_ARMOR = 100
local g_DamageTime = 0
local g_SuperAromor = SUPER_ARMOR

Enemy.ExecDamage = function (self)
    local level = env(236)
    local kind = env(202)
    if g_IsIgnoreDamage == TREU then
        return FALSE
    end
    if env(285) == 2 then
        return FALSE
    end
    if kind >= 1008 and kind <= 1010 then
        return FALSE
    end
    if g_DamageTime + 150 < g_FrameCount then
        g_SuperAromor = SUPER_ARMOR
    end
    if level > 0 then
        g_SuperAromor = g_SuperAromor - 20
        g_DamageTime = g_FrameCount
        if g_SuperAromor <= 0 then
            g_SuperAromor = SUPER_ARMOR
            self:ExecEvent("W_Stagger")
            return TRUE
        else
            self:ExecEvent("DamageAdd")
            return FALSE
        end
    end
    if env(202) >= 1000 and env(202) <= 1010 then
        return FALSE
    else
    end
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
                self:ExecEvent("W_DeathLand")
            elseif height > 20 then
                self:ExecEvent("W_DeathLand")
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
            self:ExecEvent("W_DeathLand")
        end
    end
end

Enemy.ExecTurn = function (self)
    do
        return FALSE
    end
    local angle = hkbGetVariable("TurnAngle")
    if math.abs(angle) > 160 then
        if angle > 0 then
            hkbSetVariable("TurnIndex", 0)
        else
            hkbSetVariable("TurnIndex", 1)
        end
        self:ExecEvent("W_Turn")
        return TRUE
    end
    if angle >= -45 and angle < 45 then
    elseif angle >= 45 and angle < 135 then
        self:ExecEvent("W_TurnLeft90")
        return TRUE
    elseif angle >= 135 and angle <= 180 then
        self:ExecEvent("W_TurnLeft180")
        return TRUE
    elseif angle >= -180 and angle <= -135 then
        self:ExecEvent("W_TurnRight180")
        return TRUE
    elseif angle >= -135 and angle < -45 then
        self:ExecEvent("W_TurnRight90")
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
    if self:ExecAIAction() == TRUE then
        return
    end
    self.IsDamage = TRUE
    if self:ExecDamage() == TRUE then
        return
    end
    self.IsDamage = FALSE
    if self:FallStart() == TRUE then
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
    SetDelayAngle()
    self:MoveUpdate()
    if self:ExecAIAction() == TRUE then
        return
    end
    if self:ExecDamage() == TRUE then
        return
    end
    if self:FallStart() == TRUE then
        return
    end
    if self:ExecTurn() == TRUE then
        return
    end
end

Enemy.WrapStepCommon = function (self)
    if env(1112) == TRUE then
        return
    end
    self:CallActionState(self.ActionNumber)
    if self:ExecAttackCancel() == TRUE then
        return
    end
    if self:ExecDamage() == TRUE then
        return
    end
    if self:FallStart() == TRUE then
        return
    end
    if self:ExecAttackCombo() == TRUE then
        return
    end
end

Enemy.WrapAttackCommon = function (self)
    if env(1112) == TRUE then
        return
    end
    SetDelayAngle()
    self:CallActionState(self.ActionNumber)
    if self:ExecAttackCancel() == TRUE then
        return
    end
    if self:ExecStepCancel() == TRUE then
        return
    end
    if self:ExecAttackCombo() == TRUE then
        return
    end
    if env(2000) == TRUE and self:MoveStart() == TRUE then
        return
    end
    if self:ExecDamage() == TRUE then
        return
    end
    if env(2003, 0) == TRUE then
    elseif self:FallStart() == TRUE then
        return
    end
end

Enemy.WrapTurnCommon = function (self)
    if env(1112) == TRUE then
        return
    end
    if self:ExecDamage() == TRUE then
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

Enemy.SetEventFlag = function (self)
    if env(2003, 0) == TRUE then
        act(9102)
    else
    end
end

function Idle_onActivate()
    act(133, -1)
    act(111, FALSE)
    act(101, TRUE)
    act(102, 255)
    act(135)
    act(139)
    TestPurchaise:CallActionState(0)
    hkbSetVariable("RunIndex", env(251))
end

function Idle_onUpdate()
    TestPurchaise:WrapIdleCommon()
end

function Idle_onDeactivate()
    act(102, 255)
    act(111, TRUE)
    act(101, FALSE)
end

function Move_onActivate()
    act(101, 1)
end

function Move_onDeactivate()
    act(101, 0)
end

function MoveStart_onActivate()
    self:CallActionState(0)
end

function MoveStart_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function Run_onActivate()
    self:CallActionState(0)
end

function Run_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function WalkFront_onActivate()
    self:CallActionState(0)
end

function WalkFront_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function WalkRight_onActivate()
    self:CallActionState(0)
end

function WalkRight_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function WalkLeft_onActivate()
    self:CallActionState(0)
end

function WalkLeft_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function WalkBack_onActivate()
    self:CallActionState(0)
end

function WalkBack_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function AsuraSenku_Start_onUpdate()
    act(102, 255)
    act(111, TRUE)
    act(101, FALSE)
end

function AsuraSenku_Move_onUpdate()
    TestPurchaise:WrapMoveCommon()
end

function Attack3000_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3000_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3001_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3001_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3002_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3002_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3003_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3003_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3004_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3004_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3005_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3005_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3006_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3006_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

local g_AttackMoveRate = 1

function Attack3007_onActivate()
    g_AttackMoveRate = hkbGetVariable("AttackMoveRate")
    TestPurchaise:CallActionState(0)
end

function Attack3007_onUpdate()
    act(2001, g_AttackMoveRate)
    TestPurchaise:WrapAttackCommon()
end

function Attack3007_onDeactivate()
    g_AttackMoveRate = 1
end

function Attack3008_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3008_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3010_onActivate()
    g_AttackMoveRate = hkbGetVariable("AttackMoveRate")
    TestPurchaise:CallActionState(0)
end

function Attack3010_onUpdate()
    act(2001, g_AttackMoveRate)
    TestPurchaise:WrapAttackCommon()
end

function Attack3010_onDeactivate()
    g_AttackMoveRate = 1
end

function Attack3012_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3012_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3011_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3011_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3013_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3013_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3014_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3014_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3015_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3015_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3016_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3016_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3017_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3017_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3018_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3018_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3019_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3019_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3020_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3020_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3050_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3050_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3051_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3051_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3052_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3052_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3053_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3053_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3054_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3054_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3055_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3055_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3060_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3060_onUpdate()
    act(2001, 1.2999999523162842)
    TestPurchaise:WrapAttackCommon()
end

function Attack3061_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3061_onUpdate()
    act(2001, 1.399999976158142)
    TestPurchaise:WrapAttackCommon()
end

function Attack3062_onActivate()
    g_AttackMoveRate = hkbGetVariable("AttackMoveRate")
    TestPurchaise:CallActionState(0)
end

function Attack3062_onUpdate()
    act(2001, g_AttackMoveRate)
    TestPurchaise:WrapAttackCommon()
end

function Attack3062_onDeactivate()
    g_AttackMoveRate = 1
end

function Attack3063_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3063_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3065_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3065_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3067_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3067_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3068_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3068_onUpdate()
    if TestPurchaise:ExecAIAction() == TRUE then
        return
    end
end

function Attack3069_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3069_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3078_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3078_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

local g_OldZangetuAngle = 0
local g_Velocitys = 0
local g_Stiffness = 1
local g_Mass = 1
local g_Damping = 12
local g_DebugMode = 0
local g_OldAngle = 0
local g_Accele = 0
local ZANGETSU_ACCELERATION = 0.05000000074505806
local MAX_ZANGETSU_ACCELERATION = 1
local MIN_ZANGETSU_ACCELERATION = -1
local MAX_ZANGETSU_ANGLE = 90
local MIN_ZANGETSU_ANGLE = -90

function Attack3079_3081_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3079_3081_onUpdate()
    hkbSetVariable("ZangetuAngle", 0)
    if TestPurchaise:ExecAIAction() == TRUE then
        return
    end
end

function Attack3079_3081_onDeactivate()
    g_OldZangetuAngle = 0
    hkbSetVariable("ZangetuAngle", 0)
end

function GetZangetuAngle()
    local angle = hkbGetVariable("TurnAngle")
    if g_OldZangetuAngle < angle then
        g_Accele = g_Accele + ZANGETSU_ACCELERATION
    elseif angle < g_OldZangetuAngle then
        g_Accele = g_Accele - ZANGETSU_ACCELERATION
    elseif g_Accele > 0 then
        g_Accele = g_Accele - ZANGETSU_ACCELERATION
    else
        g_Accele = g_Accele + ZANGETSU_ACCELERATION
    end
    if MAX_ZANGETSU_ACCELERATION < g_Accele then
        g_Accele = MAX_ZANGETSU_ACCELERATION
    elseif g_Accele < MIN_ZANGETSU_ACCELERATION then
        g_Accele = MIN_ZANGETSU_ACCELERATION
    end
    angle = angle + g_Accele
    if MAX_ZANGETSU_ANGLE < angle then
        angle = MAX_ZANGETSU_ANGLE
        g_Accele = 0
    elseif angle < MIN_ZANGETSU_ANGLE then
        angle = MIN_ZANGETSU_ANGLE
        g_Accele = 0
    end
    g_OldZangetuAngle = angle
    return angle
end

function Attack3082_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3082_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3070_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3070_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3071_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3071_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3072_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3072_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3073_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3073_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3074_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3074_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3076_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3076_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3077_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3077_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3100_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3100_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3101_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3101_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3102_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3102_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3103_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3103_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3104_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3104_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3105_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3105_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3106_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3106_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3107_onActivate()
    g_AttackMoveRate = hkbGetVariable("AttackMoveRate")
    TestPurchaise:CallActionState(0)
end

function Attack3107_onUpdate()
    act(2001, g_AttackMoveRate)
    TestPurchaise:WrapAttackCommon()
end

function Attack3107_onDeactivate()
    g_AttackMoveRate = 1
end

function Attack3108_onActivate()
    g_AttackMoveRate = hkbGetVariable("AttackMoveRate")
    TestPurchaise:CallActionState(0)
end

function Attack3108_onUpdate()
    act(2001, g_AttackMoveRate)
    TestPurchaise:WrapAttackCommon()
end

function Attack3108_onDeactivate()
    g_AttackMoveRate = 1
end

function Attack3109_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3109_onUpdate()
    act(2001, 1.399999976158142)
    TestPurchaise:WrapAttackCommon()
end

function Attack3110_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3110_onUpdate()
    act(2001, 1.399999976158142)
    TestPurchaise:WrapAttackCommon()
end

function Attack3111_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3111_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3112_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3112_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3113_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3113_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3114_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3114_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3115_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3115_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3116_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3116_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3117_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3117_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3118_onActivate()
    TestPurchaise:CallActionState(0)
    hkbSetVariable("SpinAttackSpeedRate", 0.5)
    hkbSetVariable("SpinAttackMoveRate", 0.699999988079071)
end

function Attack3118_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

g_SpinAttackTimer = 0

function Attack3119_onActivate()
    g_SuperAromor = 10
    g_SpinAttackTimer = 0
    g_DamageTime = g_FrameCount
    TestPurchaise:CallActionState(0)
end

function Attack3119_onUpdate()
    TestPurchaise:CallActionState(3119)
    hkbSetVariable("SpinAttackSpeedRate", hkbGetVariable("SpinAttackSpeedRate") + 0.003000000026077032)
    hkbSetVariable("SpinAttackMoveRate", hkbGetVariable("SpinAttackMoveRate") + 0.007000000216066837)
    act(2001, hkbGetVariable("SpinAttackMoveRate"))
    TestPurchaise:ExecDamage()
    if env(2003, 0) == TRUE then
        g_SpinAttackTimer = g_SpinAttackTimer + 1
        if g_SpinAttackTimer >= 5 then
            TestPurchaise:ExecEvent("W_Attack3120")
        end
    end
end

function Attack3125_onActivate()
    g_SuperAromor = 10
    g_DamageTime = g_FrameCount
    TestPurchaise:CallActionState(0)
end

function Attack3125_onUpdate()
    act(2001, 1.399999976158142)
    TestPurchaise:CallActionState(3125)
    TestPurchaise:ExecDamage()
    if env(2003, 0) == TRUE and TestPurchaise:ExecAIAction() == TRUE then
        return
    end
end

function Attack3120_onActivate()
    g_SuperAromor = SUPER_ARMOR
    TestPurchaise:CallActionState(3119)
end

function Attack3120_onUpdate()
    TestPurchaise:CallActionState(3119)
end

function Attack3121_onActivate()
    g_SuperAromor = SUPER_ARMOR
    TestPurchaise:CallActionState(0)
end

function Attack3121_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3122_onActivate()
    g_SuperAromor = SUPER_ARMOR
    TestPurchaise:CallActionState(0)
end

function Attack3122_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3123_onActivate()
    g_SuperAromor = SUPER_ARMOR
    TestPurchaise:CallActionState(0)
end

function Attack3123_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3124_onActivate()
    g_SuperAromor = SUPER_ARMOR
    TestPurchaise:CallActionState(0)
end

function Attack3124_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3900_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3900_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3900_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3900_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3901_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3901_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3902_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3902_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3910_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3910_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3911_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3911_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack39112_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3912_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3913_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3913_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack3914_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack3914_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Stagger_onActivate()
    TestPurchaise:CallActionState(0)
end

function Stagger_onUpdate()
    local action_type = env(106)
    if action_type >= 7000 and action_type < 8000 then
        g_IsIgnoreDamage = TRUE
        self:ExecEvent("W_Event" .. action_type)
        return
    end
end

function WallBattleEnd_onUpdate()
    TestPurchaise:SetEventFlag()
end

function WallBattleStart_onUpdate()
    TestPurchaise:SetEventFlag()
    local action_type = env(106)
    if action_type <= 0 then
        return FALSE
    end
    if action_type == 7012 or action_type == 7014 or action_type == 7015 then
        TestPurchaise.ActionNumber = action_type
        TestPurchaise:ExecAttack(action_type)
        return TRUE
    end
end

function WallBattleIdle_onActivate()
    act(133, -1)
    act(111, FALSE)
    act(101, TRUE)
    act(102, 255)
    act(135)
    act(139)
    act(100, TRUE)
    TestPurchaise:CallActionState(0)
end

function WallBattleIdle_onUpdate()
    local action_type = env(106)
    if action_type <= 0 then
        return FALSE
    end
    if action_type == 7012 or action_type == 7014 or action_type == 7015 then
        TestPurchaise.ActionNumber = action_type
        TestPurchaise:ExecAttack(action_type)
        return TRUE
    end
    if action_type == 7013 then
        TestPurchaise:ExecEvent("W_Event7013")
        return TRUE
    end
end

function WallBattleIdle_onDeactivate()
    act(102, 255)
    act(111, TRUE)
    act(101, FALSE)
end

function Attack7012_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack7012_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack7014_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack7014_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function Attack7015_onActivate()
    TestPurchaise:CallActionState(0)
end

function Attack7015_onUpdate()
    TestPurchaise:WrapAttackCommon()
end

function AsuraStep_onActivate()
    TestPurchaise:CallActionState(0)
end

function AsuraStep_onUpdate()
    TestPurchaise:WrapStepCommon()
    act(2001, 1)
end

function Throw_onActivate()
    local ThrowId = env(273)
    local len = string.len(ThrowId)
    if len > 6 then
        ThrowId = string.sub(ThrowId, len - 6 + 1, len)
    end
    hkbSetVariable("ThrowAtkID", ThrowId)
    hkbSetVariable("ThrowDefID", ThrowId)
end

function ThrowAtk_onActivate()
    local ThrowId = env(273)
    hkbSetVariable("ThrowID", ThrowId)
end

function ThrowAtk_onUpdate()
    act(9102)
end

function Event_Deactivate()
    g_IsIgnoreDamage = FALSE
end

function Event7000_onActivate()
    TestPurchaise:CallActionState(0)
end

function Event7000_onUpdate()
    TestPurchaise:CallActionState(7000)
    TestPurchaise:SetEventFlag()
    if env(2003, 1) == TRUE then
        act(108, 7958)
    end
    if TestPurchaise:ExecAIAction() == TRUE then
        return
    end
    if TestPurchaise:ExecAttackCancel() == TRUE then
        return
    end
    if TestPurchaise:ExecStepCancel() == TRUE then
        return
    end
    if TestPurchaise:ExecAttackCombo() == TRUE then
        return
    end
    if env(2000) == TRUE and TestPurchaise:MoveStart() == TRUE then
        return
    end
end

function Event7000_onDeactivate()
    act(108, 7958)
end

function Event7001_onUpdate()
    TestPurchaise:SetEventFlag()
end

function Event7020_onActivate()
    g_DoubleChangeCheck = false
    TestPurchaise:CallActionState(0)
end

function Event7020_onUpdate()
    TestPurchaise:CallActionState(7020)
    g_DoubleChangeCheck = false
end

function Turn_onUpdate()
    TestPurchaise:SetEventFlag()
end

function Initialize()
    TestPurchaise = Enemy.New()
end

function SetDelayAngle()
    if env(2003, 10) == TRUE then
        local angle = hkbGetVariable("TurnAngle")
        local forces = g_Stiffness * -1 * (g_OldAngle - angle)
        forces = forces - g_Damping * g_Velocitys
        local acceleration = forces / g_Mass
        g_Velocitys = g_Velocitys + forces * 0.009999999776482582
        angle = angle + g_Velocitys
        g_OldAngle = angle
        hkbSetVariable("DelayAngle", angle)
    else
        hkbSetVariable("DelayAngle", 0)
    end
end

function Update()
    g_FrameCount = g_FrameCount + 1
    if g_FrameCount > 999999 then
        g_FrameCount = 0
    end
    local tmp = hkbGetVariable("DebugMode")
    if g_DebugMode == 1 and tmp == 0 then
        act(108, 7001)
    elseif g_DebugMode == 0 and tmp == 1 then
        act(108, 7000)
    end
    g_DebugMode = tmp
end

function Attack7012_Script_onGenerate()
    local targetDistance = hkbGetVariable("TargetDistance")
    local weaponDistance = hkbGetVariable("WeaponDistance")
    if env(2003, 11) == 1 then
        weaponDistance = targetDistance
    elseif weaponDistance > 0 then
        weaponDistance = weaponDistance - 0.4000000059604645
        if weaponDistance < 0 then
            weaponDistance = 0
        end
    end
    hkbSetVariable("WeaponDistance", weaponDistance)
    local root = hkbGetBoneLocalSpace("L Weapon09")
    local position = root:getTranslation()
    local targetDistance = hkbGetVariable("WeaponDistance")
    position[0] = position[0] + targetDistance
    if targetDistance > 6 then
        local setDistance = (targetDistance - 6) * 0.10000000149011612
        root = hkbGetBoneLocalSpace("L Weapon01")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon01", root)
        root = hkbGetBoneLocalSpace("L Weapon02")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon02", root)
        root = hkbGetBoneLocalSpace("L Weapon03")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon03", root)
        root = hkbGetBoneLocalSpace("L Weapon04")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon04", root)
        root = hkbGetBoneLocalSpace("L Weapon05")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon05", root)
        root = hkbGetBoneLocalSpace("L Weapon06")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon06", root)
        root = hkbGetBoneLocalSpace("L Weapon07")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon07", root)
        root = hkbGetBoneLocalSpace("L Weapon08")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon08", root)
        root = hkbGetBoneLocalSpace("L Weapon09")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon09", root)
    end
end

function ModifiersLayer_onGenerate()
end

function Generate()
    local SoftSwordValue = 16
    if env(2003, 50) == 1 then
        hkbSetVariable("EnableSoftSwordLeft", true)
        local getRate = hkbGetVariable("SoftSwordRateLeft")
        if getRate < SoftSwordValue then
            hkbSetVariable("SoftSwordRateLeft", getRate + SoftSwordValue / 15)
        end
    else
        local getRate = hkbGetVariable("SoftSwordRateLeft")
        if getRate > 0 then
            hkbSetVariable("SoftSwordRateLeft", getRate - SoftSwordValue / 15)
        else
            hkbSetVariable("EnableSoftSwordLeft", false)
        end
    end
    if env(2003, 51) == 1 then
        hkbSetVariable("EnableSoftSwordRight", true)
        local getRate = hkbGetVariable("SoftSwordRateRight")
        if getRate < SoftSwordValue then
            hkbSetVariable("SoftSwordRateRight", getRate + SoftSwordValue / 15)
        end
    else
        local getRate = hkbGetVariable("SoftSwordRateRight")
        if getRate > 0 then
            hkbSetVariable("SoftSwordRateRight", getRate - SoftSwordValue / 15)
        else
            hkbSetVariable("EnableSoftSwordRight", false)
        end
    end
end

global = {}

function dummy()
end

global.__index = function (table, element)
    return dummy
end

setmetatable(_G, global)
