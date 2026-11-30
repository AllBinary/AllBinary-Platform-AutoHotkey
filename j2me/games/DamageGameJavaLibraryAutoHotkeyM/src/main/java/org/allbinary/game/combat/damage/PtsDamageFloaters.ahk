; Generated Code Do Not Modify
; package org.allbinary.game.combat.damage

class PtsDamageFloaters extends DamageFloaters {
    f_basicSetColorUtil := JNull
    f_layerInterface := JNull
    f_lastDamage := JNull
    f_lastDamageString := JNull
    f_lastDamageStringSizeArray := JNull
    f_circularIndexUtil := JNull
    f_primitiveLongUtil := JNull
    f_myRandomFactory := JNull
    static f_basicColorArrayIndexer := JNull

    static __New() {
        if (this.Prototype.__Class != "PtsDamageFloaters")
            return
        PtsDamageFloaters.f_basicColorArrayIndexer := BasicColorArrayIndexer().jinit_BasicColorArrayIndexer_1([BasicColorFactory.getInstance_0().f_WHITE, BasicColorFactory.getInstance_0().f_RED, BasicColorFactory.getInstance_0().f_YELLOW, BasicColorFactory.getInstance_0().f_BLUE])
    }

    initFields_PtsDamageFloaters() {
        this.f_basicSetColorUtil := BasicColorSetUtil.getInstance_0()
        this.f_lastDamage := JR.newArray(5, 0)
        this.f_lastDamageString := JR.newArray2(5, 0, 0)
        this.f_lastDamageStringSizeArray := JR.newArray(5, 0)
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(5)
        this.f_myRandomFactory := MyRandomFactory.getInstance_0()
    }
    jinit_PtsDamageFloaters_1(l_layerInterface) {
        this.jinit_DamageFloaters_0()
        this.initFields_PtsDamageFloaters()
        this.f_primitiveLongUtil := PrimitiveLongUtil.createPowerOfTen_1(100000)
        this.f_layerInterface := l_layerInterface
        l_CHAR_ARRAY := CharArrayFactory.getInstance_0().getZeroCharArray_0()
        l_index := JR.i32(this.f_lastDamageString.Length - 1)
        jforN70660 := true
        while ((jforN70660 ? (jforN70660 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_lastDamageString[l_index + 1] := l_CHAR_ARRAY
        }
        return this
    }
    add_1(l_damage) {
        l_index := this.f_circularIndexUtil.getIndex_0()
        this.f_lastDamage[l_index + 1] := l_damage
        this.f_lastDamageString[l_index + 1] := this.f_primitiveLongUtil.getCharArray_1(this.f_lastDamage[l_index + 1])
        this.f_lastDamageStringSizeArray[l_index + 1] := this.f_primitiveLongUtil.getCurrentTotalDigits_0()
        this.f_circularIndexUtil.next_0()
    }
    paint_1(l_graphics) {
        l_viewPosition := this.f_layerInterface.getViewPosition_0()
        l_x := l_viewPosition.getX_0()
        l_y := l_viewPosition.getY_0()
        l_index := JR.i32(this.f_lastDamage.Length - 1)
        jforN71322 := true
        while ((jforN71322 ? (jforN71322 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            if ((this.f_lastDamage[l_index + 1] != 0)) {
                l_delta := JR.i32(10 * (JR.i32(l_index + 2)))
                this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, PtsDamageFloaters.f_basicColorArrayIndexer.get_0())
                l_graphics.drawChars_6(this.f_lastDamageString[l_index + 1], 0, this.f_lastDamageStringSizeArray[l_index + 1], JR.i32(l_x - this.f_myRandomFactory.getNextInt_1(l_delta)), JR.i32(l_y - l_delta), 0)
                PtsDamageFloaters.f_basicColorArrayIndexer.next_0()
            }
            this.f_lastDamage[l_index + 1] := 0
        }
    }
}


