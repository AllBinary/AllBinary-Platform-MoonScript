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
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
GenericProfileActionScript = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript'] = GenericProfileActionScript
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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DefaultMutableTreeNode = java_lazy('javax.swing.tree.DefaultMutableTreeNode')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ProfileActionScriptNodeInterface = java_lazy('org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface')
ProfileActionScriptConditionFactory = java_lazy('org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory')
ProfileActionScriptConditionInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface')
GenericProfileActionData = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData')
GenericProfileActionJPanel = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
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
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
GenericProfileActionScript.__index = GenericProfileActionScript
GenericProfileActionScript.className = 'GenericProfileActionScript'
GenericProfileActionScript.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript'
setmetatable(GenericProfileActionScript, {__index: DefaultMutableTreeNode})
GenericProfileActionScript.java_implements = ' ProfileActionScriptNodeInterface '
GenericProfileActionScript.java_interfaces = ->
  return {ProfileActionScriptNodeInterface}
GenericProfileActionScript._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pGenericProfileActionScript = CommonStrings.getInstance()
  if self.genericProfileActionJPanel_pGenericProfileActionScript == nil
    self.genericProfileActionJPanel_pGenericProfileActionScript = nil
  if self.profileActionConditionInterfaceVector_pGenericProfileActionScript == nil
    self.profileActionConditionInterfaceVector_pGenericProfileActionScript = nil
  return
GenericProfileActionScript._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return GenericProfileActionScript._new2(self, ...)
  elseif count == 1
    return GenericProfileActionScript._new1(self, ...)
  error('No constructor of GenericProfileActionScript takes ' .. count .. ' arguments')
  return
GenericProfileActionScript.new = (...) ->
  self = setmetatable({}, GenericProfileActionScript)
  GenericProfileActionScript._jinit(self, ...)
  return self
GenericProfileActionScript._new2 = (self, genericProfileActionJPanel, node) ->
  java_super_init(DefaultMutableTreeNode, self, GenericProfileActionScript.NAME)
  GenericProfileActionScript._init_fields(self)
  self.genericProfileActionJPanel_pGenericProfileActionScript = genericProfileActionJPanel
  self\setProfileActionConditionInterfaceVector(BasicArrayListD.new())
  actionScriptNode = DomSearchHelper.getNode(GenericProfileActionData.SCRIPT, node\getChildNodes())
  if not rawequal(actionScriptNode, nil)
    nodeList = actionScriptNode\getChildNodes()
    do
      index = 0
      while index < nodeList\getLength()
        actionConditionNode = nodeList\item(index)
        if rawequal(actionConditionNode\getNodeType(), Node.ELEMENT_NODE)
          self\addCondition(ProfileActionScriptConditionFactory.getInstance(actionConditionNode))
        index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  else
    error(require('java.lang.Exception').new('Profile Action Script Node Null'), 0)
  return self
GenericProfileActionScript._new1 = (self, genericProfileActionJPanel) ->
  java_super_init(DefaultMutableTreeNode, self)
  GenericProfileActionScript._init_fields(self)
  self.genericProfileActionJPanel_pGenericProfileActionScript = genericProfileActionJPanel
  self\setProfileActionConditionInterfaceVector(BasicArrayListD.new())
  return self
GenericProfileActionScript.addCondition = (profileActionScriptNodeInterface) =>
  self.logUtil\putF(self.commonStrings_pGenericProfileActionScript.START, self, 'addCondition')
  self\getProfileActionConditionInterfaceVector()\add(profileActionScriptNodeInterface)
  self\add(profileActionScriptNodeInterface)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ProfileActionScriptNodeInterface'))
  java_overload(GenericProfileActionScript, 'addCondition', 1, jm_fn_4, 'ClassOrInterfaceType:ProfileActionScriptNodeInterface')
GenericProfileActionScript.removeCondition = (profileActionScriptNodeInterface) =>
  self.logUtil\putF(self.commonStrings_pGenericProfileActionScript.START, self, 'removeCondition')
  self\getProfileActionConditionInterfaceVector()\remove(profileActionScriptNodeInterface)
  self\remove(profileActionScriptNodeInterface)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ProfileActionScriptNodeInterface'))
  java_overload(GenericProfileActionScript, 'removeCondition', 1, jm_fn_5, 'ClassOrInterfaceType:ProfileActionScriptNodeInterface')
GenericProfileActionScript.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  self.logUtil\putF('HashMap: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(hashMap)), self, 'toHashMap()')
  return hashMap
java_overload(GenericProfileActionScript, 'toHashMap', 0, nil, '')
GenericProfileActionScript.getProfileActionConditionInterfaceVector = =>
  return self.profileActionConditionInterfaceVector_pGenericProfileActionScript
java_overload(GenericProfileActionScript, 'getProfileActionConditionInterfaceVector', 0, nil, '')
GenericProfileActionScript.setProfileActionConditionInterfaceVector = (profileActionConditionInterfaceVector) =>
  self.profileActionConditionInterfaceVector_pGenericProfileActionScript = profileActionConditionInterfaceVector
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(GenericProfileActionScript, 'setProfileActionConditionInterfaceVector', 1, jm_fn_6, 'ClassOrInterfaceType:BasicArrayList')
GenericProfileActionScript.toXmlNode = (document) =>
  node = document\createElement(GenericProfileActionData.SCRIPT)
  vector = self\getProfileActionConditionInterfaceVector()
  size = vector\size()
  for index = 0, size - 1
    profileActionConditionInterface = vector\get(index)
    node\appendChild(profileActionConditionInterface\toXmlNode(document))
  return node
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(GenericProfileActionScript, 'toXmlNode', 1, jm_fn_7, 'ClassOrInterfaceType:Document')
GenericProfileActionScript.NAME = 'Root'
return GenericProfileActionScript

