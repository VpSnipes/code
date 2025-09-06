function Platoon_Common_Act(arg0)
    local f1_local0 = 5
    local f1_local1 = 10
    local f1_local2 = 5
    local f1_local3 = 5
    local f1_local4 = 1.5
    local f1_local5 = 0.7
    for i = 4, 0, arg0:GetMemberNum() - 1 - -1 do
        local actor = arg0:GetMemberAI(f1_local8)
        if actor ~= nill then
            if f1_local8 == 0 then
                if REG9 == REG8 then
                    arg0:SetMoveRate(f1_local8, 0)
                elseif REG8 == 0 then
                    arg0:SetMoveRate(f1_local8, 0)
                else
                    arg0:SetMoveRate(f1_local8, 1)
                end
                arg0:SendCommand(f1_local8, f1_local0)
            else
                local distance = actor:GetDist(TARGET_TEAM_FORMATION)
                if i < distance then
                end
                if actor:HasSpecialEffectId(TARGET_SELF, 5002) then
                    arg0:SetMoveRate(f1_local8, 1)
                elseif f1_local1 < distance then
                    arg0:SetMoveRate(f1_local8, f1_local4)
                elseif f1_local2 < distance then
                    arg0:SetMoveRate(f1_local8, 1 + (distance - f1_local2) / (f1_local1 - f1_local2) * (f1_local4 - 1))
                elseif distance < f1_local3 then
                    arg0:SetMoveRate(f1_local8, 1 + (f1_local3 - distance) / f1_local3 * (f1_local5 - 1))
                else
                    arg0:SetMoveRate(f1_local8, 1)
                end
                arg0:SendCommand(f1_local8, f1_local0)
            end
        end
    end

end
