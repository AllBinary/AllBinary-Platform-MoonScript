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
    self.logUtil\putF('Generating Modified Views For: ' .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, 'generateModifiedViews()')
  customizerUtil = CustomizerUtil.getInstance()
  allCustomizedViews = customizerUtil\getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface)
  size = allCustomizedViews\size()
  for index = 0, size - 1
    nextTransformInfoInterface = allCustomizedViews\get(index)
    allViewsToBeModified = customizerUtil\getTransformInfoObjectConfigComponentNodesToCustomize(transformInfoInterface, nextTransformInfoInterface)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('View or component that was modified by a Customizer: ' .. require('allbinary_java').to_string(nextTransformInfoInterface\getName()), self, 'generateModifiedViews()')
    self\generate(abeClientInformation, transformInfoInterface, allViewsToBeModified)
  return StringUtil.getInstance().EMPTY_STRING
StoreCustomizerComponentUtil.generate_j3 = (abeClientInformation, transformInfoInterface, allViewsToBeModifiedVector) =>
  customizerUtil = CustomizerUtil.getInstance()
  size = allViewsToBeModifiedVector\size()
  for index = 0, size - 1
    nextTransformInfoInterface = allViewsToBeModifiedVector\get(index)
    specifiedTransformInfoInterface = customizerUtil\getTransformInfoInterfaceToCustomize(transformInfoInterface, nextTransformInfoInterface)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('Retrieved: ' .. require('allbinary_java').to_string(specifiedTransformInfoInterface\getName()), self, 'generateModifiedViews()')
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

