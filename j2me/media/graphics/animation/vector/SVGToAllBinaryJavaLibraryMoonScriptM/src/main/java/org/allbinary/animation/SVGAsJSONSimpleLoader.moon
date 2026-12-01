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
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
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
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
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
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
SVGAsJSONSimpleLoader.__index = SVGAsJSONSimpleLoader
SVGAsJSONSimpleLoader.className = 'SVGAsJSONSimpleLoader'
SVGAsJSONSimpleLoader.javaClassName = 'org.allbinary.animation.SVGAsJSONSimpleLoader'
SVGAsJSONSimpleLoader._init_fields = =>
  self.graphicsStrings = GraphicsStrings.getInstance()
  self.shapeTypeFactory = ShapeTypeFactory.getInstance()
  self.KEY_SVG = 'svg'
  self.KEY_X1 = 'x1'
  self.KEY_Y1 = 'y1'
  self.KEY_X2 = 'x2'
  self.KEY_Y2 = 'y2'
  self.KEY_CX = 'cx'
  self.KEY_CY = 'cy'
  self.KEY_R = 'r'
  self.KEY_X = PositionStrings.getInstance().X
  self.KEY_Y = PositionStrings.getInstance().Y
  self.ERROR_PARSE_SVG_JSON = 'Unable to parse SVG JSON'
  self.ERROR_MISSING_KEY_PREFIX = 'Missing key: '
  self.ERROR_INVALID_NUMBER_PREFIX = 'Invalid number for key: '
  self.ERROR_EXPECTED_OBJECT_PREFIX = 'Expected object for: '
  self.EMPTY_POINTS = PrimitiveIntUtil.getTwoDimensionalArrayInstance()
  self.SHAPE_SEPARATOR = {jt: 'I', 1000, 1000}
  self.CIRCLE_SEGMENTS = 16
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
    return self.EMPTY_POINTS
  jm_fn_4 = ->
    root = JSONObject.new(svgAsJson)
    svgValue = root\opt(self.KEY_SVG)
    jm_fn_5 = ->
      if rawequal(svgValue, nil)
        return root
      else
        return self\asObject(svgValue, self.KEY_SVG)
      return
    svg = (jm_fn_5)()
    pointVector = BasicArrayListD.new()
    objectArray = svg\keysAsArray()
    size = (objectArray.n or (#objectArray))
    for index = 0, size - 1
      key = objectArray[index + 1]
      value = svg\opt(key)
      if require('allbinary_java').equals(self.shapeTypeFactory.KEY_LINE, key)
        self\addShapes(pointVector, value, self.shapeTypeFactory.LINE)
      elseif require('allbinary_java').equals(self.shapeTypeFactory, key)
        self\addShapes(pointVector, value, self.shapeTypeFactory.CIRCLE)
      elseif require('allbinary_java').equals(self.shapeTypeFactory.KEY_RECT, key) or require('allbinary_java').equals(self.shapeTypeFactory.KEY_RECTANGLE, key)
        self\addShapes(pointVector, value, self.shapeTypeFactory.RECTANGLE)
    do
      return '__jreturn', self\toPoints(pointVector)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(require('java.lang.IllegalArgumentException').new(self.ERROR_PARSE_SVG_JSON, e), 0)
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
  if rawequal(shapeType, self.shapeTypeFactory.LINE)
    self\addLine(pointVector, shape)
  elseif rawequal(shapeType, self.shapeTypeFactory.CIRCLE)
    self\addCircle(pointVector, shape)
  else
    self\addRectangle(pointVector, shape)
  return
SVGAsJSONSimpleLoader.addLine = (pointVector, line) =>
  self\addPoint(pointVector, self\readInt(line, self.KEY_X1), self\readInt(line, self.KEY_Y1))
  self\addPoint(pointVector, self\readInt(line, self.KEY_X2), self\readInt(line, self.KEY_Y2))
  self\addSeparator(pointVector)
  return
SVGAsJSONSimpleLoader.addCircle = (pointVector, circle) =>
  cx = self\readInt(circle, self.KEY_CX)
  cy = self\readInt(circle, self.KEY_CY)
  radius = self\readInt(circle, self.KEY_R)
  for index = 0, self.CIRCLE_SEGMENTS
    angle = (require('java.lang.Math').PI * 2.0 * index) / self.CIRCLE_SEGMENTS
    x = java_int(math.floor(cx + (math.cos(angle) * radius) + 0.5))
    y = java_int(math.floor(cy + (math.sin(angle) * radius) + 0.5))
    self\addPoint(pointVector, x, y)
  self\addSeparator(pointVector)
  return
SVGAsJSONSimpleLoader.addRectangle = (pointVector, rectangle) =>
  x = self\readInt(rectangle, self.KEY_X, 0)
  y = self\readInt(rectangle, self.KEY_Y, 0)
  width = self\readInt(rectangle, self.graphicsStrings.WIDTH)
  height = self\readInt(rectangle, self.graphicsStrings.HEIGHT)
  self\addPoint(pointVector, x, y)
  self\addPoint(pointVector, x + width, y)
  self\addPoint(pointVector, x + width, y + height)
  self\addPoint(pointVector, x, y + height)
  self\addPoint(pointVector, x, y)
  self\addSeparator(pointVector)
  return
SVGAsJSONSimpleLoader.addPoint = (pointVector, x, y) =>
  pointVector\add({jt: 'I', x, y})
  return
SVGAsJSONSimpleLoader.addSeparator = (pointVector) =>
  pointVector\add({jt: 'I', self.SHAPE_SEPARATOR[1], self.SHAPE_SEPARATOR[2]})
  return
SVGAsJSONSimpleLoader.readInt_j2 = (anyType, key) =>
  value = anyType\get(key)
  if rawequal(value, nil)
    error(require('java.lang.IllegalArgumentException').new(require('allbinary_java').to_string(self.ERROR_MISSING_KEY_PREFIX) .. require('allbinary_java').to_string(key)), 0)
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
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    print(debug.traceback(tostring(e)))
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
    return java_int(math.floor(((value) + 0.0) + 0.5))
  if java_instanceof(value, String)
    return java_int(math.floor(tonumber(value) + 0.5))
  error(require('java.lang.IllegalArgumentException').new(require('allbinary_java').to_string(self.ERROR_INVALID_NUMBER_PREFIX) .. require('allbinary_java').to_string(key)), 0)
  return
SVGAsJSONSimpleLoader.asObject = (value, name) =>
  if java_instanceof(value, JSONObject)
    return value
  error(require('java.lang.IllegalArgumentException').new(require('allbinary_java').to_string(self.ERROR_EXPECTED_OBJECT_PREFIX) .. require('allbinary_java').to_string(name)), 0)
  return
SVGAsJSONSimpleLoader.toPoints = (pointVector) =>
  if rawequal(pointVector\size(), 0)
    return self.EMPTY_POINTS
  points = java_new_array(0, pointVector\size(), 2)
  for index = 0, pointVector\size() - 1
    point = pointVector\get(index)
    points[index + 1] = point
  return points
SVGAsJSONSimpleLoader.main = (args) ->
  svgAsJson = require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('{\"svg\": {\n') .. require('allbinary_java').to_string('    \"rect\": {\n')) .. require('allbinary_java').to_string('        \"width\": 20,\n')) .. require('allbinary_java').to_string('        \"fill\": \"#008c00\",\n')) .. require('allbinary_java').to_string('        \"height\": 20\n')) .. require('allbinary_java').to_string('    },\n')) .. require('allbinary_java').to_string('    \"xmlns\": \"http://www.w3.org/2000/svg\",\n')) .. require('allbinary_java').to_string('    \"width\": 20,\n')) .. require('allbinary_java').to_string('    \"height\": 20\n')) .. require('allbinary_java').to_string('}}\n')
  points = SVGAsJSONSimpleLoader.getInstance()\load(svgAsJson)
  stringBuilder = StringMaker.new()
  size = (points.n or (#points))
  for index = 0, size - 1
    size2 = (points[index + 1].n or (#points[index + 1]))
    for index2 = 0, size2 - 1
      stringBuilder\appendint(java_int(points[index + 1][index2 + 1]))
      stringBuilder\append(CommonSeps.getInstance().COMMA)
  print(tostring(stringBuilder))
  return
SVGAsJSONSimpleLoader.instance_f = SVGAsJSONSimpleLoader.new()
return SVGAsJSONSimpleLoader

