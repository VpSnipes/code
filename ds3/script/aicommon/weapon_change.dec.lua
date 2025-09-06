RegisterTableGoal(GOAL_COMMON_WeaponChange, "WeaponChange")

Goal.Activate = function (_, _, goals)
    local f1_local0 = goals:GetParam(0)
    local f1_local1 = nil
    if f1_local0 == 0 then
        f1_local1 = 1300
    elseif f1_local0 == 1 then
        f1_local1 = 1310
    elseif f1_local0 == 2 then
        f1_local1 = 1320
    elseif f1_local0 == 3 then
        f1_local1 = 1330
    else
        f1_local1 = 1300
    end
    goals:AddSubGoal(GOAL_COMMON_NonspinningAttack, goals:GetLife(), f1_local1, TARGET_ENE_0, DIST_None)
end

Goal.Update = function (_, _, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end
