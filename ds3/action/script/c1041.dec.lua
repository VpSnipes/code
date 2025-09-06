local TRUE = 1
local FALSE = 0
local g_FrameCount = 0
local g_DebugCounter = 0
CultZombie = nil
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
end}

local IsBridgeWait = FALSE
local BridgeWaitTime = -1
local IsBridgeStateChangeFinish = FALSE

Enemy.InitAction = function (self)
    local idle_type = nil
    if not false or hkbGetVariable("IsBridge") == TRUE then
        if IsBridgeStateChangeFinish == FALSE and IsBridgeWait == TRUE and BridgeWaitTime + hkbGetVariable("BridgeWaitTime") < g_FrameCount then
            IncNum(1)
            IsBridgeStateChangeFinish = TRUE
            idle_type = env(251)
            local state = env(1008)
            if idle_type == 0 or idle_type == 3 then
                self:ExecEvent("W_ResponseBack")
            elseif idle_type == 1 or idle_type == 2 then
                self:ExecEvent("W_Notice")
            else
                self:ExecEvent("W_Notice")
            end
            if state == 3 or state == 5 then
                hkbSetVariable("BattleMode", 3)
                return TRUE
            else
                hkbSetVariable("BattleMode", 3)
                return TRUE
            end
        end
        if env(1009) == TRUE then
            if IsBridgeWait == FALSE then
                IsBridgeWait = TRUE
                BridgeWaitTime = g_FrameCount
            end
            do
                return FALSE
            end
            local after = env(1008)
            local before = env(1010)
            if after == 5 or after == 3 then
                if IsBridgeWait == FALSE then
                    IsBridgeWait = TRUE
                    BridgeWaitTime = g_FrameCount
                end
            elseif before == 0 or before == 1 then
                if after == 1 then
                    if IsBridgeWait == FALSE then
                        IsBridgeWait = TRUE
                        BridgeWaitTime = g_FrameCount
                    end
                elseif after == 2 then
                    hkbSetVariable("BattleMode", 0)
                end
            elseif after == 0 then
                hkbSetVariable("BattleMode", 0)
                hkbSetVariable("ResponseMode", 0)
            end
        end
    end
    return FALSE
end

Enemy.ExecAIAction = function (self)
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
end

Enemy.ExecAttackCombo = function (self)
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
end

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
    if IS_MOVE_BLEND == TRUE then
        self:ExecEvent("W_MoveBlend")
    elseif speed > 0.10000000149011612 then
        if hkbGetVariable("IsStraight") == 1 then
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
        self:ExecEvent("W_Idle")
    elseif IS_MOVE_BLEND ~= FALSE or hkbGetVariable("IsStraight") == 1 then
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
    local f17_local0 = env(2003, 1)
    return f17_local0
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
                self:ExecEvent("W_CultDeath")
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
    if self:ExecAIAction() == TRUE then
        return
    end
    self:MoveUpdate()
    if self:ExecDamge() == TRUE then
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
        CultZombie:ExecEvent("W_Upper")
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

function IdleBase_onActivate()
    act(133, -1)
    act(111, FALSE)
    act(101, TRUE)
    act(109, -1)
    act(102, 1)
    act(135)
    act(139)
    CultZombie:CallActionState(0)
    CultZombie.StopCount = 0
    act(103, 0)
    act(102, 1)
end

local g_InitFlag = FALSE

function IdleBase_onUpdate()
    CultZombie:WrapIdleCommon()
end

function IdleBase_onDeactivate()
    act(111, TRUE)
    act(101, FALSE)
end

function IdleElse_onActivate()
    act(133, -1)
    act(111, FALSE)
    act(101, TRUE)
    act(109, -1)
    act(102, 1)
    act(135)
    act(139)
    CultZombie:CallActionState(0)
    CultZombie.StopCount = 0
    act(103, 0)
    act(102, 1)
end

function IdleElse_onUpdate()
    CultZombie:WrapIdleCommon()
end

function IdleElse_onDeactivate()
    act(111, TRUE)
    act(101, FALSE)
end

function IdleCrouch_onActivate()
    act(133, -1)
    act(111, FALSE)
    act(101, TRUE)
    act(109, -1)
    act(102, 1)
    act(135)
    act(139)
    CultZombie:CallActionState(0)
    CultZombie.StopCount = 0
    act(103, 0)
    act(102, 1)
end

function IdleCrouch_onUpdate()
    CultZombie:WrapIdleCommon()
