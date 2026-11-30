; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.tools

class MouseStrings extends JObject {
    f_MOUSE_PRESSED := JNull
    f_MOUSE_RELEASED := JNull
    f_MOUSE_CLICKED := JNull
    f_MOUSE_DRAGGED := JNull
    f_MOUSE_MOVED := JNull
    f_MOUSE_PRESSED_LABEL := JNull
    f_MOUSE_RELEASED_LABEL := JNull
    f_MOUSE_CLICKED_LABEL := JNull
    f_MOUSE_DRAGGED_LABEL := JNull
    f_MOUSE_MOVED_LABEL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MouseStrings")
            return
        MouseStrings.f_instance := MouseStrings().jinit_MouseStrings_0()
    }

    initFields_MouseStrings() {
        this.f_MOUSE_PRESSED := "mousePressed"
        this.f_MOUSE_RELEASED := "mouseReleased"
        this.f_MOUSE_CLICKED := "mouseClicked"
        this.f_MOUSE_DRAGGED := "mouseDragged"
        this.f_MOUSE_MOVED := "mouseMoved"
        this.f_MOUSE_PRESSED_LABEL := ("MousePressed" . CommonSeps.getInstance_0().f_COLON_SEP)
        this.f_MOUSE_RELEASED_LABEL := ("MouseReleased" . CommonSeps.getInstance_0().f_COLON_SEP)
        this.f_MOUSE_CLICKED_LABEL := ("MouseClicked" . CommonSeps.getInstance_0().f_COLON_SEP)
        this.f_MOUSE_DRAGGED_LABEL := ("MouseDragged" . CommonSeps.getInstance_0().f_COLON_SEP)
        this.f_MOUSE_MOVED_LABEL := ("MouseMoved" . CommonSeps.getInstance_0().f_COLON_SEP)
    }

    jinit_MouseStrings_0() {
        this.jinit_JObject_0()
        this.initFields_MouseStrings()
        return this
    }
    static getInstance_0() {
        return MouseStrings.f_instance
    }
}


