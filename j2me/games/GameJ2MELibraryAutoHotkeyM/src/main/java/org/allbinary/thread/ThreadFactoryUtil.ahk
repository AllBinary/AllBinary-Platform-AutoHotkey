; Generated Code Do Not Modify
; package org.allbinary.thread

class ThreadFactoryUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ThreadFactoryUtil")
            return
        ThreadFactoryUtil.f_instance := ThreadFactoryUtil().jinit_ThreadFactoryUtil_0()
    }

    initFields_ThreadFactoryUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_ThreadFactoryUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ThreadFactoryUtil()
        return this
    }
    static getInstance_0() {
        return ThreadFactoryUtil.f_instance
    }
    getInstanceGameCanvasRunnable_1(l_runnable) {
        return this.getInstanceType_2(l_runnable, l_runnable.getType_0())
    }
    getInstanceForRunnable_1(l_runnable) {
        return this.getInstanceType_2(l_runnable, l_runnable.getType_0())
    }
    getInstanceType_2(l_runnable, l_type) {
        l_commonStrings := CommonStrings.getInstance_0()
        if (J2MEUtil.isHTML_0()) {
            if (((l_type == DemoCanvas.f_TYPE) || (l_type == AllBinaryGameCanvas.f_TYPE))) {
                l_demoGameSingleThreadStartRunnable := RunnableCanvasSingleThreadStartRunnable().jinit_RunnableCanvasSingleThreadStartRunnable_1(l_runnable)
                PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ").append_1(StringUtil.getInstance_0().toString_1(l_runnable)).toString_0(), this, l_commonStrings.f_CONSTRUCTOR)
                l_primaryThreadPool := PrimaryThreadPool.getInstance_0()
                l_primaryThreadPool.runTask_1(l_demoGameSingleThreadStartRunnable)
            } else {
                PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("Using Pseudo Thread for Runnable under PlayN/HTML5: ").append_1(StringUtil.getInstance_0().toString_1(l_runnable)).toString_0(), this, l_commonStrings.f_CONSTRUCTOR)
                l_primaryThreadPool := PrimaryThreadPool.getInstance_0()
                l_primaryThreadPool.runTask_1(l_runnable)
            }
        }
        l_thread := JThread().jinit_JThread_2(l_runnable, l_runnable.toString_0())
        this.f_logUtil.putF_3(l_thread.toString_0(), this, l_commonStrings.f_CONSTRUCTOR)
        return l_thread
    }
    start_1(l_thread) {
        l_thread.start_0()
    }
}


