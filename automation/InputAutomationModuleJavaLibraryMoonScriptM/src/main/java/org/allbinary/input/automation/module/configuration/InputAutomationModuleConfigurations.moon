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
-- package org.allbinary.input.automation.module.configuration
InputAutomationModuleConfigurations = {}
package.loaded['org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations'] = InputAutomationModuleConfigurations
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
File = java_lazy('java.io.File')
FileInputStream = java_lazy('java.io.FileInputStream')
HashMap = java_lazy('java.util.HashMap')
List = java_lazy('java.util.List')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
InputAutomationModuleData = java_lazy('org.allbinary.input.automation.module.InputAutomationModuleData')
NewInputAutomationModulesData = java_lazy('org.allbinary.input.automation.module.NewInputAutomationModulesData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
InputAutomationModuleConfiguration = java_lazy('org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
InputAutomationModuleConfigurations.__index = InputAutomationModuleConfigurations
InputAutomationModuleConfigurations.className = 'InputAutomationModuleConfigurations'
InputAutomationModuleConfigurations.javaClassName = 'org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations'
InputAutomationModuleConfigurations._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.hashMap_pInputAutomationModuleConfigurations == nil
    self.hashMap_pInputAutomationModuleConfigurations = nil
  return
InputAutomationModuleConfigurations._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return InputAutomationModuleConfigurations._new2(self, ...)
  elseif count == 1
    return InputAutomationModuleConfigurations._new1(self, ...)
  elseif count == 0
    return InputAutomationModuleConfigurations._new0(self, ...)
  error('No constructor of InputAutomationModuleConfigurations takes ' .. count .. ' arguments')
  return
InputAutomationModuleConfigurations.new = (...) ->
  self = setmetatable({}, InputAutomationModuleConfigurations)
  InputAutomationModuleConfigurations._jinit(self, ...)
  return self
InputAutomationModuleConfigurations._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface')) and (java_a2 == nil or java_is(java_a2, 'File'))
    return InputAutomationModuleConfigurations._new2_1(self, ...)
  return InputAutomationModuleConfigurations._new2_2(self, ...)
InputAutomationModuleConfigurations._new2_1 = (self, abeClientInformation, file) ->
  InputAutomationModuleConfigurations._init_fields(self)
  self\setHashMap(HashMap.new())
  bytes = java_typed_array('B', java_new_array(0, 100000))
  idFile = FileInputStream.new(file)
  length = idFile\read(bytes)
  jm_fn_3 = (value) ->
    parts = {}
    for index = 1, value.n or (#value)
      parts[index] = string.char(value[index] & 0xFF)
    return table.concat(parts)
  data = (jm_fn_3)(bytes)
  endIndex = data\lastIndexOf('>')
  document = DomDocumentHelper.create(string.sub(data, (0) + 1, (((endIndex + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  nodeList = document\getElementsByTagName(NewInputAutomationModulesData.NAME)
  if nodeList\getLength() > 0
    nameNodeList = document\getElementsByTagName(InputAutomationModuleData.NAME)
    self.logUtil\putF('Number Of Module(s) Specified: ' .. require('allbinary_java').to_string(nameNodeList\getLength()), self, 'Contructor')
    do
      index = 0
      while index < nameNodeList\getLength()
        node = nameNodeList\item(index)
        self\add(InputAutomationModuleConfiguration.new(abeClientInformation, node))
        index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return self
InputAutomationModuleConfigurations._new2_2 = (self, abeClientInformation, document) ->
  InputAutomationModuleConfigurations._init_fields(self)
  self\setHashMap(HashMap.new())
  nameNodeList = document\getElementsByTagName(InputAutomationModuleData.NAME)
  self.logUtil\putF('Number Of Module(s) Specified: ' .. require('allbinary_java').to_string(nameNodeList\getLength()), self, 'Contructor')
  do
    index = 0
    while index < nameNodeList\getLength()
      node = nameNodeList\item(index)
      self\add(InputAutomationModuleConfiguration.new(abeClientInformation, node))
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return self
InputAutomationModuleConfigurations._new1 = (self, inputAutomationModuleConfigurationList) ->
  InputAutomationModuleConfigurations._init_fields(self)
  self\setHashMap(HashMap.new())
  size = inputAutomationModuleConfigurationList\size()
  inputAutomationModuleConfiguration = nil
  for index = 0, size - 1
    inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList\get(index)
    self\add(inputAutomationModuleConfiguration)
  return self
InputAutomationModuleConfigurations._new0 = (self) ->
  InputAutomationModuleConfigurations._init_fields(self)
  self\setHashMap(HashMap.new())
  return self
InputAutomationModuleConfigurations.add = (inputAutomationModuleConfiguration) =>
  self\getHashMap()\put(inputAutomationModuleConfiguration\getClassName(), inputAutomationModuleConfiguration)
  return
InputAutomationModuleConfigurations.remove = (inputAutomationModuleConfiguration) =>
  self\getHashMap()\remove(inputAutomationModuleConfiguration\getClassName())
  return
InputAutomationModuleConfigurations.getHashMap = =>
  return self.hashMap_pInputAutomationModuleConfigurations
InputAutomationModuleConfigurations.setHashMap = (hashMap) =>
  self.hashMap_pInputAutomationModuleConfigurations = hashMap
  return
return InputAutomationModuleConfigurations

