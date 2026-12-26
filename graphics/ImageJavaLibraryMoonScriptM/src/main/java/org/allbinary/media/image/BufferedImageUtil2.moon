-- Generated Code Do Not Modify
-- package org.allbinary.media.image
BufferedImageUtil2 = {}
package.loaded['org.allbinary.media.image.BufferedImageUtil2'] = BufferedImageUtil2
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
Graphics2D = java_lazy('java.awt.Graphics2D')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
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
BufferedImageUtil2.__index = BufferedImageUtil2
BufferedImageUtil2.className = 'BufferedImageUtil2'
BufferedImageUtil2.javaClassName = 'org.allbinary.media.image.BufferedImageUtil2'
BufferedImageUtil2._init_fields = =>
  self.imageUtil_pBufferedImageUtil2 = ImageUtil.getInstance()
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
  if not rawequal(java_irem((bufferedImageArray.n or (#bufferedImageArray)), columns), 0)
    rows = (((rows + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  bufferedImage = self.imageUtil_pBufferedImageUtil2\create(bufferedImageArray[1]\getWidth(nil) * columns, bufferedImageArray[1]\getHeight(nil) * rows)
  g = bufferedImage\createGraphics()
  columnIndex = 0
  rowIndex = 0
  for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
    if (not rawequal(java_idiv(index, max), 0)) and rawequal(java_irem(index, max), 0)
      rowIndex = (((rowIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      columnIndex = 0
    g\drawImage(bufferedImageArray[index + 1], bufferedImageArray[index + 1]\getWidth(nil) * columnIndex, bufferedImageArray[index + 1]\getHeight(nil) * rowIndex, bufferedImageArray[index + 1]\getWidth(nil), bufferedImageArray[index + 1]\getHeight(nil), nil)
    columnIndex = (((columnIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  g\dispose()
  return bufferedImage
BufferedImageUtil2.instance_f = BufferedImageUtil2.new()
return BufferedImageUtil2

