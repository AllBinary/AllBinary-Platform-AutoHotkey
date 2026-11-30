; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison

class ImageComparatorConstraintsInterface extends JObject {

    jinit_ImageComparatorConstraintsInterface_0() {
        return this
    }
    
    
    
    
    
    
    isCollisionWithAvoidRectangles_1(a1) {
        if (JR.isA(a1, "Rectangle"))
            return this.isCollisionWithAvoidRectangles_1_Rectangle(a1)
        if (JR.isA(a1, "GPoint"))
            return this.isCollisionWithAvoidRectangles_1_GPoint(a1)
        return this.isCollisionWithAvoidRectangles_1_Rectangle(a1)
    }
}


