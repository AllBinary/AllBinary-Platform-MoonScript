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
StoreFront.__index = StoreFront
StoreFront.className = 'StoreFront'
StoreFront.javaClassName = 'org.allbinary.business.context.modules.storefront.StoreFront'
StoreFront.java_implements = ' StoreFrontInterface '
StoreFront.java_interfaces = ->
  return {StoreFrontInterface}
StoreFront._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.directory_pStoreFront = Directory.getInstance()
  self.stringUtil_pStoreFront = StringUtil.getInstance()
  self.abPathUtil_pStoreFront = AbPathUtil.getInstance()
  self.name_f_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.basketName_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.homeHostName_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.homeHostNamePath_pStoreFront = self.abPathUtil_pStoreFront.NO_ABPATH
  self.hostName_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.hostNamePath_pStoreFront = self.abPathUtil_pStoreFront.NO_ABPATH
  self.testHomeHostName_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.testHomeHostNamePath_pStoreFront = self.abPathUtil_pStoreFront.NO_ABPATH
  self.testHostName_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.testHostNamePath_pStoreFront = self.abPathUtil_pStoreFront.NO_ABPATH
  self.imagePath_pStoreFront = self.abPathUtil_pStoreFront.NO_ABPATH
  self.staticPath_pStoreFront = self.abPathUtil_pStoreFront.NO_ABPATH
  self.categoryPath_pStoreFront = self.abPathUtil_pStoreFront.NO_ABPATH
  self.inventoryControl_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  if self.contextConfigurationInterface_pStoreFront == nil
    self.contextConfigurationInterface_pStoreFront = nil
  self.subStores_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.tagLocation_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.packageLocation_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.ftp_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.ftpPath_pStoreFront = self.abPathUtil_pStoreFront.NO_ABPATH
  self.ftpUserName_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.ftpPassword_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.testFtp_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.testFtpPath_pStoreFront = self.abPathUtil_pStoreFront.NO_ABPATH
  self.testFtpUserName_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.testFtpPassword_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.timeCreated_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.lastModified_pStoreFront = self.stringUtil_pStoreFront.EMPTY_STRING
  self.MINCHAR_pStoreFront = 0
  self.MINSTORENAMELENGTH_pStoreFront = 1
  self.MAXCHAR_pStoreFront = 255
  self.EMPTY_STRING_pStoreFront = StringUtil.getInstance().EMPTY_STRING
  self.ONE_EMPTY_STRING_ARRAY_pStoreFront = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY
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
  self.contextConfigurationInterface_pStoreFront = ContextConfiguration.new()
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
  return AbPath.new(self\create(self.EMPTY_STRING_pStoreFront, key, hashMap), StringUtil.getInstance().EMPTY_STRING)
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
  return self\create(self.EMPTY_STRING_pStoreFront, key, hashMap)
StoreFront.create = (append, key, hashMap) =>
  path = hashMap\get(key)
  if StringValidationUtil.getInstance()\isEmpty(path)
    return self.EMPTY_STRING_pStoreFront
  else
    if self\isColumn(path)
      return require('allbinary_java').to_string(hashMap\get(path)) .. require('allbinary_java').to_string(append)
    else
      return path
  return
