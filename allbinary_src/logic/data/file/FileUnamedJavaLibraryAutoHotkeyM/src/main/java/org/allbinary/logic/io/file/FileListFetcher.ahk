; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class FileListFetcher extends JObject {
    f_subDirectory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FileListFetcher")
            return
        FileListFetcher.f_instance := FileListFetcher().jinit_FileListFetcher_0()
    }

    initFields_FileListFetcher() {
        this.f_subDirectory := SubDirectory.getInstance_0()
    }

    jinit_FileListFetcher_0() {
        this.jinit_JObject_0()
        this.initFields_FileListFetcher()
        return this
    }
    static getInstance_0() {
        return FileListFetcher.f_instance
    }
    getFiles_1(l_path) {
        try {
            l_files := this.f_subDirectory.search_1(AbFile.createAbFile_1(l_path))
            return l_files
        } catch Any as jcaughtN68936e {
            jcaughtN68936 := JR.caught(jcaughtN68936e)
            if (JR.instanceOf(jcaughtN68936, "Exception")) {
                l_e := jcaughtN68936
            l_e.printStackTrace_0()
            System.f_out.println_1(((("Error: " . JR.str(l_e)) . "`nMsg: ") . l_e.getMessage_0()))
            } else {
                throw jcaughtN68936
            }
        }
        return JNull
    }
    getFiles_2_String_StringA(l_path, l_includeExtensions) {
        try {
            l_includeExtensionBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_size := l_includeExtensions.Length
            l_index := 0
            jforN69329 := true
            while ((jforN69329 ? (jforN69329 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_includeExtensionBasicArrayList.add_1(l_includeExtensions[l_index + 1])
            }
            l_visitorFileFilter := VisitorFileFilter().jinit_VisitorFileFilter_1(DirectoryOrIncludeFileExtensionBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(l_includeExtensionBasicArrayList))
            l_files := this.f_subDirectory.search_2(l_visitorFileFilter, AbFile.createAbFile_1(l_path))
            return l_files
        } catch Any as jcaughtN69229e {
            jcaughtN69229 := JR.caught(jcaughtN69229e)
            if (JR.instanceOf(jcaughtN69229, "Exception")) {
                l_e := jcaughtN69229
            l_e.printStackTrace_0()
            System.f_out.println_1(((("Error: " . JR.str(l_e)) . "`nMsg: ") . l_e.getMessage_0()))
            } else {
                throw jcaughtN69229
            }
        }
        return JNull
    }
    getFiles_2_String_String(l_path, l_includeExtension) {
        try {
            l_includeExtensionBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_includeExtensionBasicArrayList.add_1(l_includeExtension)
            l_visitorFileFilter := VisitorFileFilter().jinit_VisitorFileFilter_1(DirectoryOrIncludeFileExtensionBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(l_includeExtensionBasicArrayList))
            l_files := this.f_subDirectory.search_2(l_visitorFileFilter, AbFile.createAbFile_1(l_path))
            return l_files
        } catch Any as jcaughtN69847e {
            jcaughtN69847 := JR.caught(jcaughtN69847e)
            if (JR.instanceOf(jcaughtN69847, "Exception")) {
                l_e := jcaughtN69847
            l_e.printStackTrace_0()
            System.f_out.println_1(((("Error: " . JR.str(l_e)) . "`nMsg: ") . l_e.getMessage_0()))
            } else {
                throw jcaughtN69847
            }
        }
        return JNull
    }
    getFiles_3(l_path, l_pathIncludes, l_includeExtension) {
        try {
            l_includeExtensionBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_includeExtensionBasicArrayList.add_1(l_includeExtension)
            l_visitorFileFilter := VisitorFileFilter().jinit_VisitorFileFilter_1(DirectoryOrIncludeFileExtensionBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2(l_includeExtensionBasicArrayList, l_pathIncludes))
            l_files := this.f_subDirectory.search_2(l_visitorFileFilter, AbFile.createAbFile_1(l_path))
            return l_files
        } catch Any as jcaughtN70328e {
            jcaughtN70328 := JR.caught(jcaughtN70328e)
            if (JR.instanceOf(jcaughtN70328, "Exception")) {
                l_e := jcaughtN70328
            l_e.printStackTrace_0()
            System.f_out.println_1(((("Error: " . JR.str(l_e)) . "`nMsg: ") . l_e.getMessage_0()))
            } else {
                throw jcaughtN70328
            }
        }
        return JNull
    }
    getTrackedFiles_2_String_StringA(l_path, l_includeExtensions) {
        try {
            l_includeExtensionBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_size := l_includeExtensions.Length
            l_index := 0
            jforN70941 := true
            while ((jforN70941 ? (jforN70941 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_includeExtensionBasicArrayList.add_1(l_includeExtensions[l_index + 1])
            }
            l_visitorFileFilter := VisitorFileFilter().jinit_VisitorFileFilter_1(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(l_includeExtensionBasicArrayList))
            l_files := this.f_subDirectory.search_2(l_visitorFileFilter, AbFile.createAbFile_1(l_path))
            return l_files
        } catch Any as jcaughtN70841e {
            jcaughtN70841 := JR.caught(jcaughtN70841e)
            if (JR.instanceOf(jcaughtN70841, "Exception")) {
                l_e := jcaughtN70841
            l_e.printStackTrace_0()
            System.f_out.println_1(((("Error: " . JR.str(l_e)) . "`nMsg: ") . l_e.getMessage_0()))
            } else {
                throw jcaughtN70841
            }
        }
        return JNull
    }
    getTrackedFiles_2_String_String(l_path, l_includeExtension) {
        try {
            l_includeExtensionBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_includeExtensionBasicArrayList.add_1(l_includeExtension)
            l_visitorFileFilter := VisitorFileFilter().jinit_VisitorFileFilter_1(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(l_includeExtensionBasicArrayList))
            l_files := this.f_subDirectory.search_2(l_visitorFileFilter, AbFile.createAbFile_1(l_path))
            return l_files
        } catch Any as jcaughtN71459e {
            jcaughtN71459 := JR.caught(jcaughtN71459e)
            if (JR.instanceOf(jcaughtN71459, "Exception")) {
                l_e := jcaughtN71459
            l_e.printStackTrace_0()
            System.f_out.println_1(((("Error: " . JR.str(l_e)) . "`nMsg: ") . l_e.getMessage_0()))
            } else {
                throw jcaughtN71459
            }
        }
        return JNull
    }
    getDirectories_1(l_path) {
        try {
            l_visitorFileFilter := VisitorFileFilter().jinit_VisitorFileFilter_1(DirectoryBooleanFileVisitor().jinit_DirectoryBooleanFileVisitor_0())
            l_files := this.f_subDirectory.search_2(l_visitorFileFilter, AbFile.createAbFile_1(l_path))
            return l_files
        } catch Any as jcaughtN71940e {
            jcaughtN71940 := JR.caught(jcaughtN71940e)
            if (JR.instanceOf(jcaughtN71940, "Exception")) {
                l_e := jcaughtN71940
            l_e.printStackTrace_0()
            System.f_out.println_1(((("Error: " . JR.str(l_e)) . "`nMsg: ") . l_e.getMessage_0()))
            } else {
                throw jcaughtN71940
            }
        }
        return JNull
    }
    getFiles_2(a1, a2) {
        if (JR.isStr(a1) && JR.isStr(a2))
            return this.getFiles_2_String_String(a1, a2)
        if (JR.isStr(a1) && JR.isArr(a2))
            return this.getFiles_2_String_StringA(a1, a2)
        return this.getFiles_2_String_String(a1, a2)
    }
    getTrackedFiles_2(a1, a2) {
        if (JR.isStr(a1) && JR.isStr(a2))
            return this.getTrackedFiles_2_String_String(a1, a2)
        if (JR.isStr(a1) && JR.isArr(a2))
            return this.getTrackedFiles_2_String_StringA(a1, a2)
        return this.getTrackedFiles_2_String_String(a1, a2)
    }
}


