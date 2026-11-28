# Sales Performance Summary

**Period:** January 2024 to November 2025 (delivered orders only; November 2025 is incomplete, data ends on the 28th)
**Definitions:** Revenue = quantity × unit price × (1 − discount %). Profit = revenue − (quantity × unit cost).

## Key findings

1. **Category:** Electronics generates the highest revenue and profit, driven by high-priced items such as laptops and smartphones. Accessories has the best profit margin, so the two categories lead on different measures.
2. **Top products:** Laptop Pro 15, Laptop Air 13, Smartphone X, Sofa Set and Standing Desk are the five biggest revenue products. Four of the five are Electronics or Furniture.
3. **Seasonality:** Revenue peaked in October and November 2024, consistent with a festive-season effect. 2025 peaks fell in January and July. Early 2024 months are sparse because of how the dataset was generated, so they should not be read as a real ramp-up.
4. **Region:** West and North lead with similar revenue shares and similar revenue per customer. East has the fewest customers and orders but still contributes about 11% of revenue, in line with its size (one city against three each for West and North).
5. **Segment:** Consumer is the largest segment and contributes over half of revenue, mostly reflecting its headcount. Small Business has the highest revenue per customer.
6. **Returns:** Return rates by order count are close to the overall rate in every category, so returns are not a category-specific problem. Electronics looks higher when measured by revenue only because each returned item is worth more.
7. **Customer concentration:** The top 10 customers (5% of the customer base) contribute about 15% of revenue, roughly 1.5% each. Consumer and Small Business customers appear equally in this group. Revenue is reasonably diversified, with no single-customer dependency.
8. **Discounts:** As discounts deepen from 0% to 20%, average quantity per item stays almost flat (1.72 to 1.78), while margin falls at every step: 33.85%, 29.13%, 26.46%, 23.11%, 15.61%. Profit per item falls from about ₹2,285 to ₹1,096. Deeper discounts give away margin without driving extra volume.
9. **Customer health (RFM):** 67 customers (33.5%) are "At Risk" yet hold 44.2% of revenue, with an average of 81 days since their last order. Five of the top 10 spenders are in this group.

## Recommendations

1. **Cap discounts.** Since discounts do not lift quantity, require approval above 15% (margin drops sharply between 15% and 20%). Test whether a lower cap of about 10% costs any volume.
2. **Run a personal retention push on At Risk customers,** starting with the five top-10 spenders. Use account manager calls, priority shipping or early access to new products, not discounts, since discounts have not shown any volume benefit.
3. **Bundle accessories with electronics.** Accessories carry the highest margin, so attaching them to big-ticket sales could lift profit without needing more large orders.
4. **Treat East as proportionate, not underperforming.** Expansion there would depend on adding customers, which this data cannot evaluate.

## Caveats

- The dataset is synthetic. Patterns such as the flat quantity across discount levels reflect how the data was generated, so the value of this project is the method, which transfers to real data.
- November 2025 is a partial month, so compare it with care.
- Small Business is the smallest segment, so its revenue per customer is sensitive to a few large buyers.
- The discount comparison can be distorted by product mix; validate the cap within each category before making it policy.
- Returned and cancelled orders were excluded from revenue figures; the return analysis used all orders.
- RFM groups are relative (quartile based), so "At Risk" means weaker recency than peers, not a confirmed lost customer.
