RegisterTableGoal(GOAL_610000_PowerKnight_MagicAxe_Battle, "GOAL_610000_PowerKnight_MagicAxe")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_610000_PowerKnight_MagicAxe_Battle, true)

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
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local f2_local1 = actor:GetDistYSigned(TARGET_ENE_0)
    local distance1 = actor:GetDist(TARGET_EVENT)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkattr_doAdmirer)
    actor:GetEventRequest()
    actor:GetHpRate(TARGET_SELF)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    if distance0 >= 20 then
        if actor:HasSpecialEffectId(TARGET_ENE_0, 4680) then
            probabilities[9] = 1000
        else
            probabilities[29] = 1000
        end
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 220) then
        if distance0 <= 2 then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
                probabilities[4] = 600
                probabilities[20] = 400
            else
                probabilities[5] = 600
                probabilities[20] = 400
            end
        else
            probabilities[20] = 900
            probabilities[21] = 100
        end
    elseif distance0 > 7 then
        probabilities[1] = 200
        probabilities[2] = 0
        probabilities[3] = 300
        probabilities[6] = 300
        probabilities[7] = 200
        probabilities[8] = 0
    elseif distance0 > 5 then
        probabilities[1] = 300
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[6] = 300
        probabilities[7] = 300
        probabilities[8] = 100
    elseif distance0 > 2.5 then
        probabilities[1] = 300
        probabilities[2] = 300
        probabilities[3] = 0
        probabilities[6] = 0
        probabilities[7] = 300
        probabilities[8] = 100
    else
        probabilities[1] = 400
        probabilities[2] = 400
        probabilities[3] = 0
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 200
    end
    if actor:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_TARGET_DOWN) then
        probabilities[6] = probabilities[6] + 500
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 9, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3004, 9, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3008, 15, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3012, 9, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3014, 9, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3021, 11, probabilities[6], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3018, 11, probabilities[6], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3019, 11, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3025, 15, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3026, 15, probabilities[8], 0)
    if actor:HasSpecialEffectId(TARGET_SELF, 5028) then
        probabilities[7] = probabilities[7] + 300
        probabilities[8] = probabilities[8] + 300
    end
    if f2_local1 >= 10 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[10] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        if distance1 <= 50 and actor:HasSpecialEffectId(TARGET_EVENT, 4680) then
            probabilities[11] = 1000
        end
    end
    acts[1] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act06)
    acts[7] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act07)
    acts[8] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act08)
    acts[9] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act09)
    acts[10] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act10)
    acts[11] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act11)
    acts[19] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act19)
    acts[20] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act20)
    acts[21] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act21)
    acts[22] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act22)
    acts[23] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act23)
    acts[29] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_Act29)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_MagicAxe_ActAfter_AdjustSpace), f2_local0)
end

