; Generated Code Do Not Modify
; package org.allbinary.graphics

class CellPosition extends V {
    f_id := 0
    f_column := 0
    f_row := 0

    initFields_CellPosition() {
    }
    jinit_CellPosition_4(l_column, l_row, l_columns, l_rows) {
        this.jinit_V_0()
        this.initFields_CellPosition()
        this.f_column := l_column
        this.f_row := l_row
        this.f_id := JR.i32((JR.i32(l_row * l_columns)) + l_column)
        return this
    }
    getColumn_0() {
        return this.f_column
    }
    getRow_0() {
        return this.f_row
    }
    toString_0() {
        return CellPosition.toStringColRow_2(this.getColumn_0(), this.getRow_0())
    }
    static toStringCellPosition_1(l_basicGeographicMapCellPosition) {
        return CellPosition.toStringColRow_2(l_basicGeographicMapCellPosition.getColumn_0(), l_basicGeographicMapCellPosition.getRow_0())
    }
    static toStringColRow_2(l_i_column, l_i_row) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_commonSeps := CommonSeps.getInstance_0()
        l_stringBuffer.append_1(l_commonSeps.f_PARENTHESIS_OPEN)
        l_stringBuffer.appendint_1(l_i_column)
        l_stringBuffer.append_1(l_commonSeps.f_COMMA)
        l_stringBuffer.appendint_1(l_i_row)
        l_stringBuffer.append_1(l_commonSeps.f_PARENTHESIS_CLOSE)
        return l_stringBuffer.toString_0()
    }
    getId_0() {
        return this.f_id
    }
}


