; Generated Code Do Not Modify
; package admin.taghelpers

class InventoryItemViewParentTagHelper extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InventoryItemViewParentTagHelper")
            return
        InventoryItemViewParentTagHelper.f_instance := InventoryItemViewParentTagHelper().jinit_InventoryItemViewParentTagHelper_0()
    }

    initFields_InventoryItemViewParentTagHelper() {
    }

    jinit_InventoryItemViewParentTagHelper_0() {
        this.jinit_JObject_0()
        this.initFields_InventoryItemViewParentTagHelper()
        return this
    }
    static getInstance_0() {
        return InventoryItemViewParentTagHelper.f_instance
    }
    getInventoryItemView_1(l_inventoryTag) {
        if ((l_inventoryTag != JNull)) {
            this.checkForValidationViewHelper_1(l_inventoryTag.getHelper_0())
            l_validationViewHelper := l_inventoryTag.getHelper_0()
            l_viewObject := l_validationViewHelper.getViewObject_0()
            if ((l_viewObject.getTypeId_0() != InventoryItemView.f_TYPE_ID)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Must have ")
                l_stringBuffer.append_1("InventoryItemView and not: ")
                l_stringBuffer.append_1(JR.getClass(l_inventoryTag.getHelper_0()).getName_0())
                throw JR.throwable(Exception().jinit_Exception_1(l_stringBuffer.toString_0()))
            }
            return l_viewObject
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Must have parent tag."))
        }
    }
    getDownloadableInventoryItemView_1(l_inventoryTag) {
        if ((l_inventoryTag != JNull)) {
            this.checkForValidationViewHelper_1(l_inventoryTag.getHelper_0())
            l_validationViewHelper := l_inventoryTag.getHelper_0()
            l_viewObject := l_validationViewHelper.getViewObject_0()
            if ((l_viewObject.getTypeId_0() != DownloadableInventoryItemView.f_TYPE_ID)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Must have ")
                l_stringBuffer.append_1("DownloadableInventoryItemView and not: ")
                l_stringBuffer.append_1(JR.getClass(l_inventoryTag.getHelper_0()).getName_0())
                throw JR.throwable(Exception().jinit_Exception_1(l_stringBuffer.toString_0()))
            }
            return l_viewObject
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Must have parent tag."))
        }
    }
    getRequestMapInterface_1(l_inventoryTag) {
        if ((l_inventoryTag != JNull)) {
            this.checkForValidationViewHelper_1(l_inventoryTag.getHelper_0())
            l_validationViewHelper := l_inventoryTag.getHelper_0()
            l_viewObject := l_validationViewHelper.getViewObject_0()
            if (((l_viewObject.getTypeId_0() != InventoryItemView.f_TYPE_ID) && (l_viewObject.getTypeId_0() != DownloadableInventoryItemView.f_TYPE_ID))) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Must have ")
                l_stringBuffer.append_1("specific TYPE_ID and not: ")
                l_stringBuffer.append_1(JR.getClass(l_inventoryTag.getHelper_0()).getName_0())
                throw JR.throwable(Exception().jinit_Exception_1(l_stringBuffer.toString_0()))
            }
            return l_viewObject
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Must have parent tag."))
        }
    }
    checkForValidationViewHelper_1(l_helperObject) {
        if ((!(JR.instanceOf(l_helperObject, "ValidationViewHelper")))) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Must have ")
            l_stringBuffer.append_1("ValidationViewHelper")
            l_stringBuffer.append_1("and not: ")
            l_stringBuffer.append_1(JR.getClass(l_helperObject).getName_0())
            throw JR.throwable(Exception().jinit_Exception_1(l_stringBuffer.toString_0()))
        }
    }
}


