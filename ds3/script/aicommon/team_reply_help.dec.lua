function TeamReplyHelp_Activate(actor, goals)
    local min = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_MinWaitTime)
    local max = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_MaxWaitTime)
    local random = actor:GetRandam_Float(min, max)
    goals:AddSubGoal(GOAL_COMMON_Wait, random, TARGET_SELF)
    actor:TeamHelp_Reply()
    local f1_local0 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_ReplyActionId)
    if f1_local0 ~= -1 then
        goals:AddSubGoal(GOAL_COMMON_Attack, goals:GetLife(), f1_local0, TARGET_FRI_0, DIST_None)
    end
    local f1_local1 = 1
    local f1_local2 = 2
    local f1_local3 = 3
    local f1_local4 = 4
    local f1_local5 = 5
    local f1_local6 = 6
    local f1_local7 = 7
    local f1_local8 = actor:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_ReplyBehaviorType)
    if f1_local8 == 0 then
        if actor:GetDist(TARGET_FRI_0) > 3 then
            goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goals:GetLife(), TARGET_FRI_0, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, true)
        else
            goals:AddSubGoal(GOAL_COMMON_Stay, goals:GetLife(), 0, TARGET_FRI_0)
        end
    elseif f1_local8 == f1_local1 then
        if actor:GetDist(TARGET_FRI_0) > 3 then
            goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goals:GetLife(), TARGET_FRI_0, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, false)
        else
            goals:AddSubGoal(GOAL_COMMON_Stay, goals:GetLife(), 0, TARGET_FRI_0)
        end
    elseif f1_local8 == f1_local2 then
        if actor:GetDist(TARGET_FRI_0) > 3 then
            goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goals:GetLife(), TARGET_FRI_0, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, true)
        else
            goals:AddSubGoal(GOAL_COMMON_Stay, goals:GetLife(), 0, TARGET_FRI_0)
        end
    elseif f1_local8 == f1_local3 then
        if actor:GetDist(TARGET_FRI_0) > 3 then
            goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goals:GetLife(), TARGET_FRI_0, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, false)
        else
            goals:AddSubGoal(GOAL_COMMON_Stay, goals:GetLife(), 0, TARGET_FRI_0)
        end
    elseif f1_local8 == f1_local4 then
    elseif f1_local8 == f1_local5 then
    elseif f1_local8 == f1_local6 then
        if actor:GetDist(POINT_AI_FIXED_POS) > 2 then
            goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goals:GetLife(), POINT_AI_FIXED_POS, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, false)
        else
            goals:AddSubGoal(GOAL_COMMON_Stay, goals:GetLife(), 0, POINT_AI_FIXED_POS)
        end
    elseif f1_local8 == f1_local7 then
        if actor:GetDist(POINT_AI_FIXED_POS) > 2 then
            goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goals:GetLife(), POINT_AI_FIXED_POS, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, false)
        else
            goals:AddSubGoal(GOAL_COMMON_Stay, goals:GetLife(), 0, POINT_AI_FIXED_POS)
        end
    end
end

function TeamReplyHelp_Update(_, _)
end

function TeamReplyHelp_Terminate(arg0, _)
    arg0:SetNumber(2, 2)
    if arg0:ChkNearCorpsePos(3) then
        arg0:SetNumber(2, 3)
    end
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_TeamReplyHelp, true)

function TeamReplyHelp_Interupt(_, _)
    return false
end
