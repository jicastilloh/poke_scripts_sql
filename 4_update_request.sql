CREATE PROCEDURE pokequeue.update_poke_request(
    @id int
    , @status  NVARCHAR(255)
    , @url NVARCHAR(1000)
)
AS

SET NOCOUNT ON;

UPDATE pokequeue.requests
SET id_status = (SELECT id FROM pokequeue.status WHERE DESCRIPTION = @status)
    , url = @url
    , updated = GETDATE()
WHERE id = @id;

SELECT 1 AS completed;