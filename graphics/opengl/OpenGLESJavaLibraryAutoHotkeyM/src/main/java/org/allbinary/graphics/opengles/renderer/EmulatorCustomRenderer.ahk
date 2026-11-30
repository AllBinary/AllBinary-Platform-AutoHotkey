; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.renderer

class EmulatorCustomRenderer extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_renderStrings := JNull

    initFields_EmulatorCustomRenderer() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_renderStrings := RendererStrings.getInstance_0()
    }

    jinit_EmulatorCustomRenderer_0() {
        this.jinit_JObject_0()
        this.initFields_EmulatorCustomRenderer()
        return this
    }
    onSurfaceCreated_2(l_gl, l_eglConfig) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_renderStrings.f_ON_SURFACE_CREATED)
        l_initEmulatorFactory := InitEmulatorFactory.getInstance_0()
        if ((!l_initEmulatorFactory.isInitEmulator_0())) {
            try {
                l_WAIT_FOR_EMULATOR := "Waiting on Emulator Initialization"
                while ((!l_initEmulatorFactory.isInitEmulator_0())) {
                    PreLogUtil.put_3(l_WAIT_FOR_EMULATOR, this, this.f_renderStrings.f_ON_SURFACE_CREATED)
                    JThread.sleep_1(180)
                }
            } catch Any as jcaughtN71322e {
                jcaughtN71322 := JR.caught(jcaughtN71322e)
                if (JR.instanceOf(jcaughtN71322, "Exception")) {
                    l_e := jcaughtN71322
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_renderStrings.f_ON_SURFACE_CREATED, l_e)
                } else {
                    throw jcaughtN71322
                }
            }
        }
    }
}


