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
-- package org.allbinary.logic.communication.log.config
LogConfig = {}
package.loaded['org.allbinary.logic.communication.log.config.LogConfig'] = LogConfig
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
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogConfigType = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigType')
LogConfigTypeData = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeData')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
LogConfigTypesData = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypesData')
AbFileLocalInputStream = java_lazy('org.allbinary.logic.io.AbFileLocalInputStream')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
BooleanUtil = java_lazy('org.allbinary.logic.java.bool.BooleanUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigData = java_lazy('org.allbinary.logic.communication.log.config.LogConfigData')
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
LogConfig.__index = LogConfig
LogConfig.className = 'LogConfig'
LogConfig.javaClassName = 'org.allbinary.logic.communication.log.config.LogConfig'
LogConfig._init_fields = =>
  if self.isEnabled_f_pLogConfig == nil
    self.isEnabled_f_pLogConfig = false
  if self.name_f_pLogConfig == nil
    self.name_f_pLogConfig = nil
  if self.description_pLogConfig == nil
    self.description_pLogConfig = nil
  if self.path_pLogConfig == nil
    self.path_pLogConfig = nil
  if self.fileName_pLogConfig == nil
    self.fileName_pLogConfig = nil
  return
LogConfig._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 4
    return LogConfig._new4(self, ...)
  elseif count == 1
    return LogConfig._new1(self, ...)
  error('No constructor of LogConfig takes ' .. count .. ' arguments')
  return
LogConfig.new = (...) ->
  self = setmetatable({}, LogConfig)
  LogConfig._jinit(self, ...)
  return self
LogConfig._new4 = (self, aName, aDescription, aPath, aFileName) ->
  LogConfig._init_fields(self)
  self.isEnabled_f_pLogConfig = false
  self.name_f_pLogConfig = aName
  self.description_pLogConfig = aDescription
  self.path_pLogConfig = aPath
  self.fileName_pLogConfig = aFileName
  return self
LogConfig._new1 = (self, node) ->
  LogConfig._init_fields(self)
  enabledValueNode = DomSearchHelper.getNode(EntryData.getInstance().ENABLE, node\getChildNodes())
  isEnabledString = DomNodeHelper.getTextNodeValue(enabledValueNode)
  self.isEnabled_f_pLogConfig = BooleanUtil.getInstance()\getFromString(isEnabledString)
  logConfigData = LogConfigData.getInstance()
  nameValueNode = DomSearchHelper.getNode(logConfigData.NAME, node\getChildNodes())
  self.name_f_pLogConfig = DomNodeHelper.getTextNodeValue(nameValueNode)
  descriptionValueNode = DomSearchHelper.getNode(logConfigData.DESCRIPTION, node\getChildNodes())
  self.description_pLogConfig = DomNodeHelper.getTextNodeValue(descriptionValueNode)
  fileValueNode = DomSearchHelper.getNode(logConfigData.FILE, node\getChildNodes())
  self.fileName_pLogConfig = DomNodeHelper.getTextNodeValue(fileValueNode)
  return self
LogConfig.getName = =>
  return self.name_f_pLogConfig
LogConfig.isEnabled = =>
  return self.isEnabled_f_pLogConfig
LogConfig.enable = =>
  self.isEnabled_f_pLogConfig = true
  return
LogConfig.disable = =>
  self.isEnabled_f_pLogConfig = false
  return
LogConfig.getDescription = =>
  return self.description_pLogConfig
LogConfig.getFileName = =>
  return self.fileName_pLogConfig
LogConfig.setName = (value) =>
  self.name_f_pLogConfig = value
  return
LogConfig.setDescription = (value) =>
  self.description_pLogConfig = value
  return
LogConfig.setPath = (value) =>
  self.path_pLogConfig = value
  return
LogConfig.setFileName = (value) =>
  self.fileName_pLogConfig = value
  return
LogConfig.getDoc = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(URLGLOBALS.getWebappPath())
  stringBuffer\append(PATH_GLOBALS.getInstance().INIT_PATH)
  stringBuffer\append(self\getFileName())
  file = AbFile.createAbFile(require('allbinary_java').to_string(stringBuffer))
  document = DomDocumentHelper.create(AbFileLocalInputStream.new(file))
  return document
LogConfig.getTypeVector = =>
  logKeyVector = BasicArrayListD.new()
  document = self\getDoc()
  logConfigTypesNodeList = document\getElementsByTagName(LogConfigTypesData.getInstance().NAME)
  logConfigTypesNode = logConfigTypesNodeList\item(0)
  logConfigTypeNodeVector = DomSearchHelper.getAllNodes(LogConfigTypeData.getInstance().NAME, logConfigTypesNode\getChildNodes())
  size = logConfigTypeNodeVector\size()
  for i = 0, size - 1
    node = logConfigTypeNodeVector\get(i)
    logType = LogConfigTypes.getInstance(node)
    logKeyVector\add(logType)
  return logKeyVector
return LogConfig

