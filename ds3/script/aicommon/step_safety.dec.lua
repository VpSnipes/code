RegisterTableGoal(GOAL_COMMON_StepSafety, "StepSafety")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_StepSafety, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StepSafety, 0, "?O?X?e?b?v?D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StepSafety, 1, "??X?e?b?v?D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StepSafety, 2, "???X?e?b?v?D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StepSafety, 3, "?E?X?e?b?v?D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StepSafety, 4, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StepSafety, 5, "???S?`?F?b?N????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StepSafety, 6, "?X?e?b?v?O??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_StepSafety, 7, "???s?s???????????????", 0)

Goal.Activate = function (_, arg1, goals)
    local f1_local0 = {}
    local f1_local1 = {}
    local f1_local2 = {f1_local3, f1_local4, f1_local5, f1_local6}
    local f1_local3 = 6000
    local f1_local4 = 6001
    local f1_local5 = 6002
    local f1_local6 = 6003
    f1_local3 = {f1_local4, f1_local5, f1_local6, f1_local7}
    f1_local4 = AI_DIR_TYPE_F
    f1_local5 = AI_DIR_TYPE_B
    f1_local6 = AI_DIR_TYPE_L
    local f1_local7 = AI_DIR_TYPE_R
    f1_local4 = {f1_local5, f1_local6, f1_local7, f1_local8}
    f1_local5 = 0
    f1_local6 = 180
    f1_local7 = -90
    local f1_local8 = 90
    f1_local5 = table.getn(f1_local2)
    f1_local6 = goals:GetParam(f1_local5)
    f1_local7 = goals:GetParam(f1_local5 + 1)
    f1_local8 = goals:GetParam(f1_local5 + 2)
    for i = goals:GetParam(f1_local5 + 3), f1_local5 - 1, 0 - 1 do
        if goals:GetParam(f1_local11) >= 0 then
            for i = table.getn(f1_local0) + 1, i - 1, 1 - 1 do
                if f1_local0[f1_local14] < goals:GetParam(f1_local11) then
                    local i = f1_local14
                    break
                end
            end
            table.insert(f1_local0, i, goals:GetParam(f1_local11))
            table.insert(f1_local1, i, f1_local11 + 1)

        end
    end
    for , table.getn(f1_local0), 1 - 1 do
        local i = f1_local3[f1_local1[f1_local11]]
        local f1_local14 = arg1:GetMapHitRadius(TARGET_SELF)
        if f1_local7 <= arg1:GetExistMeshOnLineDistEx(TARGET_SELF, i, f1_local7 + 3, f1_local14, f1_local14) and not arg1:IsExistChrOnLineSpecifyAngle(TARGET_SELF, f1_local4[f1_local1[f1_local11]], f1_local7, AI_SPA_DIR_TYPE_TargetF) then
            goals:SetNumber(0, 0)
            goals:AddSubGoal(GOAL_COMMON_SpinStep, goals:GetLife(), f1_local2[f1_local1[f1_local11]], f1_local6, f1_local8, AI_DIR_TYPE_B, -1)
            return
        end
    end
    if i == false then
        goals:SetNumber(0, 1)
    end


end

Goal.Update = function (_, _, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        if arg2:GetNumber(0) == 1 then
            return GOAL_RESULT_Failed
        else
            return GOAL_RESULT_Success
        end
    else
        return GOAL_RESULT_Continue
    end
end
