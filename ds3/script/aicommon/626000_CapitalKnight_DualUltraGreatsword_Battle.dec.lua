RegisterTableGoal(GOAL_626000_CapitalKnight_DualUltraGreatsword_Battle, "GOAL_626000_CapitalKnight_DualUltraGreatsword_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_626000_CapitalKnight_DualUltraGreatsword_Battle, true)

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
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5034)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 210) then
        if distance <= 2 then
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 150) then
                if actor:HasSpecialEffectId(TARGET_SELF, 5024) then
                    probabilities[5] = 500
                    probabilities[20] = 500
                else
                    probabilities[20] = 1000
                end
            elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                probabilities[6] = 700
                probabilities[20] = 300
            else
                probabilities[7] = 700
                probabilities[20] = 300
            end
        else
            probabilities[20] = 900
            probabilities[21] = 100
        end
    elseif distance > 6 then
        probabilities[1] = 500
        probabilities[2] = 200
        probabilities[3] = 100
        probabilities[4] = 200
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[21] = 0
        probabilities[24] = 0
    elseif distance > 3 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 400
        probabilities[4] = 0
        probabilities[8] = 300
        probabilities[9] = 300
        probabilities[21] = 0
        probabilities[24] = 0
    elseif distance > 2 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 400
        probabilities[4] = 0
        probabilities[8] = 300
        probabilities[9] = 300
        probabilities[21] = 0
        probabilities[24] = 0
    else
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 100
        probabilities[4] = 0
        probabilities[8] = 400
        probabilities[9] = 350
        probabilities[21] = 0
        probabilities[24] = 150
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16262) then
        probabilities[21] = 0
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 15, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3005, 15, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3010, 10, probabilities[3], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3030, 7, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3015, 15, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3018, 15, probabilities[5], 0)
    probabilities[6] = SetCoolTime(actor, goals, 3020, 10, probabilities[6], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3021, 10, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3021, 10, probabilities[7], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3020, 10, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3025, 15, probabilities[8], 0)
    probabilities[9] = SetCoolTime(actor, goals, 3026, 15, probabilities[9], 0)
    if actor:HasSpecialEffectId(TARGET_SELF, 16261) then
        probabilities[1] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 5032) then
        probabilities[21] = 0
    end
    if SpaceCheck(actor, goals, 180, 5) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(actor, goals, 0, 5) == false then
        probabilities[5] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16260) then
        probabilities[24] = 0
    end
    acts[1] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act01)
    acts[2] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act02)
    acts[3] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act03)
    acts[4] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act04)
    acts[5] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act06)
    acts[7] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act07)
    acts[8] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act08)
    acts[9] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act09)
    acts[19] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act19)
    acts[20] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act20)
    acts[21] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act21)
    acts[22] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act22)
    acts[23] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act23)
    acts[24] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act24)
    acts[25] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act25)
    acts[40] = REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_Act40)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, GOAL_626000_CapitalKnight_DualUltraGreatsword_ActAfter_AdjustSpace), f2_local0)
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act01(actor, goals, _)
    local f3_local0 = 6.5
    local f3_local1 = f3_local0 + 5
    local f3_local2 = f3_local0 + 10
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
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act02(actor, goals, _)
    local f4_local0 = 7.9
    local f4_local1 = f4_local0 + 5
    local f4_local2 = f4_local0 + 10
    local f4_local3 = 60
    local f4_local4 = 0
    local f4_local5 = 3
    local f4_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f4_local1 = 998
        f4_local2 = 999
    end
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local action = 3005
    local f4_local7 = 3006
    local success_distance0 = 4.6
    local success_distance1 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if actor:GetDist(TARGET_ENE_0) >= 3.5 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local7, TARGET_ENE_0, success_distance1, 0, 0)
    elseif random <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local7, TARGET_ENE_0, success_distance1, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act03(actor, goals, _)
    local f5_local0 = 5
    local f5_local1 = f5_local0 + 5
    local f5_local2 = f5_local0 + 10
    local f5_local3 = 60
    local f5_local4 = 0
    local f5_local5 = 3
    local f5_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f5_local1 = 998
        f5_local2 = 999
    end
    Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    if random0 <= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    elseif random0 <= 60 then
        if random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3010, TARGET_ENE_0, 5.5, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3027, TARGET_ENE_0, success_distance, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3010, TARGET_ENE_0, 5.5, turn_time_before, front_decision_angle, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3028, TARGET_ENE_0, success_distance, 0, 0)
        end
    elseif random1 <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3010, TARGET_ENE_0, 6.3, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3011, TARGET_ENE_0, 5.5, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3012, TARGET_ENE_0, success_distance, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3010, TARGET_ENE_0, 6.3, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3011, TARGET_ENE_0, 5.5, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act04(actor, goals, _)
    local f6_local0 = 7.4
    local f6_local1 = f6_local0 + 5
    local f6_local2 = f6_local0 + 10
    local f6_local3 = 70
    local f6_local4 = 0
    local f6_local5 = 3
    local f6_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f6_local1 = 998
        f6_local2 = 999
    end
    Approach_Act_Flex(actor, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local action = 3015
    local f6_local7 = 3016
    local success_distance = 5.8 + 1
    local f6_local8 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f6_local7, TARGET_ENE_0, f6_local8, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act05(actor, goals, _)
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
    end
    local f7_local0 = 3018
    local f7_local1 = 3012
    local f7_local2 = 3013
    local f7_local3 = 6.5
    local f7_local4 = 999
    local random = actor:GetRandam_Int(1, 100)
    if actor:GetRandam_Int(1, 100) <= 100 then
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f7_local0, TARGET_ENE_0, f7_local4, 0, 0)
    elseif random <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f7_local0, TARGET_ENE_0, f7_local3, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local1, TARGET_ENE_0, f7_local4, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f7_local0, TARGET_ENE_0, f7_local4, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local2, TARGET_ENE_0, f7_local4, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act06(actor, goals, _)
    local f8_local0 = 3020
    local f8_local1 = 999
    local f8_local2 = 0
    local f8_local3 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local0, TARGET_ENE_0, f8_local1, f8_local2, f8_local3, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act07(arg0, goals, _)
    local action = 3021
    local f9_local0 = 3025
    local success_distance0 = 5.5
    local success_distance1 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f9_local0, TARGET_ENE_0, success_distance1, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act08(actor, goals, _)
    local f10_local0 = 5.5
    local f10_local1 = f10_local0 + 5
    local f10_local2 = f10_local0 + 10
    local f10_local3 = 80
    local f10_local4 = 0
    local f10_local5 = 3
    local f10_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f10_local1 = 998
        f10_local2 = 999
    end
    Approach_Act_Flex(actor, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if random0 <= 0 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3025, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 5, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3030, TARGET_ENE_0, success_distance, 0, 0)
    elseif random1 <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 6.3, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3011, TARGET_ENE_0, 6.5, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3012, TARGET_ENE_0, success_distance, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 6.3, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3011, TARGET_ENE_0, 5.5, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act09(actor, goals, _)
    local f11_local0 = 5.5
    local f11_local1 = f11_local0 + 5
    local f11_local2 = f11_local0 + 10
    local f11_local3 = 80
    local f11_local4 = 0
    local f11_local5 = 3
    local f11_local6 = 6
    if not actor:HasSpecialEffectId(TARGET_SELF, 5020) then
        f11_local1 = 998
        f11_local2 = 999
    end
    Approach_Act_Flex(actor, goals, f11_local0, f11_local1, f11_local2, f11_local3, f11_local4, f11_local5, f11_local6)
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if random0 <= 0 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3026, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    elseif random0 <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3026, TARGET_ENE_0, 5, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3030, TARGET_ENE_0, success_distance, 0, 0)
    elseif random1 <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3026, TARGET_ENE_0, 6.3, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3011, TARGET_ENE_0, 6.5, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3012, TARGET_ENE_0, success_distance, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3026, TARGET_ENE_0, 6.3, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3011, TARGET_ENE_0, 5.5, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, success_distance, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act19(actor, goals, _)
    local action = 3002
    local f12_local0 = 3003
    local success_distance = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f12_local0, TARGET_ENE_0, success_distance, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act20(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local action = -1
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 60, action, GOAL_RESULT_Success, true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act21(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random0 = actor:GetRandam_Float(2.5, 3)
    local f14_local0 = 0
    local f14_local1 = 180
    local f14_local2 = -1
    local random1 = actor:GetRandam_Float(2, 2.5)
    actor:GetDist(TARGET_ENE_0)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 180) then
        f14_local0 = 1
    end
    local f14_local3 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, random0, TARGET_ENE_0, f14_local0, f14_local1, true, true, f14_local2)
    f14_local3:SetTargetRange(0, random1, 999)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act22(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    local random0 = actor:GetRandam_Float(2, 2.5)
    local random1 = actor:GetRandam_Float(3, 5)
    local action = -1
    actor:GetRandam_Float(2, 2.5)
    actor:GetDist(TARGET_ENE_0)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random0, TARGET_ENE_0, random1, TARGET_ENE_0, true, action)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act23(actor, goals, _)
    local f16_local0 = 6003
    local f16_local1 = 6002
    local random = actor:GetRandam_Int(1, 100)
    if SpaceCheck(actor, goals, -90, 5) == true then
        if SpaceCheck(actor, goals, 90, 5) == true then
            if random <= 50 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f16_local1, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 5)
            else
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f16_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 5)
            end
        else
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f16_local1, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 5)
        end
    elseif SpaceCheck(actor, goals, 90, 5) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f16_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 5)
    else
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act24(actor, goals, _)
    local f17_local0 = 6001
    actor:GetRandam_Int(1, 100)
    if SpaceCheck(actor, goals, 180, 5) == true then
        goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, f17_local0, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 5)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act25(arg0, arg1, _)
    local f18_local0 = 3
    local f18_local1 = 998
    local f18_local2 = 999
    local f18_local3 = 0
    local f18_local4 = 0
    local f18_local5 = 3
    local f18_local6 = 3
    Approach_Act_Flex(arg0, arg1, f18_local0, f18_local1, f18_local2, f18_local3, f18_local4, f18_local5, f18_local6)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_Act40(arg0, goals, _)
    local f19_local0 = 3
    local f19_local1 = -1
    local f19_local2 = 0
    local f19_local3 = 100
    local f19_local4 = 0
    local f19_local5 = 3
    local f19_local6 = 6
    Approach_Act_Flex(arg0, goals, f19_local0, f19_local1, f19_local2, f19_local3, f19_local4, f19_local5, f19_local6)
    local action0 = 3015
    local f19_local7 = 3016
    local action1 = 3005
    local f19_local8 = 3006
    local success_distance0 = 5.8 + 1
    local success_distance1 = 4.6
    local f19_local9 = 999
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f19_local7, TARGET_ENE_0, f19_local9, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action1, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f19_local8, TARGET_ENE_0, f19_local9, 0, 0)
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
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local random2 = actor:GetRandam_Int(1, 100)
    if actor:IsInterupt(INTERUPT_TargetOutOfRange) and actor:IsTargetOutOfRangeInterruptSlot(0) and not actor:IsTargetGuard(TARGET_SELF) then
        goals:ClearSubGoal()
        actor:Replaning()
        return true
    elseif actor:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if actor:GetSpecialEffectActivateInterruptType(0) == 5027 and distance <= 2 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 120) and actor:GetAttackPassedTime(3018) >= 20 and random0 <= 50 and SpaceCheck(actor, goals, 0, 5) and actor:HasSpecialEffectId(TARGET_SELF, 5024) then
            goals:ClearSubGoal()
            GOAL_626000_CapitalKnight_DualUltraGreatsword_Act05(actor, goals, paramTbl)
            goals:AddSubGoal(GOAL_626000_CapitalKnight_DualUltraGreatsword_AfterAttackAct, 10)
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5025 and distance <= 8.4 + 1 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 240) and random2 <= 70 then
            local f22_local0 = 3001
            if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 210) then
                if distance >= 5 then
                elseif distance >= 2 then
                    if random0 <= 60 then
                        f22_local0 = 3002
                    end
                elseif random0 <= 100 then
                    f22_local0 = 3002
                end
            else
                f22_local0 = 3001
            end
            goals:ClearSubGoal()
            if f22_local0 == 3002 and random1 <= 50 then
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f22_local0, TARGET_ENE_0, 999, 0, 0)
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 999, 0, 0)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f22_local0, TARGET_ENE_0, 999, 0, 0)
            end
            goals:AddSubGoal(GOAL_626000_CapitalKnight_DualUltraGreatsword_AfterAttackAct, 10)
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5026 and distance <= 4.7 + 1 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 270) and random0 <= 30 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3007, TARGET_ENE_0, 999, 0, 0)
            goals:AddSubGoal(GOAL_626000_CapitalKnight_DualUltraGreatsword_AfterAttackAct, 10)
            return true
        elseif actor:GetSpecialEffectActivateInterruptType(0) == 5034 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
            goals:ClearSubGoal()
            actor:Replaning()
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_Damaged) and distance <= 3 and not actor:HasSpecialEffectId(TARGET_SELF, 5030) and random0 <= 40 and actor:GetAttackPassedTime(3000) >= 10 then
        goals:ClearSubGoal()
        GOAL_626000_CapitalKnight_DualUltraGreatsword_Act01(actor, goals, paramTbl)
        return true
    elseif actor:IsInterupt(INTERUPT_Damaged) and distance >= 6 then
        goals:ClearSubGoal()
        GOAL_626000_CapitalKnight_DualUltraGreatsword_Act40(actor, goals, paramTbl)
        return true
    else
        return false
    end
