RegisterTableGoal(GOAL_LastBoss_Gwyn_Battle, "LastBoss_Gwyn")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_LastBoss_Gwyn_Battle, true)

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
    actor:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetRandam_Int(1, 100)
    local f2_local1 = actor:GetHpRate(TARGET_SELF)
    if actor:GetNumber(0) >= 100 or actor:HasSpecialEffectId(TARGET_SELF, 12123) then
        probabilities[12] = 100
    elseif actor:GetNumber(1) >= 100 and f2_local1 <= 0.75 then
        probabilities[11] = 100
    elseif distance >= 15 then
        probabilities[1] = 10
        probabilities[2] = 0
        probabilities[3] = 15
        probabilities[4] = 15
        probabilities[5] = 5
        probabilities[6] = 35
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[10] = 20
    elseif distance >= 10 then
        probabilities[1] = 5
        probabilities[2] = 0
        probabilities[3] = 20
        probabilities[4] = 20
        probabilities[5] = 10
        probabilities[6] = 20
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[10] = 25
    elseif distance >= 6 then
        probabilities[1] = 10
        probabilities[2] = 0
        probabilities[3] = 20
        probabilities[4] = 20
        probabilities[5] = 10
        probabilities[6] = 10
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[10] = 30
    elseif distance >= 2 then
        probabilities[1] = 15
        probabilities[2] = 10
        probabilities[3] = 20
        probabilities[4] = 20
        probabilities[5] = 15
        probabilities[6] = 0
        probabilities[8] = 0
        probabilities[9] = 20
        probabilities[10] = 0
    else
        probabilities[1] = 25
        probabilities[2] = 20
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 20
        probabilities[6] = 0
        probabilities[8] = 20
        probabilities[9] = 20
        probabilities[10] = 0
    end
    probabilities[8] = SetCoolTime(actor, goals, 3021, 8, probabilities[8], 0)
    probabilities[10] = SetCoolTime(actor, goals, 3023, 8, probabilities[10], 0)
    acts[1] = REGIST_FUNC(actor, goals, LastBoss_Gwyn_Act01)
    acts[2] = REGIST_FUNC(actor, goals, LastBoss_Gwyn_Act02)
    acts[3] = REGIST_FUNC(actor, goals, LastBoss_Gwyn_Act03)
    acts[4] = REGIST_FUNC(actor, goals, LastBoss_Gwyn_Act04)
    acts[5] = REGIST_FUNC(actor, goals, LastBoss_Gwyn_Act05)
    acts[6] = REGIST_FUNC(actor, goals, LastBoss_Gwyn_Act06)
    acts[8] = REGIST_FUNC(actor, goals, LastBoss_Gwyn_Act08)
    acts[9] = REGIST_FUNC(actor, goals, LastBoss_Gwyn_Act09)
    acts[10] = REGIST_FUNC(actor, goals, LastBoss_Gwyn_Act10)
    acts[11] = REGIST_FUNC(actor, goals, LastBoss_Gwyn_Act11)
    acts[12] = REGIST_FUNC(actor, goals, LastBoss_Gwyn_Act12)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, LastBoss528000_ActAfter_AdjustSpace), f2_local0)
end

function LastBoss_Gwyn_Act01(actor, goals, _)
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
    local f3_local8 = actor:GetHpRate(TARGET_SELF)
    if random0 <= 0 then
        actor:SetNumber(0, actor:GetNumber(0) + 4)
        actor:SetNumber(1, actor:GetNumber(1) + 4)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, f3_local7, turn_time_before, front_decision_angle)
    elseif random0 <= 60 then
        actor:SetNumber(0, actor:GetNumber(0) + 8)
        actor:SetNumber(1, actor:GetNumber(1) + 4)
        if random1 <= 60 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, f3_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, f3_local7)
        end
    else
        actor:SetNumber(0, actor:GetNumber(0) + 12)
        actor:SetNumber(1, actor:GetNumber(1) + 8)
        if random1 <= 30 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, f3_local7)
        elseif random1 <= 60 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, f3_local7)
        elseif random1 <= 80 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, f3_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3000, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3016, TARGET_ENE_0, f3_local7)
        end
    end
    if f3_local8 >= 0.5 then
        GetWellSpace_Odds = 70
    else
        GetWellSpace_Odds = 30
    end
    return GetWellSpace_Odds
