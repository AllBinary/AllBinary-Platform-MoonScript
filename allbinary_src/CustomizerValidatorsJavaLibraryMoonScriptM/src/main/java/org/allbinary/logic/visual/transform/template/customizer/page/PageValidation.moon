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
-- package org.allbinary.logic.visual.transform.template.customizer.page
PageValidation = {}
package.loaded['org.allbinary.logic.visual.transform.template.customizer.page.PageValidation'] = PageValidation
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
PageData = java_lazy('org.allbinary.business.page.PageData')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
Validation = require('org.allbinary.logic.control.validate.Validation')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
TitleData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData')
TitleValidation = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
PageValidation.__index = PageValidation
PageValidation.className = 'PageValidation'
PageValidation.javaClassName = 'org.allbinary.logic.visual.transform.template.customizer.page.PageValidation'
setmetatable(PageValidation, {__index: Validation})
PageValidation.java_implements = ' DomNodeInterface '
PageValidation.java_interfaces = ->
  return {DomNodeInterface}
PageValidation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.title == nil
    self.title = nil
  return
PageValidation._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return PageValidation._new0(self, ...)
  elseif count == 1
    return PageValidation._new1(self, ...)
  error('No constructor of PageValidation takes ' .. count .. ' arguments')
  return
PageValidation.new = (...) ->
  self = setmetatable({}, PageValidation)
  PageValidation._jinit(self, ...)
  return self
PageValidation._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Document'))
    return PageValidation._new1_1(self, ...)
  return PageValidation._new1_2(self, ...)
PageValidation._new0 = (self) ->
  java_super_init(Validation, self)
  PageValidation._init_fields(self)
  self.title = TitleValidation.new()
  return self
PageValidation._new1_1 = (self, document) ->
  java_super_init(Validation, self)
  PageValidation._init_fields(self)
  node = DomSearchHelper.getNode(TitleData.getInstance().NAME, document\getElementsByTagName(PageData.getInstance().NAME))
  self.title = TitleValidation.new(node)
  return self
PageValidation._new1_2 = (self, hashMap) ->
  java_super_init(Validation, self)
  PageValidation._init_fields(self)
  self\getFormData(hashMap)
  return self
PageValidation.getFormData = (hashMap) =>
  self.title = TitleValidation.new(hashMap)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(PageValidation, 'getFormData', 1, jm_fn_3)
PageValidation.isValid = =>
  jm_fn_4 = ->
    valid = true
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('PageValidation', self, self.commonStrings.IS_VALID)
    if not (self.title\isValid())
      valid = false
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('PageValidation: ') .. require('allbinary_java').to_string(valid), self, self.commonStrings.IS_VALID)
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
java_overload(PageValidation, 'isValid', 0)
PageValidation.validationInfo = =>
  jm_fn_5 = ->
    stringBuffer = StringMaker.new()
    if not (self.title\isValid())
      stringBuffer\append(self.title\validationInfo())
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
java_overload(PageValidation, 'validationInfo', 0)
PageValidation.toValidationInfoDoc = =>
  return nil
java_overload(PageValidation, 'toValidationInfoDoc', 0)
PageValidation.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(PageValidation, 'toValidationInfoNode', 1, jm_fn_6)
PageValidation.toXmlNode = (document) =>
  node = document\createElement(PageData.getInstance().NAME)
  node\appendChild(self.title\toXmlNode(document))
  return node
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(PageValidation, 'toXmlNode', 1, jm_fn_7)
return PageValidation

