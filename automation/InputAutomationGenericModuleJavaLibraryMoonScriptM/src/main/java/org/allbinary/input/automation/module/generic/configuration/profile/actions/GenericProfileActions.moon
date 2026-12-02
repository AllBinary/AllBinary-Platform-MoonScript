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
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions
GenericProfileActions = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions'] = GenericProfileActions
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
DataOutputStream = java_lazy('java.io.DataOutputStream')
File = java_lazy('java.io.File')
FileInputStream = java_lazy('java.io.FileInputStream')
FileOutputStream = java_lazy('java.io.FileOutputStream')
HashMap = java_lazy('java.util.HashMap')
Set = java_lazy('java.util.Set')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
DomDocumentMappingInterface = java_lazy('org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface')
DefaultListModelHelper = java_lazy('org.allbinary.input.automation.module.DefaultListModelHelper')
GenericProfiles = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonDataFileStrings = java_lazy('org.allbinary.logic.io.file.CommonDataFileStrings')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
GenericProfileAction = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction')
GenericProfileActionData = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData')
GenericProfileActionsData = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsData')
GenericProfileActionsJPanel = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
GenericProfileActions.__index = GenericProfileActions
GenericProfileActions.className = 'GenericProfileActions'
GenericProfileActions.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions'
GenericProfileActions.java_implements = ' DomNodeInterface DomDocumentMappingInterface '
GenericProfileActions.java_interfaces = ->
  return {DomNodeInterface, DomDocumentMappingInterface}
GenericProfileActions._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonFileStrings = CommonDataFileStrings.getInstance()
  if self.name_f == nil
    self.name_f = nil
  if self.genericProfileActionsJPanel == nil
    self.genericProfileActionsJPanel = nil
  if self.actionsDefaultListModelHelper == nil
    self.actionsDefaultListModelHelper = nil
  if self.hashMap == nil
    self.hashMap = nil
  return
GenericProfileActions._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return GenericProfileActions._new2(self, ...)
  elseif count == 3
    return GenericProfileActions._new3(self, ...)
  error('No constructor of GenericProfileActions takes ' .. count .. ' arguments')
  return
GenericProfileActions.new = (...) ->
  self = setmetatable({}, GenericProfileActions)
  GenericProfileActions._jinit(self, ...)
  return self
GenericProfileActions._new3 = (self, ...) ->
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'GenericProfileActionsJPanel')) and (java_a2 == nil or java_is(java_a2, 'AbPath')) and (java_a3 == nil or type(java_a3) == 'string')
    return GenericProfileActions._new3_1(self, ...)
  return GenericProfileActions._new3_2(self, ...)
GenericProfileActions._new2 = (self, genericProfileActionsJPanel, name) ->
  GenericProfileActions._init_fields(self)
  self\setName(name)
  self\init(genericProfileActionsJPanel)
  self\load()
  return self
GenericProfileActions._new3_1 = (self, genericProfileActionsJPanel, abPath, name) ->
  GenericProfileActions._init_fields(self)
  self\setName(name)
  self\init(genericProfileActionsJPanel)
  self\load()
  return self
GenericProfileActions._new3_2 = (self, genericProfileActionsJPanel, fileInputStream, name) ->
  GenericProfileActions._init_fields(self)
  self\setName(name)
  self\init(genericProfileActionsJPanel)
  self\fileInit(fileInputStream)
  return self
GenericProfileActions.init = (genericProfileActionsJPanel) =>
  self\setGenericProfileActionsJPanel(genericProfileActionsJPanel)
  self.actionsDefaultListModelHelper = DefaultListModelHelper.new()
  self\setHashMap(HashMap.new())
  return
GenericProfileActions.save = =>
  idFile = FileOutputStream.new(require('allbinary_java').to_string(require('allbinary_java').to_string(GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH) .. require('allbinary_java').to_string(self\getName())) .. require('allbinary_java').to_string(self.commonFileStrings._XML))
  idOutData = DataOutputStream.new(idFile)
  idOutData\writeBytes(XmlDocumentHelper.toString(self\toXmlDoc()))
  return
GenericProfileActions.getFile = (name) =>
  fileName = require('allbinary_java').to_string(require('allbinary_java').to_string(GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH) .. require('allbinary_java').to_string(name)) .. require('allbinary_java').to_string(self.commonFileStrings._XML)
  return File.new(fileName)
GenericProfileActions.load = =>
  file = self\getFile(self\getName())
  if file\isFile()
    idFile = FileInputStream.new(file)
    self\fileInit(idFile)
  else
    self.logUtil\putF(require('allbinary_java').to_string('No Profile: ') .. require('allbinary_java').to_string(file\getAbsolutePath()), self, 'Contructor')
  return
