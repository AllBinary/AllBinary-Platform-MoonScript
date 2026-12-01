-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement
GameAdStateFactory = {}
package.loaded['org.allbinary.business.advertisement.GameAdStateFactory'] = GameAdStateFactory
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
GameAdState = java_lazy('org.allbinary.game.GameAdState')
SoftwareInformation = java_lazy('org.allbinary.logic.system.SoftwareInformation')
GameAdStateFactoryInterface = require('org.allbinary.business.advertisement.GameAdStateFactoryInterface')
AppNameLicensingAdConfiguration = java_lazy('org.allbinary.business.advertisement.AppNameLicensingAdConfiguration')
GameAdStateBase = java_lazy('org.allbinary.business.advertisement.GameAdStateBase')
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
GameAdStateFactory.__index = GameAdStateFactory
GameAdStateFactory.className = 'GameAdStateFactory'
GameAdStateFactory.javaClassName = 'org.allbinary.business.advertisement.GameAdStateFactory'
GameAdStateFactory.java_implements = ' GameAdStateFactoryInterface '
GameAdStateFactory.java_interfaces = ->
  return {GameAdStateFactoryInterface}
GameAdStateFactory._init_fields = =>
  self.gameAdStateArray = {GameAdState.new(AppNameLicensingAdConfiguration.new())}
  self.gameAdState = self.gameAdStateArray[1]
  return
GameAdStateFactory._jinit = (self) ->
  GameAdStateFactory._init_fields(self)
  return self
GameAdStateFactory.new = ->
  return GameAdStateFactory._jinit(setmetatable({}, GameAdStateFactory))
GameAdStateFactory.getInstance = ->
  return GameAdStateFactory.instance_f
GameAdStateFactory.getCurrentInstance = =>
  return self.gameAdState
GameAdStateFactory.getInstanceForApp = (softwareInformation) =>
  self.gameAdState = self.gameAdStateArray[1]
  return self.gameAdStateArray[1]
GameAdStateFactory.isEnabled = =>
  return false
GameAdStateFactory.instance_f = GameAdStateFactory.new()
return GameAdStateFactory

