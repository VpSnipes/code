local TRUE = 1
local FALSE = 0
local g_FrameCount = 0
local g_DebugCounter = 0
local Zombie = nil
local IS_MOVE_BLEND = FALSE
local g_IdleType = 0
local g_IsPositionTest = FALSE
local g_IsBridge = FALSE
local g_IsBridgeWait = FALSE
local g_IsBridgePrepare = FALSE
local g_BridgeWaitTime = -1
local g_IsBridgeStateChangeFinish = FALSE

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
    local obj = {Count = 0, Events = {}, State = STATE_IDLE, OrderAttack = -1, OrderAttackCancel = -1, OrderAttackCombo = -1, OrderStep = -1, OrderStepCancel = -1, OrderCallEnemy = -1, DamageState = -1, DamageDirection = -1, DamageType = -1, IsThrowed = FALSE, IsFall = FALSE, IsAttack = FALSE, IsDamage = FALSE, ActionNumber = 0, MoveState = MOVE_STOP, StopCount = 0, IsCult = FALSE, IsFalling = FALSE, MAX_EVENTS_BUFFER_SIZE = 100}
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
    if action_type == 51 then
        self.ActionNumber = action_type
        self:ExecEvent("W_Caution")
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
    if IS_MOVE_BLEND == TRUE then
        self:ExecEvent("W_MoveBlend")
    elseif speed > 0.10000000149011612 then
        if env(251) == 98 then
            self:ExecEvent("W_Run")
        else
            local angle = hkbGetVariable("MoveAngle")
            if angle >= -45 and angle < 45 then
                if speed > 0.75 then
                    self:ExecEvent("W_Run")
                    self.MoveState = MOVE_RUN
                else
                    self.MoveState = MOVE_WALK_FRONT
                    self:ExecEvent("W_WalkFront")
                end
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
    end
    return TRUE
end

Enemy.MoveUpdate = function (self)
    local speed = hkbGetVariable("MoveSpeedLevel")
    act(2001, hkbGetVariable("DisplacementRate"))
    if speed <= 0 then
        if g_IsPositionTest == FALSE then
            self:ExecEvent("W_Idle")
        else
            self:ExecEvent("W_Init")
        end
    elseif IS_MOVE_BLEND ~= FALSE or env(251) == 98 then
    else
        local angle = hkbGetVariable("MoveAngle")
        if angle >= -45 and angle < 45 then
            if self.MoveState ~= MOVE_RUN and speed > 0.75 then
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
    if self.IsCult == TRUE then
        self:ExecEvent("W_CultDeath")
    else
        hkbSetVariable("DeathState", state1)
        hkbSetVariable("DeathIdleState", state2)
        self:ExecEvent("W_DeathStart")
    end
end

Enemy.ExecDamageEvent = function (self, state1, state2)
    hkbSetVariable("DamageState", state1)
    hkbSetVariable("DamageDirection", state2)
    self:ExecEvent("W_Damage")
end

Enemy.ExecDamage = function (self)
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
        self:ExecEvent("W_Blust")
        return TRUE
    end
    if env(201) == TRUE then
        self.IsFalling = FALSE
        if height > 8.5 then
            self:ExecEvent("W_FallHeavyLanding")
        elseif height > 5 then
            self:ExecEvent("W_FallHeavyLanding")
        elseif height > 2 then
            self:ExecEvent("W_FallLanding")
        else
            self:ExecEvent("W_Idle")
        end
        return TRUE
    elseif height > 20 then
        self:ExecEvent("W_DeathStart")
        return TRUE
    end
    return FALSE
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
    if self:ExecDamage() == TRUE then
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
    if self:ExecDamage() == TRUE then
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
    if self:ExecAIAction() == TRUE then
        return
    end
    self:MoveUpdate()
    if self:ExecDamage() == TRUE then
        return
    end
    if self:FallStart() == TRUE then
        return
    end
end

Enemy.WrapStepCommon = function (self)
    if env(1112) == TRUE then
        return
    end
    self:CallActionState(self.ActionNumber)
    if self:ExecDamage() == TRUE then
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
    if self:ExecDamage() == TRUE then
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

