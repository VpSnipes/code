RegisterTableGoal(GOAL_Sullivan_515000_HU_Battle, "GOAL_Sullivan_515000_HU_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Sullivan_515000_HU_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 0)
    actor:SetStringIndexedNumber("Dist_BackStep", 0)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) and distance <= 10 then
        probabilities[1] = 50
        probabilities[14] = 30
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) and distance <= 10 then
        probabilities[2] = 30
        probabilities[7] = 10
        probabilities[9] = 10
        probabilities[14] = 20
        probabilities[15] = 10
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) and distance <= 20 then
        probabilities[6] = 80
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) and distance > 20 then
        probabilities[20] = 100
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) and distance <= 5 then
        probabilities[1] = 40
        probabilities[2] = 30
        probabilities[10] = 10
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) and distance <= 10 then
        probabilities[2] = 60
        probabilities[9] = 10
        probabilities[20] = 30
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) and distance > 10 then
        probabilities[20] = 100
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) and distance <= 5 then
        probabilities[1] = 40
        probabilities[2] = 30
        probabilities[8] = 10
        probabilities[20] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) and distance <= 10 then
        probabilities[2] = 60
        probabilities[7] = 10
        probabilities[20] = 30
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) and distance > 10 then
        probabilities[20] = 100
    elseif distance >= 25 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 30
        probabilities[4] = 0
        probabilities[5] = 30
        probabilities[6] = 20
        probabilities[11] = 0
        probabilities[13] = 20
        probabilities[14] = 0
        probabilities[16] = 0
    elseif distance >= 18.5 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 30
        probabilities[4] = 0
        probabilities[5] = 20
        probabilities[6] = 30
        probabilities[11] = 20
        probabilities[13] = 0
        probabilities[14] = 0
        probabilities[16] = 0
    elseif distance >= 10 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 40
        probabilities[4] = 10
        probabilities[5] = 0
        probabilities[6] = 40
        probabilities[11] = 10
        probabilities[13] = 0
        probabilities[14] = 0
        probabilities[16] = 0
    elseif distance >= 5 then
        probabilities[1] = 0
        probabilities[2] = 20
        probabilities[3] = 10
        probabilities[4] = 30
        probabilities[5] = 0
        probabilities[6] = 10
        probabilities[11] = 20
        probabilities[13] = 0
        probabilities[14] = 0
        probabilities[16] = 10
    else
        probabilities[1] = 30
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 50
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[11] = 0
        probabilities[13] = 0
        probabilities[14] = 10
        probabilities[16] = 10
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 10, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3001, 10, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3002, 10, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3015, 10, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3016, 10, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3017, 10, probabilities[6], 1)
    probabilities[7] = SetCoolTime(actor, goals, 3003, 35, probabilities[7], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3004, 35, probabilities[8], 1)
    probabilities[9] = SetCoolTime(actor, goals, 3005, 35, probabilities[9], 1)
    probabilities[10] = SetCoolTime(actor, goals, 3006, 35, probabilities[10], 1)
    probabilities[11] = SetCoolTime(actor, goals, 3007, 35, probabilities[11], 1)
    probabilities[12] = SetCoolTime(actor, goals, 3009, 35, probabilities[12], 1)
    probabilities[13] = SetCoolTime(actor, goals, 3011, 35, probabilities[13], 1)
    probabilities[14] = SetCoolTime(actor, goals, 3012, 35, probabilities[14], 1)
    probabilities[15] = SetCoolTime(actor, goals, 3013, 35, probabilities[15], 1)
    probabilities[16] = SetCoolTime(actor, goals, 3014, 35, probabilities[16], 1)
    acts[1] = REGIST_FUNC(actor, goals, SulivanHeatUp_Act01)
    acts[2] = REGIST_FUNC(actor, goals, SulivanHeatUp_Act02)
    acts[3] = REGIST_FUNC(actor, goals, SulivanHeatUp_Act03)
    acts[4] = REGIST_FUNC(actor, goals, SulivanHeatUp_Act04)
    acts[5] = REGIST_FUNC(actor, goals, SulivanHeatUp_Act05)
    acts[6] = REGIST_FUNC(actor, goals, SulivanHeatUp_Act06)
    acts[7] = REGIST_FUNC(actor, goals, SulivanNormal_Act07)
    acts[8] = REGIST_FUNC(actor, goals, SulivanNormal_Act08)
    acts[9] = REGIST_FUNC(actor, goals, SulivanNormal_Act09)
    acts[10] = REGIST_FUNC(actor, goals, SulivanNormal_Act10)
    acts[11] = REGIST_FUNC(actor, goals, SulivanNormal_Act11)
    acts[12] = REGIST_FUNC(actor, goals, SulivanNormal_Act12)
    acts[13] = REGIST_FUNC(actor, goals, SulivanNormal_Act13)
    acts[14] = REGIST_FUNC(actor, goals, SulivanNormal_Act14)
    acts[15] = REGIST_FUNC(actor, goals, SulivanNormal_Act15)
    acts[16] = REGIST_FUNC(actor, goals, SulivanNormal_Act16)
    acts[20] = REGIST_FUNC(actor, goals, SulivanNormal_Act20)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, SulivanNormal_ActAfter_AdjustSpace), f2_local0)
