; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class PathData extends JObject {
    f_OFFSET := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PathData")
            return
        PathData.f_instance := PathData().jinit_PathData_0()
    }

    initFields_PathData() {
        this.f_OFFSET := 400
    }

    jinit_PathData_0() {
        this.jinit_JObject_0()
        this.initFields_PathData()
        return this
    }
    static getInstance_0() {
        return PathData.f_instance
    }
}


