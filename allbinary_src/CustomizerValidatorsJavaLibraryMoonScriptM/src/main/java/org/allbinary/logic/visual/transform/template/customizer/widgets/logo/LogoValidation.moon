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
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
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
LogoValidation.__index = LogoValidation
LogoValidation.className = 'LogoValidation'
LogoValidation.javaClassName = 'org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation'
setmetatable(LogoValidation, {__index: Validation})
LogoValidation.java_implements = ' DomNodeInterface '
LogoValidation.java_interfaces = ->
  return {DomNodeInterface}
LogoValidation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.logoFileItem == nil
    self.logoFileItem = nil
  if self.logoAbPath == nil
    self.logoAbPath = nil
  if self.logoFile == nil
    self.logoFile = nil
  if self.isFile == nil
    self.isFile = false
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
  self.isFile = false
  self.logoAbPath = nil
  self.logoFile = nil
  return self
LogoValidation._new1_1 = (self, node) ->
  java_super_init(Validation, self)
  LogoValidation._init_fields(self)
  self.isFile = false
  self.logoAbPath = AbPath.new(DomSearchHelper.getNode(LogoData.getInstance().IMAGEPATH, node\getChildNodes())\getNodeValue(), StringUtil.getInstance().EMPTY_STRING)
  self.logoFile = DomSearchHelper.getNode(LogoData.getInstance().IMAGEFILENAME, node\getChildNodes())\getNodeValue()
  return self
LogoValidation._new1_2 = (self, hashMap) ->
  java_super_init(Validation, self)
  LogoValidation._init_fields(self)
  self.isFile = true
  self\getFormData(hashMap)
  return self
LogoValidation.getFormData = (hashMap) =>
  self.logoFileItem = hashMap\get(LogoData.getInstance().IMAGE)
  self.logoAbPath = AbPath.new(hashMap\get(LogoData.getInstance().IMAGEPATH), StringUtil.getInstance().EMPTY_STRING)
  if not rawequal(self.logoFileItem, nil)
    self.logoFile = HttpRequestUtil.getInstance()\generateFileName(self.logoFileItem\getName())
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('HashMap: ')
    stringBuffer\append(tostring(hashMap))
    stringBuffer\append('\nLogoFileName: ')
    stringBuffer\append(self.logoFile)
    self.logUtil\putF(tostring(stringBuffer), self, 'getFormData()')
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(LogoValidation, 'getFormData', 1, jm_fn_3)
LogoValidation.isValid = =>
  jm_fn_4 = ->
    valid = true
    fileData = FileData.getInstance()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('LogoValidation', self, self.commonStrings.IS_VALID)
    if not (StringValidationUtil.getInstance()\isValidRequired(tostring(self.logoAbPath), 0, 512))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF(require('allbinary_java').to_string('logoPath is invalid: ') .. require('allbinary_java').to_string(tostring(self.logoAbPath)), self, self.commonStrings.IS_VALID)
      do
        return '__jreturn', false
    if not (StringValidationUtil.getInstance()\isValidRequired(self.logoFile, fileData.MINLEN, fileData.MAXLEN))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF(require('allbinary_java').to_string('logoFile is invalid: ') .. require('allbinary_java').to_string(self.logoFile), self, self.commonStrings.IS_VALID)
      do
        return '__jreturn', false
    if self.isFile
      if rawequal(self.logoFileItem, nil)
        do
          return '__jreturn', false
      if self.logoFileItem\getSize() > fileData.MAXIMAGEFILESIZE or self.logoFileItem\getSize() < fileData.MINIMAGEFILESIZE
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
          self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Image File Is Not The Right Size. ') .. require('allbinary_java').to_string(fileData.MINIMAGEFILESIZE)) .. require('allbinary_java').to_string('< > ')) .. require('allbinary_java').to_string(fileData.MAXIMAGEFILESIZE), self, self.commonStrings.IS_VALID)
        do
          return '__jreturn', false
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('Logo Validation: ') .. require('allbinary_java').to_string(valid), self, self.commonStrings.IS_VALID)
    do
      return '__jreturn', valid
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put('Failed to validate form', self, self.commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(LogoValidation, 'isValid', 0)
LogoValidation.validationInfo = =>
  jm_fn_5 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\append('Logo is not valid.')
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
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
java_overload(LogoValidation, 'validationInfo', 0)
LogoValidation.toValidationInfoDoc = =>
  return nil
java_overload(LogoValidation, 'toValidationInfoDoc', 0)
LogoValidation.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(LogoValidation, 'toValidationInfoNode', 1, jm_fn_6)
LogoValidation.toHashMap = =>
  stringUtil = StringUtil.getInstance()
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(LogoData.getInstance().IMAGE, stringUtil.EMPTY_STRING)
  if not rawequal(self.logoFile, nil)
    hashMap\put(LogoData.getInstance().IMAGEPATH, tostring(self.logoAbPath))
    hashMap\put(LogoData.getInstance().IMAGEFILENAME, self.logoFile)
  else
    hashMap\put(LogoData.getInstance().IMAGEPATH, nil)
    hashMap\put(LogoData.getInstance().IMAGEFILENAME, self.logoFile)
  return hashMap
java_overload(LogoValidation, 'toHashMap', 0)
LogoValidation.toXmlNode = (document) =>
  hashMap = self\toHashMap()
  return ModDomHelper.createNameValueNodes(document, LogoData.getInstance().NAME, hashMap)
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(LogoValidation, 'toXmlNode', 1, jm_fn_7)
LogoValidation.processLogoFile = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Processing logoFile: ')
    stringBuffer\append(tostring(self.logoAbPath))
    stringBuffer\append(self.logoFile)
    self.logUtil\putF(tostring(stringBuffer), self, 'processLogoFile()')
  LogoImageFileUtil.new(self.logoAbPath, self.logoFile)\saveFiles(self.logoFileItem)
  return
java_overload(LogoValidation, 'processLogoFile', 0)
return LogoValidation

