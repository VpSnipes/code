function TopGoal_Activate(_, _)
end

function TopGoal_Update(_, _)
    return GOAL_RESULT_Continue
end

function TopGoal_Terminate(_, _)
end

function TopGoal_Interupt(arg0, goals)
    if arg0:IsInterupt(INTERUPT_CANNOT_MOVE) then
        local f4_local0 = arg0:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__CannotMoveAction)
        if arg0:IsTouchBreakableObject() and f4_local0 >= 0 and arg0:IsLookToTarget(POINT_CurrRequestPosition, 90) then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_NonspinningAttack, -1, f4_local0, TARGET_NONE, DIST_None)
            return true
        end
    end
    if arg0:IsInterupt(INTERUPT_CANNOT_MOVE_DisableInterupt) then
        local f4_local0 = arg0:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__CannotMoveAction)
        if arg0:IsTouchBreakableObject() and f4_local0 >= 0 and arg0:IsLookToTarget(POINT_CurrRequestPosition, 90) then
            goals:AddSubGoal_Front(GOAL_COMMON_NonspinningAttack, -1, f4_local0, TARGET_NONE, DIST_None)
            return true
        end
    end
    if arg0:IsInterupt(INTERUPT_HitEnemyWall) then
        local f4_local0 = arg0:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__BackHomeLife_OnHitEnemyWall)
        if f4_local0 > 0 then
            goals:ClearSubGoal()
            goals:AddSubGoal(GOAL_COMMON_BackToHome, f4_local0, 0)
            return true
        end
    end
    return false
end