Enemy.WrapUniqueIdleCommon = function (self, state)
    if self:ExecDamage() == TRUE then
        return
    end
    if env(1009) == TRUE then
        if g_IsBridge == TRUE then
            g_BridgeWaitTime = g_FrameCount
            g_IsBridgePrepare = TRUE
        else
            self:ExecEvent(state)
        end
    end
    if g_IsBridgePrepare == TRUE and g_IsBridgeStateChangeFinish == FALSE and g_FrameCount - g_BridgeWaitTime > hkbGetVariable("BridgeWaitTime") + 1 then
        g_IsBridgeStateChangeFinish = TRUE
        self:ExecEvent(state)
    end
end

function Init_onActivate()
    act(103, 0)
    act(102, 1)
end

function Init_onUpdate()
    if env(1116, 99013) == TRUE then
        g_IsBridge = TRUE
    end
    g_IdleType = env(251)
    if g_IdleType == 98 then
        g_IdleType = 0
        hkbFireEvent("W_DummyIdle")
        return
    end
    if g_IdleType >= 4 then
        if g_IdleType == 99 then
            Zombie.IsCult = TRUE
            Zombie:ExecEvent("W_Event7999")
            return
        else
            hkbSetVariable("IdleCrouchIndex", 0)
            if g_IdleType == 10 then
                hkbSetVariable("IdleCrouchIndex", 1)
            elseif g_IdleType == 11 then
                hkbSetVariable("IdleCrouchIndex", 2)
            elseif g_IdleType == 12 then
                hkbSetVariable("IdleCrouchIndex", 3)
            elseif g_IdleType == 15 then
                hkbSetVariable("IdleCrouchIndex", 4)
            elseif g_IdleType == 16 then
                hkbSetVariable("IdleCrouchIndex", 5)
            end
            if hkbGetVariable("IdleCrouchIndex") == 0 then
                hkbSetVariable("BattleMode", 4)
                hkbSetVariable("IdleElseType", g_IdleType - 4)
                Zombie:ExecEvent("W_IdleElse")
            else
                Zombie:ExecEvent("W_IdleCrouch")
            end
        end
    elseif g_IdleType == 0 then
        Zombie:ExecEvent("W_IdleWeak")
    elseif g_IdleType == 1 then
        Zombie:ExecEvent("W_IdleCrouch")
    elseif g_IdleType == 2 then
        Zombie:ExecEvent("W_IdleGround")
    elseif g_IdleType == 3 then
        Zombie:ExecEvent("Idle_wild")
    else
        Zombie:ExecEvent("Idle_wild")
    end
end

function Idle_onActivate()
    act(133, -1)
    act(111, FALSE)
    act(101, TRUE)
    act(109, -1)
    act(102, 1)
    act(135)
    act(139)
    act(103, 0)
    act(102, 1)
    Zombie.StopCount = 0
    Zombie:CallActionState(0)
end

function Idle_onDeactivate()
    act(111, TRUE)
    act(101, FALSE)
end

local g_InitFlag = FALSE

function IdleDefault_onUpdate()
    Zombie:WrapIdleCommon()
end

function IdleDefault_onDeactivate()
    act(111, TRUE)
    act(101, FALSE)
end

function IdleDefault_onUpdate()
    Zombie:WrapIdleCommon()
end

function IdleElse_onUpdate()
    if g_IsPositionTest == FALSE then
        Zombie:WrapUniqueIdleCommon("ChangeDefault")
    else
        Zombie:WrapIdleCommon()
    end
end

function IdleCrouch_onUpdate()
    if g_IsPositionTest == FALSE then
        Zombie:WrapUniqueIdleCommon("StandCrouch")
    else
        Zombie:WrapIdleCommon()
    end
end

function IdleGround_onUpdate()
    if g_IsPositionTest == FALSE then
        Zombie:WrapUniqueIdleCommon("StandGround")
    else
        Zombie:WrapIdleCommon()
    end
end

