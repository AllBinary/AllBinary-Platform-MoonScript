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
-- package org.allbinary.input.automation.module.actions.script.condition.processors.output
ImageActionScriptOutput = {}
package.loaded['org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput'] = ImageActionScriptOutput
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
HashMap = java_lazy('java.util.HashMap')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
BasicProfileActionScriptOutput = require('org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutput')
ImageActionScriptOutputInterface = require('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface')
ImageActionScriptOutputData = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData')
ImageActionScriptOutputJPanel = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel')
ImageActionScriptOutputProcessor = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor')
ImageTypes = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes')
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
ImageActionScriptOutput.__index = ImageActionScriptOutput
ImageActionScriptOutput.className = 'ImageActionScriptOutput'
ImageActionScriptOutput.javaClassName = 'org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput'
setmetatable(ImageActionScriptOutput, {__index: BasicProfileActionScriptOutput})
ImageActionScriptOutput.java_implements = ' ImageActionScriptOutputInterface '
ImageActionScriptOutput.java_interfaces = ->
  return {ImageActionScriptOutputInterface}
ImageActionScriptOutput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.saved = false
  self.display = false
  if self.imageTypes == nil
    self.imageTypes = nil
  if self.actionScriptOutputJPanel == nil
    self.actionScriptOutputJPanel = nil
  return
ImageActionScriptOutput._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return ImageActionScriptOutput._new1(self, ...)
  elseif count == 0
    return ImageActionScriptOutput._new0(self, ...)
  error('No constructor of ImageActionScriptOutput takes ' .. count .. ' arguments')
  return
ImageActionScriptOutput.new = (...) ->
  self = setmetatable({}, ImageActionScriptOutput)
  ImageActionScriptOutput._jinit(self, ...)
  return self
ImageActionScriptOutput._new1 = (self, node) ->
  java_super_init(BasicProfileActionScriptOutput, self, ImageActionScriptOutput.NAME, node)
  ImageActionScriptOutput._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  actionNode = DomSearchHelper.getNode(ImageActionScriptOutputData.NAME, node\getChildNodes())
  if not rawequal(actionNode, nil)
    nodeList = actionNode\getChildNodes()
    for index = 0, nodeList\getLength() - 1
      childNode = nodeList\item(index)
      if rawequal(childNode\getNodeName()\compareTo(ImageActionScriptOutputData.SAVE), 0)
        booleanString = DomNodeHelper.getTextNodeValue(childNode)
        self\setSaved(booleanString)
      elseif rawequal(childNode\getNodeName()\compareTo(ImageActionScriptOutputData.DISPLAY), 0)
        booleanString = DomNodeHelper.getTextNodeValue(childNode)
        self\setSaved(booleanString)
      elseif rawequal(childNode\getNodeName()\compareTo(ImageActionScriptOutputData.TYPES), 0)
        self\setImageTypes(ImageTypes.new(childNode))
      else
        error(require('java.lang.Exception').new('Action Script Output Unknown Node'), 0)
  else
    error(require('java.lang.Exception').new('Action Script Output Node Null'), 0)
  self\setAllowsChildren(false)
  self.actionScriptOutputJPanel = ImageActionScriptOutputJPanel.new(self)
  return self
ImageActionScriptOutput._new0 = (self) ->
  java_super_init(BasicProfileActionScriptOutput, self, ImageActionScriptOutput.NAME)
  ImageActionScriptOutput._init_fields(self)
  self\setImageTypes(ImageTypes.new())
  self\setAllowsChildren(false)
  self.actionScriptOutputJPanel = ImageActionScriptOutputJPanel.new(self)
  return self
ImageActionScriptOutput.getActionScriptOutputJPanel = =>
  return self.actionScriptOutputJPanel
java_overload(ImageActionScriptOutput, 'getActionScriptOutputJPanel', 0)
ImageActionScriptOutput.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(ImageActionScriptOutputData.DISPLAY, tostring(self\isDisplay()))
  hashMap\put(ImageActionScriptOutputData.SAVE, tostring(self\isSaved()))
  self.logUtil\putF(require('allbinary_java').to_string('HashMap: ') .. require('allbinary_java').to_string(tostring(hashMap)), self, 'toHashMap()')
  return hashMap
java_overload(ImageActionScriptOutput, 'toHashMap', 0)
ImageActionScriptOutput.toXmlNode = (document) =>
  node = java_super(BasicProfileActionScriptOutput, 'toXmlNode', 1)(self, document)
  newNode = ModDomHelper.createNodeWithValueNodes(document, ImageActionScriptOutputData.NAME, self\toHashMap())
  newNode\appendChild(self\getImageTypes()\toXmlNode(document))
  node\appendChild(newNode)
  return node
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(ImageActionScriptOutput, 'toXmlNode', 1, jm_fn_4)
ImageActionScriptOutput.process = (frame) =>
  ImageActionScriptOutputProcessor.process(self, frame)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(ImageActionScriptOutput, 'process', 1, jm_fn_5)
ImageActionScriptOutput.showDialog = =>
  self.actionScriptOutputJPanel\getCapturedImageActionJDialog()\setVisible(true)
  return
java_overload(ImageActionScriptOutput, 'showDialog', 0)
ImageActionScriptOutput.isSaved = =>
  return self.saved
java_overload(ImageActionScriptOutput, 'isSaved', 0)
ImageActionScriptOutput.setSaved = (saved) =>
  self.saved = saved
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ImageActionScriptOutput, 'setSaved', 1, jm_fn_6)
ImageActionScriptOutput.isDisplay = =>
  return self.display
java_overload(ImageActionScriptOutput, 'isDisplay', 0)
ImageActionScriptOutput.setDisplay = (display) =>
  self.display = display
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ImageActionScriptOutput, 'setDisplay', 1, jm_fn_7)
ImageActionScriptOutput.future_toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(' Is Save: ')
  stringBuffer\appendboolean(self\isSaved())
  stringBuffer\append(' Is Display: ')
  stringBuffer\appendboolean(self\isDisplay())
  stringBuffer\append(' ')
  stringBuffer\append(tostring(self\getImageTypes()))
  return tostring(stringBuffer)
java_overload(ImageActionScriptOutput, 'future_toString', 0)
ImageActionScriptOutput.log = =>
  self.logUtil\putF(self\future_toString(), self, 'log')
  return
java_overload(ImageActionScriptOutput, 'log', 0)
ImageActionScriptOutput.getImageTypes = =>
  return self.imageTypes
java_overload(ImageActionScriptOutput, 'getImageTypes', 0)
ImageActionScriptOutput.setImageTypes = (imageTypes) =>
  self.imageTypes = imageTypes
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageTypes'))
  java_overload(ImageActionScriptOutput, 'setImageTypes', 1, jm_fn_8)
ImageActionScriptOutput.NAME = 'Captures'
return ImageActionScriptOutput