end

function LastBoss_Gwyn_Act02(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f4_local0 = 4.5 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f4_local1 = 4.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local2 = 999
    local f4_local3 = 100
    local f4_local4 = 0
    local f4_local5 = 3
    local f4_local6 = 5
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local success_distance = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    actor:SetNumber(0, actor:GetNumber(0) + 8)
    actor:SetNumber(1, actor:GetNumber(1) + 8)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3006, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    GetWellSpace_Odds = 70
    return GetWellSpace_Odds
end

function LastBoss_Gwyn_Act03(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f5_local0 = 13 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f5_local1 = 13 - actor:GetMapHitRadius(TARGET_SELF) + 1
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
    local f5_local8 = actor:GetHpRate(TARGET_SELF)
    if actor:GetRandam_Int(1, 100) <= 25 then
        actor:SetNumber(0, actor:GetNumber(0) + 8)
        actor:SetNumber(1, actor:GetNumber(1) + 4)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3008, TARGET_ENE_0, f5_local7, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(0, actor:GetNumber(0) + 12)
        actor:SetNumber(1, actor:GetNumber(1) + 8)
        if random <= 40 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3008, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3012, TARGET_ENE_0, f5_local7)
        elseif random <= 70 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3008, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3009, TARGET_ENE_0, f5_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3008, TARGET_ENE_0, 4.5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, f5_local7)
        end
    end
    if f5_local8 >= 0.5 then
        GetWellSpace_Odds = 70
    else
        GetWellSpace_Odds = 30
    end
    return GetWellSpace_Odds
end

function LastBoss_Gwyn_Act04(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f6_local0 = 12.5 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f6_local1 = 12.5 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f6_local2 = 999
    local f6_local3 = 100
    local f6_local4 = 0
    local f6_local5 = 3
    local f6_local6 = 5
    Approach_Act_Flex(actor, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local f6_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    local f6_local8 = actor:GetHpRate(TARGET_SELF)
    if actor:GetRandam_Int(1, 100) <= 35 then
        actor:SetNumber(0, actor:GetNumber(0) + 10)
        actor:SetNumber(1, actor:GetNumber(1) + 5)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, f6_local7, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(0, actor:GetNumber(0) + 15)
        actor:SetNumber(1, actor:GetNumber(1) + 10)
        if random <= 65 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3010, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, f6_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3010, TARGET_ENE_0, 6.5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, f6_local7)
        end
    end
    if f6_local8 >= 0.5 then
        GetWellSpace_Odds = 70
    else
        GetWellSpace_Odds = 30
    end
    return GetWellSpace_Odds
end

function LastBoss_Gwyn_Act05(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f7_local0 = 6 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f7_local1 = 6 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f7_local2 = 999
    local f7_local3 = 100
    local f7_local4 = 0
    local f7_local5 = 3
    local f7_local6 = 5
    Approach_Act_Flex(actor, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local f7_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    if random0 <= 0 then
        actor:SetNumber(0, actor:GetNumber(0) + 5)
        actor:SetNumber(1, actor:GetNumber(1) + 5)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, f7_local7, turn_time_before, front_decision_angle)
    elseif random0 <= 60 then
        actor:SetNumber(0, actor:GetNumber(0) + 10)
        actor:SetNumber(1, actor:GetNumber(1) + 10)
        if random1 <= 30 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3012, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, f7_local7)
        elseif random1 <= 65 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3012, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, f7_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3012, TARGET_ENE_0, 6.5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, f7_local7)
        end
    else
        actor:SetNumber(0, actor:GetNumber(0) + 15)
        actor:SetNumber(1, actor:GetNumber(1) + 15)
        if random1 <= 40 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3012, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, f7_local7)
        elseif random1 <= 80 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3012, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3016, TARGET_ENE_0, f7_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3012, TARGET_ENE_0, 6.5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3015, TARGET_ENE_0, 6 - actor:GetMapHitRadius(TARGET_SELF))
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3012, TARGET_ENE_0, f7_local7)
        end
    end
    GetWellSpace_Odds = 50
    return GetWellSpace_Odds
