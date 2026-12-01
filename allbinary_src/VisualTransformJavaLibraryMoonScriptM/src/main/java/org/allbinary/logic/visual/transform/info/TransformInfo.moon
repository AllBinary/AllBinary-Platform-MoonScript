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
-- package org.allbinary.logic.visual.transform.info
TransformInfo = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfo'] = TransformInfo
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
Calendar = java_lazy('java.util.Calendar')
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
Encoder = java_lazy('org.allbinary.logic.control.crypt.Encoder')
CryptFileReader = java_lazy('org.allbinary.logic.control.crypt.file.CryptFileReader')
OutputTypeData = java_lazy('org.allbinary.logic.io.OutputTypeData')
AbFilePath = java_lazy('org.allbinary.logic.io.path.AbFilePath')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
TransformInfoDataData = java_lazy('org.allbinary.logic.visual.transform.info.data.TransformInfoDataData')
TransformInfoObjectConfig = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig')
TransformInfoObjectConfigAndManipulatorFactory = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory')
TransformInfoObjectConfigInterface = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface')
TransformInfoTemplateData = java_lazy('org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData')
TransformInfoObjectData = java_lazy('org.allbinary.logic.visual.transform.info.viewObject.TransformInfoObjectData')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfoInterface = require('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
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
TransformInfo.__index = TransformInfo
TransformInfo.className = 'TransformInfo'
TransformInfo.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfo'
TransformInfo.java_implements = ' TransformInfoInterface '
TransformInfo.java_interfaces = ->
  return {TransformInfoInterface}
TransformInfo._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  self.isChild_f = false
  if self.name_f == nil
    self.name_f = nil
  if self.storeName == nil
    self.storeName = nil
  if self.objectFileName == nil
    self.objectFileName = nil
  if self.anyType == nil
    self.anyType = nil
  if self.objectConfigFileName == nil
    self.objectConfigFileName = nil
  if self.objectConfigInterface == nil
    self.objectConfigInterface = nil
  if self.template == nil
    self.template = nil
  if self.templateFileName == nil
    self.templateFileName = nil
  if self.dataFileName == nil
    self.dataFileName = nil
  self.data = StringUtil.getInstance().EMPTY_STRING
  return
TransformInfo._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return TransformInfo._new0(self, ...)
  elseif count == 1
    return TransformInfo._new1(self, ...)
  elseif count == 5
    return TransformInfo._new5(self, ...)
  error('No constructor of TransformInfo takes ' .. count .. ' arguments')
  return
TransformInfo.new = (...) ->
  self = setmetatable({}, TransformInfo)
  TransformInfo._jinit(self, ...)
  return self
TransformInfo._new0 = (self) ->
  TransformInfo._init_fields(self)
  return self
TransformInfo._new1 = (self, name) ->
  TransformInfo._init_fields(self)
  self\setName(name)
  return self
TransformInfo._new5 = (self, name, objectFileName, objectConfigFileName, templateFileName, dataFileName) ->
  TransformInfo._init_fields(self)
  self\setName(name)
  self\setObjectFile(objectFileName)
  self\setObjectConfigFile(objectConfigFileName)
  self\setTemplateFile(templateFileName)
  self\setDataFile(dataFileName)
  return self
TransformInfo.override = (hashMap) =>
  transformInfoData = TransformInfoData.getInstance()
  stringValidationUtil = StringValidationUtil.getInstance()
  aName = hashMap\get(transformInfoData.NAME)
  if not (stringValidationUtil\isEmpty(aName))
    self.name_f = aName
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('TransformInfo properties overridden for: ')
    stringBuffer\append(self\getName())
    stringBuffer\append('\n properties: ')
    stringBuffer\append(tostring(hashMap))
    self.logUtil\putF(tostring(stringBuffer), self, 'override(HashMap hashMap)')
  aStoreName = hashMap\get(StoreFrontData.getInstance().NAME)
  if not (stringValidationUtil\isEmpty(aStoreName))
    self.storeName = aStoreName
  aObjectFileName = hashMap\get(transformInfoData.OBJECTFILENAME)
  if not (stringValidationUtil\isEmpty(aObjectFileName))
    self.objectFileName = aObjectFileName
  stringBuffer = StringMaker.new()
  stringBuffer\append(URLGLOBALS.getMainPath())
  stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
  stringBuffer\append(self.storeName)
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  fileAbPath = AbPath.new(tostring(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
  aObject = hashMap\get(transformInfoData.OBJECT)
  if not (stringValidationUtil\isEmpty(aObject))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('TransformInfo override view Object for: ') .. require('allbinary_java').to_string(self\getName()), self, 'override(HashMap hashMap)')
    fileDataString = CryptFileReader.new(TransformInfoObjectData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectData.getInstance().ENCRYPTED_EXTENSION)\get(AbPath.new(tostring(fileAbPath), aObject))
    if not rawequal(fileDataString, nil)
      self.anyType = fileDataString
  if not (stringValidationUtil\isEmpty(hashMap\get(transformInfoData.OBJECTCONFIG)))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('TransformInfo override ObjectConfig for: ') .. require('allbinary_java').to_string(self\getName()), self, 'override(HashMap hashMap)')
    self\setObjectConfig(hashMap\get(transformInfoData.OBJECTCONFIG))
  objectConfigFileName = hashMap\get(transformInfoData.OBJECTCONFIGFILENAME)
  if not (stringValidationUtil\isEmpty(objectConfigFileName))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('TransformInfo override ObjectConfig File for: ') .. require('allbinary_java').to_string(self\getName()), self, 'override(HashMap hashMap)')
    self\setObjectConfigFile(objectConfigFileName)
  type = hashMap\get(OutputTypeData.getInstance().NAME)
  if not (stringValidationUtil\isEmpty(type))
    if rawequal(self\getObjectConfigInterface(), nil)
      self\setObjectConfigInterface(TransformInfoObjectConfig.new(self))
    self\getObjectConfigInterface()\setOutputTypeName(type)
  aTemplateFileName = hashMap\get(transformInfoData.TEMPLATEFILENAME)
  if not (stringValidationUtil\isEmpty(aTemplateFileName))
    self.templateFileName = aTemplateFileName
  aTemplate = hashMap\get(transformInfoData.TEMPLATE)
  if not (stringValidationUtil\isEmpty(aTemplate))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('TransformInfo override Template for: ') .. require('allbinary_java').to_string(self\getName()), self, 'override(HashMap hashMap)')
    fileDataString = CryptFileReader.new(TransformInfoTemplateData.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION)\get(AbPath.new(tostring(fileAbPath), aTemplate))
    if not (stringValidationUtil\isEmpty(fileDataString))
      self.template = fileDataString
  aDataFileName = hashMap\get(transformInfoData.DATAFILENAME)
  if not (stringValidationUtil\isEmpty(aDataFileName))
    self.dataFileName = aDataFileName
  aData = hashMap\get(transformInfoData.DATA)
  if not (stringValidationUtil\isEmpty(aData))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('TransformInfo override Data for: ') .. require('allbinary_java').to_string(self\getName()), self, 'override(HashMap hashMap)')
    fileDataString = CryptFileReader.new(TransformInfoDataData.getInstance().UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance().ENCRYPTED_EXTENSION)\get(AbPath.new(tostring(fileAbPath), aData))
    if not (stringValidationUtil\isEmpty(fileDataString))
      self.data = fileDataString
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Name: ')
    stringBuffer\append(aName)
    stringBuffer\append('\nTemp Object File: ')
    stringBuffer\append(aObject)
    stringBuffer\append('\nTemp Object Config File: ')
    stringBuffer\append(tostring(self\getObjectConfigFilePath()))
    stringBuffer\append('\nTemp Template File: ')
    stringBuffer\append(aTemplate)
    stringBuffer\append('\nTemp Data File: ')
    stringBuffer\append(aData)
    stringBuffer\append('\nStore Name: ')
    stringBuffer\append(aStoreName)
    stringBuffer\append('\nObjectFile: ')
    stringBuffer\append(self\getObjectFile())
    stringBuffer\append('->TransformInfo')
    self.logUtil\putF(tostring(stringBuffer), self, 'TransformInfoInterface(HashMap)')
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
    self.logUtil\putF(self\log(), self, 'override')
  return
