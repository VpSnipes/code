RegisterTableGoal(GOAL_610000_PowerKnight_BigHammer_Battle, "GOAL_610000_PowerKnight_BigHammer")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_610000_PowerKnight_BigHammer_Battle, true)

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
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkattr_doAdmirer)
    actor:GetEventRequest()
    actor:GetHpRate(TARGET_SELF)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 230) then
        if distance <= 3 then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
                probabilities[4] = 800
                probabilities[20] = 200
            else
                probabilities[5] = 800
                probabilities[20] = 200
            end
        else
            probabilities[20] = 900
            probabilities[21] = 100
        end
    elseif distance >= 8 then
        probabilities[1] = 400
        probabilities[2] = 200
        probabilities[3] = 0
        probabilities[6] = 300
        probabilities[7] = 100
        probabilities[21] = 0
        probabilities[22] = 0
    elseif distance >= 4.5 then
        probabilities[1] = 250
        probabilities[2] = 200
        probabilities[3] = 0
        probabilities[6] = 250
        probabilities[7] = 100
        probabilities[21] = 200
        probabilities[22] = 0
    elseif distance > 2.5 then
        probabilities[1] = 300
        probabilities[2] = 300
        probabilities[3] = 0
        probabilities[6] = 300
        probabilities[7] = 100
        probabilities[21] = 0
        probabilities[22] = 0
    else
        probabilities[1] = 350
        probabilities[2] = 0
        probabilities[3] = 350
        probabilities[6] = 200
        probabilities[7] = 100
        probabilities[21] = 0
        probabilities[22] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5028) then
        probabilities[2] = probabilities[2] + 300
        probabilities[6] = probabilities[6] + 200
        probabilities[7] = probabilities[7] + 200
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 12, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3004, 12, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3009, 15, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3012, 12, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3014, 12, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3200, 12, probabilities[6], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3201, 12, probabilities[6], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3204, 12, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3024, 20, probabilities[7], 0)
    acts[1] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_Act06)
    acts[7] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_Act07)
    acts[19] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_Act19)
    acts[20] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_Act20)
    acts[21] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_Act21)
    acts[22] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_Act22)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_BigHammer_ActAfter_AdjustSpace), f2_local0)
end

