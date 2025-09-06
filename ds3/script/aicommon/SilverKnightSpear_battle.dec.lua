RegisterTableGoal(GOAL_Silverknight141010_spearBattle, "GOAL_Silverknight141010_spearBattle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Silverknight141010_spearBattle, true)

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
    actor:SetNumber(1, 0)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    if actor:GetNumber(0) == 0 and random <= 80 and InsideRange(actor, goals, 0, 180, 8, 999) then
        probabilities[10] = 100
    elseif actor:GetNumber(0) == 0 and random <= 80 and InsideRange(actor, goals, 0, 180, 4, 999) then
        probabilities[11] = 100
    elseif InsideRange(actor, goals, 180, 180, -99, 2.5) then
        probabilities[20] = 20
        probabilities[12] = 80
    elseif InsideDir(actor, goals, 180, 180) then
        probabilities[20] = 100
    elseif actor:IsTargetGuard(TARGET_ENE_0) then
        if distance >= 12 then
            probabilities[3] = 20
            probabilities[10] = 80
        elseif distance >= 8 then
            probabilities[2] = 10
            probabilities[3] = 20
            probabilities[5] = 5
            probabilities[7] = 10
            probabilities[8] = 5
            probabilities[10] = 40
            probabilities[11] = 10
        elseif distance >= 6 then
            probabilities[2] = 10
            probabilities[3] = 30
            probabilities[5] = 5
            probabilities[7] = 10
            probabilities[8] = 5
            probabilities[10] = 20
            probabilities[11] = 20
        elseif distance >= 3 then
            probabilities[2] = 10
            probabilities[3] = 15
            probabilities[5] = 10
            probabilities[7] = 15
            probabilities[8] = 10
            probabilities[11] = 25
            probabilities[13] = 10
            probabilities[14] = 5
        elseif InsideDir(actor, goals, 90, 90) then
            probabilities[5] = 30
            probabilities[8] = 10
            probabilities[9] = 15
            probabilities[11] = 20
            probabilities[13] = 5
            probabilities[14] = 20
        elseif InsideDir(actor, goals, -90, 90) then
            probabilities[5] = 30
            probabilities[8] = 10
            probabilities[9] = 15
            probabilities[11] = 20
            probabilities[13] = 5
            probabilities[14] = 20
        elseif InsideDir(actor, goals, 0, 90) then
            probabilities[2] = 10
            probabilities[5] = 5
            probabilities[7] = 10
            probabilities[8] = 10
            probabilities[9] = 5
            probabilities[11] = 50
            probabilities[13] = 5
            probabilities[14] = 5
        else
            probabilities[12] = 75
            probabilities[20] = 25
        end
    elseif actor:GetWepCateLeft(TARGET_ENE_0) == WEP_CATE_Shield then
        if distance >= 12 then
            probabilities[3] = 20
            probabilities[10] = 80
        elseif distance >= 8 then
            probabilities[1] = 5
            probabilities[2] = 5
            probabilities[3] = 20
            probabilities[4] = 3
            probabilities[5] = 2
            probabilities[6] = 5
            probabilities[7] = 5
            probabilities[8] = 5
            probabilities[10] = 40
            probabilities[11] = 10
        elseif distance >= 6 then
            probabilities[1] = 5
            probabilities[2] = 5
            probabilities[3] = 30
            probabilities[4] = 2
            probabilities[5] = 3
            probabilities[6] = 5
            probabilities[7] = 5
            probabilities[8] = 5
            probabilities[10] = 20
            probabilities[11] = 20
        elseif distance >= 3 then
            probabilities[1] = 5
            probabilities[2] = 5
            probabilities[3] = 15
            probabilities[4] = 5
            probabilities[5] = 5
            probabilities[6] = 10
            probabilities[7] = 5
            probabilities[8] = 10
            probabilities[11] = 25
            probabilities[14] = 15
        elseif InsideDir(actor, goals, 90, 90) then
            probabilities[4] = 20
            probabilities[5] = 20
            probabilities[8] = 20
            probabilities[11] = 20
            probabilities[14] = 20
        elseif InsideDir(actor, goals, -90, 90) then
            probabilities[4] = 20
            probabilities[5] = 20
            probabilities[8] = 20
            probabilities[11] = 20
            probabilities[14] = 20
        elseif InsideDir(actor, goals, 0, 90) then
            probabilities[1] = 5
            probabilities[2] = 5
            probabilities[4] = 5
            probabilities[5] = 5
            probabilities[6] = 5
            probabilities[7] = 5
            probabilities[8] = 5
            probabilities[9] = 30
            probabilities[11] = 30
            probabilities[14] = 5
        else
            probabilities[12] = 75
            probabilities[20] = 25
        end
    elseif distance >= 12 then
        probabilities[3] = 20
        probabilities[10] = 80
    elseif distance >= 8 then
        probabilities[1] = 15
        probabilities[3] = 20
        probabilities[4] = 5
        probabilities[6] = 10
        probabilities[10] = 40
        probabilities[11] = 10
    elseif distance >= 6 then
        probabilities[1] = 15
        probabilities[3] = 30
        probabilities[4] = 5
        probabilities[6] = 10
        probabilities[10] = 20
        probabilities[11] = 20
    elseif distance >= 3 then
        probabilities[1] = 15
        probabilities[3] = 15
        probabilities[4] = 10
        probabilities[6] = 15
        probabilities[11] = 25
        probabilities[14] = 20
    elseif InsideDir(actor, goals, 90, 90) then
        probabilities[4] = 25
        probabilities[8] = 10
        probabilities[9] = 25
        probabilities[11] = 20
        probabilities[13] = 5
        probabilities[14] = 15
    elseif InsideDir(actor, goals, -90, 90) then
        probabilities[4] = 25
        probabilities[8] = 10
        probabilities[9] = 25
        probabilities[11] = 20
        probabilities[13] = 5
        probabilities[14] = 15
    elseif InsideDir(actor, goals, 0, 90) then
        probabilities[1] = 15
        probabilities[4] = 5
        probabilities[6] = 15
        probabilities[8] = 10
        probabilities[9] = 5
        probabilities[11] = 40
        probabilities[13] = 5
        probabilities[14] = 5
    else
        probabilities[12] = 75
        probabilities[20] = 25
    end
    if actor:GetNumber(0) == 0 then
        actor:SetNumber(0, 1)
    end
    probabilities[11] = SetCoolTime(actor, goals, 3018, 10, probabilities[11], 1)
    if actor:IsFinishTimer(0) == false then
        probabilities[14] = 0
    end
    probabilities[14] = SetCoolTime(actor, goals, 6001, 5, probabilities[14], 0)
    probabilities[14] = SetCoolTime(actor, goals, 6002, 5, probabilities[14], 0)
    probabilities[14] = SetCoolTime(actor, goals, 6003, 5, probabilities[14], 0)
    probabilities[9] = SpaceCheckBeforeAct(actor, goals, 180, 6, probabilities[9])
    probabilities[9] = SpaceCheckBeforeAct(actor, goals, 165, 6, probabilities[9])
    probabilities[9] = SpaceCheckBeforeAct(actor, goals, 195, 6, probabilities[9])
    probabilities[13] = SpaceCheckBeforeAct(actor, goals, 180, 6, probabilities[13])
    probabilities[13] = SpaceCheckBeforeAct(actor, goals, 165, 6, probabilities[13])
    probabilities[13] = SpaceCheckBeforeAct(actor, goals, 195, 6, probabilities[13])
    acts[1] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act01)
    acts[2] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act02)
    acts[3] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act03)
    acts[4] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act04)
    acts[5] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act05)
    acts[6] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act06)
    acts[7] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act07)
    acts[8] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act08)
    acts[9] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act09)
    acts[10] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act10)
    acts[11] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act11)
    acts[12] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act12)
    acts[13] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act13)
    acts[14] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act14)
    acts[20] = REGIST_FUNC(actor, goals, SpearSilverKnight_Act20)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, SpearSilverKnight_ActAfter_AdjustSpace), f2_local0)
