RegisterTableGoal(GOAL_KingCastleKight_bow_Battle, "GOAL_KingCastleKight_bow_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_KingCastleKight_bow_Battle, true)

Goal.Initialize = function (_, arg1, _, _)
    arg1:SetTimer(0, 5)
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
    actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    actor:GetEventRequest()
    if actor:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
        probabilities[20] = 100
    elseif distance >= 7 then
        probabilities[1] = 100
        probabilities[2] = 0
        probabilities[5] = 10
    else
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[5] = 100
    end
    acts[1] = REGIST_FUNC(actor, goals, KingCastleKight_bow_Act01)
    acts[2] = REGIST_FUNC(actor, goals, KingCastleKight_bow_Act02)
    acts[5] = REGIST_FUNC(actor, goals, KingCastleKight_bow_Act05)
    acts[20] = REGIST_FUNC(actor, goals, KingCastleKight_bow_Act20)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, KingCastleKight_bow_ActAfter_AdjustSpace), f2_local0)
end

function KingCastleKight_bow_Act01(arg0, goals, _)
    local action = 3000
    local success_distance = 99 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = -1
    local front_decision_angle = 45
    goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, 99 - arg0:GetMapHitRadius(TARGET_SELF), 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_bow_Act02(actor, goals, _)
    actor:GetRandam_Int(1, 100)
    actor:GetDist(TARGET_ENE_0)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 2, TARGET_ENE_0, actor:GetRandam_Int(0, 1), actor:GetRandam_Int(30, 45), true, true, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_bow_Act05(arg0, goals, _)
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 1300, TARGET_ENE_0, 999, 0, 0)
    goals:AddSubGoal(GOAL_COMMON_SidewayMove, 0.5, TARGET_ENE_0, arg0:GetRandam_Int(0, 1), arg0:GetRandam_Int(30, 45), true, true, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_bow_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 2, TARGET_ENE_0, 0, 90, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function KingCastleKight_bow_ActAfter_AdjustSpace(_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interupt = function (_, arg1, goals)
    if arg1:IsLadderAct(TARGET_SELF) then
        return false
    elseif arg1:GetDist(TARGET_ENE_0) < 8 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 1300, TARGET_ENE_0, 999, 0, 0)
        return true
    else
    end
end

RegisterTableGoal(GOAL_KingCastleKight_bow_AfterAttackAct, "GOAL_KingCastleKight_bow_AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_KingCastleKight_bow_AfterAttackAct, true)

Goal.Activate = function (_, arg1, goals)
    arg1:GetToTargetAngle(TARGET_ENE_0)
    arg1:SetStringIndexedNumber("DistMin_AAA", -999)
    arg1:SetStringIndexedNumber("DistMax_AAA", 20)
    arg1:SetStringIndexedNumber("BaseDir_AAA", AI_DIR_TYPE_F)
    arg1:SetStringIndexedNumber("Angle_AAA", 180)
    arg1:SetStringIndexedNumber("DistMin_Inter_AAA", 1)
    arg1:SetStringIndexedNumber("DistMax_Inter_AAA", 10)
    arg1:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
    arg1:SetStringIndexedNumber("Ang_Inter_AAA", 180)
    arg1:SetStringIndexedNumber("Odds_Guard_AAA", 0)
    if arg1:GetDist(TARGET_ENE_0) <= 10 then
        arg1:SetStringIndexedNumber("Odds_NoAct_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_BackAndSide_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_Back_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_Backstep_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_Sidestep_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_BitWait_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_BsAndSide_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_BsAndSs_AAA", 0)
    else
        arg1:SetStringIndexedNumber("Odds_NoAct_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_BackAndSide_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_Back_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_Backstep_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_Sidestep_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_BitWait_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_BsAndSide_AAA", 0)
        arg1:SetStringIndexedNumber("Odds_BsAndSs_AAA", 0)
    end
    goals:AddSubGoal(GOAL_COMMON_AfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
