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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
ImageActionScriptOutput.__index = ImageActionScriptOutput
ImageActionScriptOutput.className = 'ImageActionScriptOutput'
ImageActionScriptOutput.javaClassName = 'org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput'
setmetatable(ImageActionScriptOutput, {__index: BasicProfileActionScriptOutput})
ImageActionScriptOutput.java_implements = ' ImageActionScriptOutputInterface '
ImageActionScriptOutput.java_interfaces = ->
  return {ImageActionScriptOutputInterface}
ImageActionScriptOutput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.saved_pImageActionScriptOutput = false
  self.display_pImageActionScriptOutput = false
  if self.imageTypes_pImageActionScriptOutput == nil
    self.imageTypes_pImageActionScriptOutput = nil
  if self.actionScriptOutputJPanel_pImageActionScriptOutput == nil
    self.actionScriptOutputJPanel_pImageActionScriptOutput = nil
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
      if rawequal(((childNode\getNodeName() < ImageActionScriptOutputData.SAVE and (-1)) or (childNode\getNodeName() > ImageActionScriptOutputData.SAVE and 1) or 0), 0)
        booleanString = DomNodeHelper.getTextNodeValue(childNode)
        self\setSaved(booleanString)
      elseif rawequal(((childNode\getNodeName() < ImageActionScriptOutputData.DISPLAY and (-1)) or (childNode\getNodeName() > ImageActionScriptOutputData.DISPLAY and 1) or 0), 0)
        booleanString = DomNodeHelper.getTextNodeValue(childNode)
        self\setSaved(booleanString)
      elseif rawequal(((childNode\getNodeName() < ImageActionScriptOutputData.TYPES and (-1)) or (childNode\getNodeName() > ImageActionScriptOutputData.TYPES and 1) or 0), 0)
        self\setImageTypes(ImageTypes.new(childNode))
      else
        error(require('java.lang.Exception').new('Action Script Output Unknown Node'), 0)
  else
    error(require('java.lang.Exception').new('Action Script Output Node Null'), 0)
  self\setAllowsChildren(false)
  self.actionScriptOutputJPanel_pImageActionScriptOutput = ImageActionScriptOutputJPanel.new(self)
  return self
ImageActionScriptOutput._new0 = (self) ->
  java_super_init(BasicProfileActionScriptOutput, self, ImageActionScriptOutput.NAME)
  ImageActionScriptOutput._init_fields(self)
  self\setImageTypes(ImageTypes.new())
  self\setAllowsChildren(false)
  self.actionScriptOutputJPanel_pImageActionScriptOutput = ImageActionScriptOutputJPanel.new(self)
  return self
ImageActionScriptOutput.getActionScriptOutputJPanel = =>
  return self.actionScriptOutputJPanel_pImageActionScriptOutput
java_overload(ImageActionScriptOutput, 'getActionScriptOutputJPanel', 0, nil, '')
ImageActionScriptOutput.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(ImageActionScriptOutputData.DISPLAY, tostring(self\isDisplay()))
  hashMap\put(ImageActionScriptOutputData.SAVE, tostring(self\isSaved()))
  self.logUtil\putF('HashMap: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(hashMap)), self, 'toHashMap()')
  return hashMap
java_overload(ImageActionScriptOutput, 'toHashMap', 0, nil, '')
ImageActionScriptOutput.toXmlNode = (document) =>
  node = java_super(BasicProfileActionScriptOutput, 'toXmlNode', 1)(self, document)
  newNode = ModDomHelper.createNodeWithValueNodes(document, ImageActionScriptOutputData.NAME, self\toHashMap())
  newNode\appendChild(self\getImageTypes()\toXmlNode(document))
  node\appendChild(newNode)
  return node
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(ImageActionScriptOutput, 'toXmlNode', 1, jm_fn_4, 'ClassOrInterfaceType:Document')
ImageActionScriptOutput.process = (frame) =>
  ImageActionScriptOutputProcessor.process(self, frame)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(ImageActionScriptOutput, 'process', 1, jm_fn_5, 'ClassOrInterfaceType:Long')
ImageActionScriptOutput.showDialog = =>
  self.actionScriptOutputJPanel_pImageActionScriptOutput\getCapturedImageActionJDialog()\setVisible(true)
  return
java_overload(ImageActionScriptOutput, 'showDialog', 0, nil, '')
ImageActionScriptOutput.isSaved = =>
  return self.saved_pImageActionScriptOutput
java_overload(ImageActionScriptOutput, 'isSaved', 0, nil, '')
ImageActionScriptOutput.setSaved = (saved) =>
  self.saved_pImageActionScriptOutput = saved
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ImageActionScriptOutput, 'setSaved', 1, jm_fn_6, 'BOOLEAN:')
ImageActionScriptOutput.isDisplay = =>
  return self.display_pImageActionScriptOutput
java_overload(ImageActionScriptOutput, 'isDisplay', 0, nil, '')
ImageActionScriptOutput.setDisplay = (display) =>
  self.display_pImageActionScriptOutput = display
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ImageActionScriptOutput, 'setDisplay', 1, jm_fn_7, 'BOOLEAN:')
ImageActionScriptOutput.future_toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(' Is Save: ')
  stringBuffer\appendboolean(self\isSaved())
  stringBuffer\append(' Is Display: ')
  stringBuffer\appendboolean(self\isDisplay())
  stringBuffer\append(' ')
  stringBuffer\append(require('allbinary_java').to_string(self\getImageTypes()))
  return require('allbinary_java').to_string(stringBuffer)
java_overload(ImageActionScriptOutput, 'future_toString', 0, nil, '')
ImageActionScriptOutput.log = =>
  self.logUtil\putF(self\future_toString(), self, 'log')
  return
java_overload(ImageActionScriptOutput, 'log', 0, nil, '')
ImageActionScriptOutput.getImageTypes = =>
  return self.imageTypes_pImageActionScriptOutput
java_overload(ImageActionScriptOutput, 'getImageTypes', 0, nil, '')
ImageActionScriptOutput.setImageTypes = (imageTypes) =>
  self.imageTypes_pImageActionScriptOutput = imageTypes
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageTypes'))
  java_overload(ImageActionScriptOutput, 'setImageTypes', 1, jm_fn_8, 'ClassOrInterfaceType:ImageTypes')
ImageActionScriptOutput.NAME = 'Captures'
return ImageActionScriptOutput