end

function SpearSilverKnight_Act01(actor, goals, _)
    local f3_local0 = 5.2 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local f3_local2 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local f3_local3 = 0
    local f3_local4 = 80
    local f3_local5 = 5
    local f3_local6 = 5
    Approach_Act_Flex(actor, goals, f3_local0, f3_local1, f3_local2, f3_local3, f3_local4, f3_local5, f3_local6)
    local action0 = 3000
    local action1 = 3001
    local f3_local7 = 3002
    local f3_local8 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance0 = 5.4 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local success_distance1 = 5.4 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 30 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f3_local8)
    elseif random <= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, f3_local8)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local7, TARGET_ENE_0, f3_local8)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act02(actor, goals, _)
    local f4_local0 = 5.2 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f4_local2 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f4_local3 = 0
    local f4_local4 = 80
    local f4_local5 = 5
    local f4_local6 = 5
    Approach_Act_Flex(actor, goals, f4_local0, f4_local1, f4_local2, f4_local3, f4_local4, f4_local5, f4_local6)
    local action0 = 3000
    local action1 = 3005
    local action2 = 3007
    local action3 = 3017
    local f4_local7 = 3018
    local f4_local8 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance0 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local success_distance1 = 3.3 - actor:GetMapHitRadius(TARGET_SELF) + 1.5
    local success_distance2 = 5.9 - actor:GetMapHitRadius(TARGET_SELF) + 2
    local success_distance3 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 1.5
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 30 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f4_local8)
    elseif random <= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance2)
        local f4_local9 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action3, TARGET_ENE_0, success_distance3)
        f4_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local7, TARGET_ENE_0, f4_local8)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance2)
        local f4_local9 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action3, TARGET_ENE_0, success_distance3)
        f4_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local7, TARGET_ENE_0, f4_local8)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act03(actor, goals, _)
    local f5_local0 = 8.6 - actor:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 8.6 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f5_local2 = 8.6 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f5_local3 = 0
    local f5_local4 = 80
    local f5_local5 = 5
    local f5_local6 = 5
    Approach_Act_Flex(actor, goals, f5_local0, f5_local1, f5_local2, f5_local3, f5_local4, f5_local5, f5_local6)
    local action = 3003
    local f5_local7 = 3002
    local f5_local8 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance = 5.4 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f5_local7, TARGET_ENE_0, f5_local8)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act04(arg0, goals, _)
    local f6_local0 = 3.9 - arg0:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 3.9 - arg0:GetMapHitRadius(TARGET_SELF) + 0.5
    local f6_local2 = 3.9 - arg0:GetMapHitRadius(TARGET_SELF) + 0.5
    local f6_local3 = 0
    local f6_local4 = 80
    local f6_local5 = 5
    local f6_local6 = 5
    Approach_Act_Flex(arg0, goals, f6_local0, f6_local1, f6_local2, f6_local3, f6_local4, f6_local5, f6_local6)
    local action0 = 3004
    local action1 = 3005
    local action2 = 3017
    local f6_local7 = 3018
    local f6_local8 = 5 - arg0:GetMapHitRadius(TARGET_SELF)
    local success_distance0 = 5.2 - arg0:GetMapHitRadius(TARGET_SELF) + 0.5
    local success_distance1 = 5.9 - arg0:GetMapHitRadius(TARGET_SELF) + 0.5
    local success_distance2 = 5.2 - arg0:GetMapHitRadius(TARGET_SELF) + 0.5
    local turn_time_before = 0
    local front_decision_angle = 0
    if arg0:GetRandam_Int(1, 100) <= 50 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f6_local8)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
        local f6_local9 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance2)
        f6_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f6_local7, TARGET_ENE_0, f6_local8)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act05(actor, goals, _)
    local f7_local0 = 3.9 - actor:GetMapHitRadius(TARGET_SELF)
    local f7_local1 = 3.9 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local f7_local2 = 3.9 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local f7_local3 = 0
    local f7_local4 = 80
    local f7_local5 = 5
    local f7_local6 = 5
    Approach_Act_Flex(actor, goals, f7_local0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, f7_local6)
    local action0 = 3004
    local action1 = 3005
    local action2 = 3007
    local action3 = 3017
    local f7_local7 = 3018
    local f7_local8 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance0 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local success_distance1 = 3.3 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local success_distance2 = 5.9 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local success_distance3 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 20 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance2)
        local f7_local9 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action3, TARGET_ENE_0, success_distance3)
        f7_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local7, TARGET_ENE_0, f7_local8)
    elseif random <= 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance1, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance2)
        local f7_local9 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action3, TARGET_ENE_0, success_distance3)
        f7_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local7, TARGET_ENE_0, f7_local8)
    elseif random <= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f7_local8)
    elseif random <= 80 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance2)
        local f7_local9 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action3, TARGET_ENE_0, success_distance3)
        f7_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local7, TARGET_ENE_0, f7_local8)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance2)
        local f7_local9 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action3, TARGET_ENE_0, success_distance3)
        f7_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f7_local7, TARGET_ENE_0, f7_local8)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act06(actor, goals, _)
    local f8_local0 = 5.2 - actor:GetMapHitRadius(TARGET_SELF)
    local f8_local1 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local f8_local2 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local f8_local3 = 0
    local f8_local4 = 80
    local f8_local5 = 5
    local f8_local6 = 5
    Approach_Act_Flex(actor, goals, f8_local0, f8_local1, f8_local2, f8_local3, f8_local4, f8_local5, f8_local6)
    local action0 = 3005
    local action1 = 3017
    local f8_local7 = 3018
    local f8_local8 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance0 = 5.9 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local success_distance1 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
    local f8_local9 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
    f8_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f8_local7, TARGET_ENE_0, f8_local8)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act07(actor, goals, _)
    local f9_local0 = 5.2 - actor:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local f9_local2 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local f9_local3 = 0
    local f9_local4 = 80
    local f9_local5 = 5
    local f9_local6 = 5
    Approach_Act_Flex(actor, goals, f9_local0, f9_local1, f9_local2, f9_local3, f9_local4, f9_local5, f9_local6)
    local action0 = 3005
    local action1 = 3007
    local action2 = 3017
    local f9_local7 = 3018
    local f9_local8 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance0 = 3.3 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local success_distance1 = 5.9 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local success_distance2 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
    local f9_local9 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance2)
    f9_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f9_local7, TARGET_ENE_0, f9_local8)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act08(actor, goals, _)
    local f10_local0 = 3.3 - actor:GetMapHitRadius(TARGET_SELF)
    local f10_local1 = 3.3 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local f10_local2 = 3.3 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local f10_local3 = 0
    local f10_local4 = 80
    local f10_local5 = 5
    local f10_local6 = 5
    Approach_Act_Flex(actor, goals, f10_local0, f10_local1, f10_local2, f10_local3, f10_local4, f10_local5, f10_local6)
    local action0 = 3007
    local action1 = 3005
    local action2 = 3017
    local f10_local7 = 3018
    local f10_local8 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance0 = 3.3 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local success_distance1 = 5.9 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local success_distance2 = 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random <= 30 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, f10_local8)
    elseif random <= 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
        local f10_local9 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance2)
        f10_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f10_local7, TARGET_ENE_0, f10_local8)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, DistToAtt5, turn_time_before, front_decision_angle)
        local f10_local9 = goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, success_distance2)
        f10_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f10_local7, TARGET_ENE_0, f10_local8)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act09(arg0, goals, _)
    local action = 3015
    local f11_local0 = 3016
    local f11_local1 = 5 - arg0:GetMapHitRadius(TARGET_SELF)
    local success_distance = 13 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local turn_time_before = 0
    local front_decision_angle = 0
    local f11_local2 = goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    f11_local2:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f11_local0, TARGET_ENE_0, f11_local1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act10(arg0, goals, _)
    local f12_local0 = 13 - arg0:GetMapHitRadius(TARGET_SELF)
    local f12_local1 = 13 - arg0:GetMapHitRadius(TARGET_SELF) + 0.5
    local f12_local2 = 13 - arg0:GetMapHitRadius(TARGET_SELF) + 0.5
    local f12_local3 = 0
    local f12_local4 = 0
    local f12_local5 = 5
    local f12_local6 = 5
    Approach_Act_Flex(arg0, goals, f12_local0, f12_local1, f12_local2, f12_local3, f12_local4, f12_local5, f12_local6)
    local f12_local7 = 3016
    local f12_local8 = 5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f12_local9 = 0
    local f12_local10 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f12_local7, TARGET_ENE_0, f12_local8, f12_local9, f12_local10)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act11(arg0, goals, _)
    local f13_local0 = 5.9 - arg0:GetMapHitRadius(TARGET_SELF)
    local f13_local1 = 5.9 - arg0:GetMapHitRadius(TARGET_SELF) + 0.5
    local f13_local2 = 5.9 - arg0:GetMapHitRadius(TARGET_SELF) + 0.5
    local f13_local3 = 0
    local f13_local4 = 0
    local f13_local5 = 5
    local f13_local6 = 5
    Approach_Act_Flex(arg0, goals, f13_local0, f13_local1, f13_local2, f13_local3, f13_local4, f13_local5, f13_local6)
    local action = 3017
    local f13_local7 = 3018
    local f13_local8 = 5 - arg0:GetMapHitRadius(TARGET_SELF)
    local success_distance = 5.2 - arg0:GetMapHitRadius(TARGET_SELF) + 1
    local turn_time_before = 0
    local front_decision_angle = 0
    local f13_local9 = goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle)
    f13_local9:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f13_local7, TARGET_ENE_0, f13_local8)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act12(arg0, goals, _)
    local f14_local0 = 3019
    local f14_local1 = 5 - arg0:GetMapHitRadius(TARGET_SELF) + 3
    local f14_local2 = 0
    local f14_local3 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f14_local0, TARGET_ENE_0, f14_local1, f14_local2, f14_local3)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act13(actor, goals, _)
    local action0 = 3005
    local action1 = 3015
    local f15_local0 = 3016
    local f15_local1 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local success_distance0 = 3.2 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local success_distance1 = 13 - actor:GetMapHitRadius(TARGET_SELF) + 0.5
    local turn_time_before = 0
    local front_decision_angle = 0
    actor:GetRandam_Int(1, 100)
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance0, turn_time_before, front_decision_angle)
    goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, success_distance1)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f15_local0, TARGET_ENE_0, f15_local1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act14(arg0, goals, _)
    arg0:SetTimer(0, 3)
    arg0:GetStringIndexedNumber("Dist_SideStep")
    local f16_local0 = nil
    local f16_local1 = nil
    local f16_local2 = nil
    if arg0:GetRandam_Int(0, 1) == 0 then
        f16_local0 = -90
        f16_local1 = arg0:GetStringIndexedNumber("Dist_SideStep")
        f16_local2 = 90
    else
        f16_local0 = 90
        f16_local1 = arg0:GetStringIndexedNumber("Dist_SideStep")
        f16_local2 = -90
    end
    if SpaceCheck(arg0, goals, f16_local0, f16_local1) then
        if f16_local0 == -90 then
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 2.5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 2.5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 0)
        end
    elseif SpaceCheck(arg0, goals, f16_local2, f16_local1) then
        if f16_local2 == -90 then
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 2.5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_SpinStep, 2.5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 0)
        end
    else
        goals:ClearSubGoal()
        return
    end
    goals:AddSubGoal(GOAL_Silverknight141000_spearStepAttack, 4)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function SpearSilverKnight_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 30)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function SpearSilverKnight_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_Silverknight141010_spearAfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    if actor:IsInterupt(INTERUPT_Damaged) and actor:GetNumber(1) == 0 then
        if InsideRange(actor, goals, 0, 180, -99, 2) then
            if actor:GetRandam_Int(1, 100) <= 80 then
                goals:ClearSubGoal()
                if actor:GetRandam_Int(1, 100) <= 50 then
                    local random0 = actor:GetRandam_Int(1, 100)
                    if random0 <= 20 then
                        goals:AddSubGoal(GOAL_COMMON_LeaveTarget, actor:GetRandam_Float(2, 3), TARGET_ENE_0, 7, TARGET_ENE_0, true, 9910)
                    elseif random0 <= 60 then
                        goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(2, 3), TARGET_ENE_0, 0, actor:GetRandam_Float(15, 30), true, true, 9910)
                    else
                        goals:AddSubGoal(GOAL_COMMON_SidewayMove, actor:GetRandam_Float(2, 3), TARGET_ENE_0, 1, actor:GetRandam_Float(15, 30), true, true, 9910)
                    end
                else
                    local random0 = actor:GetRandam_Int(1, 100)
                    if random0 <= 20 then
                        goals:AddSubGoal(GOAL_COMMON_SpinStep, 1.5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, actor:GetStringIndexedNumber("Dist_BackStep"))
                    elseif random0 <= 60 then
                        goals:AddSubGoal(GOAL_COMMON_SpinStep, 1.5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, actor:GetStringIndexedNumber("Dist_SideStep"))
                    else
                        goals:AddSubGoal(GOAL_COMMON_SpinStep, 1.5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, actor:GetStringIndexedNumber("Dist_SideStep"))
                    end
                end
                return true
            end
        elseif InsideRange(actor, goals, 180, 180, -99, 3.5) and 80 >= fate then
            goals:ClearSubGoal()
            local random1 = actor:GetRandam_Int(1, 100)
            if random1 <= 40 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 1.5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, actor:GetStringIndexedNumber("Dist_BackStep"))
            elseif random1 <= 70 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 1.5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, actor:GetStringIndexedNumber("Dist_SideStep"))
            else
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 1.5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, actor:GetStringIndexedNumber("Dist_SideStep"))
            end
            SpearSilverKnight_StartObserveArea(actor)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_SuccessGuard) and InsideRange(actor, goals, 0, 180, -99, 4) and actor:GetRandam_Int(1, 100) <= 80 then
        goals:ClearSubGoal()
        local random2 = actor:GetRandam_Int(1, 100)
        if random2 <= 65 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 4, 3000, TARGET_ENE_0, 5.4 - actor:GetMapHitRadius(TARGET_SELF) + 1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 4, 3001, TARGET_ENE_0, 5.4 - actor:GetMapHitRadius(TARGET_SELF) + 1)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 4, 3002, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
        elseif random2 <= 90 then
            local random0 = goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 4, 3017, TARGET_ENE_0, 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 1.5, 0, 0)
            random0:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 4, 3018, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
        else
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 4, 3004, TARGET_ENE_0, 3.9 - actor:GetMapHitRadius(TARGET_SELF) + 1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 4, 3005, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
        end
        return true
    elseif actor:IsInterupt(INTERUPT_UseItem) and actor:IsStartAttack() == false then
        if InsideRange(actor, goals, 0, 180, 7, 999) then
            if actor:GetRandam_Int(1, 100) <= 85 then
                goals:ClearSubGoal()
                SpearSilverKnight_Act10(actor, goals, paramTbl)
                return true
            end
        elseif InsideRange(actor, goals, 0, 90, 4, 7) then
            if actor:GetRandam_Int(1, 100) <= 85 then
                goals:ClearSubGoal()
                SpearSilverKnight_Act03(actor, goals, paramTbl)
                return true
            end
        elseif InsideRange(actor, goals, 0, 240, -99, 4) and actor:GetRandam_Int(1, 100) <= 90 then
            goals:ClearSubGoal()
            return true
        end
    end
    if actor:HasSpecialEffectId(TARGET_SELF, 10830) == true then
        local random1 = 0
        local random2 = 3020
        local random0 = 100
        if ReactBackstab_Act(actor, goals, random1, random2, random0) then
            return true
        end
    end
    return false
