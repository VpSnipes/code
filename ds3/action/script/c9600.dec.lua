function Modifiers_Script_onGenerate_test()
    if hkbGetVariable("EnableGrounding") then
        if env(2003, 60) == 0 then
            local mat = hkbGetWorldFromModel() * hkbGetBoneModelSpace("R_Foot_Target")
            local position = mat:getTranslation()
            local rotation = mat:getRotation()
            hkbSetVariable("R_Foot_Position", position)
            hkbSetVariable("R_Foot_Rotation", rotation)
        end
        if env(2003, 61) == 0 then
            local mat = hkbGetWorldFromModel() * hkbGetBoneModelSpace("L_Foot_Target")
            local position = mat:getTranslation()
            local rotation = mat:getRotation()
            hkbSetVariable("L_Foot_Position", position)
            hkbSetVariable("L_Foot_Rotation", rotation)
        end
        if env(2003, 62) == 0 then
            local mat = hkbGetWorldFromModel() * hkbGetBoneModelSpace("R_Finger0")
            local position = mat:getTranslation()
            local rotation = mat:getRotation()
            hkbSetVariable("R_Hand_Position", position)
            hkbSetVariable("R_Hand_Rotation", rotation)
        end
        if env(2003, 63) == 0 then
            local mat = hkbGetWorldFromModel() * hkbGetBoneModelSpace("L_Finger0")
            local position = mat:getTranslation()
            local rotation = mat:getRotation()
            hkbSetVariable("L_Hand_Position", position)
            hkbSetVariable("L_Hand_Rotation", rotation)
        end
    else
        local mat = hkbGetWorldFromModel() * hkbGetBoneModelSpace("R_Foot_Target")
        local position = mat:getTranslation()
        local rotation = mat:getRotation()
        hkbSetVariable("R_Foot_Position", position)
        hkbSetVariable("R_Foot_Rotation", rotation)
        local mat = hkbGetWorldFromModel() * hkbGetBoneModelSpace("L_Foot_Target")
        local position = mat:getTranslation()
        local rotation = mat:getRotation()
        hkbSetVariable("L_Foot_Position", position)
        hkbSetVariable("L_Foot_Rotation", rotation)
        local mat = hkbGetWorldFromModel() * hkbGetBoneModelSpace("R_Finger0")
        local position = mat:getTranslation()
        local rotation = mat:getRotation()
        hkbSetVariable("R_Hand_Position", position)
        hkbSetVariable("R_Hand_Rotation", rotation)
        local mat = hkbGetWorldFromModel() * hkbGetBoneModelSpace("L_Finger0")
        local position = mat:getTranslation()
        local rotation = mat:getRotation()
        hkbSetVariable("L_Hand_Position", position)
        hkbSetVariable("L_Hand_Rotation", rotation)
    end
end

function Modifiers_Script_onGenerate()
    if hkbGetVariable("EnableGrounding") then
        TransitionCount = 30
        Count = hkbGetVariable("R_Foot_Count")
        if env(2003, 60) == TRUE then
            hkbSetVariable("R_Foot_Count", 0)
        elseif Count < TransitionCount then
            hkbSetVariable("R_Foot_Position_Now", hkbGetVariable("R_Foot_Position_Now") + (hkbGetVariable("R_Foot_Position") - hkbGetVariable("R_Foot_Position_Now")) / TransitionCount * Count)
            hkbSetVariable("R_Foot_Count", Count + 1)
        else
            hkbSetVariable("R_Foot_Position_Now", hkbGetVariable("R_Foot_Position"))
        end
        Count = hkbGetVariable("L_Foot_Count")
        if env(2003, 61) == TRUE then
            hkbSetVariable("L_Foot_Count", 0)
        elseif Count < TransitionCount then
            hkbSetVariable("L_Foot_Position_Now", hkbGetVariable("L_Foot_Position_Now") + (hkbGetVariable("L_Foot_Position") - hkbGetVariable("L_Foot_Position_Now")) / TransitionCount * Count)
            hkbSetVariable("L_Foot_Count", Count + 1)
        else
            hkbSetVariable("L_Foot_Position_Now", hkbGetVariable("L_Foot_Position"))
        end
        if env(2003, 62) == TRUE then
            hkbSetVariable("EnableLegJggler", true)
        else
            hkbSetVariable("EnableLegJggler", false)
        end
    else
        hkbSetVariable("R_Foot_Position_Now", hkbGetVariable("R_Foot_Position"))
        hkbSetVariable("L_Foot_Position_Now", hkbGetVariable("L_Foot_Position"))
        hkbSetVariable("EnableLegJggler", false)
    end
end

function Attack7012_Script_onGenerate()
    local targetDistance = hkbGetVariable("TargetDistance")
    local weaponDistance = hkbGetVariable("WeaponDistance")
    if env(2003, 11) == 1 then
        weaponDistance = targetDistance
    elseif weaponDistance > 0 then
        weaponDistance = weaponDistance - 0.4000000059604645
        if weaponDistance < 0 then
            weaponDistance = 0
        end
    end
    hkbSetVariable("WeaponDistance", weaponDistance)
    local root = hkbGetBoneLocalSpace("L Weapon09")
    local position = root:getTranslation()
    local targetDistance = hkbGetVariable("WeaponDistance")
    position[0] = position[0] + targetDistance
    if targetDistance > 6 then
        local setDistance = (targetDistance - 6) * 0.10000000149011612
        root = hkbGetBoneLocalSpace("L Weapon01")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon01", root)
        root = hkbGetBoneLocalSpace("L Weapon02")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon02", root)
        root = hkbGetBoneLocalSpace("L Weapon03")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon03", root)
        root = hkbGetBoneLocalSpace("L Weapon04")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon04", root)
        root = hkbGetBoneLocalSpace("L Weapon05")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon05", root)
        root = hkbGetBoneLocalSpace("L Weapon06")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon06", root)
        root = hkbGetBoneLocalSpace("L Weapon07")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon07", root)
        root = hkbGetBoneLocalSpace("L Weapon08")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon08", root)
        root = hkbGetBoneLocalSpace("L Weapon09")
        position = root:getTranslation()
        position[0] = position[0] + setDistance
        root:setTranslation(position)
        hkbSetBoneLocalSpace("L Weapon09", root)
    end
end

function ModifiersLayer_onGenerate()
    local root = hkbGetBoneModelSpace("RootPos")
    local position = root:getTranslation()
    local offsetX = hkbGetVariable("OffsetSide") * 0.10000000149011612
    if offsetX > 0.699999988079071 then
        offsetX = 0.699999988079071
    end
    if offsetX < -0.699999988079071 then
        offsetX = -0.699999988079071
    end
    position[0] = position[0] + offsetX
    root:setTranslation(position)
    hkbSetBoneModelSpace("RootPos", root)
end

global = {}

function dummy()
end

global.__index = function (table, element)
    return dummy
end

setmetatable(_G, global)
