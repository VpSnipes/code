function common10050_Logic(actor)
    local distance = actor:GetDist(TARGET_EVENT)
    if actor:GetEventRequest() == 100 then
        if distance > 0.5 then
            actor:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_EVENT, 0.3, TARGET_SELF, false, -1)
        else
            actor:AddTopGoal(GOAL_COMMON_Wait, 0.4, TARGET_EVENT, 0, 0, 0)
        end
    else
        actor:AddTopGoal(GOAL_COMMON_Wait, 5, TARGET_NONE, 0, 0, 0)
    end
end

function common10050_Interupt(_, _)
end
