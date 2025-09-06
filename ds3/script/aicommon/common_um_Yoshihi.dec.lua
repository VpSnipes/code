function YSD_ActRestSetFate(_, _, _, _, _)
end

function YSD_ActRest(arg0, arg1, arg2, arg3, arg4, arg5)
    YSD_ActRest_main(arg0, arg1, arg2, arg3, arg4, 3, 100, arg5)
end

function YSD_ActRest_main(_, _, _, _, _, _, _, _)
end

function YSD_SpActSelect(_, _, _)
end

function YSD_Step(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
    YSD_Step_main(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, true)
end

function YSD_StepEx(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
    YSD_Step_main(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, false)
end

function YSD_Step_main(arg0, actor, goals, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
    if arg3 == nil then
        arg3 = 0
    end
    if arg4 == nil then
        arg4 = 4
    end
    if arg5 == nil then
    end
    if arg6 == nil then
    end
    if arg7 == nil then
    end
    if arg8 == nil then
    end
    if arg9 == nil then
        arg9 = 5
    end
    if arg10 == nil then
        arg10 = false
    end
    if actor:GetDist(TARGET_ENE_0) <= arg9 and actor:GetRandam_Int(1, 100) <= arg3 then
        local f7_local0 = YSD_SpaceCheck(arg0, actor, goals, arg4, 180)
        local f7_local1 = YSD_SpaceCheck(arg0, actor, goals, arg4, -80)
        local f7_local2 = YSD_SpaceCheck(arg0, actor, goals, arg4, 80)
        local f7_local3 = 1
        local f7_local4 = 1
        local f7_local5 = 1
        local f7_local6 = 1
        if YSD_SpaceCheck(arg0, actor, goals, arg4, 0) == false then
            f7_local3 = 0
            arg8 = 0
        end
        if f7_local0 == false then
            f7_local4 = 0
            arg5 = 0
        end
        if f7_local1 == false then
            f7_local5 = 0
            arg6 = 0
        end
        if f7_local2 == false then
            f7_local6 = 0
            arg7 = 0
        end
        local f7_local7 = 100 / (arg8 + arg5 + arg6 + arg7)
        arg8 = arg8 * f7_local7
        arg5 = arg5 * f7_local7
        arg6 = arg6 * f7_local7
        arg7 = arg7 * f7_local7
        local f7_local8 = arg8 * f7_local3
        local f7_local9 = (arg8 + arg5) * f7_local4
        local f7_local10 = (arg8 + arg5 + arg6) * f7_local5
        local f7_local11 = (arg8 + arg5 + arg6 + arg7) * f7_local6
        if f7_local8 + f7_local9 + f7_local10 + f7_local11 > 0 then
            if arg10 == true then
                goals:ClearSubGoal()
            end
            local random = actor:GetRandam_Int(1, 100)
            if random <= f7_local8 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6000, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            elseif random <= f7_local9 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            elseif random <= f7_local10 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            elseif random <= f7_local11 then
                goals:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            else
            end
        end
    end
end

function YSD_SpaceCheck(_, arg1, _, arg3, arg4)
    if arg3 == nil then
        arg3 = 5
    end
    if arg4 == nil then
        arg4 = 180
    end
    local f8_local0 = arg1:GetMapHitRadius(TARGET_SELF)
    if arg3 <= arg1:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, arg4, arg3 + f8_local0, AI_SPA_DIR_TYPE_TargetF) then
        return true
    else
        return false
    end
end

function YSD_GET_ATTACK_NO(arg0, actor, _, arg3)
    local f9_local0 = {f9_local1, f9_local2, f9_local3, max, f9_local4, f9_local5, random, f9_local6, f9_local7, f9_local8, f9_local9}
    local f9_local1 = arg0.YSD_ActDataNo01
    local f9_local2 = arg0.YSD_ActDataNo02
    local f9_local3 = arg0.YSD_ActDataNo03
    local max = arg0.YSD_ActDataNo04
    local f9_local4 = arg0.YSD_ActDataNo05
    local f9_local5 = arg0.YSD_ActDataNo06
    local random = arg0.YSD_ActDataNo07
    local f9_local6 = arg0.YSD_ActDataNo08
    local f9_local7 = arg0.YSD_ActDataNo09
    local f9_local8 = arg0.YSD_ActDataNo10
    local f9_local9 = arg0.YSD_ActDataNo11
    for f9_local1 = 0, 20, 1 - 1 do
        if f9_local0[f9_local3] == arg3 then
            f9_local1 = f9_local3
            break
        end
    end
    for max = 0, 10, 1 - 1 do
        if f9_local1 == 1 then
            f9_local3 = arg0.YSD_Act01[f9_local5]
        elseif f9_local1 == 2 then
            f9_local3 = arg0.YSD_Act02[f9_local5]
        elseif f9_local1 == 3 then
            f9_local3 = arg0.YSD_Act03[f9_local5]
        elseif f9_local1 == 4 then
            f9_local3 = arg0.YSD_Act04[f9_local5]
        elseif f9_local1 == 5 then
            f9_local3 = arg0.YSD_Act05[f9_local5]
        elseif f9_local1 == 6 then
            f9_local3 = arg0.YSD_Act06[f9_local5]
        elseif f9_local1 == 7 then
            f9_local3 = arg0.YSD_Act07[f9_local5]
        elseif f9_local1 == 8 then
            f9_local3 = arg0.YSD_Act08[f9_local5]
        elseif f9_local1 == 9 then
            f9_local3 = arg0.YSD_Act09[f9_local5]
        else
            if f9_local1 == 10 then
            elseif f9_local1 == 11 then
                f9_local3 = arg0.YSD_Act11[f9_local5]
            else
                if max > 0 then
                    random = actor:GetRandam_Int(1, max)
                    if f9_local1 == 1 then
                        f9_local5 = arg0.YSD_Act01[random]
                    elseif f9_local1 == 2 then
                        f9_local5 = arg0.YSD_Act02[random]
                    elseif f9_local1 == 3 then
                        f9_local5 = arg0.YSD_Act03[random]
                    elseif f9_local1 == 4 then
                        f9_local5 = arg0.YSD_Act04[random]
                    elseif f9_local1 == 5 then
                        f9_local5 = arg0.YSD_Act05[random]
                    elseif f9_local1 == 6 then
                        f9_local5 = arg0.YSD_Act06[random]
                    elseif f9_local1 == 7 then
                        f9_local5 = arg0.YSD_Act07[random]
                    elseif f9_local1 == 8 then
                        f9_local5 = arg0.YSD_Act08[random]
                    elseif f9_local1 == 9 then
                        f9_local5 = arg0.YSD_Act09[random]
                    elseif f9_local1 == 10 then
                        f9_local5 = arg0.YSD_Act10[random]
                    elseif f9_local1 == 11 then
                        f9_local5 = arg0.YSD_Act11[random]
                    else
                        return false
                    end
                    return f9_local5
                else
                    return false
                end
            end
            f9_local3 = arg0.YSD_Act10[f9_local5]
        end
        if f9_local3 == nil then
            break
        end
        max = max + 1
    end
    if max > 0 then
        random = actor:GetRandam_Int(1, max)
        if f9_local1 == 1 then
            f9_local5 = arg0.YSD_Act01[random]
        elseif f9_local1 == 2 then
            f9_local5 = arg0.YSD_Act02[random]
        elseif f9_local1 == 3 then
            f9_local5 = arg0.YSD_Act03[random]
        elseif f9_local1 == 4 then
            f9_local5 = arg0.YSD_Act04[random]
        elseif f9_local1 == 5 then
            f9_local5 = arg0.YSD_Act05[random]
        elseif f9_local1 == 6 then
            f9_local5 = arg0.YSD_Act06[random]
        elseif f9_local1 == 7 then
            f9_local5 = arg0.YSD_Act07[random]
        elseif f9_local1 == 8 then
            f9_local5 = arg0.YSD_Act08[random]
        elseif f9_local1 == 9 then
            f9_local5 = arg0.YSD_Act09[random]
        elseif f9_local1 == 10 then
            f9_local5 = arg0.YSD_Act10[random]
        elseif f9_local1 == 11 then
            f9_local5 = arg0.YSD_Act11[random]
        else
            return false
        end
        return f9_local5
    else
        return false
    end


end

function YSD_CombAttack(arg0, arg1, goals, arg3, arg4, arg5, _, _, _)
    goals:AddSubGoal(GOAL_EnemyTunableComboAttack, 10, TARGET_ENE_0, arg3)
    if arg1:GetRandam_Int(1, 100) <= arg4 then
        local f10_local0 = YSD_GET_ATTACK_NO(arg0, arg1, goals, arg3)
        if f10_local0 then
            goals:AddSubGoal(GOAL_EnemyComboRepeat, 10, TARGET_ENE_0, f10_local0)
        end
        if arg1:GetRandam_Int(1, 100) <= arg5 then
            f10_local0 = YSD_GET_ATTACK_NO(arg0, arg1, goals, f10_local0)
            if f10_local0 then
                goals:AddSubGoal(GOAL_EnemyComboRepeat, 10, TARGET_ENE_0, f10_local0)
            end
        end
    end
end

function YSD_GetTargetDir(_, arg1, _, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
    if arg9 == nil then
        arg9 = arg1:GetToTargetAngle(TARGET_ENE_0)
    end
    local f11_local0 = nil
    if -arg3 < arg9 and arg9 < arg3 then
        f11_local0 = 10
    elseif arg3 <= arg9 and arg9 <= arg5 then
        f11_local0 = 50
    elseif arg5 <= arg9 and arg9 <= arg6 then
        f11_local0 = 30
    elseif arg6 <= arg9 and arg9 <= arg4 then
        f11_local0 = 60
    elseif arg9 <= -arg3 and -arg7 <= arg9 then
        f11_local0 = 70
    elseif arg9 <= -arg7 and -arg8 <= arg9 then
        f11_local0 = 40
    elseif arg9 <= -arg8 and -arg4 <= arg9 then
        f11_local0 = 80
    elseif arg9 <= -arg4 or arg4 <= arg9 then
        f11_local0 = 20
    else
        f11_local0 = false
    end
    return f11_local0
end

function YSD_SelectEvPoint(arg0, arg1, arg2)
    return YSD_SelectEvPointEx(arg0, arg1, arg2, 1)
end

function YSD_SelectEvPointEx(arg0, arg1, _, arg3)
    if arg0.YSD_EvPointMax < arg3 then
        arg3 = arg0.YSD_EvPointMax
    end
    local f13_local0 = {}
    local f13_local1 = 0
    local f13_local2 = {f13_local3, f13_local4, f13_local5, f13_local6, f13_local7, f13_local8, f13_local9, f13_local10, f13_local11, i}
    local f13_local3 = 0
    local f13_local4 = 0
    local f13_local5 = 0
    local f13_local6 = 0
    local f13_local7 = 0
    local f13_local8 = 0
    local f13_local9 = 0
    local f13_local10 = 0
    local f13_local11 = 0
    for i = 0, arg0.YSD_EvPointMax, 1 - 1 do
        arg1:SetEventMoveTarget(arg0.YSD_EvPointList[f13_local3])
        f13_local0[f13_local3] = arg1:GetDist_Point(POINT_EVENT)
    end
    for , arg0.YSD_EvPointMax, 1 - 1 do
        for f13_local3 = f13_local0[f13_local4], arg0.YSD_EvPointMax, 1 - 1 do
            if f13_local3 <= f13_local0[f13_local7] then
                f13_local2[f13_local4] = f13_local2[f13_local4] + 1
            end
        end
    end
    for , arg0.YSD_EvPointMax, 1 - 1 do
        if f13_local2[f13_local4] == arg3 then
            f13_local1 = f13_local4
            break
        end
    end
    return arg0.YSD_EvPointList[f13_local1]



end
