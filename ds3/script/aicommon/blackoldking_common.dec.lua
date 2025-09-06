RegisterTableGoal(GOAL_BlackOldKing_Mist, "GOAL_BlackOldKing_Mist")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_BlackOldKing_Mist, true)

Goal.Activate = function (_, _, goals)
    goals:AddSubGoal(GOAL_EnemyKeepDist, -1, TARGET_ENE_0, TARGET_SELF, 1, 3, 0, 0, 30, 0, 0, 0, 0, 0)
end

Goal.Interrupt_OnCreateDamage = function (_, arg1, goals)
    if arg1:GetDist(TARGET_ENE_0) < 2 then
        local f2_local0 = 9999999
        local f2_local1 = arg1:GetToTargetAngle(TARGET_ENE_0)
        if math.abs(f2_local1) < 5 then
            local f2_local2 = arg1:GetLatestAttackedDir()
            if f2_local2 >= 6 and f2_local2 <= 8 then
                f2_local0 = 2
                print("?E??i1?j")
            elseif f2_local2 >= 0 and f2_local2 <= 4 then
                f2_local0 = 1
                print("????i1?j")
            end
        elseif f2_local1 > 0 then
            f2_local0 = 2
            print("?E??i2?j")
        else
            f2_local0 = 1
            print("????i2?j")
        end
        if f2_local0 ~= 9999999 then
            arg1:SetNumber(0, arg1:GetNumber(0) + 1)
            goals:ClearSubGoal()
            if arg1:GetNumber(0) <= 2 then
                if f2_local0 == 1 then
                    goals:AddSubGoal(GOAL_EnemyStepRight, 5, 5)
                else
                    goals:AddSubGoal(GOAL_EnemyStepLeft, 5, 5)
                end
            else
                arg1:SetNumber(0, 0)
                if f2_local0 == 1 then
                    goals:AddSubGoal(GOAL_EnemyTunableAttack, -1, TARGET_ENE_0, 3000)
                else
                    goals:AddSubGoal(GOAL_EnemyTunableAttack, -1, TARGET_ENE_0, 3001)
                end
            end
        end
    end
end

Goal.Update = function (_, arg1, arg2)
    if arg2:GetSubGoalNum() <= 0 then
        arg1:Replanning()
        return GOAL_RESULT_Success
    else
        return GOAL_RESULT_Continue
    end
end
