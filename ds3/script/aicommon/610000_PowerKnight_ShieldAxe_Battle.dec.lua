RegisterTableGoal(GOAL_610000_PowerKnight_ShieldAxe_Battle, "GOAL_610000_PowerKnight_ShieldAxe")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_610000_PowerKnight_ShieldAxe_Battle, true)

Goal.Initialize = function (_, arg1, _, _)
    if not arg1:HasSpecialEffectId(TARGET_SELF, 13066) then
        arg1:SetTimer(1, 10)
    end
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 5)
    actor:SetStringIndexedNumber("Dist_BackStep", 5)
    actor:SetStringIndexedNumber("AddDistRun", 1)
    actor:SetStringIndexedNumber("AddDistWalk", 0)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkattr_doAdmirer)
    actor:GetEventRequest()
    actor:GetHpRate(TARGET_SELF)
    if actor:HasSpecialEffectId(TARGET_SELF, 5020) and distance >= 10 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, RunLife, TARGET_ENE_0, 8, TARGET_SELF, false, 9910)
    elseif InsideRange(actor, goals, -125, 120, -1, 1.6) and not actor:HasSpecialEffectId(TARGET_SELF, 13060) then
        probabilities[10] = 950
        probabilities[20] = 50
    elseif InsideRange(actor, goals, 125, 120, -1, 1.6) and not actor:HasSpecialEffectId(TARGET_SELF, 13060) then
        probabilities[11] = 950
        probabilities[20] = 50
    elseif not actor:HasSpecialEffectId(TARGET_SELF, 13060) then
        if distance >= 4.5 then
            probabilities[1] = 350
            probabilities[2] = 400
            probabilities[9] = 250
            probabilities[3] = 0
            probabilities[4] = 0
            if not actor:HasSpecialEffectId(TARGET_SELF, 13062) and actor:IsFinishTimer(1) then
                probabilities[5] = 9000
            end
        elseif distance >= 2.5 then
            probabilities[1] = 250
            probabilities[2] = 350
            probabilities[9] = 200
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[21] = 200
            if actor:IsTargetGuard(TARGET_ENE_0) then
                probabilities[3] = 1250
            end
        else
            probabilities[1] = 200
            probabilities[2] = 0
            probabilities[9] = 100
            probabilities[3] = 400
            probabilities[4] = 0
            probabilities[8] = 300
            if actor:IsTargetGuard(TARGET_ENE_0) then
                probabilities[3] = 1400
            end
        end
    elseif distance >= 5.5 then
        probabilities[1] = 5
        probabilities[2] = 15
        probabilities[9] = 5
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[6] = 5
        probabilities[7] = 70
    elseif distance >= 4.5 then
        probabilities[1] = 5
        probabilities[2] = 25
        probabilities[9] = 15
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[6] = 45
        probabilities[7] = 15
    elseif distance >= 2.5 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[9] = 15
        probabilities[3] = 0
        probabilities[4] = 15
        probabilities[8] = 10
        probabilities[6] = 40
        probabilities[7] = 0
        if actor:IsTargetGuard(TARGET_ENE_0) then
            probabilities[3] = 200
        end
    else
        probabilities[1] = 15
        probabilities[2] = 10
        probabilities[9] = 20
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[8] = 10
        probabilities[6] = 45
        probabilities[7] = 0
        if actor:IsTargetGuard(TARGET_ENE_0) then
            probabilities[3] = 200
        end
    end
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    if actor:HasSpecialEffectId(TARGET_SELF, 13060) then
        probabilities[10] = 0
        probabilities[11] = 0
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 6, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3004, 6, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3013, 10, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3006, 6, probabilities[4], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3008, 9, probabilities[4], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3015, 9, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3016, 9, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3014, 9, probabilities[8], 1)
    probabilities[9] = SetCoolTime(actor, goals, 3020, 9, probabilities[9], 1)
    probabilities[10] = SetCoolTime(actor, goals, 3009, 9, probabilities[10], 1)
    probabilities[11] = SetCoolTime(actor, goals, 3010, 9, probabilities[11], 1)
    probabilities[10] = SetCoolTime(actor, goals, 3019, 6, probabilities[10], 1)
    probabilities[11] = SetCoolTime(actor, goals, 3019, 6, probabilities[11], 1)
    acts[1] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act06)
    acts[7] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act07)
    acts[8] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act08)
    acts[9] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act09)
    acts[10] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act10)
    acts[11] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act11)
    acts[12] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act12)
    acts[20] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act20)
    acts[21] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act21)
    acts[22] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act22)
    acts[40] = REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_Act40)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, GOAL_610000_PowerKnight_ShieldAxe_ActAfter_AdjustSpace), f2_local0)
end

