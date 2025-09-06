RegisterTableGoal(GOAL_BlueMan_SpearShield, "GOAL_BlueMan_SpearShield")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_BlueMan_SpearShield, true)
Goal.Update = Update_FinishOnNoSubGoal

Goal.Initialize = function (arg0, arg1, arg2)
    _COMMON_InitEnemyAct(arg0, arg1, arg2)
    arg1:SetStringIndexedNumber("HIR_DAMAGE_AVOID_FATE", 0)
end

Goal.Activate = function (arg0, actor, arg2)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    local f2_local0 = actor:GetNumber(0)
    local f2_local1 = actor:GetNumber(1)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f2_local2 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local f2_local3 = actor:GetTeamOrder(ORDER_TYPE_Role)
    local f2_local4 = actor:GetNpcThinkParamID()
    if actor:HasSpecialEffectId(TARGET_SELF, 99401) and f2_local1 == 0 then
        BlueMan_SpearShield_Hustle(arg0, actor, arg2)
        actor:SetNumber(1, 1)
    elseif f2_local0 == 0 and random0 <= 100 and distance >= 0 and f2_local4 == 121090 then
        CallFriend(arg0, actor, arg2)
        actor:SetNumber(0, 1)
    elseif f2_local2 == 1 and f2_local3 == ROLE_TYPE_Torimaki then
        Torimaki_Act(actor, arg2, 80)
    elseif f2_local2 == 1 and f2_local3 == ROLE_TYPE_Kankyaku then
        Kankyaku_Act(actor, arg2, 80)
    elseif distance >= 11 and random1 <= 60 then
        arg0:AfterAction(actor, arg2, BlueMan_SpearShield_ATT3004(arg0, actor, arg2))
    else
        _COMMON_SetEnemyActRate(arg0, actor, arg2, 1)
        local f2_local5 = _COMMON_SelectEnemyAct(arg0, actor, arg2, false)
        local f2_local6 = nil
        if f2_local5 ~= nil then
            f2_local6 = f2_local5(arg0, actor, arg2, nil)
        else
            f2_local6 = 100
        end
        arg0:AfterAction(actor, arg2, f2_local6)
    end
end

function BlueMan_SpearShield_Hustle(_, _, goals)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 1500, TARGET_ENE_0, DIST_None, 0, -1)
    return 0
end

function CallFriend(_, arg1, goals)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 4700, TARGET_ENE_0, DIST_None, 0, -1)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 3, TARGET_ENE_0, 2.5, TARGET_ENE_0, true, 9910)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, arg1:GetRandam_Int(0, 1), arg1:GetRandam_Int(15, 30), true, true, 9910)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 3, TARGET_ENE_0, 2.5, TARGET_ENE_0, true, 9910)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, arg1:GetRandam_Int(0, 1), arg1:GetRandam_Int(15, 30), true, true, 9910)
    return 0
end

function BlueMan_SpearShield_ATT3004(_, arg1, goals)
    local f5_local0 = 11
    local f5_local1 = 13
    local f5_local2 = 0
    Approach_Act(arg1, goals, f5_local0, f5_local1, f5_local2)
    local f5_local3 = 3004
    local f5_local4 = 0
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f5_local4, f5_local3)
    return 100
end

Goal.ActBase01 = 3000

Goal.Act01 = function (_, _, goals, _)
    local f6_local0 = 3000
    local f6_local1 = 0
    local f6_local2 = 0 + 1.5
    local f6_local3 = 30
    local f6_local4 = 30
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f6_local0, f6_local2, f6_local3, f6_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f6_local1, f6_local0)
    return 100
end

Goal.ActBase02 = 3001

Goal.Act02 = function (_, _, goals, _)
    local f7_local0 = 3001
    local f7_local1 = 0
    local f7_local2 = 0 + 1.5
    local f7_local3 = 30
    local f7_local4 = 30
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f7_local0, f7_local2, f7_local3, f7_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f7_local1, f7_local0)
    return 100
end

Goal.ActBase03 = 3002

Goal.Act03 = function (_, _, goals, _)
    local f8_local0 = 3002
    local f8_local1 = 3003
    local f8_local2 = 85
    local f8_local3 = 0 + 1.5
    local f8_local4 = 30
    local f8_local5 = 30
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f8_local0, f8_local3, f8_local4, f8_local5)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f8_local2, f8_local0, f8_local1)
    return 100
