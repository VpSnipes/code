RegisterTableGoal(GOAL_KingCastleKight_sword_Battle, "GOAL_KingCastleKight_sword_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_KingCastleKight_sword_Battle, true)

Goal.Initialize = function (_, arg1, _, _)
    arg1:SetTimer(2, 10)
    arg1:SetTimer(3, 20)
    arg1:SetTimer(4, 20)
    arg1:SetTimer(5, 5)
    arg1:SetNumber(0, 0)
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
    local random = actor:GetRandam_Int(1, 100)
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkattr_doAdmirer)
    actor:GetEventRequest()
    if random < 80 and InsideRange(actor, goals, -90, 100, -1, 1.8) then
        probabilities[6] = 99
        probabilities[20] = 1
    elseif random < 80 and InsideRange(actor, goals, 90, 45, -1, 2.5) then
        probabilities[7] = 99
        probabilities[20] = 1
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[20] = 100
    else
        if distance >= 6 then
            probabilities[1] = 35
            probabilities[2] = 20
            probabilities[3] = 0
            probabilities[4] = 45
            probabilities[5] = 0
            probabilities[21] = 0
            probabilities[22] = 0
            if actor:GetNpcThinkParamID() == 128100 and not actor:HasSpecialEffectId(TARGET_SELF, 10801) then
                probabilities[8] = 50
            end
            if actor:GetNpcThinkParamID() == 128200 and not actor:HasSpecialEffectId(TARGET_SELF, 10805) then
                probabilities[9] = 50
            end
        elseif distance >= 4 then
            probabilities[1] = 35
            probabilities[2] = 15
            probabilities[3] = 10
            probabilities[4] = 0
            probabilities[5] = 10
            probabilities[21] = 30
            probabilities[22] = 0
            if actor:GetNpcThinkParamID() == 128100 and not actor:HasSpecialEffectId(TARGET_SELF, 10801) then
                probabilities[8] = 50
            end
            if actor:GetNpcThinkParamID() == 128200 and not actor:HasSpecialEffectId(TARGET_SELF, 10805) then
                probabilities[9] = 50
            end
        elseif distance >= 2 then
            probabilities[1] = 25
            probabilities[2] = 20
            probabilities[3] = 15
            probabilities[4] = 0
            probabilities[5] = 10
            probabilities[21] = 30
            probabilities[22] = 0
        elseif distance >= 1 then
            probabilities[1] = 10
            probabilities[2] = 30
            probabilities[3] = 25
            probabilities[4] = 0
            probabilities[5] = 10
            probabilities[21] = 25
            probabilities[22] = 10
        else
            probabilities[1] = 0
            probabilities[2] = 15
            probabilities[3] = 40
            probabilities[4] = 0
            probabilities[5] = 15
            probabilities[21] = 0
            probabilities[22] = 30
        end
        if actor:HasSpecialEffectAttribute(TARGET_ENE_0, SP_EFFECT_TYPE_TARGET_DOWN) then
            probabilities[1] = probabilities[1] * 1
            probabilities[2] = probabilities[2] * 1
            probabilities[3] = probabilities[3] * 1
            probabilities[4] = probabilities[4] * 1
            probabilities[5] = probabilities[5] * 10
            probabilities[21] = probabilities[21] * 10
            probabilities[22] = probabilities[22] * 10
        elseif actor:IsTargetGuard(TARGET_ENE_0) == true then
            probabilities[1] = probabilities[1] * 10
            probabilities[2] = probabilities[2] * 10
            probabilities[3] = probabilities[3] * 20
            probabilities[4] = probabilities[4] * 1
            probabilities[5] = probabilities[5] * 10
            probabilities[21] = probabilities[21] * 10
            probabilities[22] = probabilities[22] * 10
        elseif actor:IsFinishTimer(3) == true then
            probabilities[1] = probabilities[1] * 10
            probabilities[2] = probabilities[2] * 10
            probabilities[3] = probabilities[3] * 1
            probabilities[4] = probabilities[4] * 10
            probabilities[5] = probabilities[5] * 20
            probabilities[21] = probabilities[21] * 0
            probabilities[22] = probabilities[22] * 0
        elseif actor:IsFinishTimer(4) == true then
            probabilities[1] = probabilities[1] * 1
            probabilities[2] = probabilities[2] * 1
            probabilities[3] = probabilities[3] * 1
            probabilities[4] = probabilities[4] * 1
            probabilities[5] = probabilities[5] * 1
            probabilities[21] = probabilities[21] * 10
            probabilities[22] = probabilities[22] * 10
        elseif actor:GetNumber(0) == 1 then
            actor:SetNumber(0, 0)
            probabilities[1] = probabilities[1] * 1
            probabilities[2] = probabilities[2] * 1
            probabilities[3] = probabilities[3] * 1
            probabilities[4] = probabilities[4] * 1
            probabilities[5] = probabilities[5] * 2
            probabilities[21] = probabilities[21] * 1
            probabilities[22] = probabilities[22] * 1
        end
        probabilities[1] = SetCoolTime(actor, goals, 3000, 5, probabilities[1], 1)
        probabilities[2] = SetCoolTime(actor, goals, 3003, 5, probabilities[2], 1)
        probabilities[3] = SetCoolTime(actor, goals, 3006, 5, probabilities[3], 1)
        if actor:IsFinishTimer(2) == false then
            probabilities[5] = 0
        end
        probabilities[6] = SetCoolTime(actor, goals, 3013, 3, probabilities[6], 1)
        probabilities[7] = SetCoolTime(actor, goals, 3014, 3, probabilities[7], 1)
        probabilities[8] = SetCoolTime(actor, goals, 3021, 45, probabilities[8], 0)
        probabilities[9] = SetCoolTime(actor, goals, 3021, 45, probabilities[9], 0)
    end
    acts[1] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act01)
    acts[2] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act02)
    acts[3] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act03)
    acts[4] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act04)
    acts[5] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act05)
    acts[6] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act06)
    acts[7] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act07)
    acts[8] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act08)
    acts[9] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act09)
    acts[20] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act20)
    acts[21] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act21)
    acts[22] = REGIST_FUNC(actor, goals, KingCastleKight_sword_Act22)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, KingCastleKight_sword_ActAfter_AdjustSpace), f2_local0)
