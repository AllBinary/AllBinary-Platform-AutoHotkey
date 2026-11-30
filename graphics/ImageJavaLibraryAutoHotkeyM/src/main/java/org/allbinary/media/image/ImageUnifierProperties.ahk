; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageUnifierProperties extends JObject {
    f_rows := JNull
    f_columns := JNull
    f_imageUnifierCell := JNull

    initFields_ImageUnifierProperties() {
    }
    jinit_ImageUnifierProperties_0() {
        this.jinit_JObject_0()
        this.initFields_ImageUnifierProperties()
        return this
    }
    getWidth_0() {
        return JR.i32(this.getColumns_0().intValue_0() * this.getImageUnifierCell_0().getWidth_0().intValue_0())
    }
    getHeight_0() {
        return JR.i32(this.getRows_0().intValue_0() * this.getImageUnifierCell_0().getHeight_0().intValue_0())
    }
    getRows_0() {
        return this.f_rows
    }
    setRows_1(l_rows) {
        this.f_rows := l_rows
    }
    getColumns_0() {
        return this.f_columns
    }
    setColumns_1(l_columns) {
        this.f_columns := l_columns
    }
    getImageUnifierCell_0() {
        return this.f_imageUnifierCell
    }
    setImageUnifierCell_1(l_imageUnifierCell) {
        this.f_imageUnifierCell := l_imageUnifierCell
    }
}


