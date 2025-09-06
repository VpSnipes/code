RegisterTableGoal(GOAL_HinminMoujaGenan_Nokogiri_Battle, "GOAL_HinminMoujaGenan_Nokogiri_Battle")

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
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkattr_doAdmirer)
    actor:GetEventRequest()
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 140) and distance <= 4 then
        probabilities[8] = 90
        probabilities[20] = 10
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 110) and distance <= 2 then
        probabilities[10] = 80
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 110) and distance <= 2 then
        probabilities[11] = 80
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) and distance >= 1 then
        probabilities[20] = 100
    elseif distance >= 12 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 0
        probabilities[9] = 80
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[12] = 10
        probabilities[13] = 0
        probabilities[14] = 10
        probabilities[20] = 0
    elseif distance >= 7.5 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 20
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 0
        probabilities[9] = 45
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[12] = 5
        probabilities[13] = 0
        probabilities[14] = 30
        probabilities[20] = 0
    elseif distance >= 5 then
        probabilities[1] = 10
        probabilities[2] = 5
        probabilities[3] = 10
        probabilities[4] = 5
        probabilities[5] = 15
        probabilities[6] = 5
        probabilities[7] = 0
        probabilities[8] = 0
        probabilities[9] = 20
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[13] = 0
        probabilities[14] = 30
        probabilities[20] = 0
    elseif distance >= 2.5 then
        probabilities[1] = 25
        probabilities[2] = 10
        probabilities[3] = 25
        probabilities[4] = 30
        probabilities[5] = 10
        probabilities[6] = 10
        probabilities[7] = 20
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[13] = 0
        probabilities[14] = 0
        probabilities[20] = 0
    else
        probabilities[1] = 30
        probabilities[2] = 5
        probabilities[3] = 30
        probabilities[4] = 5
        probabilities[5] = 0
        probabilities[6] = 5
        probabilities[7] = 25
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[10] = 0
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[13] = 0
        probabilities[14] = 0
        probabilities[20] = 0
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 3, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3009, 10, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3001, 3, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3010, 10, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3004, 10, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3003, 10, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3002, 10, probabilities[7], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3015, 10, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3005, 5, probabilities[8], 1)
    probabilities[9] = SetCoolTime(actor, goals, 3008, 15, probabilities[9], 1)
    probabilities[12] = SetCoolTime(actor, goals, 3020, 20, probabilities[12], 1)
    probabilities[14] = SetCoolTime(actor, goals, 3015, 10, probabilities[14], 1)
    probabilities[14] = SetCoolTime(actor, goals, 3002, 10, probabilities[14], 1)
    acts[1] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act01)
    acts[2] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act02)
    acts[3] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act03)
    acts[4] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act04)
    acts[5] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act05)
    acts[6] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act06)
    acts[7] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act07)
    acts[8] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act08)
    acts[9] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act09)
    acts[10] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act10)
    acts[11] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act11)
    acts[12] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act12)
    acts[13] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act13)
    acts[14] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act14)
    acts[15] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act15)
    acts[20] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act20)
    acts[21] = REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_Act21)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, HinminMoujaGenan_Nokogiri_ActAfter_AdjustSpace), f2_local0)
end

