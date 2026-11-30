; Generated Code Do Not Modify
; package org.allbinary.android.view

class ViewWrapper extends BaseViewWrapper {
    f_view := JNull

    initFields_ViewWrapper() {
    }
    jinit_ViewWrapper_1(l_view) {
        this.jinit_BaseViewWrapper_0()
        this.initFields_ViewWrapper()
        this.f_view := l_view
        return this
    }
    invalidate_0() {
        this.f_view.invalidate_0()
    }
    postInvalidate_0() {
        this.f_view.postInvalidate_0()
    }
}