end

function IdleCrouch_onDeactivate()
    act(111, TRUE)
    act(101, FALSE)
end

function IdleGround_onActivate()
    act(133, -1)
    act(111, FALSE)
    act(101, TRUE)
    act(109, -1)
    act(102, 1)
    act(135)
    act(139)
    CultZombie:CallActionState(0)
    CultZombie.StopCount = 0
    act(103, 0)
    act(102, 1)
end

function IdleGround_onUpdate()
    if g_InitFlag == TRUE then
        CultZombie:WrapIdleCommon()
    else
        g_InitFlag = CultZombie:InitAction()
    end
end

function IdleGround_onDeactivate()
    act(111, TRUE)
    act(101, FALSE)
end

function IdleBattle_onActivate()
    act(133, -1)
    act(111, FALSE)
    act(101, TRUE)
    act(109, -1)
    act(102, 1)
    act(135)
    act(139)
    CultZombie:CallActionState(0)
    CultZombie.StopCount = 0
    act(103, 0)
    act(102, 1)
end

function IdleBattle_onUpdate()
    CultZombie:WrapIdleCommon()
end

function IdleBattle_onDeactivate()
    act(111, TRUE)
    act(101, FALSE)
end

function Init_onActivate()
    act(103, 0)
    act(102, 1)
end

function Init_onUpdate()
    local idle_type = env(251)
    if idle_type == 98 then
        hkbSetVariable("BridgeEffectBlend", 1)
    end
    if idle_type >= 4 then
        if idle_type == 99 then
            CultZombie.IsCult = TRUE
            CultZombie:ExecEvent("W_Event7999")
            return
        else
            hkbSetVariable("BattleMode", 4)
            hkbSetVariable("IdleElseType", idle_type - 4)
        end
    else
        hkbSetVariable("BattleMode", idle_type)
        hkbSetVariable("ResponseMode", idle_type)
    end
    CultZombie:ExecEvent("W_Idle")
end

function Notice_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Notice_onUpdate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
    CultZombie:WrapIdleCommon()
    if env(2003, 1) == TRUE and CultZombie:ExecEvent("W_ResponseBack") == TRUE then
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

function CultReleased_onUpdate()
    if env(2003, 1) == 1 then
        hkbSetVariable("CultRagdollKeyframe", false)
    end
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
    CultZombie:CallActionState(0)
    TumbleCount = 0
end

function MoveBlend_onUpdate()
    CultZombie:WrapMoveCommon()
end

function Run_onUpdate()
    if hkbGetVariable("IsRunTumble") == 1 then
        hkbSetVariable("IsRunTumble", 0)
        CultZombie:ExecEvent("RunTumble")
        return
    end
    CultZombie:WrapMoveCommon()
end

function MoveSlope_onUpdate()
    CultZombie:WrapMoveCommon()
end

function WalkFront_onUpdate()
    CultZombie:WrapMoveCommon()
end

function WalkRight_onUpdate()
    CultZombie:WrapMoveCommon()
end

function WalkLeft_onUpdate()
    CultZombie:WrapMoveCommon()
end

function WalkBack_onUpdate()
    CultZombie:WrapMoveCommon()
end

function RunTumble1_onUpdate()
    CultZombie:WrapMoveCommon()
end

function Step_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Step700_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Step700_onUpdate()
    CultZombie:WrapStepCommon()
end

function Step701_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Step701_onUpdate()
    CultZombie:WrapStepCommon()
end

function Step701_onDeactivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Step702_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Step702_onUpdate()
    CultZombie:WrapStepCommon()
end

function Step703_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Step703_onUpdate()
    CultZombie:WrapStepCommon()
end

function TurnRight90_onUpdate()
    CultZombie:WrapTurnCommon()
end

function TurnLeft90_onUpdate()
    CultZombie:WrapTurnCommon()
end

function TurnLeft180_onUpdate()
    CultZombie:WrapTurnCommon()
end

function TurnRight180_onUpdate()
    CultZombie:WrapTurnCommon()
end

function QuickTurn_onUpdate()
    CultZombie:WrapTurnCommon()
end

function Caution_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Caution_onUpdate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
    CultZombie:WrapIdleCommon()
end

function Search_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Search_onUpdate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
    CultZombie:WrapIdleCommon()
end

function ResponseFront_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function ResponseFront_onUpdate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
    CultZombie:WrapIdleCommon()
end

function ResponseBack_onActivate()
    CultZombie:CallActionState(0)
