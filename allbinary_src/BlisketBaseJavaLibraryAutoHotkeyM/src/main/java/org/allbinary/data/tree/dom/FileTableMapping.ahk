; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class FileTableMapping extends JObject {
    static jinterfaces := " TableMappingInterface "
    f_file := JNull

    initFields_FileTableMapping() {
    }
    jinit_FileTableMapping_1(l_file) {
        this.jinit_JObject_0()
        this.initFields_FileTableMapping()
        this.f_file := l_file
        return this
    }
    getKey_0() {
        return this.f_file.getPath_0()
    }
    toVector_0() {
        l_filePropertyVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_filePropertyVector.add_1(this.f_file.getAbsolutePath_0())
        l_filePropertyVector.add_1(this.f_file.getCanonicalPath_0())
        l_filePropertyVector.add_1(this.f_file.getName_0())
        l_filePropertyVector.add_1(this.f_file.getParent_0())
        l_filePropertyVector.add_1(this.f_file.getPath_0())
        return l_filePropertyVector
    }
    toHashMap_0() {
        l_filePropertyHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_pathData := AbPathData.getInstance_0()
        l_pathUtil := PathUtil.getInstance_0()
        l_rootFileName := l_pathData.getNameFromPath_1(l_pathUtil.getWithoutExtension_1(this.f_file.getPath_0()))
        l_fileData := FileData.getInstance_0()
        l_filePropertyHashMap.put_2(l_fileData.f_ROOT_NAME, l_rootFileName)
        l_filePropertyHashMap.put_2(l_fileData.f_ISFILE, Boolean.valueOf_1(this.f_file.isFile_0()).toString_0())
        l_filePropertyHashMap.put_2(l_fileData.f_ISDIRECTORY, Boolean.valueOf_1(this.f_file.isDirectory_0()).toString_0())
        l_filePropertyHashMap.put_2(l_fileData.f_ISHIDDEN, Boolean.valueOf_1(this.f_file.isHidden_0()).toString_0())
        l_filePropertyHashMap.put_2(l_fileData.f_ISABSOLUTE, Boolean.valueOf_1(this.f_file.isAbsolute_0()).toString_0())
        l_filePropertyHashMap.put_2(l_fileData.f_ABSOLUTE_PATH, this.f_file.getAbsolutePath_0())
        l_filePropertyHashMap.put_2(l_fileData.f_CANONICAL_PATH, this.f_file.getCanonicalPath_0())
        l_filePropertyHashMap.put_2(l_fileData.f_NAME, this.f_file.getName_0())
        l_filePropertyHashMap.put_2(l_fileData.f_PARENT, this.f_file.getParent_0())
        l_filePropertyHashMap.put_2(l_fileData.f_PATH, this.f_file.getPath_0())
        return l_filePropertyHashMap
    }
}


