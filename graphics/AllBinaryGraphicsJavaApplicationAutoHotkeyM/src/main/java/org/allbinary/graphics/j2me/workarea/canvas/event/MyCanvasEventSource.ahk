; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.canvas.event

class MyCanvasEventSource extends JObject {
    f_command := JNull
    f_treeNode := JNull
    f_angle := 0.0

    initFields_MyCanvasEventSource() {
        this.f_angle := 0.0
    }
    jinit_MyCanvasEventSource_2(l_command, l_treeNode) {
        this.jinit_JObject_0()
        this.initFields_MyCanvasEventSource()
        this.f_command := l_command
        this.f_treeNode := l_treeNode
        return this
    }
    jinit_MyCanvasEventSource_3(l_command, l_angle, l_treeNode) {
        this.jinit_JObject_0()
        this.initFields_MyCanvasEventSource()
        this.f_command := l_command
        this.f_treeNode := l_treeNode
        this.setAngle_1(l_angle)
        return this
    }
    getCommand_0() {
        return this.f_command
    }
    getTreeNode_0() {
        return this.f_treeNode
    }
    getAngle_0() {
        return this.f_angle
    }
    setAngle_1(l_angle) {
        this.f_angle := l_angle
    }
}