function GOAL_610000_PowerKnight_MagicAxe_Act01(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local f3_local0 = 4.88
    local f3_local1 = 4.88 + 6
    local f3_local2 = 4.88 + 12
    local f3_local3 = 40
    local f3_local4 = 0
    local f3_local5 = 3
    local f3_local6 = 6
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local success_distance0 = 4.26
    local success_distance1 = 6.64
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if actor:GetDist(TARGET_ENE_0) >= 1.5 and random <= 30 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, success_distance1, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, success_distance1, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act02(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local f4_local0 = 3.2
    local f4_local1 = 3.2 + 6
    local f4_local2 = 3.2 + 12
    local f4_local3 = 40
    local f4_local4 = 0
    local f4_local5 = 3
    local f4_local6 = 6
    actor:GetDist(TARGET_ENE_0)
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local success_distance0 = 5
    local success_distance1 = 4.61
    local f4_local7 = 5
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 0 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, f4_local7, 0, 0)
    elseif random <= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3005, TARGET_ENE_0, f4_local7, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3005, TARGET_ENE_0, success_distance1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, f4_local7, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act03(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local f5_local0 = 7.75
    local f5_local1 = 7.75 + 6
    local f5_local2 = 7.75 + 12
    local f5_local3 = 40
    local f5_local4 = 0
    local f5_local5 = 3
    local f5_local6 = 6
    actor:GetDist(TARGET_ENE_0)
    Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local success_distance = 4.26 + 1.5
    local f5_local7 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    if actor:GetRandam_Int(1, 100) <= 30 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3008, TARGET_ENE_0, f5_local7, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3008, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, f5_local7, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act04(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local action = 3012
    local f6_local0 = 3013
    local success_distance = 3.92 + 1.5
    local f6_local1 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f6_local0, TARGET_ENE_0, f6_local1, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act05(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local action = 3014
    local f7_local0 = 3015
    local success_distance = 3.97 + 1.5
    local f7_local1 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local0, TARGET_ENE_0, f7_local1, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act06(actor, goals, _)
    local f8_local0 = 3021
    local f8_local1 = 999
    local f8_local2 = 0
    local f8_local3 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local0, TARGET_ENE_0, f8_local1, f8_local2, f8_local3, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act07(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local f9_local0 = 5.81
    local f9_local1 = 5.81 + 6
    local f9_local2 = 5.81 + 12
    local f9_local3 = 40
    local f9_local4 = 0
    local f9_local5 = 4
    local f9_local6 = 6
    actor:GetDist(TARGET_ENE_0)
    Approach_Act_Flex(actor, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local success_distance = 5
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act08(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local f10_local0 = 4.17
    local f10_local1 = 4.17 + 6
    local f10_local2 = 4.17 + 12
    local f10_local3 = 40
    local f10_local4 = 0
    local f10_local5 = 3
    local f10_local6 = 6
    actor:GetDist(TARGET_ENE_0)
    Approach_Act_Flex(actor, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    local success_distance = 4.26
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3026, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act09(actor, goals, _)
    local f11_local0 = 3022
    local f11_local1 = 999
    local f11_local2 = 0
    local f11_local3 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f11_local0, TARGET_ENE_0, f11_local1, f11_local2, f11_local3, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act10(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 5, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act11(actor, goals, _)
    local f13_local0 = 3022
    local f13_local1 = 999
    local f13_local2 = 0
    local f13_local3 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f13_local0, TARGET_EVENT, f13_local1, f13_local2, f13_local3, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act19(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local action = 3000
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 60)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act21(arg0, goals, _)
    if arg0:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        local f16_local0 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 0, 60, true, true, 0)
        f16_local0:SetTargetRange(1, 3, 999)
    else
        local f16_local0 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 1, 60, true, true, 0)
        f16_local0:SetTargetRange(1, 3, 999)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act22(_, goals, _)
    local f17_local0 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.5, TARGET_ENE_0, 4.5, TARGET_ENE_0, true, -1)
    f17_local0:SetTargetRange(1, 3, 999)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act23(actor, goals, _)
    local random = actor:GetRandam_Int(2, 5)
    local f18_local0 = goals:AddSubGoal(GOAL_COMMON_Wait, random, TARGET_ENE_0, 0, 0, 0)
    f18_local0:SetTargetRange(1, 10, 999)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_MagicAxe_Act29(_, goals, _)
    local f19_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_INITIAL, 0, TARGET_SELF, true, -1)
    f19_local0:SetTargetRange(1, 10, 999)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f22_local0 = actor:GetDistYSigned(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    if actor:GetSpecialEffectActivateInterruptType(0) == 5030 and f22_local0 < 10 then
        goals:ClearSubGoal()
        actor:Replaning()
    end
    if actor:GetSpecialEffectActivateInterruptType(0) == 5025 then
        local f22_local1 = nil
        if distance >= 6 then
            f22_local1 = 3009
        elseif distance >= 4 then
            if random0 <= 25 then
                f22_local1 = 3002
            elseif random0 <= 50 then
                f22_local1 = 3026
            else
                f22_local1 = 3009
            end
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
            if random0 <= 50 then
                f22_local1 = 3002
            else
                f22_local1 = 3026
            end
        else
            return false
        end
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f22_local1, TARGET_ENE_0, 999, 0, 0)
        return true
    elseif actor:GetSpecialEffectActivateInterruptType(0) == 5026 and distance <= 5.5 and not actor:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_TARGET_DOWN) then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3005, TARGET_ENE_0, 999, 0, 0)
        return true
    elseif actor:GetSpecialEffectActivateInterruptType(0) == 5027 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) and distance >= 3 and actor:GetAttackPassedTime(3021) >= 13 and random1 <= 70 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, 999, 0, 0, 0, 0)
        return true
    elseif actor:IsInterupt(INTERUPT_TargetOutOfRange) and actor:IsTargetOutOfRangeInterruptSlot(1) then
        goals:ClearSubGoal()
        actor:Replaning()
        return true
    elseif actor:IsInterupt(INTERUPT_Damaged) and distance >= 6 then
        goals:ClearSubGoal()
        if f22_local0 >= 10 then
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, 999, 0, 0, 0, 0)
        else
            GOAL_610000_PowerKnight_MagicAxe_Act10(actor, goals, paramTbl)
        end
        return true
    else
        return false
    end
end

function GOAL_610000_PowerKnight_MagicAxe_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_610000_PowerKnight_MagicAxe_AfterAttackAct, 10)
end

RegisterTableGoal(GOAL_610000_PowerKnight_MagicAxe_AfterAttackAct, "GOAL_610000_PowerKnight_MagicAxe_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_610000_PowerKnight_MagicAxe_AfterAttackAct, true)

Goal.Activate = function (_, actor, arg2)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if distance >= 20 then
        GOAL_610000_PowerKnight_MagicAxe_Act23(actor, arg2, paramTbl)
    elseif distance >= 3 then
        if random <= 33 then
            GOAL_610000_PowerKnight_MagicAxe_Act21(actor, arg2, paramTbl)
        end
    elseif random <= 33 then
        GOAL_610000_PowerKnight_MagicAxe_Act22(actor, arg2, paramTbl)
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