StoreFront.getFormData = (storeHashMap) =>
  storeFrontData = StoreFrontData.getInstance()
  self.name_f_pStoreFront = storeHashMap\get(storeFrontData.NAME)
  self.basketName_pStoreFront = storeHashMap\get(storeFrontData.NAME)
  self.homeHostName_pStoreFront = storeHashMap\get(storeFrontData.HOMEHOSTNAME)
  self.homeHostNamePath_pStoreFront = self\createPath(storeFrontData.HOMEHOSTNAMEPATH, storeHashMap)
  self.hostName_pStoreFront = storeHashMap\get(storeFrontData.HOSTNAME)
  self.hostNamePath_pStoreFront = self\createPath(storeFrontData.HOSTNAMEPATH, storeHashMap)
  self.testHomeHostName_pStoreFront = storeHashMap\get(storeFrontData.TESTHOMEHOSTNAME)
  self.testHomeHostNamePath_pStoreFront = self\createPath(storeFrontData.TESTHOMEHOSTNAMEPATH, storeHashMap)
  self.testHostName_pStoreFront = storeHashMap\get(storeFrontData.TESTHOSTNAME)
  self.testHostNamePath_pStoreFront = self\createPath(storeFrontData.TESTHOSTNAMEPATH, storeHashMap)
  self.imagePath_pStoreFront = self\createPath(StoreFront.RESOURCES, storeFrontData.IMAGEPATH, storeHashMap)
  self.staticPath_pStoreFront = self\createPath(' Products' .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR), storeFrontData.STATICPATH, storeHashMap)
  self.categoryPath_pStoreFront = self\createPath(StoreFront.RESOURCES, storeFrontData.CATEGORYPATH, storeHashMap)
  self.inventoryControl_pStoreFront = storeHashMap\get(storeFrontData.INVENTORYCONTROL)
  self.subStores_pStoreFront = storeHashMap\get(storeFrontData.SUBSTORES)
  self.tagLocation_pStoreFront = storeHashMap\get(storeFrontData.TAGLOCATION)
  self.packageLocation_pStoreFront = storeHashMap\get(storeFrontData.PACKAGELOCATION)
  self.ftp_pStoreFront = storeHashMap\get(storeFrontData.FTP)
  self.ftpPath_pStoreFront = self\createPath(storeFrontData.FTPPATH, storeHashMap)
  self.ftpUserName_pStoreFront = storeHashMap\get(storeFrontData.FTPUSERNAME)
  self.ftpPassword_pStoreFront = storeHashMap\get(storeFrontData.FTPPASSWORD)
  self.testFtp_pStoreFront = storeHashMap\get(storeFrontData.TESTFTP)
  self.testFtpPath_pStoreFront = self\createPath(storeFrontData.TESTFTPPATH, storeHashMap)
  self.testFtpUserName_pStoreFront = storeHashMap\get(storeFrontData.TESTFTPUSERNAME)
  self.testFtpPassword_pStoreFront = storeHashMap\get(storeFrontData.TESTFTPPASSWORD)
  self.timeCreated_pStoreFront = storeHashMap\get(EntryData.getInstance().TIMECREATED)
  self.lastModified_pStoreFront = storeHashMap\get(EntryData.getInstance().LASTMODIFIED)
  return
StoreFront.isNameValid = =>
  if not (StringValidationUtil.getInstance()\isValidRequired(self.name_f_pStoreFront, self.MINSTORENAMELENGTH_pStoreFront, self.MAXCHAR_pStoreFront))
    return false
  else
    isEscapedCharactersContained = false
    storeNameEscaped = StringEscapeUtils.escapeHtml3(self.name_f_pStoreFront)
    if not rawequal(((self.name_f_pStoreFront < storeNameEscaped and (-1)) or (self.name_f_pStoreFront > storeNameEscaped and 1) or 0), 0)
      isEscapedCharactersContained = true
    stringValidationUtil = StringValidationUtil.getInstance()
    isSpacesContained = false
    if stringValidationUtil\containsSpaces(self.name_f_pStoreFront)
      isSpacesContained = true
    if isSpacesContained or isEscapedCharactersContained
      hashMap = SpecialCharacterUtil.getHashMap()
      hashMap\put({CommonSeps.getInstance().SPACE}, self.ONE_EMPTY_STRING_ARRAY_pStoreFront)
      self.name_f_pStoreFront = Replace.new(hashMap)\all(self.name_f_pStoreFront)
  return true
