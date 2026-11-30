; Generated Code Do Not Modify
; package org.allbinary.vector

class VectorInfo extends JObject {
    f_width := 0
    f_height := 0
    f_points := JNull
    f_totalFrames := 0

    initFields_VectorInfo() {
    }
    jinit_VectorInfo_4(l_width, l_height, l_points, l_totalFrames) {
        this.jinit_JObject_0()
        this.initFields_VectorInfo()
        this.f_width := l_width
        this.f_height := l_height
        this.f_points := l_points
        this.f_totalFrames := l_totalFrames
        return this
    }
    getWidth_0() {
        return this.f_width
    }
    setWidth_1(l_width) {
        this.f_width := l_width
    }
    getHeight_0() {
        return this.f_height
    }
    setHeight_1(l_height) {
        this.f_height := l_height
    }
    getPoints_0() {
        return this.f_points
    }
    setPoints_1(l_points) {
        this.f_points := l_points
    }
    getTotalFrames_0() {
        return this.f_totalFrames
    }
    setTotalFrames_1(l_totalFrames) {
        this.f_totalFrames := l_totalFrames
    }
}


