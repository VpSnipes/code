REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround, 0, "???????~????a", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround, 1, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround, 2, "?G????????ûÐ??", 0)

function WalkAround_Activate(arg0, goals)
    local f1_local0 = goals:GetParam(0)
    local f1_local1 = goals:GetParam(1)
    goals:GetParam(2)
    local f1_local2 = goals:GetParam(3) ~= 0
    local f1_local3 = 30
    local f1_local4 = POINT_WalkAroundPosition_Home
    if f1_local2 then
        f1_local4 = POINT_WalkAroundPosition_Free
    end
    if f1_local2 then
        arg0:ChangeWalkAroundFreePoint()
    else
        arg0:DecideWalkAroundPos()
    end
    if arg0:GetDist(f1_local4) >= 2 then
        goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, f1_local3, f1_local4, AI_DIR_TYPE_CENTER, f1_local0, TARGET_SELF, f1_local1)
        goals:AddSubGoal(GOAL_COMMON_Wait, arg0:GetRandam_Int(3, 6), TARGET_NONE, 0, 0, 0)
    else
        goals:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_NONE, 0, 0, 0)
    end
end

function WalkAround_Update(arg0, arg1)
    local f2_local0 = arg1:GetParam(2)
    if arg0:IsSearchTarget(TARGET_ENE_0) == true and arg0:GetDist(TARGET_ENE_0) < f2_local0 then
        return GOAL_RESULT_Failed
    else
        return GOAL_RESULT_Continue
    end
end

function WalkAround_Terminate(_, _)
end

function WalkAround_Interupt(_, _)
    return false
end
