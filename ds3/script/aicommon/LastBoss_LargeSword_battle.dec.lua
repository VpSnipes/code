RegisterTableGoal(GOAL_LastBoss_LargeSword_Battle, "LastBoss_LargeSword")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_LastBoss_LargeSword_Battle, true)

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
    actor:SetNumber(0, 0)
    actor:SetNumber(1, 0)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local f2_local1 = actor:GetHpRate(TARGET_SELF)
    local random1 = nil
    if actor:GetNumber(2) >= 150 then
        random1 = actor:GetRandam_Int(100, 120)
    elseif actor:GetNumber(2) >= 100 then
        random1 = actor:GetRandam_Int(90, 120)
    elseif actor:GetNumber(2) >= 75 then
        random1 = actor:GetRandam_Int(60, 120)
    elseif actor:GetNumber(2) >= 50 then
        random1 = actor:GetRandam_Int(10, 110)
    else
        random1 = actor:GetRandam_Int(1, 10)
    end
    local f2_local2 = nil
    local f2_local3 = nil
    local f2_local4 = nil
    if f2_local1 <= 0.3 then
        f2_local2 = 4
        f2_local3 = 1
        f2_local4 = 1
    elseif f2_local1 >= 0.7 then
        f2_local2 = 1
        f2_local3 = 1
        f2_local4 = 4
    else
        f2_local2 = 1.5
        f2_local3 = 1.5
        f2_local4 = 0.5
    end
    local f2_local5 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 12125) then
        f2_local5 = 1
    else
        f2_local5 = 20
    end
    local f2_local6 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 12126) then
        f2_local6 = 1
    else
        f2_local6 = 20
    end
    local f2_local7 = nil
    if actor:HasSpecialEffectId(TARGET_SELF, 12127) then
        f2_local7 = 1
    else
        f2_local7 = 20
    end
    if random1 >= 100 and f2_local1 <= 0.85 then
        probabilities[31] = 100 * f2_local2 * f2_local5
        probabilities[32] = 100 * f2_local3 * f2_local6
        probabilities[33] = 100 * f2_local4 * f2_local7
    elseif distance >= 12 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 5
        probabilities[4] = 20
        probabilities[5] = 20
        probabilities[6] = 20
        probabilities[10] = 5
        probabilities[11] = 15
        probabilities[12] = 0
    elseif distance >= 8 then
        probabilities[1] = 5
        probabilities[2] = 5
        probabilities[3] = 10
        probabilities[4] = 20
        probabilities[5] = 10
        probabilities[6] = 20
        probabilities[10] = 10
        probabilities[11] = 20
        probabilities[12] = 0
    elseif distance >= 5 then
        probabilities[1] = 10
        probabilities[2] = 10
        probabilities[3] = 5
        probabilities[4] = 15
        probabilities[5] = 15
        probabilities[6] = 15
        probabilities[10] = 10
        probabilities[11] = 15
        probabilities[12] = 5
    elseif distance >= 2 then
        probabilities[1] = 15
        probabilities[2] = 10
        probabilities[3] = 15
        probabilities[4] = 5
        probabilities[5] = 10
        probabilities[6] = 5
        probabilities[10] = 15
        probabilities[11] = 10
        probabilities[12] = 15
    elseif random0 >= 70 and InsideDir(actor, goals, 135, 45) then
        probabilities[7] = 80
        probabilities[9] = 20
    elseif random0 >= 70 and InsideDir(actor, goals, -135, 45) then
        probabilities[8] = 80
        probabilities[9] = 20
    elseif random0 >= 60 and InsideDir(actor, goals, -180, 45) then
        probabilities[9] = 100
    else
        probabilities[1] = 20
        probabilities[2] = 20
        probabilities[3] = 15
        probabilities[4] = 0
        probabilities[5] = 10
        probabilities[6] = 5
        probabilities[10] = 15
        probabilities[11] = 0
        probabilities[12] = 15
    end
    probabilities[10] = SetCoolTime(actor, goals, 3015, 8, probabilities[10], 0)
    probabilities[11] = SetCoolTime(actor, goals, 3015, 8, probabilities[11], 0)
    probabilities[12] = SetCoolTime(actor, goals, 3015, 8, probabilities[12], 0)
    acts[1] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act01)
    acts[2] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act02)
    acts[3] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act03)
    acts[4] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act04)
    acts[5] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act05)
    acts[6] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act06)
    acts[7] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act07)
    acts[8] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act08)
    acts[9] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act09)
    acts[10] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act10)
    acts[11] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act11)
    acts[12] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act12)
    acts[30] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act30)
    acts[31] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act31)
    acts[32] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act32)
    acts[33] = REGIST_FUNC(actor, goals, LastBoss_LargeSword_Act33)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, LastBoss528000_ActAfter_AdjustSpace), f2_local0)
end

