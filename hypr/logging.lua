
local M = {
	log_level = 0,
	log_levels = {
		error = 0,
		warn = 1,
		info = 2,
		debug = 3,
	},
}

function M.serialize_table(t)
	if type(t) ~= "table" then return tostring(t) end

	local res = {}
	for k, v in pairs(t) do
		local key = type(k) == "string" and string.format("[%q]", k) or tostring(k)
		local val = type(v) == "table" and M.serialize_table(v) or tostring(v)
		table.insert(res, string.format("%s=%s", key, val))
	end
	return "{" .. table.concat(res, ",") .. "}"
end

function M.setLogLevel(level)
	M.log_level = tonumber(level)
end

function M.error(msg, opts)
	if M.log_level > M.log_levels.error then
		return
	end

	opts.tag = opts.tag or "[overview]"
	opts.timeout = opts.timeout or 10000

	hl.notification.create({
		text = opts.tag .. " " .. msg,
		timeout = opts.timeout,
		color = "#a23737",
	})
end

function M.warn(msg, opts)
	if M.log_level > M.log_levels.error then
		return
	end

	opts.tag = opts.tag or "[overview]"
	opts.timeout = opts.timeout or 10000

	hl.notification.create({
		text = opts.tag .. " " .. msg,
		timeout = opts.timeout,
		color = "#f09000",
	})
end

function M.dbg(msg, opts)
	if M.log_level > M.log_levels.debug then
		return
	end

	opts.tag = opts.tag or "[overview]"
	opts.timeout = opts.timeout or 10000

	hl.notification.create({
		text = opts.tag .. " " .. msg,
		timeout = opts.timeout,
		color = "#777777",
	})
end

return M

