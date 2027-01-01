-- Adapted from Atlas BSS Plus (AGPL-3.0-only).
const allowed_hosts = {
	["discord.com"] = true,
	["discordapp.com"] = true,
	["canary.discord.com"] = true,
	["ptb.discord.com"] = true,
}

const function ValidateUrl(url: any): boolean
	if type(url) ~= "string" then
		return false
	end

	const host, path = string.match(url, "^https://([^/]+)(/.*)$")
	if not host or not allowed_hosts[host] then
		return false
	end

	return string.match(path, "^/api/webhooks/%d+/[%w_-]+$") ~= nil
		or string.match(path, "^/api/v%d+/webhooks/%d+/[%w_-]+$") ~= nil
end

const function Send(request_fn: any, url: any, body: string, content_type: string?): (boolean, string?)
	if not ValidateUrl(url) then
		return false, "Enter a valid Discord webhook URL."
	end

	if type(request_fn) ~= "function" then
		return false, "HTTP requests are unavailable."
	end

	const ok, response = pcall(request_fn, {
		Url = url,
		Method = "POST",
		Headers = { ["Content-Type"] = content_type or "application/json" },
		Body = body,
	})

	if not ok or type(response) ~= "table" then
		return false, "Webhook request failed."
	end

	const raw_status = response.StatusCode
	local status: number?
	if type(raw_status) == "number" or type(raw_status) == "string" then
		status = tonumber(raw_status)
	end
	if not status or status ~= math.floor(status) or status < 100 or status > 599 then
		return false, "Webhook returned an invalid response."
	end

	if status >= 200 and status < 300 then
		return true, nil
	end

	return false, string.format("Discord returned HTTP %d.", status)
end

return {
	ValidateUrl = ValidateUrl,
	Send = Send,
}