function LastBoss_LargeSword_Act01(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f3_local0 = 5 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f3_local1 = 5 - actor:GetMapHitRadius(TARGET_SELF) + 1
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
        if random1 <= 20 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, f3_local7)
        elseif random1 <= 40 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 8 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, f3_local7)
        elseif random1 <= 75 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, f3_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3015, TARGET_ENE_0, 100)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, f3_local7)
        end
    else
        actor:SetNumber(2, actor:GetNumber(2) + 12)
        if random1 <= 20 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3020, TARGET_ENE_0, 5.5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3022, TARGET_ENE_0, f3_local7)
        elseif random1 <= 30 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3020, TARGET_ENE_0, 7 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, f3_local7)
        elseif random1 <= 40 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3020, TARGET_ENE_0, 7.5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3024, TARGET_ENE_0, f3_local7)
        elseif random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 8 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3021, TARGET_ENE_0, 5.5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3022, TARGET_ENE_0, f3_local7)
        elseif random1 <= 60 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 8 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3021, TARGET_ENE_0, 7 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, f3_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 8 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3021, TARGET_ENE_0, 7.5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3024, TARGET_ENE_0, f3_local7)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act02(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f4_local0 = 5 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f4_local1 = 5 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f4_local2 = 999
    local f4_local3 = 100
    local f4_local4 = 0
    local f4_local5 = 3
    local f4_local6 = 5
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local f4_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    if random0 <= 0 then
        actor:SetNumber(2, actor:GetNumber(2) + 4)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, f4_local7, turn_time_before, front_decision_angle)
    elseif random0 <= 60 then
        actor:SetNumber(2, actor:GetNumber(2) + 8)
        if random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3001, TARGET_ENE_0, 5.5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3022, TARGET_ENE_0, f4_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3001, TARGET_ENE_0, 7 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, f4_local7)
        end
    else
        actor:SetNumber(2, actor:GetNumber(2) + 12)
        if random1 <= 30 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3001, TARGET_ENE_0, 5.5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3022, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, f4_local7)
        elseif random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3001, TARGET_ENE_0, 5.5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3022, TARGET_ENE_0, 7 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, f4_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3001, TARGET_ENE_0, 7.5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3024, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, f4_local7)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act03(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f5_local0 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local2 = 999
    local f5_local3 = 100
    local f5_local4 = 0
    local f5_local5 = 3
    local f5_local6 = 5
    Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local f5_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if actor:GetRandam_Int(1, 100) <= 0 then
        actor:SetNumber(2, actor:GetNumber(2) + 4)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3002, TARGET_ENE_0, f5_local7, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 8)
        if random <= 25 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3002, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, f5_local7)
        elseif random <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3002, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, f5_local7)
        elseif random <= 75 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3002, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, f5_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3002, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, f5_local7)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act04(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f6_local0 = 4 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f6_local1 = 4 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f6_local2 = 999
    local f6_local3 = 100
    local f6_local4 = 0
    local f6_local5 = 3
    local f6_local6 = 5
    Approach_Act_Flex(actor, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local success_distance = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if actor:GetRandam_Int(1, 100) <= 30 then
        actor:SetNumber(2, actor:GetNumber(2) + 6)
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3003, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 12)
        if random <= 30 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3003, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, success_distance)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3003, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3015, TARGET_ENE_0, 100)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, success_distance)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act05(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f7_local0 = 6 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f7_local1 = 6 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f7_local2 = 999
    local f7_local3 = 100
    local f7_local4 = 0
    local f7_local5 = 3
    local f7_local6 = 5
    Approach_Act_Flex(actor, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local success_distance = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    if random0 <= 20 then
        actor:SetNumber(2, actor:GetNumber(2) + 4)
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    elseif random0 <= 60 then
        actor:SetNumber(2, actor:GetNumber(2) + 8)
        if random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, success_distance)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, 8 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, success_distance)
        end
    else
        actor:SetNumber(2, actor:GetNumber(2) + 12)
        if random1 <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3004, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3020, TARGET_ENE_0, 5.5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3022, TARGET_ENE_0, success_distance)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3004, TARGET_ENE_0, 8 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3021, TARGET_ENE_0, 5.5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3022, TARGET_ENE_0, success_distance)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act06(actor, goals, _)
    local f8_local0 = 12 - actor:GetMapHitRadius(TARGET_SELF) - 4
    local f8_local1 = 0
    local f8_local2 = 999
    local f8_local3 = 100
    local f8_local4 = 0
    local f8_local5 = 3
    local f8_local6 = 5
    Approach_Act_Flex(actor, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local success_distance = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, actor:GetNumber(2) + 10)
    if actor:GetDist(TARGET_ENE_0) >= 3 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 6001, TARGET_ENE_0, 12 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3005, TARGET_ENE_0, success_distance)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act07(actor, goals, _)
    local f9_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 0
    local f9_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, actor:GetNumber(2) + 4)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3006, TARGET_ENE_0, f9_local0, f9_local1, f9_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act08(actor, goals, _)
    local f10_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local f10_local1 = 0
    local f10_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, actor:GetNumber(2) + 4)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3007, TARGET_ENE_0, f10_local0, f10_local1, f10_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act09(actor, goals, _)
    local f11_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local f11_local1 = 0
    local f11_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, actor:GetNumber(2) + 4)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3008, TARGET_ENE_0, f11_local0, f11_local1, f11_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act10(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f12_local0 = 4 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f12_local1 = 4 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f12_local2 = 999
    local f12_local3 = 100
    local f12_local4 = 0
    local f12_local5 = 3
    local f12_local6 = 5
    Approach_Act_Flex(actor, goals, f12_local0, f12_local1, f12_local2, f12_local3, f12_local4, f12_local5, f12_local6)
    local f12_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if random <= 30 then
        actor:SetNumber(2, actor:GetNumber(2) + 7)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3015, TARGET_ENE_0, 100, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, f12_local7)
    elseif random <= 75 then
        actor:SetNumber(2, actor:GetNumber(2) + 14)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 100)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3014, TARGET_ENE_0, 100)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, f12_local7)
    else
        actor:SetNumber(2, actor:GetNumber(2) + 21)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 100)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3014, TARGET_ENE_0, 100)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3014, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF))
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, f12_local7)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act11(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f13_local0 = 7 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f13_local1 = 7 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f13_local2 = 999
    local f13_local3 = 100
    local f13_local4 = 0
    local f13_local5 = 3
    local f13_local6 = 5
    Approach_Act_Flex(actor, goals, f13_local0, f13_local1, f13_local2, f13_local3, f13_local4, f13_local5, f13_local6)
    local f13_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, actor:GetNumber(2) + 14)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, f13_local7)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act12(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f14_local0 = 4 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f14_local1 = 4 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f14_local2 = 999
    local f14_local3 = 100
    local f14_local4 = 0
    local f14_local5 = 3
    local f14_local6 = 5
    Approach_Act_Flex(actor, goals, f14_local0, f14_local1, f14_local2, f14_local3, f14_local4, f14_local5, f14_local6)
    local f14_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, actor:GetNumber(2) + 14)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3012, TARGET_ENE_0, f14_local7)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act30(actor, goals, _)
    local f15_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local f15_local1 = 0
    local f15_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20000, TARGET_ENE_0, f15_local0, f15_local1, f15_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act31(actor, goals, _)
    local f16_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local f16_local1 = 0
    local f16_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20001, TARGET_ENE_0, f16_local0, f16_local1, f16_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act32(actor, goals, _)
    local f17_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local f17_local1 = 0
    local f17_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20002, TARGET_ENE_0, f17_local0, f17_local1, f17_local2)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function LastBoss_LargeSword_Act33(actor, goals, _)
    local f18_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local f18_local1 = 0
    local f18_local2 = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(2, 0)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20004, TARGET_ENE_0, f18_local0, f18_local1, f18_local2)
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

