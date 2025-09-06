function Normal_Activate(actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random0 = actor:GetRandam_Int(1, 100)
    local random1 = actor:GetRandam_Int(1, 100)
    local f1_local0 = 2
    local f1_local1 = 4
    local f1_local2 = 3000
    local f1_local3 = 3000
    local f1_local4 = 3000
    local f1_local5 = 3
    local f1_local6 = 1
    local f1_local7 = 3
    local f1_local8 = 20
    local f1_local9 = 30
    local f1_local10 = 40
    local f1_local11 = 1.5
    local f1_local12 = 3.5
    local f1_local13 = 5.5
    local f1_local14 = 40
    local f1_local15 = 30
    local f1_local16 = 20
    local f1_local17 = 9
    local f1_local18 = 7
    local f1_local19 = 3
    if distance <= 6 then
        if distance < f1_local0 then
            if random0 <= f1_local8 then
                goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, f1_local5, TARGET_ENE_0, true)
            else
                goals:AddSubGoal(GOAL_COMMON_Attack, 10, f1_local2, TARGET_ENE_0, DIST_Near, 0)
                if random1 <= f1_local14 then
                    goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, f1_local11, TARGET_ENE_0, true)
                end
            end
        elseif distance < f1_local1 then
            if random0 <= f1_local9 then
                goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, f1_local6, TARGET_ENE_0, true)
            else
                goals:AddSubGoal(GOAL_COMMON_Attack, 10, f1_local3, TARGET_ENE_0, DIST_Near, 0)
                if random1 <= f1_local15 then
                    goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, f1_local12, TARGET_ENE_0, true)
                end
            end
        elseif random0 <= f1_local10 then
            goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, f1_local7, TARGET_ENE_0, true)
        else
            goals:AddSubGoal(GOAL_COMMON_Attack, 10, f1_local4, TARGET_ENE_0, DIST_Near, 0)
            if random1 <= f1_local16 then
                goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, f1_local13, TARGET_ENE_0, true)
            end
        end
    elseif distance <= f1_local17 then
        goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 10, TARGET_ENE_0, AI_DIR_TYPE_CENTER, f1_local19, TARGET_ENE_0, true)
    else
        goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 10, TARGET_ENE_0, AI_DIR_TYPE_CENTER, f1_local18, TARGET_ENE_0, false)
        goals:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 10, TARGET_ENE_0, AI_DIR_TYPE_CENTER, f1_local19, TARGET_ENE_0, true)
    end
end

function Normal_Update(_, _)
    return GOAL_RESULT_Continue
end

function Normal_Terminate(_, _)
end

function Normal_Interupt(actor, goals)
    local distance = actor:GetDist(TARGET_ENE_0)
    local random = actor:GetRandam_Int(1, 100)
    actor:GetRandam_Int(1, 100)
    local f4_local0 = 3
    local f4_local1 = 50
    local f4_local2 = 9910
    local f4_local3 = 3
    local f4_local4 = 50
    local f4_local5 = 3300
    local f4_local6 = 3
    local f4_local7 = 75
    local f4_local8 = 3300
    local f4_local9 = 3
    local f4_local10 = 40
    local f4_local11 = 3000
    if actor:IsInterupt(INTERUPT_FindAttack) and distance <= f4_local0 and random <= f4_local1 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_Guard, 5, f4_local2, TARGET_ENE_0, 0, 0)
        return true
    elseif actor:IsInterupt(INTERUPT_MissSwing) and distance < f4_local3 and random <= f4_local4 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_Attack, 5, f4_local5, TARGET_ENE_0, DIST_Near, 0)
        return true
    elseif actor:IsInterupt(INTERUPT_GuardBreak) and distance < f4_local6 and random <= f4_local7 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_Attack, 5, f4_local8, TARGET_ENE_0, DIST_Near, 0)
        return true
    elseif actor:IsInterupt(INTERUPT_GuardFinish) and distance < f4_local9 and random <= f4_local10 then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_Attack, 5, f4_local11, TARGET_ENE_0, DIST_Near, 0)
        return true
    else
        return false
    end
end
