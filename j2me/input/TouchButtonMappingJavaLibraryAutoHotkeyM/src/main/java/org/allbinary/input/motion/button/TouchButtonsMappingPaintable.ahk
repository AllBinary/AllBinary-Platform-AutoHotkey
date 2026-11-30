; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonsMappingPaintable extends Paintable {
    f_logUtil := JNull
    f_foregroundColor := 0
    f_paintableTable := JNull
    f_touchButtonLocationHelper := JNull

    initFields_TouchButtonsMappingPaintable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_paintableTable := JR.newArray2(0, 0, JNull)
        this.f_touchButtonLocationHelper := TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0()
    }
    jinit_TouchButtonsMappingPaintable_1(l_basicColor) {
        this.jinit_Paintable_0()
        this.initFields_TouchButtonsMappingPaintable()
        this.f_foregroundColor := l_basicColor.intValue_0()
        this.init_0()
        return this
    }
    init_0() {
        try {
            this.f_paintableTable := this.createPaintableTable_0()
        } catch Any as jcaughtN69931e {
            jcaughtN69931 := JR.caught(jcaughtN69931e)
            if (JR.instanceOf(jcaughtN69931, "Exception")) {
                l_e := jcaughtN69931
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "updateRectangle", l_e)
            } else {
                throw jcaughtN69931
            }
        }
    }
    createPaintableTable_0() {
        l_totalColumns := this.f_touchButtonLocationHelper.getTotalColumns_0()
        l_totalRows := this.f_touchButtonLocationHelper.getTotalRows_0()
        l_paintableTable := JR.newArray2(l_totalColumns, l_totalRows, JNull)
        l_cellPositionFactory := CellPositionFactory.getInstance_0()
        l_commonButtons := CommonButtons.getInstance_0()
        l_index := JR.i32(l_totalColumns - 1)
        jforN70383 := true
        while ((jforN70383 ? (jforN70383 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_rowIndex := JR.i32(l_totalRows - 1)
            jforN70391 := true
            while ((jforN70391 ? (jforN70391 := false, true) : (l_rowIndex--, true)) && ((l_rowIndex >= 0))) {
                this.f_paintableTable[l_index + 1][l_rowIndex + 1] := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_NONE, TouchButtonBlankResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_cellPositionFactory.getInstanceColRow_2(l_index, l_rowIndex), this.f_touchButtonLocationHelper.getColumnsRemainderHalf_0(), this.f_touchButtonLocationHelper.getRowsRemainderHalf_0())
            }
        }
        return l_paintableTable
    }
    paint_1(l_graphics) {
        l_totalColumns := this.f_touchButtonLocationHelper.getTotalColumns_0()
        l_totalRows := this.f_touchButtonLocationHelper.getTotalRows_0()
        l_index := JR.i32(l_totalColumns - 1)
        jforN70889 := true
        while ((jforN70889 ? (jforN70889 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_rowIndex := JR.i32(l_totalRows - 1)
            jforN70897 := true
            while ((jforN70897 ? (jforN70897 := false, true) : (l_rowIndex--, true)) && ((l_rowIndex >= 0))) {
                this.f_paintableTable[l_index + 1][l_rowIndex + 1].paint_1(l_graphics)
            }
        }
    }
}


