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
-- package org.allbinary.input.automation.module.generic.configuration.profile
GenericProfiles = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles'] = GenericProfiles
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
GenericProfileActionData = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
GenericProfile = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile')
GenericProfileData = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileData')
GenericProfilesData = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfilesData')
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
GenericProfiles.__index = GenericProfiles
GenericProfiles.className = 'GenericProfiles'
GenericProfiles.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles'
GenericProfiles.java_implements = ' DomNodeInterface DomDocumentMappingInterface '
GenericProfiles.java_interfaces = ->
  return {DomNodeInterface, DomDocumentMappingInterface}
GenericProfiles._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.hashMap == nil
    self.hashMap = nil
  if self.profilesDefaultListModelHelper == nil
    self.profilesDefaultListModelHelper = nil
  if self.fileName == nil
    self.fileName = nil
  return
GenericProfiles._jinit = (self, fileName) ->
  GenericProfiles._init_fields(self)
  self.fileName = fileName
  self.profilesDefaultListModelHelper = DefaultListModelHelper.new()
  self.hashMap = StdUtil.getInstance()\createHashMap()
  if File.new(fileName)\isFile()
    bytes = java_typed_array('B', java_new_array(0, 100000))
    idFile = FileInputStream.new(fileName)
    length = idFile\read(bytes)
    jm_fn_4 = (value) ->
      parts = {}
      for index = 1, value.n or (#value)
        parts[index] = string.char(value[index] & 0xFF)
      return table.concat(parts)
    data = (jm_fn_4)(bytes)
    endIndex = data\lastIndexOf('>')
    document = DomDocumentHelper.create(string.sub(data, (0) + 1, endIndex + 1))
    nodeList = document\getElementsByTagName(GenericProfilesData.NAME)
    self.logUtil\putF(require('allbinary_java').to_string('Number Of Profiles Specified: ') .. require('allbinary_java').to_string(nodeList\getLength()), self, 'Contructor')
    if not rawequal(nodeList, nil)
      self\initProfiles(nodeList\item(0))
    else
      error(require('java.lang.Exception').new(require('allbinary_java').to_string(GenericProfileActionData.NAME) .. require('allbinary_java').to_string(' Name Node Node Children')), 0)
    self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string('Loaded: ') .. require('allbinary_java').to_string(self.hashMap\size())) .. require('allbinary_java').to_string(' Configuration Profile Actions'), self, 'Contructor')
  else
    self.logUtil\putF(require('allbinary_java').to_string('No Generic Profile: ') .. require('allbinary_java').to_string(fileName), self, 'Contructor')
  self\getDefaultListModelHelper()\initDefaultModelList()
  return self
GenericProfiles.new = (...) ->
  self = setmetatable({}, GenericProfiles)
  GenericProfiles._jinit(self, ...)
  return self
GenericProfiles.initProfiles = (node) =>
  nodeList = node\getChildNodes()
  for index = 0, nodeList\getLength() - 1
    profileNameNode = nodeList\item(index)
    if rawequal(profileNameNode\getNodeName()\compareTo(GenericProfileData.NAME), 0)
      genericProfile = GenericProfile.new(profileNameNode)
      self.hashMap\put(genericProfile\getName(), genericProfile)
      self\getDefaultListModelHelper()\add(genericProfile\getName())
  return
GenericProfiles.getDefaultListModelHelper = =>
  return self.profilesDefaultListModelHelper
GenericProfiles.get = (name) =>
  genericProfile = self.hashMap\get(name)
  if rawequal(genericProfile, nil)
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('No Generic Profile Named: ') .. require('allbinary_java').to_string(name)) .. require('allbinary_java').to_string(' availability was: ')) .. require('allbinary_java').to_string(self.hashMap), self, commonStrings.GET)
  return genericProfile
GenericProfiles.add = (name) =>
  self.hashMap\put(name, GenericProfile.new(name))
  self\getDefaultListModelHelper()\add(name)
  self\getDefaultListModelHelper()\initDefaultModelList()
  self\save()
  return
GenericProfiles.remove = (name) =>
  self.hashMap\remove(name)
  self\getDefaultListModelHelper()\remove(name)
  self\getDefaultListModelHelper()\initDefaultModelList()
  self\save()
  return
GenericProfiles.toXmlNode = (document) =>
  node = document\createElement(GenericProfilesData.NAME)
  set = self.hashMap\keySet()
  nameArray = set\toArray()
  size = (nameArray.n or (#nameArray))
  for index = 0, size - 1
    genericProfile = self.hashMap\get(nameArray[index + 1])
    node\appendChild(genericProfile\toXmlNode(document))
  return node
GenericProfiles.toXmlDoc = =>
  document = DomDocumentHelper.create()
  node = self\toXmlNode(document)
  document\appendChild(node)
  return document
GenericProfiles.save = =>
  idFile = FileOutputStream.new(self.fileName)
  idOutData = DataOutputStream.new(idFile)
  documentString = XmlDocumentHelper.toString(self\toXmlDoc())
  idOutData\writeBytes(documentString)
  return
GenericProfiles.DEFAULT_PROFILES_PATH = './modules/configs/profiles/'
GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH = require('allbinary_java').to_string(GenericProfiles.DEFAULT_PROFILES_PATH) .. require('allbinary_java').to_string('actions/')
GenericProfiles.DEFAULT_FILE = require('allbinary_java').to_string(GenericProfiles.DEFAULT_PROFILES_PATH) .. require('allbinary_java').to_string('profiles.xml')
return GenericProfiles

