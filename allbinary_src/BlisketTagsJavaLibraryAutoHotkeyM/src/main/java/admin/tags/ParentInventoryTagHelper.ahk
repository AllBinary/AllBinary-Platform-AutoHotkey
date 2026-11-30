; Generated Code Do Not Modify
; package admin.tags

class ParentInventoryTagHelper extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ParentInventoryTagHelper")
            return
        ParentInventoryTagHelper.f_instance := ParentInventoryTagHelper().jinit_ParentInventoryTagHelper_0()
    }

    initFields_ParentInventoryTagHelper() {
    }

    jinit_ParentInventoryTagHelper_0() {
        this.jinit_JObject_0()
        this.initFields_ParentInventoryTagHelper()
        return this
    }
    static getInstance_0() {
        return ParentInventoryTagHelper.f_instance
    }
    isValid_2(l_tagClass, l_parentTag) {
        if ((l_parentTag == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("Must have parent tag."))
        } else if ((!(JR.instanceOf(l_parentTag, "HelperTag")))) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Must have at least a ")
            l_stringBuffer.append_1("tags.HelperTag")
            l_stringBuffer.append_1(" as parent")
            l_stringBuffer.append_1("and not: ")
            l_stringBuffer.append_1(JR.getClass(l_parentTag).getName_0())
            throw JR.throwable(Exception().jinit_Exception_1(l_stringBuffer.toString_0()))
        }
    }
}


