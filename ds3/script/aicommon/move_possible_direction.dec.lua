RegisterTableGoal(GOAL_COMMON_MoveToPossibleDirection, "MoveToPossibleDirection")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_MoveToPossibleDirection, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 0, "?õT?^?[?Q?b?g", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 1, "????^?[?Q?b?g", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 2, "??????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 3, "????????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 4, "?p?x????x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 5, "????m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 6, "?K?[?h????m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveToPossibleDirection, 7, "???B???•c??", 0)

Goal.Activate = function (_, arg1, goals)
    local f1_local0 = goals:GetParam(0)
    local turning_target = goals:GetParam(1)
    local f1_local1 = goals:GetParam(2)
    local f1_local2 = goals:GetParam(3)
    local f1_local3 = goals:GetParam(4)
    local f1_local4 = goals:GetParam(5)
    local f1_local5 = goals:GetParam(6)
    local distance = goals:GetParam(7)
    local f1_local6 = goals:GetParam(7)
    local f1_local7, f1_local8, f1_local9 = nil
    local f1_local10 = {}
    local f1_local11 = {}
    if f1_local0 == TARGET_SELF then
        f1_local8 = AI_SPA_DIR_TYPE_TargetF
    else
        f1_local8 = AI_SPA_DIR_TYPE_TargetF
        f1_local6 = f1_local6 + arg1:GetToTargetAngle(f1_local0)
    end
    for i = f1_local2, f1_local3, 0 - is_walking do
        for , 2, 1 - 1 do
            if f1_local14 == 1 then
                f1_local7 = f1_local6 - 180 + f1_local13
            else
                f1_local7 = f1_local6 + 180 - f1_local13
            end
            local f1_local15 = table.getn(f1_local10) + 1
            local f1_local16 = math.floor(arg1:GetExistMeshOnLineDistSpecifyAngle(f1_local0, f1_local7, f1_local1 + 0.5, f1_local8))
            if f1_local1 < f1_local16 then
                f1_local16 = f1_local1
            end
            for , table.getn(f1_local10), 1 - 1 do
                if f1_local10[f1_local18] < f1_local16 then
                    f1_local15 = f1_local18
                    break
                end
            end
            table.insert(f1_local10, f1_local15, f1_local16)
            table.insert(f1_local11, f1_local15, f1_local7)

        end
    end
    local f1_local13 = table.getn(f1_local11)
    for i = false, f1_local13, 1 - 1 do
        if not arg1:IsExistChrOnLineSpecifyAngle(f1_local0, f1_local11[is_walking], f1_local1, f1_local8) then
            local i = true
            arg1:SetAIFixedMoveTargetSpecifyAngle(f1_local0, f1_local11[is_walking], f1_local10[is_walking], f1_local8)
            break
        end
    end
    if f1_local13 > 1 and not i then
        arg1:SetAIFixedMoveTargetSpecifyAngle(f1_local0, f1_local11[1], f1_local10[1], f1_local8)
    end
    local is_walking = true
    if arg1:GetRandam_Int(0, 100) <= f1_local4 then
        is_walking = false
    end
    local action = -1
    if arg1:GetRandam_Int(0, 100) <= f1_local5 then
        action = 9910
    end
    if arg1:GetDist(f1_local0) < f1_local1 then
        goals:AddSubGoal(GOAL_COMMON_ApproachTarget, goals:GetLife(), POINT_AI_FIXED_POS, distance, turning_target, is_walking, action)
    end


end

Goal.Update = function (_, _, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end
