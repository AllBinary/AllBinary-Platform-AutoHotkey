; Generated Code Do Not Modify
; package org.allbinary.game.layer.building

class BuildingInfoHudPaintable extends SelectionHudPaintable {
    f_logUtil := JNull
    f_HEALTH := JNull
    f_productivityHud := JNull
    f_efficiencyHud := JNull
    f_healthHud := JNull
    f_maxHealthHud := JNull
    f_rtsLayer := JNull
    f_currentHealth := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BuildingInfoHudPaintable")
            return
        BuildingInfoHudPaintable.f_instance := BuildingInfoHudPaintable().jinit_BuildingInfoHudPaintable_0()
    }

    initFields_BuildingInfoHudPaintable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_HEALTH := "Health:"
        this.f_rtsLayer := NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER
        this.f_currentHealth := 0
    }
    static getInstance_0() {
        return BuildingInfoHudPaintable.f_instance
    }
    jinit_BuildingInfoHudPaintable_0() {
        this.jinit_SelectionHudPaintable_0()
        this.initFields_BuildingInfoHudPaintable()
        l_numberStringHudFactory := NumberStringHudFactory.getInstance_0()
        l_productivityHud := l_numberStringHudFactory.f_NULL_NUMBER_STRING_HUD
        l_efficiencyHud := l_numberStringHudFactory.f_NULL_NUMBER_STRING_HUD
        l_healthHud := l_numberStringHudFactory.f_NULL_NUMBER_STRING_HUD
        l_maxHealthHud := l_numberStringHudFactory.f_NULL_NUMBER_STRING_HUD
        try {
            l_basicHudFactory := BasicHudFactory.getInstance_0()
            l_basicColor := this.getBasicColorP_0()
            l_textX := this.f_textX
            l_y := this.f_y
            l_productivityHud := BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9("Productivity:", 999, l_basicHudFactory, l_basicColor, l_textX, l_y, 1, 0, true)
            l_efficiencyHud := BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9("Efficiency:", 999, l_basicHudFactory, l_basicColor, l_textX, l_y, 2, 0, false)
            l_healthHud := BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9(this.f_HEALTH, 99999, l_basicHudFactory, l_basicColor, l_textX, l_y, 3, 0, true)
            l_maxHealthHud := BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9("/ ", 99999, l_basicHudFactory, l_basicColor, l_textX, l_y, 3, JR.i32(this.f_HEALTH.length_0() + 1), false)
        } catch Any as jcaughtN79824e {
            jcaughtN79824 := JR.caught(jcaughtN79824e)
            if (JR.instanceOf(jcaughtN79824, "Exception")) {
                l_e := jcaughtN79824
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN79824
            }
        }
        this.f_productivityHud := l_productivityHud
        this.f_efficiencyHud := l_efficiencyHud
        this.f_healthHud := l_healthHud
        this.f_maxHealthHud := l_maxHealthHud
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        l_totalLength := JR.i32(this.f_HEALTH.length_0() + MathUtil.getInstance_0().getTotalDigits_1(this.f_currentHealth))
        this.f_maxHealthHud.setX_1((this.f_textX + MyFontProcessor.defaultStringWidth_2(l_font, l_totalLength)))
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    setBasicColorP_1(l_basicColor) {
        super.setBasicColorP_1(l_basicColor)
        this.f_productivityHud.setBasicColorP_1(l_basicColor)
        this.f_efficiencyHud.setBasicColorP_1(l_basicColor)
        this.f_healthHud.setBasicColorP_1(l_basicColor)
        this.f_maxHealthHud.setBasicColorP_1(l_basicColor)
    }
    paint_1(l_graphics) {
        super.paint_1(l_graphics)
        this.f_myFontProcessor.process_1(l_graphics)
        this.f_productivityHud.paint_1(l_graphics)
        this.f_efficiencyHud.paint_1(l_graphics)
        this.f_healthHud.paint_1(l_graphics)
        this.f_maxHealthHud.paint_1(l_graphics)
        this.getAnimationInterface_0().paintXY_3(l_graphics, this.f_imageX, this.f_y)
    }
    updateSelectionInfo_0() {
        l_buildingLayer := this.f_rtsLayer
        this.setName_1(l_buildingLayer.getName_0())
        this.setAnimationInterface_1(l_buildingLayer.getVerticleBuildAnimationInterface_0())
        this.f_productivityHud.set_1(l_buildingLayer.getProductivity_0())
        this.f_efficiencyHud.set_1(JR.idiv(l_buildingLayer.getEfficiency_0(), 100))
        this.f_currentHealth := l_buildingLayer.getHealthInterface_0().getHealth_0()
        this.f_healthHud.set_1(this.f_currentHealth)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_maxHealthHud.set_1(l_buildingLayer.getHealthInterface_0().getMaxHealth_0())
    }
    setRtsLayer_1(l_rtsLayer) {
        this.f_rtsLayer := l_rtsLayer
    }
}

class BuildingInfoHudPaintable_BuildingNumberHud extends NumberStringHud {
    f_baseTextX := 0
    f_baseY := 0
    f_row := 0
    f_prefixLength := 0
    f_positionBeforeMeasurement := false

    initFields_BuildingInfoHudPaintable_BuildingNumberHud() {
    }
        jinit_BuildingInfoHudPaintable_BuildingNumberHud_9(l_label, l_maximum, l_basicHudFactory, l_basicColor, l_baseTextX, l_baseY, l_row, l_prefixLength, l_positionBeforeMeasurement) {
            this.jinit_NumberStringHud_6(l_label, l_maximum, l_basicHudFactory.f_ABSOLUTE, l_basicHudFactory.f_HORIZONTAL, 0, l_basicColor)
            this.initFields_BuildingInfoHudPaintable_BuildingNumberHud()
            this.f_baseTextX := l_baseTextX
            this.f_baseY := l_baseY
            this.f_row := l_row
            this.f_prefixLength := l_prefixLength
            this.f_positionBeforeMeasurement := l_positionBeforeMeasurement
            return this
        }
        updateMeasurement_1(l_graphics) {
            if ((!this.f_positionBeforeMeasurement)) {
                super.updateMeasurement_1(l_graphics)
            }
            l_font := l_graphics.getFont_0()
            this.f_updateMaxWidth := JR.i32(this.f_baseTextX + JR.i32(this.f_prefixLength * l_font.getHeight_0()))
            this.f_updateMaxHeight := JR.i32(this.f_baseY + JR.i32(this.f_row * l_font.getHeight_0()))
            if (this.f_positionBeforeMeasurement) {
                super.updateMeasurement_1(l_graphics)
            }
        }
}


