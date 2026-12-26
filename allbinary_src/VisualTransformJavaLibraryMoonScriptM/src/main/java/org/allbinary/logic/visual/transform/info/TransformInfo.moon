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
TransformInfo.__index = TransformInfo
TransformInfo.className = 'TransformInfo'
TransformInfo.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfo'
TransformInfo.java_implements = ' TransformInfoInterface '
TransformInfo.java_interfaces = ->
  return {TransformInfoInterface}
TransformInfo._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.abeClientInformation_pTransformInfo = ServiceClientInformationInterfaceFactory.getInstance()
  self.isChild_f_pTransformInfo = false
  if self.name_f_pTransformInfo == nil
    self.name_f_pTransformInfo = nil
  if self.storeName_pTransformInfo == nil
    self.storeName_pTransformInfo = nil
  if self.objectFileName_pTransformInfo == nil
    self.objectFileName_pTransformInfo = nil
  if self.anyType_pTransformInfo == nil
    self.anyType_pTransformInfo = nil
  if self.objectConfigFileName_pTransformInfo == nil
    self.objectConfigFileName_pTransformInfo = nil
  if self.objectConfigInterface_pTransformInfo == nil
    self.objectConfigInterface_pTransformInfo = nil
  if self.template_pTransformInfo == nil
    self.template_pTransformInfo = nil
  if self.templateFileName_pTransformInfo == nil
    self.templateFileName_pTransformInfo = nil
  if self.dataFileName_pTransformInfo == nil
    self.dataFileName_pTransformInfo = nil
  self.data_pTransformInfo = StringUtil.getInstance().EMPTY_STRING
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
    self.name_f_pTransformInfo = aName
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('TransformInfo properties overridden for: ')
    stringBuffer\append(self\getName())
    stringBuffer\append('\n properties: ')
    stringBuffer\append(require('allbinary_java').to_string(hashMap))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'override(HashMap hashMap)')
  aStoreName = hashMap\get(StoreFrontData.getInstance().NAME)
  if not (stringValidationUtil\isEmpty(aStoreName))
    self.storeName_pTransformInfo = aStoreName
  aObjectFileName = hashMap\get(transformInfoData.OBJECTFILENAME)
  if not (stringValidationUtil\isEmpty(aObjectFileName))
    self.objectFileName_pTransformInfo = aObjectFileName
  stringBuffer = StringMaker.new()
  stringBuffer\append(URLGLOBALS.getMainPath())
  stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
  stringBuffer\append(self.storeName_pTransformInfo)
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  fileAbPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
  aObject = hashMap\get(transformInfoData.OBJECT)
  if not (stringValidationUtil\isEmpty(aObject))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('TransformInfo override view Object for: ' .. require('allbinary_java').to_string(self\getName()), self, 'override(HashMap hashMap)')
    fileDataString = CryptFileReader.new(TransformInfoObjectData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectData.getInstance().ENCRYPTED_EXTENSION)\get(AbPath.new(require('allbinary_java').to_string(fileAbPath), aObject))
    if not rawequal(fileDataString, nil)
      self.anyType_pTransformInfo = fileDataString
  if not (stringValidationUtil\isEmpty(hashMap\get(transformInfoData.OBJECTCONFIG)))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('TransformInfo override ObjectConfig for: ' .. require('allbinary_java').to_string(self\getName()), self, 'override(HashMap hashMap)')
    self\setObjectConfig(hashMap\get(transformInfoData.OBJECTCONFIG))
  objectConfigFileName = hashMap\get(transformInfoData.OBJECTCONFIGFILENAME)
  if not (stringValidationUtil\isEmpty(objectConfigFileName))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('TransformInfo override ObjectConfig File for: ' .. require('allbinary_java').to_string(self\getName()), self, 'override(HashMap hashMap)')
    self\setObjectConfigFile(objectConfigFileName)
  type = hashMap\get(OutputTypeData.getInstance().NAME)
  if not (stringValidationUtil\isEmpty(type))
    if rawequal(self\getObjectConfigInterface(), nil)
      self\setObjectConfigInterface(TransformInfoObjectConfig.new(self))
    self\getObjectConfigInterface()\setOutputTypeName(type)
  aTemplateFileName = hashMap\get(transformInfoData.TEMPLATEFILENAME)
  if not (stringValidationUtil\isEmpty(aTemplateFileName))
    self.templateFileName_pTransformInfo = aTemplateFileName
  aTemplate = hashMap\get(transformInfoData.TEMPLATE)
  if not (stringValidationUtil\isEmpty(aTemplate))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('TransformInfo override Template for: ' .. require('allbinary_java').to_string(self\getName()), self, 'override(HashMap hashMap)')
    fileDataString = CryptFileReader.new(TransformInfoTemplateData.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION)\get(AbPath.new(require('allbinary_java').to_string(fileAbPath), aTemplate))
    if not (stringValidationUtil\isEmpty(fileDataString))
      self.template_pTransformInfo = fileDataString
  aDataFileName = hashMap\get(transformInfoData.DATAFILENAME)
  if not (stringValidationUtil\isEmpty(aDataFileName))
    self.dataFileName_pTransformInfo = aDataFileName
  aData = hashMap\get(transformInfoData.DATA)
  if not (stringValidationUtil\isEmpty(aData))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('TransformInfo override Data for: ' .. require('allbinary_java').to_string(self\getName()), self, 'override(HashMap hashMap)')
    fileDataString = CryptFileReader.new(TransformInfoDataData.getInstance().UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance().ENCRYPTED_EXTENSION)\get(AbPath.new(require('allbinary_java').to_string(fileAbPath), aData))
    if not (stringValidationUtil\isEmpty(fileDataString))
      self.data_pTransformInfo = fileDataString
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Name: ')
    stringBuffer\append(aName)
    stringBuffer\append('\nTemp Object File: ')
    stringBuffer\append(aObject)
    stringBuffer\append('\nTemp Object Config File: ')
    stringBuffer\append(require('allbinary_java').to_string(self\getObjectConfigFilePath()))
    stringBuffer\append('\nTemp Template File: ')
    stringBuffer\append(aTemplate)
    stringBuffer\append('\nTemp Data File: ')
    stringBuffer\append(aData)
    stringBuffer\append('\nStore Name: ')
    stringBuffer\append(aStoreName)
    stringBuffer\append('\nObjectFile: ')
    stringBuffer\append(self\getObjectFile())
    stringBuffer\append('->TransformInfo')
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'TransformInfoInterface(HashMap)')
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
    self.logUtil\putF(self\log(), self, 'override')
  return
