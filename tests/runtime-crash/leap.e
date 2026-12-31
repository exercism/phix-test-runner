global function leap(integer year) 
    if year=2100 then
        crash(`please implement "leap" for \centuries`)
    end if
    return rmdr(year,4)=0
end function
