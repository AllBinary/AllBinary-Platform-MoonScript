-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.animation
SVGAsJSONSimpleLoader = {}
package.loaded['org.allbinary.animation.SVGAsJSONSimpleLoader'] = SVGAsJSONSimpleLoader
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
GraphicsStrings = java_lazy('org.allbinary.graphics.GraphicsStrings')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
JSONArray = java_lazy('org.json.me.JSONArray')
JSONException = java_lazy('org.json.me.JSONException')
JSONObject = java_lazy('org.json.me.JSONObject')
ShapeType = java_lazy('org.allbinary.animation.ShapeType')
ShapeTypeFactory = java_lazy('org.allbinary.animation.ShapeTypeFactory')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
  return false
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_round_i
java_round_i = (value) ->
  value = value + 0.5
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  return (value // 1) | 0
local java_round_l
java_round_l = (value) ->
  value = value + 0.5
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  return (value // 1) | 0
SVGAsJSONSimpleLoader.__index = SVGAsJSONSimpleLoader
SVGAsJSONSimpleLoader.className = 'SVGAsJSONSimpleLoader'
SVGAsJSONSimpleLoader.javaClassName = 'org.allbinary.animation.SVGAsJSONSimpleLoader'
SVGAsJSONSimpleLoader._init_fields = =>
  self.graphicsStrings_pSVGAsJSONSimpleLoader = GraphicsStrings.getInstance()
  self.shapeTypeFactory_pSVGAsJSONSimpleLoader = ShapeTypeFactory.getInstance()
  self.KEY_SVG_pSVGAsJSONSimpleLoader = 'svg'
  self.KEY_X1_pSVGAsJSONSimpleLoader = 'x1'
  self.KEY_Y1_pSVGAsJSONSimpleLoader = 'y1'
  self.KEY_X2_pSVGAsJSONSimpleLoader = 'x2'
  self.KEY_Y2_pSVGAsJSONSimpleLoader = 'y2'
  self.KEY_CX_pSVGAsJSONSimpleLoader = 'cx'
  self.KEY_CY_pSVGAsJSONSimpleLoader = 'cy'
  self.KEY_R_pSVGAsJSONSimpleLoader = 'r'
  self.KEY_X_pSVGAsJSONSimpleLoader = PositionStrings.getInstance().X
  self.KEY_Y_pSVGAsJSONSimpleLoader = PositionStrings.getInstance().Y
  self.ERROR_PARSE_SVG_JSON_pSVGAsJSONSimpleLoader = 'Unable to parse SVG JSON'
  self.ERROR_MISSING_KEY_PREFIX_pSVGAsJSONSimpleLoader = 'Missing key: '
  self.ERROR_INVALID_NUMBER_PREFIX_pSVGAsJSONSimpleLoader = 'Invalid number for key: '
  self.ERROR_EXPECTED_OBJECT_PREFIX_pSVGAsJSONSimpleLoader = 'Expected object for: '
  self.EMPTY_POINTS_pSVGAsJSONSimpleLoader = PrimitiveIntUtil.getTwoDimensionalArrayInstance()
  self.SHAPE_SEPARATOR_pSVGAsJSONSimpleLoader = {jt: 'I', 1000, 1000}
  self.CIRCLE_SEGMENTS_pSVGAsJSONSimpleLoader = 16
  return
SVGAsJSONSimpleLoader._jinit = (self) ->
  SVGAsJSONSimpleLoader._init_fields(self)
  return self
SVGAsJSONSimpleLoader.new = ->
  return SVGAsJSONSimpleLoader._jinit(setmetatable({}, SVGAsJSONSimpleLoader))
SVGAsJSONSimpleLoader.getInstance = ->
  return SVGAsJSONSimpleLoader.instance_f
SVGAsJSONSimpleLoader.load = (svgAsJson) =>
  if rawequal(svgAsJson, nil)
    return self.EMPTY_POINTS_pSVGAsJSONSimpleLoader
  jm_fn_4 = ->
    root = JSONObject.new(svgAsJson)
    svgValue = root\opt(self.KEY_SVG_pSVGAsJSONSimpleLoader)
    jm_fn_5 = ->
      if rawequal(svgValue, nil)
        return root
      else
        return self\asObject(svgValue, self.KEY_SVG_pSVGAsJSONSimpleLoader)
      return
    svg = (jm_fn_5)()
    pointVector = BasicArrayListD.new()
    objectArray = svg\keysAsArray()
    size = (objectArray.n or (#objectArray))
    for index = 0, size - 1
      key = objectArray[index + 1]
      value = svg\opt(key)
      if (self.shapeTypeFactory_pSVGAsJSONSimpleLoader.KEY_LINE == key)
        self\addShapes(pointVector, value, self.shapeTypeFactory_pSVGAsJSONSimpleLoader.LINE)
      elseif require('allbinary_java').equals(self.shapeTypeFactory_pSVGAsJSONSimpleLoader, key)
        self\addShapes(pointVector, value, self.shapeTypeFactory_pSVGAsJSONSimpleLoader.CIRCLE)
      elseif (self.shapeTypeFactory_pSVGAsJSONSimpleLoader.KEY_RECT == key) or (self.shapeTypeFactory_pSVGAsJSONSimpleLoader.KEY_RECTANGLE == key)
        self\addShapes(pointVector, value, self.shapeTypeFactory_pSVGAsJSONSimpleLoader.RECTANGLE)
    do
      return '__jreturn', self\toPoints(pointVector)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'JSONException')
      try_ok = true
      e = try_error
      error(require('java.lang.IllegalArgumentException').new(self.ERROR_PARSE_SVG_JSON_pSVGAsJSONSimpleLoader, e), 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
SVGAsJSONSimpleLoader.addShapes = (pointVector, value, shapeType) =>
  if java_instanceof(value, JSONArray)
    array = value
    size = array\length()
    for index = 0, size - 1
      self\addShape(pointVector, array\opt(index), shapeType)
  else
    self\addShape(pointVector, value, shapeType)
  return
SVGAsJSONSimpleLoader.addShape = (pointVector, value, shapeType) =>
  shape = self\asObject(value, shapeType\getName())
  if rawequal(shapeType, self.shapeTypeFactory_pSVGAsJSONSimpleLoader.LINE)
    self\addLine(pointVector, shape)
  elseif rawequal(shapeType, self.shapeTypeFactory_pSVGAsJSONSimpleLoader.CIRCLE)
    self\addCircle(pointVector, shape)
  else
    self\addRectangle(pointVector, shape)
  return
SVGAsJSONSimpleLoader.addLine = (pointVector, line) =>
  self\addPoint(pointVector, self\readInt(line, self.KEY_X1_pSVGAsJSONSimpleLoader), self\readInt(line, self.KEY_Y1_pSVGAsJSONSimpleLoader))
  self\addPoint(pointVector, self\readInt(line, self.KEY_X2_pSVGAsJSONSimpleLoader), self\readInt(line, self.KEY_Y2_pSVGAsJSONSimpleLoader))
  self\addSeparator(pointVector)
  return
SVGAsJSONSimpleLoader.addCircle = (pointVector, circle) =>
  cx = self\readInt(circle, self.KEY_CX_pSVGAsJSONSimpleLoader)
  cy = self\readInt(circle, self.KEY_CY_pSVGAsJSONSimpleLoader)
  radius = self\readInt(circle, self.KEY_R_pSVGAsJSONSimpleLoader)
  for index = 0, self.CIRCLE_SEGMENTS_pSVGAsJSONSimpleLoader
    angle = (java_div((require('java.lang.Math').PI * 2.0 * index), self.CIRCLE_SEGMENTS_pSVGAsJSONSimpleLoader) + 0.0)
    x = (((java_round_l((cx + 0.0) + (math.cos(angle) * (radius + 0.0)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    y = (((java_round_l((cy + 0.0) + (math.sin(angle) * (radius + 0.0)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self\addPoint(pointVector, x, y)
  self\addSeparator(pointVector)
  return
SVGAsJSONSimpleLoader.addRectangle = (pointVector, rectangle) =>
  x = self\readInt(rectangle, self.KEY_X_pSVGAsJSONSimpleLoader, 0)
  y = self\readInt(rectangle, self.KEY_Y_pSVGAsJSONSimpleLoader, 0)
  width = self\readInt(rectangle, self.graphicsStrings_pSVGAsJSONSimpleLoader.WIDTH)
  height = self\readInt(rectangle, self.graphicsStrings_pSVGAsJSONSimpleLoader.HEIGHT)
  self\addPoint(pointVector, x, y)
  self\addPoint(pointVector, (((x + width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y)
  self\addPoint(pointVector, (((x + width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self\addPoint(pointVector, x, (((y + height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self\addPoint(pointVector, x, y)
  self\addSeparator(pointVector)
  return
SVGAsJSONSimpleLoader.addPoint = (pointVector, x, y) =>
  pointVector\add({jt: 'I', x, y})
  return
SVGAsJSONSimpleLoader.addSeparator = (pointVector) =>
  pointVector\add({jt: 'I', self.SHAPE_SEPARATOR_pSVGAsJSONSimpleLoader[1], self.SHAPE_SEPARATOR_pSVGAsJSONSimpleLoader[2]})
  return
SVGAsJSONSimpleLoader.readInt_j2 = (anyType, key) =>
  value = anyType\get(key)
  if rawequal(value, nil)
    error(require('java.lang.IllegalArgumentException').new(require('allbinary_java').to_string(self.ERROR_MISSING_KEY_PREFIX_pSVGAsJSONSimpleLoader) .. require('allbinary_java').to_string(key)), 0)
  return self\toInt(value, key)
SVGAsJSONSimpleLoader.readInt_j3 = (anyType, key, defaultValue) =>
  jm_fn_6 = ->
    if anyType\has(key)
      value = anyType\get(key)
      do
        return '__jreturn', self\toInt(value, key)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      print(debug.traceback(tostring(e)))
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return defaultValue
SVGAsJSONSimpleLoader.readInt = (...) =>
  count = select('#', ...)
  if count == 2
    return self\readInt_j2(...)
  if count == 3
    return self\readInt_j3(...)
  error('No method readInt takes ' .. count .. ' arguments')
  return
SVGAsJSONSimpleLoader.readInt__jdispatcher = SVGAsJSONSimpleLoader.readInt
SVGAsJSONSimpleLoader.toInt = (value, key) =>
  if java_instanceof(value, Number)
    return (((java_round_l(((value) + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if (type(value) == 'string')
    return (((java_round_l(require('java.lang.Double').parseDouble(value))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  error(require('java.lang.IllegalArgumentException').new(require('allbinary_java').to_string(self.ERROR_INVALID_NUMBER_PREFIX_pSVGAsJSONSimpleLoader) .. require('allbinary_java').to_string(key)), 0)
  return
SVGAsJSONSimpleLoader.asObject = (value, name) =>
  if java_instanceof(value, JSONObject)
    return value
  error(require('java.lang.IllegalArgumentException').new(require('allbinary_java').to_string(self.ERROR_EXPECTED_OBJECT_PREFIX_pSVGAsJSONSimpleLoader) .. require('allbinary_java').to_string(name)), 0)
  return
SVGAsJSONSimpleLoader.toPoints = (pointVector) =>
  if rawequal(pointVector\size(), 0)
    return self.EMPTY_POINTS_pSVGAsJSONSimpleLoader
  points = java_new_array(0, pointVector\size(), 2)
  for index = 0, pointVector\size() - 1
    point = pointVector\get(index)
    points[index + 1] = point
  return points
SVGAsJSONSimpleLoader.main = (args) ->
  svgAsJson = '{\"svg\": {\n' .. '    \"rect\": {\n' .. '        \"width\": 20,\n' .. '        \"fill\": \"#008c00\",\n' .. '        \"height\": 20\n' .. '    },\n' .. '    \"xmlns\": \"http://www.w3.org/2000/svg\",\n' .. '    \"width\": 20,\n' .. '    \"height\": 20\n' .. '}}\n'
  points = SVGAsJSONSimpleLoader.getInstance()\load(svgAsJson)
  stringBuilder = StringMaker.new()
  size = (points.n or (#points))
  for index = 0, size - 1
    size2 = (points[index + 1].n or (#points[index + 1]))
    for index2 = 0, size2 - 1
      stringBuilder\appendint(points[index + 1][index2 + 1])
      stringBuilder\append(CommonSeps.getInstance().COMMA)
  print(require('allbinary_java').to_string(stringBuilder))
  return
SVGAsJSONSimpleLoader.instance_f = SVGAsJSONSimpleLoader.new()
return SVGAsJSONSimpleLoader

