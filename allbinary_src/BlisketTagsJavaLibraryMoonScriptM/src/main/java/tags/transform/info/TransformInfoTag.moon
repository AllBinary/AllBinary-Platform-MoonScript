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
-- package tags.transform.info
TransformInfoTag = {}
package.loaded['tags.transform.info.TransformInfoTag'] = TransformInfoTag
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
JspTagException = java_lazy('javax.servlet.jsp.JspTagException')
TagHelperFactoryInterface = java_lazy('admin.taghelpers.TagHelperFactoryInterface')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
AbResponseHandler = java_lazy('org.allbinary.logic.communication.http.request.AbResponseHandler')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
OutputTypeData = java_lazy('org.allbinary.logic.io.OutputTypeData')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoRequestHelperFactory = java_lazy('taghelpers.transform.info.TransformInfoRequestHelperFactory')
ModifyTag = require('tags.ModifyTag')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
TransformInfoTag.__index = TransformInfoTag
TransformInfoTag.className = 'TransformInfoTag'
TransformInfoTag.javaClassName = 'tags.transform.info.TransformInfoTag'
setmetatable(TransformInfoTag, {__index: ModifyTag})
TransformInfoTag._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.name_f == nil
    self.name_f = nil
  if self.storeName == nil
    self.storeName = nil
  if self.objectFile == nil
    self.objectFile = nil
  if self.anyType == nil
    self.anyType = nil
  if self.objectConfigFile == nil
    self.objectConfigFile = nil
  if self.objectConfig == nil
    self.objectConfig = nil
  if self.templateFile == nil
    self.templateFile = nil
  if self.template == nil
    self.template = nil
  if self.dataFile == nil
    self.dataFile = nil
  if self.data == nil
    self.data = nil
  if self.type == nil
    self.type = nil
  return
TransformInfoTag._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return TransformInfoTag._new0(self, ...)
  elseif count == 1
    return TransformInfoTag._new1(self, ...)
  error('No constructor of TransformInfoTag takes ' .. count .. ' arguments')
  return
TransformInfoTag.new = (...) ->
  self = setmetatable({}, TransformInfoTag)
  TransformInfoTag._jinit(self, ...)
  return self
TransformInfoTag._new0 = (self) ->
  java_super_init(ModifyTag, self, TransformInfoRequestHelperFactory.new())
  TransformInfoTag._init_fields(self)
  return self
TransformInfoTag._new1 = (self, tagHelperFactoryInterface) ->
  java_super_init(ModifyTag, self, tagHelperFactoryInterface)
  TransformInfoTag._init_fields(self)
  return self
TransformInfoTag.setName = (value) =>
  self.name_f = value
  self\getPropertiesHashMap()\put(TransformInfoData.getInstance().NAME, self.name_f)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoTag, 'setName', 1, jm_fn_3)
TransformInfoTag.setStoreName = (value) =>
  self.storeName = value
  self\getPropertiesHashMap()\put(StoreFrontData.getInstance().NAME, self.storeName)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoTag, 'setStoreName', 1, jm_fn_4)
TransformInfoTag.setObjectFile = (value) =>
  self.objectFile = value
  self\getPropertiesHashMap()\put(TransformInfoData.getInstance().OBJECTFILENAME, self.objectFile)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoTag, 'setObjectFile', 1, jm_fn_5)
TransformInfoTag.setObject = (value) =>
  self.anyType = value
  self\getPropertiesHashMap()\put(TransformInfoData.getInstance().OBJECT, self.anyType)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoTag, 'setObject', 1, jm_fn_6)
TransformInfoTag.setTemplateFile = (value) =>
  self.templateFile = value
  self\getPropertiesHashMap()\put(TransformInfoData.getInstance().TEMPLATEFILENAME, self.templateFile)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoTag, 'setTemplateFile', 1, jm_fn_7)
TransformInfoTag.setTemplate = (value) =>
  self.template = value
  self\getPropertiesHashMap()\put(TransformInfoData.getInstance().TEMPLATE, self.template)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoTag, 'setTemplate', 1, jm_fn_8)
TransformInfoTag.setDataFile = (value) =>
  self.dataFile = value
  self\getPropertiesHashMap()\put(TransformInfoData.getInstance().DATAFILENAME, self.dataFile)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoTag, 'setDataFile', 1, jm_fn_9)
TransformInfoTag.setData = (value) =>
  self.data = value
  self\getPropertiesHashMap()\put(TransformInfoData.getInstance().DATA, self.data)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoTag, 'setData', 1, jm_fn_10)
TransformInfoTag.setObjectConfigFile = (value) =>
  self.objectConfigFile = value
  self\getPropertiesHashMap()\put(TransformInfoData.getInstance().OBJECTCONFIGFILENAME, self.objectConfigFile)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoTag, 'setObjectConfigFile', 1, jm_fn_11)
TransformInfoTag.setObjectConfig = (value) =>
  self.objectConfig = value
  self\getPropertiesHashMap()\put(TransformInfoData.getInstance().OBJECTCONFIG, self.objectConfig)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoTag, 'setObjectConfig', 1, jm_fn_12)
TransformInfoTag.setType = (value) =>
  self.type = value
  self\getPropertiesHashMap()\put(OutputTypeData.getInstance().NAME, self.type)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
    self.logUtil\putF(require('allbinary_java').to_string('TransformInfoTag type set: ') .. require('allbinary_java').to_string(self.type), self, 'setType')
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoTag, 'setType', 1, jm_fn_13)
TransformInfoTag.getName = =>
  return self.name_f
java_overload(TransformInfoTag, 'getName', 0)
TransformInfoTag.getObjectFile = =>
  return self.objectFile
java_overload(TransformInfoTag, 'getObjectFile', 0)
TransformInfoTag.doStartTag = =>
  jm_fn_14 = ->
    do
      return '__jreturn', java_super(ModifyTag, 'doStartTag', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_14)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    AbResponseHandler.sendJspTagRedirect(self.pageContext, e)
    return self.SKIP_BODY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(TransformInfoTag, 'doStartTag', 0)
return TransformInfoTag

