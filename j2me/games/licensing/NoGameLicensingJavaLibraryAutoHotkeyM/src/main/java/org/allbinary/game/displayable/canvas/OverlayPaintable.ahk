; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class OverlayPaintable extends InitUpdatePaintable {
    f_logUtil := JNull

    initFields_OverlayPaintable() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OverlayPaintable_0() {
        this.jinit_InitUpdatePaintable_0()
        this.initFields_OverlayPaintable()
        return this
    }
    update_0() {
        try {
        } catch Any as jcaughtN68619e {
            jcaughtN68619 := JR.caught(jcaughtN68619e)
            if (JR.instanceOf(jcaughtN68619, "Exception")) {
                l_e := jcaughtN68619
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_UPDATE, l_e)
            } else {
                throw jcaughtN68619
            }
        }
    }
    paint_1(l_graphics) {
    }
}


