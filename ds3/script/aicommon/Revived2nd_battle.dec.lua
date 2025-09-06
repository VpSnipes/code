RegisterTableGoal(GOAL_Revived2nd_122000_Battle, "GOAL_Revived2nd_122000_Battle")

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
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
        probabilities[20] = 30
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) and distance < 2.5 then
        probabilities[1] = 70
        probabilities[20] = 30
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) and distance < 2.5 then
        probabilities[6] = 70
        probabilities[20] = 30
    elseif distance >= 8 then
        probabilities[1] = 15
        probabilities[2] = 10
        probabilities[3] = 10
        probabilities[4] = 15
        probabilities[5] = 50
    else
        probabilities[1] = 30
        probabilities[2] = 20
        probabilities[3] = 25
        probabilities[4] = 25
        probabilities[5] = 0
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 10, probabilities[1], 1)
    probabilities[2] = SetCoolTime(actor, goals, 3002, 10, probabilities[2], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3003, 10, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3004, 10, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3005, 10, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3001, 10, probabilities[6], 1)
    acts[1] = REGIST_FUNC(actor, goals, Revived2nd_122000_Act01)
    acts[2] = REGIST_FUNC(actor, goals, Revived2nd_122000_Act02)
    acts[3] = REGIST_FUNC(actor, goals, Revived2nd_122000_Act03)
    acts[4] = REGIST_FUNC(actor, goals, Revived2nd_122000_Act04)
    acts[5] = REGIST_FUNC(actor, goals, Revived2nd_122000_Act05)
    acts[6] = REGIST_FUNC(actor, goals, Revived2nd_122000_Act06)
    acts[20] = REGIST_FUNC(actor, goals, Revived2nd_122000_Act20)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, Revived2nd_122000_ActAfter_AdjustSpace), f2_local0)
end

function Revived2nd_122000_Act01(arg0, goals, _)
    local f3_local0 = 3.2 - arg0:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 3.2 - arg0:GetMapHitRadius(TARGET_SELF) + 99
    local f3_local2 = 3.2 - arg0:GetMapHitRadius(TARGET_SELF) + 99
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 5
    local f3_local6 = 5
    Approach_Act_Flex(arg0, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action = 3000
    local f3_local7 = 3001
    local success_distance = 3.1 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local f3_local8 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) < 30 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f3_local8, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, f3_local8, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function Revived2nd_122000_Act02(arg0, goals, _)
    local f4_local0 = 3.2 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 3.2 - arg0:GetMapHitRadius(TARGET_SELF) + 99
    local f4_local2 = 3.2 - arg0:GetMapHitRadius(TARGET_SELF) + 99
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 5
    local f4_local6 = 5
    Approach_Act_Flex(arg0, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local f4_local7 = 3002
    local f4_local8 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local9 = 0
    local f4_local10 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f4_local7, TARGET_ENE_0, f4_local8, f4_local9, f4_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function Revived2nd_122000_Act03(arg0, goals, _)
    local f5_local0 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF) + 99
    local f5_local2 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF) + 99
    local f5_local3 = 0
    local f5_local4 = 0
    local f5_local5 = 5
    local f5_local6 = 5
    Approach_Act_Flex(arg0, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local f5_local7 = 3003
    local f5_local8 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local9 = 0
    local f5_local10 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f5_local7, TARGET_ENE_0, f5_local8, f5_local9, f5_local10, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Revived2nd_122000_Act04(actor, goals, _)
    local f6_local0 = 2.1 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 2.1 - actor:GetMapHitRadius(TARGET_SELF) + 99
    local f6_local2 = 2.1 - actor:GetMapHitRadius(TARGET_SELF) + 99
    local f6_local3 = 70
    local f6_local4 = 0
    local f6_local5 = 5
    local f6_local6 = 5
    Approach_Act_Flex(actor, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local f6_local7 = 3004
    local f6_local8 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local9 = 0
    local f6_local10 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f6_local7, TARGET_ENE_0, f6_local8, f6_local9, f6_local10, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function Revived2nd_122000_Act05(arg0, goals, _)
    local f7_local0 = 9.8 - arg0:GetMapHitRadius(TARGET_SELF)
    local f7_local1 = 9.8 - arg0:GetMapHitRadius(TARGET_SELF) + 99
    local f7_local2 = 9.8 - arg0:GetMapHitRadius(TARGET_SELF) + 99
    local f7_local3 = 0
    local f7_local4 = 0
    local f7_local5 = 5
    local f7_local6 = 5
    Approach_Act_Flex(arg0, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local f7_local7 = 3005
    local f7_local8 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local f7_local9 = 0
    local f7_local10 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f7_local7, TARGET_ENE_0, f7_local8, f7_local9, f7_local10, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Revived2nd_122000_Act06(arg0, goals, _)
    local f8_local0 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF)
    local f8_local1 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF) + 99
    local f8_local2 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF) + 99
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 5
    local f8_local6 = 5
    Approach_Act_Flex(arg0, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local f8_local7 = 3001
    local f8_local8 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local f8_local9 = 0
    local f8_local10 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local7, TARGET_ENE_0, f8_local8, f8_local9, f8_local10, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function Revived2nd_122000_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 30)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end
