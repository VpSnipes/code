function KAY_ApproachAct_Default(_, actor, goals, _, movement_target, distance0, arg6, arg7, arg8, arg9)
    if movement_target == -1 or movement_target == nil then
        movement_target = TARGET_ENE_0
    end
    if distance0 == -1 or distance0 == nil then
        distance0 = 0
    end
    if arg6 == -1 or arg6 == nil then
    end
    if arg7 == -1 or arg7 == nil then
    end
    if arg8 == -1 or arg8 == nil then
    end
    if arg9 == -1 or arg9 == nil then
    end
    local distance1 = actor:GetDist(TARGET_ENE_0)
    local is_walking = false
    if distance1 < warkDist then
        is_walking = true
    elseif distance1 < runDist and actor:GetRandam_Int(1, 100) <= rateRunFar then
        is_walking = true
    end
    local action = -1
    if is_walking == true and actor:GetRandam_Int(1, 100) <= rateGuard then
        action = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, movement_target, distance0, TARGET_ENE_0, is_walking, action)
end

function KAY_ApproachAct_Threshold(_, arg1, goals, _, movement_target, distance, arg6, arg7, arg8, arg9)
    local f2_local0 = 3
    local f2_local1 = 50
    local f2_local2 = 100
    local f2_local3 = 50
    if movement_target == -1 or movement_target == nil then
        movement_target = TARGET_ENE_0
    end
    if distance == -1 or distance == nil then
        distance = 0
    end
    if arg6 == -1 or arg6 == nil then
        arg6 = f2_local0
    end
    if arg7 == -1 or arg7 == nil then
        arg7 = f2_local1
    end
    if arg8 == -1 or arg8 == nil then
        arg8 = f2_local2
    end
    if arg9 == -1 or arg9 == nil then
        arg9 = f2_local3
    end
    local is_walking = true
    if distance + arg6 < arg1:GetDist(TARGET_ENE_0) then
        if arg1:GetRandam_Int(1, 100) <= arg8 then
            is_walking = false
        end
    elseif arg1:GetRandam_Int(1, 100) <= arg7 then
        is_walking = false
    end
    local action = -1
    if is_walking == true and arg1:GetRandam_Int(1, 100) <= arg9 then
        action = 9910
    end
    goals:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, movement_target, distance, TARGET_ENE_0, is_walking, action)
end

function KAY_Select_ListIndex(_, actor, _, arg3)
    for i = 0, table.getn(arg3), 1 - 1 do
        local i = i + arg3[random]
    end
    local random = actor:GetRandam_Int(0, i)
    for j = 0, table.getn(arg3), 1 - 1 do
        local j = arg3[f3_local2] + j
        if random < j and 0 < arg3[f3_local2] then
            return f3_local2
        end
    end


end

function KAY_Dumy(_, _, _)
end
