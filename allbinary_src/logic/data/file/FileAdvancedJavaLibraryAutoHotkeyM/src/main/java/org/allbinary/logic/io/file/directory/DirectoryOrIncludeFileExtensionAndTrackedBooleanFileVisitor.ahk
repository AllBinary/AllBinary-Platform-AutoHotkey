; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.directory

class DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor extends IncludeFileExtensionsBooleanFileVisitor {
    f_trackedStrings := JNull
    f_gitProcessHelper := JNull
    f_includesString := JNull

    initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor() {
        this.f_trackedStrings := TrackedStrings.getInstance_0()
        this.f_gitProcessHelper := GitProcessHelper.getInstance_0()
    }
    jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(l_filterStringBasicArrayList) {
        this.jinit_IncludeFileExtensionsBooleanFileVisitor_1(l_filterStringBasicArrayList)
        this.initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
        this.f_includesString := JNull
        return this
    }
    jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_2(l_filterStringBasicArrayList, l_includesString) {
        this.jinit_IncludeFileExtensionsBooleanFileVisitor_1(l_filterStringBasicArrayList)
        this.initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
        this.f_includesString := l_includesString
        return this
    }
    visit_1_AbFile(l_file) {
        if (l_file.isDirectory_0()) {
            return true
        }
        if (((this.f_includesString == JNull) || (l_file.getAbsolutePath_0().indexOf_1(this.f_includesString) >= 0))) {
            return super.visit_1_AbFile(l_file)
        } else {
            return false
        }
    }
    visit_2(l_file, l_fileNameString) {
        l_filePath := l_file.getPath_0()
        if (super.visit_2(l_file, l_fileNameString)) {
            if ((!(((l_filePath.contains_1(this.f_trackedStrings.f_APPLICATION) || l_filePath.contains_1(this.f_trackedStrings.f_APP)) || l_filePath.contains_1(this.f_trackedStrings.f_HTML_TEMP))))) {
                if ((!((l_filePath.contains_1(this.f_trackedStrings.f_TARGET_PATH_WINDOWS) || l_filePath.contains_1(this.f_trackedStrings.f_TARGET_PATH_UNIX))))) {
                    if (this.f_gitProcessHelper.isTracked_1(l_file)) {
                        return true
                    } else {
                    }
                } else {
                }
            } else {
            }
        }
        return false
    }
    static main_1(l_args) {
        l_commonFileStrings := CommonDataFileStrings.getInstance_0()
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_list.add_1(l_commonFileStrings.f_JAVA)
        l_filePath := "G:\mnt\bc\mydev\games\ZeptoRacer\platform\j2se\ZeptoRacerStaticPathsJ2SEM\target\dependency\org\allbinary\logic\system\security\licensing\ZeptoRacerPCClientInformation.java"
        l_result := DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(l_list).visit_1(AbFile.createAbFileFromRawPath_1(l_filePath))
        System.f_out.println_1(((l_filePath . " is Tracked: ") . JR.boolString(l_result)))
    }
    visit_1_Any(a1) {
        return JR.superCall(IncludeFileExtensionsBooleanFileVisitor, this, "visit_1_Any", "visit_1", a1)
    }
    visit_1(a1) {
        if (JR.isA(a1, "AbFile"))
            return this.visit_1_AbFile(a1)
        return this.visit_1_Any(a1)
    }
}


