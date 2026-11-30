; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class CommandCurrentSelectionForm extends ScrollCurrentSelectionForm {
    static jinterfaces := " UpdateMyFontInterface "
    f_selectedAnimationArray := JNull
    f_unSelectedAnimationArray := JNull

    initFields_CommandCurrentSelectionForm() {
        this.f_selectedAnimationArray := JR.newArray(16, JNull)
        this.f_unSelectedAnimationArray := JR.newArray(16, JNull)
    }
    jinit_CommandCurrentSelectionForm_6(l_title, l_items, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ScrollCurrentSelectionForm_8(l_title, l_items, ItemPaintableFactory.getInstance_0(), l_border, JR.i32(-(3)), l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_CommandCurrentSelectionForm()
        this.initAnimations_0()
        this.addAll_1(l_items)
        return this
    }
    updateMeasurement_1(l_graphics) {
        this.updateAll_2(l_graphics, this.getAllitems_0())
        super.updateMeasurement_1(l_graphics)
    }
    initAnimations_0() {
        l_nullAnimation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        l_index := this.f_selectedAnimationArray.Length
        while ((((--l_index) >= 0))) {
            this.f_selectedAnimationArray[l_index + 1] := l_nullAnimation
        }
        l_index := this.f_unSelectedAnimationArray.Length
        while ((((--l_index) >= 0))) {
            this.f_unSelectedAnimationArray[l_index + 1] := l_nullAnimation
        }
    }
    addAll_1(l_items) {
        l_index := l_items.Length
        while ((((--l_index) >= 0))) {
            this.addAt_2(l_index, l_items[l_index + 1])
        }
    }
    addAt_2(l_index, l_item) {
        l_basicColorFactory := BasicColorFactory.getInstance_0()
        l_buttonColor := l_basicColorFactory.f_TRANSPARENT_GREY
        l_selectedButtonColor := l_basicColorFactory.f_TRANSPARENT_RED
        l_width := l_item.getMinimumWidth_0()
        l_height := l_item.getMinimumHeight_0()
        l_adjustedBorder := 3
        l_offset := (-(((this.f_halfBorder + l_adjustedBorder))))
        l_rectWidth := ((l_width + this.f_border) - l_adjustedBorder)
        l_rectHeight := ((l_height + this.f_border) - l_adjustedBorder)
        if ((J2MEUtil.isJ2ME_0() || J2MEUtil.isHTML_0())) {
            this.f_selectedAnimationArray[l_index + 1] := RectangleAdjustedAnimation().jinit_RectangleAdjustedAnimation_5(l_rectWidth, l_rectHeight, l_offset, l_offset, l_selectedButtonColor)
        } else {
            this.f_selectedAnimationArray[l_index + 1] := RectangleFilledAdjustedAnimation().jinit_RectangleFilledAdjustedAnimation_5(l_rectWidth, l_rectHeight, l_offset, l_offset, l_selectedButtonColor)
        }
        l_adjustedBorder := 4
        if ((J2MEUtil.isJ2ME_0() || J2MEUtil.isHTML_0())) {
            this.f_unSelectedAnimationArray[l_index + 1] := RectangleAdjustedAnimation().jinit_RectangleAdjustedAnimation_5(l_rectWidth, l_rectHeight, l_offset, l_offset, l_buttonColor)
        } else {
            this.f_unSelectedAnimationArray[l_index + 1] := RectangleFilledAdjustedAnimation().jinit_RectangleFilledAdjustedAnimation_5(l_rectWidth, l_rectHeight, l_offset, l_offset, l_buttonColor)
        }
    }
    updateAll_2(l_graphics, l_items) {
        l_index := l_items.Length
        while ((((--l_index) >= 0))) {
            l_items[l_index + 1].preMeasurement_1(l_graphics)
            this.updateAt_2(l_index, l_items[l_index + 1])
        }
    }
    updateAt_2(l_index, l_item) {
        l_basicColorFactory := BasicColorFactory.getInstance_0()
        l_buttonColor := l_basicColorFactory.f_TRANSPARENT_GREY
        l_selectedButtonColor := l_basicColorFactory.f_TRANSPARENT_RED
        l_width := l_item.getMinimumWidth_0()
        l_height := l_item.getMinimumHeight_0()
        l_adjustedBorder := 3
        l_offset := (-(((this.f_halfBorder + l_adjustedBorder))))
        l_rectWidth := ((l_width + this.f_border) - l_adjustedBorder)
        l_rectHeight := ((l_height + this.f_border) - l_adjustedBorder)
        if ((J2MEUtil.isJ2ME_0() || J2MEUtil.isHTML_0())) {
            l_rectangleAdjustedAnimation := this.f_selectedAnimationArray[l_index + 1]
            l_rectangleAdjustedAnimation.setWidth_1(l_rectWidth)
            l_rectangleAdjustedAnimation.setHeight_1(l_rectHeight)
            l_rectangleAdjustedAnimation.setOffsetX_1(l_offset)
            l_rectangleAdjustedAnimation.setOffsetY_1(l_offset)
            l_rectangleAdjustedAnimation.setBasicColorP_1(l_selectedButtonColor)
        } else {
            l_rectangleAdjustedAnimation := this.f_selectedAnimationArray[l_index + 1]
            l_rectangleAdjustedAnimation.setWidth_1(l_rectWidth)
            l_rectangleAdjustedAnimation.setHeight_1(l_rectHeight)
            l_rectangleAdjustedAnimation.setOffsetX_1(l_offset)
            l_rectangleAdjustedAnimation.setOffsetY_1(l_offset)
            l_rectangleAdjustedAnimation.setBasicColorP_1(l_selectedButtonColor)
        }
        l_adjustedBorder := 4
        if ((J2MEUtil.isJ2ME_0() || J2MEUtil.isHTML_0())) {
            l_rectangleAdjustedAnimation := this.f_unSelectedAnimationArray[l_index + 1]
            l_rectangleAdjustedAnimation.setWidth_1(l_rectWidth)
            l_rectangleAdjustedAnimation.setHeight_1(l_rectHeight)
            l_rectangleAdjustedAnimation.setOffsetX_1(l_offset)
            l_rectangleAdjustedAnimation.setOffsetY_1(l_offset)
            l_rectangleAdjustedAnimation.setBasicColorP_1(l_buttonColor)
        } else {
            l_rectangleAdjustedAnimation := this.f_unSelectedAnimationArray[l_index + 1]
            l_rectangleAdjustedAnimation.setWidth_1(l_rectWidth)
            l_rectangleAdjustedAnimation.setHeight_1(l_rectHeight)
            l_rectangleAdjustedAnimation.setOffsetX_1(l_offset)
            l_rectangleAdjustedAnimation.setOffsetY_1(l_offset)
            l_rectangleAdjustedAnimation.setBasicColorP_1(l_buttonColor)
        }
    }
    getSelectedCommand_0() {
        l_index := super.getSelectedIndex_0()
        l_commandTextItem := this.get_1(l_index)
        return l_commandTextItem.getCommand_0()
    }
    append_1(l_item) {
        l_result := super.append_1(l_item)
        this.addAt_2(l_result, l_item)
        return l_result
    }
    delete_1(l_itemNum) {
        super.delete_1(l_itemNum)
    }
    deleteAll_0() {
        this.initAnimations_0()
        super.deleteAll_0()
    }
    insert_2(l_itemNum, l_item) {
        super.insert_2(l_itemNum, l_item)
    }
    set_2(l_itemNum, l_item) {
        super.set_2(l_itemNum, l_item)
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        super.paint_1(l_graphics)
    }
    paintItem_5(l_graphics, l_index, l_item, l_x, l_y) {
        this.f_selectedAnimationArray[l_index + 1].paintXY_3(l_graphics, l_x, l_y)
        return super.paintItem_5(l_graphics, l_index, l_item, l_x, l_y)
    }
    paintUnselectedItem_5(l_graphics, l_index, l_item, l_x, l_y) {
        this.f_unSelectedAnimationArray[l_index + 1].paintXY_3(l_graphics, l_x, l_y)
        return super.paintUnselectedItem_5(l_graphics, l_index, l_item, l_x, l_y)
    }
}


