; Generated Code Do Not Modify
; package org.allbinary.canvas

class RunnableCanvasRefreshHelper extends Processor {
    f_runnableCanvas := JNull

    initFields_RunnableCanvasRefreshHelper() {
    }
    jinit_RunnableCanvasRefreshHelper_1(l_runnableCanvas) {
        this.jinit_Processor_0()
        this.initFields_RunnableCanvasRefreshHelper()
        this.f_runnableCanvas := l_runnableCanvas
        return this
    }
    process_0() {
        this.f_runnableCanvas.repaint_0()
    }
}


