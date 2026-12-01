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
-- package org.allbinary.logic.visual.transform.info.objectConfig
TransformInfoObjectConfigAndManipulatorFactory = {}
package.loaded['org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory'] = TransformInfoObjectConfigAndManipulatorFactory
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
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CryptFileReader = java_lazy('org.allbinary.logic.control.crypt.file.CryptFileReader')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
Document = java_lazy('org.w3c.dom.Document')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfoObjectConfigAndManipulatorFactoryBase = require('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase')
GenericStoreTransformInfoObjectConfig = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig')
TransformInfoObjectConfig = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig')
TransformInfoObjectConfigData = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData')
TransformInfoObjectConfigInterface = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface')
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
TransformInfoObjectConfigAndManipulatorFactory.__index = TransformInfoObjectConfigAndManipulatorFactory
TransformInfoObjectConfigAndManipulatorFactory.className = 'TransformInfoObjectConfigAndManipulatorFactory'
TransformInfoObjectConfigAndManipulatorFactory.javaClassName = 'org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory'
setmetatable(TransformInfoObjectConfigAndManipulatorFactory, {__index: TransformInfoObjectConfigAndManipulatorFactoryBase})
TransformInfoObjectConfigAndManipulatorFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
TransformInfoObjectConfigAndManipulatorFactory.getInstance = ->
  return TransformInfoObjectConfigAndManipulatorFactory.instance_f
TransformInfoObjectConfigAndManipulatorFactory.getInstance__static = TransformInfoObjectConfigAndManipulatorFactory.getInstance
TransformInfoObjectConfigAndManipulatorFactory._jinit = (self) ->
  java_super_init(TransformInfoObjectConfigAndManipulatorFactoryBase, self)
  TransformInfoObjectConfigAndManipulatorFactory._init_fields(self)
  return self
TransformInfoObjectConfigAndManipulatorFactory.new = (...) ->
  self = setmetatable({}, TransformInfoObjectConfigAndManipulatorFactory)
  TransformInfoObjectConfigAndManipulatorFactory._jinit(self, ...)
  return self
TransformInfoObjectConfigAndManipulatorFactory.getInstance_j3_1 = (abeClientInformation, transformInfoInterface, objectConfigFileAbPath) =>
  jm_fn_3 = ->
    data = CryptFileReader.new(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION)\get(objectConfigFileAbPath)
    do
      return '__jreturn', self\getInstance(abeClientInformation, transformInfoInterface, DomDocumentHelper.create(data))
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put('Could Not Load Object Config', TransformInfoObjectConfigAndManipulatorFactory.getInstance(), self.commonStrings.GET_INSTANCE, e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
TransformInfoObjectConfigAndManipulatorFactory.getInstance_j2 = (abeClientInformation, transformInfoInterface) =>
  jm_fn_4 = ->
    stringValidationUtil = StringValidationUtil.getInstance()
    if (not rawequal(transformInfoInterface, nil)) and (not (stringValidationUtil\isEmpty(transformInfoInterface\getStoreName())))
      do
        return '__jreturn', GenericStoreTransformInfoObjectConfig.new(abeClientInformation, transformInfoInterface)
    else
      do
        return '__jreturn', TransformInfoObjectConfig.new(transformInfoInterface)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed To Get Instance: '
    if not rawequal(transformInfoInterface, nil)
      error = require('allbinary_java').to_string(error) .. require('allbinary_java').to_string(transformInfoInterface\getName())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory.getInstance(), self.commonStrings.GET_INSTANCE, e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
TransformInfoObjectConfigAndManipulatorFactory.getInstance_j3_2 = (abeClientInformation, transformInfoInterface, document) =>
  jm_fn_5 = ->
    stringValidationUtil = StringValidationUtil.getInstance()
    if (not rawequal(transformInfoInterface, nil)) and (not (stringValidationUtil\isEmpty(transformInfoInterface\getStoreName())))
      do
        return '__jreturn', GenericStoreTransformInfoObjectConfig.new(abeClientInformation, transformInfoInterface, document)
    else
      do
        return '__jreturn', TransformInfoObjectConfig.new(transformInfoInterface, document)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed To Get Instance: '
    if not rawequal(transformInfoInterface, nil)
      error = require('allbinary_java').to_string(error) .. require('allbinary_java').to_string(transformInfoInterface\getName())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory.getInstance(), 'getInstance(document)', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
TransformInfoObjectConfigAndManipulatorFactory.getInstance = (...) =>
  count = select('#', ...)
  if count == 3
    return self\getInstance_j3(...)
  if count == 2
    return self\getInstance_j2(...)
  parent = getmetatable(TransformInfoObjectConfigAndManipulatorFactory).__index
  if parent.getInstance
    return parent.getInstance(self, ...)
  error('No method getInstance takes ' .. count .. ' arguments')
  return
TransformInfoObjectConfigAndManipulatorFactory.getInstance__jdispatcher = TransformInfoObjectConfigAndManipulatorFactory.getInstance
TransformInfoObjectConfigAndManipulatorFactory.getInstance_j3 = (...) =>
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface')) and (java_a2 == nil or java_is(java_a2, 'TransformInfoInterface')) and (java_a3 == nil or java_is(java_a3, 'AbPath'))
    return TransformInfoObjectConfigAndManipulatorFactory.getInstance_j3_1(self, ...)
  return TransformInfoObjectConfigAndManipulatorFactory.getInstance_j3_2(self, ...)
TransformInfoObjectConfigAndManipulatorFactory.getInstance__instance = TransformInfoObjectConfigAndManipulatorFactory.getInstance
TransformInfoObjectConfigAndManipulatorFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return TransformInfoObjectConfigAndManipulatorFactory.getInstance__static()
  return TransformInfoObjectConfigAndManipulatorFactory.getInstance__instance(...)
TransformInfoObjectConfigAndManipulatorFactory.instance_f = TransformInfoObjectConfigAndManipulatorFactory.new()
return TransformInfoObjectConfigAndManipulatorFactory