function GOAL_610000_PowerKnight_BigHammer_Act01(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local f3_local0 = 3.44
    local f3_local1 = 3.44 + 6
    local f3_local2 = 3.44 + 12
    local f3_local3 = 40
    local f3_local4 = 0
    local f3_local5 = 4
    local f3_local6 = 6
    actor:GetDist(TARGET_ENE_0)
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action = 3000
    local f3_local7 = 3001
    local f3_local8 = 3002
    local success_distance = 4.42 + 1.5
    local f3_local9 = 3.63 + 1.5
    local turn_time_before = 0
    local front_decision_angle = 0
    if actor:GetRandam_Int(1, 100) <= 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local7, TARGET_ENE_0, f3_local9, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local8, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigHammer_Act02(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local f4_local0 = 4.59
    local f4_local1 = 4.59 + 6
    local f4_local2 = 4.59 + 12
    local f4_local3 = 40
    local f4_local4 = 0
    local f4_local5 = 3
    local f4_local6 = 6
    actor:GetDist(TARGET_ENE_0)
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local action = 3004
    local f4_local7 = 3005
    local success_distance = 4.84 + 1.5
    local f4_local8 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    if actor:GetRandam_Int(1, 100) <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local7, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f4_local8, turn_time_before, front_decision_angle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigHammer_Act03(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local f5_local0 = 3009
    local f5_local1 = 999
    local f5_local2 = 0
    local f5_local3 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f5_local0, TARGET_ENE_0, f5_local1, f5_local2, f5_local3, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigHammer_Act04(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local f6_local0 = 3012
    local f6_local1 = 999
    local f6_local2 = 0
    local f6_local3 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f6_local0, TARGET_ENE_0, f6_local1, f6_local2, f6_local3, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigHammer_Act05(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local action = 3014
    local f7_local0 = 3015
    local success_distance = 3.78 + 1.5
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigHammer_Act06(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local f8_local0 = 5.77
    local f8_local1 = 5.77 + 6
    local f8_local2 = 5.77 + 12
    local f8_local3 = 40
    local f8_local4 = 0
    local f8_local5 = 3
    local f8_local6 = 6
    actor:GetDist(TARGET_ENE_0)
    Approach_Act_Flex(actor, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local f8_local7 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget_AlwaysGuard, 2, TARGET_ENE_0, 999, TARGET_SELF, false, 9920)
    f8_local7:SetLifeEndSuccess(true)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigHammer_Act07(actor, goals, _)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local f9_local0 = 5.77
    local f9_local1 = 5.77 + 6
    local f9_local2 = 5.77 + 12
    local f9_local3 = 40
    local f9_local4 = 0
    local f9_local5 = 4
    local f9_local6 = 6
    actor:GetDist(TARGET_ENE_0)
    Approach_Act_Flex(actor, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local action = 3024
    local f9_local7 = 3005
    local success_distance = 4.84 + 1.5
    local f9_local8 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    if actor:GetRandam_Int(1, 100) <= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f9_local7, TARGET_ENE_0, 999, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f9_local8, turn_time_before, front_decision_angle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigHammer_Act19(actor, goals, _)
    local action = 3002
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigHammer_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 60)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigHammer_Act21(arg0, goals, _)
    if arg0:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 0, 60, true, true, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.2, TARGET_ENE_0, 1, 60, true, true, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_BigHammer_Act22(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.5, TARGET_ENE_0, 4.5, TARGET_ENE_0, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    if actor:GetSpecialEffectActivateInterruptType(0) == 5025 and distance0 <= 10 then
        local distance1 = 0
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
            distance1 = distance1 + 50
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) then
            distance1 = distance1 + 30
        else
            distance1 = distance1 + 10
        end
        if distance0 >= 5 then
            distance1 = distance1 + 50
        elseif distance0 >= 3 then
            distance1 = distance1 + 30
        else
            distance1 = distance1 + 10
        end
        if random0 <= distance1 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, 999, 0, 0)
            return true
        end
    end
    if actor:GetSpecialEffectActivateInterruptType(0) == 5026 then
        local distance1 = actor:GetDist(TARGET_ENE_0)
        local random1 = actor:GetRandam_Int(1, 100)
        local success_distance = 2.6 + 2
        local f16_local0 = 999
        local f16_local1 = 0
        local f16_local2 = 0
        actor:SetTimer(1, 8)
        goals:ClearSubGoal()
        if distance1 >= 5 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3200, TARGET_ENE_0, success_distance, 0, 0, 0, 0)
        elseif distance1 >= 3 then
            if not SpaceCheck(actor, goals, 0, 13) then
            end
            if random1 <= 40 then
                goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3201, TARGET_ENE_0, success_distance, 0, 0, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3204, TARGET_ENE_0, f16_local0, f16_local1, f16_local2, 0, 0)
            end
        else
            if not SpaceCheck(actor, goals, 0, 13) then
            end
            if random1 <= 70 then
                goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3201, TARGET_ENE_0, success_distance, 0, 0, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3204, TARGET_ENE_0, f16_local0, f16_local1, f16_local2, 0, 0)
            end
        end
        return true
    else
        return false
    end
end

function GOAL_610000_PowerKnight_BigHammer_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_610000_PowerKnight_BigHammer_AfterAttackAct, 10)
end

RegisterTableGoal(GOAL_610000_PowerKnight_BigHammer_AfterAttackAct, "GOAL_610000_PowerKnight_BigHammer_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_610000_PowerKnight_BigHammer_AfterAttackAct, true)

Goal.Activate = function (_, actor, arg2)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if distance <= 5 and random <= 20 then
    elseif distance <= 8 and random <= 20 then
        GOAL_610000_PowerKnight_BigHammer_Act21(actor, arg2, paramTbl)
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
