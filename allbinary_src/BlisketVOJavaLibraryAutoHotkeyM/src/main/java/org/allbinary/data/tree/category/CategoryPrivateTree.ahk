; Generated Code Do Not Modify
; package org.allbinary.data.tree.category

class CategoryPrivateTree extends JObject {
    f_logUtil := JNull
    f_categoryFactoryInterface := JNull

    initFields_CategoryPrivateTree() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CategoryPrivateTree_1(l_categoryFactoryInterface) {
        this.jinit_JObject_0()
        this.initFields_CategoryPrivateTree()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_START, this, "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)")
        }
        this.f_categoryFactoryInterface := l_categoryFactoryInterface
        return this
    }
    save_1(l_categoryInterface) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
            this.f_logUtil.putF_3(("Saving Category File: " . JR.str(l_categoryInterface.getFilePath_0())), this, "save()")
        }
        l_document := CategoryComponent().jinit_CategoryComponent_1(l_categoryInterface).toXmlDoc_0()
        l_cryptFileWriter := CryptFileWriter().jinit_CryptFileWriter_2(CategoryData.getInstance_0().f_UNCRYPTED_EXTENSION, CategoryData.getInstance_0().f_ENCRYPTED_EXTENSION)
        l_cryptFileWriter.write_2(l_categoryInterface.getFilePath_0(), l_document)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
            this.f_logUtil.putF_3("end", this, "save()")
        }
    }
    delete_1(l_categoryInterface) {
        if (l_categoryInterface.isLeaf_0()) {
            l_categoryFile := AbFile.createAbFileFromAbPath_1(l_categoryInterface.getFilePath_0())
            if (l_categoryFile.delete_0()) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3(("Removed: " . JR.str(l_categoryInterface.getFilePath_0())), this, "delete(CategoryInterface)")
                }
            }
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3("Not a leaf unable to remove", this, "delete(CategoryInterface)")
            }
        }
    }
}


