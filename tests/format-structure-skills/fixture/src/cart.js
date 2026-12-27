import {peso} from "./utils/money.js"
  export function cartTotal(items){
      let total=0;
   for(const item of items){ total+=item.price*(item.count||1) }
  return peso( total );
}

export function cartLines ( items ) {
    return items.map(function(item){return item.name+" x"+(item.count||1)}).join("\n");
}
