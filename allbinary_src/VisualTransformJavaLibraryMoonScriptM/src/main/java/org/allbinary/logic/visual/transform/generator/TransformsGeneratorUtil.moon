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
-- package org.allbinary.logic.visual.transform.generator
TransformsGeneratorUtil = {}
package.loaded['org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil'] = TransformsGeneratorUtil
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
TransformInfoDomNode = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoDomNode')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfoObjectConfigInterface = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformGeneratorUtil = java_lazy('org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil')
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
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
TransformsGeneratorUtil.__index = TransformsGeneratorUtil
TransformsGeneratorUtil.className = 'TransformsGeneratorUtil'
TransformsGeneratorUtil.javaClassName = 'org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil'
TransformsGeneratorUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
TransformsGeneratorUtil.getInstance = ->
  return TransformsGeneratorUtil.instance_f
TransformsGeneratorUtil._jinit = (self) ->
  TransformsGeneratorUtil._init_fields(self)
  return self
TransformsGeneratorUtil.new = (...) ->
  self = setmetatable({}, TransformsGeneratorUtil)
  TransformsGeneratorUtil._jinit(self, ...)
  return self
TransformsGeneratorUtil.generateComponentsFromObjectConfig_j3 = (abeClientInformation, transformInfoInterface, group) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Started Group: ') .. require('allbinary_java').to_string(group), self, 'generateComponentsFromObjectConfig(2)')
  transformInfoObjectConfigInterface = transformInfoInterface\getObjectConfigInterface()
  result = self\generateComponentsFromObjectConfig(abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('End Group: ') .. require('allbinary_java').to_string(group), self, 'generateComponentsFromObjectConfig(2)')
  return result
TransformsGeneratorUtil.generateComponentsFromObjectConfig_j4 = (abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Started Group: ') .. require('allbinary_java').to_string(group), self, 'generateComponentsFromObjectConfig()')
  transformInfoObjectConfigComponentVector = transformInfoObjectConfigInterface\getTransformsGroup(group)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Processing ')
    stringBuffer\appendint(transformInfoObjectConfigComponentVector\size())
    stringBuffer\append(' Components Group: ')
    stringBuffer\append(group)
    self.logUtil\putF(tostring(stringBuffer), self, 'generateComponentsFromObjectConfig()')
  if transformInfoObjectConfigComponentVector\size() < 1
    error(require('java.lang.Exception').new('No Pages Generated For Template.'), 0)
  size = transformInfoObjectConfigComponentVector\size()
  for index = 0, size - 1
    transformInfoObjectConfigComponent = transformInfoObjectConfigComponentVector\get(index)
    TransformGeneratorUtil.getInstance()\generate(abeClientInformation, transformInfoObjectConfigComponent, transformInfoInterface)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Done Group: ') .. require('allbinary_java').to_string(group), self, 'generateComponentsFromObjectConfig()')
  stringBuffer = StringMaker.new()
  stringBuffer\append('<!-- Generated all template views successfully for View: ')
  stringBuffer\append(transformInfoInterface\getName())
  stringBuffer\append('-->')
  return tostring(stringBuffer)
TransformsGeneratorUtil.generateComponentsFromObjectConfig = (...) =>
  count = select('#', ...)
  if count == 3
    return self\generateComponentsFromObjectConfig_j3(...)
  if count == 4
    return self\generateComponentsFromObjectConfig_j4(...)
  error('No method generateComponentsFromObjectConfig takes ' .. count .. ' arguments')
  return
TransformsGeneratorUtil.generateComponentsFromObjectConfig__jdispatcher = TransformsGeneratorUtil.generateComponentsFromObjectConfig
TransformsGeneratorUtil.instance_f = TransformsGeneratorUtil.new()
return TransformsGeneratorUtil

