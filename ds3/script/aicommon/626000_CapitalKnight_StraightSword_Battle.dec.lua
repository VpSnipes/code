RegisterTableGoal(GOAL_626000_CapitalKnight_StraightSword_Battle, "GOAL_626000_CapitalKnight_StraightSword_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_626000_CapitalKnight_StraightSword_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 5)
    actor:SetStringIndexedNumber("Dist_BackStep", 5)
    actor:SetStringIndexedNumber("AddDistRun", 0.2)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetDistYSigned(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkattr_doAdmirer)
    actor:GetEventRequest()
    actor:GetHpRate(TARGET_SELF)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    if actor:HasSpecialEffectId(TARGET_SELF, 5821) then
        if distance >= 5 then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[8] = 0
            probabilities[10] = 0
            probabilities[11] = 0
            probabilities[12] = 1000
            probabilities[15] = 0
            probabilities[21] = 0
            probabilities[24] = 0
        elseif distance >= 4.5 then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[8] = 0
            probabilities[10] = 0
            probabilities[11] = 800
            probabilities[12] = 200
            probabilities[15] = 0
            probabilities[21] = 0
            probabilities[24] = 0
        else
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[8] = 0
            probabilities[10] = 0
            probabilities[11] = 1000
            probabilities[12] = 0
            probabilities[15] = 0
            probabilities[21] = 0
            probabilities[24] = 0
        end
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 240) then
        if distance <= 2 then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 150) then
                probabilities[20] = 900
                probabilities[21] = 100
            elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                probabilities[5] = 700
                probabilities[20] = 300
            else
                probabilities[7] = 700
                probabilities[20] = 300
            end
        else
            probabilities[20] = 900
            probabilities[21] = 100
        end
    elseif distance >= 6 then
        probabilities[1] = 100
        probabilities[2] = 0
        probabilities[3] = 250
        probabilities[4] = 0
        probabilities[5] = 100
        probabilities[8] = 450
        probabilities[10] = 200
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[15] = 0
        probabilities[21] = 0
        probabilities[24] = 0
    elseif distance >= 4 then
        probabilities[1] = 200
        probabilities[2] = 0
        probabilities[3] = 250
        probabilities[4] = 0
        probabilities[5] = 150
        probabilities[8] = 0
        probabilities[10] = 400
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[15] = 0
        probabilities[21] = 0
        probabilities[24] = 0
    elseif distance >= 2.5 then
        probabilities[1] = 350
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 250
        probabilities[8] = 0
        probabilities[10] = 400
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[15] = 0
        probabilities[21] = 0
        probabilities[24] = 0
    elseif distance >= 1.5 then
        probabilities[1] = 250
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 150
        probabilities[8] = 0
        probabilities[10] = 400
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[15] = 0
        probabilities[21] = 0
        probabilities[24] = 200
    else
        probabilities[1] = 400
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 300
        probabilities[8] = 0
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[15] = 0
        probabilities[21] = 0
        probabilities[24] = 300
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16262) then
        if distance >= 6 then
            probabilities[1] = 1
            probabilities[2] = 0
            probabilities[3] = 300
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[8] = 700
            probabilities[10] = 0
            probabilities[11] = 0
            probabilities[12] = 0
            probabilities[15] = 0
            probabilities[21] = 0
            probabilities[24] = 0
        elseif distance >= 4 then
            probabilities[1] = 1
            probabilities[2] = 150
            probabilities[3] = 700
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[8] = 150
            probabilities[10] = 0
            probabilities[11] = 0
            probabilities[12] = 0
            probabilities[15] = 0
            probabilities[21] = 0
            probabilities[24] = 0
        else
            probabilities[1] = 1
            probabilities[2] = 700
            probabilities[3] = 300
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[8] = 0
            probabilities[10] = 0
            probabilities[11] = 0
            probabilities[12] = 0
            probabilities[15] = 0
            probabilities[21] = 0
            probabilities[24] = 0
        end
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 10, probabilities[1], 2)
    probabilities[2] = SetCoolTime(actor, goals, 3008, 10, probabilities[2], 0)
    probabilities[3] = SetCoolTime(actor, goals, 3016, 15, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3017, 15, probabilities[4], 0)
    probabilities[5] = SetCoolTime(actor, goals, 3011, 10, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3020, 5, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3021, 5, probabilities[7], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3013, 5, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3033, 15, probabilities[8], 1)
    if actor:HasSpecialEffectId(TARGET_SELF, 5023) and not actor:HasSpecialEffectId(TARGET_SELF, 5021) then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[8] = 0
        probabilities[10] = 1000
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[15] = 0
        probabilities[21] = 0
        probabilities[24] = 0
    end
    if SpaceCheck(actor, goals, 180, 5) == false then
        probabilities[15] = 0
        probabilities[24] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16510) then
        probabilities[10] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5821) then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[8] = 0
        probabilities[10] = 0
        probabilities[15] = 0
        probabilities[21] = 0
        probabilities[24] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16260) then
        probabilities[15] = 0
        probabilities[24] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5032) then
        probabilities[21] = 0
    end
    if actor:GetAttackPassedTime(3017) <= 5 then
        probabilities[21] = 0
        probabilities[24] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5023) then
        probabilities[4] = 0
        probabilities[7] = 0
        probabilities[8] = 0
    end
    if actor:HasSpecialEffectId(TARGET_ENE_0, HORIH_SPEFF_HORIH_SPEFF_CHANCE) then
        probabilities[21] = 0
        probabilities[24] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act06)
    acts[7] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act07)
    acts[8] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act08)
    acts[9] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act09)
    acts[10] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act10)
    acts[11] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act11)
    acts[12] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act12)
    acts[15] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act15)
    acts[18] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act18)
    acts[19] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act19)
    acts[20] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act20)
    acts[21] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act21)
    acts[22] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act22)
    acts[23] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act23)
    acts[24] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act24)
    acts[25] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act25)
    acts[26] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act26)
    acts[27] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act27)
    acts[28] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act28)
    acts[29] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act29)
    acts[30] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act30)
    acts[36] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act36)
    acts[37] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act37)
    acts[38] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act38)
    acts[40] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_Act40)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_StraightSword_ActAfter_AdjustSpace), f2_local0)
