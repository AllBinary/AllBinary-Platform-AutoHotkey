; Generated Code Do Not Modify
; package org.allbinary.business.category

class CategoryFactoryInterface extends JObject {

    jinit_CategoryFactoryInterface_0() {
        return this
    }
    
    
    
    
    
    
    getInstance_3(a1, a2, a3) {
        if (JR.isA(a1, "CategoryInterface") && JR.isA(a2, "CategoryInterface") && JR.isStr(a3))
            return this.getInstance_3_CategoryInterface_CategoryInterface_String(a1, a2, a3)
        if (JR.isA(a1, "CategoryInterface") && JR.isA(a2, "CategoryInterface") && JR.isA(a3, "Node"))
            return this.getInstance_3_CategoryInterface_CategoryInterface_Node(a1, a2, a3)
        if (JR.isA(a1, "CategoryInterface") && JR.isA(a2, "CategoryInterface") && JR.isA(a3, "HashMap"))
            return this.getInstance_3_CategoryInterface_CategoryInterface_HashMap(a1, a2, a3)
        return this.getInstance_3_CategoryInterface_CategoryInterface_String(a1, a2, a3)
    }
}