function GOAL_610000_PowerKnight_ShieldAxe_Act01(actor, goals, _)
    PowerKnight_ShieldAxe_Approach_Act(actor, goals, 5.23)
    local action0 = 3000
    local action1 = 3001
    local action2 = 3005
    local action3 = 3002
    local f3_local0 = 3014
    local f3_local1 = 3008
    local success_distance0 = 2.37 + 1
    local success_distance1 = 2.9 + 1
    local success_distance2 = 3.42 + 1
    local success_distance3 = 2.84 + 1
    local success_distance4 = 3.3 + 1
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if not actor:HasSpecialEffectId(TARGET_SELF, 13060) then
        if random <= 80 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, action1, TARGET_ENE_0, 999, turn_time_before, front_decision_angle, 0, 0)
        elseif random <= 100 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, action3, TARGET_ENE_0, 999, turn_time_before, front_decision_angle, 0, 0)
        elseif random <= 100 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance3, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local0, TARGET_ENE_0, 999, turn_time_before, front_decision_angle, 0, 0)
            actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
            actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action3, TARGET_ENE_0, success_distance4, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local1, TARGET_ENE_0, 999, 0, 0)
        end
    elseif random <= 0 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 25 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action3, TARGET_ENE_0, 999, 0, 0)
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    elseif random <= 45 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance3, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local0, TARGET_ENE_0, 999, 0, 0)
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action3, TARGET_ENE_0, success_distance4, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local1, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act02(actor, goals, _)
    PowerKnight_ShieldAxe_Approach_Act(actor, goals, 4.88)
    local action0 = 3004
    local action1 = 3005
    local f4_local0 = 3006
    local f4_local1 = 3014
    local success_distance0 = 2.9 + 1
    local success_distance1 = 3.3 + 1
    local success_distance2 = 2.84 + 1
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if not actor:HasSpecialEffectId(TARGET_SELF, 13060) then
        if random <= 80 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, action1, TARGET_ENE_0, 999, turn_time_before, front_decision_angle, 0, 0)
        elseif random <= 100 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f4_local1, TARGET_ENE_0, 999, turn_time_before, front_decision_angle, 0, 0)
            actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
            actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f4_local0, TARGET_ENE_0, 999, turn_time_before, front_decision_angle, 0, 0)
        end
    elseif random <= 0 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, 999, 0, 0)
    elseif random <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local1, TARGET_ENE_0, 999, 0, 0)
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local0, TARGET_ENE_0, 999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act03(actor, goals, _)
    actor:SetTimer(0, 3.5)
    PowerKnight_ShieldAxe_Approach_Act(actor, goals, 2.2 - 1)
    local action = 3013
    local f5_local0 = 3014
    local success_distance = 2.84 + 1
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f5_local0, TARGET_ENE_0, 999, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act04(actor, goals, _)
    PowerKnight_ShieldAxe_Approach_Act(actor, goals, 3.3)
    local action = 3008
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act05(actor, goals, _)
    if not actor:IsInsideTargetEx(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 90, 999) then
        goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 90)
    end
    PowerKnight_ShieldAxe_Approach_Act(actor, goals, 6)
    local action = 3019
    local f7_local0 = 3017
    local success_distance = 7 + 1
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act06(actor, goals, _)
    PowerKnight_ShieldAxe_Approach_Act(actor, goals, 3.3)
    local action = 3015
    local success_distance = 2.37
    local turn_time_before = 0
    local front_decision_angle = 0
    if actor:GetRandam_Int(1, 100) <= 75 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act07(actor, goals, _)
    PowerKnight_ShieldAxe_Approach_Act(actor, goals, 6)
    local action = 3016
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act08(actor, goals, _)
    PowerKnight_ShieldAxe_Approach_Act(actor, goals, 2.84)
    local action = 3014
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act09(actor, goals, _)
    PowerKnight_ShieldAxe_Approach_Act(actor, goals, 5.33)
    local action = 3020
    local f11_local0 = 3006
    local success_distance = 3.3 + 1
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f11_local0, TARGET_ENE_0, 999, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act10(actor, goals, _)
    local action = 3009
    local success_distance = 0
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act11(actor, goals, _)
    local action = 3010
    local success_distance = 0
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act12(actor, goals, _)
    local action = 3017
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 90)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act21(arg0, goals, _)
    local f16_local0 = 9910
    if arg0:HasSpecialEffectId(TARGET_SELF, 13060) then
        f16_local0 = -1
    end
    local f16_local1 = 3
    if arg0:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f16_local1, TARGET_ENE_0, 0, 60, true, true, f16_local0)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, f16_local1, TARGET_ENE_0, 1, 60, true, true, f16_local0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act22(arg0, goals, _)
    local action = 9910
    if arg0:HasSpecialEffectId(TARGET_SELF, 13060) then
        action = -1
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, 4.5, TARGET_ENE_0, true, action)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act23(arg0, goals, _)
    local action = 9910
    if arg0:HasSpecialEffectId(TARGET_SELF, 13060) then
        action = -1
    end
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, 4.5, TARGET_SELF, true, action)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_610000_PowerKnight_ShieldAxe_Act40(actor, goals, _)
    PowerKnight_ShieldAxe_Approach_Act(actor, goals, 999)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3017, TARGET_ENE_0, 999, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_AIReboundByOpponentGuard) and distance <= 3 and random <= 60 then
        goals:ClearSubGoal()
        actor:Replaning()
        return true
    elseif actor:IsInterupt(INTERUPT_GuardBreak) then
        goals:ClearSubGoal()
        if not actor:HasSpecialEffectId(TARGET_SELF, 13060) then
            if random <= 60 then
                GOAL_610000_PowerKnight_ShieldAxe_Act04(actor, goals, paramTbl)
            else
                GOAL_610000_PowerKnight_ShieldAxe_Act08(actor, goals, paramTbl)
            end
        elseif actor:GetAttackPassedTime(3017) >= 5 then
            GOAL_610000_PowerKnight_ShieldAxe_Act12(actor, goals, paramTbl)
        else
            GOAL_610000_PowerKnight_ShieldAxe_Act04(actor, goals, paramTbl)
        end
        return true
    elseif actor:IsInterupt(INTERUPT_Damaged) and not actor:HasSpecialEffectId(TARGET_SELF, 13060) then
        goals:ClearSubGoal()
        GOAL_610000_PowerKnight_ShieldAxe_Act21(actor, goals, paramTbl)
        return true
    elseif actor:IsInterupt(INTERUPT_Shoot) and random <= 50 then
        actor:SetTimer(0, 3.5)
    end
    if actor:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if actor:GetSpecialEffectActivateInterruptType(0) == 5025 and actor:IsInsideTargetEx(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 180, 999) and distance > 1 and distance < 7 + 1 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 0, 0)
            goals:AddSubGoal(GOAL_610000_PowerKnight_ShieldAxe_AfterAttackAct, 10)
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5026 and not actor:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_TARGET_DOWN) and distance <= 2.37 + 1.5 and random <= 35 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 3.42 + 1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3002, TARGET_ENE_0, 7 + 1, 0, 0)
            if actor:HasSpecialEffectId(TARGET_SELF, 13060) then
                actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
            end
        end
        if actor:GetSpecialEffectActivateInterruptType(0) == 5027 and not actor:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_TARGET_DOWN) and distance <= 3.3 + 1.5 and random <= 50 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3008, TARGET_ENE_0, 999, 0, 0)
        end
    end
