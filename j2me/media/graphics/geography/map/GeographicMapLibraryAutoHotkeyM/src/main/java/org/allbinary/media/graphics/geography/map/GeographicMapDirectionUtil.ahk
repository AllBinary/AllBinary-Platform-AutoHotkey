; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class GeographicMapDirectionUtil extends JObject {
    f_MESSAGE := JNull
    f_ERROR := JNull
    f_EQUAL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GeographicMapDirectionUtil")
            return
        GeographicMapDirectionUtil.f_instance := GeographicMapDirectionUtil().jinit_GeographicMapDirectionUtil_0()
    }

    initFields_GeographicMapDirectionUtil() {
        this.f_MESSAGE := "Cell Position should have been cached!!!"
        this.f_ERROR := "Error: "
        this.f_EQUAL := " == "
    }
    static getInstance_0() {
        return GeographicMapDirectionUtil.f_instance
    }
    jinit_GeographicMapDirectionUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GeographicMapDirectionUtil()
        return this
    }
    getDirectionFromCellPositionToAdjacentCellPosition_2(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition) {
        l_fromColumn := l_fromGeographicMapCellPosition.getColumn_0()
        l_fromRow := l_fromGeographicMapCellPosition.getRow_0()
        l_goColumn := l_toGeographicMapCellPosition.getColumn_0()
        l_goRow := l_toGeographicMapCellPosition.getRow_0()
        l_directionFactory := DirectionFactory.getInstance_0()
        if ((JR.i32(l_fromColumn - 1) == l_goColumn)) {
            return l_directionFactory.f_LEFT
        } else if ((JR.i32(l_fromColumn + 1) == l_goColumn)) {
            return l_directionFactory.f_RIGHT
        } else if ((JR.i32(l_fromRow - 1) == l_goRow)) {
            return l_directionFactory.f_UP
        } else if ((JR.i32(l_fromRow + 1) == l_goRow)) {
            return l_directionFactory.f_DOWN
        } else if ((JR.eq(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition))) {
            return l_directionFactory.f_NO_DIRECTION
        } else if (((l_fromRow == l_goRow) && (l_fromColumn == l_goColumn))) {
            throw JR.throwable(Exception().jinit_Exception_1(this.f_MESSAGE))
        }
        return l_directionFactory.f_NOT_BORDERED_WITH
    }
    getEightDirectionFromCellPositionToAdjacentCellPosition_2(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition) {
        l_fromColumn := l_fromGeographicMapCellPosition.getColumn_0()
        l_fromRow := l_fromGeographicMapCellPosition.getRow_0()
        l_goColumn := l_toGeographicMapCellPosition.getColumn_0()
        l_goRow := l_toGeographicMapCellPosition.getRow_0()
        l_directionFactory := DirectionFactory.getInstance_0()
        if ((l_fromRow == l_goRow)) {
            if ((JR.i32(l_fromColumn - 1) == l_goColumn)) {
                return l_directionFactory.f_LEFT
            } else if ((JR.i32(l_fromColumn + 1) == l_goColumn)) {
                return l_directionFactory.f_RIGHT
            }
        } else if ((JR.i32(l_fromRow - 1) == l_goRow)) {
            if ((l_fromColumn == l_goColumn)) {
                return l_directionFactory.f_UP
            }
            if ((JR.i32(l_fromColumn - 1) == l_goColumn)) {
                return l_directionFactory.f_UP_LEFT
            } else if ((JR.i32(l_fromColumn + 1) == l_goColumn)) {
                return l_directionFactory.f_UP_RIGHT
            }
        } else if ((JR.i32(l_fromRow + 1) == l_goRow)) {
            if ((l_fromColumn == l_goColumn)) {
                return l_directionFactory.f_DOWN
            }
            if ((JR.i32(l_fromColumn - 1) == l_goColumn)) {
                return l_directionFactory.f_DOWN_LEFT
            } else if ((JR.i32(l_fromColumn + 1) == l_goColumn)) {
                return l_directionFactory.f_DOWN_RIGHT
            }
        } else if ((JR.eq(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition))) {
            return l_directionFactory.f_NO_DIRECTION
        } else if (((l_fromRow == l_goRow) && (l_fromColumn == l_goColumn))) {
            throw JR.throwable(Exception().jinit_Exception_1(this.f_MESSAGE))
        }
        return l_directionFactory.f_NOT_BORDERED_WITH
    }
    getDirectionFromCellPositionToCellPosition_2(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition) {
        l_fromColumn := l_fromGeographicMapCellPosition.getColumn_0()
        l_fromRow := l_fromGeographicMapCellPosition.getRow_0()
        l_goColumn := l_toGeographicMapCellPosition.getColumn_0()
        l_goRow := l_toGeographicMapCellPosition.getRow_0()
        l_directionFactory := DirectionFactory.getInstance_0()
        if ((l_fromColumn > l_goColumn)) {
            return l_directionFactory.f_LEFT
        } else if ((l_fromColumn < l_goColumn)) {
            return l_directionFactory.f_RIGHT
        } else if ((l_fromRow > l_goRow)) {
            return l_directionFactory.f_UP
        } else if ((l_fromRow < l_goRow)) {
            return l_directionFactory.f_DOWN
        }
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_string := l_stringMaker.append_1(CellPosition.toStringCellPosition_1(l_fromGeographicMapCellPosition)).append_1(" == ").append_1(CellPosition.toStringCellPosition_1(l_toGeographicMapCellPosition)).toString_0()
        l_stringMaker.delete_2(0, l_stringMaker.length_0())
        throw JR.throwable(Exception().jinit_Exception_1(l_stringMaker.append_1("Error: ").append_1(l_string).toString_0()))
    }
    getEightDirectionFromCellPositionToCellPosition_2(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition) {
        l_fromColumn := l_fromGeographicMapCellPosition.getColumn_0()
        l_fromRow := l_fromGeographicMapCellPosition.getRow_0()
        l_goColumn := l_toGeographicMapCellPosition.getColumn_0()
        l_goRow := l_toGeographicMapCellPosition.getRow_0()
        l_directionFactory := DirectionFactory.getInstance_0()
        if ((JR.eq(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition))) {
            return l_directionFactory.f_NO_DIRECTION
        } else if ((l_fromRow == l_goRow)) {
            if ((l_fromColumn > l_goColumn)) {
                return l_directionFactory.f_LEFT
            } else if ((l_fromColumn < l_goColumn)) {
                return l_directionFactory.f_RIGHT
            }
        } else if ((l_fromRow > l_goRow)) {
            if ((l_fromColumn > l_goColumn)) {
                return l_directionFactory.f_UP_LEFT
            } else if ((l_fromColumn < l_goColumn)) {
                return l_directionFactory.f_UP_RIGHT
            } else if ((l_fromColumn == l_goColumn)) {
                return l_directionFactory.f_UP
            }
        } else if ((l_fromRow < l_goRow)) {
            if ((l_fromColumn > l_goColumn)) {
                return l_directionFactory.f_DOWN_LEFT
            } else if ((l_fromColumn < l_goColumn)) {
                return l_directionFactory.f_DOWN_RIGHT
            } else if ((l_fromColumn == l_goColumn)) {
                return l_directionFactory.f_DOWN
            }
        }
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_ERROR)
        l_stringBuffer.append_1(CellPosition.toStringCellPosition_1(l_fromGeographicMapCellPosition))
        l_stringBuffer.append_1(this.f_EQUAL)
        l_stringBuffer.append_1(CellPosition.toStringCellPosition_1(l_toGeographicMapCellPosition))
        throw JR.throwable(Exception().jinit_Exception_1(l_stringBuffer.toString_0()))
    }
}