end

function KingCastleKight_sword_Act01(actor, goals, _)
    actor:SetTimer(3, 8)
    local f3_local0 = 5 - actor:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 6
    local f3_local2 = 0
    if f3_local0 <= actor:GetDist(TARGET_ENE_0) then
        Approach_Act(actor, goals, f3_local0, f3_local1, f3_local2, 3)
    end
    local action0 = 3000
    local action1 = 3001
    local action2 = 3002
    local action3 = 3016
    local f3_local3 = 3004
    local f3_local4 = 3015
    local f3_local5 = 3201
    local success_distance = 2.1 - actor:GetMapHitRadius(TARGET_SELF) + 3 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random < 40 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, 6, 0)
    elseif random < 60 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, 6, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action2, TARGET_ENE_0, 4, 0)
    elseif random < 80 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, 6, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, 4, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action3, TARGET_ENE_0, 4, 0)
    elseif random < 90 and actor:IsFinishTimer(2) == true then
        actor:SetTimer(4, 0)
        actor:SetTimer(2, 10)
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, 6, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, 4, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action3, TARGET_ENE_0, 4, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f3_local4, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local5, TARGET_ENE_0, 999, 0)
    else
        actor:SetTimer(4, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, 6, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action2, TARGET_ENE_0, 4, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action3, TARGET_ENE_0, 4, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f3_local3, TARGET_ENE_0, 4, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_sword_Act02(actor, goals, _)
    actor:SetTimer(3, 8)
    local distance = actor:GetDist(TARGET_ENE_0)
    local f4_local0 = 4.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local1 = 6
    local f4_local2 = 0
    if f4_local0 <= distance then
        Approach_Act(actor, goals, f4_local0, f4_local1, f4_local2, 3)
    end
    local action0 = 3003
    local action1 = 3004
    local f4_local3 = 3001
    local f4_local4 = 3015
    local f4_local5 = 3201
    local success_distance = 4.5 - actor:GetMapHitRadius(TARGET_SELF)
    local f4_local6 = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if distance <= 1 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, TARGET_ENE_0, f4_local6, turn_time_before, front_decision_angle, 0, 0)
    elseif random < 10 and actor:IsFinishTimer(2) == true then
        actor:SetTimer(2, 10)
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f4_local4, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local5, TARGET_ENE_0, 999, 0)
    elseif random < 70 then
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, 4, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, 4, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f4_local3, TARGET_ENE_0, 4, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_sword_Act03(arg0, goals, _)
    arg0:SetTimer(3, 0)
    local f5_local0 = 2.5 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local1 = 6
    local f5_local2 = 0
    if f5_local0 <= arg0:GetDist(TARGET_ENE_0) then
        Approach_Act(arg0, goals, f5_local0, f5_local1, f5_local2, 3)
    end
    local f5_local3 = 3006
    local f5_local4 = 4 - arg0:GetMapHitRadius(TARGET_SELF)
    local f5_local5 = 0
    local f5_local6 = 0
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f5_local3, TARGET_ENE_0, f5_local4, f5_local5, f5_local6, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_sword_Act04(actor, goals, _)
    actor:SetTimer(3, 0)
    local f6_local0 = 4.6 - actor:GetMapHitRadius(TARGET_SELF) + 1
    local f6_local1 = -1
    local f6_local2 = 0
    if f6_local0 <= actor:GetDist(TARGET_ENE_0) then
        Approach_Act(actor, goals, f6_local0, f6_local1, f6_local2, 3)
    end
    local action0 = 3005
    local action1 = 3016
    local f6_local3 = 3015
    local f6_local4 = 3200
    local success_distance = 4 - actor:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 0
    local front_decision_angle = 0
    local random = actor:GetRandam_Int(1, 100)
    if random < 30 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    elseif random < 60 and actor:IsFinishTimer(2) == true then
        actor:SetTimer(2, 10)
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, action1, TARGET_ENE_0, 4, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, f6_local3, TARGET_ENE_0, 999, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, f6_local4, TARGET_ENE_0, 999, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action0, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, action1, TARGET_ENE_0, 4, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_sword_Act05(actor, goals, _)
    actor:SetTimer(2, 10)
    actor:SetTimer(3, 8)
    actor:SetTimer(5, 6)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    if distance <= 2 then
        if random < 40 then
            local f7_local0 = goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.5, TARGET_ENE_0, 999, TARGET_ENE_0, true, 9920)
            f7_local0 = f7_local0:SetLifeEndSuccess(true)
            f7_local0:SetTargetRange(1, -999, 5)
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3201, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3201, TARGET_ENE_0, 999, 0)
        end
    elseif distance <= 4 then
        if random < 40 then
            local f7_local0 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 2, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, 9920)
            f7_local0 = f7_local0:SetLifeEndSuccess(true)
            f7_local0:SetTargetRange(1, -999, 5)
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3201, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3200, TARGET_ENE_0, 999, 0, 0)
        end
    elseif distance <= 6 then
        if random < 70 then
            local f7_local0 = goals:AddSubGoal(GOAL_COMMON_ApproachTarget_AlwaysGuard, 1.5, TARGET_ENE_0, 4, TARGET_SELF, true, 9920)
            f7_local0:SetLifeEndSuccess(true)
            f7_local0 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.5, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, 9920)
            f7_local0 = f7_local0:SetLifeEndSuccess(true)
            f7_local0:SetTargetRange(1, -999, 5)
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3201, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3200, TARGET_ENE_0, 999, 0, 0)
        end
    elseif distance <= 9 then
        if random < 50 then
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget_AlwaysGuard, 3, TARGET_ENE_0, 6, TARGET_SELF, true, 9920)
            local f7_local0 = goals:AddSubGoal(GOAL_COMMON_SidewayMove, 1.5, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, 9920)
            f7_local0:SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3200, TARGET_ENE_0, 999, 0, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget_AlwaysGuard, 3, TARGET_ENE_0, 6, TARGET_SELF, true, 9920)
            goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3200, TARGET_ENE_0, 999, 0, 0)
        end
    else
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 3, TARGET_SELF, false, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_sword_Act06(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3013, TARGET_ENE_0, 4 - arg0:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
end

function KingCastleKight_sword_Act07(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3014, TARGET_ENE_0, 4 - arg0:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
end

function KingCastleKight_sword_Act07(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3014, TARGET_ENE_0, 4 - arg0:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
end

function KingCastleKight_sword_Act08(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, 4 - arg0:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
end

function KingCastleKight_sword_Act09(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3022, TARGET_ENE_0, 4 - arg0:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
end

function KingCastleKight_sword_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 90, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingCastleKight_sword_Act21(actor, goals, arg2)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    actor:SetTimer(4, 10)
    if distance > 5 then
        if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 2, TARGET_ENE_0, 0, actor:GetRandam_Int(60, 90), true, true, 0)
        else
            goals:AddSubGoal(GOAL_COMMON_SidewayMove, 2, TARGET_ENE_0, 1, actor:GetRandam_Int(60, 90), true, true, 0)
        end
    elseif actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 2, TARGET_ENE_0, 0, actor:GetRandam_Int(60, 90), true, true, 9910)
    else
        goals:AddSubGoal(GOAL_COMMON_SidewayMove, 2, TARGET_ENE_0, 1, actor:GetRandam_Int(60, 90), true, true, 9910)
    end
    if random < 30 and actor:IsFinishTimer(2) == true and distance < 5 then
        KingCastleKight_sword_Act05(actor, goals, arg2)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingCastleKight_sword_Act22(actor, goals, arg2)
    actor:SetTimer(4, 10)
    local random = actor:GetRandam_Int(1, 100)
    local distance = actor:GetDist(TARGET_ENE_0)
    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.8, TARGET_ENE_0, 4, TARGET_ENE_0, true, 9910)
    if random < 30 and actor:IsFinishTimer(2) == true then
        KingCastleKight_sword_Act05(actor, goals, arg2)
    elseif random < 60 and distance < 3 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 4 - actor:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function KingCastleKight_sword_AdjustSpace(_, _, _)
end

Goal.Update = function (_, arg1, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        if arg1:IsHitAttack() == true then
            arg1:SetNumber(0, 1)
        end
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(5, 10)
    local f19_local0 = 3009
    if actor:IsInterupt(INTERUPT_TargetOutOfRange) then
        local action = 3200
        local turn_time_before = 0
        local front_decision_angle = 0
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 0.3, action, TARGET_ENE_0, 999, turn_time_before, front_decision_angle)
        return true
    elseif distance < 3 and actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) then
        if Counter_Act(actor, goals, random1, f19_local0) then
            goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, ATT3010_DIST_MAX, 0)
            return true
        end
    elseif actor:IsInterupt(INTERUPT_Shoot) then
        actor:SetTimer(3, 0)
        if distance > 2.5 and random0 < 40 and actor:IsFinishTimer(2) == true then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 4, TARGET_ENE_0, 2, TARGET_SELF, false, 9910)
            return true
        end
    elseif actor:IsInterupt(INTERUPT_SuccessGuard) then
        actor:SetNumber(0, 1)
        actor:SetTimer(3, 0)
        local action = actor:GetSp(TARGET_SELF)
        if distance < 6 and random0 < 40 and action > 30 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 2.5, TARGET_SELF, false, 9910)
            return true
        end
    elseif actor:IsInterupt(INTERUPT_UseItem) then
        actor:SetTimer(3, 0)
        if distance > 4 and random0 < 40 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, 2.5, TARGET_SELF, false, 9910)
            return true
        end
    end
    if actor:IsInterupt(INTERUPT_GuardBreak) then
        actor:SetNumber(0, 1)
        actor:SetTimer(3, 0)
        actor:SetTimer(4, 10)
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.1, TARGET_ENE_0, 999, TARGET_SELF, false, 9910)
        return true
    elseif actor:HasSpecialEffectId(TARGET_SELF, 10804) == true then
        local action = 2
        local f19_local1 = 3020
        local turn_time_before = 100
        if ReactBackstab_Act(actor, goals, action, f19_local1, turn_time_before) then
            return true
        end
    end
    return false
end
