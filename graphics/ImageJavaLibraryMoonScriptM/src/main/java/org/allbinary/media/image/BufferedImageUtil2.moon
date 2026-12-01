-- Generated Code Do Not Modify
-- package org.allbinary.media.image
BufferedImageUtil2 = {}
package.loaded['org.allbinary.media.image.BufferedImageUtil2'] = BufferedImageUtil2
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
Graphics2D = java_lazy('java.awt.Graphics2D')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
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
BufferedImageUtil2.__index = BufferedImageUtil2
BufferedImageUtil2.className = 'BufferedImageUtil2'
BufferedImageUtil2.javaClassName = 'org.allbinary.media.image.BufferedImageUtil2'
BufferedImageUtil2._init_fields = =>
  self.imageUtil = ImageUtil.getInstance()
  return
BufferedImageUtil2._jinit = (self) ->
  BufferedImageUtil2._init_fields(self)
  return self
BufferedImageUtil2.new = ->
  return BufferedImageUtil2._jinit(setmetatable({}, BufferedImageUtil2))
BufferedImageUtil2.getInstance = ->
  return BufferedImageUtil2.instance_f
BufferedImageUtil2.createSpriteImage = (bufferedImageArray) =>
  columns = (bufferedImageArray.n or (#bufferedImageArray))
  max = columns
  rows = 0
  if (bufferedImageArray.n or (#bufferedImageArray)) < columns
    columns = (bufferedImageArray.n or (#bufferedImageArray))
  rows = (java_idiv((bufferedImageArray.n or (#bufferedImageArray)), columns))
  if not rawequal(math.fmod((bufferedImageArray.n or (#bufferedImageArray)), columns), 0)
    rows = rows + 1
  bufferedImage = self.imageUtil\create(bufferedImageArray[1]\getWidth(nil) * columns, bufferedImageArray[1]\getHeight(nil) * rows)
  g = bufferedImage\createGraphics()
  columnIndex = 0
  rowIndex = 0
  for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
    if (not rawequal(java_idiv(index, max), 0)) and rawequal(math.fmod(index, max), 0)
      rowIndex = rowIndex + 1
      columnIndex = 0
    g\drawImage(bufferedImageArray[index + 1], bufferedImageArray[index + 1]\getWidth(nil) * columnIndex, bufferedImageArray[index + 1]\getHeight(nil) * rowIndex, bufferedImageArray[index + 1]\getWidth(nil), bufferedImageArray[index + 1]\getHeight(nil), nil)
    columnIndex = columnIndex + 1
  g\dispose()
  return bufferedImage
BufferedImageUtil2.instance_f = BufferedImageUtil2.new()
return BufferedImageUtil2