StoreFront.isValid = =>
  valid = true
  valid = self\isNameValid()
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.basketName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidRequired(self.homeHostName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(require('allbinary_java').to_string(self.homeHostNamePath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidRequired(self.hostName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidRequired(require('allbinary_java').to_string(self.hostNamePath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.testHomeHostName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(require('allbinary_java').to_string(self.testHomeHostNamePath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.testHostName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(require('allbinary_java').to_string(self.testHostNamePath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidRequired(require('allbinary_java').to_string(self.imagePath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidRequired(require('allbinary_java').to_string(self.staticPath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidRequired(require('allbinary_java').to_string(self.categoryPath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidRequired(self.inventoryControl_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.subStores_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.tagLocation_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidRequired(self.packageLocation_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.ftp_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(require('allbinary_java').to_string(self.ftpPath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.ftpUserName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.ftpPassword_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.testFtp_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(require('allbinary_java').to_string(self.testFtpPath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.testFtpUserName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if not (stringValidationUtil\isValidNotRequired(self.testFtpPassword_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    valid = false
  if rawequal(valid, true)
    return true
  else
    return false
  return
StoreFront.nameValidationInfo = =>
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.name_f_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
    stringBuffer = StringMaker.new()
    stringBuffer\append('Name is invalid. Must be < ')
    stringBuffer\appendint(self.MAXCHAR_pStoreFront)
    stringBuffer\append(' and > 0 characters.<br>')
    return require('allbinary_java').to_string(stringBuffer)
  return self.EMPTY_STRING_pStoreFront
StoreFront.validationInfo = =>
  jm_fn_6 = ->
    stringValidationUtil = StringValidationUtil.getInstance()
    stringBuffer = StringMaker.new()
    stringBuffer\append(self\nameValidationInfo())
    if not (stringValidationUtil\isValidRequired(self.basketName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Basket name is invalid. Must be < ')
      stringBuffer\appendint(self.MAXCHAR_pStoreFront)
      stringBuffer\append(' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidRequired(self.homeHostName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Home host name is invalid. Must be < ')
      stringBuffer\appendint(self.MAXCHAR_pStoreFront)
      stringBuffer\append(' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(require('allbinary_java').to_string(self.homeHostNamePath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Home host name path is invalid. Must be < ')
      stringBuffer\appendint(self.MAXCHAR_pStoreFront)
      stringBuffer\append(' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidRequired(self.hostName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Host name is invalid. Must be < ')
      stringBuffer\appendint(self.MAXCHAR_pStoreFront)
      stringBuffer\append(' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidRequired(require('allbinary_java').to_string(self.hostNamePath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Host name path is invalid. Must be < ')
      stringBuffer\appendint(self.MAXCHAR_pStoreFront)
      stringBuffer\append(' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(self.testHomeHostName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Test home host name is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(require('allbinary_java').to_string(self.testHomeHostNamePath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Test home host name path is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(self.testHostName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Test host name is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(require('allbinary_java').to_string(self.testHostNamePath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Test host name path is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidRequired(require('allbinary_java').to_string(self.imagePath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Image path is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidRequired(require('allbinary_java').to_string(self.staticPath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Static path is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidRequired(require('allbinary_java').to_string(self.categoryPath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Category path is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidRequired(self.inventoryControl_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Inventory control is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(self.subStores_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Sub stores is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(self.tagLocation_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Tag location is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidRequired(self.packageLocation_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Package location is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(self.ftp_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Ftp is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(require('allbinary_java').to_string(self.ftpPath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Ftp path is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(self.ftpUserName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Ftp username is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(self.ftpPassword_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Ftp password is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(self.testFtp_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Test ftp is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(require('allbinary_java').to_string(self.testFtpPath_pStoreFront), self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Test ftp Path is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(self.testFtpUserName_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Test ftp username is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    if not (stringValidationUtil\isValidNotRequired(self.testFtpPassword_pStoreFront, self.MINCHAR_pStoreFront, self.MAXCHAR_pStoreFront))
      stringBuffer\append('Test ftp password is invalid. Must be < ' .. require('allbinary_java').to_string(self.MAXCHAR_pStoreFront) .. ' and > 0 characters.<br>')
    do
      return '__jreturn', require('allbinary_java').to_string(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
      return 'Error Validating Form'
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreFront.getTestHtmlPath = =>
  return URLGLOBALS.getTestHtmlPath() + self\getCurrentHostNamePath()
StoreFront.getCurrentHostName = =>
  location = self.EMPTY_STRING_pStoreFront
  if URLGLOBALS.isTestingMode()
    location = self\getTestHostName()
  else
    location = self\getHostName()
  return location
StoreFront.getCurrentHostNamePath = =>
  location = self.EMPTY_STRING_pStoreFront
  if URLGLOBALS.isTestingMode()
    location = self\getTestHostNamePath()
  else
    location = self\getHostNamePath()
  return location
StoreFront.getCurrentHomeHostName = =>
  location = self.EMPTY_STRING_pStoreFront
  if URLGLOBALS.isTestingMode()
    location = self\getTestHomeHostName()
  else
    location = self\getHomeHostName()
  return location
StoreFront.getCurrentHomeHostNamePath = =>
  location = self.EMPTY_STRING_pStoreFront
  if URLGLOBALS.isTestingMode()
    location = self\getTestHomeHostNamePath()
  else
    location = self\getHomeHostNamePath()
  return location
StoreFront.getName = =>
  return self.name_f_pStoreFront
StoreFront.getBasketName = =>
  return self.basketName_pStoreFront
StoreFront.getHomeHostName = =>
  return self.homeHostName_pStoreFront
StoreFront.getHomeHostNamePath = =>
  return require('allbinary_java').to_string(self.homeHostNamePath_pStoreFront)
StoreFront.getHostName = =>
  return self.hostName_pStoreFront
StoreFront.getHostNamePath = =>
  return require('allbinary_java').to_string(self.hostNamePath_pStoreFront)
StoreFront.getTestHomeHostName = =>
  return self.testHomeHostName_pStoreFront
StoreFront.getTestHomeHostNamePath = =>
  return require('allbinary_java').to_string(self.testHomeHostNamePath_pStoreFront)
StoreFront.getTestHostName = =>
  return self.testHostName_pStoreFront
StoreFront.getTestHostNamePath = =>
  return require('allbinary_java').to_string(self.testHostNamePath_pStoreFront)
StoreFront.getStaticPath = =>
  return require('allbinary_java').to_string(self.staticPath_pStoreFront)
StoreFront.getCategoryPath = =>
  return require('allbinary_java').to_string(self.categoryPath_pStoreFront)
StoreFront.getInventoryControl = =>
  return self.inventoryControl_pStoreFront
StoreFront.getSubStores = =>
  jm_fn_7 = ->
    tokenizer = Tokenizer.new(CommonSeps.getInstance().SEMICOLON)
    subStoreVector = tokenizer\getTokensFromString(self.subStores_pStoreFront, BasicArrayListD_jm4.new())
    do
      return '__jreturn', subStoreVector
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreFront.getTagLocation = =>
  return self.tagLocation_pStoreFront
StoreFront.getPackageLocation_j0 = =>
  return self.packageLocation_pStoreFront
StoreFront.getFtp = =>
  return self.ftp_pStoreFront
StoreFront.getFtpUserName = =>
  return self.ftpUserName_pStoreFront
StoreFront.getFtpPassword = =>
  return self.ftpPassword_pStoreFront
StoreFront.getTestFtp = =>
  return self.testFtp_pStoreFront
StoreFront.getTestFtpUserName = =>
  return self.testFtpUserName_pStoreFront
StoreFront.getTestFtpPassword = =>
  return self.testFtpPassword_pStoreFront
StoreFront.getFtpPath = =>
  return require('allbinary_java').to_string(self.ftpPath_pStoreFront)
StoreFront.getTestFtpPath = =>
  return require('allbinary_java').to_string(self.testFtpPath_pStoreFront)
StoreFront.getTimeCreated = =>
  return self.timeCreated_pStoreFront
StoreFront.getLastModified = =>
  return self.lastModified_pStoreFront
StoreFront.setName = (value) =>
  self.name_f_pStoreFront = value
  return
StoreFront.setBasketName = (value) =>
  self.basketName_pStoreFront = value
  return
StoreFront.setHomeHostName = (value) =>
  self.homeHostName_pStoreFront = value
  return
StoreFront.setHomeHostNamePath = (value) =>
  self.homeHostNamePath_pStoreFront = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setHostName = (value) =>
  self.hostName_pStoreFront = value
  return
StoreFront.setHostNamePath = (value) =>
  self.hostNamePath_pStoreFront = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setTestHomeHostName = (value) =>
  self.testHomeHostName_pStoreFront = value
  return
StoreFront.setTestHomeHostNamePath = (value) =>
  self.testHomeHostNamePath_pStoreFront = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setTestHostName = (value) =>
  self.testHostName_pStoreFront = value
  return
StoreFront.setTestHostNamePath = (value) =>
  self.testHostNamePath_pStoreFront = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setImagePath = (value) =>
  self.imagePath_pStoreFront = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setStaticPath = (value) =>
  self.staticPath_pStoreFront = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setCategoryPath = (value) =>
  self.categoryPath_pStoreFront = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setSubStores = (value) =>
  self.subStores_pStoreFront = value
  return
StoreFront.setTagLocation = (value) =>
  self.tagLocation_pStoreFront = value
  return
StoreFront.setPackageLocation = (value) =>
  self.packageLocation_pStoreFront = value
  return
StoreFront.setInventoryControl = (value) =>
  self.inventoryControl_pStoreFront = value
  return
StoreFront.getPackageLocation_j1 = (value) =>
  self.packageLocation_pStoreFront = value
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
  self.ftp_pStoreFront = value
  return
StoreFront.setFtpUserName = (value) =>
  self.ftpUserName_pStoreFront = value
  return
StoreFront.setFtpPassword = (value) =>
  self.ftpPassword_pStoreFront = value
  return
StoreFront.setTestFtp = (value) =>
  self.testFtp_pStoreFront = value
  return
StoreFront.setTestFtpUserName = (value) =>
  self.testFtpUserName_pStoreFront = value
  return
StoreFront.setTestFtpPassword = (value) =>
  self.testFtpPassword_pStoreFront = value
  return
StoreFront.setTimeCreated = (value) =>
  self.timeCreated_pStoreFront = value
  return
StoreFront.setLastModified = (value) =>
  self.lastModified_pStoreFront = value
  return
StoreFront.setFtpPath = (value) =>
  self.ftpPath_pStoreFront = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.setTestFtpPath = (value) =>
  self.testFtpPath_pStoreFront = AbPath.new(value, StringUtil.getInstance().EMPTY_STRING)
  return
StoreFront.createDirectories = =>
  storeAbPath = AbPath.new(URLGLOBALS.getWebappPath() + self\getCurrentHomeHostNamePath(), StringUtil.getInstance().EMPTY_STRING)
  if not (self.directory_pStoreFront\create(storeAbPath))
    return false
  if not (self.directory_pStoreFront\create(AbPath.new(storeAbPath + self\getCategoryPath(), StringUtil.getInstance().EMPTY_STRING)))
    return false
  if not (self.directory_pStoreFront\create(AbPath.new(storeAbPath + self\getStaticPath(), StringUtil.getInstance().EMPTY_STRING)))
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
    viewPath = require('allbinary_java').to_string(stringBuffer)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(viewPath)
    stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().INSTALLPATH)
    fromDirectoryAbPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(viewPath)
    stringBuffer\append('special')
    stringBuffer\append(AbPathData.getInstance().SEPARATOR)
    fromSpecialDirectoryAbPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(viewPath)
    stringBuffer\append(self\getName())
    stringBuffer\append(AbPathData.getInstance().SEPARATOR)
    toDirectoryAbPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
    if rawequal(current, 0)
      if not (self.directory_pStoreFront\create(toDirectoryAbPath))
        error(require('java.lang.Exception').new('Unable to create store view directory: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(toDirectoryAbPath))), 0)
    viewTotal = java_idiv(((((total * 85) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 100)
    installTotal = java_idiv(((((total * 93) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 100)
    if current < viewTotal
      file = AbFile.createAbFileFromAbPath(fromSpecialDirectoryAbPath)
      if file\isDirectory()
        halfViewTotal = java_idiv(viewTotal, 2)
        if current < halfViewTotal
          self\installViews(fromSpecialDirectoryAbPath, toDirectoryAbPath, current, halfViewTotal)
        elseif current < viewTotal
          self\installViews(fromDirectoryAbPath, toDirectoryAbPath, (((current - halfViewTotal) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), viewTotal - halfViewTotal)
      else
        self\installViews(fromDirectoryAbPath, toDirectoryAbPath, current, viewTotal)
    elseif current < installTotal
      self\installResources(fromDirectoryAbPath, (((current - viewTotal) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), installTotal - viewTotal)
    else
      self\installMedia(fromDirectoryAbPath, (((current - installTotal) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((total - installTotal) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'install()', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return
StoreFront.installViews = (fromDirectoryAbPath, toDirectoryAbPath, current, total) =>
  FileUtil.getInstance()\copyDirectoryPortion(fromDirectoryAbPath, toDirectoryAbPath, true, false, current, total)
  return
StoreFront.installResources = (fromDirectoryAbPath, current, total) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(require('allbinary_java').to_string(fromDirectoryAbPath))
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  stringBuffer\append('Resources')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  installCategoryAbPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(URLGLOBALS.getMainPath())
  stringBuffer\append(self\getCurrentHomeHostNamePath())
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  stringBuffer\append(self\getCategoryPath())
  categoryAbPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
  FileUtil.getInstance()\copyDirectoryPortion(installCategoryAbPath, categoryAbPath, true, false, current, total)
  return
StoreFront.installMedia = (fromDirectoryAbPath, current, total) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(require('allbinary_java').to_string(fromDirectoryAbPath))
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().TEMPLATEPATH)
  stringBuffer\append('images')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  viewStoreImagesDirectoryAbPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
  storeAbPath = AbPath.new(URLGLOBALS.getWebappPath() + self\getCurrentHomeHostNamePath(), StringUtil.getInstance().EMPTY_STRING)
  FileUtil.getInstance()\copyDirectoryPortion(viewStoreImagesDirectoryAbPath, storeAbPath, true, false, current, total)
  return
StoreFront.toVector = =>
  dataVector = BasicArrayListD_jm4.new()
  dataVector\add(self.name_f_pStoreFront)
  dataVector\add(self.homeHostName_pStoreFront)
  dataVector\add(require('allbinary_java').to_string(self.homeHostNamePath_pStoreFront))
  dataVector\add(self.hostName_pStoreFront)
  dataVector\add(require('allbinary_java').to_string(self.hostNamePath_pStoreFront))
  dataVector\add(self.testHomeHostName_pStoreFront)
  dataVector\add(require('allbinary_java').to_string(self.testHomeHostNamePath_pStoreFront))
  dataVector\add(self.testHostName_pStoreFront)
  dataVector\add(require('allbinary_java').to_string(self.testHostNamePath_pStoreFront))
  dataVector\add(require('allbinary_java').to_string(self.imagePath_pStoreFront))
  dataVector\add(require('allbinary_java').to_string(self.staticPath_pStoreFront))
  dataVector\add(require('allbinary_java').to_string(self.categoryPath_pStoreFront))
  dataVector\add(self.inventoryControl_pStoreFront)
  contextConfigurationDomDocumentMapping = ContextConfigurationDomDocumentMapping.new(self\getContextConfigurationInterface())
  dataVector\add(contextConfigurationDomDocumentMapping\toDomDocumentString())
  dataVector\add(self.subStores_pStoreFront)
  dataVector\add(self.tagLocation_pStoreFront)
  dataVector\add(self.packageLocation_pStoreFront)
  dataVector\add(self.ftp_pStoreFront)
  dataVector\add(require('allbinary_java').to_string(self.ftpPath_pStoreFront))
  dataVector\add(self.ftpUserName_pStoreFront)
  dataVector\add(self.ftpPassword_pStoreFront)
  dataVector\add(self.testFtp_pStoreFront)
  dataVector\add(require('allbinary_java').to_string(self.testFtpPath_pStoreFront))
  dataVector\add(self.testFtpUserName_pStoreFront)
  dataVector\add(self.testFtpPassword_pStoreFront)
  calendar = Calendar.getInstance()
  time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
  dataVector\add(time)
  dataVector\add(time)
  return dataVector
StoreFront.toHashMap = =>
  storeFrontData = StoreFrontData.getInstance()
  dataHashMap = StdUtil.getInstance()\createHashMap()
  dataHashMap\put(storeFrontData.NAME, self.name_f_pStoreFront)
  dataHashMap\put(storeFrontData.HOMEHOSTNAME, self.homeHostName_pStoreFront)
  dataHashMap\put(storeFrontData.HOMEHOSTNAMEPATH, require('allbinary_java').to_string(self.homeHostNamePath_pStoreFront))
  dataHashMap\put(storeFrontData.HOSTNAME, self.hostName_pStoreFront)
  dataHashMap\put(storeFrontData.HOSTNAMEPATH, require('allbinary_java').to_string(self.hostNamePath_pStoreFront))
  dataHashMap\put(storeFrontData.TESTHOMEHOSTNAME, self.testHomeHostName_pStoreFront)
  dataHashMap\put(storeFrontData.TESTHOMEHOSTNAMEPATH, require('allbinary_java').to_string(self.testHomeHostNamePath_pStoreFront))
  dataHashMap\put(storeFrontData.TESTHOSTNAME, self.testHostName_pStoreFront)
  dataHashMap\put(storeFrontData.TESTHOSTNAMEPATH, require('allbinary_java').to_string(self.testHostNamePath_pStoreFront))
  dataHashMap\put(storeFrontData.IMAGEPATH, require('allbinary_java').to_string(self.imagePath_pStoreFront))
  dataHashMap\put(storeFrontData.STATICPATH, require('allbinary_java').to_string(self.staticPath_pStoreFront))
  dataHashMap\put(storeFrontData.CATEGORYPATH, require('allbinary_java').to_string(self.categoryPath_pStoreFront))
  dataHashMap\put(storeFrontData.INVENTORYCONTROL, self.inventoryControl_pStoreFront)
  contextConfigurationDomDocumentMapping = ContextConfigurationDomDocumentMapping.new(self\getContextConfigurationInterface())
  dataHashMap\put(storeFrontData.CONFIGURATION, contextConfigurationDomDocumentMapping\toDomDocumentString())
  dataHashMap\put(storeFrontData.SUBSTORES, self.subStores_pStoreFront)
  dataHashMap\put(storeFrontData.TAGLOCATION, self.tagLocation_pStoreFront)
  dataHashMap\put(storeFrontData.PACKAGELOCATION, self.packageLocation_pStoreFront)
  dataHashMap\put(storeFrontData.FTP, self.ftp_pStoreFront)
  dataHashMap\put(storeFrontData.FTPPATH, require('allbinary_java').to_string(self.ftpPath_pStoreFront))
  dataHashMap\put(storeFrontData.FTPUSERNAME, self.ftpUserName_pStoreFront)
  dataHashMap\put(storeFrontData.FTPPASSWORD, self.ftpPassword_pStoreFront)
  dataHashMap\put(storeFrontData.TESTFTP, self.testFtp_pStoreFront)
  dataHashMap\put(storeFrontData.TESTFTPPATH, require('allbinary_java').to_string(self.testFtpPath_pStoreFront))
  dataHashMap\put(storeFrontData.TESTFTPUSERNAME, self.testFtpUserName_pStoreFront)
  dataHashMap\put(storeFrontData.TESTFTPPASSWORD, self.testFtpPassword_pStoreFront)
  calendar = Calendar.getInstance()
  time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
  dataHashMap\put(EntryData.getInstance().LASTMODIFIED, time)
  return dataHashMap
StoreFront.getKey = =>
  return self\getName()
StoreFront.getContextConfigurationInterface = =>
  return self.contextConfigurationInterface_pStoreFront
StoreFront.setContextConfigurationInterface = (contextConfigurationInterface) =>
  self.contextConfigurationInterface_pStoreFront = contextConfigurationInterface
  return
StoreFront.RESOURCES = ' Resources' .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
return StoreFront

