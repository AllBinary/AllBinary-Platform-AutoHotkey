; Generated Code Do Not Modify
; package org.allbinary.business.backup

class BlisketBackupFactory extends JObject {
    f_logUtil := JNull
    f_stringUtil := JNull
    f_commonStrings := JNull
    f_directory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BlisketBackupFactory")
            return
        BlisketBackupFactory.f_instance := BlisketBackupFactory().jinit_BlisketBackupFactory_0()
    }

    initFields_BlisketBackupFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_directory := Directory.getInstance_0()
    }

    jinit_BlisketBackupFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BlisketBackupFactory()
        return this
    }
    static getInstance_0() {
        return BlisketBackupFactory.f_instance
    }
    getFileBasicArrayList_1(l_pathString) {
        l_path := AbPath().jinit_AbPath_2(l_pathString, this.f_stringUtil.f_EMPTY_STRING)
        l_file := AbFile.createAbFileFromAbPath_1(l_path)
        return this.f_directory.search_2(l_file, true)
    }
    backup_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "backup()")
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
            l_stringBuffer.append_1(PATH_GLOBALS.getInstance_0().f_BACKUP_PATH)
            l_backupPath := l_stringBuffer.toString_0()
            l_path := AbPath().jinit_AbPath_2(l_backupPath, this.f_stringUtil.f_EMPTY_STRING)
            l_fileBasicArrayList := this.getFileBasicArrayList_1(l_backupPath)
            this.backup_2(l_fileBasicArrayList, (l_path.toFileSystemString_0() . "backup.zip"))
        } catch Any as jcaughtN74358e {
            jcaughtN74358 := JR.caught(jcaughtN74358e)
            if (JR.instanceOf(jcaughtN74358, "Exception")) {
                l_e := jcaughtN74358
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            } else {
                throw jcaughtN74358
            }
        }
    }
    backupViews_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "backupViews()")
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
            l_stringBuffer.append_1(PATH_GLOBALS.getInstance_0().f_BACKUP_PATH)
            l_backupPath := l_stringBuffer.toString_0()
            l_path := AbPath().jinit_AbPath_2(l_backupPath, this.f_stringUtil.f_EMPTY_STRING)
            l_fileBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_storeFrontsEntity := StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0()
            l_storeFrontNamesBasicArrayList := l_storeFrontsEntity.getStoreFrontNames_0()
            l_size := l_storeFrontNamesBasicArrayList.size_0()
            l_nextStore := JNull
            l_viewsPath := JNull
            l_index := 0
            jforN75451 := true
            while ((jforN75451 ? (jforN75451 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_nextStore := l_storeFrontNamesBasicArrayList.get_1(l_index)
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
                l_stringBuffer.append_1(PATH_GLOBALS.getInstance_0().f_VIEWS_PATH)
                l_stringBuffer.append_1(l_nextStore)
                l_viewsPath := l_stringBuffer.toString_0()
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1("Backup Store Views: ")
                l_stringBuffer.append_1(l_nextStore)
                l_stringBuffer.append_1(" from: ")
                l_stringBuffer.append_1(l_viewsPath)
                PreLogUtil.put_3(l_stringBuffer.toString_0(), this, "backupViews()")
                l_fileBasicArrayList.addAllList_1(this.getFileBasicArrayList_1(l_viewsPath))
            }
            this.backup_2(l_fileBasicArrayList, (l_path.toFileSystemString_0() . "backupViews.zip"))
        } catch Any as jcaughtN74875e {
            jcaughtN74875 := JR.caught(jcaughtN74875e)
            if (JR.instanceOf(jcaughtN74875, "Exception")) {
                l_e := jcaughtN74875
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backupViews()", l_e)
            } else {
                throw jcaughtN74875
            }
        }
    }
    backupResources_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "backupResources()")
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
            l_stringBuffer.append_1(PATH_GLOBALS.getInstance_0().f_BACKUP_PATH)
            l_backupPath := l_stringBuffer.toString_0()
            l_path := AbPath().jinit_AbPath_2(l_backupPath, this.f_stringUtil.f_EMPTY_STRING)
            l_fileBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_storeFrontsEntity := StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0()
            l_storeFrontNamesBasicArrayList := l_storeFrontsEntity.getStoreFrontNames_0()
            l_size := l_storeFrontNamesBasicArrayList.size_0()
            l_nextStore := JNull
            l_storeFrontInterface := JNull
            l_resourcesPath := JNull
            l_index := 0
            jforN76802 := true
            while ((jforN76802 ? (jforN76802 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_nextStore := l_storeFrontNamesBasicArrayList.get_1(l_index)
                l_storeFrontInterface := l_storeFrontsEntity.getStoreFrontInterface_1(l_nextStore)
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
                l_stringBuffer.append_1(l_storeFrontInterface.getCurrentHostNamePath_0())
                l_stringBuffer.append_1(l_storeFrontInterface.getCategoryPath_0())
                l_resourcesPath := l_stringBuffer.toString_0()
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1("Backup Store Resrouces: ")
                l_stringBuffer.append_1(l_nextStore)
                l_stringBuffer.append_1(" from: ")
                l_stringBuffer.append_1(l_resourcesPath)
                PreLogUtil.put_3(l_stringBuffer.toString_0(), this, "backupResources()")
                l_fileBasicArrayList.addAllList_1(this.getFileBasicArrayList_1(l_resourcesPath))
            }
            this.backup_2(l_fileBasicArrayList, (l_path.toFileSystemString_0() . "backupResources.zip"))
        } catch Any as jcaughtN76199e {
            jcaughtN76199 := JR.caught(jcaughtN76199e)
            if (JR.instanceOf(jcaughtN76199, "Exception")) {
                l_e := jcaughtN76199
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backupResources()", l_e)
            } else {
                throw jcaughtN76199
            }
        }
    }
    backupJsps_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "backupJsps()")
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
            l_stringBuffer.append_1(PATH_GLOBALS.getInstance_0().f_BACKUP_PATH)
            l_backupPath := l_stringBuffer.toString_0()
            l_path := AbPath().jinit_AbPath_2(l_backupPath, this.f_stringUtil.f_EMPTY_STRING)
            l_fileBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_storeFrontsEntity := StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0()
            l_storeFrontNamesBasicArrayList := l_storeFrontsEntity.getStoreFrontNames_0()
            l_size := l_storeFrontNamesBasicArrayList.size_0()
            l_nextStore := JNull
            l_index := 0
            jforN78143 := true
            while ((jforN78143 ? (jforN78143 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_nextStore := l_storeFrontNamesBasicArrayList.get_1(l_index)
                PreLogUtil.put_3(("Backup Store Jsps: " . l_nextStore), this, "backupJsps()")
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
                l_stringBuffer.append_1(l_nextStore)
                l_fileBasicArrayList.addAllList_1(this.getFileBasicArrayList_1(l_stringBuffer.toString_0()))
            }
            this.backup_2(l_fileBasicArrayList, (l_path.toFileSystemString_0() . "backupJsps.zip"))
        } catch Any as jcaughtN77594e {
            jcaughtN77594 := JR.caught(jcaughtN77594e)
            if (JR.instanceOf(jcaughtN77594, "Exception")) {
                l_e := jcaughtN77594
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backupJsps()", l_e)
            } else {
                throw jcaughtN77594
            }
        }
    }
    backup_2(l_fileBasicArrayList, l_zipFile) {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1("ZipFile: ")
            l_stringBuffer.append_1(l_zipFile)
            l_stringBuffer.append_1(" BasicArrayList: ")
            l_stringBuffer.appendint_1(l_fileBasicArrayList.size_0())
            PreLogUtil.put_3(("Creating Backup Zip File: " . l_stringBuffer.toString_0()), this, "backup()")
            ZipFileUtil.getInstance_0().create_2(l_zipFile, l_fileBasicArrayList)
            this.f_logUtil.putF_3("Created Backup Zip File", this, "backup()")
        } catch Any as jcaughtN78661e {
            jcaughtN78661 := JR.caught(jcaughtN78661e)
            if (JR.instanceOf(jcaughtN78661, "Exception")) {
                l_e := jcaughtN78661
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            } else {
                throw jcaughtN78661
            }
        }
    }
}


