RegisterTableGoal(GOAL_HinminMoujaGenan_Usu_Battle, "GOAL_HinminMoujaGenan_Usu_Battle")

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 5)
    actor:SetStringIndexedNumber("Dist_BackStep", 5)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkattr_doAdmirer)
    local f2_local1 = actor:GetNpcThinkParamID()
    if actor:HasSpecialEffectId(TARGET_SELF, 12230) then
        probabilities[4] = 30
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 120) and distance < 2.5 then
        probabilities[3] = 80
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 120) and distance < 2.5 then
        probabilities[2] = 80
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 240) then
        probabilities[20] = 100
    elseif f2_local1 == 126001 then
        if distance >= 7 then
            probabilities[1] = 60
            probabilities[5] = 25
            probabilities[6] = 15
        elseif distance >= 2 then
            probabilities[1] = 60
            probabilities[5] = 20
            probabilities[6] = 25
        else
            probabilities[1] = 55
            probabilities[5] = 10
            probabilities[6] = 35
        end
    elseif actor:GetHpRate(TARGET_SELF) <= 0.5 then
        probabilities[4] = 100
    elseif distance >= 7 then
        probabilities[1] = 60
        probabilities[5] = 25
        probabilities[6] = 15
    elseif distance >= 2 then
        probabilities[1] = 60
        probabilities[5] = 20
        probabilities[6] = 20
    else
        probabilities[1] = 55
        probabilities[5] = 10
        probabilities[6] = 35
    end
    acts[1] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Usu_Act01)
    acts[2] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Usu_Act02)
    acts[3] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Usu_Act03)
    acts[4] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Usu_Act04)
    acts[5] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Usu_Act05)
    acts[6] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Usu_Act06)
    acts[7] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Usu_Act07)
    acts[20] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Usu_Act20)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, HinminMoujaGenan_Usu_ActAfter_AdjustSpace), f2_local0)
end

function HinminMoujaGenan_Usu_Act01(actor, goals, _)
    local f3_local0 = 1.8 - actor:GetMapHitRadius(TARGET_SELF) + 1.5
    local f3_local1 = 1.8 - actor:GetMapHitRadius(TARGET_SELF) + 998
    local f3_local2 = 1.8 - actor:GetMapHitRadius(TARGET_SELF) + 999
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 3
    local f3_local6 = 8
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action0 = 3000
    local action1 = 3003
    local success_distance = 2.9 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f3_local7 = ATT_SUCCESSDIST
    local turn_time_before = -1
    local front_decision_angle = 45
    local random = actor:GetRandam_Int(1, 100)
    if random <= 10 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, TARGET_ENE_0, f3_local7, turn_time_before, front_decision_angle, 0, 0)
    elseif random <= 25 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f3_local7, 0, 0)
    elseif random <= 45 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f3_local7, 0, 0)
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f3_local7, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f3_local7, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Usu_Act02(actor, goals, _)
    local action0 = 3007
    local action1 = 3003
    local success_distance = 2.9 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f4_local0 = ATT_SUCCESSDIST
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 10 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, TARGET_ENE_0, f4_local0, turn_time_before, front_decision_angle, 0, 0)
    elseif random <= 25 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f4_local0, 0, 0)
    elseif random <= 45 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f4_local0, 0, 0)
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f4_local0, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f4_local0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Usu_Act03(actor, goals, _)
    local action0 = 3008
    local action1 = 3003
    local success_distance = 2.9 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f5_local0 = ATT_SUCCESSDIST
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 10 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, TARGET_ENE_0, f5_local0, turn_time_before, front_decision_angle, 0, 0)
    elseif random <= 25 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f5_local0, 0, 0)
    elseif random <= 45 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f5_local0, 0, 0)
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f5_local0, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f5_local0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Usu_Act04(arg0, goals, _)
    local f6_local0 = 14.8 - arg0:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 14.8 - arg0:GetMapHitRadius(TARGET_SELF) + 998
    local f6_local2 = 14.8 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f6_local3 = 0
    local f6_local4 = 0
    local f6_local5 = 3
    local f6_local6 = 4
    Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local f6_local7 = 3010
    local f6_local8 = ATT_SUCCESSDIST
    local f6_local9 = -1
    local f6_local10 = 60
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f6_local7, TARGET_ENE_0, f6_local8, f6_local9, f6_local10, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Usu_Act05(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Float(3, 6.5)
    if random + 2 <= distance then
        local f7_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 8, TARGET_ENE_0, random, TARGET_SELF, false, 9920)
        f7_local0:SetLifeEndSuccess(true)
    elseif random <= distance then
        local f7_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 8, TARGET_ENE_0, random, TARGET_SELF, true, 9920)
        f7_local0:SetLifeEndSuccess(true)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3001, TARGET_ENE_0, 999, -1, 90, 0, 0)
    end
    goals:AddSubGoal(GOAL_HinminMoujaGenan_Usu_SelectAttack, 10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Usu_Act06(arg0, goals, _)
    local f8_local0 = 2.9 - arg0:GetMapHitRadius(TARGET_SELF)
    local f8_local1 = 2.9 - arg0:GetMapHitRadius(TARGET_SELF) + 998
    local f8_local2 = 2.9 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 3
    local f8_local6 = 6
    Approach_Act_Flex(arg0, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local f8_local7 = 3018
    local f8_local8 = ATT_SUCCESSDIST
    local f8_local9 = -1
    local f8_local10 = 60
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local7, TARGET_ENE_0, f8_local8, f8_local9, f8_local10, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Usu_Act07(actor, goals, _)
    local random = actor:GetRandam_Float(3, 6)
    if random + 1 <= actor:GetDist(TARGET_ENE_0) then
        local f9_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 8, TARGET_ENE_0, random, TARGET_SELF, false, 9920)
        f9_local0:SetLifeEndSuccess(true)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3001, TARGET_ENE_0, 999, -1, 90, 0, 0)
    end
    goals:AddSubGoal(GOAL_HinminMoujaGenan_Usu_SelectAttack, 10)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Usu_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 45, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Usu_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:GetSpecialEffectActivateInterruptType(0) == 5025 and random <= 50 then
        goals:ClearSubGoal()
        HinminMoujaGenan_Usu_Act07(actor, goals, paramTbl)
        return true
    else
        return false
    end
