RegisterTableGoal(GOAL_LastBoss_Magician_Battle, "LastBoss_Magician")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_LastBoss_Magician_Battle, true)

Goal.Initialize = function (_, _, _, _)
end

Goal.Activate = function (_, actor, goals)
    Init_Pseudo_Global(actor, goals)
    actor:SetStringIndexedNumber("Dist_SideStep", 7)
    actor:SetStringIndexedNumber("Dist_BackStep", 7)
    local probabilities = {}
    local acts = {}
    local f2_local0 = {}
    Common_Clear_Param(probabilities, acts, f2_local0)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f2_local1 = nil
    if actor:GetHpRate(TARGET_SELF) <= 0.3 then
        f2_local1 = 2
    else
        f2_local1 = 1
    end
    local f2_local2 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 103581000) then
        f2_local2 = 0
    else
        f2_local2 = 1
    end
    local random = nil
    local f2_local3 = nil
    if actor:GetNumber(2) >= 150 then
        random = actor:GetRandam_Int(100, 120)
        f2_local3 = 50 * f2_local1
    elseif actor:GetNumber(2) >= 100 then
        random = actor:GetRandam_Int(90, 120)
        f2_local3 = 40 * f2_local1
    elseif actor:GetNumber(2) >= 75 then
        random = actor:GetRandam_Int(60, 120)
        f2_local3 = 30 * f2_local1
    elseif actor:GetNumber(2) >= 50 then
        random = actor:GetRandam_Int(10, 110)
        f2_local3 = 10 * f2_local1
    else
        random = actor:GetRandam_Int(1, 10)
        f2_local3 = 0
    end
    local f2_local4 = nil
    if not not actor:HasSpecialEffectId(TARGET_SELF, 12118) or not not actor:HasSpecialEffectId(TARGET_SELF, 12116) or not not actor:HasSpecialEffectId(TARGET_SELF, 12117) or actor:HasSpecialEffectId(TARGET_SELF, 12120) then
        f2_local4 = 0
    else
        f2_local4 = 1
    end
    local f2_local5 = nil
    local f2_local6 = nil
    local f2_local7 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 12120) then
        f2_local5 = 1.5
        f2_local6 = 1
        f2_local7 = 2
    else
        f2_local5 = 1
        f2_local6 = 1.7
        f2_local7 = 1
    end
    local f2_local8 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 12125) then
        f2_local8 = 1
    else
        f2_local8 = 20
    end
    local f2_local9 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 12126) then
        f2_local9 = 1
    else
        f2_local9 = 20
    end
    if random >= 100 then
        probabilities[30] = 100 * f2_local5
        probabilities[31] = 100 * f2_local6 * f2_local8
        probabilities[32] = 100 * f2_local7 * f2_local9
    elseif distance >= 15 then
        probabilities[1] = 40
        probabilities[2] = 10
        probabilities[3] = 30 * f2_local4
        probabilities[4] = 0 * f2_local2
        probabilities[5] = 20 * f2_local3 * f2_local2
    elseif distance >= 10 then
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 40 * f2_local4
        probabilities[4] = 0 * f2_local2
        probabilities[5] = 20 * f2_local3 * f2_local2
    elseif distance >= 5 then
        probabilities[1] = 10
        probabilities[2] = 30
        probabilities[3] = 45 * f2_local4
        probabilities[4] = 5 * f2_local2
        probabilities[5] = 10 * f2_local3 * f2_local2
    else
        probabilities[1] = 5
        probabilities[2] = 15
        probabilities[3] = 45 * f2_local4
        probabilities[4] = 25 * f2_local2
        probabilities[5] = 10 * f2_local3 * f2_local2
    end
    probabilities[3] = SetCoolTime(actor, goals, 3003, 30, probabilities[3], 0)
    probabilities[4] = SetCoolTime(actor, goals, 3004, 8, probabilities[4], 0)
    probabilities[5] = SetCoolTime(actor, goals, 3009, 20, probabilities[5], 0)
    acts[1] = REGIST_FUNC(actor, goals, LastBoss_Magician_Act01)
    acts[2] = REGIST_FUNC(actor, goals, LastBoss_Magician_Act02)
    acts[3] = REGIST_FUNC(actor, goals, LastBoss_Magician_Act03)
    acts[4] = REGIST_FUNC(actor, goals, LastBoss_Magician_Act04)
    acts[5] = REGIST_FUNC(actor, goals, LastBoss_Magician_Act05)
    acts[20] = REGIST_FUNC(actor, goals, LastBoss_Magician_Act20)
    acts[30] = REGIST_FUNC(actor, goals, LastBoss_Magician_Act30)
    acts[31] = REGIST_FUNC(actor, goals, LastBoss_Magician_Act31)
    acts[32] = REGIST_FUNC(actor, goals, LastBoss_Magician_Act32)
    acts[33] = REGIST_FUNC(actor, goals, LastBoss_Magician_Act33)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, LastBoss528000_ActAfter_AdjustSpace), f2_local0)