end

Goal.ActBase04 = 3004

Goal.Act04 = function (_, _, goals, _)
    local f9_local0 = 3004
    local f9_local1 = 0
    local f9_local2 = 0 + 1.5
    local f9_local3 = 0
    local f9_local4 = 30
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f9_local0, f9_local2, f9_local3, f9_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f9_local1, f9_local0)
    return 100
end

Goal.ActBase05 = 3005

Goal.Act05 = function (_, _, goals, _)
    local f10_local0 = 3005
    local f10_local1 = 0
    local f10_local2 = 0 + 1.5
    local f10_local3 = 0
    local f10_local4 = 30
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f10_local0, f10_local2, f10_local3, f10_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 30, TARGET_ENE_0, f10_local1, f10_local0)
    return 100
end

Goal.ActBase06 = 3006

Goal.Act06 = function (_, _, goals, _)
    local f11_local0 = 3006
    local f11_local1 = 3007
    local f11_local2 = 90
    local f11_local3 = 0 + 9999
    local f11_local4 = 100
    local f11_local5 = 30
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f11_local0, f11_local3, f11_local4, f11_local5)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 30, TARGET_ENE_0, f11_local2, f11_local0, f11_local1)
    return 100
end

Goal.AfterAction = function (_, arg1, arg2, arg3)
    if arg3 ~= nil and arg1:GetRandam_Float(0, 100) <= arg3 then
        GetWellSpace_Act_IncludeSidestep(arg1, arg2, 85, 25, 50, 25, 0, 0, 0)
    end
end

Goal.Interrupt_UseItem = function (_, _, _)
    return false
end

Goal.Interrupt_MovedEnd_OnFailedPath = function (_, _, _)
    return false
end

Goal.Interrupt_FindAttack = function (_, _, _)
    return false
end

Goal.Interrupt_Damaged = function (_, actor, goals)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    if not (distance > 2.5 or random > 20 + actor:GetStringIndexedNumber("HIR_DAMAGE_AVOID_FATE")) or distance <= 5 and random <= 0 + actor:GetStringIndexedNumber("HIR_DAMAGE_AVOID_FATE") then
        goals:ClearSubGoal()
        local f16_local0 = 100
        local f16_local1 = 0
        local f16_local2 = 60
        local f16_local3 = 40
        local f16_local4 = 0
        local f16_local5 = 0
        local f16_local6 = 0
        GetWellSpace_Act_IncludeSidestep(actor, goals, f16_local0, f16_local1, f16_local2, f16_local3, f16_local4, f16_local5, f16_local6)
        return true
    else
        actor:SetStringIndexedNumber("HIR_DAMAGE_AVOID", actor:GetStringIndexedNumber("HIR_DAMAGE_AVOID") + 30)
        return false
    end
end

Goal.Interrupt_Shoot = function (_, actor, goals)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f17_local0 = actor:GetRelativeAngleFromTarget(TARGET_ENE_0)
    local f17_local1 = actor:GetToTargetAngle(TARGET_ENE_0)
    if distance >= 8 and distance <= 30 and f17_local0 <= 7 and f17_local0 >= -7 and f17_local1 <= 15 and f17_local0 >= -15 and random <= 30 then
        goals:ClearSubGoal()
        local f17_local2 = 100
        local f17_local3 = 0
        local f17_local4 = 60
        local f17_local5 = 40
        local f17_local6 = 0
        local f17_local7 = 0
        local f17_local8 = 0
        GetWellSpace_Act_IncludeSidestep(actor, goals, f17_local2, f17_local3, f17_local4, f17_local5, f17_local6, f17_local7, f17_local8)
        return true
    else
        return false
    end
end

RegisterTableGoal(GOAL_BlueMan_DirectSword, "GOAL_BlueMan_DirectSword")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_BlueMan_DirectSword, true)
Goal.Update = Update_FinishOnNoSubGoal

Goal.Initialize = function (arg0, arg1, arg2)
    _COMMON_InitEnemyAct(arg0, arg1, arg2)
    arg1:SetStringIndexedNumber("HIR_DAMAGE_AVOID_FATE", 0)