TransformInfo.log = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Name: ')
  stringBuffer\append(self.name_f_pTransformInfo)
  stringBuffer\append('\nObject File: ')
  stringBuffer\append(self.objectFileName_pTransformInfo)
  stringBuffer\append('\nObject Config File Path: ')
  stringBuffer\append(self\getObjectConfigFile())
  stringBuffer\append('\nTemplate File: ')
  stringBuffer\append(self.templateFileName_pTransformInfo)
  stringBuffer\append('\nData File: ')
  stringBuffer\append(self.dataFileName_pTransformInfo)
  stringBuffer\append('\nStore Name: ')
  stringBuffer\append(self.storeName_pTransformInfo)
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  stringBuffer\append(self\getObjectFile())
  stringBuffer\append('->TransformInfo')
  stringBuffer\append('TransformInfoInterface(HashMap)')
  return require('allbinary_java').to_string(stringBuffer)
TransformInfo.setName = (value) =>
  self.name_f_pTransformInfo = value
  return
TransformInfo.setStoreName = (value) =>
  self.storeName_pTransformInfo = value
  return
TransformInfo.getStoreName = =>
  return self.storeName_pTransformInfo
TransformInfo.setObject = (anyType) =>
  self.anyType_pTransformInfo = anyType
  return
TransformInfo.setObjectFile = (value) =>
  self.objectFileName_pTransformInfo = value
  return
TransformInfo.setTemplate = (value) =>
  self.template_pTransformInfo = value
  return
TransformInfo.setTemplateFile = (value) =>
  self.templateFileName_pTransformInfo = value
  return
TransformInfo.setObjectConfigFileName = (value) =>
  self.objectConfigFileName_pTransformInfo = value
  return
TransformInfo.setObjectConfigFile = (value) =>
  self.objectConfigFileName_pTransformInfo = value
  self\setObjectConfigInterface(TransformInfoObjectConfigAndManipulatorFactory.getInstance()\getInstance(self.abeClientInformation_pTransformInfo, self, self\getObjectConfigFilePath()))
  return
TransformInfo.setObjectConfig = (value) =>
  document = DomDocumentHelper.create(value)
  self\setObjectConfigInterface(TransformInfoObjectConfigAndManipulatorFactory.getInstance()\getInstance(self.abeClientInformation_pTransformInfo, self, document))
  return
TransformInfo.setDataFile = (value) =>
  self.dataFileName_pTransformInfo = value
  return
TransformInfo.setData = (value) =>
  self.data_pTransformInfo = value
  return
TransformInfo.getName = =>
  return self.name_f_pTransformInfo
TransformInfo.getObject = =>
  return self.anyType_pTransformInfo
TransformInfo.getObjectFile = =>
  return self.objectFileName_pTransformInfo
TransformInfo.getTemplate = =>
  return self.template_pTransformInfo
TransformInfo.getTemplateFile = =>
  return self.templateFileName_pTransformInfo
TransformInfo.getTemplateFilePath = =>
  return AbFilePath.new(self\getTemplateFile())