end

function GOAL_626000_CapitalKnight_StraightSword_Act01(actor, goals, _)
    local f3_local0 = 4
    local f3_local1 = f3_local0 + 2
    local f3_local2 = f3_local0 + 4
    local f3_local3 = 40
    local f3_local4 = 0
    local f3_local5 = 3
    local f3_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f3_local1 = 998
        f3_local2 = 999
    end
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action = 3000
    local f3_local7 = 3001
    local success_distance = 4.5
    local f3_local8 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetDist(TARGET_ENE_0)
    if actor:GetRandam_Int(1, 100) <= 35 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, f3_local8, 0, 0)
    else
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, f3_local8, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act02(actor, goals, _)
    local action = 3008
    local f4_local0 = 3009
    local success_distance = 3.7
    local f4_local1 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetDist(TARGET_ENE_0)
    if actor:GetRandam_Int(1, 100) <= 35 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local0, TARGET_ENE_0, f4_local1, 0, 0)
    else
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local0, TARGET_ENE_0, f4_local1, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act03(actor, goals, _)
    local f5_local0 = 7.3
    local f5_local1 = f5_local0 + 2
    local f5_local2 = f5_local0 + 4
    local f5_local3 = 80
    local f5_local4 = 0
    local f5_local5 = 3
    local f5_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f5_local1 = 998
        f5_local2 = 999
    end
    Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local action0 = 3016
    local action1 = 3003
    local f5_local7 = 3004
    local f5_local8 = 3005
    local success_distance0 = 3
    local success_distance1 = 3.9
    local success_distance2 = 4.4
    local success_distance3 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    if random <= 35 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f5_local7, TARGET_ENE_0, success_distance3, 0, 0)
    elseif random <= 80 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f5_local8, TARGET_ENE_0, success_distance3, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action0, TARGET_ENE_0, success_distance3, turn_time_before, front_decision_angle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act04(actor, goals, _)
    local f6_local0 = 4
    local f6_local1 = f6_local0 + 2
    local f6_local2 = f6_local0 + 4
    local f6_local3 = 40
    local f6_local4 = 0
    local f6_local5 = 3
    local f6_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f6_local1 = 998
        f6_local2 = 999
    end
    Approach_Act_Flex(actor, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local action = 3017
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act05(actor, goals, _)
    local f7_local0 = 4.2
    local f7_local1 = f7_local0 + 2
    local f7_local2 = f7_local0 + 4
    local f7_local3 = 80
    local f7_local4 = 0
    local f7_local5 = 3
    local f7_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f7_local1 = 998
        f7_local2 = 999
    end
    Approach_Act_Flex(actor, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local action = 3011
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetDist(TARGET_ENE_0)
    if actor:GetRandam_Int(1, 100) <= 0 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    else
        actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act06(actor, goals, _)
    local action = 3020
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act07(actor, goals, _)
    local action = 3021
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act08(actor, goals, _)
    local f10_local0 = 6.8
    local f10_local1 = f10_local0 + 2
    local f10_local2 = f10_local0 + 4
    local f10_local3 = 80
    local f10_local4 = 0
    local f10_local5 = 3
    local f10_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f10_local1 = 998
        f10_local2 = 999
    end
    Approach_Act_Flex(actor, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    local action0 = 3033
    local action1 = 3009
    local f10_local7 = 3010
    local f10_local8 = 3013
    local success_distance0 = 3.7
    local success_distance1 = 5.1
    local success_distance2 = 5.9
    local f10_local9 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 35 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f10_local7, TARGET_ENE_0, f10_local9, 0, 0)
    elseif random <= 80 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f10_local8, TARGET_ENE_0, f10_local9, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f10_local9, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act09(actor, goals, _)
    local action = 3034
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act10(actor, arg1, arg2)
    local f12_local0 = 10
    local f12_local1 = f12_local0 + 2
    local f12_local2 = f12_local0 + 4
    local f12_local3 = 40
    local f12_local4 = 0
    local f12_local5 = 3
    local f12_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f12_local1 = 998
        f12_local2 = 999
    end
    Approach_Act_Flex(actor, arg1, f12_local0, f12_local1, f12_local2, f12_local3, f12_local4, f12_local5, f12_local6)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f12_local7 = {}
    if distance >= 4 then
        f12_local7[1] = 100
        f12_local7[2] = 0
        f12_local7[3] = 0
        f12_local7[4] = 0
    elseif distance >= 2.5 then
        f12_local7[1] = 100
        f12_local7[2] = 0
        f12_local7[3] = 0
        f12_local7[4] = 0
    elseif distance >= 1.5 then
        f12_local7[1] = 40
        f12_local7[2] = 40
        f12_local7[3] = 0
        f12_local7[4] = 20
    else
        f12_local7[1] = 0
        f12_local7[2] = 0
        f12_local7[3] = 80
        f12_local7[4] = 20
    end
    local f12_local8 = SelectOddsIndex(actor, f12_local7)
    if f12_local8 == 1 then
        GOAL_626000_CapitalKnight_StraightSword_Act26(actor, arg1, arg2)
    elseif f12_local8 == 2 then
        GOAL_626000_CapitalKnight_StraightSword_Act27(actor, arg1, arg2)
    elseif f12_local8 == 3 then
        GOAL_626000_CapitalKnight_StraightSword_Act28(actor, arg1, arg2)
    elseif f12_local8 == 4 then
        if distance >= 5 then
            GOAL_626000_CapitalKnight_StraightSword_Act12(actor, arg1, arg2)
        else
            GOAL_626000_CapitalKnight_StraightSword_Act11(actor, arg1, arg2)
        end
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act11(actor, goals, _)
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
    end
    local action = 3203
    local f13_local0 = 3023
    local success_distance = 5.1
    local f13_local1 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f13_local0, TARGET_ENE_0, f13_local1, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act12(actor, goals, _)
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
    end
    local action = 3204
    local success_distance = 5
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act15(arg0, goals, _)
    local action0 = 3000
    local action1 = 3001
    local success_distance0 = 4.5
    local success_distance1 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    local f15_local0 = 6001
    if arg0:GetRandam_Int(1, 100) <= 0 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
    end
    if SpaceCheck(arg0, goals, 180, 5) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f15_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 5)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act18(actor, goals, _)
    local action0 = 3011
    local action1 = 3014
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act19(actor, goals, _)
    local action0 = 3034
    local action1 = 3005
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act20(arg0, goals, _)
    local action = -1
    if arg0:GetRandam_Int(1, 100) <= 0 then
        action = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 60, action, GOAL_RESULT_Success, true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act21(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local f19_local0 = actor:GetSp(TARGET_SELF)
    local random0 = actor:GetRandam_Float(2.3, 3)
    local f19_local1 = 0
    local f19_local2 = 180
    local f19_local3 = -1
    local random1 = actor:GetRandam_Float(1.7, 2)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        f19_local1 = 1
    end
    if distance <= 3 and f19_local0 >= 50 then
        f19_local3 = 9910
    end
    local f19_local4 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, f19_local1, f19_local2, true, true, f19_local3)
    f19_local4:SetTargetRange(0, random1, 4)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act22(actor, goals, _)
    local f20_local0 = actor:GetSp(TARGET_SELF)
    local random0 = actor:GetRandam_Float(2, 2.5)
    local random1 = actor:GetRandam_Float(5, 7)
    local action = -1
    actor:GetRandam_Float(1.5, 2)
    actor:GetDist(TARGET_ENE_0)
    if actor:GetRandam_Int(1, 100) <= 100 and f20_local0 > 50 then
        action = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random0, TARGET_ENE_0, random1, TARGET_ENE_0, true, action)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act23(actor, goals, _)
    local f21_local0 = 6003
    local f21_local1 = 6002
    local random = actor:GetRandam_Int(1, 100)
    if SpaceCheck(actor, goals, -90, 5) == true then
        if SpaceCheck(actor, goals, 90, 5) == true then
            if random <= 50 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f21_local1, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 5)
            else
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f21_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 5)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f21_local1, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 5)
        end
    elseif SpaceCheck(actor, goals, 90, 5) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f21_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 5)
    else
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act24(actor, goals, _)
    local f22_local0 = 6001
    actor:GetRandam_Int(1, 100)
    if SpaceCheck(actor, goals, 180, 5) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f22_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 5)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act25(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local f23_local0 = 1.6
    local f23_local1 = 0
    local f23_local2 = 180
    local f23_local3 = 9910
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        f23_local1 = 1
    end
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, f23_local0, TARGET_ENE_0, f23_local1, f23_local2, true, true, f23_local3)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act26(actor, goals, _)
    local random0 = actor:GetRandam_Float(3.5, 5)
    local f24_local0 = 1
    local random1 = actor:GetRandam_Int(1, 100)
    local f24_local1 = 0
    local f24_local2 = 180
    if actor:HasSpecialEffectId(TARGET_SELF, 5821) then
        random0 = random0 - 2
    end
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        f24_local1 = 1
    end
    if random1 <= 0 then
        local f24_local3 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget_AlwaysGuard, random0 * 0.7, TARGET_ENE_0, f24_local0, TARGET_SELF, true, 9920)
        f24_local3 = f24_local3:SetLifeEndSuccess(true)
        f24_local3 = f24_local3:SetTargetRange(1, -1, 9)
        f24_local3:SetTargetRange(5, 2, 999)
        f24_local3 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.8, TARGET_ENE_0, f24_local1, f24_local2, true, true, 9920)
        f24_local3:SetLifeEndSuccess(true)
        f24_local3 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget_AlwaysGuard, random0 * 0.3, TARGET_ENE_0, f24_local0, TARGET_SELF, true, 9920)
        f24_local3 = f24_local3:SetLifeEndSuccess(true)
        f24_local3 = f24_local3:SetTargetRange(1, -1, 9)
        f24_local3:SetTargetRange(5, 2, 999)
    else
        local f24_local3 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget_AlwaysGuard, random0, TARGET_ENE_0, f24_local0, TARGET_SELF, true, 9920)
        f24_local3 = f24_local3:SetLifeEndSuccess(true)
        f24_local3 = f24_local3:SetTargetRange(1, -1, 9)
        f24_local3:SetTargetRange(5, 2, 999)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act27(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random = actor:GetRandam_Float(3, 4)
    local f25_local0 = 0
    local f25_local1 = 180
    if actor:HasSpecialEffectId(TARGET_SELF, 5821) then
        random = random - 1
    end
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        f25_local0 = 1
    end
    local f25_local2 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, random, TARGET_ENE_0, f25_local0, f25_local1, true, true, 9920)
    f25_local2 = f25_local2:SetLifeEndSuccess(true)
    f25_local2 = f25_local2:SetTargetRange(2, -1, 4)
    f25_local2:SetTargetRange(4, 1.5, 999)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act28(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random = actor:GetRandam_Float(1.5, 2)
    local distance = 7
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
    end
    local f26_local0 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random, TARGET_ENE_0, distance, TARGET_ENE_0, true, 9920)
    f26_local0 = f26_local0:SetLifeEndSuccess(true)
    f26_local0:SetTargetRange(1, -1, 9)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act29(actor, goals, _)
    actor:GetSp(TARGET_SELF)
    local f27_local0 = 3036
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f27_local0, TARGET_ENE_0, 999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act30(actor, goals, _)
    local random0 = actor:GetRandam_Int(1, 100)
    actor:GetSp(TARGET_SELF)
    local random1 = actor:GetRandam_Float(1.5, 2)
    local f28_local0 = 0
    local f28_local1 = 180
    local random2 = actor:GetRandam_Float(3, 5)
    actor:GetRandam_Float(2, 2.5)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        f28_local0 = 1
    end
    local action = 9910
    if distance >= 5 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, random1, TARGET_ENE_0, 2.5, TARGET_SELF, true, action)
    elseif distance >= 2.5 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, random1, TARGET_ENE_0, f28_local0, f28_local1, true, true, action)
    elseif distance >= 2 then
        if random0 <= 35 then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, random1, TARGET_ENE_0, f28_local0, f28_local1, true, true, action)
        else
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random1, TARGET_ENE_0, random2, TARGET_ENE_0, true, action)
        end
    else
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random1, TARGET_ENE_0, random2, TARGET_ENE_0, true, action)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act36(actor, goals, _)
    local random = actor:GetRandam_Float(1.5, 2.5)
    local f29_local0 = 1
    local f29_local1 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget_AlwaysGuard, random, TARGET_ENE_0, f29_local0, TARGET_SELF, true, 9920)
    f29_local1:SetLifeEndSuccess(true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act37(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random = actor:GetRandam_Float(1.5, 2.5)
    local f30_local0 = 0
    local f30_local1 = 180
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        f30_local0 = 1
    end
    local f30_local2 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, random, TARGET_ENE_0, f30_local0, f30_local1, true, true, 9920)
    f30_local2:SetLifeEndSuccess(true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act38(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random = actor:GetRandam_Float(1.5, 2)
    local distance = 7
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
    end
    local f31_local0 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random, TARGET_ENE_0, distance, TARGET_ENE_0, true, 9920)
    f31_local0:SetLifeEndSuccess(true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_StraightSword_Act40(actor, goals, _)
    local f32_local0 = 3.5
    local f32_local1 = -1
    local f32_local2 = 0
    local f32_local3 = 100
    local f32_local4 = 100
    local f32_local5 = 3
    local f32_local6 = 6
    Approach_Act_Flex(actor, goals, f32_local0, f32_local1, f32_local2, f32_local3, f32_local4, f32_local5, f32_local6)
    if actor:GetRandam_Int(1, 100) <= 60 then
        local action0 = 3016
        local action1 = 3003
        local f32_local7 = 3004
        local f32_local8 = 3005
        local success_distance0 = 3.9
        local success_distance1 = 4.4
        local success_distance2 = 999
        local turn_time_before = 0
        local front_decision_angle = 0
        local random = actor:GetRandam_Int(1, 100)
        actor:GetRandam_Int(1, 100)
        actor:GetDist(TARGET_ENE_0)
        if random <= 25 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, DistToAtt2, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f32_local7, TARGET_ENE_0, success_distance2, 0, 0)
        elseif random <= 60 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, DistToAtt2, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f32_local8, TARGET_ENE_0, success_distance2, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action0, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        end
    else
        local action0 = 3000
        local action1 = 3001
        local success_distance3 = 4.5
        local success_distance2 = 999
        local turn_time_before = 0
        local front_decision_angle = 0
        actor:GetDist(TARGET_ENE_0)
        if actor:GetRandam_Int(1, 100) <= 60 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance3, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
        else
            actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance3, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, success_distance2, 0, 0)
        end
    end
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
    actor:GetDistYSigned(TARGET_ENE_0)
    local f35_local0 = actor:GetSp(TARGET_SELF)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_TargetOutOfRange) then
        if actor:IsTargetOutOfRangeInterruptSlot(0) and not actor:IsTargetGuard(TARGET_SELF) then
            goals:ClearSubGoal()
            actor:Replaning()
            return true
        elseif actor:IsTargetOutOfRangeInterruptSlot(1) and actor:HasSpecialEffectId(TARGET_SELF, 5821) then
            goals:ClearSubGoal()
            GOAL_626000_CapitalKnight_StraightSword_Act12(actor, goals, paramTbl)
            goals:AddSubGoal(GOAL_626000_CapitalKnight_StraightSword_AfterAttackAct, 10)
            return true
        elseif actor:IsTargetOutOfRangeInterruptSlot(2) and actor:HasSpecialEffectId(TARGET_SELF, 5821) then
            goals:ClearSubGoal()
            GOAL_626000_CapitalKnight_StraightSword_Act26(actor, goals, paramTbl)
            return true
        elseif actor:IsTargetOutOfRangeInterruptSlot(3) and actor:HasSpecialEffectId(TARGET_SELF, 5821) then
            goals:ClearSubGoal()
            GOAL_626000_CapitalKnight_StraightSword_Act27(actor, goals, paramTbl)
            return true
        elseif actor:IsTargetOutOfRangeInterruptSlot(4) and actor:HasSpecialEffectId(TARGET_SELF, 5821) then
            goals:ClearSubGoal()
            GOAL_626000_CapitalKnight_StraightSword_Act28(actor, goals, paramTbl)
            return true
        elseif actor:IsTargetOutOfRangeInterruptSlot(5) and actor:HasSpecialEffectId(TARGET_SELF, 5821) then
            goals:ClearSubGoal()
            GOAL_626000_CapitalKnight_StraightSword_Act11(actor, goals, paramTbl)
            goals:AddSubGoal(GOAL_626000_CapitalKnight_StraightSword_AfterAttackAct, 10)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_FindAttack) and random0 <= 70 and actor:HasSpecialEffectId(TARGET_SELF, 5821) and distance <= 4.5 then
        goals:ClearSubGoal()
        GOAL_626000_CapitalKnight_StraightSword_Act11(actor, goals, paramTbl)
        goals:AddSubGoal(GOAL_626000_CapitalKnight_StraightSword_AfterAttackAct, 10)
    end
    if actor:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if actor:GetSpecialEffectActivateInterruptType(0) == 5025 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) then
            local f35_local1 = 3002
            if actor:GetAttackPassedTime(3013) >= 10 and not actor:HasSpecialEffectId(TARGET_ENE_0, 30) and random0 <= 50 and not actor:HasSpecialEffectId(TARGET_SELF, 5023) then
                f35_local1 = 3013
            end
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f35_local1, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_626000_CapitalKnight_StraightSword_AfterAttackAct, 10)
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5026 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) then
            local f35_local1 = 3010
            if actor:GetAttackPassedTime(3013) >= 10 and not actor:HasSpecialEffectId(TARGET_ENE_0, 30) and random0 <= 50 and not actor:HasSpecialEffectId(TARGET_SELF, 5023) then
                f35_local1 = 3013
            end
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f35_local1, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_626000_CapitalKnight_StraightSword_AfterAttackAct, 10)
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5028 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) then
            if random0 <= 50 then
            end
            if actor:GetAttackPassedTime(3013) >= 10 and not actor:HasSpecialEffectId(TARGET_ENE_0, 30) and random1 <= 50 and not actor:HasSpecialEffectId(TARGET_SELF, 5023) then
                local f35_local1 = 3013
            end
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f35_local1, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_626000_CapitalKnight_StraightSword_AfterAttackAct, 10)
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5029 and not actor:HasSpecialEffectId(TARGET_SELF, 5023) and actor:GetAttackPassedTime(3034) >= 15 and random0 <= 50 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3034, TARGET_ENE_0, 999, 0, 0)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_Damaged) and distance <= 5 and not actor:HasSpecialEffectId(TARGET_SELF, 5030) and not actor:HasSpecialEffectId(TARGET_SELF, 5821) then
        if f35_local0 >= 50 then
            if random1 <= 50 then
                goals:ClearSubGoal()
                GOAL_626000_CapitalKnight_StraightSword_Act25(actor, goals, paramTbl)
                return true
            elseif random1 <= 80 then
                goals:ClearSubGoal()
                GOAL_626000_CapitalKnight_StraightSword_Act24(actor, goals, paramTbl)
                return true
            end
        elseif random1 <= 70 then
            goals:ClearSubGoal()
            GOAL_626000_CapitalKnight_StraightSword_Act24(actor, goals, paramTbl)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_AIReboundByOpponentGuard) and distance <= 2.5 then
        goals:ClearSubGoal()
        actor:Replaning()
        return true
    elseif actor:IsInterupt(INTERUPT_Damaged) and distance >= 5 and not actor:HasSpecialEffectId(TARGET_SELF, 5030) and not actor:HasSpecialEffectId(TARGET_SELF, 5821) then
        goals:ClearSubGoal()
        GOAL_626000_CapitalKnight_StraightSword_Act40(actor, goals, paramTbl)
        return true
    else
        return false
    end