TransformInfo.log = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Name: ')
  stringBuffer\append(self.name_f)
  stringBuffer\append('\nObject File: ')
  stringBuffer\append(self.objectFileName)
  stringBuffer\append('\nObject Config File Path: ')
  stringBuffer\append(self\getObjectConfigFile())
  stringBuffer\append('\nTemplate File: ')
  stringBuffer\append(self.templateFileName)
  stringBuffer\append('\nData File: ')
  stringBuffer\append(self.dataFileName)
  stringBuffer\append('\nStore Name: ')
  stringBuffer\append(self.storeName)
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  stringBuffer\append(self\getObjectFile())
  stringBuffer\append('->TransformInfo')
  stringBuffer\append('TransformInfoInterface(HashMap)')
  return tostring(stringBuffer)
TransformInfo.setName = (value) =>
  self.name_f = value
  return
TransformInfo.setStoreName = (value) =>
  self.storeName = value
  return
TransformInfo.getStoreName = =>
  return self.storeName
TransformInfo.setObject = (anyType) =>
  self.anyType = anyType
  return
TransformInfo.setObjectFile = (value) =>
  self.objectFileName = value
  return
TransformInfo.setTemplate = (value) =>
  self.template = value
  return
TransformInfo.setTemplateFile = (value) =>
  self.templateFileName = value
  return
