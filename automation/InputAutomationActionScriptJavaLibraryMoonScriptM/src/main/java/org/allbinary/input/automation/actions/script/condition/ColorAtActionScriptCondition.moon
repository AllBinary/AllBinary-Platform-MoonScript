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
-- package org.allbinary.input.automation.actions.script.condition
ColorAtActionScriptCondition = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition'] = ColorAtActionScriptCondition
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
Color = java_lazy('java.awt.Color')
Point = java_lazy('java.awt.Point')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
HashMap = java_lazy('java.util.HashMap')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
ColorCacheFactory = java_lazy('org.allbinary.graphics.color.ColorCacheFactory')
ColorCacheable = java_lazy('org.allbinary.graphics.color.ColorCacheable')
CapturedBufferedImagesCacheSingleton = java_lazy('org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AutomaticCacheInterface = java_lazy('org.allbinary.logic.util.cache.AutomaticCacheInterface')
ColorRange = java_lazy('org.allbinary.media.image.analysis.ColorRange')
ColorRangeInterface = java_lazy('org.allbinary.media.image.analysis.ColorRangeInterface')
BufferedImageFrameCacheable = java_lazy('org.allbinary.media.image.cache.BufferedImageFrameCacheable')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
BasicProfileActionScriptCondition = require('org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition')
ColorAtActionScriptConditionInterface = require('org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface')
ColorAtActionScriptConditionData = java_lazy('org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData')
ColorAtActionScriptConditionJPanel = java_lazy('org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel')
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
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
ColorAtActionScriptCondition.__index = ColorAtActionScriptCondition
ColorAtActionScriptCondition.className = 'ColorAtActionScriptCondition'
ColorAtActionScriptCondition.javaClassName = 'org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition'
setmetatable(ColorAtActionScriptCondition, {__index: BasicProfileActionScriptCondition})
ColorAtActionScriptCondition.java_implements = ' ColorAtActionScriptConditionInterface '
ColorAtActionScriptCondition.java_interfaces = ->
  return {ColorAtActionScriptConditionInterface}
ColorAtActionScriptCondition._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.colorAtActionScriptConditionJPanel == nil
    self.colorAtActionScriptConditionJPanel = nil
  if self.point == nil
    self.point = nil
  self.colorRangeInterface = ColorRange.new()
  return
ColorAtActionScriptCondition._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return ColorAtActionScriptCondition._new1(self, ...)
  elseif count == 0
    return ColorAtActionScriptCondition._new0(self, ...)
  error('No constructor of ColorAtActionScriptCondition takes ' .. count .. ' arguments')
  return
ColorAtActionScriptCondition.new = (...) ->
  self = setmetatable({}, ColorAtActionScriptCondition)
  ColorAtActionScriptCondition._jinit(self, ...)
  return self
ColorAtActionScriptCondition._new1 = (self, node) ->
  java_super_init(BasicProfileActionScriptCondition, self, ColorAtActionScriptCondition.NAME, node)
  ColorAtActionScriptCondition._init_fields(self)
  self.point = Point.new(0, 0)
  actionNode = DomSearchHelper.getNode(ColorAtActionScriptConditionData.NAME, node\getChildNodes())
  if not rawequal(actionNode, nil)
    nodeList = actionNode\getChildNodes()
    for index = 0, nodeList\getLength() - 1
      childNode = nodeList\item(index)
      if rawequal(childNode\getNodeName()\compareTo(ColorAtActionScriptConditionData.LOCATION_X), 0)
        locationX = DomNodeHelper.getTextNodeValue(childNode)
        self.point.x = tostring(locationX)
      elseif rawequal(childNode\getNodeName()\compareTo(ColorAtActionScriptConditionData.LOCATION_Y), 0)
        locationY = DomNodeHelper.getTextNodeValue(childNode)
        self.point.y = tostring(locationY)
      elseif rawequal(childNode\getNodeName()\compareTo(ColorAtActionScriptConditionData.MIN_RED), 0)
        string_ = DomNodeHelper.getTextNodeValue(childNode)
        self\getColorRangeInterface()\setMinRed(tostring(string_))
      elseif rawequal(childNode\getNodeName()\compareTo(ColorAtActionScriptConditionData.MAX_RED), 0)
        string_ = DomNodeHelper.getTextNodeValue(childNode)
        self\getColorRangeInterface()\setMaxRed(tostring(string_))
      elseif rawequal(childNode\getNodeName()\compareTo(ColorAtActionScriptConditionData.MIN_GREEN), 0)
        string_ = DomNodeHelper.getTextNodeValue(childNode)
        self\getColorRangeInterface()\setMinGreen(tostring(string_))
      elseif rawequal(childNode\getNodeName()\compareTo(ColorAtActionScriptConditionData.MAX_GREEN), 0)
        string_ = DomNodeHelper.getTextNodeValue(childNode)
        self\getColorRangeInterface()\setMaxGreen(tostring(string_))
      elseif rawequal(childNode\getNodeName()\compareTo(ColorAtActionScriptConditionData.MIN_BLUE), 0)
        string_ = DomNodeHelper.getTextNodeValue(childNode)
        self\getColorRangeInterface()\setMinBlue(tostring(string_))
      elseif rawequal(childNode\getNodeName()\compareTo(ColorAtActionScriptConditionData.MAX_BLUE), 0)
        string_ = DomNodeHelper.getTextNodeValue(childNode)
        self\getColorRangeInterface()\setMaxBlue(tostring(string_))
  else
    error(require('java.lang.Exception').new('Color At Action Script Condition Node Null'), 0)
  self\init()
  return self
ColorAtActionScriptCondition._new0 = (self) ->
  java_super_init(BasicProfileActionScriptCondition, self, ColorAtActionScriptCondition.NAME)
  ColorAtActionScriptCondition._init_fields(self)
  self.point = Point.new(0, 0)
  self\init()
  return self
ColorAtActionScriptCondition.init = =>
  self.colorAtActionScriptConditionJPanel = ColorAtActionScriptConditionJPanel.new(self)
  return
java_overload(ColorAtActionScriptCondition, 'init', 0)
ColorAtActionScriptCondition.getPoint = =>
  return self.point
java_overload(ColorAtActionScriptCondition, 'getPoint', 0)
ColorAtActionScriptCondition.setPoint = (point) =>
  self.point = point
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Point'))
  java_overload(ColorAtActionScriptCondition, 'setPoint', 1, jm_fn_4)
ColorAtActionScriptCondition.showDialog = =>
  self.colorAtActionScriptConditionJPanel\getColorAtActionJDialog()\setVisible(true)
  return
java_overload(ColorAtActionScriptCondition, 'showDialog', 0)
ColorAtActionScriptCondition.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(ColorAtActionScriptConditionData.LOCATION_X, tostring(self\getPoint().x))
  hashMap\put(ColorAtActionScriptConditionData.LOCATION_Y, tostring(self\getPoint().y))
  hashMap\put(ColorAtActionScriptConditionData.MIN_RED, tostring(self\getColorRangeInterface()\getMinRed()))
  hashMap\put(ColorAtActionScriptConditionData.MAX_RED, tostring(self\getColorRangeInterface()\getMaxRed()))
  hashMap\put(ColorAtActionScriptConditionData.MIN_GREEN, tostring(self\getColorRangeInterface()\getMinGreen()))
  hashMap\put(ColorAtActionScriptConditionData.MAX_GREEN, tostring(self\getColorRangeInterface()\getMaxGreen()))
  hashMap\put(ColorAtActionScriptConditionData.MIN_BLUE, tostring(self\getColorRangeInterface()\getMinBlue()))
  hashMap\put(ColorAtActionScriptConditionData.MAX_BLUE, tostring(self\getColorRangeInterface()\getMaxBlue()))
  self.logUtil\putF(require('allbinary_java').to_string('HashMap: ') .. require('allbinary_java').to_string(tostring(hashMap)), self, 'toHashMap()')
  return hashMap
java_overload(ColorAtActionScriptCondition, 'toHashMap', 0)
ColorAtActionScriptCondition.toXmlNode = (document) =>
  node = java_super(BasicProfileActionScriptCondition, 'toXmlNode', 1)(self, document)
  node\appendChild(ModDomHelper.createNodeWithValueNodes(document, ColorAtActionScriptConditionData.NAME, self\toHashMap()))
  return node
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(ColorAtActionScriptCondition, 'toXmlNode', 1, jm_fn_5)
ColorAtActionScriptCondition.shouldProcess = (frame) =>
  capturedBufferedImageCacheable = (CapturedBufferedImagesCacheSingleton.getInstance())\get(tostring(frame))
  bufferedImage = capturedBufferedImageCacheable\getBufferedImage()
  automaticCacheInterface = ColorCacheFactory.getInstance()
  colorInteger = tostring(bufferedImage\getRGB(self\getPoint().x, self\getPoint().y))
  colorCacheable = automaticCacheInterface\get(colorInteger)
  color = colorCacheable\getColor()
  if self.colorRangeInterface\isInRange(color)
    return java_super(BasicProfileActionScriptCondition, 'shouldProcess', 1)(self, frame)
  return false
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ColorAtActionScriptCondition, 'shouldProcess', 1, jm_fn_6)
ColorAtActionScriptCondition.log = =>
  message = tostring(StringMaker.new()\append('getPoint(): ')\append(tostring(self\getPoint()))\append(CommonSeps.getInstance().NEW_LINE)\append(tostring(self\getColorRangeInterface())))
  self.logUtil\putF(message, self, 'log')
  return
java_overload(ColorAtActionScriptCondition, 'log', 0)
ColorAtActionScriptCondition.getColorRangeInterface = =>
  return self.colorRangeInterface
java_overload(ColorAtActionScriptCondition, 'getColorRangeInterface', 0)
ColorAtActionScriptCondition.setColorRangeInterface = (colorRangeInterface) =>
  self.colorRangeInterface = colorRangeInterface
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ColorRangeInterface'))
  java_overload(ColorAtActionScriptCondition, 'setColorRangeInterface', 1, jm_fn_7)
ColorAtActionScriptCondition.NAME = 'If Color At'
return ColorAtActionScriptCondition