end

Goal.Activate = function (arg0, actor, arg2)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    actor:GetDist(TARGET_ENE_0)
    local f19_local0 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local f19_local1 = actor:GetTeamOrder(ORDER_TYPE_Role)
    if f19_local0 == 1 and f19_local1 == ROLE_TYPE_Torimaki then
        Torimaki_Act(actor, arg2, 0)
    elseif f19_local0 == 1 and f19_local1 == ROLE_TYPE_Kankyaku then
        Kankyaku_Act(actor, arg2, 0)
    else
        _COMMON_SetEnemyActRate(arg0, actor, arg2, 1)
        local f19_local2 = _COMMON_SelectEnemyAct(arg0, actor, arg2, false)
        local f19_local3 = nil
        if f19_local2 ~= nil then
            f19_local3 = f19_local2(arg0, actor, arg2, nil)
        else
            f19_local3 = 100
        end
        arg0:AfterAction(actor, arg2, f19_local3)
    end
end

Goal.ActBase01 = 1003000

Goal.Act01 = function (_, _, goals, _)
    local f20_local0 = 3000
    local f20_local1 = 3001
    local f20_local2 = 80
    local f20_local3 = 0 + 1.5
    local f20_local4 = 0
    local f20_local5 = 30
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f20_local0, f20_local3, f20_local4, f20_local5)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f20_local2, f20_local0, f20_local1)
    return 100
end

Goal.ActBase02 = 1003002

Goal.Act02 = function (_, _, goals, _)
    local f21_local0 = 3002
    local f21_local1 = 3003
    local f21_local2 = 3004
    local f21_local3 = 90
    local f21_local4 = 0 + 1.5
    local f21_local5 = 0
    local f21_local6 = 30
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f21_local0, f21_local4, f21_local5, f21_local6)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f21_local3, f21_local0, f21_local1, f21_local2)
    return 100
end

Goal.ActBase03 = 1003005

Goal.Act03 = function (_, _, goals, _)
    local f22_local0 = 3005
    local f22_local1 = 0
    local f22_local2 = 0 + 1.5
    local f22_local3 = 0
    local f22_local4 = 30
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f22_local0, f22_local2, f22_local3, f22_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f22_local1, f22_local0)
    return 100
end

Goal.ActBase04 = 1003007

Goal.Act04 = function (_, _, goals, _)
    local f23_local0 = 3007
    local f23_local1 = 0
    local f23_local2 = 0 + 1.5
    local f23_local3 = 0
    local f23_local4 = 30
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f23_local0, f23_local2, f23_local3, f23_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 30, TARGET_ENE_0, f23_local1, f23_local0)
    return 100
end

Goal.ActBase05 = 1003008

Goal.Act05 = function (_, _, goals, _)
    local f24_local0 = 3008
    local f24_local1 = 0
    local f24_local2 = 0 + 1.5
    local f24_local3 = 0
    local f24_local4 = 30
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f24_local0, f24_local2, f24_local3, f24_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 30, TARGET_ENE_0, f24_local1, f24_local0)
    return 100
end

Goal.AfterAction = function (_, arg1, arg2, arg3)
    if arg3 ~= nil and arg1:GetRandam_Float(0, 100) <= arg3 then
        GetWellSpace_Act_IncludeSidestep(arg1, arg2, 0, 30, 30, 20, 0, 13, 7)
    end
end

Goal.Interrupt_UseItem = function (_, _, _)
    return false
end

Goal.Interrupt_MovedEnd_OnFailedPath = function (_, _, _)
    return false
end

Goal.Interrupt_FindAttack = function (_, _, _)
    return false
end

Goal.Interrupt_Damaged = function (_, actor, goals)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    if not (distance > 2.5 or random > 20 + actor:GetStringIndexedNumber("HIR_DAMAGE_AVOID_FATE")) or distance <= 5 and random <= 0 + actor:GetStringIndexedNumber("HIR_DAMAGE_AVOID_FATE") then
        goals:ClearSubGoal()
        local f29_local0 = 0
        local f29_local1 = 0
        local f29_local2 = 0
        local f29_local3 = 0
        local f29_local4 = 0
        local f29_local5 = 65
        local f29_local6 = 35
        GetWellSpace_Act_IncludeSidestep(actor, goals, f29_local0, f29_local1, f29_local2, f29_local3, f29_local4, f29_local5, f29_local6)
        return true
    else
        actor:SetStringIndexedNumber("HIR_DAMAGE_AVOID", actor:GetStringIndexedNumber("HIR_DAMAGE_AVOID") + 15)
        return false
    end
