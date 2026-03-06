-- **************************************************
-- Provide Moho with the name of this script object
-- **************************************************

ScriptName = "Show_All_Layer"

-- **************************************************
-- General information about this script
-- **************************************************

Show_All_Layer = {}

function Show_All_Layer:Name()
    return 'Show All Layer'
end

function Show_All_Layer:Version()
    return '1.0'
end

function Show_All_Layer:UILabel()
    return 'Show All Layer '..self:Version()
end

function Show_All_Layer:Creator()
    return 'Eugene Babich'
end

function Show_All_Layer:Description()
    return 'Make all layers visible in selected groups.'
end

-- **************************************************
-- Is Relevant / Is Enabled
-- **************************************************

function Show_All_Layer:IsRelevant(moho)
    return true
end

function Show_All_Layer:IsEnabled(moho)
    return true
end

-- **************************************************
-- The guts of this script
-- **************************************************

function Show_All_Layer:Run(moho)
    local count = 0
    local layersList = {}
    repeat
        local layer = moho.document:LayerByAbsoluteID(count)
        if layer then
            count = count + 1
            if layer:SecondarySelection() or layer:IsAncestorSelected() or layer == moho.layer then
                table.insert(layersList, layer)
            end
        end
    until not layer

    -- Теперь мы включаем только видимость слоев
    for _, layer in ipairs(layersList) do
        -- Устанавливаем видимость слоя на true, если слой не виден
        if not layer:IsVisible() then
            layer:SetVisible(true)
        end
    end

    moho:UpdateUI()
    moho.view:DrawMe()
end

-- **************************************************
-- Icon for the script
-- **************************************************

function Show_All_Layer:Icon()
    return "Show_All_Layer"
end
