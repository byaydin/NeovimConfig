--- Simple in-memory key-value storage.
--- Provides functions to store, retrieve, remove, and clear values.
--- Values are stored locally within the module and persist for the lifetime
--- of the current Neovim session.

local M = {}

local storage = {}

--- Store a value.
--- @param key string Storage key.
--- @param value any Value to store.
--- @return nil
function M.set(key, value)
	storage[key] = value
end

--- Retrieve a stored value.
--- @param key string Storage key.
--- @return any value Stored value, or nil if the key does not exist.
function M.get(key)
	return storage[key]
end

--- Remove a stored value.
--- @param key string Storage key.
--- @return nil
function M.remove(key)
	storage[key] = nil
end

--- Clear all stored values.
--- @return nil
function M.clear()
	storage = {}
end

return M
