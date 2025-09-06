RegisterTableGoal(GOAL_COMMON_FlexibleSideWayMove, "FlexibleSideWayMove")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_FlexibleSideWayMove, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 0, "???D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 1, "?E?D??x", 1)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 3, "???S????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 4, "????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 5, "?h??m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 6, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 7, "??™¦??", 0)

Goal.Activate = function (_, actor, goals)
    local target = goals:GetParam(2)
    local distance = actor:GetDist(target)
    local f1_local0 = goals:GetParam(7)
    local f1_local1 = goals:GetParam(5)
    if distance < goals:GetParam(6) or f1_local0 < distance then
        return
    end
    local f1_local2 = {}
    local f1_local3 = {}
    local f1_local4 = {f1_local5, f1_local6}
    local f1_local5 = AI_DIR_TYPE_L
    local f1_local6 = AI_DIR_TYPE_R
    f1_local5 = {f1_local6, f1_local7}
    f1_local6 = -90
    local f1_local7 = 90
    f1_local6 = goals:GetParam(3)
    for f1_local7 = goals:GetParam(4), 1, 0 - 1 do
        if goals:GetParam(f1_local9) >= 0 then
            for i = table.getn(f1_local2) + 1, i - 1, 1 - 1 do
                if f1_local2[f1_local12] < goals:GetParam(f1_local9) then
                    local i = f1_local12
                    break
                end
            end
            table.insert(f1_local2, i, goals:GetParam(f1_local9))
            table.insert(f1_local3, i, f1_local9 + 1)

        end
    end
    local f1_local9 = -1
    if actor:GetRandam_Float(0, 100) < f1_local1 then
        f1_local9 = 9910
    end
    for , 2, 1 - 1 do
        for , table.getn(f1_local2), 1 - 1 do
            local f1_local14 = f1_local4[f1_local3[f1_local12]]
            if actor:IsExistMeshOnLine(TARGET_SELF, f1_local14, f1_local6) and (not actor:IsExistChrOnLineSpecifyAngle(TARGET_SELF, f1_local5[f1_local3[f1_local12]], f1_local6, AI_SPA_DIR_TYPE_TargetF) or f1_local8 == 2) then
                if f1_local14 == AI_DIR_TYPE_L then
                    goals:AddSubGoal(GOAL_COMMON_SidewayMove, goals:GetLife(), target, 0, f1_local7, true, true, f1_local9, 1)
                elseif f1_local14 == AI_DIR_TYPE_R then
                    goals:AddSubGoal(GOAL_COMMON_SidewayMove, goals:GetLife(), target, 1, f1_local7, true, true, f1_local9, 1)
                end
                return
            end
        end
    end


end

Goal.Update = function (_, actor, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    else
        local target = arg2:GetParam(2)
        local distance = actor:GetDist(target)
        local f2_local0 = arg2:GetParam(7)
        if distance < arg2:GetParam(6) or f2_local0 < distance then
            return GOAL_RESULT_Success
        else
            return GOAL_RESULT_Continue
        end
    end
end
