; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.directory

class SubDirectory extends JObject {
    f_directory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SubDirectory")
            return
        SubDirectory.f_instance := SubDirectory().jinit_SubDirectory_0()
    }

    initFields_SubDirectory() {
        this.f_directory := Directory.getInstance_0()
    }
    static getInstance_0() {
        return SubDirectory.f_instance
    }
    jinit_SubDirectory_0() {
        this.jinit_JObject_0()
        this.initFields_SubDirectory()
        return this
    }
    search_2_FileFilter_AbFile(l_fileFilter, l_file) {
        return this.f_directory.search_3(l_fileFilter, l_file, true)
    }
    search_1(l_file) {
        return this.f_directory.search_2(l_file, true)
    }
    search_2_String_AbFile(l_searchValue, l_file) {
        return this.f_directory.search_3(l_searchValue, l_file, true)
    }
    search_2_int_AbFile(l_level, l_file) {
        return this.f_directory.search_3(l_level, l_file, true)
    }
    static toString_1(l_files) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_NEW_LINE := CommonSeps.getInstance_0().f_NEW_LINE
        l_size := l_files.size_0()
        l_index := 0
        jforN68577 := true
        while ((jforN68577 ? (jforN68577 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_file := l_files.get_1(l_index)
            l_stringBuffer.append_1(l_file.getPath_0())
            l_stringBuffer.append_1(l_NEW_LINE)
        }
        return l_stringBuffer.toString_0()
    }
    search_2(a1, a2) {
        if (JR.isInt(a1) && JR.isA(a2, "AbFile"))
            return this.search_2_int_AbFile(a1, a2)
        if (JR.isStr(a1) && JR.isA(a2, "AbFile"))
            return this.search_2_String_AbFile(a1, a2)
        if (JR.isA(a1, "FileFilter") && JR.isA(a2, "AbFile"))
            return this.search_2_FileFilter_AbFile(a1, a2)
        return this.search_2_int_AbFile(a1, a2)
    }
}


