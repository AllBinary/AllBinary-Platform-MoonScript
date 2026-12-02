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
-- package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
HeadingValidation = {}
package.loaded['org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation'] = HeadingValidation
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
Validation = require('org.allbinary.logic.control.validate.Validation')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogoData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData')
LogoValidation = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation')
TitleData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData')
TitleValidation = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
HeadingData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingData')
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
HeadingValidation.__index = HeadingValidation
HeadingValidation.className = 'HeadingValidation'
HeadingValidation.javaClassName = 'org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation'
setmetatable(HeadingValidation, {__index: Validation})
HeadingValidation.java_implements = ' DomNodeInterface '
HeadingValidation.java_interfaces = ->
  return {DomNodeInterface}
HeadingValidation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.title == nil
    self.title = nil
  if self.logo == nil
    self.logo = nil
  return
HeadingValidation._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return HeadingValidation._new0(self, ...)
  elseif count == 1
    return HeadingValidation._new1(self, ...)
  error('No constructor of HeadingValidation takes ' .. count .. ' arguments')
  return
HeadingValidation.new = (...) ->
  self = setmetatable({}, HeadingValidation)
  HeadingValidation._jinit(self, ...)
  return self
HeadingValidation._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Document'))
    return HeadingValidation._new1_1(self, ...)
  return HeadingValidation._new1_2(self, ...)
HeadingValidation._new0 = (self) ->
  java_super_init(Validation, self)
  HeadingValidation._init_fields(self)
  self.title = TitleValidation.new()
  self.logo = LogoValidation.new()
  return self
HeadingValidation._new1_1 = (self, document) ->
  java_super_init(Validation, self)
  HeadingValidation._init_fields(self)
  headingNodeList = document\getElementsByTagName(HeadingData.NAME)
  titleNode = DomSearchHelper.getNode(TitleData.getInstance().NAME, headingNodeList\item(0)\getChildNodes())
  logoNode = DomSearchHelper.getNode(LogoData.getInstance().NAME, headingNodeList\item(0)\getChildNodes())
  self.title = TitleValidation.new(titleNode)
  self.logo = LogoValidation.new(logoNode)
  return self
HeadingValidation._new1_2 = (self, hashMap) ->
  java_super_init(Validation, self)
  HeadingValidation._init_fields(self)
  self\getFormData(hashMap)
  return self
HeadingValidation.getFormData = (hashMap) =>
  self.title = TitleValidation.new(hashMap)
  self.logo = LogoValidation.new(hashMap)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(HeadingValidation, 'getFormData', 1, jm_fn_3)
HeadingValidation.isValid = =>
  jm_fn_4 = ->
    valid = true
    titleValid = true
    logoValid = true
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.IS_VALID)
    if not (self.title\isValid())
      titleValid = false
    if not (self.logo\isValid())
      logoValid = false
    else
      self.logo\processLogoFile()
    if (not (titleValid)) and (not (logoValid))
      valid = false
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('HeadingValidation: ') .. require('allbinary_java').to_string(valid), self, self.commonStrings.IS_VALID)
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
java_overload(HeadingValidation, 'isValid', 0)
HeadingValidation.validationInfo = =>
  jm_fn_5 = ->
    valid = true
    titleValid = true
    logoValid = true
    stringBuffer = StringMaker.new()
    if not (self.title\isValid())
      titleValid = false
    if not (self.logo\isValid())
      logoValid = false
    if (not (titleValid)) and (not (logoValid))
      valid = false
    if not (valid)
      stringBuffer\append('Include a title and/or logo for the header.')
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
java_overload(HeadingValidation, 'validationInfo', 0)
HeadingValidation.toValidationInfoDoc = =>
  return nil
java_overload(HeadingValidation, 'toValidationInfoDoc', 0)
HeadingValidation.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(HeadingValidation, 'toValidationInfoNode', 1, jm_fn_6)
HeadingValidation.toXmlNode = (document) =>
  node = document\createElement(HeadingData.NAME)
  node\appendChild(self.logo\toXmlNode(document))
  node\appendChild(self.title\toXmlNode(document))
  return node
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(HeadingValidation, 'toXmlNode', 1, jm_fn_7)
return HeadingValidation

