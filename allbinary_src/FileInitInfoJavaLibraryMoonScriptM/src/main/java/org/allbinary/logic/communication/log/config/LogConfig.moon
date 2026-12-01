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
LogConfig.__index = LogConfig
LogConfig.className = 'LogConfig'
LogConfig.javaClassName = 'org.allbinary.logic.communication.log.config.LogConfig'
LogConfig._init_fields = =>
  if self.isEnabled_f == nil
    self.isEnabled_f = false
  if self.name_f == nil
    self.name_f = nil
  if self.description == nil
    self.description = nil
  if self.path == nil
    self.path = nil
  if self.fileName == nil
    self.fileName = nil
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
  self.isEnabled_f = false
  self.name_f = aName
  self.description = aDescription
  self.path = aPath
  self.fileName = aFileName
  return self
LogConfig._new1 = (self, node) ->
  LogConfig._init_fields(self)
  enabledValueNode = DomSearchHelper.getNode(EntryData.getInstance().ENABLE, node\getChildNodes())
  isEnabledString = DomNodeHelper.getTextNodeValue(enabledValueNode)
  self.isEnabled_f = BooleanUtil.getInstance()\getFromString(isEnabledString)
  logConfigData = LogConfigData.getInstance()
  nameValueNode = DomSearchHelper.getNode(logConfigData.NAME, node\getChildNodes())
  self.name_f = DomNodeHelper.getTextNodeValue(nameValueNode)
  descriptionValueNode = DomSearchHelper.getNode(logConfigData.DESCRIPTION, node\getChildNodes())
  self.description = DomNodeHelper.getTextNodeValue(descriptionValueNode)
  fileValueNode = DomSearchHelper.getNode(logConfigData.FILE, node\getChildNodes())
  self.fileName = DomNodeHelper.getTextNodeValue(fileValueNode)
  return self
LogConfig.getName = =>
  return self.name_f
LogConfig.isEnabled = =>
  return self.isEnabled_f
LogConfig.enable = =>
  self.isEnabled_f = true
  return
LogConfig.disable = =>
  self.isEnabled_f = false
  return
LogConfig.getDescription = =>
  return self.description
LogConfig.getFileName = =>
  return self.fileName
LogConfig.setName = (value) =>
  self.name_f = value
  return
LogConfig.setDescription = (value) =>
  self.description = value
  return
LogConfig.setPath = (value) =>
  self.path = value
  return
LogConfig.setFileName = (value) =>
  self.fileName = value
  return
LogConfig.getDoc = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(URLGLOBALS.getWebappPath())
  stringBuffer\append(PATH_GLOBALS.getInstance().INIT_PATH)
  stringBuffer\append(self\getFileName())
  file = AbFile.createAbFile(tostring(stringBuffer))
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