end

function LastBoss_Magician_Act01(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f3_local0 = 30 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 30 - actor:GetMapHitRadius(TARGET_SELF) + 5
    local f3_local2 = 999
    local f3_local3 = 100
    local f3_local4 = 0
    local f3_local5 = 3
    local f3_local6 = 5
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local f3_local7 = 100 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f3_local8 = nil
    local f3_local9 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 103581000) then
        f3_local8 = 10
        f3_local9 = 0
    else
        f3_local8 = 1
        f3_local9 = 1
    end
    if distance <= 12 - actor:GetMapHitRadius(TARGET_SELF) then
        if random0 <= 30 then
            actor:SetNumber(2, actor:GetNumber(2) + 8 * f3_local8)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, f3_local7, turn_time_before, front_decision_angle)
        else
            actor:SetNumber(2, actor:GetNumber(2) + 15 * f3_local8)
            if random1 <= 30 then
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, 30 - actor:GetMapHitRadius(TARGET_SELF))
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, f3_local7)
            else
                goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 12 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, f3_local7)
            end
        end
    elseif random0 <= 30 then
        actor:SetNumber(2, actor:GetNumber(2) + 8 * f3_local8)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, f3_local7, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 15 * f3_local8)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, 30 - actor:GetMapHitRadius(TARGET_SELF))
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, f3_local7)
    end
    GetWellSpace_Odds = 100 * f3_local9
    return GetWellSpace_Odds
end

function LastBoss_Magician_Act02(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = 12 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 12 - actor:GetMapHitRadius(TARGET_SELF) + 4
    local f4_local2 = 999
    local f4_local3 = 100
    local f4_local4 = 0
    local f4_local5 = 3
    local f4_local6 = 5
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local f4_local7 = 100 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f4_local8 = nil
    local f4_local9 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 103581000) then
        f4_local8 = 10
        f4_local9 = 0
    else
        f4_local8 = 1
        f4_local9 = 1
    end
    if distance <= 3 then
        actor:SetNumber(2, actor:GetNumber(2) + 8 * f4_local8)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 6001, TARGET_ENE_0, 12 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, f4_local7)
    elseif distance <= 10 then
        if random0 <= 65 then
            actor:SetNumber(2, actor:GetNumber(2) + 8 * f4_local8)
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, f4_local7, turn_time_before, front_decision_angle)
        else
            actor:SetNumber(2, actor:GetNumber(2) + 15 * f4_local8)
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3001, TARGET_ENE_0, 12 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, f4_local7)
        end
    elseif random0 <= 30 then
        actor:SetNumber(2, actor:GetNumber(2) + 8 * f4_local8)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, f4_local7, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 15 * f4_local8)
        if random1 <= 40 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3001, TARGET_ENE_0, 12 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, f4_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3001, TARGET_ENE_0, 30 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, f4_local7)
        end
    end
    GetWellSpace_Odds = 100 * f4_local9
    return GetWellSpace_Odds
end

