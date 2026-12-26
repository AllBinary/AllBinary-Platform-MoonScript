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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
GenericProfiles.__index = GenericProfiles
GenericProfiles.className = 'GenericProfiles'
GenericProfiles.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles'
GenericProfiles.java_implements = ' DomNodeInterface DomDocumentMappingInterface '
GenericProfiles.java_interfaces = ->
  return {DomNodeInterface, DomDocumentMappingInterface}
GenericProfiles._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.hashMap_pGenericProfiles == nil
    self.hashMap_pGenericProfiles = nil
  if self.profilesDefaultListModelHelper_pGenericProfiles == nil
    self.profilesDefaultListModelHelper_pGenericProfiles = nil
  if self.fileName_pGenericProfiles == nil
    self.fileName_pGenericProfiles = nil
  return
GenericProfiles._jinit = (self, fileName) ->
  GenericProfiles._init_fields(self)
  self.fileName_pGenericProfiles = fileName
  self.profilesDefaultListModelHelper_pGenericProfiles = DefaultListModelHelper.new()
  self.hashMap_pGenericProfiles = StdUtil.getInstance()\createHashMap()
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
    document = DomDocumentHelper.create(string.sub(data, (0) + 1, (((endIndex + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    nodeList = document\getElementsByTagName(GenericProfilesData.NAME)
    self.logUtil\putF('Number Of Profiles Specified: ' .. require('allbinary_java').to_string(nodeList\getLength()), self, 'Contructor')
    if not rawequal(nodeList, nil)
      self\initProfiles(nodeList\item(0))
    else
      error(require('java.lang.Exception').new(require('allbinary_java').to_string(GenericProfileActionData.NAME) .. ' Name Node Node Children'), 0)
    self.logUtil\putF('Loaded: ' .. require('allbinary_java').to_string(self.hashMap_pGenericProfiles\size()) .. ' Configuration Profile Actions', self, 'Contructor')
  else
    self.logUtil\putF('No Generic Profile: ' .. require('allbinary_java').to_string(fileName), self, 'Contructor')
  self\getDefaultListModelHelper()\initDefaultModelList()
  return self
GenericProfiles.new = (...) ->
  self = setmetatable({}, GenericProfiles)
  GenericProfiles._jinit(self, ...)
  return self
GenericProfiles.initProfiles = (node) =>
  nodeList = node\getChildNodes()
  do
    index = 0
    while index < nodeList\getLength()
      profileNameNode = nodeList\item(index)
      if rawequal(((profileNameNode\getNodeName() < GenericProfileData.NAME and (-1)) or (profileNameNode\getNodeName() > GenericProfileData.NAME and 1) or 0), 0)
        genericProfile = GenericProfile.new(profileNameNode)
        self.hashMap_pGenericProfiles\put(genericProfile\getName(), genericProfile)
        self\getDefaultListModelHelper()\add(genericProfile\getName())
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
GenericProfiles.getDefaultListModelHelper = =>
  return self.profilesDefaultListModelHelper_pGenericProfiles
GenericProfiles.get = (name) =>
  genericProfile = self.hashMap_pGenericProfiles\get(name)
  if rawequal(genericProfile, nil)
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF('No Generic Profile Named: ' .. require('allbinary_java').to_string(name) .. ' availability was: ' .. require('allbinary_java').to_string(self.hashMap_pGenericProfiles), self, commonStrings.GET)
  return genericProfile
GenericProfiles.add = (name) =>
  self.hashMap_pGenericProfiles\put(name, GenericProfile.new(name))
  self\getDefaultListModelHelper()\add(name)
  self\getDefaultListModelHelper()\initDefaultModelList()
  self\save()
  return
GenericProfiles.remove = (name) =>
  self.hashMap_pGenericProfiles\remove(name)
  self\getDefaultListModelHelper()\remove(name)
  self\getDefaultListModelHelper()\initDefaultModelList()
  self\save()
  return
GenericProfiles.toXmlNode = (document) =>
  node = document\createElement(GenericProfilesData.NAME)
  set = self.hashMap_pGenericProfiles\keySet()
  nameArray = set\toArray()
  size = (nameArray.n or (#nameArray))
  for index = 0, size - 1
    genericProfile = self.hashMap_pGenericProfiles\get(nameArray[index + 1])
    node\appendChild(genericProfile\toXmlNode(document))
  return node
GenericProfiles.toXmlDoc = =>
  document = DomDocumentHelper.create()
  node = self\toXmlNode(document)
  document\appendChild(node)
  return document
GenericProfiles.save = =>
  idFile = FileOutputStream.new(self.fileName_pGenericProfiles)
  idOutData = DataOutputStream.new(idFile)
  documentString = XmlDocumentHelper.toString(self\toXmlDoc())
  idOutData\writeBytes(documentString)
  return
GenericProfiles.DEFAULT_PROFILES_PATH = './modules/configs/profiles/'
GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH = require('allbinary_java').to_string(GenericProfiles.DEFAULT_PROFILES_PATH) .. 'actions/'
GenericProfiles.DEFAULT_FILE = require('allbinary_java').to_string(GenericProfiles.DEFAULT_PROFILES_PATH) .. 'profiles.xml'
return GenericProfiles

