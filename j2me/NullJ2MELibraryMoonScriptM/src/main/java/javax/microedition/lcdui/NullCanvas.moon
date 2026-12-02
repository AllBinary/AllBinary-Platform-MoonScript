-- Generated Code Do Not Modify
-- package javax.microedition.lcdui
NullCanvas = {}
package.loaded['javax.microedition.lcdui.NullCanvas'] = NullCanvas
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
Stack = java_lazy('java.util.Stack')
Canvas = require('javax.microedition.lcdui.Canvas')
Command = java_lazy('javax.microedition.lcdui.Command')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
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
NullCanvas.__index = NullCanvas
NullCanvas.className = 'NullCanvas'
NullCanvas.javaClassName = 'javax.microedition.lcdui.NullCanvas'
setmetatable(NullCanvas, {__index: Canvas})
NullCanvas._jinit = (self) ->
  java_super_init(Canvas, self)
  return self
NullCanvas.new = (...) ->
  self = setmetatable({}, NullCanvas)
  NullCanvas._jinit(self, ...)
  return self
NullCanvas.setFullScreenMode = (mode) =>
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(NullCanvas, 'setFullScreenMode', 1, jm_fn_4)
NullCanvas.sizeChanged = (w, h) =>
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(NullCanvas, 'sizeChanged', 2, jm_fn_5)
NullCanvas.getCommandStack = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullCanvas, 'getCommandStack', 0)
NullCanvas.isCommand = (command) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Command'))
  java_overload(NullCanvas, 'isCommand', 1, jm_fn_6)
NullCanvas.addCommand = (command) =>
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Command'))
  java_overload(NullCanvas, 'addCommand', 1, jm_fn_7)
NullCanvas.removeCommand = (command) =>
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Command'))
  java_overload(NullCanvas, 'removeCommand', 1, jm_fn_8)
NullCanvas.removeAllCommands = =>
  return
java_overload(NullCanvas, 'removeAllCommands', 0)
NullCanvas.setCommandListener = (l) =>
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(NullCanvas, 'setCommandListener', 1, jm_fn_9)
NullCanvas.getCustomCommandListener = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullCanvas, 'getCustomCommandListener', 0)
NullCanvas.isPaused = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(NullCanvas, 'isPaused', 0)
NullCanvas.removePauseCommand = =>
  return
java_overload(NullCanvas, 'removePauseCommand', 0)
NullCanvas.pause = =>
  return
java_overload(NullCanvas, 'pause', 0)
NullCanvas.unPause = =>
  return
java_overload(NullCanvas, 'unPause', 0)
NullCanvas.process = =>
  return
java_overload(NullCanvas, 'process', 0)
NullCanvas.paint = (graphics) =>
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(NullCanvas, 'paint', 1, jm_fn_10)
NullCanvas.destroy = =>
  return
java_overload(NullCanvas, 'destroy', 0)
NullCanvas.setPaused = (isPaused) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(NullCanvas, 'setPaused', 1, jm_fn_11)
NullCanvas.pointerDragged = (x, y) =>
  return
do
  jm_fn_12 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(NullCanvas, 'pointerDragged', 2, jm_fn_12)
NullCanvas.pointerPressed = (x, y) =>
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(NullCanvas, 'pointerPressed', 2, jm_fn_13)
NullCanvas.pointerReleased = (x, y) =>
  return
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(NullCanvas, 'pointerReleased', 2, jm_fn_14)
NullCanvas.NULL_CANVAS = NullCanvas.new()
return NullCanvas

