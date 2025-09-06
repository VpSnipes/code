RegisterTableGoal(GOAL_Gunda_511000_HU_Battle, "GundaHUBattle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Gunda_511000_HU_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 4)
    actor:SetStringIndexedNumber("Dist_BackStep", 3.8)
    actor:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 90)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 210) then
        if distance >= 5 then
            probabilities[20] = 10
        else
            probabilities[6] = 30
            probabilities[20] = 70
        end
    elseif InsideRange(actor, goals, 130, 30, -1, 6 - actor:GetMapHitRadius(TARGET_SELF)) then
        probabilities[6] = 10
        probabilities[11] = 30
        probabilities[20] = 30
    elseif InsideRange(actor, goals, -130, 30, -1, 6 - actor:GetMapHitRadius(TARGET_SELF)) then
        probabilities[6] = 10
        probabilities[10] = 20
        probabilities[20] = 30
    elseif distance >= 18 then
        probabilities[3] = 10
    elseif distance >= 15 then
        probabilities[3] = 10
        probabilities[9] = 30
    elseif distance >= 10 then
        probabilities[1] = 10
        probabilities[3] = 10
        probabilities[9] = 10
    elseif distance >= 8 then
        probabilities[1] = 30
        probabilities[9] = 20
        probabilities[8] = 10
    elseif distance >= 5 then
        probabilities[1] = 30
        probabilities[9] = 20
        probabilities[5] = 20
        probabilities[8] = 10
        probabilities[11] = 20
    elseif distance >= 1.5 then
        probabilities[5] = 20
        probabilities[6] = 10
        probabilities[8] = 10
        probabilities[10] = 30
        probabilities[11] = 20
    else
        probabilities[6] = 30
        probabilities[10] = 20
        probabilities[11] = 20
    end
    probabilities[1] = SetCoolTime(actor, goals, 3000, 8, probabilities[1], 1)
    probabilities[3] = SetCoolTime(actor, goals, 3005, 8, probabilities[3], 1)
    probabilities[4] = SetCoolTime(actor, goals, 3008, 8, probabilities[4], 1)
    probabilities[5] = SetCoolTime(actor, goals, 3009, 15, probabilities[5], 1)
    probabilities[6] = SetCoolTime(actor, goals, 3010, 10, probabilities[6], 1)
    probabilities[8] = SetCoolTime(actor, goals, 3012, 10, probabilities[8], 1)
    probabilities[9] = SetCoolTime(actor, goals, 3013, 8, probabilities[9], 1)
    probabilities[10] = SetCoolTime(actor, goals, 3014, 8, probabilities[10], 1)
    probabilities[11] = SetCoolTime(actor, goals, 3015, 8, probabilities[11], 1)
    acts[1] = REGIST_FUNC(actor, goals, GundaHUBattle_Act01)
    acts[3] = REGIST_FUNC(actor, goals, GundaHUBattle_Act03)
    acts[5] = REGIST_FUNC(actor, goals, GundaHUBattle_Act05)
    acts[6] = REGIST_FUNC(actor, goals, GundaHUBattle_Act06)
    acts[8] = REGIST_FUNC(actor, goals, GundaHUBattle_Act08)
    acts[9] = REGIST_FUNC(actor, goals, GundaHUBattle_Act09)
    acts[10] = REGIST_FUNC(actor, goals, GundaHUBattle_Act10)
    acts[11] = REGIST_FUNC(actor, goals, GundaHUBattle_Act11)
    acts[20] = REGIST_FUNC(actor, goals, GundaHUBattle_Act20)
    acts[40] = REGIST_FUNC(actor, goals, GundaHUBattle_Act40)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, GundaHUBattle_ActAfter_AdjustSpace), f2_local0)
end

function GundaHUBattle_Act01(actor, goals, _)
    local f3_local0 = 10.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 10.5 - actor:GetMapHitRadius(TARGET_SELF) + 999
    local f3_local2 = 10.5 - actor:GetMapHitRadius(TARGET_SELF) + 999
    local f3_local3 = 0
    local f3_local4 = 0
    local f3_local5 = 2
    local f3_local6 = 4
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action0 = 3000
    local action1 = 3001
    local f3_local7 = 3003
    local success_distance0 = 5 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local success_distance1 = 12.5 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f3_local8 = 12 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, f3_local8)
    GetWellSpace_Odds = 80
    return GetWellSpace_Odds
end

function GundaHUBattle_Act03(arg0, goals, _)
    local f4_local0 = 25.5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 25.5 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f4_local2 = 25.5 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f4_local3 = 0
    local f4_local4 = 0
    local f4_local5 = 2
    local f4_local6 = 4
    Approach_Act_Flex(arg0, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local action = 3005
    local f4_local7 = 3006
    local success_distance = 16.5 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local f4_local8 = 12 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 25 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f4_local8, turn_time_before, front_decision_angle)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local7, TARGET_ENE_0, f4_local8)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GundaHUBattle_Act04(actor, _, _)
    actor:GetRandam_Int(1, 100)
    GetWellSpace_Odds = 50
    return GetWellSpace_Odds
end