end

RegisterTableGoal(GOAL_Silverknight141010_spearAfterAttackAct, "GOAL_Silverknight141010_spearAfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Silverknight141010_spearAfterAttackAct, true)

Goal.Activate = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:GetToTargetAngle(TARGET_ENE_0)
    actor:SetStringIndexedNumber("DistMin_Inter_AAA", -99)
    actor:SetStringIndexedNumber("DistMax_Inter_AAA", 8)
    actor:SetStringIndexedNumber("Odds_Guard_AAA", 100)
    if distance >= 5 then
        actor:SetStringIndexedNumber("Odds_NoAct_AAA", 10)
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 90)
    elseif distance >= 2.5 then
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 85)
        actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 10)
        actor:SetStringIndexedNumber("Odds_Backstep_AAA", 5)
        actor:SetStringIndexedNumber("Odds_BsAndSide_AAA", 5)
    else
        actor:SetStringIndexedNumber("Odds_BackAndSide_AAA", 70)
        actor:SetStringIndexedNumber("Odds_Sidestep_AAA", 10)
        actor:SetStringIndexedNumber("Odds_Backstep_AAA", 10)
        actor:SetStringIndexedNumber("Odds_BsAndSide_AAA", 10)
    end
    goals:AddSubGoal(GOAL_COMMON_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Interrupt = function (_, _, _)
    return false
end

RegisterTableGoal(GOAL_Silverknight141000_spearStepAttack, "GOAL_Silverknight141000_spearStepAttack")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Silverknight141000_spearStepAttack, true)

