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
-- package org.allbinary.business.context.modules.storefront
StoreFront = {}
package.loaded['org.allbinary.business.context.modules.storefront.StoreFront'] = StoreFront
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
ContextConfiguration = java_lazy('org.allbinary.business.context.configuration.ContextConfiguration')
ContextConfigurationDomDocumentMapping = java_lazy('org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping')
ContextConfigurationInterface = java_lazy('org.allbinary.business.context.configuration.ContextConfigurationInterface')
ContextConfigurationInterfaceFactory = java_lazy('org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserData = java_lazy('org.allbinary.business.user.UserData')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
RequestParams = java_lazy('org.allbinary.logic.communication.http.request.RequestParams')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileUtil = java_lazy('org.allbinary.logic.io.file.FileUtil')
Directory = java_lazy('org.allbinary.logic.io.file.directory.Directory')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
AbPathUtil = java_lazy('org.allbinary.logic.io.path.AbPathUtil')
SpecialCharacterUtil = java_lazy('org.allbinary.logic.string.SpecialCharacterUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
Tokenizer = java_lazy('org.allbinary.logic.string.tokens.Tokenizer')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList_jm3 = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD_jm4 = java_lazy('org.allbinary.util.BasicArrayListD')
StringEscapeUtils = java_lazy('org.apache.commons.lang3.StringEscapeUtils')
Document = java_lazy('org.w3c.dom.Document')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
StoreFrontInterface = require('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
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
  jm_fn_5 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_5})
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
StoreFront.__index = StoreFront
StoreFront.className = 'StoreFront'
StoreFront.javaClassName = 'org.allbinary.business.context.modules.storefront.StoreFront'
StoreFront.java_implements = ' StoreFrontInterface '
StoreFront.java_interfaces = ->
  return {StoreFrontInterface}
StoreFront._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.directory = Directory.getInstance()
  self.stringUtil = StringUtil.getInstance()
  self.abPathUtil = AbPathUtil.getInstance()
  self.name_f = self.stringUtil.EMPTY_STRING
  self.basketName = self.stringUtil.EMPTY_STRING
  self.homeHostName = self.stringUtil.EMPTY_STRING
  self.homeHostNamePath = self.abPathUtil.NO_ABPATH
  self.hostName = self.stringUtil.EMPTY_STRING
  self.hostNamePath = self.abPathUtil.NO_ABPATH
  self.testHomeHostName = self.stringUtil.EMPTY_STRING
  self.testHomeHostNamePath = self.abPathUtil.NO_ABPATH
  self.testHostName = self.stringUtil.EMPTY_STRING
  self.testHostNamePath = self.abPathUtil.NO_ABPATH
  self.imagePath = self.abPathUtil.NO_ABPATH
  self.staticPath = self.abPathUtil.NO_ABPATH
  self.categoryPath = self.abPathUtil.NO_ABPATH
  self.inventoryControl = self.stringUtil.EMPTY_STRING
  if self.contextConfigurationInterface == nil
    self.contextConfigurationInterface = nil
  self.subStores = self.stringUtil.EMPTY_STRING
  self.tagLocation = self.stringUtil.EMPTY_STRING
  self.packageLocation = self.stringUtil.EMPTY_STRING
  self.ftp = self.stringUtil.EMPTY_STRING
  self.ftpPath = self.abPathUtil.NO_ABPATH
  self.ftpUserName = self.stringUtil.EMPTY_STRING
  self.ftpPassword = self.stringUtil.EMPTY_STRING
  self.testFtp = self.stringUtil.EMPTY_STRING
  self.testFtpPath = self.abPathUtil.NO_ABPATH
  self.testFtpUserName = self.stringUtil.EMPTY_STRING
  self.testFtpPassword = self.stringUtil.EMPTY_STRING
  self.timeCreated = self.stringUtil.EMPTY_STRING
  self.lastModified = self.stringUtil.EMPTY_STRING
  self.MINCHAR = 0
  self.MINSTORENAMELENGTH = 1
  self.MAXCHAR = 255
  self.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  self.ONE_EMPTY_STRING_ARRAY = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY
  return
StoreFront._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return StoreFront._new0(self, ...)
  elseif count == 1
    return StoreFront._new1(self, ...)
  error('No constructor of StoreFront takes ' .. count .. ' arguments')
  return
StoreFront.new = (...) ->
  self = setmetatable({}, StoreFront)
  StoreFront._jinit(self, ...)
  return self
StoreFront._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest'))
    return StoreFront._new1_1(self, ...)
  return StoreFront._new1_2(self, ...)
StoreFront._new0 = (self) ->
  StoreFront._init_fields(self)
  self.contextConfigurationInterface = ContextConfiguration.new()
  return self
StoreFront._new1_1 = (self, request) ->
  StoreFront._init_fields(self)
  self\getFormData(RequestParams.new(request)\toHashMap())
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    self.logUtil\putF('TWB- needs update for adding and updating context configuration - currently defaults to admin context config', self, 'StoreFront')
  self\setContextConfigurationInterface(ContextConfigurationInterfaceFactory.getInstance()\getInstance('Admin'))
  return self
StoreFront._new1_2 = (self, hashMap) ->
  StoreFront._init_fields(self)
  self\getFormData(hashMap)
  domDocumentString = hashMap\get(StoreFrontData.getInstance().CONFIGURATION)
  if rawequal(domDocumentString, nil)
    document = DomDocumentHelper.create(domDocumentString)
    self\setContextConfigurationInterface(ContextConfigurationInterfaceFactory.getInstance()\getInstance(document))
  return self
StoreFront.isColumn = (columnName) =>
  if rawequal(((columnName < StoreFrontData.getInstance().NAME and (-1)) or (columnName > StoreFrontData.getInstance().NAME and 1) or 0), 0) or rawequal(((columnName < UserData.MAINEMAIL and (-1)) or (columnName > UserData.MAINEMAIL and 1) or 0), 0)
    return true
  else
    return false
  return
StoreFront.createPath_j2 = (key, hashMap) =>
  return AbPath.new(self\create(self.EMPTY_STRING, key, hashMap), StringUtil.getInstance().EMPTY_STRING)
StoreFront.createPath_j3 = (append, key, hashMap) =>
  return AbPath.new(self\create(append, key, hashMap), StringUtil.getInstance().EMPTY_STRING)
StoreFront.createPath = (...) =>
  count = select('#', ...)
  if count == 2
    return self\createPath_j2(...)
  if count == 3
    return self\createPath_j3(...)
  error('No method createPath takes ' .. count .. ' arguments')
  return
StoreFront.createPath__jdispatcher = StoreFront.createPath
StoreFront.get = (key, hashMap) =>
  return self\create(self.EMPTY_STRING, key, hashMap)
StoreFront.create = (append, key, hashMap) =>
  path = hashMap\get(key)
  if StringValidationUtil.getInstance()\isEmpty(path)
    return self.EMPTY_STRING
  else
    if self\isColumn(path)
      return require('allbinary_java').to_string(hashMap\get(path)) .. require('allbinary_java').to_string(append)
    else
      return path
  return
StoreFront.getFormData = (storeHashMap) =>
  storeFrontData = StoreFrontData.getInstance()
  self.name_f = storeHashMap\get(storeFrontData.NAME)
  self.basketName = storeHashMap\get(storeFrontData.NAME)
  self.homeHostName = storeHashMap\get(storeFrontData.HOMEHOSTNAME)
  self.homeHostNamePath = self\createPath(storeFrontData.HOMEHOSTNAMEPATH, storeHashMap)
  self.hostName = storeHashMap\get(storeFrontData.HOSTNAME)
  self.hostNamePath = self\createPath(storeFrontData.HOSTNAMEPATH, storeHashMap)
  self.testHomeHostName = storeHashMap\get(storeFrontData.TESTHOMEHOSTNAME)
  self.testHomeHostNamePath = self\createPath(storeFrontData.TESTHOMEHOSTNAMEPATH, storeHashMap)
  self.testHostName = storeHashMap\get(storeFrontData.TESTHOSTNAME)
  self.testHostNamePath = self\createPath(storeFrontData.TESTHOSTNAMEPATH, storeHashMap)
  self.imagePath = self\createPath(StoreFront.RESOURCES, storeFrontData.IMAGEPATH, storeHashMap)
  self.staticPath = self\createPath(require('allbinary_java').to_string(' Products') .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR), storeFrontData.STATICPATH, storeHashMap)
  self.categoryPath = self\createPath(StoreFront.RESOURCES, storeFrontData.CATEGORYPATH, storeHashMap)
  self.inventoryControl = storeHashMap\get(storeFrontData.INVENTORYCONTROL)
  self.subStores = storeHashMap\get(storeFrontData.SUBSTORES)
  self.tagLocation = storeHashMap\get(storeFrontData.TAGLOCATION)
  self.packageLocation = storeHashMap\get(storeFrontData.PACKAGELOCATION)
  self.ftp = storeHashMap\get(storeFrontData.FTP)
  self.ftpPath = self\createPath(storeFrontData.FTPPATH, storeHashMap)
  self.ftpUserName = storeHashMap\get(storeFrontData.FTPUSERNAME)
  self.ftpPassword = storeHashMap\get(storeFrontData.FTPPASSWORD)
  self.testFtp = storeHashMap\get(storeFrontData.TESTFTP)
  self.testFtpPath = self\createPath(storeFrontData.TESTFTPPATH, storeHashMap)
  self.testFtpUserName = storeHashMap\get(storeFrontData.TESTFTPUSERNAME)
  self.testFtpPassword = storeHashMap\get(storeFrontData.TESTFTPPASSWORD)
  self.timeCreated = storeHashMap\get(EntryData.getInstance().TIMECREATED)
  self.lastModified = storeHashMap\get(EntryData.getInstance().LASTMODIFIED)
  return
