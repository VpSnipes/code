RegisterTableGoal(GOAL_Sullivan_515000_Battle, "GOAL_Sullivan_515000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Sullivan_515000_Battle, true)

Goal.Initialize = function (_, arg1, _, _)
    arg1:SetNumber(0, 0)
end

Goal.Activate = function (_, _, _)
end

Goal.Update = function (arg0, arg1, arg2)
    return Update_Default_NoSubGoal(arg0, arg1, arg2)
end

Goal.Terminate = function (_, _, _)
end

Goal.Interrupt = function (_, _, _)
    return false
end
