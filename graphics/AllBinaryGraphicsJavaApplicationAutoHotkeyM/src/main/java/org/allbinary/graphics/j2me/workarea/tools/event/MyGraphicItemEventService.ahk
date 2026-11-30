; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.tools.event

class MyGraphicItemEventService extends JObject {
    static f_listenerList := JNull
    static f_DELETE := "delete"
    static f_DESELECT := "deselect"
    static f_SELECT := "select"
    static f_DUPLICATE := "duplicate"
    static f_ROTATE := "rotate"

    static __New() {
        if (this.Prototype.__Class != "MyGraphicItemEventService")
            return
        MyGraphicItemEventService.f_listenerList := EventListenerList().jinit_EventListenerList_0()
    }

    initFields_MyGraphicItemEventService() {
    }
    jinit_MyGraphicItemEventService_0() {
        this.jinit_JObject_0()
        this.initFields_MyGraphicItemEventService()
        return this
    }
    static addListener_1(l_listener) {
        MyGraphicItemEventService.f_listenerList.add_2((JR.getClass(l_listener)), l_listener)
    }
    static removeListener_1(l_listener) {
        MyGraphicItemEventService.f_listenerList.remove_2((JR.getClass(l_listener)), l_listener)
    }
    static fire_1(l_evt) {
        l_listeners := MyGraphicItemEventService.f_listenerList.getListenerList_0()
        l_i := 0
        jforN67179 := true
        while ((jforN67179 ? (jforN67179 := false, true) : (l_i := JR.i32(l_i + 2), true)) && ((l_i < l_listeners.Length))) {
            if ((JR.eq(l_listeners[l_i + 1], JR.getClass(l_listeners[JR.i32(l_i + 1) + 1])))) {
                if ((l_evt.getCommand_0().compareTo_1(MyGraphicItemEventService.f_SELECT) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).highlight_1(l_evt)
                } else if ((l_evt.getCommand_0().compareTo_1(MyGraphicItemEventService.f_DESELECT) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).deselect_1(l_evt)
                } else if ((l_evt.getCommand_0().compareTo_1(MyGraphicItemEventService.f_DELETE) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).delete_1(l_evt)
                } else if ((l_evt.getCommand_0().compareTo_1(MyGraphicItemEventService.f_DUPLICATE) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).duplicate_1(l_evt)
                } else if ((l_evt.getCommand_0().compareTo_1(MyGraphicItemEventService.f_ROTATE) == 0)) {
                    (l_listeners[JR.i32(l_i + 1) + 1]).rotate_1(l_evt)
                }
            }
        }
    }
}


