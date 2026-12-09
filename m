Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9F11606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MW9LQFoi
Received: by kanga.kvack.org (Postfix)
	id 9E4EE6B05B6; Wed,  9 Dec 2026 16:18:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 994A86B05B7; Wed,  9 Dec 2026 16:18:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 884356B05B8; Wed,  9 Dec 2026 16:18:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 553FE6B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:18:19 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D675740569
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:18:18 +0000 (UTC)
X-FDA: 85525707876.05.C2DCB0A
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012008.outbound.protection.outlook.com [40.107.209.8])
	by imf05.hostedemail.com (Postfix) with ESMTP id 0547410000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:18:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=MW9LQFoi;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf05.hostedemail.com: domain of ziy@nvidia.com designates 40.107.209.8 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796851096;
	b=L0O+7y5enEIEB3gro18RyuZp50lrOQdqqJyKwtNQJz/Kb/DdB0e+t/R8yj4L2PCFKXg05a
	OxPMNN85OcLj9k2rBCoGYVDy7r1UamkTiZCbQTXmOaD8Tj6fnw1VaLX26m+dYQE7pUexUG
	6ojt1m+UPnKWFPpSo6mdqLkfINMNCUk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796851096;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nf5a6AY+F2PivCIyJNZgw7I/Gdr7rBYhXogvUhDYe4c=;
	b=37DQkpjJUxuiPz+diOxo83/e7sUYP45/e0YrkC2t+54C5ZOT62z1Ox8oJP7HOttvHR4D6C
	b9XZNeia+fNGpYq2uDIlQ6FPwqjrlMdcaOg0xEZM3X2th1ZhtCimbIculLbldIE09hPbQb
	H3VJdeO0m9xOwzNGH9WfsJguV0EEJGs=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=MW9LQFoi;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf05.hostedemail.com: domain of ziy@nvidia.com designates 40.107.209.8 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d0Qsw3EkhI2zgSNPsRUiAg47yx/Qo0vIFEjhpvSb+eiOGO40XfGZ6lalRAYZZzikEqJZ803YkfUhPvgAB/jXQw6DT1AR6b2yxpaCowE/dGh0JwQpYMplQ+g40YOSUYKF/m7Y/alwEIiMfBGlZHgShmpzkzo9A9H0XmwLqTEQqw3g3TklJ+vJOsQEmrAaw6s+pCbAekDBjlf1wg2muGXdA49o8uRcMo9k44bN0LXsv3i0y0rGQ25QaNpZsAV74ZuUNi6ARDuXIz/VMTrXq9Pe0JqAJFwQaYO0Ucwc5fBDK+ofrjynruOJHGqKRh8hnO2TjzZGpG8or2iU6iXSngTxhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nf5a6AY+F2PivCIyJNZgw7I/Gdr7rBYhXogvUhDYe4c=;
 b=OHjTBKW3N9J8YEhd0dJV1TH2Qp8yZyNwRpYGhD6Kitt32iFlh8MaQDsQKB9z5kwGV2XIthkGfe7gsykvOpaHszI8EqE5leOwGHFH9fREDE6Scc301+SSqelpq2AoHh62SuuLul32NWtr5isDY1eB2uoAwAMvqg6biKZzcvyzmNC7+oUM2WRr4s5SUI9Wx3unbxWMA+FS/h8ih49OuCpg/8I/aoXDWDulVc0KkyLD7MM1qExpd60WVut2Fj8lo8kbwp6qo3x9fl04H/Lsrrj5X5GHXgeznVD8gqo2IJxG2Dc6PIbjhbaYABs2+X8ZM+5/dM8Ki/s3iUHwXdceeHKDag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nf5a6AY+F2PivCIyJNZgw7I/Gdr7rBYhXogvUhDYe4c=;
 b=MW9LQFoi6qXHGIfOA7SKsnPcEGbkU/m0ub1rHNyFSVCHv1l/0+p9iqAOGWk2oUtjoxRAtFFC0tyIelSaUS0oXUyi2dzQ/e0O4eNgMRNARc3FUEMW4zKSq6RWmqf8RBA959Bjf2fyF3xH+8NraflJq8lbq0+F2zziTwtOFhpY/YTlknDaowEpB92YLfyOBgsNtIZJzNScroIx4uYR1P5S62i7lIOo8rHKpYaZ27qjigMkHguXfMZaFrj7jN4j9GikpRD9ohCWNeWcq9fs3YR6tw+WdUKjzD7EjIBBtYn+5TVX6RKWdHCrxCj9G1REXRVaKpQ8ua8JKKv0/y2rarXn/w==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA0PR12MB4382.namprd12.prod.outlook.com (2603:10b6:806:9a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 21:18:02 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 21:18:02 +0000
From: Zi Yan <ziy@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/page_alloc: call set_page_refcounted() after
 preparing the split pages
Date: Wed, 09 Dec 2026 16:18:00 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <7AFB469D-D83A-451C-B782-1F22339B36A6@nvidia.com>
In-Reply-To: <20261209-set_page_refcounted-v1-3-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-3-9608eebc4f7d@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0102.namprd03.prod.outlook.com
 (2603:10b6:408:fd::17) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA0PR12MB4382:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c88cf9b-e828-4f00-33ea-08df5639e848
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|22082099003|261021123027099003|18002099003|10067099003|261021121427099003|261102123227099003|4143699003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	18omizBHk3/n/KJ+tM+g5Exn7wjobIxZu2F9h1dHp0VHC7bBAcn8RAhcZgioAGU0j6+l/5sN5D3K7rN25bWrUf2K60SLIRgC/TvhhBkJgt8S5fEvIQa1rnfzfvR3yc9QKbcc/9RRnqEZrXBDtzhVJnmkRwKvth49tRMT8Wax92AwHW6XJJ3SZl9Z7HJQJ/nrmHRjk95Fb3Qi6n4FMJ4aQxysxfkXHaf7FIkqm87E6zN0Z1uSxwMT/3H+pKDVVvYqNoSOK+etKyyJwaUkQAggoNs70JlvvRpg2LisAh5wOD4mdDR5zFVl0w+t84BpqN+TJ/dxJH+IF5KLxobN7Phckb1fmOIYEqWBbd8bjbHakWp64ozy+eSsBlpINVr4QiD2zdds8DDAwQ8gv5JzZ8vwfHdiJSDqnnBhYUxO1d2dpjl5+P/aPpbh9lqGB4Vadm0C9UJlgSH7j6lFvwJH6r538joijTg1GJ+k+4w7PiJoXm1Lhjdg+aiBtyy3AU0C8nc0P58KL0mUBfzb51xoKTLjaFzIoQPKTR0I9+8nBZQjVqaobu+oWDOU1nwVT0RRY7QdlMB3cidjBnFV7W+3nwU1uVKw5qY2fl57u35v9pV4LbxBbKtZV6RJnBq8R6QKE0c8BEbpCoBSnvCS3JsFw5FfrD4UDA0fHqT1R6l8hoRatsU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(22082099003)(261021123027099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(4143699003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/kUZwPH4fHhs1g4lsEFHRcAkvIZ55++xMi57qoZTEg3y/Phs/SzjsH4Oq4s1?=
 =?us-ascii?Q?aDqjPuRjfvehnOnppubPWpzhqRfAose9oBgDiM/eRUs322FR9n73OdKxX06N?=
 =?us-ascii?Q?wSeXs9wSD3L2ns7ISPaXjd0ZacrSgIuevIPkZ01Btak1PbOg9cek+g05GgDP?=
 =?us-ascii?Q?OSH5BkRBXXYnKXEkXfuYNHXzPAB8c7NZdzTI1VUUxDstbtkQkICJOC6LL1oz?=
 =?us-ascii?Q?K6A5Bxss7hBFyCOgCuZw6pP3KCjZVhgVjeSh9rmKIdvkiw2UryJwMsrxLroK?=
 =?us-ascii?Q?1YgOiNuXuIG9OzbQeo6x/yBFOK84ubepTc8m9iU7NNV5VGAH4DXR5vHc4W3K?=
 =?us-ascii?Q?W+/V5BfTuDrQQDOrQyiy/j9fP0KZI/KKbwpF2rgaIy5GBhO+Vj4iBxKHQuOz?=
 =?us-ascii?Q?43oh3fXdn5mlYkwq/79hK1Xsa4hw/kdXAKKUnV4pXjtgtjitNwSHbGt6DkAf?=
 =?us-ascii?Q?FjQcrrT6dhefSAMss+2ZZsDPIdA+3xTCALoqBYCgcB1IrckHhNc6WfjvxX4N?=
 =?us-ascii?Q?8k6nFDIrGjbCVemmWlSxiQ50GaYuW2870sTCCnIWQqbtf3NDchLUrNIE9mWw?=
 =?us-ascii?Q?0VKVcLI+yBeZBgMk84Uam72vb2WMZuBFUKXXFozh1PhBL6VEojAp0xCrE1Ol?=
 =?us-ascii?Q?1eT4HZ1B5xoM9poOAibIMgkNFPkqK0NbdSLSI6L3McYLu7vMay9lFkas+6nL?=
 =?us-ascii?Q?ymXgLxiW83Umnsfp7kVl9QTOqfQLl9TiAuvmB0OPmFXeKQETdSN+sXTyvn1h?=
 =?us-ascii?Q?I3UlK3E/Yik7Lf2nRmob2y+vHBKrAyswgOLErx8TpfmxHGJBTWNueFcvwcI2?=
 =?us-ascii?Q?FSzHvzz5qaFfceLwIa9F5A2k6qsEh6hA3deo9KBD/9xqBfMRxyclqS1J8mS0?=
 =?us-ascii?Q?X9sa4e4yXENioySRA8n9vHnlbIdnMXJHiOMRwlvtLyNk2SKtt3TvmNyWZ3yL?=
 =?us-ascii?Q?Yk8RcCw2uy0xz3Q6gpoNOu1xqpH6H9mUg1WkNoKLrT+juerDL2xGKEK5wwFl?=
 =?us-ascii?Q?dumo6HmtSOTKM1E9tnZ682JXuOFivNOWyMR4kNLCLSSiELdHHxtxkXJG9xGd?=
 =?us-ascii?Q?spB3ztBelPee+T3EyU80jLHy7niR232jEePuzLRKzqx4ZHTE+xeZQlbillsg?=
 =?us-ascii?Q?gyETZ5qKuxRp8oMykVa+CtnCQAJj1rHo1Pe0j1pCusulNwNegj8YiPzeL3Fn?=
 =?us-ascii?Q?Fin/zHWp+TknS0ZhykoqLcLgXWiyYVoTUzRsbfaI54Muslx/KtyoFuOh6VSs?=
 =?us-ascii?Q?aQ+semZA1mzgv1wEV7Wo+ciZvaK19VZAWNoULtpGw/MIQedlaWKps6F3WUjB?=
 =?us-ascii?Q?CXfn8SIau8FBX4wL2KYYha8rVyYN+l6ER4vh+FuG7/Z/AFUFiaflGVdn7Hbc?=
 =?us-ascii?Q?3FZvad13CO7OvI+wRm8OQ+ZmzJ0HFvwV3bbakVsraWHZdGJQv3HcxZ7JQt8o?=
 =?us-ascii?Q?YNoM2F7oFJEEjoIN2169txVYByRo/OlWVkJ/JuBtWtJqHLsBZZXm3wS4Sgpw?=
 =?us-ascii?Q?yD+Nqr79nFu6B8cqRcmzqFG159zsE+WP0tpudgKuyCwwPY6LevtN9Zn1HjBq?=
 =?us-ascii?Q?eOoWQ9FnAzL8C2JJoyah3PJy90ed+8M7xPHfMNDAqQhaUkTJJbfZr/e3rhgs?=
 =?us-ascii?Q?/frJyv8U2DjtPmY05e1GviXtYbSLlxYATwbYf89t3jO5fR9Er4BViH2HR8HT?=
 =?us-ascii?Q?jorQZbS7US/+iPdULh2MR2ynl7wm0iUeaAJ3eJnNa+6p6QyK?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c88cf9b-e828-4f00-33ea-08df5639e848
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:18:02.0675
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fu9TPrWYnZmYhKHEsiTpV6RZ2otu7w/Shvhua+c3MdFj74Zu3CD26EpgQ8IrUNQE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4382
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0547410000B
X-Stat-Signature: iqedsn3b3dodazyz16ontn1c9hpfkuue
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796851095-129896
X-HE-Meta: U2FsdGVkX1/NnMAaj6XKPhLN47U2dPwi6oRfkqiGJEiObC6ZBCjj11m0x6SOvTHxwk+7GNKOxnvy07Yt7GN9/XtNhuqLhPB3r39/gdaDiGpRKm6/IZAmzSZbXG92HCCIMYB+8hLjwxaoD7L5DrS4S+kRpUwwPq6zR4wRWcbdJMb2Sh5QvyIoJYjFOMtxrGMiEmZWpEZEMRXl5qY1s9kF+ZxMnXprMvCQ+K4vfI7n+f82yCph+O3mTBRiXQ4/dsmoB3rU+Lt8I3F2MspgHoC+djtjWhgzYzAXVXolLWxujBRbsVGcQCSkrkJdyXO9pg/u8hGnxkGJBvbymwSTo81eAmHGpi1r2RjTYRQPvtQ0EINm4quNWaWD+8KedivyqgEip6oppLH2Usb8IScrs3a0c7yOXrrKZ/Lk8scyg3OvEd0tTnC8TuMxR+JJ5oacPY8f+CV/x88aRa36visCBGmLVOf2qtw71wdCDDPV5YXeaBEZbpWvtFo6ix0Q8GlWJJp9GaRRPfXA7LOYi2/Q1fHxHe+6eEAQ922zNLdQKRQafbkWG1LxVl1uuyCSCyZwi7C7FjRnnWEX/99XoVrte4khxcPHzIDWmsjjDYlnpreBhDGRPr+SuJQ510rBOcFRfwmr6SwDrK62qlcT6WAZiPsgguErFrXYKri4LG+M61yxTQT02otWZdc6rB50BGyDPrkmROa+C0ddDE4lLUsPVvJjlBbQ65Jkd4Vk+pGQZztWz5qhBAEOPhkrZlEetjWTv0bpa6AdQWQ9hLTgUsbTg+L2TEXYYkfedFyFTJCbpbOXAPZOZgPklvdQ7tTgIgEBEjGlD//2Lz5U1PA/nX47CNrO431BzKSTcnJLF/SGd2ir8wTR+B0yZEUVEsW2XVd5DWilaNFJ4Opj8wWydqI59qON2WA3tYJ1lan/6fO9T4zEUaJIXejfBQHrO1vxJ7Od3U8g1UrWxdX16UjiJ3Qibww
 RglLWUDq
 Rx+AAlOLNcyvpm8kJXUJiK9RNDCeGL+4iGTSlhPQJ37XEsL7WWUw+KCdErJBY/ju1s4xHWc+PuinuWExPLOVvlIZ7aAwDamMurjUFW8yzoRiwtWZhYxg+iPKBBv9GAkx8VLrv8fWA49HvlTHY2AIP9y1miXmXUdZFXsd5vmHTw3vaKk7RI9HSHI7YIS6XPeIUKIFEpW6J+Hit0SThb+irT4XRZVlC0YcyLDtraATKJzndr/xp8DsAC2SWgWrr9WOuo2t7wfDLzbb5E8+nlrZKj1ap2WoH+kCyjU6JkeiMkuk89AVTUo0Ik/H+GAhPdmE6OPvxhLaB+ugS29ULuhfEx0ah9g9UKZraen497cB2VYvtLFUc9KeSQw6OFmtvrZMvy8kDrHdA2f5bf2U9ulxG6eDd7CsxKkcW6A3Ol3L2OBzyDVRnUEoK50elJgNRfbYmiLBd5qRO8ZoJw1J10P634dx7lfvI8W6n2J6Iv4wrK02pBfsVoVmxVW4hK3/ky4cCkp9tMhVvOQUwNOMcIbJfciqoJLWOAx/IRv0nG29ilET6qfn0H0YU1douOfc8DBgXz4wsWF9bZTCi+QCBzJre7IBgD8KPN9JxWWVv2VyWeBaUrM06d0j7d9RllaKt2XK0jQw1Ml1pq2XBXpwxOqosGqvGkULyXrqvL3ygJ7se4OGxZSrBKWWskM+i5m3vfCM6Q5xt5XfV4ZxjGrKzW6q/r1+4yofnezk6SOUcboUkutUGCpsHjStXVQIAm8qKF4shLWqE5n3ovqob/XjQupxOt2taPg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9 Dec 2026, at 15:20, David Hildenbrand (Arm) wrote:

> Let's just be consistent and prepare the pages before exposing them
> to speculative refcount users like GUP-fast. Nothing should be
> broken right now, so this is not a fix.
>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/page_alloc.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
LGTM. Thanks.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi

