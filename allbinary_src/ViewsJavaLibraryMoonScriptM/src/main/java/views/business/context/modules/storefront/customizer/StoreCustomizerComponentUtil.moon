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
-- package views.business.context.modules.storefront.customizer
StoreCustomizerComponentUtil = {}
package.loaded['views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil'] = StoreCustomizerComponentUtil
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
TransformGeneratorUtil = java_lazy('org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil')
TransformInfo = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfo')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
CustomizerUtil = java_lazy('views.business.context.modules.storefront.customizer.CustomizerUtil')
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
StoreCustomizerComponentUtil.__index = StoreCustomizerComponentUtil
StoreCustomizerComponentUtil.className = 'StoreCustomizerComponentUtil'
StoreCustomizerComponentUtil.javaClassName = 'views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil'
StoreCustomizerComponentUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
StoreCustomizerComponentUtil.getInstance = ->
  return StoreCustomizerComponentUtil.instance_f
StoreCustomizerComponentUtil._jinit = (self) ->
  StoreCustomizerComponentUtil._init_fields(self)
  return self
StoreCustomizerComponentUtil.new = (...) ->
  self = setmetatable({}, StoreCustomizerComponentUtil)
  StoreCustomizerComponentUtil._jinit(self, ...)
  return self
StoreCustomizerComponentUtil.generate_j2 = (abeClientInformation, transformInfoInterface) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Generating Modified Views For: ') .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, 'generateModifiedViews()')
  customizerUtil = CustomizerUtil.getInstance()
  allCustomizedViews = customizerUtil\getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface)
  size = allCustomizedViews\size()
  for index = 0, size - 1
    nextTransformInfoInterface = allCustomizedViews\get(index)
    allViewsToBeModified = customizerUtil\getTransformInfoObjectConfigComponentNodesToCustomize(transformInfoInterface, nextTransformInfoInterface)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('View or component that was modified by a Customizer: ') .. require('allbinary_java').to_string(nextTransformInfoInterface\getName()), self, 'generateModifiedViews()')
    self\generate(abeClientInformation, transformInfoInterface, allViewsToBeModified)
  return StringUtil.getInstance().EMPTY_STRING
StoreCustomizerComponentUtil.generate_j3 = (abeClientInformation, transformInfoInterface, allViewsToBeModifiedVector) =>
  customizerUtil = CustomizerUtil.getInstance()
  size = allViewsToBeModifiedVector\size()
  for index = 0, size - 1
    nextTransformInfoInterface = allViewsToBeModifiedVector\get(index)
    specifiedTransformInfoInterface = customizerUtil\getTransformInfoInterfaceToCustomize(transformInfoInterface, nextTransformInfoInterface)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('Retrieved: ') .. require('allbinary_java').to_string(specifiedTransformInfoInterface\getName()), self, 'generateModifiedViews()')
    TransformGeneratorUtil.getInstance()\generate(abeClientInformation, nextTransformInfoInterface, specifiedTransformInfoInterface)
  return
StoreCustomizerComponentUtil.generate = (...) =>
  count = select('#', ...)
  if count == 2
    return self\generate_j2(...)
  if count == 3
    return self\generate_j3(...)
  error('No method generate takes ' .. count .. ' arguments')
  return
StoreCustomizerComponentUtil.generate__jdispatcher = StoreCustomizerComponentUtil.generate
StoreCustomizerComponentUtil.instance_f = StoreCustomizerComponentUtil.new()
return StoreCustomizerComponentUtil

