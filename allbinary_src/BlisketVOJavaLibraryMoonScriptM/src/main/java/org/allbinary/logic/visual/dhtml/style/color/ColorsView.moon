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
-- package org.allbinary.logic.visual.dhtml.style.color
ColorsView = {}
package.loaded['org.allbinary.logic.visual.dhtml.style.color.ColorsView'] = ColorsView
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
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
ColorData = java_lazy('org.allbinary.logic.visual.dhtml.style.color.ColorData')
ColorsData = java_lazy('org.allbinary.logic.visual.dhtml.style.color.ColorsData')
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
ColorsView.__index = ColorsView
ColorsView.className = 'ColorsView'
ColorsView.javaClassName = 'org.allbinary.logic.visual.dhtml.style.color.ColorsView'
ColorsView.java_implements = ' DomNodeInterface '
ColorsView.java_interfaces = ->
  return {DomNodeInterface}
ColorsView._init_fields = =>
  self.commonPhoneStrings_pColorsView = CommonPhoneStrings.getInstance()
  self.HEXRADIX_pColorsView = 16
  self.MAX_pColorsView = 255
  self.delta = 20
  return
ColorsView._jinit = (self) ->
  ColorsView._init_fields(self)
  return self
ColorsView.new = (...) ->
  self = setmetatable({}, ColorsView)
  ColorsView._jinit(self, ...)
  return self
ColorsView.getColorNode = (document, redIndex, greenIndex, blueIndex) =>
  hexColorStringBuffer = StringMaker.new()
  if redIndex < self.HEXRADIX_pColorsView
    hexColorStringBuffer\append(self.commonPhoneStrings_pColorsView.ZERO)
  hexColorStringBuffer\append(require('java.lang.Integer').toString(redIndex, self.HEXRADIX_pColorsView))
  if greenIndex < self.HEXRADIX_pColorsView
    hexColorStringBuffer\append(self.commonPhoneStrings_pColorsView.ZERO)
  hexColorStringBuffer\append(require('java.lang.Integer').toString(greenIndex, self.HEXRADIX_pColorsView))
  if blueIndex < self.HEXRADIX_pColorsView
    hexColorStringBuffer\append(self.commonPhoneStrings_pColorsView.ZERO)
  hexColorStringBuffer\append(require('java.lang.Integer').toString(blueIndex, self.HEXRADIX_pColorsView))
  colorNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, require('allbinary_java').to_string(hexColorStringBuffer))
  return colorNode
ColorsView.toXmlNode = (document) =>
  node = ModDomHelper.createNameValueNodes(document, ColorsData.getInstance().NAME, 'RGB Colors In Hex')
  blackNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, '000000')
  node\appendChild(blackNode)
  do
    index = 0
    while index < self.MAX_pColorsView
      hexColorStringBuffer = StringMaker.new()
      if index < self.HEXRADIX_pColorsView
        hexColorStringBuffer\append(self.commonPhoneStrings_pColorsView.ZERO)
      hexColorStringBuffer\append(require('java.lang.Integer').toString(index, self.HEXRADIX_pColorsView))
      if index < self.HEXRADIX_pColorsView
        hexColorStringBuffer\append(self.commonPhoneStrings_pColorsView.ZERO)
      hexColorStringBuffer\append(require('java.lang.Integer').toString(index, self.HEXRADIX_pColorsView))
      if index < self.HEXRADIX_pColorsView
        hexColorStringBuffer\append(self.commonPhoneStrings_pColorsView.ZERO)
      hexColorStringBuffer\append(require('java.lang.Integer').toString(index, self.HEXRADIX_pColorsView))
      colorNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, require('allbinary_java').to_string(hexColorStringBuffer))
      node\appendChild(colorNode)
      index = (((index + (self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  whiteNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, 'FFFFFF')
  node\appendChild(whiteNode)
  do
    blueIndex = java_idiv(self.MAX_pColorsView, 2)
    while blueIndex < self.MAX_pColorsView
      do
        greenIndex = 0
        while greenIndex < java_idiv(self.MAX_pColorsView, 2)
          do
            redIndex = 0
            while redIndex < java_idiv(self.MAX_pColorsView, 2)
              node\appendChild(self\getColorNode(document, redIndex, greenIndex, blueIndex))
              redIndex = (((redIndex + (self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          greenIndex = (((greenIndex + (self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      blueIndex = (((blueIndex + (self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  do
    redIndex = java_idiv(self.MAX_pColorsView, 2)
    while redIndex < self.MAX_pColorsView
      do
        greenIndex = 0
        while greenIndex < java_idiv(self.MAX_pColorsView, 2)
          do
            blueIndex = 0
            while blueIndex < java_idiv(self.MAX_pColorsView, 2)
              node\appendChild(self\getColorNode(document, redIndex, greenIndex, blueIndex))
              blueIndex = (((blueIndex + (self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          greenIndex = (((greenIndex + (self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      redIndex = (((redIndex + (self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  do
    greenIndex = java_idiv(self.MAX_pColorsView, 2)
    while greenIndex < self.MAX_pColorsView
      do
        redIndex = 0
        while redIndex < java_idiv(self.MAX_pColorsView, 2)
          do
            blueIndex = 0
            while blueIndex < java_idiv(self.MAX_pColorsView, 2)
              node\appendChild(self\getColorNode(document, redIndex, greenIndex, blueIndex))
              blueIndex = (((blueIndex + (self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          redIndex = (((redIndex + (self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      greenIndex = (((greenIndex + (self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  do
    greenIndex = 0
    while greenIndex < self.MAX_pColorsView
      do
        redIndex = 0
        while redIndex < self.MAX_pColorsView
          do
            blueIndex = 0
            while blueIndex < self.MAX_pColorsView
              node\appendChild(self\getColorNode(document, redIndex, greenIndex, blueIndex))
              blueIndex = (((blueIndex + (2 * self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          redIndex = (((redIndex + (2 * self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      greenIndex = (((greenIndex + (2 * self.delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return node
return ColorsView