end

function GOAL_626000_CapitalKnight_DualUltraGreatsword_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_626000_CapitalKnight_DualUltraGreatsword_AfterAttackAct, 10)
end

RegisterTableGoal(GOAL_626000_CapitalKnight_DualUltraGreatsword_AfterAttackAct, "GOAL_626000_CapitalKnight_DualUltraGreatsword_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_626000_CapitalKnight_DualUltraGreatsword_AfterAttackAct, true)

Goal.Activate = function (_, actor, arg2)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetHpRate(TARGET_SELF)
    local f24_local0 = {}
    if distance >= 6 then
        f24_local0[1] = 0
        f24_local0[2] = 0
        f24_local0[3] = 0
        f24_local0[4] = 0
        f24_local0[5] = 0
        f24_local0[6] = 100
    elseif distance >= 4 then
        f24_local0[1] = 0
        f24_local0[2] = 0
        f24_local0[3] = 0
        f24_local0[4] = 0
        f24_local0[5] = 0
        f24_local0[6] = 100
    elseif distance >= 2 then
        f24_local0[1] = 0
        f24_local0[2] = 70
        f24_local0[3] = 30
        f24_local0[4] = 0
        f24_local0[5] = 0
        f24_local0[6] = 0
    else
        f24_local0[1] = 0
        f24_local0[2] = 0
        f24_local0[3] = 100
        f24_local0[4] = 0
        f24_local0[5] = 0
        f24_local0[6] = 0
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 16260) then
        f24_local0[4] = 0
        f24_local0[5] = 0
    end
    if actor:HasSpecialEffectId(TARGET_ENE_0, 30) then
        f24_local0[1] = 100
        f24_local0[2] = 0
        f24_local0[3] = 0
        f24_local0[4] = 0
        f24_local0[5] = 0
        f24_local0[6] = 0
    end
    local f24_local1 = SelectOddsIndex(actor, f24_local0)
    if f24_local1 == 1 then
    elseif f24_local1 == 2 then
        GOAL_626000_CapitalKnight_DualUltraGreatsword_Act21(actor, arg2, paramTbl)
    elseif f24_local1 == 3 then
        GOAL_626000_CapitalKnight_DualUltraGreatsword_Act22(actor, arg2, paramTbl)
    elseif f24_local1 == 4 then
        GOAL_626000_CapitalKnight_DualUltraGreatsword_Act23(actor, arg2, paramTbl)
    elseif f24_local1 == 5 then
        GOAL_626000_CapitalKnight_DualUltraGreatsword_Act24(actor, arg2, paramTbl)
    else
        GOAL_626000_CapitalKnight_DualUltraGreatsword_Act25(actor, arg2, paramTbl)
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