Goal.Activate = function (_, actor, goals)
    if InsideRange(actor, goals, 0, 180, -99, 3) then
        local random = actor:GetRandam_Int(1, 100)
        if actor:IsTargetGuard(TARGET_ENE_0) then
            if random <= 15 then
                goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 4, 3004, TARGET_ENE_0, 3.9 - actor:GetMapHitRadius(TARGET_SELF) + 1, 0, 0)
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 4, 3005, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
            elseif random <= 55 then
                local f25_local0 = goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 4, 3017, TARGET_ENE_0, 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 1.5, 0, 0)
                f25_local0:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
                goals:AddSubGoal(GOAL_COMMON_ComboFinal, 4, 3018, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
            else
                goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, 3007, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
            end
        elseif random <= 30 then
            goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 4, 3004, TARGET_ENE_0, 3.9 - actor:GetMapHitRadius(TARGET_SELF) + 1, 0, 0)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 4, 3005, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
        else
            local f25_local0 = goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 4, 3017, TARGET_ENE_0, 5.2 - actor:GetMapHitRadius(TARGET_SELF) + 1.5, 0, 0)
            f25_local0:TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 4, 3018, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
        end
    elseif InsideRange(actor, goals, 0, 180, 3, 4.5) then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 4, 3000, TARGET_ENE_0, 5.4 - actor:GetMapHitRadius(TARGET_SELF) + 1, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 4, 3001, TARGET_ENE_0, 5.4 - actor:GetMapHitRadius(TARGET_SELF) + 1)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 4, 3002, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF))
    elseif InsideRange(actor, goals, 0, 120, 4.5, 6) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, 3003, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
    elseif InsideRange(actor, goals, 0, 180, 6, 12) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, 3016, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
    elseif InsideRange(actor.goai, 180, 180, -99, 2.5) then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, 3019, TARGET_ENE_0, 5 - actor:GetMapHitRadius(TARGET_SELF), 0, 0)
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
