REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 1, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 3, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 4, "?K?[?hEzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 5, "?K?[?h?S?[???I???^?C?v", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 6, "?K?[?h?S?[??:???????s?????????????", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_ApproachTarget_ParallelMov, 0, 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ApproachTarget_ParallelMov, true)

function ApproachTarget_ParallelMov_Activate(_, goals)
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, goals:GetLife(), goals:GetParam(0), goals:GetParam(1), goals:GetParam(2), goals:GetParam(3), goals:GetParam(4), goals:GetParam(5), goals:GetParam(6))
end

function ApproachTarget_ParallelMov_Update(arg0, _, _)
    arg0:RequestParallelMove()
    return GOAL_RESULT_Continue
end

function ApproachTarget_ParallelMov_Terminate(_, _)
end

function ApproachTarget_ParallelMov_Interupt(_, _)
    return false
end