GenericProfileActions.fileInit = (fileInputStream) =>
  bytes = java_typed_array('B', java_new_array(0, 100000))
  length = fileInputStream\read(bytes)
  jm_fn_4 = (value) ->
    parts = {}
    for index = 1, value.n or (#value)
      parts[index] = string.char(value[index] & 0xFF)
    return table.concat(parts)
  data = (jm_fn_4)(bytes)
  endIndex = data\lastIndexOf('>')
  document = DomDocumentHelper.create(string.sub(data, (0) + 1, endIndex + 1))
  nameNodeList = document\getElementsByTagName(GenericProfileActionsData.NAME)
  self.logUtil\putF(require('allbinary_java').to_string('Number Of Profiles Specified: ') .. require('allbinary_java').to_string(nameNodeList\getLength()), self, 'Contructor')
  for index = 0, nameNodeList\getLength() - 1
    node = nameNodeList\item(index)
    nodeList = node\getChildNodes()
    if not rawequal(nodeList, nil)
      self\initActions(nodeList)
    else
      error(require('java.lang.Exception').new(require('allbinary_java').to_string(GenericProfileActionData.NAME) .. require('allbinary_java').to_string(' Name Node Node Children')), 0)
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string('Loaded: ') .. require('allbinary_java').to_string(self\getHashMap()\size())) .. require('allbinary_java').to_string(' Configuration Profile Action(s)'), self, 'Contructor')
  self\getDefaultListModelHelper()\initDefaultModelList()
  return
GenericProfileActions.initActions = (nodeList) =>
  for index = 0, nodeList\getLength() - 1
    actionNode = nodeList\item(index)
    if not rawequal(actionNode, nil)
      genericConfigurationProfileAction = GenericProfileAction.new(self\getGenericProfileActionsJPanel()\getGenericProfileActionJPanel(), actionNode)
      self\getHashMap()\put(genericConfigurationProfileAction\getName(), genericConfigurationProfileAction)
      self\getDefaultListModelHelper()\add(genericConfigurationProfileAction\getName())
    else
      error(require('java.lang.Exception').new(require('allbinary_java').to_string(GenericProfileActionData.NAME) .. require('allbinary_java').to_string(' Node Null')), 0)
  return
GenericProfileActions.getDefaultListModelHelper = =>
  return self.actionsDefaultListModelHelper
GenericProfileActions.getAction = (string_) =>
  return self\getHashMap()\get(string_)
GenericProfileActions.add = (name) =>
  genericProfileAction = GenericProfileAction.new(name)
  self\getHashMap()\put(genericProfileAction\getName(), genericProfileAction)
  self\getDefaultListModelHelper()\add(genericProfileAction\getName())
  self\getDefaultListModelHelper()\initDefaultModelList()
  self\save()
  return
GenericProfileActions.remove = (name) =>
  self\getHashMap()\remove(name)
  self\getDefaultListModelHelper()\remove(name)
  self\getDefaultListModelHelper()\initDefaultModelList()
  self\save()
  return
GenericProfileActions.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  self.logUtil\putF(require('allbinary_java').to_string('HashMap: ') .. require('allbinary_java').to_string(tostring(hashMap)), self, 'toHashMap()')
  return hashMap
GenericProfileActions.toXmlNode = (document) =>
  node = document\createElement(GenericProfileActionsData.NAME)
  set = self\getHashMap()\keySet()
  actionNameArray = set\toArray()
  size = (actionNameArray.n or (#actionNameArray))
  for index = 0, size - 1
    nextActionName = actionNameArray[index + 1]
    nextGenericProfileAction = self\getAction(nextActionName)
    node\appendChild(nextGenericProfileAction\toXmlNode(document))
  return node
GenericProfileActions.toXmlDoc = =>
  document = DomDocumentHelper.create()
  node = self\toXmlNode(document)
  document\appendChild(node)
  return document
GenericProfileActions.getGenericProfileActionsJPanel = =>
  return self.genericProfileActionsJPanel
GenericProfileActions.setGenericProfileActionsJPanel = (genericProfileActionsJPanel) =>
  self.genericProfileActionsJPanel = genericProfileActionsJPanel
  return
GenericProfileActions.getHashMap = =>
  return self.hashMap
GenericProfileActions.setHashMap = (hashMap) =>
  self.hashMap = hashMap
  return
GenericProfileActions.getName = =>
  return self.name_f
GenericProfileActions.setName = (name) =>
  self.name_f = name
  return
GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH = require('allbinary_java').to_string(GenericProfiles.DEFAULT_PROFILES_PATH) .. require('allbinary_java').to_string('actions/')
return GenericProfileActions

