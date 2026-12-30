// Run from the current checkout. Verification reads the copy and never executes its scripts.
import {basename,dirname,resolve} from 'node:path';
import {verify} from './Snapshot.mjs';

if(process.argv.length!==3) {
  console.error('Usage: node scripts/CheckReceipt.mjs .lake/replication-<id>');
  process.exitCode=2;
} else {
  const path=resolve(process.argv[2]);
  try {
    const record=verify(process.cwd(),basename(path)==='receipt.json'?dirname(path):path);
    console.log('Verified %s snapshot with %d files, %d checks and %d views.',record.mode,record.files.length,record.checks.length,record.counts.views);
    console.log('Source SHA-256',record.sha256);
  } catch(error) {
    console.error('Invalid replication receipt:',error.message);
    process.exitCode=1;
  }
}
