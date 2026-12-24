using System.Net;
using Microsoft.Data.SqlClient;

var app = WebApplication.CreateBuilder(args).Build();

// Lue dans la variable d'environnement ConnectionStrings__Boutique
var connexion = app.Configuration.GetConnectionString("Boutique");
var version = app.Configuration["VERSION"] ?? "locale";

app.MapGet("/sante", () => "ok");

app.MapGet("/", async () =>
{
    string source;
    List<(string Nom, int Prix)> produits;
    if (string.IsNullOrEmpty(connexion))
    {
        source = "liste en mémoire";
        produits = [("Clavier", 90), ("Souris", 40)];
    }
    else
    {
        source = "Azure SQL";
        produits = await LireProduits(connexion);
    }

    var lignes = string.Concat(produits.Select(p => $"<li>{WebUtility.HtmlEncode(p.Nom)} : {p.Prix} DT</li>"));
    return Results.Content($"""
        <!doctype html><html lang="fr"><meta charset="utf-8"><title>Boutique</title>
        <h1>Boutique</h1><ul>{lignes}</ul>
        <p>Version : {WebUtility.HtmlEncode(version)}<br>Données : {source}<br>Machine : {Environment.MachineName}</p></html>
        """, "text/html; charset=utf-8");
});

app.Run();

// Crée la table au premier appel, puis lit les produits
static async Task<List<(string, int)>> LireProduits(string connexion)
{
    await using var sql = new SqlConnection(connexion);
    await sql.OpenAsync();
    await using var cmd = sql.CreateCommand();
    cmd.CommandText = """
        IF OBJECT_ID('produits') IS NULL
        BEGIN
            CREATE TABLE produits (nom NVARCHAR(50), prix INT);
            INSERT INTO produits VALUES (N'Clavier', 90), (N'Souris', 40), (N'Écran', 450);
        END;
        SELECT nom, prix FROM produits ORDER BY nom;
        """;
    await using var lecture = await cmd.ExecuteReaderAsync();
    var produits = new List<(string, int)>();
    while (await lecture.ReadAsync()) produits.Add((lecture.GetString(0), lecture.GetInt32(1)));
    return produits;
}