end

function LastBoss_Gwyn_Act06(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f8_local0 = 17 - actor:GetMapHitRadius(TARGET_SELF) - 1
    local f8_local1 = 17 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f8_local2 = 999
    local f8_local3 = 100
    local f8_local4 = 0
    local f8_local5 = 3
    local f8_local6 = 5
    Approach_Act_Flex(actor, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:SetNumber(0, actor:GetNumber(0) + 15)
    actor:SetNumber(1, actor:GetNumber(1) + 10)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3018, TARGET_ENE_0, 20 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
    if actor:GetHpRate(TARGET_SELF) >= 0.5 then
        GetWellSpace_Odds = 70
    else
        GetWellSpace_Odds = 50
    end
    return GetWellSpace_Odds
end

function LastBoss_Gwyn_Act08(actor, goals, _)
    local f9_local0 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    if actor:GetRandam_Int(1, 100) <= 20 then
        actor:SetNumber(0, actor:GetNumber(0) + 4)
        actor:SetNumber(1, actor:GetNumber(1) + 4)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, f9_local0, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(0, actor:GetNumber(0) + 6)
        actor:SetNumber(1, actor:GetNumber(1) + 6)
        if random <= 30 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3021, TARGET_ENE_0, 2 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, f9_local0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3021, TARGET_ENE_0, 4.5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, f9_local0)
        end
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function LastBoss_Gwyn_Act09(actor, goals, _)
    actor:GetDist(TARGET_ENE_0)
    local f10_local0 = 2.5 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f10_local1 = 2.5 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f10_local2 = 999
    local f10_local3 = 100
    local f10_local4 = 0
    local f10_local5 = 3
    local f10_local6 = 5
    Approach_Act_Flex(actor, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    local f10_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    if actor:GetRandam_Int(1, 100) <= 40 then
        actor:SetNumber(0, actor:GetNumber(0) + 0)
        actor:SetNumber(1, actor:GetNumber(1) + 15)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3022, TARGET_ENE_0, f10_local7, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(0, actor:GetNumber(0) + 5)
        actor:SetNumber(1, actor:GetNumber(1) + 15)
        if random <= 50 then
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, f10_local7)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3016, TARGET_ENE_0, f10_local7)
        end
    end
    GetWellSpace_Odds = 50
    return GetWellSpace_Odds
end

function LastBoss_Gwyn_Act10(actor, goals, _)
    local f11_local0 = 100 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f11_local1 = 100 - actor:GetMapHitRadius(TARGET_SELF)
    local f11_local2 = 999
    local f11_local3 = 100
    local f11_local4 = 0
    local f11_local5 = 3
    local f11_local6 = 5
    Approach_Act_Flex(actor, goals, f11_local0, f11_local1, f11_local2, f11_local3, f11_local4, f11_local5, f11_local6)
    local f11_local7 = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f11_local8 = actor:GetHpRate(TARGET_SELF)
    if actor:GetDist(TARGET_ENE_0) <= 10 then
        actor:SetNumber(0, actor:GetNumber(0) + 0)
        actor:SetNumber(1, actor:GetNumber(1) + 15)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, f11_local7, turn_time_before, front_decision_angle)
    elseif random <= 60 then
        actor:SetNumber(0, actor:GetNumber(0) + 0)
        actor:SetNumber(1, actor:GetNumber(1) + 15)
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, f11_local7, turn_time_before, front_decision_angle)
    else
        actor:SetNumber(0, actor:GetNumber(0) + 0)
        actor:SetNumber(1, actor:GetNumber(1) + 15)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3023, TARGET_ENE_0, 100 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, f11_local7)
    end
    if f11_local8 >= 0.5 then
        GetWellSpace_Odds = 70
    else
        GetWellSpace_Odds = 50
    end
    return GetWellSpace_Odds
end

