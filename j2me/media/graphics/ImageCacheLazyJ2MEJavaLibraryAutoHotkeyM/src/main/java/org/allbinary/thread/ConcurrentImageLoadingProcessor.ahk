; Generated Code Do Not Modify
; package org.allbinary.thread

class ConcurrentImageLoadingProcessor extends BaseImageLoadingProcessor {
    f_logUtil := JNull
    f_runnable := JNull

    initFields_ConcurrentImageLoadingProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ConcurrentImageLoadingProcessor_1(l_imageCache) {
        this.jinit_BaseImageLoadingProcessor_0()
        this.initFields_ConcurrentImageLoadingProcessor()
        this.f_runnable := ConcurrentImageLoadingProcessor_ImageCacheRunnable().jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_1(l_imageCache)
        return this
    }
    runTask_0() {
        if ((!this.f_runnable.isRunning_0())) {
            ImageThreadPool.getInstance_0().runTask_1(this.f_runnable)
        }
    }
}

class ConcurrentImageLoadingProcessor_ImageCacheRunnable extends ABRunnable {
    f_imageCache := JNull

    initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable() {
    }
        jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_1(l_imageCache) {
            this.jinit_ABRunnable_0()
            this.initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable()
            this.f_imageCache := l_imageCache
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            try {
                this.setRunning_1(true)
                this.f_imageCache.waitForLoadNow_0()
                this.f_imageCache.loadImages_0()
                this.f_imageCache.loadRemainingAnimations_0()
                this.setRunning_1(false)
                l_progressCanvas := ProgressCanvasFactory.getInstance_0()
                if ((!l_progressCanvas.f_inProgress)) {
                    l_progressCanvas.endFromInitialLazyLoadingComplete_0()
                }
            } catch Any as jcaughtN81489e {
                jcaughtN81489 := JR.caught(jcaughtN81489e)
                if (JR.instanceOf(jcaughtN81489, "Exception")) {
                    l_e := jcaughtN81489
                this.setRunning_1(false)
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN81489
                }
            }
        }
}