TransformInfo.setObjectConfigFileName = (value) =>
  self.objectConfigFileName = value
  return
TransformInfo.setObjectConfigFile = (value) =>
  self.objectConfigFileName = value
  self\setObjectConfigInterface(TransformInfoObjectConfigAndManipulatorFactory.getInstance()\getInstance(self.abeClientInformation, self, self\getObjectConfigFilePath()))
  return
TransformInfo.setObjectConfig = (value) =>
  document = DomDocumentHelper.create(value)
  self\setObjectConfigInterface(TransformInfoObjectConfigAndManipulatorFactory.getInstance()\getInstance(self.abeClientInformation, self, document))
  return
TransformInfo.setDataFile = (value) =>
  self.dataFileName = value
  return
TransformInfo.setData = (value) =>
  self.data = value
  return
TransformInfo.getName = =>
  return self.name_f
TransformInfo.getObject = =>
  return self.anyType
TransformInfo.getObjectFile = =>
  return self.objectFileName
TransformInfo.getTemplate = =>
  return self.template
TransformInfo.getTemplateFile = =>
  return self.templateFileName
TransformInfo.getTemplateFilePath = =>
  return AbFilePath.new(self\getTemplateFile())
TransformInfo.getObjectConfigFilePath = =>
  return AbFilePath.new(self\getObjectConfigFile())
TransformInfo.getDataFilePath = =>
  return AbFilePath.new(self\getDataFile())
TransformInfo.getObjectConfigFile = =>
  return self.objectConfigFileName
