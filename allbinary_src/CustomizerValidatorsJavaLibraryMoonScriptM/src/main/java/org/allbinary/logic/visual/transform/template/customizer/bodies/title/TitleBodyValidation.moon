-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 leIIgal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.bodies.title
TitleBodyValidation = {}
package.loaded['org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation'] = TitleBodyValidation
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
DomData = java_lazy('org.allbinary.data.tree.dom.DomData')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlData = java_lazy('org.allbinary.logic.communication.sql.AbSqlData')
Validation = require('org.allbinary.logic.control.validate.Validation')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
BodyData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData')
TitleData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData')
TitleNotRequiredValidation = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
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
TitleBodyValidation.__index = TitleBodyValidation
TitleBodyValidation.className = 'TitleBodyValidation'
TitleBodyValidation.javaClassName = 'org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation'
setmetatable(TitleBodyValidation, {__index: Validation})
TitleBodyValidation.java_implements = ' DomNodeInterface '
TitleBodyValidation.java_interfaces = ->
  return {DomNodeInterface}
TitleBodyValidation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.body == nil
    self.body = nil
  if self.titleValidation == nil
    self.titleValidation = nil
  return
TitleBodyValidation._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return TitleBodyValidation._new0(self, ...)
  elseif count == 1
    return TitleBodyValidation._new1(self, ...)
  error('No constructor of TitleBodyValidation takes ' .. count .. ' arguments')
  return
TitleBodyValidation.new = (...) ->
  self = setmetatable({}, TitleBodyValidation)
  TitleBodyValidation._jinit(self, ...)
  return self
TitleBodyValidation._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Document'))
    return TitleBodyValidation._new1_1(self, ...)
  return TitleBodyValidation._new1_2(self, ...)
TitleBodyValidation._new0 = (self) ->
  java_super_init(Validation, self)
  TitleBodyValidation._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  stringUtil = StringUtil.getInstance()
  self.body = stringUtil.EMPTY_STRING
  self.titleValidation = TitleNotRequiredValidation.new()
  return self
TitleBodyValidation._new1_1 = (self, document) ->
  java_super_init(Validation, self)
  TitleBodyValidation._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(self.commonStrings.CONSTRUCTOR, self, 'Constructor(document)')
  nodeList = document\getElementsByTagName(BodyData.getInstance().NAME)
  for index = 0, nodeList\getLength() - 1
    aBodyNode = nodeList\item(index)
    aBodyValueNode = DomSearchHelper.getNode(DomData.VALUE, aBodyNode\getChildNodes())
    self.body = DomNodeHelper.getTextNodeValue(aBodyValueNode)
    titleNode = DomSearchHelper.getNode(TitleData.getInstance().NAME, aBodyNode\getChildNodes())
    self.titleValidation = TitleNotRequiredValidation.new(titleNode)
    if index > 1
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF('To Many Body Nodes', self, self.commonStrings.CONSTRUCTOR)
  return self
TitleBodyValidation._new1_2 = (self, hashMap) ->
  java_super_init(Validation, self)
  TitleBodyValidation._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(self.commonStrings.START, self, 'Constructor(hashmap)')
  self\getFormData(hashMap)
  return self
TitleBodyValidation.getFormData = (hashMap) =>
  self.body = hashMap\get(BodyData.getInstance().NAME)
  self.titleValidation = TitleNotRequiredValidation.new(hashMap)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(TitleBodyValidation, 'getFormData', 1, jm_fn_3)
TitleBodyValidation.isValid = =>
  jm_fn_4 = ->
    isValid = true
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('TitleBodyValidation', self, self.commonStrings.IS_VALID)
    if not (StringValidationUtil.getInstance()\isValidNotRequired(self.body, BodyData.getInstance().MIN, AbSqlData.MAXBLOB))
      isValid = false
    if not (self.titleValidation\isValid())
      isValid = false
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('TitleBodyValidation: ') .. require('allbinary_java').to_string(isValid), self, self.commonStrings.IS_VALID)
    do
      return '__jreturn', isValid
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
java_overload(TitleBodyValidation, 'isValid', 0)
TitleBodyValidation.validationInfo = =>
  jm_fn_5 = ->
    stringBuffer = StringMaker.new()
    do
      stringBuffer\append('Error: Data submitted is < ')
      stringBuffer\appendint(java_int(BodyData.getInstance().MIN))
      stringBuffer\append(' or > ')
      stringBuffer\appendint(java_int(AbSqlData.MAXBLOB))
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
    return 'Error Validating Form'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(TitleBodyValidation, 'validationInfo', 0)
TitleBodyValidation.toValidationInfoDoc = =>
  return nil
java_overload(TitleBodyValidation, 'toValidationInfoDoc', 0)
TitleBodyValidation.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(TitleBodyValidation, 'toValidationInfoNode', 1, jm_fn_6)
TitleBodyValidation.toXmlNode = (document) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Title Body: ') .. require('allbinary_java').to_string(self.body), self, 'toXmlNode(document)')
  node = ModDomHelper.createNameValueNodes(document, BodyData.getInstance().NAME, self.body)
  node\appendChild(self.titleValidation\toXmlNode(document))
  return node
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(TitleBodyValidation, 'toXmlNode', 1, jm_fn_7)
return TitleBodyValidation

