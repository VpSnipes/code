RegisterTableGoal(GOAL_COMMON_MoveGetwellSpace, "MoveGetwellSpace")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_MoveGetwellSpace, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 0, "???D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 1, "??????D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 2, "?E????D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 3, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 4, "???S?`?F?b?N????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_MoveGetwellSpace, 5, "????s??????????????", 0)

Goal.Activate = function (_, arg1, goals)
    local f1_local0 = {}
    local f1_local1 = {}
    local f1_local2 = {f1_local3, f1_local4, f1_local5}
    local f1_local3 = AI_DIR_TYPE_B
    local f1_local4 = AI_DIR_TYPE_L
    local f1_local5 = AI_DIR_TYPE_R
    f1_local3 = {f1_local4, f1_local5, distance}
    f1_local4 = 180
    f1_local5 = -90
    local distance = 90
    goals:GetParam(3)
    f1_local5 = goals:GetParam(4)
    distance = goals:GetParam(5)
    for goals:GetParam(6), 2, 0 - 1 do
        if goals:GetParam(f1_local7) >= 0 then
            for i = table.getn(f1_local0) + 1, i - 1, 1 - 1 do
                if f1_local0[f1_local10] < goals:GetParam(f1_local7) then
                    local i = f1_local10
                    break
                end
            end
            table.insert(f1_local0, i, goals:GetParam(f1_local7))
            table.insert(f1_local1, i, f1_local7 + 1)

        end
    end
    for , 2, 1 - 1 do
        for , table.getn(f1_local0), 1 - 1 do
            local f1_local11 = f1_local2[f1_local1[i]]
            if arg1:IsExistMeshOnLine(TARGET_SELF, f1_local11, f1_local5) and (not arg1:IsExistChrOnLineSpecifyAngle(TARGET_SELF, f1_local3[f1_local1[i]], f1_local5, AI_SPA_DIR_TYPE_TargetF) or f1_local7 == 2) then
                if f1_local11 == AI_DIR_TYPE_B then
                    goals:AddSubGoal(GOAL_COMMON_LeaveTarget, goals:GetLife(), TARGET_ENE_0, distance, TARGET_ENE_0, true, -1)
                elseif f1_local11 == AI_DIR_TYPE_L then
                    goals:AddSubGoal(GOAL_COMMON_SidewayMove, goals:GetLife(), TARGET_ENE_0, 0, arg1:GetRandam_Int(30, 45), true, true, -1)
                elseif f1_local11 == AI_DIR_TYPE_R then
                    goals:AddSubGoal(GOAL_COMMON_SidewayMove, goals:GetLife(), TARGET_ENE_0, 1, arg1:GetRandam_Int(30, 45), true, true, -1)
                end
                return
            end
        end
    end


end

Goal.Update = function (_, _, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        if arg2:GetParam(5) then
            return GOAL_RESULT_Success
        else
            return GOAL_RESULT_Failed
        end
    else
        return GOAL_RESULT_Continue
    end
end
