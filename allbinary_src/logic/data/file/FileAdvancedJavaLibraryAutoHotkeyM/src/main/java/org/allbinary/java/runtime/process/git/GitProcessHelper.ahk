; Generated Code Do Not Modify
; package org.allbinary.java.runtime.process.git

class GitProcessHelper extends JObject {
    f_trackedStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GitProcessHelper")
            return
        GitProcessHelper.f_instance := GitProcessHelper().jinit_GitProcessHelper_0()
    }

    initFields_GitProcessHelper() {
        this.f_trackedStrings := TrackedStrings.getInstance_0()
    }
    static getInstance_0() {
        return GitProcessHelper.f_instance
    }
    jinit_GitProcessHelper_0() {
        this.jinit_JObject_0()
        this.initFields_GitProcessHelper()
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_THIS_IS_SLOW := "This is slow consider path exclusion instead"
        l_logUtil.putF_3(l_THIS_IS_SLOW, this, l_commonStrings.f_CONSTRUCTOR)
        return this
    }
    trackedFiles_2(l_rootAsString, l_pathspec) {
        return this.trackedFiles_3(l_rootAsString, l_pathspec, ".java")
    }
    trackedFiles_3(l_rootAsString, l_pathspec, l_suffix) {
        l_process := ProcessBuilder().jinit_ProcessBuilder_7(this.f_trackedStrings.f_GIT_COMMAND, this.f_trackedStrings.f_CHANGE_DIRECTORY_OPTION, l_rootAsString, this.f_trackedStrings.f_LIST_FILES_COMMAND, this.f_trackedStrings.f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, this.f_trackedStrings.f_PATHSPEC_SEPARATOR, l_pathspec).redirectError_1(ProcessBuilder.f_Redirect.f_INHERIT).start_0()
        l_output := l_process.getInputStream_0().readAllBytes_0()
        l_exitCode := l_process.waitFor_0()
        if ((l_exitCode != 0)) {
            throw JR.throwable(IllegalStateException().jinit_IllegalStateException_1(StringMaker().jinit_StringMaker_0().append_1("git ls-files failed for ").append_1(l_rootAsString).append_1(" with exit code ").appendint_1(l_exitCode).toString_0()))
        }
        l_files := ArrayList().jinit_ArrayList_0()
        l_start := 0
        l_relativePath := JNull
        l_index := 0
        jforN78435 := true
        while ((jforN78435 ? (jforN78435 := false, true) : (l_index++, true)) && ((l_index < l_output.Length))) {
            if ((l_output[l_index + 1] == 0)) {
                l_relativePath := JString.newString_4(l_output, l_start, JR.i32(l_index - l_start), StandardCharsets.f_UTF_8)
                if (l_relativePath.endsWith_1(l_suffix)) {
                    l_files.add_1(l_relativePath)
                }
                l_start := JR.i32(l_index + 1)
            }
        }
        return l_files
    }
    isTracked_1(l_file) {
        try {
            l_nativeFile := AbFileNativeUtil.get_1(l_file)
            l_parentFile := l_nativeFile.getParentFile_0()
            l_process := ProcessBuilder().jinit_ProcessBuilder_7(this.f_trackedStrings.f_GIT_COMMAND, this.f_trackedStrings.f_CHANGE_DIRECTORY_OPTION, l_parentFile.getPath_0(), this.f_trackedStrings.f_LIST_FILES_COMMAND, this.f_trackedStrings.f_ERROR_UNMATCH_OPTION, this.f_trackedStrings.f_PATHSPEC_SEPARATOR, l_nativeFile.getName_0()).redirectErrorStream_1(true).start_0()
            l_process.getInputStream_0().readAllBytes_0()
            return (JR.eq(l_process.waitFor_0(), 0))
        } catch Any as jcaughtN78893e {
            jcaughtN78893 := JR.caught(jcaughtN78893e)
            if (JR.instanceOf(jcaughtN78893, "Exception")) {
                l_e := jcaughtN78893
            return false
            } else {
                throw jcaughtN78893
            }
        }
    }
}


