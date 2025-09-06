function EmagencyEscapeStep(arg0, arg1, goals)
    if (not not arg1:IsActiveGoal(GOAL_EnemyBeforeAttack) or not not arg1:IsActiveGoal(GOAL_EnemyAfterAttack) or arg1:IsActiveGoal(GOAL_EnemyAfterAction)) and (arg0.FindAttackDist == nil or arg0.FindAttackDist ~= nil and arg1:GetDist(TARGET_ENE_0) <= arg0.FindAttackDist) then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_EnemyStepBLR, 2, 6)
    end
end

function GuardOnProbability(arg0, arg1, goals)
    if arg0.GuardRateOnDamged == nil then
        arg0.GuardRateOnDamged = 0
    end
    local f2_local0 = arg1:GetIdTimer(8000)
    if f2_local0 == nil or f2_local0 <= 0 then
        f2_local0 = 100
    end
    local f2_local1 = 5 - f2_local0
    if f2_local1 > 0 then
        arg0.GuardRateOnDamged = arg0.GuardRateOnDamged + f2_local1 * 10 / 2.5
        if arg0.GuardRateOnDamged > 60 then
            arg0.GuardRateOnDamged = 60
        end
    else
        arg0.GuardRateOnDamged = 0
    end
    if arg1:GetRandam_Float(0, 100) < arg0.GuardRateOnDamged then
        goals:ClearSubGoal()
        goals:AddSubGoal(GOAL_COMMON_Guard, 1, 9910, TARGET_ENE_0, true, 1)
    end
    arg1:StartIdTimer(8000)
end

function Interrupt_FindAttack_Default(_, _, _)
end

function Update_FinishOnNoSubGoal(_, arg1, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        arg1:TurnTo(TARGET_SELF)
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end

function Interrupt_FindAttack_Guard(_, arg1, goals)
    if arg1:GetDist(TARGET_ENE_0) <= 3 then
        if arg1:GetIdTimer(7000) < 3 then
        end
        if arg1:GetRandam_Float(0, 100) < 10 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_Guard, 1, 9910, TARGET_ENE_0, true, 1)
        end
        arg1:StartIdTimer(7000)
    end
end

function Interrupt_GuardBreak_ClearSubGoal(_, arg1, goals)
    goals:ClearSubGoal()
    arg1:TurnTo(TARGET_SELF)
end

function GetDefaultParam(_, _, arg2, arg3, arg4)
    local f7_local0 = arg2:GetParam(arg3)
    if f7_local0 == nil then
        return arg4
    else
        return f7_local0
    end
end

function GetDistPos(_, arg1, _, arg3)
    if arg3 <= arg1:GetDistParam(DIST_Near) then
        return 0
    elseif arg3 <= arg1:GetDistParam(DIST_Middle) then
        return 1
    elseif arg3 <= arg1:GetDistParam(DIST_Far) then
        return 2
    else
        return 3
    end
end

function GetAttackRateByDist(_, _, _, _, arg4)
    local f9_local0 = 0
    if arg4 == 0 then
        f9_local0 = 0
    elseif arg4 == 1 then
        f9_local0 = 0
    elseif arg4 == 2 then
        f9_local0 = 0
    elseif arg4 == 3 then
        f9_local0 = 0
    end
    if f9_local0 < 0 then
        f9_local0 = 0
    end
    return f9_local0
end

function GetAttackIdOffset(_, arg1, _, arg3)
    local f10_local0 = nil
    if arg1:HasSpecialEffectId(TARGET_SELF, 5404) then
        arg3 = arg3 - 1000000
        f10_local0 = 1000000
    elseif arg1:HasSpecialEffectId(TARGET_SELF, 5405) then
        arg3 = arg3 - 2000000
        f10_local0 = 2000000
    elseif arg1:HasSpecialEffectId(TARGET_SELF, 5406) then
        arg3 = arg3 - 3000000
        f10_local0 = 3000000
    elseif arg1:HasSpecialEffectId(TARGET_SELF, 5407) then
        arg3 = arg3 - 4000000
        f10_local0 = 4000000
    else
        f10_local0 = 0
    end
    if arg3 < 0 or arg3 > 1000000 then
        arg3 = 9999999
    end
    return arg3, f10_local0
end

function IsValidEnemySelect(arg0, actor, arg2, arg3, target)
    if 0 < 0 then
        local distance = actor:GetDist(target)
        local f11_local0 = GetDistPos(arg0, actor, arg2, distance)
        if 0 < GetAttackRateByDist(arg0, actor, arg2, arg3, f11_local0) and actor:IsOptimalAttackRangeH(TARGET_ENE_0, arg3) then
            if not actor:IsOptimalAttackDist(target, arg3) then
            else
            end
            return true
        end
    end
    return false
end

function SelectDeriveAttack(arg0, actor, arg2, _, target, _)
    actor:GetDist(target)
    local f12_local0 = {}
    for i = 0, 16, 1 - 1 do
        local f12_local3 = 0
        if f12_local3 <= 0 then
            break
        end
        f12_local3, offset = GetAttackIdOffset(arg0, actor, arg2, f12_local3)
        print("[SELECT DERIVE]" .. "?h?????[" .. f12_local3 .. "]")
    end
    local f12_local2 = {}
    local max = 0
    if i == 0 then
        print("[SELECT ENEMY]" .. "<<????>> ???I????[???]")
        return 9999999
    elseif i > 1 then
        for , i, 1 - 1 do
            local f12_local5 = actor:GetAttackPassedTime(f12_local0[random])
            if f12_local5 <= 0 then
                f12_local5 = 0 * 2
            end
            f12_local5 = f12_local5 - 0
            if f12_local5 < 0 then
                f12_local5 = 1
            end
            print("[SELECT DERIVE]" .. "[" .. f12_local0[random] .. "]?@?o?????[" .. f12_local5 .. "]?@?I?????[?g[" .. 0 .. "]")
            f12_local2[random] = f12_local5 * 0
            max = f12_local2[random] + max
        end
        if max > 0 then
            local random = actor:GetRandam_Float(0, max)
            for i = 0, i, 1 - 1 do
                local i = i + f12_local2[f12_local6]
                if random <= i then
                    print("[SELECT ENEMY]" .. "<<????>> ???I????[" .. f12_local0[f12_local6] .. "]")
                    return f12_local0[f12_local6]
                end
            end
        end
        return 9999999

    else
        print("[SELECT ENEMY]" .. "<<????>> ???I????[" .. f12_local0[1] .. "]")
        return f12_local0[1]
    end

end
