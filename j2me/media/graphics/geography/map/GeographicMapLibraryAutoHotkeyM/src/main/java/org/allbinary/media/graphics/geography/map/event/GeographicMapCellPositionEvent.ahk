; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.event

class GeographicMapCellPositionEvent extends AllBinaryEventObject {
    f_geographicMapCellPosition := JNull

    initFields_GeographicMapCellPositionEvent() {
        this.f_geographicMapCellPosition := CellPositionFactory.getInstance_0().f_NONE
    }
    jinit_GeographicMapCellPositionEvent_2(l_anyType, l_geographicMapCellPosition) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_GeographicMapCellPositionEvent()
        this.f_geographicMapCellPosition := l_geographicMapCellPosition
        return this
    }
    init_1(l_anyType) {
        this.setSource_1(l_anyType)
    }
    setGeographicMapCellPosition_1(l_geographicMapCellPosition) {
        this.f_geographicMapCellPosition := l_geographicMapCellPosition
    }
    getGeographicMapCellPosition_0() {
        return this.f_geographicMapCellPosition
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("CellPositionEvent: ")
        l_stringBuffer.append_1("`nGeographicMapCellPosition: ")
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(this.getGeographicMapCellPosition_0()))
        return l_stringBuffer.toString_0()
    }
}