function IdleWeak_onUpdate()
    if g_IsPositionTest == FALSE then
        Zombie:WrapUniqueIdleCommon("ChangeDefault")
    else
        Zombie:WrapIdleCommon()
    end
end

function StandCrouch_onDeactivate()
    if Zombie:ExecDamae() == TRUE then
        return
    end
    if Zombie:ExecTurn() == TRUE then
        return
    end
end

function StandGround_onDeactivate()
    if Zombie:ExecDamae() == TRUE then
        return
    end
    if Zombie:ExecTurn() == TRUE then
        return
    end
end

function ChangeDefault_onDeactivate()
    if Zombie:ExecDamae() == TRUE then
        return
    end
end

function Notice_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Notice_onUpdate()
    Zombie:CallActionState(Zombie.ActionNumber)
    Zombie:WrapIdleCommon()
    if env(2003, 1) == TRUE and Zombie:ExecEvent("W_ResponseBack") == TRUE then
        return
    end
end

CULT_STATE_IDLE = 1
CULT_STATE_MOVE = 2
CULT_STATE_RELESE = 3
CULT_STATE_FORCE_RELEASE = 4
local g_CultState = -1

function CultCommonFunction()
    local cult_state = env(2005)
    if cult_state <= 0 then
        return FALSE
    end
    if g_CultState == CULT_STATE_IDLE then
        if cult_state == CULT_STATE_MOVE then
            g_CultState = CULT_STATE_MOVE
            hkbFireEvent("CultMove")
            return TRUE
        end
    elseif g_CultState == CULT_STATE_MOVE and cult_state == CULT_STATE_IDLE then
        g_CultState = CULT_STATE_IDLE
        hkbFireEvent("CultIdle")
        return TRUE
    end
    if g_CultState ~= CULT_STATE_RELESE and cult_state == CULT_STATE_RELESE then
        g_CultState = CULT_STATE_RELESE
        hkbFireEvent("W_CeremonyReleased")
        return TRUE
    end
    return FALSE
end

function CultCaught_onActivate()
    g_CultState = CULT_STATE_IDLE
end

function CultCaught_onUpdate()
    CultCommonFunction()
    if env(2003, 1) == 1 then
        hkbSetVariable("CultRagdollKeyframe", true)
    end
end

function CultReleased_onActivate()
    hkbSetVariable("CultRagdollKeyframe", false)
end

function CultIdle_onUpdate()
    if env(105, 0) == 90000 then
    end
    CultCommonFunction()
end

function CultMove_onUpdate()
    if env(105, 0) == 90001 then
    end
    CultCommonFunction()
end

local TumbleCount = 0

function Move_onActivate()
    Zombie:CallActionState(0)
    TumbleCount = 0
end

function MoveBlend_onUpdate()
    Zombie:WrapMoveCommon()
end

function Run_onUpdate()
    if hkbGetVariable("IsRunTumble") == 1 then
        hkbSetVariable("IsRunTumble", 0)
        Zombie:ExecEvent("RunTumble")
        return
    end
    Zombie:WrapMoveCommon()
end

function MoveSlope_onUpdate()
    Zombie:WrapMoveCommon()
end

function WalkFront_onUpdate()
    Zombie:WrapMoveCommon()
end

function WalkRight_onUpdate()
    Zombie:WrapMoveCommon()
end

function WalkLeft_onUpdate()
    Zombie:WrapMoveCommon()
end

function WalkBack_onUpdate()
    Zombie:WrapMoveCommon()
end

function RunTumble1_onUpdate()
    Zombie:WrapMoveCommon()
end

function Step_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Step700_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Step700_onUpdate()
    Zombie:WrapStepCommon()
end

function Step701_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Step701_onUpdate()
    Zombie:WrapStepCommon()
end

function Step701_onDeactivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Step702_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Step702_onUpdate()
    Zombie:WrapStepCommon()
end

function Step703_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Step703_onUpdate()
    Zombie:WrapStepCommon()
end

function TurnRight90_onUpdate()
    Zombie:WrapTurnCommon()
end

