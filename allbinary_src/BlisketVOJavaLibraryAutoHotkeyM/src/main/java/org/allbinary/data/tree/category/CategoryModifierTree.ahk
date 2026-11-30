; Generated Code Do Not Modify
; package org.allbinary.data.tree.category

class CategoryModifierTree extends CategoryPrivateTree {
    static jinterfaces := " CategoryModifierTreeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_directory := JNull

    initFields_CategoryModifierTree() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_directory := Directory.getInstance_0()
    }
    jinit_CategoryModifierTree_1(l_categoryFactoryInterface) {
        this.jinit_CategoryPrivateTree_1(l_categoryFactoryInterface)
        this.initFields_CategoryModifierTree()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)")
        }
        return this
    }
    insert_2(l_parentCategoryInterface, l_newChildCategoryInterface) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
                this.f_logUtil.putF_3("Inserting", this, "insert()")
            }
            if (l_parentCategoryInterface.isValid_0().booleanValue_0()) {
                l_parentCategoryInterface.addChild_1(l_newChildCategoryInterface)
                l_directoryToBeCreatedAbPath := AbPath().jinit_AbPath_2((l_newChildCategoryInterface.getRootFilePath_0().toString_0() . l_newChildCategoryInterface.getPath_0().toString_0()), StringUtil.getInstance_0().f_EMPTY_STRING)
                this.f_directory.create_1(l_directoryToBeCreatedAbPath)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
                    this.f_logUtil.putF_3("Saving", this, "insert()")
                }
                this.save_1(l_parentCategoryInterface)
                this.save_1(l_newChildCategoryInterface)
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("Will Not Add Null Category"))
            }
        } catch Any as jcaughtN69752e {
            jcaughtN69752 := JR.caught(jcaughtN69752e)
            if (JR.instanceOf(jcaughtN69752, "Exception")) {
                l_e := jcaughtN69752
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "insert", l_e)
            }
            } else {
                throw jcaughtN69752
            }
        }
    }
    delete_2(l_parentCategoryInterface, l_existingChildCategoryInterface) {
        try {
            if (l_parentCategoryInterface.isValid_0().booleanValue_0()) {
                l_parentCategoryInterface.addChild_1(l_existingChildCategoryInterface)
                l_directoryToBeDeletedAbPath := AbPath().jinit_AbPath_2((l_existingChildCategoryInterface.getRootFilePath_0().toString_0() . l_existingChildCategoryInterface.getPath_0().toString_0()), StringUtil.getInstance_0().f_EMPTY_STRING)
                this.delete_1(l_existingChildCategoryInterface)
                l_parentCategoryInterface.removeChild_1(l_existingChildCategoryInterface)
                this.save_1(l_parentCategoryInterface)
                this.f_directory.remove_1(l_directoryToBeDeletedAbPath)
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("Will Not Add Null Category"))
            }
        } catch Any as jcaughtN70483e {
            jcaughtN70483 := JR.caught(jcaughtN70483e)
            if (JR.instanceOf(jcaughtN70483, "Exception")) {
                l_e := jcaughtN70483
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete_0, l_e)
            }
            } else {
                throw jcaughtN70483
            }
        }
    }
}


