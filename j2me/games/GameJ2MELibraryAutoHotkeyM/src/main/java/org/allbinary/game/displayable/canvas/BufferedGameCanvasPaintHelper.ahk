; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class BufferedGameCanvasPaintHelper extends ProcessPaintable {
    f_gameCanvas := JNull
    f_offScreenImage := JNull
    f_previousImage := JNull
    f_circularIndexUtil := JNull
    f_drawCircularIndexUtil := JNull
    f_anchor := 0
    static f_MAX_IMAGES := 4

    initFields_BufferedGameCanvasPaintHelper() {
        this.f_gameCanvas := NullCanvas.f_NULL_CANVAS
        this.f_offScreenImage := JR.newArray(BufferedGameCanvasPaintHelper.f_MAX_IMAGES, JNull)
        this.f_previousImage := NullImage.f_NULL_IMAGE
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(BufferedGameCanvasPaintHelper.f_MAX_IMAGES)
        this.f_drawCircularIndexUtil := CircularIndexUtil.createInstanceAt_2(JR.i32(BufferedGameCanvasPaintHelper.f_MAX_IMAGES - 1), BufferedGameCanvasPaintHelper.f_MAX_IMAGES)
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_BufferedGameCanvasPaintHelper_1(l_gameCanvas) {
        this.jinit_ProcessPaintable_0()
        this.initFields_BufferedGameCanvasPaintHelper()
        throw JR.throwable(Exception().jinit_Exception_1("No Longer Used"))
    }
    process_0() {
        l_myCanvas := (this.f_gameCanvas)
        l_myCanvas.draw_1(this.f_offScreenImage[this.f_circularIndexUtil.getIndex_0() + 1].getGraphics_0())
        this.f_circularIndexUtil.next_0()
        this.f_drawCircularIndexUtil.next_0()
    }
    paint_1(l_graphics) {
        this.f_previousImage := this.f_offScreenImage[this.f_drawCircularIndexUtil.getIndex_0() + 1]
        l_graphics.drawImage_4(this.f_previousImage, 0, 0, this.f_anchor)
    }
}


