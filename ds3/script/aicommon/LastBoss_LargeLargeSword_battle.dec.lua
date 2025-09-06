RegisterTableGoal(GOAL_LastBoss_LargeLargeSword_Battle, "LastBoss_LargeLargeSword")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_LastBoss_LargeLargeSword_Battle, true)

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
    if distance >= 15 then
        if InsideDir(actor, goals, 0, 120) then
            probabilities[1] = 10
            probabilities[2] = 10
            probabilities[3] = 10
            probabilities[4] = 10
            probabilities[5] = 10
            probabilities[6] = 10
            probabilities[7] = 10
            probabilities[8] = 10
            probabilities[9] = 10
            probabilities[10] = 10
            probabilities[11] = 10
            probabilities[12] = 10
        else
            probabilities[20] = 40
        end
    elseif distance >= 10 then
        if InsideDir(actor, goals, 0, 120) then
            probabilities[1] = 10
            probabilities[2] = 10
            probabilities[3] = 10
            probabilities[6] = 10
            probabilities[8] = 10
            probabilities[9] = 10
            probabilities[10] = 10
            probabilities[11] = 10
            probabilities[12] = 10
        else
            probabilities[20] = 40
        end
    elseif distance >= 6 then
        if InsideDir(actor, goals, 0, 120) then
            probabilities[1] = 10
            probabilities[2] = 10
            probabilities[3] = 10
            probabilities[6] = 10
            probabilities[8] = 10
            probabilities[11] = 10
            probabilities[12] = 10
        else
            probabilities[20] = 40
        end
    elseif distance >= 3.5 then
        if InsideDir(actor, goals, 0, 120) then
            probabilities[1] = 10
            probabilities[2] = 10
            probabilities[3] = 10
            probabilities[6] = 10
            probabilities[8] = 10
            probabilities[11] = 10
            probabilities[12] = 10
        else
            probabilities[20] = 40
        end
    elseif distance >= 1.5 then
        if InsideDir(actor, goals, 0, 120) then
            probabilities[1] = 10
            probabilities[2] = 10
            probabilities[3] = 10
            probabilities[6] = 10
            probabilities[7] = 10
            probabilities[8] = 10
            probabilities[11] = 10
            probabilities[12] = 10
        else
            probabilities[20] = 40
        end
    elseif InsideDir(actor, goals, 0, 90) then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 10
        probabilities[6] = 10
        probabilities[7] = 10
        probabilities[11] = 10
        probabilities[12] = 10
    elseif InsideDir(actor, goals, 90, 90) then
        probabilities[4] = 75
        probabilities[20] = 25
    elseif InsideDir(actor, goals, -90, 90) then
        probabilities[5] = 75
        probabilities[20] = 25
    else
        probabilities[20] = 100
    end
    acts[1] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act01)
    acts[2] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act02)
    acts[3] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act03)
    acts[4] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act04)
    acts[5] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act05)
    acts[6] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act06)
    acts[7] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act07)
    acts[8] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act08)
    acts[9] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act09)
    acts[10] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act10)
    acts[11] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act11)
    acts[12] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act12)
    acts[20] = REGIST_FUNC(actor, goals, LastBoss_LargeLargeSword_Act20)
    Common_Battle_Activate(actor, goals, probabilities, acts, 0, f2_local0)
end

