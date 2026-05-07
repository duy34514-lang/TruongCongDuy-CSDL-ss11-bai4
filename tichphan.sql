delimiter //
create procedure getpatientdebt (
	in id varchar(5) ,
    in phone varchar(10),
    out debt decimal(10,2)
)
begin
	if id is null and phone is null then
		set debt = 0; 
		select 'không hợp lệ' ;
	else 
		select patien_debt into debt from patiens
        where patien_id = id or patien_phone = phone;
        select 'lấy thành công';
	end if ;

end
// delimiter ;