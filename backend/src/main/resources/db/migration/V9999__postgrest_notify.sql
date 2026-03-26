-- db toparlandiktan sonra, PostgREST'in şema cache'ini yenilemek için
NOTIFY pgrst, 'reload schema';