TransformInfo.getData = =>
  stringValidationUtil = StringValidationUtil.getInstance()
  dataFileString = self\getDataFile()
  if not (stringValidationUtil\isEmpty(dataFileString))
    jm_fn_3 = ->
      fileData = CryptFileReader.new(TransformInfoDataData.getInstance().UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance().ENCRYPTED_EXTENSION)\get(self\getDataFilePath())
      if not (stringValidationUtil\isEmpty(self.data))
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
          self.logUtil\putF(require('allbinary_java').to_string('Data File overriding existing data: ') .. require('allbinary_java').to_string(self\getDataFilePath()), self, 'getData()')
      self.data = fileData
      return
    try_ok, try_error, try_value = pcall(jm_fn_3)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\put(require('allbinary_java').to_string('Could Not Load Data from: ') .. require('allbinary_java').to_string(self\getDataFile()), self, 'getData()', e)
  jm_fn_4 = ->
    if not (stringValidationUtil\isEmpty(self.data))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\putF(require('allbinary_java').to_string('Data: ') .. require('allbinary_java').to_string(XmlDocumentHelper.toString(DomDocumentHelper.create(self.data))), self, 'getData()')
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Name: ')
        stringBuffer\append(self.name_f)
        stringBuffer\append('\nEmpty Data For: ')
        stringBuffer\append(dataFileString)
        stringBuffer\append('\nPath: ')
        stringBuffer\append(self\getDataFilePath()\toFileSystemString())
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
          self.logUtil\putF(tostring(stringBuffer), self, 'getData()')
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put(require('allbinary_java').to_string('Could Not Preview Data: ') .. require('allbinary_java').to_string(self.data), self, 'getData()', e)
  return self.data
TransformInfo.getDataDocument = =>
  localData = self\getData()
  stringValidationUtil = StringValidationUtil.getInstance()
  if stringValidationUtil\isEmpty(localData)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\putF('No Data So Creating New Document', self, 'getDataDocument()')
    return DomDocumentHelper.create()
  else
    document = DomDocumentHelper.create(localData)
    return document
  return
TransformInfo.getDataFile = =>
  return self.dataFileName
TransformInfo.toHashMap = =>
  transformInfoData = TransformInfoData.getInstance()
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(transformInfoData.NAME, self.name_f)
  hashMap\put(StoreFrontData.getInstance().NAME, self.storeName)
  hashMap\put(transformInfoData.OBJECTFILENAME, self.objectFileName)
  hashMap\put(transformInfoData.OBJECT, self.anyType)
  hashMap\put(transformInfoData.OBJECTCONFIGFILENAME, self\getObjectConfigFile())
  hashMap\put(transformInfoData.OBJECTCONFIG, Encoder.encode({string.byte(tostring(self\getObjectConfigInterface()), 1, -1)}))
  hashMap\put(transformInfoData.TEMPLATEFILENAME, self.templateFileName)
  hashMap\put(transformInfoData.TEMPLATE, self.template)
  hashMap\put(transformInfoData.DATAFILENAME, self.dataFileName)
  hashMap\put(transformInfoData.DATA, Encoder.encode({string.byte(self.data, 1, -1)}))
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  hashMap\put(EntryData.getInstance().LASTMODIFIED, time)
  return hashMap
TransformInfo.toVector = =>
  vector = BasicArrayListD.new()
  vector\add(self.name_f)
  vector\add(self.storeName)
  vector\add(self.objectFileName)
  vector\add(self.anyType)
  vector\add(self\getObjectConfigFile())
  vector\add(Encoder.encode({string.byte(tostring(self\getObjectConfigInterface()), 1, -1)}))
  vector\add(self.templateFileName)
  vector\add(self.template)
  vector\add(self.dataFileName)
  vector\add(Encoder.encode({string.byte(self.data, 1, -1)}))
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  vector\add(time)
  vector\add(time)
  return vector
TransformInfo.getKey = =>
  return self\getName()
TransformInfo.setChild = =>
  self.isChild_f = true
  return
TransformInfo.isChild = =>
  return self.isChild_f
TransformInfo.getObjectConfigInterface = =>
  return self.objectConfigInterface
TransformInfo.setObjectConfigInterface = (objectConfigInterface) =>
  self.objectConfigInterface = objectConfigInterface
  return
return TransformInfo

