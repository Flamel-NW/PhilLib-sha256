// This list is frozen at the last preview with small worlds. A name outside
// the list, a changed old signature or an unrelated type cannot use the exception.
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
export const oldWorlds = JSON.parse(readFileSync('catalog/worlds-0.json','utf8'));
const clean = s => s.replace(/\s+/g, ' ').trim();

export function liftWorlds(name,signature) {
  const entry=oldWorlds.public[name];
  if (!entry) return signature;
  const two=entry[0]==='PhilLib.Logic.Quantified';
  if(!signature.startsWith(name+' ')||!/^[^ ]+ [({]W(?: D)? : Type[})]/.test(signature))return signature;
  const args=signature.slice(name.length);
  if(two){
    if(name==='PhilLib.Quantified.Domain')
      return name+'.{u, v}'+args.replace('(W D : Type) : Type','(W : Type u) (D : Type v) : Type (max u v)');
    return name+'.{u, v}'+args.replace('{W D : Type}', '{W : Type u} {D : Type v}');
  }
  return name+'.{u}'+args.replace('W : Type','W : Type u').replace(/ : Type$/, ' : Type u');
}

// Match all other data strictly. The old element must agree with the frozen
// contract exactly. Lean separately checks each former type as a client.
export function currentSignature(name,mod,kind,signature) {
  const prior=oldWorlds.public[name];
  if (!prior) return signature;
  assert.deepEqual([mod,kind,clean(signature)],prior,'Conflicting prior world signature '+name);
  return liftWorlds(name,clean(signature));
}
