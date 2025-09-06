RegisterTableGoal(GOAL_DragonAngel_209000_Battle, "DragonAngelBattle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_DragonAngel_209000_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 4 + 1)
    actor:SetStringIndexedNumber("Dist_BackStep", 3.8 + 1)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    local distance = actor:GetDist(TARGET_ENE_0)
    if actor:GetHpRate(TARGET_SELF) <= 0.7 then
        probabilities[10] = 100
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) and distance <= 2 then
        probabilities[12] = 40
        probabilities[20] = 20
        probabilities[22] = 40
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) and distance <= 5 then
        probabilities[12] = 40
        probabilities[20] = 40
        probabilities[22] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) and distance <= 5 then
        probabilities[11] = 15
        probabilities[12] = 10
        probabilities[13] = 40
        probabilities[20] = 15
        probabilities[22] = 20
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) and distance <= 5 then
        probabilities[11] = 15
        probabilities[12] = 10
        probabilities[14] = 40
        probabilities[20] = 15
        probabilities[22] = 20
    elseif InsideDir(actor, goals, 180, 270) then
        probabilities[20] = 100
    elseif distance >= 15 then
        probabilities[1] = 15
        probabilities[2] = 15
        probabilities[3] = 10
        probabilities[5] = 10
        probabilities[6] = 10
        probabilities[8] = 20
        probabilities[21] = 20
    elseif distance >= 10 then
        probabilities[1] = 20
        probabilities[2] = 10
        probabilities[3] = 10
        probabilities[5] = 20
        probabilities[6] = 10
        probabilities[8] = 15
        probabilities[21] = 15
    elseif distance >= 5 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[5] = 20
        probabilities[6] = 10
        probabilities[7] = 10
        probabilities[8] = 10
        probabilities[9] = 20
        probabilities[11] = 10
    elseif distance >= 3.5 then
        probabilities[1] = 15
        probabilities[2] = 15
        probabilities[4] = 15
        probabilities[6] = 15
        probabilities[7] = 10
        probabilities[9] = 15
        probabilities[11] = 15
    else
        probabilities[7] = 25
        probabilities[8] = 15
        probabilities[9] = 15
        probabilities[11] = 30
        probabilities[22] = 15
    end
    probabilities[8] = SetCoolTime(actor, goals, 3008, 5, probabilities[8], 0)
    probabilities[9] = SetCoolTime(actor, goals, 3009, 20, probabilities[9], 0)
    probabilities[22] = SetCoolTime(actor, goals, 6001, 5, probabilities[22], 1)
    acts[1] = REGIST_FUNC(actor, goals, DragonAngel_Act01)
    acts[2] = REGIST_FUNC(actor, goals, DragonAngel_Act02)
    acts[3] = REGIST_FUNC(actor, goals, DragonAngel_Act03)
    acts[4] = REGIST_FUNC(actor, goals, DragonAngel_Act04)
    acts[5] = REGIST_FUNC(actor, goals, DragonAngel_Act05)
    acts[6] = REGIST_FUNC(actor, goals, DragonAngel_Act06)
    acts[7] = REGIST_FUNC(actor, goals, DragonAngel_Act07)
    acts[8] = REGIST_FUNC(actor, goals, DragonAngel_Act08)
    acts[9] = REGIST_FUNC(actor, goals, DragonAngel_Act09)
    acts[10] = REGIST_FUNC(actor, goals, DragonAngel_Act10)
    acts[11] = REGIST_FUNC(actor, goals, DragonAngel_Act11)
    acts[12] = REGIST_FUNC(actor, goals, DragonAngel_Act12)
    acts[13] = REGIST_FUNC(actor, goals, DragonAngel_Act13)
    acts[14] = REGIST_FUNC(actor, goals, DragonAngel_Act14)
    acts[20] = REGIST_FUNC(actor, goals, DragonAngel_Act20)
    acts[21] = REGIST_FUNC(actor, goals, DragonAngel_Act21)
    acts[22] = REGIST_FUNC(actor, goals, DragonAngel_Act22)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, DragonAngel_ActAfter_AdjustSpace), f2_local0)
end

