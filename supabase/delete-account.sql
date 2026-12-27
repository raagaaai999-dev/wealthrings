-- Run once in Supabase after setup.sql.
-- Lets a signed-in person delete their own login. It takes no input, so it can't be pointed at anyone else.
-- Their row in wealth_data is removed with it, through "on delete cascade".

create function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if (select auth.uid()) is null then
    raise exception 'Not signed in';
  end if;
  delete from auth.users where id = (select auth.uid());
end;
$$;

revoke all on function public.delete_my_account() from public, anon, authenticated;
grant execute on function public.delete_my_account() to authenticated;