end

function GOAL_626000_CapitalKnight_StraightSword_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_626000_CapitalKnight_StraightSword_AfterAttackAct, 10)
end

RegisterTableGoal(GOAL_626000_CapitalKnight_StraightSword_AfterAttackAct, "GOAL_626000_CapitalKnight_StraightSword_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_626000_CapitalKnight_StraightSword_AfterAttackAct, true)

Goal.Activate = function (_, actor, arg2)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetHpRate(TARGET_SELF)
    local f37_local0 = {}
    if distance >= 7 then
        f37_local0[1] = 100
        f37_local0[2] = 0
        f37_local0[3] = 0
        f37_local0[4] = 0
        f37_local0[5] = 0
    elseif distance >= 5 then
        f37_local0[1] = 40
        f37_local0[2] = 60
        f37_local0[3] = 0
        f37_local0[4] = 0
        f37_local0[5] = 0
    elseif distance >= 1.5 then
        f37_local0[1] = 0
        f37_local0[2] = 100
        f37_local0[3] = 0
        f37_local0[4] = 0
        f37_local0[5] = 0
    else
        f37_local0[1] = 0
        f37_local0[2] = 0
        f37_local0[3] = 100
        f37_local0[4] = 0
        f37_local0[5] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16260) then
        f37_local0[4] = 0
        f37_local0[5] = 0
    end
    if actor:HasSpecialEffectId(TARGET_ENE_0, 30) then
        f37_local0[1] = 100
        f37_local0[2] = 0
        f37_local0[3] = 0
        f37_local0[4] = 0
        f37_local0[5] = 0
    end
    local f37_local1 = SelectOddsIndex(actor, f37_local0)
    if f37_local1 == 1 then
    elseif f37_local1 == 2 then
        GOAL_626000_CapitalKnight_StraightSword_Act21(actor, arg2, paramTbl)
    elseif f37_local1 == 3 then
        GOAL_626000_CapitalKnight_StraightSword_Act22(actor, arg2, paramTbl)
    elseif f37_local1 == 4 then
        GOAL_626000_CapitalKnight_StraightSword_Act23(actor, arg2, paramTbl)
    else
        GOAL_626000_CapitalKnight_StraightSword_Act24(actor, arg2, paramTbl)
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
