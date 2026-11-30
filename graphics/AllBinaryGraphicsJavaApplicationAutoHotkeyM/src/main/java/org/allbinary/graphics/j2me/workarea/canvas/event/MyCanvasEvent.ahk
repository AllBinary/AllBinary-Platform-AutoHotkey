; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.canvas.event

class MyCanvasEvent extends EventObject {

    initFields_MyCanvasEvent() {
    }
    jinit_MyCanvasEvent_1(l_source) {
        this.jinit_EventObject_1(l_source)
        this.initFields_MyCanvasEvent()
        return this
    }
    getSource_0() {
        return super.getSource_0()
    }
    toString_0() {
        return super.toString_0()
    }
    getCommand_0() {
        l_myEventSource := this.getSource_0()
        return l_myEventSource.getCommand_0()
    }
    getTreeNode_0() {
        l_myEventSource := this.getSource_0()
        return l_myEventSource.getTreeNode_0()
    }
    getAngle_0() {
        l_myEventSource := this.getSource_0()
        return l_myEventSource.getAngle_0()
    }
}