function TurnLeft90_onUpdate()
    Zombie:WrapTurnCommon()
end

function TurnLeft180_onUpdate()
    Zombie:WrapTurnCommon()
end

function TurnRight180_onUpdate()
    Zombie:WrapTurnCommon()
end

function QuickTurn_onUpdate()
    Zombie:WrapTurnCommon()
end

function Caution_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Caution_onUpdate()
    Zombie:CallActionState(Zombie.ActionNumber)
    Zombie:WrapIdleCommon()
end

function Search_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Search_onUpdate()
    Zombie:CallActionState(Zombie.ActionNumber)
    Zombie:WrapIdleCommon()
end

function ResponseFront_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function ResponseFront_onUpdate()
    Zombie:CallActionState(Zombie.ActionNumber)
    Zombie:WrapIdleCommon()
end

function ResponseBack_onActivate()
    Zombie:CallActionState(0)
end

function ResponseBack_onUpdate()
    Zombie:CallActionState(Zombie.ActionNumber)
    if Zombie:ExecAIAction() == TRUE then
        return
    end
    if Zombie:MoveStart() == TRUE then
        return
    end
end

function Attack3000_onActivate()
    Zombie:CallActionState(0)
end

function Attack3000_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3001_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Attack3001_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3002_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Attack3002_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3003_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Attack3003_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3004_onActivate()
    Zombie:CallActionState(Zombie.ActionNumber)
end

function Attack3004_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3005_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3006_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3007_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3008_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3009_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3010_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3011_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3012_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3013_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3014_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3015_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3016_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3017_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3018_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3020_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3021_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3022_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3023_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3024_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3300_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3301_onUpdate()
    Zombie:WrapAttackCommon()
end

function Attack3302_onUpdate()
    Zombie:WrapAttackCommon()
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
        Zombie:ExecEvent("DeathAirLanding")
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

function ThrowDefault_onUpdate()
    if Zombie:GetThrowedDeathTiming() == TRUE and env(1000) <= 0 then
        if Zombie.IsCult == TRUE then
            Zombie:ExecEvent("W_CultDeath")
        elseif env("特殊効果有効か", 99002) == TRUE then
            Zombie:ExecEvent("ThrowDef to ThrowDeath Proto")
        else
            Zombie:ExecEvent("W_ThrowDeath")
        end
    end
end

local rnd = nil

function FallStart_onActivate()
    rnd = g_FrameCount % 35
end

function FallStart_onUpdate()
    Zombie:ExecFalling()
    if env(2003, 2) == TRUE then
        rnd = rnd - 1
        if rnd == 0 then
            Zombie:ExecEvent("W_FallBridge")
        end
    end
end

function Special_onUpdate()
    if env(2003, 0) == TRUE then
    end
end

g_FallDeathTime = 0

function FallBridge_onActivate()
    g_FallDeathTime = g_FrameCount + hkbGetVariable("FallDeathInterval")
end

function FallBridge_onUpdate()
    if env(201) == TRUE then
        Zombie:ExecEvent("Idle_wild")
    end
    local height = env(224) / 100
    if height > 5 and g_FrameCount > g_FallDeathTime then
        Zombie:ExecEvent("W_DeathStart")
    end
end

function FallBase_onUpdate()
    Zombie:ExecFalling()
end

local DelayTime = 0

function FallUpward_onActivate()
    DelayTime = 0
end

function FallUpward_onUpdate()
    DelayTime = DelayTime + 1
    if DelayTime > 10 and env(201) == TRUE then
        Zombie:ExecEvent("LandingUpward")
    end
end

function FallDownward_onUpdate()
    Zombie:ExecEvent("W_CultDeath")
end

function Upper_onActivate()
    Zombie.IsFalling = TRUE
end

function Upper_onUpdate()
    if env(2003, 0) == FALSE then
        Zombie:ExecEvent("W_FallUpward")
    end
    act(2001, hkbGetVariable("UpperMoveRate"))
    local height = env(224) / 100
    if height > 20 then
        Zombie:ExecEvent("W_DeathStart")
    end
end

