function Template_Activate(_, _)
end

function Template_Update(_, _)
    return GOAL_RESULT_Continue
end

function Template_Terminate(_, _)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Template, true)

function Template_Interupt(_, _)
    return false
end