end

Goal.Interrupt_Shoot = function (_, actor, goals)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f30_local0 = actor:GetRelativeAngleFromTarget(TARGET_ENE_0)
    local f30_local1 = actor:GetToTargetAngle(TARGET_ENE_0)
    if distance >= 8 and distance <= 30 and f30_local0 <= 7 and f30_local0 >= -7 and f30_local1 <= 15 and f30_local0 >= -15 and random <= 30 then
        goals:ClearSubGoal()
        local f30_local2 = 0
        local f30_local3 = 0
        local f30_local4 = 0
        local f30_local5 = 0
        local f30_local6 = 0
        local f30_local7 = 65
        local f30_local8 = 35
        GetWellSpace_Act_IncludeSidestep(actor, goals, f30_local2, f30_local3, f30_local4, f30_local5, f30_local6, f30_local7, f30_local8)
        return true
    else
        return false
    end
end

RegisterTableGoal(GOAL_BlueMan_Deep, "GOAL_BlueMan_Deep")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_BlueMan_Deep, true)
Goal.Interrupt_FindAttack = Interrupt_FindAttack_Default
Goal.Update = Update_FinishOnNoSubGoal

Goal.Initialize = function (arg0, arg1, arg2)
    _COMMON_InitEnemyAct(arg0, arg1, arg2)
    arg1:SetStringIndexedNumber("HIR_DAMAGE_AVOID_FATE", 0)
    arg1:SetTimer(0, 0)
end

Goal.Activate = function (arg0, actor, arg2)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f32_local0 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local f32_local1 = actor:GetTeamOrder(ORDER_TYPE_Role)
    if actor:GetNumber(0) == 0 and random <= 100 and distance >= 3 and actor:IsFinishTimer(0) == true then
        BlueMan_Deep_Dance(arg0, actor, arg2)
        actor:SetNumber(0, 1)
    elseif f32_local0 == 1 and f32_local1 == ROLE_TYPE_Torimaki then
        BlueMan_Deep_KeepDist(arg0, actor, arg2)
    elseif f32_local0 == 1 and f32_local1 == ROLE_TYPE_Kankyaku then
        Kankyaku_Act(actor, arg2, 0)
    elseif distance >= 4 and actor:GetRandam_Int(1, 100) <= 65 then
        BlueMan_Deep_KeepDist(arg0, actor, arg2)
    else
        _COMMON_SetEnemyActRate(arg0, actor, arg2, 1)
        local f32_local2 = _COMMON_SelectEnemyAct(arg0, actor, arg2, false)
        local f32_local3 = nil
        if f32_local2 ~= nil then
            f32_local3 = f32_local2(arg0, actor, arg2, nil)
        else
            f32_local3 = 100
        end
        arg0:AfterAction(actor, arg2, f32_local3)
    end
end

function BlueMan_Deep_ATT3002(_, arg1, goals)
    local f33_local0 = 9
    local f33_local1 = 11
    local f33_local2 = 0
    Approach_Act(arg1, goals, f33_local0, f33_local1, f33_local2)
    local f33_local3 = 3002
    local f33_local4 = 0
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f33_local4, f33_local3)
    return 100
end

function BlueMan_Deep_Dance(_, _, goals)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3006, TARGET_NONE, DIST_None, 0, -1)
    return 100
end

function BlueMan_Deep_KeepDist(_, arg1, goals)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 3, TARGET_ENE_0, 5, TARGET_ENE_0, true, -1)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, DIST_None, -1, -1)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 3, TARGET_ENE_0, 5, TARGET_ENE_0, true, -1)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, arg1:GetRandam_Int(0, 1), arg1:GetRandam_Int(15, 30), true, true - 1)
    return 100
end

function BlueMan_Deep_Runaway(_, _, goals)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3006, TARGET_ENE_0, DIST_None, 0, -1)
    return 100