function GundaHUBattle_Act05(arg0, goals, _)
    local f6_local0 = 11 - arg0:GetMapHitRadius(TARGET_SELF) - 1
    local f6_local1 = 11 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f6_local2 = 11 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f6_local3 = 0
    local f6_local4 = 0
    local f6_local5 = 2.5
    local f6_local6 = 5
    Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local f6_local7 = 3009
    local f6_local8 = 12 - arg0:GetMapHitRadius(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f6_local7, TARGET_ENE_0, f6_local8, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function GundaHUBattle_Act06(arg0, goals, _)
    local f7_local0 = 3010
    local f7_local1 = 12 - arg0:GetMapHitRadius(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f7_local0, TARGET_ENE_0, f7_local1, 0, 0)
    GetWellSpace_Odds = 50
    return GetWellSpace_Odds
end

function GundaHUBattle_Act08(arg0, goals, _)
    local f8_local0 = 14 - arg0:GetMapHitRadius(TARGET_SELF) - 1
    local f8_local1 = 14 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f8_local2 = 14 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f8_local3 = 0
    local f8_local4 = 0
    local f8_local5 = 3
    local f8_local6 = nil
    Approach_Act_Flex(arg0, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local f8_local7 = 3012
    local f8_local8 = 12 - arg0:GetMapHitRadius(TARGET_SELF)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f8_local7, TARGET_ENE_0, f8_local8, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GundaHUBattle_Act09(arg0, goals, _)
    local f9_local0 = 15.5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 15.5 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f9_local2 = 15.5 - arg0:GetMapHitRadius(TARGET_SELF) + 999
    local f9_local3 = 0
    local f9_local4 = 0
    local f9_local5 = 2
    local f9_local6 = 4
    Approach_Act_Flex(arg0, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local action0 = 3013
    local action1 = 3003
    local f9_local7 = 3004
    local success_distance0 = 12.5 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local success_distance1 = 14.5 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local f9_local8 = 12 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f9_local8)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f9_local7, TARGET_ENE_0, f9_local8)
    end
    GetWellSpace_Odds = 80
    return GetWellSpace_Odds
end

function GundaHUBattle_Act10(actor, goals, _)
    local action = 3014
    local f10_local0 = 3004
    local success_distance = 14.5 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f10_local1 = 12 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f10_local0, TARGET_ENE_0, f10_local1)
    GetWellSpace_Odds = 80
    return GetWellSpace_Odds
end

function GundaHUBattle_Act11(actor, goals, _)
    local f11_local0 = 3015
    local f11_local1 = 12 - actor:GetMapHitRadius(TARGET_SELF)
    local f11_local2 = 0
    local f11_local3 = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f11_local0, TARGET_ENE_0, f11_local1, f11_local2, f11_local3)
    GetWellSpace_Odds = 80
    return GetWellSpace_Odds
end

function GundaHUBattle_Act20(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, arg0:GetRandam_Int(15, 90))
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GundaHUBattle_Act40(arg0, goals, _)
    local action0 = 3015
    local action1 = 3008
    local success_distance = 12 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function GundaHUBattle_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_Gunda_511000_HU_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Interrupt = function (_, actor, goals)
    if actor:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        actor:GetDist(TARGET_ENE_0)
        if actor:GetSpecialEffectActivateInterruptType(0) == 90 then
            actor:DeleteObserveSpecialEffectAttribute(TARGET_ENE_0, 90)
            goals:ClearSubGoal()
            actor:Replaning()
            return true
        end
    end
end

RegisterTableGoal(GOAL_Gunda_511000_HU_AfterAttackAct, "GOAL_Gunda_511000_HU_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Gunda_511000_HU_AfterAttackAct, true)

Goal.Activate = function (_, actor, goals)
    if actor:HasSpecialEffectId(TARGET_SELF, 5404) == true then
        local distance = actor:GetDist(TARGET_ENE_0)
        actor:GetToTargetAngle(TARGET_ENE_0)
        actor:SetStringIndexedNumber("DistMin_AAA", 0)
        actor:SetStringIndexedNumber("DistMax_AAA", 25)
        actor:SetStringIndexedNumber("BaseDir_AAA", AI_DIR_TYPE_F)
        actor:SetStringIndexedNumber("Angle_AAA", 180)
        actor:SetStringIndexedNumber("DistMin_Inter_AAA", 0)
        actor:SetStringIndexedNumber("DistMax_Inter_AAA", 35)
        actor:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
        actor:SetStringIndexedNumber("Ang_Inter_AAA", 180)
        if distance >= 10 then
            actor:SetStringIndexedNumber("Odds_NoAct_AAA", 0)
            actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 20)
            actor:SetStringIndexedNumber("Odds_Back_AAA", 0)
            actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 0)
        elseif distance >= 5 then
            actor:SetStringIndexedNumber("Odds_NoAct_AAA", 0)
            actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 30)
            actor:SetStringIndexedNumber("Odds_Back_AAA", 0)
            actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 0)
        elseif distance >= 2 then
            actor:SetStringIndexedNumber("Odds_NoAct_AAA", 0)
            actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 30)
            actor:SetStringIndexedNumber("Odds_Back_AAA", 10)
            actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 0)
        else
            actor:SetStringIndexedNumber("Odds_NoAct_AAA", 0)
            actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 10)
            actor:SetStringIndexedNumber("Odds_Back_AAA", 10)
            actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 0)
        end
        goals:AddSubGoal(GOAL_COMMON_AfterAttackAct, 10)
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