function HinminMoujaGenan_Nokogiri_Act01(actor, goals, _)
    local f3_local0 = 2 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 2 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f3_local2 = 2 - actor:GetMapHitRadius(TARGET_SELF) + 3
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 3
    local f3_local6 = 6
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action = 3000
    local f3_local7 = 3006
    local f3_local8 = 3012
    local f3_local9 = 3011
    local f3_local10 = 3013
    local f3_local11 = 3004
    local f3_local12 = 3016
    local f3_local13 = 3017
    local success_distance0 = 2 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance1 = 3.2 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f3_local14 = 3.8 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f3_local15 = 2.5 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f3_local16 = 6.7 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f3_local17 = 1.4 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance2 = 1.4 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, 6, 0)
    elseif random <= 10 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local8, TARGET_ENE_0, f3_local14, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local9, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local8, TARGET_ENE_0, 6, 0)
    elseif random <= 15 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local8, TARGET_ENE_0, f3_local15, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local10, TARGET_ENE_0, f3_local16, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local11, TARGET_ENE_0, 6, 0)
    elseif random <= 45 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local13, TARGET_ENE_0, f3_local17, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local12, TARGET_ENE_0, 6, 0)
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local13, TARGET_ENE_0, f3_local17, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local12, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local13, TARGET_ENE_0, 6, 0)
    elseif random <= 85 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local13, TARGET_ENE_0, f3_local17, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local12, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local8, TARGET_ENE_0, 6, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local13, TARGET_ENE_0, f3_local17, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local12, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local8, TARGET_ENE_0, f3_local14, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local9, TARGET_ENE_0, 6, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act02(arg0, goals, _)
    local f4_local0 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 4 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local f4_local2 = 4 - arg0:GetMapHitRadius(TARGET_SELF) + 2
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 3
    local f4_local6 = 6
    Approach_Act_Flex(arg0, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local action = 3009
    local f4_local7 = 3006
    local f4_local8 = 3011
    local f4_local9 = 3012
    local success_distance0 = 2 - arg0:GetMapHitRadius(TARGET_SELF) + 10
    local f4_local10 = 3.8 - arg0:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance1 = 3.2 - arg0:GetMapHitRadius(TARGET_SELF) + 10
    local f4_local11 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local7, TARGET_ENE_0, 6, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f4_local9, TARGET_ENE_0, f4_local10, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local8, TARGET_ENE_0, f4_local11, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act03(actor, goals, _)
    local f5_local0 = 0.7 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 0.7 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f5_local2 = 0.7 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f5_local3 = 0
    local f5_local4 = 0
    local f5_local5 = 3
    local f5_local6 = 6
    Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local action = 3001
    local f5_local7 = 3011
    local f5_local8 = 3013
    local f5_local9 = 3012
    local f5_local10 = 3016
    local f5_local11 = 3017
    local success_distance0 = 3.8 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance1 = 2.5 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f5_local12 = 3.2 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance2 = 1.4 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f5_local13 = 1.4 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f5_local7, TARGET_ENE_0, 6, 0)
    elseif random <= 15 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f5_local8, TARGET_ENE_0, f5_local12, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f5_local9, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f5_local8, TARGET_ENE_0, 6, 0)
    elseif random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f5_local10, TARGET_ENE_0, f5_local13, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f5_local11, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f5_local10, TARGET_ENE_0, f5_local13, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f5_local11, TARGET_ENE_0, 6, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f5_local10, TARGET_ENE_0, f5_local13, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f5_local11, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f5_local8, TARGET_ENE_0, 6, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act04(arg0, goals, _)
    local f6_local0 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local f6_local2 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF) + 2
    local f6_local3 = 0
    local f6_local4 = 0
    local f6_local5 = 3
    local f6_local6 = 6
    Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local action = 3010
    local f6_local7 = 3011
    local f6_local8 = 3012
    local f6_local9 = 3013
    local success_distance0 = 3.8 - arg0:GetMapHitRadius(TARGET_SELF) + 10
    local f6_local10 = 3.2 - arg0:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance1 = 2.5 - arg0:GetMapHitRadius(TARGET_SELF) + 10
    local f6_local11 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f6_local7, TARGET_ENE_0, f6_local10, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f6_local8, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f6_local7, TARGET_ENE_0, f6_local10, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f6_local8, TARGET_ENE_0, f6_local11, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f6_local9, TARGET_ENE_0, 6, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act05(arg0, goals, _)
    local f7_local0 = 6.7 - arg0:GetMapHitRadius(TARGET_SELF)
    local f7_local1 = 6.7 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local f7_local2 = 6.7 - arg0:GetMapHitRadius(TARGET_SELF) + 2
    local f7_local3 = 0
    local f7_local4 = 0
    local f7_local5 = 3
    local f7_local6 = 6
    Approach_Act_Flex(arg0, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local action = 3004
    local f7_local7 = 3011
    local f7_local8 = 3013
    local f7_local9 = 3012
    local success_distance0 = 3.8 - arg0:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance1 = 2.5 - arg0:GetMapHitRadius(TARGET_SELF) + 10
    local f7_local10 = 3.2 - arg0:GetMapHitRadius(TARGET_SELF) + 10
    local f7_local11 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f7_local7, TARGET_ENE_0, f7_local10, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f7_local9, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f7_local7, TARGET_ENE_0, f7_local10, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local9, TARGET_ENE_0, f7_local11, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local8, TARGET_ENE_0, 6, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act06(arg0, goals, _)
    local f8_local0 = 3 - arg0:GetMapHitRadius(TARGET_SELF)
    local f8_local1 = 3 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local f8_local2 = 3 - arg0:GetMapHitRadius(TARGET_SELF) + 2
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 3
    local f8_local6 = 6
    Approach_Act_Flex(arg0, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local action = 3003
    local f8_local7 = 3004
    local f8_local8 = 3011
    local f8_local9 = 3012
    local success_distance = 6.7 - arg0:GetMapHitRadius(TARGET_SELF) + 10
    local f8_local10 = 3.8 - arg0:GetMapHitRadius(TARGET_SELF) + 10
    local f8_local11 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f8_local7, TARGET_ENE_0, f8_local10, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f8_local8, TARGET_ENE_0, success_distance, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f8_local9, TARGET_ENE_0, f8_local11, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act07(actor, goals, _)
    local f9_local0 = 2.1 - actor:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 2.1 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f9_local2 = 2.1 - actor:GetMapHitRadius(TARGET_SELF) + 3
    local f9_local3 = 0
    local f9_local4 = 0
    local f9_local5 = 3
    local f9_local6 = 6
    Approach_Act_Flex(actor, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local action = 3002
    local f9_local7 = 3018
    local success_distance = 2.5 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f9_local8 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 10 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f9_local8, turn_time_before, front_decision_angle, 0, 0)
    elseif random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f9_local7, TARGET_ENE_0, 6, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f9_local7, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f9_local7, TARGET_ENE_0, 6, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act08(actor, goals, _)
    local action = 3005
    local f10_local0 = 3011
    local f10_local1 = 3012
    local f10_local2 = 3013
    local success_distance0 = 2 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f10_local3 = 3.2 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance1 = 3.8 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f10_local4 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 10 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f10_local4, turn_time_before, front_decision_angle, 0, 0)
    elseif random <= 30 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f10_local2, TARGET_ENE_0, 6, 0)
    elseif random <= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f10_local0, TARGET_ENE_0, f10_local3, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f10_local1, TARGET_ENE_0, 6, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f10_local0, TARGET_ENE_0, f10_local3, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f10_local1, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f10_local2, TARGET_ENE_0, 6, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act09(actor, goals, _)
    local f11_local0 = 8 - actor:GetMapHitRadius(TARGET_SELF)
    local f11_local1 = 8 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f11_local2 = 8 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f11_local3 = 0
    local f11_local4 = 0
    local f11_local5 = 3
    local f11_local6 = 6
    Approach_Act_Flex(actor, goals, f11_local0, f11_local1, f11_local2, f11_local3, f11_local4, f11_local5, f11_local6)
    local action = 3008
    local success_distance = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act10(actor, goals, _)
    local f12_local0 = 0.7 - actor:GetMapHitRadius(TARGET_SELF)
    local f12_local1 = 0.7 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f12_local2 = 0.7 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f12_local3 = 0
    local f12_local4 = 0
    local f12_local5 = 3
    local f12_local6 = 6
    Approach_Act_Flex(actor, goals, f12_local0, f12_local1, f12_local2, f12_local3, f12_local4, f12_local5, f12_local6)
    local action = 3001
    local f12_local7 = 3011
    local f12_local8 = 3013
    local f12_local9 = 3012
    local f12_local10 = 3016
    local f12_local11 = 3017
    local success_distance0 = 3.8 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance1 = 2.5 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f12_local12 = 3.2 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance2 = 1.4 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f12_local13 = 1.4 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f12_local7, TARGET_ENE_0, 6, 0)
    elseif random <= 15 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f12_local8, TARGET_ENE_0, f12_local12, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f12_local9, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f12_local8, TARGET_ENE_0, 6, 0)
    elseif random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f12_local10, TARGET_ENE_0, f12_local13, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f12_local11, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f12_local10, TARGET_ENE_0, f12_local13, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f12_local11, TARGET_ENE_0, 6, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f12_local10, TARGET_ENE_0, f12_local13, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f12_local11, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f12_local8, TARGET_ENE_0, 6, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act11(actor, goals, _)
    local f13_local0 = 2 - actor:GetMapHitRadius(TARGET_SELF)
    local f13_local1 = 2 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f13_local2 = 2 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f13_local3 = 0
    local f13_local4 = 0
    local f13_local5 = 3
    local f13_local6 = 6
    Approach_Act_Flex(actor, goals, f13_local0, f13_local1, f13_local2, f13_local3, f13_local4, f13_local5, f13_local6)
    local action = 3000
    local f13_local7 = 3006
    local f13_local8 = 3012
    local f13_local9 = 3011
    local f13_local10 = 3013
    local f13_local11 = 3004
    local f13_local12 = 3016
    local f13_local13 = 3017
    local success_distance0 = 2 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance1 = 3.2 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f13_local14 = 3.8 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f13_local15 = 2.5 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f13_local16 = 6.7 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f13_local17 = 1.4 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local success_distance2 = 1.4 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 5 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f13_local7, TARGET_ENE_0, 6, 0)
    elseif random <= 10 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local8, TARGET_ENE_0, f13_local14, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local9, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f13_local8, TARGET_ENE_0, 6, 0)
    elseif random <= 15 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local8, TARGET_ENE_0, f13_local15, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local10, TARGET_ENE_0, f13_local16, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f13_local11, TARGET_ENE_0, 6, 0)
    elseif random <= 45 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local13, TARGET_ENE_0, f13_local17, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f13_local12, TARGET_ENE_0, 6, 0)
    elseif random <= 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local13, TARGET_ENE_0, f13_local17, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local12, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f13_local13, TARGET_ENE_0, 6, 0)
    elseif random <= 85 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local13, TARGET_ENE_0, f13_local17, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local12, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f13_local8, TARGET_ENE_0, 6, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local13, TARGET_ENE_0, f13_local17, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local12, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f13_local8, TARGET_ENE_0, f13_local14, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f13_local9, TARGET_ENE_0, 6, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act12(arg0, goals, _)
    local f14_local0 = 3020
    local f14_local1 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local f14_local2 = 0
    local f14_local3 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f14_local0, TARGET_ENE_0, f14_local1, f14_local2, f14_local3, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act13(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 2, TARGET_ENE_0, arg0:GetRandam_Int(0, 1), arg0:GetRandam_Int(30, 45), true, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act14(actor, goals, _)
    local f16_local0 = 5.6 - actor:GetMapHitRadius(TARGET_SELF)
    local f16_local1 = 5.6 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f16_local2 = 5.6 - actor:GetMapHitRadius(TARGET_SELF) + 3
    local f16_local3 = 0
    local f16_local4 = 0
    local f16_local5 = 3
    local f16_local6 = 6
    Approach_Act_Flex(actor, goals, f16_local0, f16_local1, f16_local2, f16_local3, f16_local4, f16_local5, f16_local6)
    local action = 3015
    local f16_local7 = 3018
    local success_distance = 2.5 - actor:GetMapHitRadius(TARGET_SELF) + 10
    local f16_local8 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 10 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f16_local8, turn_time_before, front_decision_angle, 0, 0)
    elseif random <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f16_local7, TARGET_ENE_0, 6, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f16_local7, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f16_local7, TARGET_ENE_0, 6, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act15(arg0, goals, _)
    local f17_local0 = 3014
    local f17_local1 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f17_local0, TARGET_ENE_0, f17_local1, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 30)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HinminMoujaGenan_Nokogiri_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if actor:GetSpecialEffectActivateInterruptType(0) == 5025 and random <= 35 then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) and distance <= 4 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3005, TARGET_ENE_0, 999, 0)
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) and distance <= 2 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, 999, 0)
        elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) and distance <= 2 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, 999, 0)
        end
        return true
    elseif actor:GetSpecialEffectActivateInterruptType(0) == 5026 and distance <= 3 then
        goals:ClearSubGoal()
        HinminMoujaGenan_Nokogiri_Act15(actor, goals, paramTbl)
        return true
    else
        return false
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end