end

RegisterTableGoal(GOAL_HinminMoujaGenan_Usu_SelectAttack, "HinminMoujaGenan_Usu_kamaeAttack")
REGISTER_GOAL_NO_SUB_GOAL(HinminMoujaGenan_Usu_SelectAttack, true)

Goal.Activate = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f15_local0 = actor:GetNpcThinkParamID()
    if actor:GetHpRate(TARGET_SELF) <= 0.5 and not f15_local0 == 126001 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3016, TARGET_ENE_0, ATT_SUCCESSDIST, -1, 45, 0, 0)
    elseif distance <= 5 then
        local action0 = 3014
        local action1 = 3002
        local f15_local1 = 3017
        local success_distance0 = 2.9 - actor:GetMapHitRadius(TARGET_SELF) + 2
        local success_distance1 = 4.7 - actor:GetMapHitRadius(TARGET_SELF) + 2
        local f15_local2 = ATT_SUCCESSDIST
        local turn_time_before = 0
        local front_decision_angle = 0
        local random = actor:GetRandam_Int(1, 100)
        if random <= 0 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, TARGET_ENE_0, f15_local2, turn_time_before, front_decision_angle, 0, 0)
        elseif random <= 25 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        elseif random <= 60 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        elseif random <= 100 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        end
    elseif distance <= 10 then
        local action0 = 3004
        local action1 = 3002
        local f15_local1 = 3017
        local success_distance0 = 2.9 - actor:GetMapHitRadius(TARGET_SELF) + 2
        local success_distance1 = 4.7 - actor:GetMapHitRadius(TARGET_SELF) + 2
        local f15_local2 = ATT_SUCCESSDIST
        local turn_time_before = 0
        local front_decision_angle = 0
        local random = actor:GetRandam_Int(1, 100)
        if random <= 0 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, TARGET_ENE_0, f15_local2, turn_time_before, front_decision_angle, 0, 0)
        elseif random <= 30 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        elseif random <= 70 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        elseif random <= 100 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        end
    else
        local action0 = 3004
        local action1 = 3002
        local f15_local1 = 3017
        local success_distance0 = 2.9 - actor:GetMapHitRadius(TARGET_SELF) + 2
        local success_distance1 = 4.7 - actor:GetMapHitRadius(TARGET_SELF) + 2
        local f15_local2 = ATT_SUCCESSDIST
        local turn_time_before = 0
        local front_decision_angle = 0
        local random = actor:GetRandam_Int(1, 100)
        if random <= 0 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, TARGET_ENE_0, f15_local2, turn_time_before, front_decision_angle, 0, 0)
        elseif random <= 30 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        elseif random <= 70 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        elseif random <= 100 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local1, TARGET_ENE_0, f15_local2, 0, 0)
        end
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
