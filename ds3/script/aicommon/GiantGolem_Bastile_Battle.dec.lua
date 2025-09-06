RegisterTableGoal(GOAL_GiantGolem_Bastile_Battle, "GiantGolem_Bastile_Battle_uhaha")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_GiantGolem_Bastile_Battle, true)

Goal.Initialize = function (arg0, arg1, arg2, _)
    print("?n???S ?C?x???g??X?^?[?g")
    _COMMON_InitEnemyAct(arg0, arg1, arg2)
end

Goal.Activate = function (arg0, arg1, goals)
    _COMMON_SetEnemyActRate(arg0, arg1, goals, 0)
    if arg1:IsInsideTargetRegion(TARGET_ENE_0, 3902500) then
        arg1:SetStringIndexedNumber("ActRate01", 1)
        arg1:SetStringIndexedNumber("ActRate02", 1)
        arg1:SetStringIndexedNumber("ActRate03", 1)
        arg1:SetStringIndexedNumber("ActRate04", 1)
        arg1:SetStringIndexedNumber("ActRate05", 1)
    elseif arg1:IsInsideTargetRegion(TARGET_ENE_0, 3902501) then
        if flag_LastAttackLeftSlash == true then
            arg1:SetStringIndexedNumber("ActRate10", 1)
        else
            arg1:SetStringIndexedNumber("ActRate07", 1)
            arg1:SetStringIndexedNumber("ActRate09", 1)
            arg1:SetStringIndexedNumber("ActRate10", 1)
        end
    elseif arg1:IsInsideTargetRegion(TARGET_ENE_0, 3902502) then
        arg1:SetStringIndexedNumber("ActRate01", 1)
        arg1:SetStringIndexedNumber("ActRate02", 1)
        arg1:SetStringIndexedNumber("ActRate03", 1)
        arg1:SetStringIndexedNumber("ActRate04", 1)
        arg1:SetStringIndexedNumber("ActRate05", 1)
    elseif arg1:IsInsideTargetRegion(TARGET_ENE_0, 3902503) then
        arg1:SetStringIndexedNumber("ActRate01", 1)
    elseif arg1:IsInsideTargetRegion(TARGET_ENE_0, 3902504) then
        arg1:SetStringIndexedNumber("ActRate06", 1)
    elseif arg1:IsInsideTargetRegion(TARGET_ENE_0, 3902505) then
        arg1:SetStringIndexedNumber("ActRate11", 1)
    end
    local f2_local0 = _COMMON_SelectEnemyAct(arg0, arg1, goals, TARGET_ENE_0, 0, 0)
    if f2_local0 ~= nil then
        f2_local0(arg0, arg1, goals, nil)
    else
        print("??????I?????????")
        goals:AddSubGoal(GOAL_COMMON_Wait, 0.01, TARGET_NONE, 0, 0, 0)
    end
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.ActBase01 = 2003000

Goal.Act01 = function (_, arg1, goals, _)
    local f4_local0 = 3000
    local f4_local1 = 0
    arg1:SetEventMoveTarget(3902300)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, POINT_EVENT, f4_local1, f4_local0)
    return 100
end

Goal.ActBase02 = 2003001

Goal.Act02 = function (_, _, goals, _)
    local f5_local0 = 3001
    local f5_local1 = 0
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, TARGET_ENE_0, f5_local1, f5_local0)
    return 100
end

Goal.ActBase03 = 2003002

Goal.Act03 = function (_, _, goals, _)
    local f6_local0 = 3002
    local f6_local1 = 0
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, TARGET_ENE_0, f6_local1, f6_local0)
    return 100
end

Goal.ActBase04 = 2003003

Goal.Act04 = function (_, arg1, goals, _)
    local f7_local0 = 3003
    local f7_local1 = 0
    if arg1:IsInsideTargetRegion(TARGET_ENE_0, 3902500) then
        arg1:SetEventMoveTarget(3902301)
        goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, POINT_EVENT, f7_local1, f7_local0)
    elseif arg1:IsInsideTargetRegion(TARGET_ENE_0, 3902502) then
        arg1:SetEventMoveTarget(3902300)
        goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, POINT_EVENT, f7_local1, f7_local0)
    end
    return 100
end

Goal.ActBase05 = 2003004

Goal.Act05 = function (_, _, goals, _)
    local f8_local0 = 3004
    local f8_local1 = 0
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, TARGET_ENE_0, f8_local1, f8_local0)
    return 100
end

Goal.ActBase06 = 2003005

Goal.Act06 = function (_, arg1, goals, _)
    local f9_local0 = 3005
    local f9_local1 = 0
    arg1:SetEventMoveTarget(3902309)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, POINT_EVENT, f9_local1, f9_local0)
    return 100
end

Goal.ActBase07 = 2003006

Goal.Act07 = function (_, _, goals, _)
    local f10_local0 = 3006
    local f10_local1 = 0
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, TARGET_ENE_0, f10_local1, f10_local0)
    return 100
end

Goal.ActBase08 = 2003007

Goal.Act08 = function (_, _, goals, _)
    local f11_local0 = 3007
    local f11_local1 = 0
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, TARGET_ENE_0, f11_local1, f11_local0)
    return 100
end

Goal.ActBase09 = 2003008

Goal.Act09 = function (_, _, goals, _)
    local f12_local0 = 3008
    local f12_local1 = 0
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, TARGET_ENE_0, f12_local1, f12_local0)
    return 100
end

Goal.ActBase10 = 2003009

Goal.Act10 = function (_, arg1, goals, _)
    local f13_local0 = 3009
    local f13_local1 = 0
    arg1:SetEventMoveTarget(3902303)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, POINT_EVENT, f13_local1, f13_local0)
    return 100
end

Goal.ActBase11 = 2003010

Goal.Act11 = function (_, arg1, goals, _)
    local f14_local0 = 3010
    local f14_local1 = 0
    arg1:SetEventMoveTarget(3902304)
    goals:AddSubGoal(GOAL_EnemyMultiAttack, 10, POINT_EVENT, f14_local1, f14_local0)
    return 100
end
