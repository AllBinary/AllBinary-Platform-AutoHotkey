; Generated Code Do Not Modify
; package org.allbinary.canvas

class CustomGameMenuUtil extends JObject {

    initFields_CustomGameMenuUtil() {
    }

    jinit_CustomGameMenuUtil_0() {
        this.jinit_JObject_0()
        this.initFields_CustomGameMenuUtil()
        return this
    }
    static add_1(l_canvas) {
        l_gameCommandsFactory := GameCommandsFactory.getInstance_0()
        if (AppletUtil.isAppletLoader_1(l_canvas)) {
        } else if (J2MEUtil.isHTML_0()) {
        } else {
            l_canvas.addCommand_1(l_gameCommandsFactory.f_EXIT_COMMAND)
        }
    }
}


