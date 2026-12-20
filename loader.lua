M={run=function()
	for _,n in ipairs({"core","import_system","engine","scripts","Player","Aim","ESP","Combat","Movement","Positioning","Inventory","World"})do
		local src=game:HttpGet("https://raw.githubusercontent.com/FISHYSHUN/NewRepository/main/"..n..".lua")
		if src then
			local fn,_=loadstring(src,"="..n)
			if fn then fn(M) end
		end
	end
end}
return M