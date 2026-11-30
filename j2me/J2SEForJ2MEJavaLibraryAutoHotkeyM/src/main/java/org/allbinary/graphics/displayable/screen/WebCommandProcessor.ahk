; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.screen

class WebCommandProcessor extends JObject {
    f_logUtil := JNull
    f_aboutCommandProcessor := JNull
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "WebCommandProcessor")
            return
        WebCommandProcessor.f_instance := WebCommandProcessor().jinit_WebCommandProcessor_0()
    }

    initFields_WebCommandProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_aboutCommandProcessor := AboutCommandProcessor.getInstance_0()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_WebCommandProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_WebCommandProcessor()
        return this
    }
    static getInstance_0() {
        return WebCommandProcessor.f_instance
    }
    process_3(l_midletCommandListener, l_command, l_canvas) {
        try {
            if ((Desktop.isDesktopSupported_0() && Desktop.getDesktop_0().isSupported_1(Desktop.f_Action.f_BROWSE))) {
                Desktop.getDesktop_0().browse_1(URI().jinit_URI_1(this.f_list.removeAt_1(0)))
            }
        } catch Any as jcaughtN76370e {
            jcaughtN76370 := JR.caught(jcaughtN76370e)
            if (JR.instanceOf(jcaughtN76370, "Exception")) {
                l_e := jcaughtN76370
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN76370
            }
        }
    }
}


