RegisterTableGoal(GOAL_LastBoss_PiercingSword_Battle, "LastBoss_PiercingSword")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_LastBoss_PiercingSword_Battle, true)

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
    local f2_local1 = actor:GetHpRate(TARGET_SELF)
    local random = nil
    local f2_local2 = nil
    if actor:GetNumber(2) >= 150 then
        random = actor:GetRandam_Int(100, 120)
        f2_local2 = 20
    elseif actor:GetNumber(2) >= 100 then
        random = actor:GetRandam_Int(90, 120)
        f2_local2 = 10
    elseif actor:GetNumber(2) >= 75 then
        random = actor:GetRandam_Int(60, 120)
        f2_local2 = 5
    elseif actor:GetNumber(2) >= 50 then
        random = actor:GetRandam_Int(10, 110)
        f2_local2 = 1
    else
        random = actor:GetRandam_Int(1, 10)
        f2_local2 = 0
    end
    local f2_local3 = nil
    if f2_local1 >= 0.7 then
        f2_local3 = 0
    elseif f2_local1 >= 0.35 then
        f2_local3 = 2
    else
        f2_local3 = 1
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
    if actor:HasSpecialEffectId(TARGET_SELF, 12115) then
        f2_local5 = 1
        f2_local6 = 1
        f2_local7 = 3
    else
        f2_local5 = 1
        f2_local6 = 1.7
        f2_local7 = 1
    end
    local f2_local8 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 12126) then
        f2_local8 = 1
    else
        f2_local8 = 20
    end
    local f2_local9 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 12127) then
        f2_local9 = 1
    else
        f2_local9 = 20
    end
    if random >= 100 then
        probabilities[30] = 100 * f2_local5
        probabilities[32] = 100 * f2_local6 * f2_local8
        probabilities[33] = 100 * f2_local7 * f2_local9
    elseif distance >= 15 then
        probabilities[1] = 10
        probabilities[2] = 5
        probabilities[3] = 15
        probabilities[4] = 0
        probabilities[5] = 25
        probabilities[6] = 20
        probabilities[7] = 0
        probabilities[8] = 15
        probabilities[9] = 0
        probabilities[10] = 10 * f2_local4 * f2_local2 * f2_local3
    elseif distance >= 10 then
        probabilities[1] = 10
        probabilities[2] = 5
        probabilities[3] = 10
        probabilities[4] = 0
        probabilities[5] = 25
        probabilities[6] = 20
        probabilities[7] = 0
        probabilities[8] = 20
        probabilities[9] = 0
        probabilities[10] = 10 * f2_local4 * f2_local2 * f2_local3
    elseif distance >= 4.5 then
        probabilities[1] = 15
        probabilities[2] = 10
        probabilities[3] = 10
        probabilities[4] = 0
        probabilities[5] = 20
        probabilities[6] = 15
        probabilities[7] = 5 * f2_local2 / 3
        probabilities[8] = 15
        probabilities[9] = 0
        probabilities[10] = 10 * f2_local4 * f2_local2 * f2_local3
    elseif distance >= 2 then
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 10
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[6] = 10
        probabilities[7] = 15 * f2_local2 / 3
        probabilities[8] = 10
        probabilities[9] = 5
        probabilities[10] = 10 * f2_local4 * f2_local2 * f2_local3
    else
        probabilities[1] = 20
        probabilities[2] = 10
        probabilities[3] = 0
        probabilities[4] = 20
        probabilities[5] = 0
        probabilities[6] = 5
        probabilities[7] = 10 * f2_local2 / 3
        probabilities[8] = 5
        probabilities[9] = 20
        probabilities[10] = 10 * f2_local4 * f2_local2 * f2_local3
    end
    probabilities[10] = SetCoolTime(actor, goals, 3008, 30, probabilities[10], 0)
    acts[1] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act01)
    acts[2] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act02)
    acts[3] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act03)
    acts[4] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act04)
    acts[5] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act05)
    acts[6] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act06)
    acts[7] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act07)
    acts[8] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act08)
    acts[9] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act09)
    acts[10] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act10)
    acts[30] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act30)
    acts[31] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act31)
    acts[32] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act32)
    acts[33] = REGIST_FUNC(actor, goals, LastBoss_PiercingSword_Act33)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, LastBoss528000_ActAfter_AdjustSpace), f2_local0)
end

