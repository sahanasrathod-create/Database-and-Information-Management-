import { DatabaseSync } from 'node:sqlite';
import { createServer } from 'node:http';
import { readFileSync, existsSync } from 'node:fs';

const file = name => new URL(name, import.meta.url);
const database = file('music.sqlite');
if (process.argv.includes('--init')) {
  if (existsSync(database)) throw Error('music.sqlite already exists. Initialization requires a new file.');
  const writer = new DatabaseSync(database);
  writer.exec(readFileSync(file('database.sql'), 'utf8'));
  writer.close();
  console.log('Created music.sqlite');
  process.exit(0);
}
const db = new DatabaseSync(database, { readOnly: true });
db.exec('PRAGMA foreign_keys = ON');
const queries = {
  songs: db.prepare(`
    SELECT s.Title AS Title, coalesce(a.Artist_Name,'Artist #' || a.Artist_ID) AS Artist,
      coalesce(al.AlbumTitle,'Standalone single') AS Album, s.ReleaseDate AS "Release date",
      group_concat(coalesce(p.Producer_Name,'Producer #' || p.ProducerID) ||
        ' (' || coalesce(sp.Role,'role unspecified') || ')', char(10)
        ORDER BY p.Producer_Name, p.ProducerID) AS Producers
    FROM Song s JOIN Music_Artist a ON a.Artist_ID=s.Artist_ID
    LEFT JOIN Album al ON al.Album_ID=s.Album_ID
    LEFT JOIN Song_Producer sp ON sp.SongID=s.Song_ID
    LEFT JOIN Producer p ON p.ProducerID=sp.ProducerID
    WHERE instr(lower(s.Title),lower(?))>0 AND (?='' OR s.Artist_ID=?)
    GROUP BY s.Song_ID ORDER BY s.Title,s.Song_ID`),
  artists: db.prepare('SELECT Artist_ID AS ID, Artist_Name AS Artist, Genre FROM Music_Artist ORDER BY Artist, ID'),
  albums: db.prepare(`SELECT al.AlbumTitle AS Album, a.Artist_Name AS Artist, al.ReleaseDate AS "Release date"
    FROM Album al JOIN Music_Artist a ON a.Artist_ID=al.Artist_ID ORDER BY Album, al.Album_ID`),
  producers: db.prepare('SELECT ProducerID AS ID, Producer_Name AS Producer, Specialty FROM Producer ORDER BY Producer, ID')
};
const assets = new Map([['/', ['index.html','text/html']], ['/app.js',['app.js','text/javascript']], ['/style.css',['style.css','text/css']]]);
createServer((req,res) => {
  try {
    if (req.method !== 'GET') { res.writeHead(405,{Allow:'GET'}).end(); return; }
    const {pathname,searchParams} = new URL(req.url,'http://localhost');
    const asset = assets.get(pathname);
    if (asset) {
      const body = readFileSync(file(asset[0]));
      res.writeHead(200,{'Content-Type':asset[1]+'; charset=utf-8'}).end(body);
      return;
    }
    const view = pathname.slice(5);
    if (!pathname.startsWith('/api/') || !Object.hasOwn(queries,view)) { res.writeHead(404).end(); return; }
    const artist = searchParams.get('artist') || '';
    const rows = view === 'songs' ? queries.songs.all(searchParams.get('title') || '',artist,artist) : queries[view].all();
    res.writeHead(200,{'Content-Type':'application/json'}).end(JSON.stringify(rows));
  } catch (error) {
    console.error(error);
    res.writeHead(500).end('Unable to load records');
  }
}).listen(3000,'127.0.0.1',()=>console.log('Open http://127.0.0.1:3000'));
