function MoveToMovePointAir_Activate(arg0, arg1)
    arg1:GetParam(1)
    arg1:GetParam(3)
    arg1:GetParam(4)
    arg0:SetAIFixedMoveTarget(arg1:GetParam(0), arg1:GetParam(2), 0)
end

function MoveToMovePointAir_Update(_, _)
    return GOAL_RESULT_Continue
end

function MoveToMovePointAir_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_MoveToMovePointAir, true)

function MoveToMovePointAir_Interupt(_, _)
    return false
end
