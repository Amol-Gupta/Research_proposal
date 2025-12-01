---
marp: true
theme: custom-default
# footer: 'https://example.com'
paginate: true
---
<!-- _paginate : Hide -->
<!-- Add this anywhere in your Markdown file -->
<script type="module">
  import mermaid from 'https://cdn.jsdelivr.net/npm/mermaid@10/dist/mermaid.esm.min.mjs';
  mermaid.initialize({ startOnLoad: true });
</script>

# Limit Order Book Prediction for Profitable Trading

Amol Gupta





---

## Type of orders

- market
- limit
- Stop market
- Stop limit
<!-- 
Market order means get me the quantity at the prevailing best market price. Fills are faster there is impact cost. You end up walking the order book.
Limit order means that you decide the price. You may have to wait for the fill. Fills will happen at limit price or better ( better for buy is lower price, better for sell is higher price)
Stop order are accepted at trigger price worse than prevailing prices
-->

---
## Limit order book

- market maker
- bid and ask
- walking the book
<!-- 
Market makers place resting limit orders. Typically market orders are matched against limit order

best bid is the highest price at which someone is willing to buy. Your market sell order will match with best bid

Best ask is the minimum price at which someone is willing to sell. Your market buy order will match best ask.

best bid is less than best ask

If your orders are big you end up walking the book
-->

---


## Limit order book
![width:500px](./img/limit_order_book.png) 

<!-- _footer : "[source:Reddit](https://www.reddit.com/r/algotrading/comments/pll069/limit_order_book_or_ledger/)" -->


---