function LastBoss_PiercingSword_Act01(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f3_local0 = 6 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f3_local1 = 6 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f3_local2 = 999
    local f3_local3 = 100
    local f3_local4 = 0
    local f3_local5 = 3
    local f3_local6 = 5
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local f3_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    if random0 <= 0 then
        actor:SetNumber(2, actor:GetNumber(2) + 4)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, f3_local7, turn_time_before, front_decision_angle)
    elseif random0 <= 60 then
        actor:SetNumber(2, actor:GetNumber(2) + 8)
        if random1 <= 30 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, f3_local7)
        elseif random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, f3_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, f3_local7)
        end
    else
        actor:SetNumber(2, actor:GetNumber(2) + 12)
        if random1 <= 45 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3020, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, f3_local7)
        elseif random1 <= 65 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, f3_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3020, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, f3_local7)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act02(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f4_local0 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local2 = 999
    local f4_local3 = 100
    local f4_local4 = 0
    local f4_local5 = 3
    local f4_local6 = 5
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local f4_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if actor:GetRandam_Int(1, 100) <= 70 then
        actor:SetNumber(2, actor:GetNumber(2) + 6)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, f4_local7, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 12)
        if random <= 70 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3001, TARGET_ENE_0, 12 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, f4_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, f4_local7)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act03(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f5_local0 = 10 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f5_local1 = 10 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f5_local2 = 999
    local f5_local3 = 100
    local f5_local4 = 0
    local f5_local5 = 3
    local f5_local6 = 5
    Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local f5_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    if random0 <= 30 then
        actor:SetNumber(2, actor:GetNumber(2) + 4)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3002, TARGET_ENE_0, f5_local7, turn_time_before, front_decision_angle)
    elseif random0 <= 70 then
        actor:SetNumber(2, actor:GetNumber(2) + 8)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3002, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, f5_local7)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 12)
        if random1 <= 70 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3002, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3000, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, f5_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3002, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3000, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, f5_local7)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act04(actor, goals, _)
    local f6_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    if actor:GetRandam_Int(1, 100) <= 70 then
        actor:SetNumber(2, actor:GetNumber(2) + 4)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, f6_local0, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 8)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3005, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, f6_local0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act05(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f7_local0 = 12 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f7_local1 = 12 - actor:GetMapHitRadius(TARGET_SELF)
    local f7_local2 = 999
    local f7_local3 = 100
    local f7_local4 = 0
    local f7_local5 = 3
    local f7_local6 = 5
    Approach_Act_Flex(actor, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local f7_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if actor:GetRandam_Int(1, 100) <= 60 then
        actor:SetNumber(2, actor:GetNumber(2) + 6)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, f7_local7, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 12)
        if random <= 70 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3010, TARGET_ENE_0, 12 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, f7_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3010, TARGET_ENE_0, 10 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, f7_local7)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act06(actor, goals, _)
    local f8_local0 = 12 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f8_local1 = 12 - actor:GetMapHitRadius(TARGET_SELF)
    local f8_local2 = 999
    local f8_local3 = 100
    local f8_local4 = 0
    local f8_local5 = 3
    local f8_local6 = 5
    Approach_Act_Flex(actor, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local f8_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:GetDist(TARGET_ENE_0) <= 3 and InsideDir(actor, goals, 0, 90) then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 6001, TARGET_ENE_0, 12 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
    else
    end
    if random <= 70 then
        actor:SetNumber(2, actor:GetNumber(2) + 6)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, f8_local7)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 12)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3011, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF))
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, f8_local7)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act07(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f9_local0 = 4 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f9_local1 = 4 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f9_local2 = 999
    local f9_local3 = 100
    local f9_local4 = 0
    local f9_local5 = 3
    local f9_local6 = 5
    Approach_Act_Flex(actor, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local success_distance = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, actor:GetNumber(2) + 10)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3013, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act08(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f10_local0 = 10 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f10_local1 = 10 - actor:GetMapHitRadius(TARGET_SELF)
    local f10_local2 = 999
    local f10_local3 = 100
    local f10_local4 = 0
    local f10_local5 = 3
    local f10_local6 = 5
    Approach_Act_Flex(actor, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    local f10_local7 = 0
    local f10_local8 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, actor:GetNumber(2) + 10)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, SuccessDist, f10_local7, f10_local8)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act09(actor, goals, _)
    local f11_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    if actor:GetRandam_Int(1, 100) <= 60 then
        actor:SetNumber(2, actor:GetNumber(2) + 4)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3007, TARGET_ENE_0, f11_local0, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 8)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3007, TARGET_ENE_0, 10 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, f11_local0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act10(actor, goals, _)
    local distance = actor:GetDist(TARGET_ENE_0)
    local success_distance = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local f12_local0 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 103581000) then
        f12_local0 = 0
    else
        f12_local0 = 1
    end
    if distance <= 5 and f12_local0 >= 1 then
        actor:SetNumber(2, actor:GetNumber(2) + 40)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3007, TARGET_ENE_0, 1000, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3008, TARGET_ENE_0, success_distance)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 40)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3008, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act30(actor, goals, _)
    local f13_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local f13_local1 = 0
    local f13_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20000, TARGET_ENE_0, f13_local0, f13_local1, f13_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act31(actor, goals, _)
    local f14_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local f14_local1 = 0
    local f14_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20001, TARGET_ENE_0, f14_local0, f14_local1, f14_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act32(actor, goals, _)
    local f15_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local f15_local1 = 0
    local f15_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20002, TARGET_ENE_0, f15_local0, f15_local1, f15_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_PiercingSword_Act33(actor, goals, _)
    local f16_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local f16_local1 = 0
    local f16_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20004, TARGET_ENE_0, f16_local0, f16_local1, f16_local2)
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
    if actor:IsInterupt(INTERUPT_Shoot) then
        if distance >= 20 and random <= 50 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, 6000, TARGET_ENE_0, 20, 0, 0)
            return true
        elseif distance >= 12 and random <= 30 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, 6000, TARGET_ENE_0, 20, 0, 0)
            return true
        elseif distance >= 5 and random <= 30 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, 3023, TARGET_ENE_0, 20, 0, 0)
            return true
        end
    end
    return false
end
