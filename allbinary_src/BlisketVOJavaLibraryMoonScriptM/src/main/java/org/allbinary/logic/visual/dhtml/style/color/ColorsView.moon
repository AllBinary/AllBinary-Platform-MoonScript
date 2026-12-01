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
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
ColorData = java_lazy('org.allbinary.logic.visual.dhtml.style.color.ColorData')
ColorsData = java_lazy('org.allbinary.logic.visual.dhtml.style.color.ColorsData')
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
ColorsView.__index = ColorsView
ColorsView.className = 'ColorsView'
ColorsView.javaClassName = 'org.allbinary.logic.visual.dhtml.style.color.ColorsView'
ColorsView.java_implements = ' DomNodeInterface '
ColorsView.java_interfaces = ->
  return {DomNodeInterface}
ColorsView._init_fields = =>
  self.commonPhoneStrings = CommonPhoneStrings.getInstance()
  self.HEXRADIX = 16
  self.MAX = 255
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
  if redIndex < self.HEXRADIX
    hexColorStringBuffer\append(self.commonPhoneStrings.ZERO)
  hexColorStringBuffer\append(require('java.lang.Integer').toString(redIndex, self.HEXRADIX))
  if greenIndex < self.HEXRADIX
    hexColorStringBuffer\append(self.commonPhoneStrings.ZERO)
  hexColorStringBuffer\append(require('java.lang.Integer').toString(greenIndex, self.HEXRADIX))
  if blueIndex < self.HEXRADIX
    hexColorStringBuffer\append(self.commonPhoneStrings.ZERO)
  hexColorStringBuffer\append(require('java.lang.Integer').toString(blueIndex, self.HEXRADIX))
  colorNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, tostring(hexColorStringBuffer))
  return colorNode
ColorsView.toXmlNode = (document) =>
  node = ModDomHelper.createNameValueNodes(document, ColorsData.getInstance().NAME, 'RGB Colors In Hex')
  blackNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, '000000')
  node\appendChild(blackNode)
  for index = 0, self.MAX - 1, self.delta
    hexColorStringBuffer = StringMaker.new()
    if index < self.HEXRADIX
      hexColorStringBuffer\append(self.commonPhoneStrings.ZERO)
    hexColorStringBuffer\append(require('java.lang.Integer').toString(index, self.HEXRADIX))
    if index < self.HEXRADIX
      hexColorStringBuffer\append(self.commonPhoneStrings.ZERO)
    hexColorStringBuffer\append(require('java.lang.Integer').toString(index, self.HEXRADIX))
    if index < self.HEXRADIX
      hexColorStringBuffer\append(self.commonPhoneStrings.ZERO)
    hexColorStringBuffer\append(require('java.lang.Integer').toString(index, self.HEXRADIX))
    colorNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, tostring(hexColorStringBuffer))
    node\appendChild(colorNode)
  whiteNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, 'FFFFFF')
  node\appendChild(whiteNode)
  for blueIndex = java_idiv(self.MAX, 2), self.MAX - 1, self.delta
    for greenIndex = 0, java_idiv(self.MAX, 2) - 1, self.delta
      for redIndex = 0, java_idiv(self.MAX, 2) - 1, self.delta
        node\appendChild(self\getColorNode(document, redIndex, greenIndex, blueIndex))
  for redIndex = java_idiv(self.MAX, 2), self.MAX - 1, self.delta
    for greenIndex = 0, java_idiv(self.MAX, 2) - 1, self.delta
      for blueIndex = 0, java_idiv(self.MAX, 2) - 1, self.delta
        node\appendChild(self\getColorNode(document, redIndex, greenIndex, blueIndex))
  for greenIndex = java_idiv(self.MAX, 2), self.MAX - 1, self.delta
    for redIndex = 0, java_idiv(self.MAX, 2) - 1, self.delta
      for blueIndex = 0, java_idiv(self.MAX, 2) - 1, self.delta
        node\appendChild(self\getColorNode(document, redIndex, greenIndex, blueIndex))
  for greenIndex = 0, self.MAX - 1, 2 * self.delta
    for redIndex = 0, self.MAX - 1, 2 * self.delta
      for blueIndex = 0, self.MAX - 1, 2 * self.delta
        node\appendChild(self\getColorNode(document, redIndex, greenIndex, blueIndex))
  return node
return ColorsView

