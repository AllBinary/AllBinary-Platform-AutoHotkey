; Generated Code Do Not Modify
; package org.allbinary.graphics

class CellPositionFactory extends JObject {
    f_logUtil := JNull
    f_NONE := JNull
    f_cellPositionArray := JNull
    f_columns := 0
    f_rows := 0
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "CellPositionFactory")
            return
        CellPositionFactory.f_SINGLETON := CellPositionFactory().jinit_CellPositionFactory_0()
    }

    initFields_CellPositionFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_NONE := CellPosition().jinit_CellPosition_4(JR.i32(-(1)), JR.i32(-(1)), JR.i32(-(1)), JR.i32(-(1)))
        this.f_cellPositionArray := JR.newArray2(0, 0, JNull)
    }
    static getInstance_0() {
        return CellPositionFactory.f_SINGLETON
    }
    jinit_CellPositionFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CellPositionFactory()
        return this
    }
    init_2(l_columns, l_rows) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Init: columns: ")
        l_stringBuffer.appendint_1(l_columns)
        l_stringBuffer.append_1(" rows: ")
        l_stringBuffer.appendint_1(l_rows)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_commonStrings.f_INIT)
        this.f_cellPositionArray := JR.newArray2(l_columns, l_rows, JNull)
        this.f_columns := l_columns
        this.f_rows := l_rows
        l_column := 0
        jforN68159 := true
        while ((jforN68159 ? (jforN68159 := false, true) : (l_column++, true)) && ((l_column < l_columns))) {
            l_row := 0
            jforN68167 := true
            while ((jforN68167 ? (jforN68167 := false, true) : (l_row++, true)) && ((l_row < l_rows))) {
                this.createInstance_2(l_column, l_row)
            }
        }
    }
    getInstanceColRow_2(l_i_column, l_i_row) {
        try {
            return this.f_cellPositionArray[l_i_column + 1][l_i_row + 1]
        } catch Any as jcaughtN68404e {
            jcaughtN68404 := JR.caught(jcaughtN68404e)
            if (JR.instanceOf(jcaughtN68404, "Exception")) {
                l_e := jcaughtN68404
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(StringMaker().jinit_StringMaker_0().append_1("columns: ").appendint_1(this.getColumns_0()).append_1(" rows: ").appendint_1(this.getRows_0()).append_1(" col: ").appendint_1(l_i_column).append_1(" row: ").appendint_1(l_i_row).toString_0(), this, l_commonStrings.f_GET_INSTANCE, l_e)
            return this.f_NONE
            } else {
                throw jcaughtN68404
            }
        }
    }
    createInstance_2(l_i_column, l_i_row) {
        l_cellPositionCanBeNull := this.f_cellPositionArray[l_i_column + 1][l_i_row + 1]
        if ((l_cellPositionCanBeNull == JNull)) {
            l_cellPositionCanBeNull := CellPosition().jinit_CellPosition_4(l_i_column, l_i_row, this.f_columns, this.f_rows)
            this.f_cellPositionArray[l_i_column + 1][l_i_row + 1] := l_cellPositionCanBeNull
        }
        return l_cellPositionCanBeNull
    }
    getColumns_0() {
        return this.f_columns
    }
    getRows_0() {
        return this.f_rows
    }
}