StoreFront.isNameValid = =>
  if not (StringValidationUtil.getInstance()\isValidRequired(self.name_f, self.MINSTORENAMELENGTH, self.MAXCHAR))
    return false
  else
    isEscapedCharactersContained = false
    storeNameEscaped = StringEscapeUtils.escapeHtml3(self.name_f)
    if not rawequal(((self.name_f < storeNameEscaped and (-1)) or (self.name_f > storeNameEscaped and 1) or 0), 0)
      isEscapedCharactersContained = true
    stringValidationUtil = StringValidationUtil.getInstance()
    isSpacesContained = false
    if stringValidationUtil\containsSpaces(self.name_f)
      isSpacesContained = true
    if isSpacesContained or isEscapedCharactersContained
      hashMap = SpecialCharacterUtil.getHashMap()
      hashMap\put({CommonSeps.getInstance().SPACE}, self.ONE_EMPTY_STRING_ARRAY)
      self.name_f = Replace.new(hashMap)\all(self.name_f)
  return true
StoreFront.isValid = =>
  valid = true
  valid = self\isNameValid()
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.basketName, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidRequired(self.homeHostName, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(tostring(self.homeHostNamePath), self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidRequired(self.hostName, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidRequired(tostring(self.hostNamePath), self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.testHomeHostName, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(tostring(self.testHomeHostNamePath), self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.testHostName, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(tostring(self.testHostNamePath), self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidRequired(tostring(self.imagePath), self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidRequired(tostring(self.staticPath), self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidRequired(tostring(self.categoryPath), self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidRequired(self.inventoryControl, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.subStores, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.tagLocation, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidRequired(self.packageLocation, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.ftp, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(tostring(self.ftpPath), self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.ftpUserName, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.ftpPassword, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.testFtp, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(tostring(self.testFtpPath), self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.testFtpUserName, self.MINCHAR, self.MAXCHAR))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.testFtpPassword, self.MINCHAR, self.MAXCHAR))
    valid = false
  if rawequal(valid, true)
    return true
  else
    return false
  return
StoreFront.nameValidationInfo = =>
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.name_f, self.MINCHAR, self.MAXCHAR))
    stringBuffer = StringMaker.new()
    stringBuffer\append('Name is invalid. Must be < ')
    stringBuffer\appendint(self.MAXCHAR)
    stringBuffer\append(' and > 0 characters.<br>')
    return tostring(stringBuffer)
  return self.EMPTY_STRING
StoreFront.validationInfo = =>
  jm_fn_6 = ->
    stringValidationUtil = StringValidationUtil.getInstance()
    stringBuffer = StringMaker.new()
    stringBuffer\append(self\nameValidationInfo())
    if not (stringValidationUtil\isValidRequired(self.basketName, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append('Basket name is invalid. Must be < ')
      stringBuffer\appendint(self.MAXCHAR)
      stringBuffer\append(' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidRequired(self.homeHostName, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append('Home host name is invalid. Must be < ')
      stringBuffer\appendint(self.MAXCHAR)
      stringBuffer\append(' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(tostring(self.homeHostNamePath), self.MINCHAR, self.MAXCHAR))
      stringBuffer\append('Home host name path is invalid. Must be < ')
      stringBuffer\appendint(self.MAXCHAR)
      stringBuffer\append(' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidRequired(self.hostName, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append('Host name is invalid. Must be < ')
      stringBuffer\appendint(self.MAXCHAR)
      stringBuffer\append(' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidRequired(tostring(self.hostNamePath), self.MINCHAR, self.MAXCHAR))
      stringBuffer\append('Host name path is invalid. Must be < ')
      stringBuffer\appendint(self.MAXCHAR)
      stringBuffer\append(' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(self.testHomeHostName, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Test home host name is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(tostring(self.testHomeHostNamePath), self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Test home host name path is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(self.testHostName, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Test host name is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(tostring(self.testHostNamePath), self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Test host name path is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidRequired(tostring(self.imagePath), self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Image path is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidRequired(tostring(self.staticPath), self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Static path is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidRequired(tostring(self.categoryPath), self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Category path is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidRequired(self.inventoryControl, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Inventory control is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(self.subStores, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Sub stores is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(self.tagLocation, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Tag location is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidRequired(self.packageLocation, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Package location is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(self.ftp, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Ftp is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(tostring(self.ftpPath), self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Ftp path is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(self.ftpUserName, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Ftp username is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(self.ftpPassword, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Ftp password is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(self.testFtp, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Test ftp is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(tostring(self.testFtpPath), self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Test ftp Path is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(self.testFtpUserName, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Test ftp username is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    if not (stringValidationUtil\isValidNotRequired(self.testFtpPassword, self.MINCHAR, self.MAXCHAR))
      stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string('Test ftp password is invalid. Must be < ') .. require('allbinary_java').to_string(self.MAXCHAR)) .. require('allbinary_java').to_string(' and > 0 characters.<br>'))
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
    return 'Error Validating Form'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreFront.getTestHtmlPath = =>
  return URLGLOBALS.getTestHtmlPath() + self\getCurrentHostNamePath()
StoreFront.getCurrentHostName = =>
  location = self.EMPTY_STRING
  if URLGLOBALS.isTestingMode()
    location = self\getTestHostName()
  else
    location = self\getHostName()
  return location
StoreFront.getCurrentHostNamePath = =>
  location = self.EMPTY_STRING
  if URLGLOBALS.isTestingMode()
    location = self\getTestHostNamePath()
  else
    location = self\getHostNamePath()
  return location
StoreFront.getCurrentHomeHostName = =>
  location = self.EMPTY_STRING
  if URLGLOBALS.isTestingMode()
    location = self\getTestHomeHostName()
  else
    location = self\getHomeHostName()
  return location
StoreFront.getCurrentHomeHostNamePath = =>
  location = self.EMPTY_STRING
  if URLGLOBALS.isTestingMode()
    location = self\getTestHomeHostNamePath()
  else
    location = self\getHomeHostNamePath()
  return location
StoreFront.getName = =>
  return self.name_f
StoreFront.getBasketName = =>
  return self.basketName
StoreFront.getHomeHostName = =>
  return self.homeHostName
StoreFront.getHomeHostNamePath = =>
  return tostring(self.homeHostNamePath)
StoreFront.getHostName = =>
  return self.hostName
StoreFront.getHostNamePath = =>
  return tostring(self.hostNamePath)
StoreFront.getTestHomeHostName = =>
  return self.testHomeHostName
StoreFront.getTestHomeHostNamePath = =>
  return tostring(self.testHomeHostNamePath)
StoreFront.getTestHostName = =>
  return self.testHostName
StoreFront.getTestHostNamePath = =>
  return tostring(self.testHostNamePath)
StoreFront.getStaticPath = =>
  return tostring(self.staticPath)
StoreFront.getCategoryPath = =>
  return tostring(self.categoryPath)
StoreFront.getInventoryControl = =>
  return self.inventoryControl
StoreFront.getSubStores = =>
  jm_fn_7 = ->
    tokenizer = Tokenizer.new(CommonSeps.getInstance().SEMICOLON)
    subStoreVector = tokenizer\getTokensFromString(self.subStores, BasicArrayListD_jm4.new())
    do
      return '__jreturn', subStoreVector
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreFront.getTagLocation = =>
  return self.tagLocation
StoreFront.getPackageLocation_j0 = =>
  return self.packageLocation
StoreFront.getFtp = =>
  return self.ftp
StoreFront.getFtpUserName = =>
  return self.ftpUserName
StoreFront.getFtpPassword = =>
  return self.ftpPassword
StoreFront.getTestFtp = =>
  return self.testFtp
StoreFront.getTestFtpUserName = =>
  return self.testFtpUserName
StoreFront.getTestFtpPassword = =>
  return self.testFtpPassword
StoreFront.getFtpPath = =>
  return tostring(self.ftpPath)
StoreFront.getTestFtpPath = =>
  return tostring(self.testFtpPath)
StoreFront.getTimeCreated = =>
  return self.timeCreated
StoreFront.getLastModified = =>
  return self.lastModified
StoreFront.setName = (value) =>
  self.name_f = value
  return
StoreFront.setBasketName = (value) =>
  self.basketName = value
  return
StoreFront.setHomeHostName = (value) =>
  self.homeHostName = value
  return
StoreFront.setHomeHostNamePath = (value) =>
  self.homeHostNamePath = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setHostName = (value) =>
  self.hostName = value
  return
StoreFront.setHostNamePath = (value) =>
  self.hostNamePath = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setTestHomeHostName = (value) =>
  self.testHomeHostName = value
  return
StoreFront.setTestHomeHostNamePath = (value) =>
  self.testHomeHostNamePath = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setTestHostName = (value) =>
  self.testHostName = value
  return
StoreFront.setTestHostNamePath = (value) =>
  self.testHostNamePath = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setImagePath = (value) =>
  self.imagePath = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setStaticPath = (value) =>
  self.staticPath = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setCategoryPath = (value) =>
  self.categoryPath = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setSubStores = (value) =>
  self.subStores = value
  return
StoreFront.setTagLocation = (value) =>
  self.tagLocation = value
  return
StoreFront.setPackageLocation = (value) =>
  self.packageLocation = value
  return
StoreFront.setInventoryControl = (value) =>
  self.inventoryControl = value
  return
StoreFront.getPackageLocation_j1 = (value) =>
  self.packageLocation = value
  return
StoreFront.getPackageLocation = (...) =>
  count = select('#', ...)
  if count == 0
    return self\getPackageLocation_j0(...)
  if count == 1
    return self\getPackageLocation_j1(...)
  error('No method getPackageLocation takes ' .. count .. ' arguments')
  return
StoreFront.getPackageLocation__jdispatcher = StoreFront.getPackageLocation
StoreFront.setFtp = (value) =>
  self.ftp = value
  return
StoreFront.setFtpUserName = (value) =>
  self.ftpUserName = value
  return
StoreFront.setFtpPassword = (value) =>
  self.ftpPassword = value
  return
StoreFront.setTestFtp = (value) =>
  self.testFtp = value
  return
StoreFront.setTestFtpUserName = (value) =>
  self.testFtpUserName = value
  return
StoreFront.setTestFtpPassword = (value) =>
  self.testFtpPassword = value
  return
StoreFront.setTimeCreated = (value) =>
  self.timeCreated = value
  return
StoreFront.setLastModified = (value) =>
  self.lastModified = value
  return
StoreFront.setFtpPath = (value) =>
  self.ftpPath = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setTestFtpPath = (value) =>
  self.testFtpPath = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.createDirectories = =>
  storeAbPath = AbPath.new(URLGLOBALS.getWebappPath() + self\getCurrentHomeHostNamePath(), StringUtil.getInstance().EMPTY_STRING)
  if not (self.directory\create(storeAbPath))
    return false
  if not (self.directory\create(AbPath.new(storeAbPath + self\getCategoryPath(), StringUtil.getInstance().EMPTY_STRING)))
    return false
  if not (self.directory\create(AbPath.new(storeAbPath + self\getStaticPath(), StringUtil.getInstance().EMPTY_STRING)))
    return false
  return true
StoreFront.install = (current, total) =>
  jm_fn_8 = ->
    if not (self\createDirectories())
      error(require('java.lang.Exception').new('Unable to create store directories'), 0)
    stringBuffer = StringMaker.new()
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(URLGLOBALS.getMainPath())
    stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
    viewPath = tostring(stringBuffer)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(viewPath)
    stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().INSTALLPATH)
    fromDirectoryAbPath = AbPath.new(tostring(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(viewPath)
    stringBuffer\append('special')
    stringBuffer\append(AbPathData.getInstance().SEPARATOR)
    fromSpecialDirectoryAbPath = AbPath.new(tostring(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(viewPath)
    stringBuffer\append(self\getName())
    stringBuffer\append(AbPathData.getInstance().SEPARATOR)
    toDirectoryAbPath = AbPath.new(tostring(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
    if rawequal(current, 0)
      if not (self.directory\create(toDirectoryAbPath))
        error(require('java.lang.Exception').new(require('allbinary_java').to_string('Unable to create store view directory: ') .. require('allbinary_java').to_string(tostring(toDirectoryAbPath))), 0)
    viewTotal = java_idiv((total * 85), 100)
    installTotal = java_idiv((total * 93), 100)
    if current < viewTotal
      file = AbFile.createAbFileFromAbPath(fromSpecialDirectoryAbPath)
      if file\isDirectory()
        halfViewTotal = java_idiv(viewTotal, 2)
        if current < halfViewTotal
          self\installViews(fromSpecialDirectoryAbPath, toDirectoryAbPath, current, halfViewTotal)
        elseif current < viewTotal
          self\installViews(fromDirectoryAbPath, toDirectoryAbPath, current - halfViewTotal, viewTotal - halfViewTotal)
      else
        self\installViews(fromDirectoryAbPath, toDirectoryAbPath, current, viewTotal)
    elseif current < installTotal
      self\installResources(fromDirectoryAbPath, current - viewTotal, installTotal - viewTotal)
    else
      self\installMedia(fromDirectoryAbPath, current - installTotal, total - installTotal)
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'install()', e)
    error(e, 0)
  return
StoreFront.installViews = (fromDirectoryAbPath, toDirectoryAbPath, current, total) =>
  FileUtil.getInstance()\copyDirectoryPortion(fromDirectoryAbPath, toDirectoryAbPath, true, false, current, total)
  return
StoreFront.installResources = (fromDirectoryAbPath, current, total) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(fromDirectoryAbPath))
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  stringBuffer\append('Resources')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  installCategoryAbPath = AbPath.new(tostring(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(URLGLOBALS.getMainPath())
  stringBuffer\append(self\getCurrentHomeHostNamePath())
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  stringBuffer\append(self\getCategoryPath())
  categoryAbPath = AbPath.new(tostring(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
  FileUtil.getInstance()\copyDirectoryPortion(installCategoryAbPath, categoryAbPath, true, false, current, total)
  return
StoreFront.installMedia = (fromDirectoryAbPath, current, total) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(fromDirectoryAbPath))
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().TEMPLATEPATH)
  stringBuffer\append('images')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  viewStoreImagesDirectoryAbPath = AbPath.new(tostring(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
  storeAbPath = AbPath.new(URLGLOBALS.getWebappPath() + self\getCurrentHomeHostNamePath(), StringUtil.getInstance().EMPTY_STRING)
  FileUtil.getInstance()\copyDirectoryPortion(viewStoreImagesDirectoryAbPath, storeAbPath, true, false, current, total)
  return
StoreFront.toVector = =>
  dataVector = BasicArrayListD_jm4.new()
  dataVector\add(self.name_f)
  dataVector\add(self.homeHostName)
  dataVector\add(tostring(self.homeHostNamePath))
  dataVector\add(self.hostName)
  dataVector\add(tostring(self.hostNamePath))
  dataVector\add(self.testHomeHostName)
  dataVector\add(tostring(self.testHomeHostNamePath))
  dataVector\add(self.testHostName)
  dataVector\add(tostring(self.testHostNamePath))
  dataVector\add(tostring(self.imagePath))
  dataVector\add(tostring(self.staticPath))
  dataVector\add(tostring(self.categoryPath))
  dataVector\add(self.inventoryControl)
  contextConfigurationDomDocumentMapping = ContextConfigurationDomDocumentMapping.new(self\getContextConfigurationInterface())
  dataVector\add(contextConfigurationDomDocumentMapping\toDomDocumentString())
  dataVector\add(self.subStores)
  dataVector\add(self.tagLocation)
  dataVector\add(self.packageLocation)
  dataVector\add(self.ftp)
  dataVector\add(tostring(self.ftpPath))
  dataVector\add(self.ftpUserName)
  dataVector\add(self.ftpPassword)
  dataVector\add(self.testFtp)
  dataVector\add(tostring(self.testFtpPath))
  dataVector\add(self.testFtpUserName)
  dataVector\add(self.testFtpPassword)
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  dataVector\add(time)
  dataVector\add(time)
  return dataVector
StoreFront.toHashMap = =>
  storeFrontData = StoreFrontData.getInstance()
  dataHashMap = StdUtil.getInstance()\createHashMap()
  dataHashMap\put(storeFrontData.NAME, self.name_f)
  dataHashMap\put(storeFrontData.HOMEHOSTNAME, self.homeHostName)
  dataHashMap\put(storeFrontData.HOMEHOSTNAMEPATH, tostring(self.homeHostNamePath))
  dataHashMap\put(storeFrontData.HOSTNAME, self.hostName)
  dataHashMap\put(storeFrontData.HOSTNAMEPATH, tostring(self.hostNamePath))
  dataHashMap\put(storeFrontData.TESTHOMEHOSTNAME, self.testHomeHostName)
  dataHashMap\put(storeFrontData.TESTHOMEHOSTNAMEPATH, tostring(self.testHomeHostNamePath))
  dataHashMap\put(storeFrontData.TESTHOSTNAME, self.testHostName)
  dataHashMap\put(storeFrontData.TESTHOSTNAMEPATH, tostring(self.testHostNamePath))
  dataHashMap\put(storeFrontData.IMAGEPATH, tostring(self.imagePath))
  dataHashMap\put(storeFrontData.STATICPATH, tostring(self.staticPath))
  dataHashMap\put(storeFrontData.CATEGORYPATH, tostring(self.categoryPath))
  dataHashMap\put(storeFrontData.INVENTORYCONTROL, self.inventoryControl)
  contextConfigurationDomDocumentMapping = ContextConfigurationDomDocumentMapping.new(self\getContextConfigurationInterface())
  dataHashMap\put(storeFrontData.CONFIGURATION, contextConfigurationDomDocumentMapping\toDomDocumentString())
  dataHashMap\put(storeFrontData.SUBSTORES, self.subStores)
  dataHashMap\put(storeFrontData.TAGLOCATION, self.tagLocation)
  dataHashMap\put(storeFrontData.PACKAGELOCATION, self.packageLocation)
  dataHashMap\put(storeFrontData.FTP, self.ftp)
  dataHashMap\put(storeFrontData.FTPPATH, tostring(self.ftpPath))
  dataHashMap\put(storeFrontData.FTPUSERNAME, self.ftpUserName)
  dataHashMap\put(storeFrontData.FTPPASSWORD, self.ftpPassword)
  dataHashMap\put(storeFrontData.TESTFTP, self.testFtp)
  dataHashMap\put(storeFrontData.TESTFTPPATH, tostring(self.testFtpPath))
  dataHashMap\put(storeFrontData.TESTFTPUSERNAME, self.testFtpUserName)
  dataHashMap\put(storeFrontData.TESTFTPPASSWORD, self.testFtpPassword)
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  dataHashMap\put(EntryData.getInstance().LASTMODIFIED, time)
  return dataHashMap
StoreFront.getKey = =>
  return self\getName()
StoreFront.getContextConfigurationInterface = =>
  return self.contextConfigurationInterface
StoreFront.setContextConfigurationInterface = (contextConfigurationInterface) =>
  self.contextConfigurationInterface = contextConfigurationInterface
  return
StoreFront.RESOURCES = require('allbinary_java').to_string(' Resources') .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
return StoreFront