end

function SulivanHeatUp_Act01(arg0, goals, _)
    local action = 3000
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SulivanHeatUp_Act02(arg0, goals, _)
    local action = 3001
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 360
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SulivanHeatUp_Act03(arg0, goals, _)
    local action = 3002
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 1.5
    local front_decision_angle = 60
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SulivanHeatUp_Act04(arg0, goals, _)
    local f6_local0 = 7.5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 7.5 - arg0:GetMapHitRadius(TARGET_SELF) + 4
    local f6_local2 = 7.5 - arg0:GetMapHitRadius(TARGET_SELF) + 8
    local f6_local3 = 0
    local f6_local4 = 0
    local f6_local5 = 2.5
    local f6_local6 = 2.5
    Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local action = 3015
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SulivanHeatUp_Act05(arg0, goals, _)
    local action = 3016
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SulivanHeatUp_Act06(arg0, goals, _)
    local action = 3017
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SulivanNormal_Act07(arg0, goals, _)
    local action = 3003
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SulivanNormal_Act08(arg0, goals, _)
    local action = 3004
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SulivanNormal_Act09(arg0, goals, _)
    local action = 3005
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SulivanNormal_Act10(arg0, goals, _)
    local action = 3006
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SulivanNormal_Act11(arg0, goals, _)
    local f13_local0 = 18.5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f13_local1 = 18.5 - arg0:GetMapHitRadius(TARGET_SELF) + 4
    local f13_local2 = 18.5 - arg0:GetMapHitRadius(TARGET_SELF) + 8
    local f13_local3 = 0
    local f13_local4 = 0
    local f13_local5 = 2.5
    local f13_local6 = 2.5
    Approach_Act_Flex(arg0, goals, f13_local0, f13_local1, f13_local2, f13_local3, f13_local4, f13_local5, f13_local6)
    local action = 3007
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SulivanNormal_Act12(arg0, goals, _)
    local action = 3009
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SulivanNormal_Act13(arg0, goals, _)
    local f15_local0 = 25 - arg0:GetMapHitRadius(TARGET_SELF)
    local f15_local1 = 25 - arg0:GetMapHitRadius(TARGET_SELF) + 4
    local f15_local2 = 25 - arg0:GetMapHitRadius(TARGET_SELF) + 8
    local f15_local3 = 0
    local f15_local4 = 0
    local f15_local5 = 2.5
    local f15_local6 = 2.5
    Approach_Act_Flex(arg0, goals, f15_local0, f15_local1, f15_local2, f15_local3, f15_local4, f15_local5, f15_local6)
    local action = 3011
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SulivanNormal_Act14(arg0, goals, _)
    local action = 3012
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SulivanNormal_Act15(arg0, goals, _)
    local action = 3013
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SulivanNormal_Act16(arg0, goals, _)
    local f18_local0 = 6 - arg0:GetMapHitRadius(TARGET_SELF)
    local f18_local1 = 6 - arg0:GetMapHitRadius(TARGET_SELF) + 4
    local f18_local2 = 6 - arg0:GetMapHitRadius(TARGET_SELF) + 8
    local f18_local3 = 0
    local f18_local4 = 0
    local f18_local5 = 2.5
    local f18_local6 = 2.5
    Approach_Act_Flex(arg0, goals, f18_local0, f18_local1, f18_local2, f18_local3, f18_local4, f18_local5, f18_local6)
    local action = 3014
    local success_distance = 999 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SulivanNormal_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 30)
    GetWellSpace_Odds = 50
    return GetWellSpace_Odds
end

function SulivanHeatUp_ActAfter_AdjustSpace(_, _, _)
    return 0
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, _, _)
    return false
end
