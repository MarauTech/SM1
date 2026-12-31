const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict');
process.chdir(path.join(__dirname,'..'));
const runtime=require('../docs/runtime.js');
assert.equal(runtime(3000,50,80),48);
assert.equal(runtime(500,250,20),0.4);
assert.equal(runtime(10000,1,100),10000);
for(const p of ['hardware/MarauTech-SM1-B.eprj2','hardware/SM1-RevB-Gerber.zip','hardware/MarauTech-SM1-B.zip','hardware/BOM.csv','firmware/sm1.yaml','INSTRUKCJA.md','TESTS.md']){
 const dest='docs/'+path.basename(p);
 if(!process.argv.includes('--check'))fs.copyFileSync(p,dest);
 assert(fs.readFileSync(p).equals(fs.readFileSync(dest)),p);
}
for(const p of ['index.html','guide.html']){
 const html=fs.readFileSync('docs/'+p,'utf8');
 for(const [,link] of html.matchAll(/(?:href|src)="([^"]+)"/g)){
  if(link.startsWith('https://'))continue;
  const [file,id]=link.split('#');const target='docs/'+(file||p);
  assert(fs.statSync(target).size>0,target);
  if(id)assert(fs.readFileSync(target,'utf8').includes('id="'+id+'"'),link);
 }
}
console.log('SM1 links, downloads and runtime tests passed');
