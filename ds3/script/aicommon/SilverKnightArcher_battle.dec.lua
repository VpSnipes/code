RegisterTableGoal(GOAL_Silverknight141020_archerBattle, "GOAL_Silverknight141020_archerBattle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Silverknight141020_archerBattle, true)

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
    if InsideDir(actor, goals, 180, 270) then
        probabilities[20] = 100
    elseif distance >= 10 then
        probabilities[1] = 80
    else
        probabilities[1] = 80
    end
    acts[1] = REGIST_FUNC(actor, goals, ArcherSilverKnight_Act01)
    acts[2] = REGIST_FUNC(actor, goals, ArcherSilverKnight_Act02)
    acts[20] = REGIST_FUNC(actor, goals, ArcherSilverKnight_Act20)
    Common_Battle_Activate(actor, goals, probabilities, acts, REGIST_FUNC(actor, goals, ArcherSilverKnight_ActAfter_AdjustSpace), f2_local0)
end

function ArcherSilverKnight_Act01(arg0, goals, _)
    local action = 3000
    local f3_local0 = 99 - arg0:GetMapHitRadius(TARGET_SELF)
    local success_distance = 50 - arg0:GetMapHitRadius(TARGET_SELF)
    local turn_time_before = 1.5
    local front_decision_angle = 60
    if arg0:GetRandam_Int(1, 100) <= 75 then
        goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, action, TARGET_ENE_0, f3_local0, turn_time_before, front_decision_angle, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, action, TARGET_ENE_0, success_distance, turn_time_before, front_decision_angle, 0, 0)
        goals:AddSubGoal(GOAL_COMMON_ComboFinal, 10, Attack3, TARGET_ENE_0, f3_local0, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function ArcherSilverKnight_Act02(arg0, goals, _)
    local f4_local0 = 3002
    local f4_local1 = 99 - arg0:GetMapHitRadius(TARGET_SELF)
    local f4_local2 = 1.5
    local f4_local3 = 60
    goals:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, f4_local0, TARGET_ENE_0, f4_local1, f4_local2, f4_local3, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

function ArcherSilverKnight_Act20(_, goals, _)
    goals:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 15)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function ArcherSilverKnight_ActAfter_AdjustSpace(_, goals, _)
    goals:AddSubGoal(GOAL_Silverknight141020_archerAfterAttackAct, 10)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, _, _)
    return false
end

RegisterTableGoal(GOAL_Silverknight141020_archerAfterAttackAct, "GOAL_Silverknight141020_archerAfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Silverknight141020_archerAfterAttackAct, true)

Goal.Activate = function (_, arg1, goals)
    arg1:GetToTargetAngle(TARGET_ENE_0)
    arg1:SetStringIndexedNumber("DistMin_Inter_AAA", 3)
    arg1:SetStringIndexedNumber("DistMax_Inter_AAA", 999)
    arg1:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
    arg1:SetStringIndexedNumber("Ang_Inter_AAA", 180)
    if arg1:GetDist(TARGET_ENE_0) >= 10 then
        goals:AddSubGoal(GOAL_COMMON_Wait, arg1:GetRandam_Float(1, 2))
    else
        goals:AddSubGoal(GOAL_COMMON_Wait, arg1:GetRandam_Float(0, 1))
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end
