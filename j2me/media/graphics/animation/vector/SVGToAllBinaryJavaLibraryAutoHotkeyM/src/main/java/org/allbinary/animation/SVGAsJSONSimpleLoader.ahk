; Generated Code Do Not Modify
; package org.allbinary.animation

class SVGAsJSONSimpleLoader extends JObject {
    f_graphicsStrings := JNull
    f_shapeTypeFactory := JNull
    f_KEY_SVG := JNull
    f_KEY_X1 := JNull
    f_KEY_Y1 := JNull
    f_KEY_X2 := JNull
    f_KEY_Y2 := JNull
    f_KEY_CX := JNull
    f_KEY_CY := JNull
    f_KEY_R := JNull
    f_KEY_X := JNull
    f_KEY_Y := JNull
    f_ERROR_PARSE_SVG_JSON := JNull
    f_ERROR_MISSING_KEY_PREFIX := JNull
    f_ERROR_INVALID_NUMBER_PREFIX := JNull
    f_ERROR_EXPECTED_OBJECT_PREFIX := JNull
    f_EMPTY_POINTS := JNull
    f_SHAPE_SEPARATOR := JNull
    f_CIRCLE_SEGMENTS := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SVGAsJSONSimpleLoader")
            return
        SVGAsJSONSimpleLoader.f_instance := SVGAsJSONSimpleLoader().jinit_SVGAsJSONSimpleLoader_0()
    }

    initFields_SVGAsJSONSimpleLoader() {
        this.f_graphicsStrings := GraphicsStrings.getInstance_0()
        this.f_shapeTypeFactory := ShapeTypeFactory.getInstance_0()
        this.f_KEY_SVG := "svg"
        this.f_KEY_X1 := "x1"
        this.f_KEY_Y1 := "y1"
        this.f_KEY_X2 := "x2"
        this.f_KEY_Y2 := "y2"
        this.f_KEY_CX := "cx"
        this.f_KEY_CY := "cy"
        this.f_KEY_R := "r"
        this.f_KEY_X := PositionStrings.getInstance_0().f_X
        this.f_KEY_Y := PositionStrings.getInstance_0().f_Y
        this.f_ERROR_PARSE_SVG_JSON := "Unable to parse SVG JSON"
        this.f_ERROR_MISSING_KEY_PREFIX := "Missing key: "
        this.f_ERROR_INVALID_NUMBER_PREFIX := "Invalid number for key: "
        this.f_ERROR_EXPECTED_OBJECT_PREFIX := "Expected object for: "
        this.f_EMPTY_POINTS := PrimitiveIntUtil.getTwoDimensionalArrayInstance_0()
        this.f_SHAPE_SEPARATOR := [1000, 1000]
        this.f_CIRCLE_SEGMENTS := 16
    }

    jinit_SVGAsJSONSimpleLoader_0() {
        this.jinit_JObject_0()
        this.initFields_SVGAsJSONSimpleLoader()
        return this
    }
    static getInstance_0() {
        return SVGAsJSONSimpleLoader.f_instance
    }
    load_1(l_svgAsJson) {
        if ((l_svgAsJson == JNull)) {
            return this.f_EMPTY_POINTS
        }
        try {
            l_root := JSONObject().jinit_JSONObject_1(l_svgAsJson)
            l_svgValue := l_root.opt_1(this.f_KEY_SVG)
            l_svg := ((l_svgValue == JNull) ? l_root : this.asObject_2(l_svgValue, this.f_KEY_SVG))
            l_pointVector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_objectArray := l_svg.keysAsArray_0()
            l_size := l_objectArray.Length
            l_index := 0
            jforN70538 := true
            while ((jforN70538 ? (jforN70538 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_key := l_objectArray[l_index + 1]
                l_value := l_svg.opt_1(l_key)
                if (this.f_shapeTypeFactory.f_KEY_LINE.equals_1(l_key)) {
                    this.addShapes_3(l_pointVector, l_value, this.f_shapeTypeFactory.f_LINE)
                } else if (this.f_shapeTypeFactory.equals_1(l_key)) {
                    this.addShapes_3(l_pointVector, l_value, this.f_shapeTypeFactory.f_CIRCLE)
                } else if ((this.f_shapeTypeFactory.f_KEY_RECT.equals_1(l_key) || this.f_shapeTypeFactory.f_KEY_RECTANGLE.equals_1(l_key))) {
                    this.addShapes_3(l_pointVector, l_value, this.f_shapeTypeFactory.f_RECTANGLE)
                }
            }
            return this.toPoints_1(l_pointVector)
        } catch Any as jcaughtN70173e {
            jcaughtN70173 := JR.caught(jcaughtN70173e)
            if (JR.instanceOf(jcaughtN70173, "JSONException")) {
                l_e := jcaughtN70173
            throw JR.throwable(IllegalArgumentException().jinit_IllegalArgumentException_2(this.f_ERROR_PARSE_SVG_JSON, l_e))
            } else {
                throw jcaughtN70173
            }
        }
    }
    addShapes_3(l_pointVector, l_value, l_shapeType) {
        if (JR.instanceOf(l_value, "JSONArray")) {
            l_array := l_value
            l_size := l_array.length_0()
            l_index := 0
            jforN71434 := true
            while ((jforN71434 ? (jforN71434 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                this.addShape_3(l_pointVector, l_array.opt_1(l_index), l_shapeType)
            }
        } else {
            this.addShape_3(l_pointVector, l_value, l_shapeType)
        }
    }
    addShape_3(l_pointVector, l_value, l_shapeType) {
        l_shape := this.asObject_2(l_value, l_shapeType.getName_0())
        if ((JR.eq(l_shapeType, this.f_shapeTypeFactory.f_LINE))) {
            this.addLine_2(l_pointVector, l_shape)
        } else if ((JR.eq(l_shapeType, this.f_shapeTypeFactory.f_CIRCLE))) {
            this.addCircle_2(l_pointVector, l_shape)
        } else {
            this.addRectangle_2(l_pointVector, l_shape)
        }
    }
    addLine_2(l_pointVector, l_line) {
        this.addPoint_3(l_pointVector, this.readInt_2(l_line, this.f_KEY_X1), this.readInt_2(l_line, this.f_KEY_Y1))
        this.addPoint_3(l_pointVector, this.readInt_2(l_line, this.f_KEY_X2), this.readInt_2(l_line, this.f_KEY_Y2))
        this.addSeparator_1(l_pointVector)
    }
    addCircle_2(l_pointVector, l_circle) {
        l_cx := this.readInt_2(l_circle, this.f_KEY_CX)
        l_cy := this.readInt_2(l_circle, this.f_KEY_CY)
        l_radius := this.readInt_2(l_circle, this.f_KEY_R)
        l_index := 0
        jforN72529 := true
        while ((jforN72529 ? (jforN72529 := false, true) : (l_index++, true)) && ((l_index <= this.f_CIRCLE_SEGMENTS))) {
            l_angle := JR.fdiv((((Math.f_PI * 2.0) * Float(l_index))), Float(this.f_CIRCLE_SEGMENTS))
            l_x := JR.d2i(Math.round_1((Float(l_cx) + ((Math.cos_1(l_angle) * Float(l_radius))))))
            l_y := JR.d2i(Math.round_1((Float(l_cy) + ((Math.sin_1(l_angle) * Float(l_radius))))))
            this.addPoint_3(l_pointVector, l_x, l_y)
        }
        this.addSeparator_1(l_pointVector)
    }
    addRectangle_2(l_pointVector, l_rectangle) {
        l_x := this.readInt_3(l_rectangle, this.f_KEY_X, 0)
        l_y := this.readInt_3(l_rectangle, this.f_KEY_Y, 0)
        l_width := this.readInt_2(l_rectangle, this.f_graphicsStrings.f_WIDTH)
        l_height := this.readInt_2(l_rectangle, this.f_graphicsStrings.f_HEIGHT)
        this.addPoint_3(l_pointVector, l_x, l_y)
        this.addPoint_3(l_pointVector, JR.i32(l_x + l_width), l_y)
        this.addPoint_3(l_pointVector, JR.i32(l_x + l_width), JR.i32(l_y + l_height))
        this.addPoint_3(l_pointVector, l_x, JR.i32(l_y + l_height))
        this.addPoint_3(l_pointVector, l_x, l_y)
        this.addSeparator_1(l_pointVector)
    }
    addPoint_3(l_pointVector, l_x, l_y) {
        l_pointVector.add_1([l_x, l_y])
    }
    addSeparator_1(l_pointVector) {
        l_pointVector.add_1([this.f_SHAPE_SEPARATOR[1], this.f_SHAPE_SEPARATOR[2]])
    }
    readInt_2(l_anyType, l_key) {
        l_value := l_anyType.get_1(l_key)
        if ((l_value == JNull)) {
            throw JR.throwable(IllegalArgumentException().jinit_IllegalArgumentException_1((this.f_ERROR_MISSING_KEY_PREFIX . l_key)))
        }
        return this.toInt_2(l_value, l_key)
    }
    readInt_3(l_anyType, l_key, l_defaultValue) {
        try {
            if (l_anyType.has_1(l_key)) {
                l_value := l_anyType.get_1(l_key)
                return this.toInt_2(l_value, l_key)
            }
        } catch Any as jcaughtN74245e {
            jcaughtN74245 := JR.caught(jcaughtN74245e)
            if (JR.instanceOf(jcaughtN74245, "Exception")) {
                l_e := jcaughtN74245
            l_e.printStackTrace_0()
            } else {
                throw jcaughtN74245
            }
        }
        return l_defaultValue
    }
    toInt_2(l_value, l_key) {
        if (JR.instanceOf(l_value, "JNumber")) {
            return JR.d2i(Math.round_1((l_value).doubleValue_0()))
        }
        if (JR.instanceOf(l_value, "JString")) {
            return JR.d2i(Math.round_1(Double.parseDouble_1(l_value)))
        }
        throw JR.throwable(IllegalArgumentException().jinit_IllegalArgumentException_1((this.f_ERROR_INVALID_NUMBER_PREFIX . l_key)))
    }
    asObject_2(l_value, l_name) {
        if (JR.instanceOf(l_value, "JSONObject")) {
            return l_value
        }
        throw JR.throwable(IllegalArgumentException().jinit_IllegalArgumentException_1((this.f_ERROR_EXPECTED_OBJECT_PREFIX . l_name)))
    }
    toPoints_1(l_pointVector) {
        if ((l_pointVector.size_0() == 0)) {
            return this.f_EMPTY_POINTS
        }
        l_points := JR.newArray2(l_pointVector.size_0(), 2, 0)
        l_index := 0
        jforN75167 := true
        while ((jforN75167 ? (jforN75167 := false, true) : (l_index++, true)) && ((l_index < l_pointVector.size_0()))) {
            l_point := l_pointVector.get_1(l_index)
            l_points[l_index + 1] := l_point
        }
        return l_points
    }
    static main_1(l_args) {
        l_svgAsJson := ((((((((("{`"svg`": {`n" . "    `"rect`": {`n") . "        `"width`": 20,`n") . "        `"fill`": `"#008c00`",`n") . "        `"height`": 20`n") . "    },`n") . "    `"xmlns`": `"http://www.w3.org/2000/svg`",`n") . "    `"width`": 20,`n") . "    `"height`": 20`n") . "}}`n")
        l_points := SVGAsJSONSimpleLoader.getInstance_0().load_1(l_svgAsJson)
        l_stringBuilder := StringMaker().jinit_StringMaker_0()
        l_size := l_points.Length
        l_index := 0
        jforN75727 := true
        while ((jforN75727 ? (jforN75727 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_size2 := l_points[l_index + 1].Length
            l_index2 := 0
            jforN75793 := true
            while ((jforN75793 ? (jforN75793 := false, true) : (l_index2++, true)) && ((l_index2 < l_size2))) {
                l_stringBuilder.appendint_1(JR.d2i(l_points[l_index + 1][l_index2 + 1]))
                l_stringBuilder.append_1(CommonSeps.getInstance_0().f_COMMA)
            }
        }
        System.f_out.println_1(l_stringBuilder.toString_0())
    }
}


