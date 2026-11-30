; Generated Code Do Not Modify
; package org.allbinary.graphics.canvas.transition.progress

class LazyProgressCanvas extends ProgressCanvas {

    initFields_LazyProgressCanvas() {
    }
    jinit_LazyProgressCanvas_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ProgressCanvas_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_LazyProgressCanvas()
        return this
    }
    start_0() {
        super.start_0()
        this.f_hasPainted := false
    }
    end_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_END_METHOD_NAME)
            this.endActual_0()
            this.f_paintable := this.f_GAUGE_PAINTABLE
            ImageCacheFactory.getInstance_0().runTask_0()
            ImageCacheFactory.getInstance_0().progressEnded_0()
        } catch Any as jcaughtN79029e {
            jcaughtN79029 := JR.caught(jcaughtN79029e)
            if (JR.instanceOf(jcaughtN79029, "Exception")) {
                l_e := jcaughtN79029
            this.f_logUtil.putF_3(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_END_METHOD_NAME)
            } else {
                throw jcaughtN79029
            }
        }
    }
    inGame_0() {
        this.f_inGameProcessor := Processor.getInstance_0()
    }
    endFromInitialLazyLoadingComplete_0() {
        super.endFromInitialLazyLoadingComplete_0()
        this.f_paintable := NullPaintable.getInstance_0()
    }
    endIfPaintedSinceStart_0() {
        if (((JR.eq(this.f_paintable, this.f_GAUGE_PAINTABLE)) && this.f_hasPainted)) {
            this.endFromInitialLazyLoadingComplete_0()
        }
    }
}