function LastBoss_Gwyn_Act11(actor, goals, _)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    actor:GetHpRate(TARGET_SELF)
    if distance0 <= 10 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 6001, TARGET_ENE_0, 100 - actor:GetMapHitRadius(TARGET_SELF), turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3024, TARGET_ENE_0, 100, turn_time_before, front_decision_angle)
        actor:SetNumber(0, actor:GetNumber(0) + 15)
        actor:SetNumber(1, 20)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3024, TARGET_ENE_0, 100, turn_time_before, front_decision_angle)
        actor:SetNumber(0, actor:GetNumber(0) + 15)
        actor:SetNumber(1, 20)
    end
    local random = actor:GetRandam_Float(3, 3)
    local distance1 = distance0 + actor:GetRandam_Float(20, 20)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random, TARGET_ENE_0, distance1, TARGET_ENE_0, true, IsGuard)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function LastBoss_Gwyn_Act12(actor, goals, _)
    local distance0 = actor:GetDist(TARGET_ENE_0)
    local f13_local0 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local f13_local1 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local f13_local2 = 999
    local f13_local3 = 100
    local f13_local4 = 0
    local f13_local5 = 3
    local f13_local6 = 5
    local success_distance = 20 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f13_local7 = actor:GetHpRate(TARGET_SELF)
    if distance0 <= 5 - actor:GetMapHitRadius(TARGET_SELF) then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3030, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
        actor:SetNumber(0, 20)
        actor:SetNumber(1, actor:GetNumber(1) + 15)
    elseif distance0 <= 13 - actor:GetMapHitRadius(TARGET_SELF) - 2 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3008, TARGET_ENE_0, 100, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3030, TARGET_ENE_0, success_distance)
        actor:SetNumber(0, 20)
        actor:SetNumber(1, actor:GetNumber(1) + 15)
    elseif distance0 <= 17 - actor:GetMapHitRadius(TARGET_SELF) - 2 then
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_ENE_0, 100, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3030, TARGET_ENE_0, success_distance)
        actor:SetNumber(0, 20)
        actor:SetNumber(1, actor:GetNumber(1) + 15)
    else
        Approach_Act_Flex(actor, goals, f13_local0 + 10, f13_local1, f13_local2, f13_local3, f13_local4, f13_local5, f13_local6)
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3018, TARGET_ENE_0, 100, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3030, TARGET_ENE_0, success_distance)
        actor:SetNumber(0, 20)
        actor:SetNumber(1, actor:GetNumber(1) + 15)
    end
    local random = actor:GetRandam_Float(1.5, 1.5)
    local distance1 = distance0 + actor:GetRandam_Float(15, 15)
    if f13_local7 >= 0.2 then
        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, random, TARGET_ENE_0, distance1, TARGET_ENE_0, true, IsGuard)
    else
    end
    GetWellSpace_Odds = 0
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
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f17_local0 = actor:GetHpRate(TARGET_ENE_0)
    if actor:IsInterupt(INTERUPT_Shoot) then
        if distance >= 20 and random0 <= 100 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, 6000, TARGET_ENE_0, 20, 0, 0)
            return true
        elseif distance >= 12 and random0 <= 50 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, 6000, TARGET_ENE_0, 20, 0, 0)
            return true
        elseif distance >= 5 and random0 <= 30 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, 6000, TARGET_ENE_0, 20, 0, 0)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_AIGuardBroken) then
        actor:SetNumber(0, actor:GetNumber(0) + 25)
        actor:SetNumber(1, actor:GetNumber(1) + 25)
    end
    if f17_local0 <= 0.5 then
        random0 = random0 * 2
    else
        random0 = random0 * 1
    end
    if actor:IsInterupt(INTERUPT_SuccessThrow) then
        actor:SetNumber(0, actor:GetNumber(0) + 20)
        actor:SetNumber(1, actor:GetNumber(1) + 5)
        if random0 >= 60 then
            if random1 <= 50 then
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 7, 3025, TARGET_ENE_0, 20 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
                return true
            else
                goals:ClearSubGoal()
                goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 7, 3026, TARGET_ENE_0, 20 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
                return true
            end
        end
    end
    return false
end