Goal.Interrupt = function (_, _, _)
    return false
end

RegisterTableGoal(GOAL_LastBoss_AfterAttackAct, "LastBoss_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_LastBoss_AfterAttackAct, true)

Goal.Activate = function (_, actor, goals)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Float(2, 3)
    local random2 = actor:GetRandam_Int(0, 1)
    local random3 = actor:GetRandam_Int(30, 45)
    local random4 = actor:GetRandam_Float(2, 3)
    local distance1 = distance0 + actor:GetRandam_Float(6, 8)
    local random5 = actor:GetRandam_Float(1, 2)
    local random6 = actor:GetRandam_Float(1.3, 1.7)
    local distance2 = distance0 + actor:GetRandam_Float(3, 5)
    if distance0 >= 10 then
        if random0 <= 80 then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, random1, TARGET_ENE_0, random2, random3, true, true, IsGuard)
        elseif random0 <= 100 then
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random4, TARGET_ENE_0, distance1, TARGET_ENE_0, true, IsGuard)
        else
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 4, TARGET_ENE_0, 4, TARGET_SELF, true, -1)
        end
    elseif distance0 >= 6 then
        if random0 <= 30 then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, random1, TARGET_ENE_0, random2, random3, true, true, IsGuard)
        elseif random0 <= 40 then
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random4, TARGET_ENE_0, distance1, TARGET_ENE_0, true, IsGuard)
        end
    elseif distance0 >= 3 then
        if random0 <= 20 then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, random5, TARGET_ENE_0, random2, random3, true, true, IsGuard)
        elseif random0 <= 35 then
            goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random6, TARGET_ENE_0, distance2, TARGET_ENE_0, true, IsGuard)
        end
    elseif random0 <= 0 then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, random5, TARGET_ENE_0, random2, random3, true, true, IsGuard)
    elseif random0 <= 30 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random6, TARGET_ENE_0, distance2, TARGET_ENE_0, true, IsGuard)
    else
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
