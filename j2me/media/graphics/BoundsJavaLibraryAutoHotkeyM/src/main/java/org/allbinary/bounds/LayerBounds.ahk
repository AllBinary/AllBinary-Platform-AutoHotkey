; Generated Code Do Not Modify
; package org.allbinary.bounds

class LayerBounds extends JObject {
    static jinterfaces := " BoundsChangeEventListener "
    f_logUtil := JNull
    f_rectangle := JNull

    initFields_LayerBounds() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_LayerBounds_1(l_rectangle) {
        this.jinit_JObject_0()
        this.initFields_LayerBounds()
        this.f_rectangle := l_rectangle
        return this
    }
    getRectangleP_0() {
        return this.f_rectangle
    }
    visit_1(l_boundsVisitorInterface) {
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onBoundsChangeEvent_1(l_boundsChangeEvent) {
        this.f_rectangle := l_boundsChangeEvent.getRectangle_0()
    }
}


