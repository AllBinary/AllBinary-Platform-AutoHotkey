; Generated Code Do Not Modify
; package org.allbinary.logic.io

class BufferedWriterUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_commonLabels := JNull
    f_REMOVING_OLD := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BufferedWriterUtil")
            return
        BufferedWriterUtil.f_instance := BufferedWriterUtil().jinit_BufferedWriterUtil_0()
    }

    initFields_BufferedWriterUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_commonLabels := CommonLabels.getInstance_0()
        this.f_REMOVING_OLD := "Remove old for overwriting: "
    }

    jinit_BufferedWriterUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BufferedWriterUtil()
        return this
    }
    static getInstance_0() {
        return BufferedWriterUtil.f_instance
    }
    overwrite_2_String_String(l_path, l_data) {
        l_abFile := AbFile.createAbFile_1(l_path)
        if (l_abFile.exists_0()) {
            this.f_logUtil.putF_3((this.f_REMOVING_OLD . l_path), this, this.f_commonStrings.f_CREATE)
            l_abFile.delete_0()
        } else {
            l_name := AbPathData.getInstance_0().removeNameFromPath_1(l_path)
            l_abFileDirectory := AbFile.createAbFile_1(l_name)
            if (l_abFileDirectory.exists_0()) {
            } else {
                l_stringBuilder := StringMaker().jinit_StringMaker_0()
                this.f_logUtil.putF_3(l_stringBuilder.append_1(this.f_commonStrings.f_CREATE).append_1(this.f_commonLabels.f_COLON_SEP).append_1(l_name).toString_0(), this, this.f_commonStrings.f_CREATE)
                l_result := l_abFileDirectory.mkdirs_0()
                l_stringBuilder.delete_2(0, l_stringBuilder.length_0())
                this.f_logUtil.putF_3(l_stringBuilder.append_1(this.f_commonLabels.f_RESULT_).appendboolean_1(l_result).toString_0(), this, this.f_commonStrings.f_CREATE)
            }
        }
        this.write_2(l_abFile, l_data)
    }
    overwrite_2_AbFile_String(l_abFile, l_data) {
        if (l_abFile.exists_0()) {
            this.f_logUtil.putF_3((this.f_REMOVING_OLD . l_abFile.getPath_0()), this, this.f_commonStrings.f_CREATE)
            l_abFile.delete_0()
        } else {
            l_name := AbPathData.getInstance_0().removeNameFromPath_1(l_abFile.getAbsolutePath_0())
            l_abFileDirectory := AbFile.createAbFile_1(l_name)
            if (l_abFileDirectory.exists_0()) {
            } else {
                l_stringBuilder := StringMaker().jinit_StringMaker_0()
                this.f_logUtil.putF_3(l_stringBuilder.append_1(this.f_commonStrings.f_CREATE).append_1(this.f_commonLabels.f_COLON_SEP).append_1(l_name).toString_0(), this, this.f_commonStrings.f_CREATE)
                l_result := l_abFileDirectory.mkdirs_0()
                l_stringBuilder.delete_2(0, l_stringBuilder.length_0())
                this.f_logUtil.putF_3(l_stringBuilder.append_1(this.f_commonLabels.f_RESULT_).appendboolean_1(l_result).toString_0(), this, this.f_commonStrings.f_CREATE)
            }
        }
        this.write_2(l_abFile, l_data)
    }
    write_2(l_abFile, l_data) {
        l_fileOut := BufferedWriter().jinit_BufferedWriter_1(FileWriter().jinit_FileWriter_1(AbFileNativeUtil.get_1(l_abFile)))
        l_fileOut.write_3(l_data, 0, l_data.length_0())
        l_fileOut.newLine_0()
        l_fileOut.flush_0()
    }
    overwrite_2(a1, a2) {
        if (JR.isStr(a1) && JR.isStr(a2))
            return this.overwrite_2_String_String(a1, a2)
        if (JR.isA(a1, "AbFile") && JR.isStr(a2))
            return this.overwrite_2_AbFile_String(a1, a2)
        return this.overwrite_2_String_String(a1, a2)
    }
}


