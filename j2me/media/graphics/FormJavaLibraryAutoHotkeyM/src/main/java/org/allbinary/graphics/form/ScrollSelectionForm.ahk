; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class ScrollSelectionForm extends PaintableForm {
    f_rectangleCollisionUtil := JNull
    f_border := 0
    f_halfBorder := 0
    f_buttonBasicColor := JNull
    f_scrollSelectionFormFormTypeItemIndexPaintable := JNull
    f_formTypeItemIndexDx := JNull
    f_paintable := JNull
    f_adjustedExtraBorder := 0
    static f_NULL_SCROLL_SELECTION_FORM := JNull
    static f_NULL_SCROLL_SELECTION_HORIZONTAL_FORM := JNull
    static f_INSIDE_FORM := " inside form"
    static f_IS_IN_FORM := "isInForm"
    static f_GET_SELECTED_INDEX := "getSelectedIndexForPoint"

    static __New() {
        if (this.Prototype.__Class != "ScrollSelectionForm")
            return
        ScrollSelectionForm.f_NULL_SCROLL_SELECTION_FORM := NullUtil.getInstance_0().f_NULL_OBJECT
        ScrollSelectionForm.f_NULL_SCROLL_SELECTION_HORIZONTAL_FORM := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_ScrollSelectionForm() {
        this.f_rectangleCollisionUtil := RectangleCollisionUtil.getInstance_0()
        this.f_scrollSelectionFormFormTypeItemIndexPaintable := ItemIndexPaintable.getInstance_0()
        this.f_formTypeItemIndexDx := ItemIndexDx.getInstance_0()
        this.f_paintable := ItemPaintableFactory.getInstance_0()
    }
    static createForm_6(l_title, l_items, l_formPaintableFactory, l_border, l_backgroundBasicColor, l_foregroundBasicColor) {
        try {
            if ((JR.eq(l_formPaintableFactory, ItemPaintableFactory.getInstance_0()))) {
                return ScrollSelectionForm().jinit_ScrollSelectionForm_7(l_title, l_items, l_formPaintableFactory, l_border, JR.i32(-(3)), l_backgroundBasicColor, l_foregroundBasicColor)
            } else {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil := LogUtil.getInstance_0()
                l_logUtil.putF_3(l_commonStrings.f_EXCEPTION, l_logUtil, l_commonStrings.f_EXCEPTION)
                return PaintableForm.getNullPaintableForm_0()
            }
        } catch Any as jcaughtN80208e {
            jcaughtN80208 := JR.caught(jcaughtN80208e)
            if (JR.instanceOf(jcaughtN80208, "Exception")) {
                l_e := jcaughtN80208
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil := LogUtil.getInstance_0()
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, l_logUtil, l_commonStrings.f_EXCEPTION, l_e)
            return PaintableForm.getNullPaintableForm_0()
            } else {
                throw jcaughtN80208
            }
        }
    }
    static getNullScrollSelectionForm_0() {
        if ((JR.eq(ScrollSelectionForm.f_NULL_SCROLL_SELECTION_FORM, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            ScrollSelectionForm.f_NULL_SCROLL_SELECTION_FORM := ScrollSelectionForm.createForm_6(StringUtil.getInstance_0().f_EMPTY_STRING, JR.newArray(0, JNull), ItemPaintableFactory.getInstance_0(), 0, BasicColorFactory.getInstance_0().f_BLACK, BasicColorFactory.getInstance_0().f_WHITE)
        }
        return ScrollSelectionForm.f_NULL_SCROLL_SELECTION_FORM
    }
    static getNullScrollSelectionFormHorizontal_0() {
        if ((JR.eq(ScrollSelectionForm.f_NULL_SCROLL_SELECTION_HORIZONTAL_FORM, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            ScrollSelectionForm.f_NULL_SCROLL_SELECTION_HORIZONTAL_FORM := ScrollSelectionForm.createForm_6(StringUtil.getInstance_0().f_EMPTY_STRING, JR.newArray(0, JNull), ItemPaintableFactory.getInstance_0(), 0, BasicColorFactory.getInstance_0().f_BLACK, BasicColorFactory.getInstance_0().f_WHITE)
        }
        return ScrollSelectionForm.f_NULL_SCROLL_SELECTION_HORIZONTAL_FORM
    }
    jinit_ScrollSelectionForm_7(l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_PaintableForm_4(l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_ScrollSelectionForm()
        this.f_adjustedExtraBorder := l_adjustedExtraBorder
        this.f_buttonBasicColor := l_foregroundBasicColor
        this.f_border := l_border
        this.f_halfBorder := ((l_border >> ((1) & 31)))
        this.f_paintable := l_formPaintableFactory.getInstanceItemPaintable_1(this)
        return this
    }
    init_2(l_rectangle, l_formType) {
        super.init_2(l_rectangle, l_formType)
        l_formTypeFactory := FormTypeFactory.getInstance_0()
        if ((JR.eq(l_formType, l_formTypeFactory.f_HORIZONTAL_FORM))) {
            this.f_scrollSelectionFormFormTypeItemIndexPaintable := ScrollSelectionFormHorizontalPaintable().jinit_ScrollSelectionFormHorizontalPaintable_1(this)
            this.f_formTypeItemIndexDx := ScrollSelectionFormHorizontalDx().jinit_ScrollSelectionFormHorizontalDx_1(this)
        } else if ((JR.eq(l_formType, l_formTypeFactory.f_VERTICAL_CENTER_FORM))) {
            this.f_scrollSelectionFormFormTypeItemIndexPaintable := ScrollSelectionFormVerticalPaintable().jinit_ScrollSelectionFormVerticalPaintable_1(this)
            this.f_formTypeItemIndexDx := ScrollSelectionFormVericalDx().jinit_ScrollSelectionFormVericalDx_1(this)
        } else if ((JR.eq(l_formType, l_formTypeFactory.f_TEMP_HORIZONTAL_FORM))) {
            this.f_scrollSelectionFormFormTypeItemIndexPaintable := ScrollSelectionFormTempHorizontalPaintable().jinit_ScrollSelectionFormTempHorizontalPaintable_1(this)
            this.f_formTypeItemIndexDx := ScrollSelectionFormTempHorizontalDx().jinit_ScrollSelectionFormTempHorizontalDx_1(this)
        } else if ((JR.eq(l_formType, l_formTypeFactory.f_NULL_FORM_TYPE))) {
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(l_formTypeFactory.f_UNK))
        }
    }
    paintItemHorizontal_5(l_graphics, l_index, l_item, l_x, l_y) {
        l_width := l_item.getMinimumWidth_0()
        return JR.i32(JR.i32(l_x + l_width) + this.f_border)
    }
    paintItemVertical_5(l_graphics, l_index, l_item, l_x, l_y) {
        l_height := l_item.getMinimumHeight_0()
        return JR.i32(JR.i32(l_y + l_height) + this.f_border)
    }
    paintItemTempHorizontal_5(l_graphics, l_index, l_item, l_x, l_y) {
        return 0
    }
    getSelectedIndexForPointHorizontalDx_4(l_index, l_item, l_dx, l_dy) {
        return JR.i32(l_dx - this.f_halfBorder)
    }
    getSelectedIndexForPointVerticalDx_4(l_index, l_item, l_dx, l_dy) {
        return JR.i32(l_dx + this.getDiffX_1(l_item))
    }
    getSelectedIndexForPointTempHorizontalDx_4(l_index, l_item, l_dx, l_dy) {
        return JR.i32(l_dx + this.getDiffX_1(l_item))
    }
    append_1(l_item) {
        return super.append_1(l_item)
    }
    getSelectedItem_1(l_point) {
        l_index := this.getSelectedIndexForPoint_1(l_point)
        if ((l_index != JR.i32(-(1)))) {
            return this.get_1(l_index)
        } else {
            return ABCustomItem.getNullInstance_0()
        }
    }
    getItemIndex_1(l_item) {
        l_nextItem := JNull
        l_size := this.size_0()
        l_index := 0
        jforN84426 := true
        while ((jforN84426 ? (jforN84426 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextItem := this.get_1(l_index)
            if ((JR.eq(l_nextItem, l_item))) {
                return l_index
            }
        }
        return JR.i32(-(1))
    }
    getStartIndex_0() {
        return 0
    }
    getSelectedIndexForPoint_1(l_point) {
        l_start := this.getStartIndex_0()
        l_size := this.size_0()
        l_dx := this.getDx_0()
        l_dy := this.getDy_0()
        l_formTypeFactory := FormTypeFactory.getInstance_0()
        l_commonLabels := CommonLabels.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_commonLabels.f_START_LABEL)
        l_stringBuffer.appendint_1(l_start)
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(l_commonLabels.f_TOTAL_LABEL)
        l_stringBuffer.appendint_1(l_size)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, ScrollSelectionForm.f_GET_SELECTED_INDEX)
        l_item := JNull
        l_width := 0
        l_height := 0
        l_diffX := 0
        l_index := l_start
        jforN85390 := true
        while ((jforN85390 ? (jforN85390 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := this.get_1(l_index)
            l_width := l_item.getMinimumWidth_0()
            l_height := l_item.getMinimumHeight_0()
            l_diffX := this.f_formTypeItemIndexDx.getDx_4(l_index, l_item, l_dx, l_dy)
            if (this.f_rectangleCollisionUtil.isInside_6(l_diffX, JR.i32(l_dy - this.f_halfBorder), JR.i32(JR.i32(l_diffX + l_width) + this.f_border), JR.i32(JR.i32(JR.i32(l_dy + l_height) + this.f_halfBorder) + 1), l_point.getX_0(), l_point.getY_0())) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(l_commonLabels.f_ITEM_LABEL)
                l_stringBuffer.append_1(l_item.getLabel_0())
                l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
                l_stringBuffer.append_1(l_commonLabels.f_INDEX_LABEL)
                l_stringBuffer.appendint_1(l_index)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, ScrollSelectionForm.f_GET_SELECTED_INDEX)
                return l_index
            }
            if ((JR.eq(this.f_formType, l_formTypeFactory.f_HORIZONTAL_FORM))) {
                l_dx := JR.i32(JR.i32(l_dx + l_width) + this.f_border)
                if ((l_dx > this.f_rectangle.getMaxX_0())) {
                    break
                }
            } else if ((JR.eq(this.f_formType, l_formTypeFactory.f_VERTICAL_CENTER_FORM))) {
                l_dy := JR.i32(JR.i32(l_dy + l_height) + this.f_border)
                if ((l_dy > this.f_rectangle.getMaxY_0())) {
                    break
                }
            } else if ((JR.eq(this.f_formType, l_formTypeFactory.f_NULL_FORM_TYPE))) {
            } else {
                throw JR.throwable(Exception().jinit_Exception_1(l_formTypeFactory.f_UNK))
            }
        }
        return JR.i32(-(1))
    }
    processInputKey_1(l_gameKeyCode) {
        l_formTypeFactory := FormTypeFactory.getInstance_0()
        if ((this.size_0() == 0)) {
            return JR.i32(-(1))
        }
        l_index := this.getSelectedIndex_0()
        if (((JR.eq(this.f_formType, l_formTypeFactory.f_HORIZONTAL_FORM)) || (JR.eq(this.f_formType, l_formTypeFactory.f_TEMP_HORIZONTAL_FORM)))) {
            if ((JR.eq(l_gameKeyCode, Canvas.f_RIGHT))) {
                l_index++
            } else if ((JR.eq(l_gameKeyCode, Canvas.f_LEFT))) {
                l_index--
            }
        } else if ((JR.eq(this.f_formType, l_formTypeFactory.f_VERTICAL_CENTER_FORM))) {
            if ((JR.eq(l_gameKeyCode, Canvas.f_DOWN))) {
                l_index++
            } else if ((JR.eq(l_gameKeyCode, Canvas.f_UP))) {
                l_index--
            }
        } else if ((JR.eq(this.f_formType, l_formTypeFactory.f_NULL_FORM_TYPE))) {
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(l_formTypeFactory.f_UNK))
        }
        l_max := JR.i32(this.size_0() - 1)
        if ((l_index < 0)) {
            this.setSelectedIndex_1(0)
        } else if ((l_index > l_max)) {
            this.setSelectedIndex_1(l_max)
        } else {
            this.setSelectedIndex_1(l_index)
        }
        return JR.i32(-(1))
    }
    isInForm_1(l_point) {
        if (this.f_rectangleCollisionUtil.isInside_6(this.f_x, (this.f_y - this.f_halfBorder), JR.i32(this.f_rectangle.getMaxX_0() + this.f_border), JR.i32(this.f_rectangle.getMaxY_0() + this.f_border), l_point.getX_0(), l_point.getY_0())) {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(StringUtil.getInstance_0().toString_1(l_point)).append_1(ScrollSelectionForm.f_INSIDE_FORM).toString_0(), this, ScrollSelectionForm.f_IS_IN_FORM)
            return true
        }
        return false
    }
    paintItem_5(l_graphics, l_index, l_item, l_x, l_y) {
        l_item.paintXY_3(l_graphics, l_x, l_y)
        l_width := l_item.getMinimumWidth_0()
        l_height := l_item.getMinimumHeight_0()
        l_graphics.setColor_1(this.getButtonBasicColor_0().intValue_0())
        l_adjustedBorder := 3
        l_graphics.drawRect_4(JR.i32(JR.i32(l_x - this.f_halfBorder) - l_adjustedBorder), JR.i32(JR.i32(l_y - this.f_halfBorder) - l_adjustedBorder), JR.i32(JR.i32(l_width + this.f_border) + this.f_adjustedExtraBorder), JR.i32(JR.i32(l_height + this.f_border) + this.f_adjustedExtraBorder))
        return this.f_scrollSelectionFormFormTypeItemIndexPaintable.paint_5(l_graphics, l_index, l_item, l_x, l_y)
    }
    paintUnselectedItem_5(l_graphics, l_index, l_item, l_x, l_y) {
        l_graphics.setColor_1(this.getButtonBasicColor_0().intValue_0())
        l_item.paintUnselected_3(l_graphics, l_x, l_y)
        return this.f_scrollSelectionFormFormTypeItemIndexPaintable.paint_5(l_graphics, l_index, l_item, l_x, l_y)
    }
    getDiffX_1(l_item) {
        return 0
    }
    getDx_0() {
        return this.f_x
    }
    getDy_0() {
        return this.f_y
    }
    setButtonBasicColor_1(l_buttonBasicColor) {
        this.f_buttonBasicColor := l_buttonBasicColor
    }
    getButtonBasicColor_0() {
        return this.f_buttonBasicColor
    }
}


