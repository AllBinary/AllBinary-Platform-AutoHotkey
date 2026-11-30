; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class DemoCanvasProgressUtil extends JObject {

    initFields_DemoCanvasProgressUtil() {
    }

    jinit_DemoCanvasProgressUtil_0() {
        this.jinit_JObject_0()
        this.initFields_DemoCanvasProgressUtil()
        return this
    }
    static showProgress_1(l_demoCanvas) {
        DemoCanvasProgressUtil.showProgressOptionallyInTheBackground_2(l_demoCanvas, false)
    }
    static showProgressOptionallyInTheBackground_2(l_demoCanvas, l_background) {
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_progressCanvas.startBackground_1(l_background)
        l_paintableArray := JR.newArray(2, JNull)
        l_paintableArray[1] := l_progressCanvas
        l_paintableArray[2] := l_demoCanvas.getDefaultPaintableInterface_0()
        l_demoCanvas.setDefaultPaintableInterface_1(PaintableComposite().jinit_PaintableComposite_1(l_paintableArray))
        l_demoCanvas.setPaintableInterface_1(l_demoCanvas.getDefaultPaintableInterface_0())
    }
}