end

Goal.ActBase01 = 2003000

Goal.Act01 = function (_, _, goals, _)
    local f37_local0 = 3000
    local f37_local1 = 3001
    local f37_local2 = 65
    local f37_local3 = 0 + 1.5
    local f37_local4 = 0
    local f37_local5 = 0
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f37_local0, f37_local3, f37_local4, f37_local5)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f37_local2, f37_local0, f37_local1)
    return 100
end

Goal.ActBase02 = 2003002

Goal.Act02 = function (_, _, goals, _)
    local f38_local0 = 3002
    local f38_local1 = 0
    local f38_local2 = 0 + 1.5
    local f38_local3 = 0
    local f38_local4 = 0
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f38_local0, f38_local2, f38_local3, f38_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f38_local1, f38_local0)
    return 100
end

Goal.ActBase03 = 2003003

Goal.Act03 = function (_, _, goals, _)
    local f39_local0 = 3003
    local f39_local1 = 0
    local f39_local2 = 0 + 1.5
    local f39_local3 = 0
    local f39_local4 = 0
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f39_local0, f39_local2, f39_local3, f39_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f39_local1, f39_local0)
    return 100
end

Goal.ActBase04 = 2003004

Goal.Act04 = function (_, _, goals, _)
    local f40_local0 = 3004
    local f40_local1 = 0
    local f40_local2 = 0 + 1.5
    local f40_local3 = 0
    local f40_local4 = 0
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f40_local0, f40_local2, f40_local3, f40_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f40_local1, f40_local0)
    return 100
end

Goal.AfterAction = function (_, arg1, arg2, arg3)
    if arg3 ~= nil and arg1:GetRandam_Float(0, 100) <= arg3 then
        GetWellSpace_Act_IncludeSidestep(arg1, arg2, 0, 30, 45, 25, 0, 0, 0)
    end
end

Goal.Interrupt_Damaged = function (_, actor, goals)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    local distance = actor:GetDist(TARGET_ENE_0)
    if not (distance > 2.5 or random > 20 + actor:GetStringIndexedNumber("HIR_DAMAGE_AVOID_FATE")) or distance <= 5 and random <= 0 + actor:GetStringIndexedNumber("HIR_DAMAGE_AVOID_FATE") then
        goals:ClearSubGoal()
        local f42_local0 = 0
        local f42_local1 = 0
        local f42_local2 = 0
        local f42_local3 = 0
        local f42_local4 = 0
        local f42_local5 = 65
        local f42_local6 = 35
        GetWellSpace_Act_IncludeSidestep(actor, goals, f42_local0, f42_local1, f42_local2, f42_local3, f42_local4, f42_local5, f42_local6)
        return true
    else
        actor:SetStringIndexedNumber("HIR_DAMAGE_AVOID", actor:GetStringIndexedNumber("HIR_DAMAGE_AVOID") + 15)
        return false
    end
end

RegisterTableGoal(GOAL_BlueMan_Erection, "GOAL_BlueMan_Erection")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_BlueMan_Erection, true)
Goal.Interrupt_FindAttack = Interrupt_FindAttack_Default
Goal.Update = Update_FinishOnNoSubGoal

Goal.Activate = function (arg0, arg1, arg2)
    _COMMON_InitEnemyAct(arg0, arg1, arg2)
    arg0.GuardMoveOdds = 0
    arg0.WaitOdds = 0
    arg0.GuardWaitOdds = 0
    arg0.SideWayOdds = 10
    arg0.LeaveOdds = 10
    arg0.SideStepOdds = 0
    arg0.BackStepOdds = 0
    arg0.KeepDistOdds = 0
    arg0.NoneOdds = 10
    arg0.MinDist = 2.3
    arg0.MaxDist = 5.6
    _COMMON_SetEnemyActRate(arg0, arg1, arg2, 1)
    local f43_local0 = _COMMON_SelectEnemyAct(arg0, arg1, arg2, false)
    local f43_local1 = 100
    if f43_local0 ~= nil then
        f43_local1 = f43_local0(arg0, arg1, arg2, nil)
    end
    arg0:AfterAction(arg1, arg2, f43_local1)
end