end

function GOAL_610000_PowerKnight_ShieldAxe_ActAfter_AdjustSpace(actor, arg1, arg2)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    local f23_local0 = {}
    if not actor:HasSpecialEffectId(TARGET_SELF, 13060) then
        if distance >= 5.5 then
            f23_local0[1] = 30
            f23_local0[2] = 0
            f23_local0[3] = 0
            f23_local0[4] = 70
        elseif distance >= 3.5 then
            if not not actor:HasSpecialEffectId(TARGET_SELF, 13062) or not actor:IsFinishTimer(1) then
                f23_local0[1] = 15
                f23_local0[2] = 70
                f23_local0[3] = 15
                f23_local0[4] = 0
            else
                f23_local0[1] = 0
                f23_local0[2] = 0
                f23_local0[3] = 100
                f23_local0[4] = 0
            end
        elseif not not actor:HasSpecialEffectId(TARGET_SELF, 13062) or not actor:IsFinishTimer(1) then
            f23_local0[1] = 15
            f23_local0[2] = 70
            f23_local0[3] = 15
            f23_local0[4] = 0
        else
            f23_local0[1] = 0
            f23_local0[2] = 0
            f23_local0[3] = 100
            f23_local0[4] = 0
        end
    elseif distance >= 5 then
        f23_local0[1] = 100
        f23_local0[2] = 0
        f23_local0[3] = 0
        f23_local0[4] = 0
    elseif distance >= 3 then
        f23_local0[1] = 100
        f23_local0[2] = 0
        f23_local0[3] = 0
        f23_local0[4] = 0
    else
        f23_local0[1] = 100
        f23_local0[2] = 0
        f23_local0[3] = 0
        f23_local0[4] = 0
    end
    local f23_local1 = SelectOddsIndex(actor, f23_local0)
    if f23_local1 == 1 then
    elseif f23_local1 == 2 then
        GOAL_610000_PowerKnight_ShieldAxe_Act21(actor, arg1, arg2)
    elseif f23_local1 == 3 then
        GOAL_610000_PowerKnight_ShieldAxe_Act22(actor, arg1, arg2)
    elseif f23_local1 == 4 then
        GOAL_610000_PowerKnight_ShieldAxe_Act23(actor, arg1, arg2)
    end
end

function PowerKnight_ShieldAxe_Approach_Act(actor, arg1, arg2)
    actor:GetDist(TARGET_ENE_0)
    local f24_local0 = 0
    local f24_local1 = arg2 + actor:GetStringIndexedNumber("AddDistRun") + 1
    local f24_local2 = 100
    local f24_local3 = 0
    local f24_local4 = 2
    local f24_local5 = 5.5
    actor:GetRandam_Int(1, 100)
    if not actor:HasSpecialEffectId(TARGET_SELF, 13060) then
        f24_local3 = 100
        if actor:IsFinishTimer(0) then
            f24_local2 = 0
            f24_local0 = 999
            f24_local1 = 999
        end
    end
    Approach_Act_Flex(actor, arg1, arg2, f24_local0, f24_local1, f24_local2, f24_local3, f24_local4, f24_local5)
end