TransformInfo.getObjectConfigFilePath = =>
  return AbFilePath.new(self\getObjectConfigFile())
TransformInfo.getDataFilePath = =>
  return AbFilePath.new(self\getDataFile())
TransformInfo.getObjectConfigFile = =>
  return self.objectConfigFileName_pTransformInfo
TransformInfo.getData = =>
  stringValidationUtil = StringValidationUtil.getInstance()
  dataFileString = self\getDataFile()
  if not (stringValidationUtil\isEmpty(dataFileString))
    jm_fn_3 = ->
      fileData = CryptFileReader.new(TransformInfoDataData.getInstance().UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance().ENCRYPTED_EXTENSION)\get(self\getDataFilePath())
      if not (stringValidationUtil\isEmpty(self.data_pTransformInfo))
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
          self.logUtil\putF('Data File overriding existing data: ' .. require('allbinary_java').to_string(self\getDataFilePath()), self, 'getData()')
      self.data_pTransformInfo = fileData
      return
    try_ok, try_error, try_value = pcall(jm_fn_3)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
          self.logUtil\put('Could Not Load Data from: ' .. require('allbinary_java').to_string(self\getDataFile()), self, 'getData()', e)
    if not try_ok
      error(try_error, 0)
  jm_fn_4 = ->
    if not (stringValidationUtil\isEmpty(self.data_pTransformInfo))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\putF('Data: ' .. require('allbinary_java').to_string(XmlDocumentHelper.toString(DomDocumentHelper.create(self.data_pTransformInfo))), self, 'getData()')
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Name: ')
        stringBuffer\append(self.name_f_pTransformInfo)
        stringBuffer\append('\nEmpty Data For: ')
        stringBuffer\append(dataFileString)
        stringBuffer\append('\nPath: ')
        stringBuffer\append(self\getDataFilePath()\toFileSystemString())
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
          self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'getData()')
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\put('Could Not Preview Data: ' .. require('allbinary_java').to_string(self.data_pTransformInfo), self, 'getData()', e)
  if not try_ok
    error(try_error, 0)
  return self.data_pTransformInfo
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
  return self.dataFileName_pTransformInfo
TransformInfo.toHashMap = =>
  transformInfoData = TransformInfoData.getInstance()
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(transformInfoData.NAME, self.name_f_pTransformInfo)
  hashMap\put(StoreFrontData.getInstance().NAME, self.storeName_pTransformInfo)
  hashMap\put(transformInfoData.OBJECTFILENAME, self.objectFileName_pTransformInfo)
  hashMap\put(transformInfoData.OBJECT, self.anyType_pTransformInfo)
  hashMap\put(transformInfoData.OBJECTCONFIGFILENAME, self\getObjectConfigFile())
  hashMap\put(transformInfoData.OBJECTCONFIG, Encoder.encode({string.byte(require('allbinary_java').to_string(self\getObjectConfigInterface()), 1, -1)}))
  hashMap\put(transformInfoData.TEMPLATEFILENAME, self.templateFileName_pTransformInfo)
  hashMap\put(transformInfoData.TEMPLATE, self.template_pTransformInfo)
  hashMap\put(transformInfoData.DATAFILENAME, self.dataFileName_pTransformInfo)
  hashMap\put(transformInfoData.DATA, Encoder.encode({string.byte(self.data_pTransformInfo, 1, -1)}))
  calendar = Calendar.getInstance()
  time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
  hashMap\put(EntryData.getInstance().LASTMODIFIED, time)
  return hashMap
TransformInfo.toVector = =>
  vector = BasicArrayListD.new()
  vector\add(self.name_f_pTransformInfo)
  vector\add(self.storeName_pTransformInfo)
  vector\add(self.objectFileName_pTransformInfo)
  vector\add(self.anyType_pTransformInfo)
  vector\add(self\getObjectConfigFile())
  vector\add(Encoder.encode({string.byte(require('allbinary_java').to_string(self\getObjectConfigInterface()), 1, -1)}))
  vector\add(self.templateFileName_pTransformInfo)
  vector\add(self.template_pTransformInfo)
  vector\add(self.dataFileName_pTransformInfo)
  vector\add(Encoder.encode({string.byte(self.data_pTransformInfo, 1, -1)}))
  calendar = Calendar.getInstance()
  time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
  vector\add(time)
  vector\add(time)
  return vector
TransformInfo.getKey = =>
  return self\getName()
TransformInfo.setChild = =>
  self.isChild_f_pTransformInfo = true
  return
TransformInfo.isChild = =>
  return self.isChild_f_pTransformInfo
TransformInfo.getObjectConfigInterface = =>
  return self.objectConfigInterface_pTransformInfo
TransformInfo.setObjectConfigInterface = (objectConfigInterface) =>
  self.objectConfigInterface_pTransformInfo = objectConfigInterface
  return
return TransformInfo

