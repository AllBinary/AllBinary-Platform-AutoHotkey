; Generated Code Do Not Modify
; package org.allbinary.android

class ViewSwapper extends JObject {
    f_rootViewId := 0
    f_activity := JNull
    f_currentMainViewId := 0
    f_mainViewArray := JNull
    f_topViewArray := JNull
    static f_NULL_VIEW_ARRAY := JNull

    static __New() {
        if (this.Prototype.__Class != "ViewSwapper")
            return
        ViewSwapper.f_NULL_VIEW_ARRAY := JR.newArray(0, JNull)
    }

    initFields_ViewSwapper() {
        this.f_currentMainViewId := JR.i32(-(1))
        this.f_mainViewArray := ViewSwapper.f_NULL_VIEW_ARRAY
        this.f_topViewArray := ViewSwapper.f_NULL_VIEW_ARRAY
    }
    jinit_ViewSwapper_2(l_activity, l_rootViewId) {
        this.jinit_JObject_0()
        this.initFields_ViewSwapper()
        this.f_activity := l_activity
        this.f_rootViewId := l_rootViewId
        return this
    }
    setMainViews_1(l_viewArray) {
        this.f_mainViewArray := l_viewArray
    }
    setTopViewArray_1(l_topViewArray) {
        this.f_topViewArray := l_topViewArray
    }
    setMainView_1(l_id) {
        l_viewGroup := this.f_activity.findViewById_1(this.f_rootViewId)
        if ((l_id != this.f_currentMainViewId)) {
            l_index := 0
            jforN66405 := true
            while ((jforN66405 ? (jforN66405 := false, true) : (l_index++, true)) && ((l_index < this.f_topViewArray.Length))) {
                l_viewGroup.removeView_1(this.f_topViewArray[l_index + 1])
            }
            l_index := 0
            jforN66536 := true
            while ((jforN66536 ? (jforN66536 := false, true) : (l_index++, true)) && ((l_index < this.f_mainViewArray.Length))) {
                if ((!JR.eq(l_id, this.f_mainViewArray[l_index + 1].getId_0()))) {
                    l_viewGroup.removeView_1(this.f_mainViewArray[l_index + 1])
                }
            }
            l_index := 0
            jforN66722 := true
            while ((jforN66722 ? (jforN66722 := false, true) : (l_index++, true)) && ((l_index < this.f_mainViewArray.Length))) {
                if ((JR.eq(l_id, this.f_mainViewArray[l_index + 1].getId_0()))) {
                    l_viewGroup.addView_1(this.f_mainViewArray[l_index + 1])
                    this.f_currentMainViewId := l_id
                }
            }
            l_index := 0
            jforN66936 := true
            while ((jforN66936 ? (jforN66936 := false, true) : (l_index++, true)) && ((l_index < this.f_topViewArray.Length))) {
                l_viewGroup.addView_1(this.f_topViewArray[l_index + 1])
            }
        }
    }
}