function LastBoss_LargeLargeSword_Act01(arg0, goals, _)
    local f3_local0 = 5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 5 - arg0:GetMapHitRadius(TARGET_SELF) + 1.5
    local f3_local2 = 5 - arg0:GetMapHitRadius(TARGET_SELF) + 3
    local f3_local3 = 50
    local f3_local4 = 0
    local f3_local5 = 5
    local f3_local6 = 5
    Approach_Act_Flex(arg0, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action = 3000
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act02(arg0, goals, _)
    local f4_local0 = 5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 5 - arg0:GetMapHitRadius(TARGET_SELF) + 1.5
    local f4_local2 = 5 - arg0:GetMapHitRadius(TARGET_SELF) + 3
    local f4_local3 = 50
    local f4_local4 = 0
    local f4_local5 = 5
    local f4_local6 = 5
    Approach_Act_Flex(arg0, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local action = 3001
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act03(arg0, goals, _)
    local f5_local0 = 9 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 9 - arg0:GetMapHitRadius(TARGET_SELF) + 1.5
    local f5_local2 = 9 - arg0:GetMapHitRadius(TARGET_SELF) + 3
    local f5_local3 = 50
    local f5_local4 = 0
    local f5_local5 = 5
    local f5_local6 = 5
    Approach_Act_Flex(arg0, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local action = 3002
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act04(arg0, goals, _)
    local action = 3003
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act05(arg0, goals, _)
    local action = 3004
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act06(arg0, goals, _)
    local f8_local0 = 2 - arg0:GetMapHitRadius(TARGET_SELF)
    local f8_local1 = 2 - arg0:GetMapHitRadius(TARGET_SELF) + 1.5
    local f8_local2 = 2 - arg0:GetMapHitRadius(TARGET_SELF) + 3
    local f8_local3 = 50
    local f8_local4 = 0
    local f8_local5 = 5
    local f8_local6 = 5
    Approach_Act_Flex(arg0, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local action = 3005
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act07(arg0, goals, _)
    local f9_local0 = 5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 5 - arg0:GetMapHitRadius(TARGET_SELF) + 1.5
    local f9_local2 = 5 - arg0:GetMapHitRadius(TARGET_SELF) + 3
    local f9_local3 = 50
    local f9_local4 = 0
    local f9_local5 = 5
    local f9_local6 = 5
    Approach_Act_Flex(arg0, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local action = 3007
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act08(arg0, goals, _)
    local action = 3008
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act09(arg0, goals, _)
    local f11_local0 = 12 - arg0:GetMapHitRadius(TARGET_SELF)
    local f11_local1 = 12 - arg0:GetMapHitRadius(TARGET_SELF) + 1.5
    local f11_local2 = 12 - arg0:GetMapHitRadius(TARGET_SELF) + 3
    local f11_local3 = 50
    local f11_local4 = 0
    local f11_local5 = 5
    local f11_local6 = 5
    Approach_Act_Flex(arg0, goals, f11_local0, f11_local1, f11_local2, f11_local3, f11_local4, f11_local5, f11_local6)
    local action = 3010
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act10(arg0, goals, _)
    local f12_local0 = 13 - arg0:GetMapHitRadius(TARGET_SELF)
    local f12_local1 = 13 - arg0:GetMapHitRadius(TARGET_SELF) + 1.5
    local f12_local2 = 13 - arg0:GetMapHitRadius(TARGET_SELF) + 3
    local f12_local3 = 50
    local f12_local4 = 0
    local f12_local5 = 5
    local f12_local6 = 5
    Approach_Act_Flex(arg0, goals, f12_local0, f12_local1, f12_local2, f12_local3, f12_local4, f12_local5, f12_local6)
    local action = 3011
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act11(arg0, goals, _)
    local f13_local0 = 5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f13_local1 = 5 - arg0:GetMapHitRadius(TARGET_SELF) + 1.5
    local f13_local2 = 5 - arg0:GetMapHitRadius(TARGET_SELF) + 3
    local f13_local3 = 50
    local f13_local4 = 0
    local f13_local5 = 5
    local f13_local6 = 5
    Approach_Act_Flex(arg0, goals, f13_local0, f13_local1, f13_local2, f13_local3, f13_local4, f13_local5, f13_local6)
    local action = 3012
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act12(arg0, goals, _)
    local f14_local0 = 5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f14_local1 = 5 - arg0:GetMapHitRadius(TARGET_SELF) + 1.5
    local f14_local2 = 5 - arg0:GetMapHitRadius(TARGET_SELF) + 3
    local f14_local3 = 50
    local f14_local4 = 0
    local f14_local5 = 5
    local f14_local6 = 5
    Approach_Act_Flex(arg0, goals, f14_local0, f14_local1, f14_local2, f14_local3, f14_local4, f14_local5, f14_local6)
    local action = 3013
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    return 0
end

function LastBoss_LargeLargeSword_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 60)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, _, _)
    return false
end
