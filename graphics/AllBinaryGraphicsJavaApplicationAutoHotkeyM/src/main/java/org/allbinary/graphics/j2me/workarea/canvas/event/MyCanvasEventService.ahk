; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.canvas.event

class MyCanvasEventService extends JObject {
    static f_listenerList := JNull
    static f_DELETE := "delete"
    static f_DUPLICATE := "duplicate"
    static f_SELECT := "select"
    static f_ROTATE := "rotate"
    static f_EXPLODE := "explode"
    static f_AUTOEXPLODE := "autoExplode"
    static f_CENTER := "center"

    static __New() {
        if (this.Prototype.__Class != "MyCanvasEventService")
            return
        MyCanvasEventService.f_listenerList := EventListenerList().jinit_EventListenerList_0()
    }

    initFields_MyCanvasEventService() {
    }
    jinit_MyCanvasEventService_0() {
        this.jinit_JObject_0()
        this.initFields_MyCanvasEventService()
        return this
    }
    static addListener_1(l_listener) {
        MyCanvasEventService.f_listenerList.add_2((JR.getClass(l_listener)), l_listener)
    }
    static removeListener_1(l_listener) {
        MyCanvasEventService.f_listenerList.remove_2((JR.getClass(l_listener)), l_listener)
    }
    static fire_1(l_evt) {
        l_listeners := MyCanvasEventService.f_listenerList.getListenerList_0()
        l_i := 0
        jforN67269 := true
        while ((jforN67269 ? (jforN67269 := false, true) : (l_i := JR.i32(l_i + 2), true)) && ((l_i < l_listeners.Length))) {
            if ((JR.eq(l_listeners[l_i + 1], JR.getClass(l_listeners[JR.i32(l_i + 1) + 1])))) {
                if ((l_evt.getCommand_0().compareTo_1(MyCanvasEventService.f_DELETE) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).delete_1(l_evt)
                } else if ((l_evt.getCommand_0().compareTo_1(MyCanvasEventService.f_DUPLICATE) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).duplicate_1(l_evt)
                } else if ((l_evt.getCommand_0().compareTo_1(MyCanvasEventService.f_SELECT) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).select_1(l_evt)
                } else if ((l_evt.getCommand_0().compareTo_1(MyCanvasEventService.f_ROTATE) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).rotate_1(l_evt)
                } else if ((l_evt.getCommand_0().compareTo_1(MyCanvasEventService.f_EXPLODE) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).explode_1(l_evt)
                } else if ((l_evt.getCommand_0().compareTo_1(MyCanvasEventService.f_AUTOEXPLODE) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).autoExplode_1(l_evt)
                } else if ((l_evt.getCommand_0().compareTo_1(MyCanvasEventService.f_CENTER) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).center_1(l_evt)
                }
            }
        }
    }
}