end

function ResponseBack_onUpdate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
    if CultZombie:ExecAIAction() == TRUE then
        return
    end
    if CultZombie:MoveStart() == TRUE then
        return
    end
end

function Attack3000_onActivate()
    CultZombie:CallActionState(0)
end

function Attack3000_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3001_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Attack3001_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3002_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Attack3002_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3003_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Attack3003_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3004_onActivate()
    CultZombie:CallActionState(CultZombie.ActionNumber)
end

function Attack3004_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3005_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3006_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3007_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3008_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3009_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3010_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3011_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3012_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3013_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3014_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3015_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3016_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3017_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3018_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3020_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3021_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3022_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3023_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3024_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3300_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3301_onUpdate()
    CultZombie:WrapAttackCommon()
end

function Attack3302_onUpdate()
    CultZombie:WrapAttackCommon()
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
        CultZombie:ExecEvent("DeathAirLanding")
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
    if CultZombie:GetThrowedDeathTiming() == TRUE and env(1000) <= 0 then
        if CultZombie.IsCult == TRUE then
            IncNum(1)
            CultZombie:ExecEvent("ThrowDefDeathCult")
        elseif env("特殊効果有効か", 99002) == TRUE then
            CultZombie:ExecEvent("ThrowDef to ThrowDeath Proto")
            IncNum(2)
        else
            IncNum(3)
            CultZombie:ExecEvent("W_ThrowDeath")
        end
    end
end

function ThrowDefDeathCult_onActivate()
    hkbSetVariable("CultRagdollBlend", 0)
    hkbSetVariable("CultRagdollTransition", 110)
    hkbSetVariable("CultRagdollEnabled", false)
    hkbSetVariable("CultRagdollKeyframe", false)
end

function ThrowDefDeathCult_onUpdate()
    hkbSetVariable("CultRagdollTransition", hkbGetVariable("CultRagdollTransition") - 1)
    if env(2003, 0) == 1 then
        hkbSetVariable("CultRagdollEnabled", true)
    end
end

local rnd = nil

function FallStart_onActivate()
    rnd = g_FrameCount % 35
end

function FallStart_onUpdate()
    CultZombie:ExecFalling()
    if env(2003, 2) == TRUE then
        rnd = rnd - 1
        if rnd == 0 then
            CultZombie:ExecEvent("W_FallBridge")
        end
    end
end

function Special_onUpdate()
    if env(2003, 0) == TRUE then
    end
end

function FallBridge_onUpdate()
    if env(201) == TRUE then
        CultZombie:ExecEvent("LandingUpward")
    end
end

function FallBase_onUpdate()
    CultZombie:ExecFalling()
end

function FallBridge_onUpdate()
    if env(201) == TRUE then
        CultZombie:ExecEvent("LandingUpward")
    end
end

local DelayTime = 0

function FallUpward_onActivate()
    DelayTime = 0
end

function FallUpward_onUpdate()
    DelayTime = DelayTime + 1
    if DelayTime > 10 and env(201) == TRUE then
        CultZombie:ExecEvent("LandingUpward")
    end
end

function FallDownward_onUpdate()
    CultZombie:ExecEvent("W_CultDeath")
end

function Upper_onActivate()
    CultZombie.IsFalling = TRUE
end

function Upper_onUpdate()
    if env(2003, 0) == FALSE then
        CultZombie:ExecEvent("W_FallUpward")
    end
    act(2001, hkbGetVariable("UpperMoveRate"))
end

function Tumble_onActivate()
    CultZombie:CallActionState(0)
end

function Tumble_onUpdate()
    CultZombie:CallActionState(7502)
    act(2001, hkbGetVariable("TumbleMovement"))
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
    if CultZombie:GetThrowedDeathTiming() == TRUE and env(1000) <= 0 then
        CultZombie:ExecEvent("ThrowDefDeathCult")
        act(135)
        act(139)
    end
    if env(106) == 9999 then
        CultZombie:ExecEvent("W_Upper")
        return
    end
end

function ThrowDefDeath_onUpdate()
    if CultZombie:GetThrowedDeathTiming() == TRUE and env(1000) <= 0 and CultZombie.IsCult == TRUE then
        CultZombie:ExecEvent("W_CultDeath")
    end
end

function Initialize()
    CultZombie = Enemy.New()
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

global = {}

function dummy()
end

global.__index = function (table, element)
    return dummy
end

setmetatable(_G, global)
