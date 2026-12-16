\# Data notes: Olist dataset



| Table | Rows | Primary key | Links to | Notes |

| --- | --- | --- | --- | --- |

| customers | 99,441 | customer\_id | - | only 96,096 unique people |

| orders | 99,441 | order\_id | customers | 8 statuses, 97% delivered, dates stored as text |

| order\_items | 112,650 | order\_id + order\_item\_id | orders, products, sellers | - |

| order\_payments | 103,886 | order\_id + payment\_sequential | orders | - |

| order\_reviews | 99,224 | review\_id + order\_id | orders | 814 repeated review\_id |

| products | 32,951 | product\_id | category translation | 610 no category, typo "lenght" |

| sellers | 3,095 | seller\_id | - | - |

| geolocation | 1,000,163 | none | zip prefix (loose) | 261,831 exact duplicate rows |

| product\_category\_name\_translation | 71 | product\_category\_name | - | 13 categories missing |



Orders run from 2016-09-04 to 2018-10-17.



\## What I learned (in my own words)

1\. customer\_id vs customer\_unique\_id:Olist creates a new customer\_id for every order, so one person who buys twice has two customer\_ids. The real person is customer\_unique\_id. To count repeat buyers I must use customer\_unique\_id, otherwise everyone looks like a one-time buyer.

2\. Why reviews need two columns as a key:Some review\_ids are linked to more than one order, so review\_id alone is not unique and cannot be the primary key. The pair (review\_id, order\_id) is always unique, so I will use both columns together as the key.

3\. What I will do with geolocation duplicates:Geolocation has about 1 million rows, 261,831 of them exact copies, and no unique column. In the raw layer I will load it as it is, without a primary key, because raw must stay a true copy of the CSV. Later, if I need locations (for example, delivery distance), I will build a clean table with one row per zip code prefix, using the average latitude and longitude.

