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
-- package org.allbinary.input.automation.module.game
MeteredGameObject = {}
package.loaded['org.allbinary.input.automation.module.game.MeteredGameObject'] = MeteredGameObject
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
BufferedImage = java_lazy('java.awt.image.BufferedImage')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
MeteredGameObjectInterface = require('org.allbinary.input.automation.module.game.MeteredGameObjectInterface')
GraphicsAnalysisUtil = java_lazy('org.allbinary.input.automation.module.game.GraphicsAnalysisUtil')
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
MeteredGameObject.__index = MeteredGameObject
MeteredGameObject.className = 'MeteredGameObject'
MeteredGameObject.javaClassName = 'org.allbinary.input.automation.module.game.MeteredGameObject'
MeteredGameObject.java_implements = ' MeteredGameObjectInterface '
MeteredGameObject.java_interfaces = ->
  return {MeteredGameObjectInterface}
MeteredGameObject._init_fields = =>
  if self.ratios_pMeteredGameObject == nil
    self.ratios_pMeteredGameObject = nil
  self.good_pMeteredGameObject = false
  self.dropping_pMeteredGameObject = false
  if self.minX_pMeteredGameObject == nil
    self.minX_pMeteredGameObject = nil
  if self.maxX_pMeteredGameObject == nil
    self.maxX_pMeteredGameObject = nil
  if self.y_pMeteredGameObject == nil
    self.y_pMeteredGameObject = nil
  if self.size_f_pMeteredGameObject == nil
    self.size_f_pMeteredGameObject = nil
  self.RATIOS_LABEL_pMeteredGameObject = 'Ratios: '
  self.IS_GOOD_LABEL_pMeteredGameObject = 'isGood: '
  self.IS_DROPPPING_LABEL_pMeteredGameObject = 'isDropping: '
  return
MeteredGameObject._jinit = (self, bufferedImage, minX, maxX, y) ->
  MeteredGameObject._init_fields(self)
  self\setRatios(java_new_array(nil, (bufferedImage.n or (#bufferedImage))))
  self\setMinX(minX)
  self\setMaxX(maxX)
  self\setY(y)
  self\setSize((((maxX - minX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  for index = 0, (bufferedImage.n or (#bufferedImage)) - 1
    nominator = GraphicsAnalysisUtil.getNominator(bufferedImage[index + 1], self\getMinX(), self\getMaxX(), self\getY())
    do
      java_a, java_i = self\getRatios(), index
      java_a[java_i + 1] = nominator / (self\getSize() + 0.0)
  if (self\getRatios()[(bufferedImage.n or (#bufferedImage)) - 1 + 1] + 0.0) > 0.93
    self\setGood(true)
  else
    self\setGood(false)
  if (self\getRatios()[(bufferedImage.n or (#bufferedImage)) - 1 + 1] + 0.0) < (self\getRatios()[1] + 0.0)
    self\setDropping(true)
  else
    self\setDropping(false)
  return self
MeteredGameObject.new = (...) ->
  self = setmetatable({}, MeteredGameObject)
  MeteredGameObject._jinit(self, ...)
  return self
MeteredGameObject.isGood = =>
  return self.good_pMeteredGameObject
MeteredGameObject.setGood = (good) =>
  self.good_pMeteredGameObject = good
  return
MeteredGameObject.isDropping = =>
  return self.dropping_pMeteredGameObject
MeteredGameObject.setDropping = (dropping) =>
  self.dropping_pMeteredGameObject = dropping
  return
MeteredGameObject.getRatios = =>
  return self.ratios_pMeteredGameObject
MeteredGameObject.toString = =>
  stringBuffer = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(self.RATIOS_LABEL_pMeteredGameObject)
  for index = 0, (self\getRatios().n or (#self\getRatios())) - 1
    stringBuffer\append(require('allbinary_java').to_string(self\getRatios()[index + 1]))
    if index < (self\getRatios().n or (#self\getRatios())) - 1
      stringBuffer\append(commonSeps.COMMA_SEP)
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(self.IS_GOOD_LABEL_pMeteredGameObject)
  stringBuffer\appendboolean(self\isGood())
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(self.IS_DROPPPING_LABEL_pMeteredGameObject)
  stringBuffer\appendboolean(self\isDropping())
  return require('allbinary_java').to_string(stringBuffer)
MeteredGameObject.__tostring = (self) ->
  return self\toString()
MeteredGameObject.setRatios = (ratios) =>
  self.ratios_pMeteredGameObject = ratios
  return
MeteredGameObject.getMinX = =>
  return self.minX_pMeteredGameObject
MeteredGameObject.setMinX = (minX) =>
  self.minX_pMeteredGameObject = minX
  return
MeteredGameObject.getMaxX = =>
  return self.maxX_pMeteredGameObject
MeteredGameObject.setMaxX = (maxX) =>
  self.maxX_pMeteredGameObject = maxX
  return
MeteredGameObject.getY = =>
  return self.y_pMeteredGameObject
MeteredGameObject.setY = (y) =>
  self.y_pMeteredGameObject = y
  return
MeteredGameObject.getSize = =>
  return self.size_f_pMeteredGameObject
MeteredGameObject.setSize = (size) =>
  self.size_f_pMeteredGameObject = size
  return
return MeteredGameObject

