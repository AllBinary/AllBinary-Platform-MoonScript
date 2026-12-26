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
-- package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
LogoValidation = {}
package.loaded['org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation'] = LogoValidation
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
HashMap = java_lazy('java.util.HashMap')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
HttpRequestUtil = java_lazy('org.allbinary.logic.communication.http.request.HttpRequestUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
Validation = require('org.allbinary.logic.control.validate.Validation')
FileData = java_lazy('org.allbinary.logic.io.file.FileData')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
FileItem = java_lazy('org.apache.commons.fileupload.FileItem')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
LogoData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData')
LogoImageFileUtil = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil')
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
LogoValidation.__index = LogoValidation
LogoValidation.className = 'LogoValidation'
LogoValidation.javaClassName = 'org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation'
setmetatable(LogoValidation, {__index: Validation})
LogoValidation.java_implements = ' DomNodeInterface '
LogoValidation.java_interfaces = ->
  return {DomNodeInterface}
LogoValidation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.logoFileItem_pLogoValidation == nil
    self.logoFileItem_pLogoValidation = nil
  if self.logoAbPath_pLogoValidation == nil
    self.logoAbPath_pLogoValidation = nil
  if self.logoFile_pLogoValidation == nil
    self.logoFile_pLogoValidation = nil
  if self.isFile_pLogoValidation == nil
    self.isFile_pLogoValidation = false
  return
LogoValidation._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return LogoValidation._new0(self, ...)
  elseif count == 1
    return LogoValidation._new1(self, ...)
  error('No constructor of LogoValidation takes ' .. count .. ' arguments')
  return
LogoValidation.new = (...) ->
  self = setmetatable({}, LogoValidation)
  LogoValidation._jinit(self, ...)
  return self
LogoValidation._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Node'))
    return LogoValidation._new1_1(self, ...)
  return LogoValidation._new1_2(self, ...)
LogoValidation._new0 = (self) ->
  java_super_init(Validation, self)
  LogoValidation._init_fields(self)
  self.isFile_pLogoValidation = false
  self.logoAbPath_pLogoValidation = nil
  self.logoFile_pLogoValidation = nil
  return self
LogoValidation._new1_1 = (self, node) ->
  java_super_init(Validation, self)
  LogoValidation._init_fields(self)
  self.isFile_pLogoValidation = false
  self.logoAbPath_pLogoValidation = AbPath.new(DomSearchHelper.getNode(LogoData.getInstance().IMAGEPATH, node\getChildNodes())\getNodeValue(), StringUtil.getInstance().EMPTY_STRING)
  self.logoFile_pLogoValidation = DomSearchHelper.getNode(LogoData.getInstance().IMAGEFILENAME, node\getChildNodes())\getNodeValue()
  return self
LogoValidation._new1_2 = (self, hashMap) ->
  java_super_init(Validation, self)
  LogoValidation._init_fields(self)
  self.isFile_pLogoValidation = true
  self\getFormData(hashMap)
  return self
LogoValidation.getFormData = (hashMap) =>
  self.logoFileItem_pLogoValidation = hashMap\get(LogoData.getInstance().IMAGE)
  self.logoAbPath_pLogoValidation = AbPath.new(hashMap\get(LogoData.getInstance().IMAGEPATH), StringUtil.getInstance().EMPTY_STRING)
  if not rawequal(self.logoFileItem_pLogoValidation, nil)
    self.logoFile_pLogoValidation = HttpRequestUtil.getInstance()\generateFileName(self.logoFileItem_pLogoValidation\getName())
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('HashMap: ')
    stringBuffer\append(require('allbinary_java').to_string(hashMap))
    stringBuffer\append('\nLogoFileName: ')
    stringBuffer\append(self.logoFile_pLogoValidation)
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'getFormData()')
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(LogoValidation, 'getFormData', 1, jm_fn_3, 'ClassOrInterfaceType:HashMap')
LogoValidation.isValid = =>
  jm_fn_4 = ->
    valid = true
    fileData = FileData.getInstance()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('LogoValidation', self, self.commonStrings.IS_VALID)
    if not (StringValidationUtil.getInstance()\isValidRequired(require('allbinary_java').to_string(self.logoAbPath_pLogoValidation), 0, 512))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF('logoPath is invalid: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self.logoAbPath_pLogoValidation)), self, self.commonStrings.IS_VALID)
      do
        return '__jreturn', false
    if not (StringValidationUtil.getInstance()\isValidRequired(self.logoFile_pLogoValidation, fileData.MINLEN, fileData.MAXLEN))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF('logoFile is invalid: ' .. require('allbinary_java').to_string(self.logoFile_pLogoValidation), self, self.commonStrings.IS_VALID)
      do
        return '__jreturn', false
    if self.isFile_pLogoValidation
      if rawequal(self.logoFileItem_pLogoValidation, nil)
        do
          return '__jreturn', false
      if self.logoFileItem_pLogoValidation\getSize() > fileData.MAXIMAGEFILESIZE or self.logoFileItem_pLogoValidation\getSize() < fileData.MINIMAGEFILESIZE
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
          self.logUtil\putF('Image File Is Not The Right Size. ' .. require('allbinary_java').to_string(fileData.MINIMAGEFILESIZE) .. '< > ' .. require('allbinary_java').to_string(fileData.MAXIMAGEFILESIZE), self, self.commonStrings.IS_VALID)
        do
          return '__jreturn', false
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('Logo Validation: ' .. require('allbinary_java').to_string(valid), self, self.commonStrings.IS_VALID)
    do
      return '__jreturn', valid
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put('Failed to validate form', self, self.commonStrings.IS_VALID, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(LogoValidation, 'isValid', 0, nil, '')
LogoValidation.validationInfo = =>
  jm_fn_5 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\append('Logo is not valid.')
    do
      return '__jreturn', require('allbinary_java').to_string(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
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
java_overload(LogoValidation, 'validationInfo', 0, nil, '')
LogoValidation.toValidationInfoDoc = =>
  return nil
java_overload(LogoValidation, 'toValidationInfoDoc', 0, nil, '')
LogoValidation.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(LogoValidation, 'toValidationInfoNode', 1, jm_fn_6, 'ClassOrInterfaceType:Document')
LogoValidation.toHashMap = =>
  stringUtil = StringUtil.getInstance()
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(LogoData.getInstance().IMAGE, stringUtil.EMPTY_STRING)
  if not rawequal(self.logoFile_pLogoValidation, nil)
    hashMap\put(LogoData.getInstance().IMAGEPATH, require('allbinary_java').to_string(self.logoAbPath_pLogoValidation))
    hashMap\put(LogoData.getInstance().IMAGEFILENAME, self.logoFile_pLogoValidation)
  else
    hashMap\put(LogoData.getInstance().IMAGEPATH, nil)
    hashMap\put(LogoData.getInstance().IMAGEFILENAME, self.logoFile_pLogoValidation)
  return hashMap
java_overload(LogoValidation, 'toHashMap', 0, nil, '')
LogoValidation.toXmlNode = (document) =>
  hashMap = self\toHashMap()
  return ModDomHelper.createNameValueNodes(document, LogoData.getInstance().NAME, hashMap)
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(LogoValidation, 'toXmlNode', 1, jm_fn_7, 'ClassOrInterfaceType:Document')
LogoValidation.processLogoFile = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Processing logoFile: ')
    stringBuffer\append(require('allbinary_java').to_string(self.logoAbPath_pLogoValidation))
    stringBuffer\append(self.logoFile_pLogoValidation)
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'processLogoFile()')
  LogoImageFileUtil.new(self.logoAbPath_pLogoValidation, self.logoFile_pLogoValidation)\saveFiles(self.logoFileItem_pLogoValidation)
  return
java_overload(LogoValidation, 'processLogoFile', 0, nil, '')
return LogoValidation

