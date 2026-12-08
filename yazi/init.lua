function Linemode:size_and_mtime()
	local time = math.floor(self._file.cha.mtime or 0)
	local s_time

	if os.date("%Y", time) == os.date("%Y") then
		s_time = os.date("%b %d %H:%M", time)
	else
		s_time = os.date("%b %d  %Y", time)
	end

	local perm = self._file.cha:perm()

	local size = self._file:size()
	return string.format("%s %s %s", size and ya.readable_size(size) or "-", perm, s_time)
end