function LastBoss_Magician_Act03(actor, goals, _)
    local success_distance = 100 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f5_local0 = nil
    local f5_local1 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 103581000) then
        f5_local0 = 10
        f5_local1 = 0
    else
        f5_local0 = 1
        f5_local1 = 1
    end
    actor:SetNumber(2, actor:GetNumber(2) + 30 * f5_local0)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3003, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 100 * f5_local1
    return GetWellSpace_Odds
end

function LastBoss_Magician_Act04(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f6_local0 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 5 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local f6_local2 = 999
    local f6_local3 = 100
    local f6_local4 = 0
    local f6_local5 = 3
    local f6_local6 = 5
    Approach_Act_Flex(actor, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local f6_local7 = 100 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f6_local8 = nil
    local f6_local9 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 103581000) then
        f6_local8 = 10
        f6_local9 = 0
    else
        f6_local8 = 1
        f6_local9 = 1
    end
    if distance <= 2 then
        actor:SetNumber(2, actor:GetNumber(2) + 8 * f6_local8)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 6001, TARGET_ENE_0, 12 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, f6_local7)
    elseif random0 <= 40 then
        actor:SetNumber(2, actor:GetNumber(2) + 8 * f6_local8)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, f6_local7, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 15 * f6_local8)
        if random1 <= 40 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3004, TARGET_ENE_0, 30 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, f6_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, f6_local7)
        end
    end
    GetWellSpace_Odds = 100 * f6_local9
    return GetWellSpace_Odds
end

function LastBoss_Magician_Act05(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f7_local0 = nil
    local f7_local1 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 103581000) then
        f7_local0 = 10
        f7_local1 = 0
    else
        f7_local0 = 1
        f7_local1 = 1
    end
    if distance <= 5 - actor:GetMapHitRadius(TARGET_SELF) then
        actor:SetNumber(2, actor:GetNumber(2) + 40 * f7_local0)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3004, TARGET_ENE_0, 100 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3009, TARGET_ENE_0, SuccessDist)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 40 * f7_local0)
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, SuccessDist, turn_time_before, front_decision_angle)
    end
    GetWellSpace_Odds = 100 * f7_local1
    return GetWellSpace_Odds
end

function LastBoss_Magician_Act30(actor, goals, _)
    local f8_local0 = 100 - actor:GetMapHitRadius(TARGET_SELF)
    local f8_local1 = 0
    local f8_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20000, TARGET_ENE_0, f8_local0, f8_local1, f8_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_Magician_Act31(actor, goals, _)
    local f9_local0 = 100 - actor:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 0
    local f9_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20001, TARGET_ENE_0, f9_local0, f9_local1, f9_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_Magician_Act32(actor, goals, _)
    local f10_local0 = 100 - actor:GetMapHitRadius(TARGET_SELF)
    local f10_local1 = 0
    local f10_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20002, TARGET_ENE_0, f10_local0, f10_local1, f10_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_Magician_Act33(actor, goals, _)
    local f11_local0 = 100 - actor:GetMapHitRadius(TARGET_SELF)
    local f11_local1 = 0
    local f11_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20004, TARGET_ENE_0, f11_local0, f11_local1, f11_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss528000_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_LastBoss_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    local f15_local0 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 103581000) then
        f15_local0 = 0
    else
        f15_local0 = 1
    end
    if actor:IsInterupt(INTERUPT_Shoot) then
        if distance >= 15 and random <= 50 and f15_local0 >= 1 then
            actor:SetNumber(2, actor:GetNumber(2) + 8)
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, 3000, TARGET_ENE_0, 20, 0, 0)
            return true
        elseif distance >= 5 and random <= 40 and f15_local0 >= 1 then
            actor:SetNumber(2, actor:GetNumber(2) + 8)
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, 3001, TARGET_ENE_0, 20, 0, 0)
            return true
        elseif distance >= 2 and random <= 50 and f15_local0 >= 1 then
            actor:SetNumber(2, actor:GetNumber(2) + 8)
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, 3004, TARGET_ENE_0, 20, 0, 0)
            return true
        end
    end
    return false
end
