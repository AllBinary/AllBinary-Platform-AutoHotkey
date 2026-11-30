; Generated Code Do Not Modify
; package org.allbinary.logic.io.path

class AbFilePath extends AbPath {

    initFields_AbFilePath() {
    }
    jinit_AbFilePath_1(l_aPath) {
        this.jinit_AbPath_2(StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.initFields_AbFilePath()
        l_pathData := AbPathData.getInstance_0()
        l_abPathUtil := PathUtil.getInstance_0()
        this.f_schema := this.getSchema_1(l_aPath)
        this.setName_1(l_pathData.getNameFromPath_1(l_aPath))
        this.setPath_1(l_abPathUtil.adjust_1(this.getPathFromPath_1(l_abPathUtil.removeNameFromPath_1(l_aPath).toString_0())))
        return this
    }
}


