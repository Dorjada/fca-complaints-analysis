# UK financial complaints: who gets the most, and who gets the most for their size?

I have an MSc in Data Science and I've worked in a complaints team, so for this project I wanted to put the two together. In a complaints job you see one case at a time. Here I look at the bigger picture, using summary figures from 226 UK financial firms. Together they reported 1.76 million complaints in the first half of 2026.

![Dashboard](dashboard/dashboard.png)

## What I wanted to find out

A list of the most complained-about firms is easy to make, but it isn't very fair. A bank with millions of customers will always get more complaints than a small one. So I asked three questions:

1. Who gets the most complaints?
2. Who gets the most for their size?
3. How often does the firm agree that the customer was right?

## What I found

**Most complaints are about banking and insurance.** Together they make up 89% of the total. Lloyds Bank received the most of any firm, with 118,762.

**The picture changes once you allow for size.** None of the 10 firms with the most complaints is in the top 10 for banking complaint rates. U.S. Bank Europe comes first there, with 20.4 complaints per 1,000 accounts.

**Being big isn't the whole story, though.** Of the eight banks with the most banking complaints, Lloyds also has the highest rate, at 3.16 per 1,000 accounts. Barclays Bank UK has the lowest, at 2.14.

**Pensions are worth a closer look.** They account for less than 5% of complaints, but they take five of the top 10 places for complaints upheld, which means the firm agreed with the customer. I only compared firms with at least 1,000 complaints about a product, so that very small numbers didn't distort the results.

## Where I'd look first

I'd start with British Gas Services. It received 46,797 insurance complaints and upheld 93.5% of those it closed. That's a lot of customers who seem to have had a good reason to complain.

I wouldn't assume that means poor service. A firm that admits its mistakes quickly will have a high figure too. I'd want to know what the complaints were about, and whether the same few problems keep coming up. If they do, fixing those would help more people than handling each case well.

## How I did it

I started with the FCA's Excel file, which has a separate column for each product. I used **Power Query** to reshape three of its sheets so that each row is one firm and one product, then checked that the total number of complaints still matched the original.

Next I loaded the data into **SQL Server** and wrote queries to answer my questions, joining the tables so I could compare complaint numbers with rates. Finally, I built the dashboard in **Power BI**. I wrote each chart title as a finding, so you can get the main points without studying the bars.

## What to keep in mind

- The data only covers firms with at least 500 complaints in six months, or 1,000 in a year.
- Most firms report for January to June 2026, but some use a slightly different six months.
- Some firms report jointly, so one figure can cover more than one firm.
- Small numbers can mislead. AJ Bell Securities is in the top 10 for banking rates with only 17 complaints.
- Upheld figures are based on closed complaints, while the totals count new ones.
- The data tells us how many people complained, but not why.

## What's in this project

- `sql/`: my queries
- `dashboard/`: the Power BI file, a PDF and an image
- `data_clean/`: the cleaned data

The original data is from the [Financial Conduct Authority](https://www.fca.org.uk/data/complaints-data-2026-h1).