function DragonAngel_Act01(arg0, goals, _)
    local f3_local0 = 8.9 - arg0:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 8.9 - arg0:GetMapHitRadius(TARGET_SELF) + 998
    local f3_local2 = 8.9 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 5
    local f3_local6 = 5
    Approach_Act_Flex(arg0, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action = 3000
    local f3_local7 = 3006
    local success_distance0 = 8.4 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local success_distance1 = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 30 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, success_distance1, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act02(arg0, goals, _)
    local f4_local0 = 11.9 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 11.9 - arg0:GetMapHitRadius(TARGET_SELF) + 998
    local f4_local2 = 11.9 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 5
    local f4_local6 = 5
    Approach_Act_Flex(arg0, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local action = 3001
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act03(arg0, goals, _)
    local f5_local0 = 19.3 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 19.3 - arg0:GetMapHitRadius(TARGET_SELF) + 998
    local f5_local2 = 19.3 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f5_local3 = 0
    local f5_local4 = 0
    local f5_local5 = 5
    local f5_local6 = 5
    Approach_Act_Flex(arg0, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local action = 3002
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act04(arg0, goals, _)
    local f6_local0 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF) + 998
    local f6_local2 = 3.1 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f6_local3 = 0
    local f6_local4 = 0
    local f6_local5 = 5
    local f6_local6 = 5
    Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local action = 3003
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act05(arg0, goals, _)
    local f7_local0 = 10.5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f7_local1 = 10.5 - arg0:GetMapHitRadius(TARGET_SELF) + 998
    local f7_local2 = 10.5 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f7_local3 = 0
    local f7_local4 = 0
    local f7_local5 = 5
    local f7_local6 = 5
    Approach_Act_Flex(arg0, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local action = 3004
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act06(arg0, goals, _)
    local f8_local0 = 15.1 - arg0:GetMapHitRadius(TARGET_SELF)
    local f8_local1 = 15.1 - arg0:GetMapHitRadius(TARGET_SELF) + 998
    local f8_local2 = 15.1 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 5
    local f8_local6 = 5
    Approach_Act_Flex(arg0, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local action = 3005
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act07(arg0, goals, _)
    local f9_local0 = 3.6 - arg0:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 3.6 - arg0:GetMapHitRadius(TARGET_SELF) + 998
    local f9_local2 = 3.6 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f9_local3 = 0
    local f9_local4 = 0
    local f9_local5 = 5
    local f9_local6 = 5
    Approach_Act_Flex(arg0, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local action = 3007
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act08(actor, goals, _)
    local random = actor:GetRandam_Int(-99 - actor:GetMapHitRadius(TARGET_SELF), 11.6 - actor:GetMapHitRadius(TARGET_SELF))
    local f10_local0 = 11.6 - actor:GetMapHitRadius(TARGET_SELF) + 998
    local f10_local1 = 11.6 - actor:GetMapHitRadius(TARGET_SELF) + 999
    local f10_local2 = 0
    local f10_local3 = 0
    local f10_local4 = 5
    local f10_local5 = 5
    Approach_Act_Flex(actor, goals, random, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5)
    local action = 3008
    local success_distance = 10 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act09(actor, goals, _)
    local action = 3009
    local f11_local0 = 3005
    local f11_local1 = 3006
    local f11_local2 = 3007
    local success_distance0 = 15.1 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local success_distance1 = 8.4 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local success_distance2 = 3.6 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 10 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f11_local0, TARGET_ENE_0, 999)
    elseif random <= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f11_local1, TARGET_ENE_0, 999)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance2, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f11_local2, TARGET_ENE_0, 999)
    end
    return 0
end

function DragonAngel_Act10(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 1500, TARGET_ENE_0, 999, 0, 0, 0, 0)
    return 0
end

function DragonAngel_Act11(actor, goals, _)
    local action = 3010
    local success_distance = 10 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    return 0
end

function DragonAngel_Act12(arg0, goals, _)
    local action = 3008
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act13(arg0, goals, _)
    local action = 3000
    local f15_local0 = 3006
    local success_distance0 = 8.4 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local success_distance1 = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 30 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local0, TARGET_ENE_0, success_distance1, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act14(arg0, goals, _)
    local action = 3007
    local success_distance = 10 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 45)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngel_Act21(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, arg0:GetRandam_Float(3, 4), TARGET_ENE_0, 10, TARGET_SELF, true, -1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function DragonAngel_Act22(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_SpinStep, 2.5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, arg0:GetStringIndexedNumber("Dist_BackStep"))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function DragonAngel_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_DragonAngel_209000_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, arg1, goals)
    if arg1:IsInterupt(INTERUPT_Damaged) then
        if arg1:GetRandam_Int(1, 100) <= 25 and arg1:GetAttackPassedTime(3009) >= 30 then
            goals:ClearSubGoal()
            DragonAngel_Act09(arg1, goals, paramTbl)
            return true
        else
            return false
        end
    else
        return false
    end
end

RegisterTableGoal(GOAL_DragonAngel_209000_AfterAttackAct, "GOAL_DragonAngel_209000_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_DragonAngel_209000_AfterAttackAct, true)

Goal.Activate = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    actor:SetStringIndexedNumber("DistMin_AAA", -999)
    actor:SetStringIndexedNumber("DistMax_AAA", 10)
    actor:SetStringIndexedNumber("BaseDir_AAA", AI_DIR_TYPE_F)
    actor:SetStringIndexedNumber("Angle_AAA", 360)
    actor:SetStringIndexedNumber("DistMin_Inter_AAA", -99)
    actor:SetStringIndexedNumber("DistMax_Inter_AAA", 15)
    actor:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
    actor:SetStringIndexedNumber("Ang_Inter_AAA", 360)
    if distance >= 10 then
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 10)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 90)
    elseif distance >= 5 then
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 40)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 30)
        actor:SetStringIndexedNumber("Odds_Backstep_AAA", 30)
    else
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 30)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 30)
        actor:SetStringIndexedNumber("Odds_Backstep_AAA", 40)
    end
    goals:AddSubGoal(GOAL_COMMON_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
