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
-- package org.allbinary.input.automation.module.generic.configuration.profile
GenericProfileDataWorkerType = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType'] = GenericProfileDataWorkerType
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
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
InputImageType = java_lazy('org.allbinary.input.media.image.InputImageType')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
GenericProfileDataWorkerTypeInterface = require('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerTypeInterface')
GenericProfileDataWorkerData = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerData')
SavedCaptureGenericProfileDataWorkerType = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType')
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
GenericProfileDataWorkerType.__index = GenericProfileDataWorkerType
GenericProfileDataWorkerType.className = 'GenericProfileDataWorkerType'
GenericProfileDataWorkerType.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType'
GenericProfileDataWorkerType.java_implements = ' GenericProfileDataWorkerTypeInterface '
GenericProfileDataWorkerType.java_interfaces = ->
  return {GenericProfileDataWorkerTypeInterface}
GenericProfileDataWorkerType._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  return
GenericProfileDataWorkerType._jinit = (self, name) ->
  GenericProfileDataWorkerType._init_fields(self)
  self\setName(name)
  GenericProfileDataWorkerType.hashMap\put(self\getName(), self)
  return self
GenericProfileDataWorkerType.new = (...) ->
  self = setmetatable({}, GenericProfileDataWorkerType)
  GenericProfileDataWorkerType._jinit(self, ...)
  return self
GenericProfileDataWorkerType.getName = =>
  return self.name_f
GenericProfileDataWorkerType.setName = (name) =>
  self.name_f = name
  return
GenericProfileDataWorkerType.toXmlNode = (document) =>
  node = ModDomHelper.createTextNode(document, GenericProfileDataWorkerData.NAME, self.name_f)
  return node
GenericProfileDataWorkerType.toString = =>
  return require('allbinary_java').to_string('GenericProfileDataWorkerType: ') .. require('allbinary_java').to_string(self\getName())
GenericProfileDataWorkerType.__tostring = (self) ->
  return self\toString()
GenericProfileDataWorkerType.getInstance = (node) ->
  name = DomNodeHelper.getTextNodeValue(node)
  return GenericProfileDataWorkerType.hashMap\get(name)
GenericProfileDataWorkerType.hashMap = StdUtil.getInstance()\createHashMap()
GenericProfileDataWorkerType.SAVED_CAPTURE = SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE
GenericProfileDataWorkerType.SCREEN_CAPTURE = GenericProfileDataWorkerType.new(require('allbinary_java').to_string('Screen ') .. require('allbinary_java').to_string(InputImageType.CAPTURE\getName()))
GenericProfileDataWorkerType.COMPARISON = GenericProfileDataWorkerType.new(InputImageType.COMPARISON\getName())
GenericProfileDataWorkerType.MOTION = GenericProfileDataWorkerType.new(InputImageType.MOTION\getName())
return GenericProfileDataWorkerType