Goal.ActBase01 = 3003000

Goal.Act01 = function (_, _, goals, _)
    local f44_local0 = 3000
    local f44_local1 = 3001
    local f44_local2 = 80
    local f44_local3 = 0 + 1.5
    local f44_local4 = 0
    local f44_local5 = 0
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f44_local0, f44_local3, f44_local4, f44_local5)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f44_local2, f44_local0, f44_local1)
    return 100
end

Goal.ActBase02 = 3003002

Goal.Act02 = function (_, _, goals, _)
    local f45_local0 = 3002
    local f45_local1 = 0
    local f45_local2 = 0 + 1.5
    local f45_local3 = 0
    local f45_local4 = 0
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f45_local0, f45_local2, f45_local3, f45_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f45_local1, f45_local0)
    return 100
end

Goal.AfterAction = function (_, arg1, arg2, arg3)
    if arg3 ~= nil and arg1:GetRandam_Float(0, 100) <= arg3 then
        GetWellSpace_Act_IncludeSidestep(arg1, arg2, 0, 50, 10, 10, 0, 20, 10)
    end
end

RegisterTableGoal(GOAL_BlueMan_PlayingDead, "GOAL_BlueMan_PlayingDead")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_BlueMan_PlayingDead, true)
Goal.Update = Update_FinishOnNoSubGoal

Goal.Activate = function (arg0, arg1, arg2)
    _COMMON_InitEnemyAct(arg0, arg1, arg2)
    arg0.GuardMoveOdds = 0
    arg0.WaitOdds = 1
    arg0.GuardWaitOdds = 0
    arg0.SideWayOdds = 0
    arg0.LeaveOdds = 0
    arg0.SideStepOdds = 0
    arg0.BackStepOdds = 0
    arg0.KeepDistOdds = 0
    arg0.NoneOdds = 1
    arg0.MinDist = 2.3
    arg0.MaxDist = 5.6
    _COMMON_SetEnemyActRate(arg0, arg1, arg2, 1)
    local f47_local0 = _COMMON_SelectEnemyAct(arg0, arg1, arg2, false)
    local f47_local1 = 100
    if f47_local0 ~= nil then
        f47_local1 = f47_local0(arg0, arg1, arg2, nil)
    end
    arg0:AfterAction(arg1, arg2, f47_local1)
end

Goal.ActBase01 = 4003000

Goal.Act01 = function (_, _, goals, _)
    local f48_local0 = 3000
    local f48_local1 = 80
    local f48_local2 = 5
    local f48_local3 = 0
    local f48_local4 = 0
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f48_local0, f48_local2, f48_local3, f48_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f48_local1, f48_local0)
    return 100
end

Goal.ActBase02 = 4003002

Goal.Act02 = function (_, _, goals, _)
    local f49_local0 = 3002
    local f49_local1 = 90
    local f49_local2 = 5
    local f49_local3 = 0
    local f49_local4 = 0
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f49_local0, f49_local2, f49_local3, f49_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f49_local1, f49_local0)
    return 100
end

Goal.ActBase03 = 4003003

Goal.Act03 = function (_, _, goals, _)
    local f50_local0 = 3003
    local f50_local1 = 90
    local f50_local2 = 5
    local f50_local3 = 0
    local f50_local4 = 0
    goals:AddSubGoal(GOAL_EnemyBeforeAttack, 5, TARGET_ENE_0, TARGET_SELF, f50_local0, f50_local2, f50_local3, f50_local4)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, -1, TARGET_ENE_0, f50_local1, f50_local0)
    return 100
end

Goal.AfterAction = function (arg0, arg1, goals, arg3)
    if arg3 ~= nil and arg1:GetRandam_Float(0, 100) <= arg3 then
        goals:AddSubGoal(GOAL_EnemyAfterAction, arg1:GetRandam_Float(2, 6), TARGET_ENE_0, TARGET_ENE_0, arg0.GuardMoveOdds, arg0.WaitOdds, arg0.GuardWaitOdds, arg0.SideWayOdds, arg0.LeaveOdds, arg0.SideStepOdds, arg0.BackStepOdds, arg0.KeepDistOdds, arg0.NoneOdds, arg0.MinDist, arg0.MaxDist)
    end
end