function Tumble_onActivate()
    Zombie:CallActionState(0)
end

function Tumble_onUpdate()
    Zombie:CallActionState(7502)
    local action_type = env(106)
    if action_type <= 0 then
        return
    end
    if action_type == 9999 then
        Zombie:ExecEvent("W_Upper")
        return
    end
    if Zombie:FallStart() == TRUE then
        return
    end
end

function Throw_onActivate()
    g_ThrowFlag = TRUE
    local ThrowId = env(273)
    local len = string.len(ThrowId)
    if len > 6 then
        ThrowId = string.sub(ThrowId, len - 6 + 1, len)
    end
    hkbSetVariable("ThrowAtkID", ThrowId)
    hkbSetVariable("ThrowDefID", ThrowId)
end

function ThrowDef_onActivate()
    local ThrowId = env(273)
    hkbSetVariable("ThrowDefID", ThrowId)
end

function ThrowDef_onUpdate()
    act(9102)
    if Zombie:GetThrowedDeathTiming() == TRUE and env(1000) <= 0 then
        Zombie:ExecEvent("ThrowDefDeath")
        act(135)
        act(139)
    end
    if env(106) == 9999 then
        Zombie:ExecEvent("W_Upper")
        return
    end
end

function ThrowDefDeath_onUpdate()
    if Zombie:GetThrowedDeathTiming() == TRUE and env(1000) <= 0 and Zombie.IsCult == TRUE then
        Zombie:ExecEvent("W_CultDeath")
    end
end

function Initialize()
    Zombie = Enemy.New()
end

function Update()
    g_FrameCount = g_FrameCount + 1
    if g_FrameCount > 999999 then
        g_FrameCount = 0
    end
end

function Cult_onActivate()
    hkbSetVariable("CultRagdollBlend", 0)
    hkbSetVariable("CultRagdollTransition", 20)
    hkbSetVariable("CultRagdollKeyframe", false)
end

function Cult_onUpdate()
    hkbSetVariable("CultRagdollTransition", hkbGetVariable("CultRagdollTransition") - 1)
    if hkbGetVariable("CultRagdollTransition") <= 0 then
        hkbSetVariable("CultRagdollBlend", hkbGetVariable("CultRagdollBlend") - 0.00800000037997961)
    else
        hkbSetVariable("CultRagdollBlend", hkbGetVariable("CultRagdollBlend") + 0.012000000104308128)
    end
end

function CultDeath_onActivate()
    hkbSetVariable("CultRagdollBlend", 0)
    hkbSetVariable("CultRagdollTransition", 110)
    hkbSetVariable("CultRagdollEnabled", false)
    hkbSetVariable("CultRagdollKeyframe", false)
end

function CultDeath_onUpdate()
    hkbSetVariable("CultRagdollTransition", hkbGetVariable("CultRagdollTransition") - 1)
    if env(2003, 0) == 1 then
        hkbSetVariable("CultRagdollEnabled", true)
    end
end

function ClotThrowDef_onActivate()
    hkbSetVariable("CultRagdollBlend", 0)
    hkbSetVariable("CultRagdollEnabled", true)
    hkbSetVariable("CultRagdollKeyframe", false)
end

function ClotThrowDef_onUpdate()
    if hkbGetVariable("CultRagdollBlend") < 1 then
        hkbSetVariable("CultRagdollBlend", hkbGetVariable("CultRagdollBlend") + 0.05999999865889549)
    end
    if hkbGetVariable("CultRagdollBlend") >= 1 then
        hkbSetVariable("CultRagdollEnabled", false)
    end
end

function DummyIdle_onUpdate()
    if hkbGetVariable("MoveSpeedLevel") > 0 then
        hkbFireEvent("W_DummyMoveBridge")
    end
end

function DummyMoveBridge_onUpdate()
    if hkbGetVariable("MoveSpeedLevel") <= 0 then
        hkbFireEvent("W_DummyIdle")
    end
end

global = {}

function dummy()
end

global.__index = function (table, element)
    return dummy
end

setmetatable(_G, global)
