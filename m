Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C12F5606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SK70w/kk
Received: by kanga.kvack.org (Postfix)
	id C7EAF6B00EF; Fri,  4 Dec 2026 11:37:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C56536B05B7; Fri,  4 Dec 2026 11:37:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6C606B05B9; Fri,  4 Dec 2026 11:37:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 812956B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:37:15 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BD5EFA0536
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:37:14 +0000 (UTC)
X-FDA: 85506855588.19.3C417D4
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010013.outbound.protection.outlook.com [52.101.201.13])
	by imf16.hostedemail.com (Postfix) with ESMTP id D4DE1180010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:37:11 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="SK70w/kk";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf16.hostedemail.com: domain of ziy@nvidia.com designates 52.101.201.13 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796402232;
	b=GKR+1dFN6mUYJq4rplyvdcpyOfaR5OMezNZBlS8YykcLOICaGhzfRIUUo+CLi2FNDdMcMc
	owgGYighqEjSWQaqBFCMOgT5jqNWo0isbdoYZcMGNYW6KbXpvY3LpBdBbRN/nmhjWCBTvl
	cM5cof9sRp9TwCy12a1bTWgscAvMM6o=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796402232;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wyG5ijNJWROUvfkb8wf1tcq93958Mk96pimqGJ3oOP8=;
	b=ZKSh1IqW/gk/O2E97W1+tWLQiZP6q88tEPeerRQPwGu//+6WecebtXpvj0KTnS2RuXZ/E+
	M6jRCJNoJBHT90LYm11BNQZYMShbQJPdRgVdGpIL2jVLjPFsj8syN6PEnzzs4b1K3TjQiW
	WzICiMDyFE7KzV0MLMBjAQAMYqE3tJ4=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="SK70w/kk";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf16.hostedemail.com: domain of ziy@nvidia.com designates 52.101.201.13 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xggA4QNI3Txli4BEENFKVEjNUcDi0/OPF+B4UYOJrKrJpGgibZPEtx2Qm+XrhQ558YP0cfPWgWM3/O6O4UpIjYjWv/N3evklQg4/IIxsunlHStax8utEEr3Qt5Nf67o20Xx5ovcM/5cW3vOZtOq38TsF8tuHCXK3QZYdK7neCZDTUWGZlwaB57lEWjnTb1ISwXeUOQ3yqYoVevOLQRw7H0G8LcCQ2Gy5Db4Y0fXkjdlFHF2fMLpS2PZcOFXyaR8BYTOkfPQOAz8lZDzO/wK3XO6jJBLSyfZwlsi+ajoKimf2csQ0mKVqm6PAvaNhfMWfCNAaQaxoI7JrojOf0bBhTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wyG5ijNJWROUvfkb8wf1tcq93958Mk96pimqGJ3oOP8=;
 b=Z+xKcVDk2EQuNRwNCV8H0uXdQZvhevPR8TR0XEr10kCXav0nGmziAIQXS+zVW/crpCiI0oQcMNdLH9Yrij1a2DDgPCWMoUlJYizmixwU/gP5CzsZe+Au1+PeM0N3KBolPCcNQ+hIP9/ZJNTaZywmVFqopwBnDadjyDQFhTJySy1x8Ysbkm+4QwRX1WlwewLKxtQL6i/wToraWBb/gqSyFzSdgGeVf1yKZoza2eNCp6DVjYXOWUrZaF8zUJaF8Lnzsk5xYLP/qzjjn/nh1knIyFVsUFwCnWGS0/XAjz0TfkfjOCSYQNStGTqLHDFnFhcm8aW00/f/ekJ+H1cQOmYe8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wyG5ijNJWROUvfkb8wf1tcq93958Mk96pimqGJ3oOP8=;
 b=SK70w/kkR1eOWZWxnfFjnJTl8Yq7sDeVS8dPg8qvMg4JohCCk//mUULQBHwzBTPox1CqTVtenckg4kBwHcnlvdp/e3u/larPXAhWkeJIRjs6SDFCHO/n+QgLeXqgfp1QiZMWGkrwa52VR2XEFukiGrq6aysse12e/lBoipwFmyk4djozKzNRNSIjZx9LIPMt8yK4torXQZRo2bN2NLMGhbHLSQwX+LW39EHqpAn1SchZUS+KSn4L/GFQLCgvyHmDRszg6UZ1kwdJS++f4mFaiwT6iDUX7V2keodRBIS/Mc1siNsgCORUSx293tX7bB2LhXSXq0T+4H5iv83AiY4Jwg==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by MW4PR12MB6777.namprd12.prod.outlook.com (2603:10b6:303:1e9::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:37:03 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:37:03 +0000
From: Zi Yan <ziy@nvidia.com>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Tal Zussman <tz2294@columbia.edu>
Subject: Re: [PATCH] mm: use softleaf_migration_mkreadable() in
 change_protection()
Date: Fri, 04 Dec 2026 11:37:01 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <81BBFDDB-3121-4010-94AD-40B0608496EC@nvidia.com>
In-Reply-To:
 <1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name>
References:
 <1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1PR13CA0183.namprd13.prod.outlook.com
 (2603:10b6:208:2be::8) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|MW4PR12MB6777:EE_
X-MS-Office365-Filtering-Correlation-Id: 723aba93-5460-47e6-30be-08df5224d383
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	bVVmnD1Vnd2y4+TnDKG4xymeuZtZEt8L55zx0vqnw0pcMlY6xGoSeZpM1M8INKfBMwMBNSXZkOt+xOUYJTfJ4Qknfa4HS7aWUIJ+RzP91WXMVsvqjcl6jOgtlzs9HWgC5SS2FoFbk/WZgJfjODX/vW7Az/gyI725rB4YmhxknbnXslQJx+pzHu75RKacLlQRtiYRHt6b/31qjel2ur/h9ysmYe9qwTg2BvNSf3TVJxELjW/ANxB8oJ702sATLVnO39mR0mnTlKJf/Xx82QIawGncuGXm8KrEB7v1lv+23ePTfUa/R6i5uGVXbTiwkgRrwEzordVBmvFcwDxMCUBzUS8xnh4kCTg3A4lzf+7xwPEqO33kib3peinG64V/TapJFQWD72vPX88cXsqbwWO/n/KlqfJHaMeDPm3TEowTMSINmMvd7BCI4hMlnkkg7ZDskrQRuUN8RNdrPLo4yxXeuogscqXiZC8CeVGCPGYOZ3gN1sbnPSkNfzOcnYwAv8I+UdkI91LCHeOM0ja4PGZdNNEnAASdfo387bYl3YVk6UifLiLteF+Ew+P7UNOlg9iutBUbrIVafvQ3obWG4QARVNbt3eKxGNZcnFcBSvcDeZPI8TqGhO02SrheRPx9Ua2SINzpvr2Vy4w2pd1WRoFwgsdjNf9rdxyc6HMxLry1JK4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KZgKWNRvopuuHv8kuXdSOML9/BpgvSiDd4jGK2tx7wdg9dN2qnNSFfYh26KP?=
 =?us-ascii?Q?0hPqI+N8U3IrqmN7LwmzMNMzJpWnkhi+uU0fL3S1UBvgLGKOcnZZzDAwLDf1?=
 =?us-ascii?Q?Q/g1hFlSoCE6iAbUxnDB4gelk/X8+smZxyWW7xJzgrzx+/g1PhPEOvUTTLQJ?=
 =?us-ascii?Q?PgjYj//zIE3W9pitVBOb7KHIUNOX5J6aL8LX/OZFhNujc70y+bEQ3UWRJOMe?=
 =?us-ascii?Q?Qmrg5yOICTt0We5EGM3Qz8oAdcc0oMnXT5V3VV5I3HZaCZ0xb589FPdmjQ78?=
 =?us-ascii?Q?fkEJT8K87TfPAPqO1KkcnQxL/9oNcxp85GIzaH1Gk0O060eWPuEDxLSR8zHq?=
 =?us-ascii?Q?JJe+6+e6mnUfa+gcm39/1ellSe7F38AQGtiA5E6zWhhWxfvqBhg97SbLuTsA?=
 =?us-ascii?Q?6+BdFgiUanSxkYQ6KyTb2etGXuk/ARiMdh6LtTN82IawucqolgI/L4vlFEMn?=
 =?us-ascii?Q?eH9JW8dLa1a3rGpAwjfjxTWpYgMRKA6BVkLy9wjjedTSjythqdgy7UR17P9Y?=
 =?us-ascii?Q?+CJVEp7PoVehh9qj5+METO9Q7Snz4DJ6aU2DU3y4cFZEyefayLZBOvkzTxu2?=
 =?us-ascii?Q?AL8jpiVnvVbxu1j27gFx73XaFtfW2Q+ctd0C58B9HdEHP9PoqGcI6ERXa80/?=
 =?us-ascii?Q?4aZnRsPkYS0YnqUCtCemIEBMmeEaRUgnY3zCSZeH6FwgkiMptKSTNLfQi/UX?=
 =?us-ascii?Q?lNC6L+mS31FLLLsz/nonBlN5qPEKzkalkcWNrjE0F4KfLofGt1fjkaEH8h/I?=
 =?us-ascii?Q?5QJxfpwq2L//q5UIrkhbIJa2iIexVcCZ66Sk+C/Im7PIN+yrHO6dquvw05U4?=
 =?us-ascii?Q?T7n2hmthaQKtI9OJSZ5+JWiQB1VTjtw6I7NBAZfF7j0pqy5qDL88NHyGqIRH?=
 =?us-ascii?Q?QNVLpSnxPFnhXUH88tuE1ULXrFne8S/JUZ7Z6BOFhamf9BjN62tu0ElrYmu4?=
 =?us-ascii?Q?Z+iOhMbxdxem8uAc0BEwAYfDc/+xFuyOV7w2TbA9C80nRo0eVKihJzVKmSwh?=
 =?us-ascii?Q?A0ojSBkqSS+TXdph8kBcquusj/BsOwqtC/jQFz+IdEGZfMudWLwwTDstHuCv?=
 =?us-ascii?Q?JcDXpG/oG9Rx/FDGHxqFJv9aw0wEuDQnPMmWSawi1NflxTJmf4z0F82kWb8m?=
 =?us-ascii?Q?gs00w4PaC6xe0dzEkKu5WwqgUGEho+3DCo48ukPnLKRXOt709GbngwPiHh5h?=
 =?us-ascii?Q?7mHlluSo+hfS3bU8HuZ6jTc6u1lpuPmczbTsMQpbGYeOzW5h60QT4LMZ6CAA?=
 =?us-ascii?Q?tecTQc9GOOlw53Hm5crOGICfUl60WW2dOfVyAFM1f8KgHYA93WnjKWeNZ5Gd?=
 =?us-ascii?Q?9LxqxFE8rQqqrN3dNIa9uNWj0gACw9plnNRtIHG5iG1W4VxZudIssQh9utie?=
 =?us-ascii?Q?ktwpbVhYjxzPqfGtp6AeWVXVojzrTWKE4+q+Kq9DT2MQn/ibdCKs0O11FLf1?=
 =?us-ascii?Q?mluuC3aG9DNw5GvTTkRfLdsP2FddQE/Sflr9AYv0Yr10/+UJam2Zm0gHJeKo?=
 =?us-ascii?Q?Nt7h9kRxlR2h/7VIlk4bhYSTuVDYNFhdu8Uj05QiWZpzbdyLkkKz40lwN1wr?=
 =?us-ascii?Q?S16KTl0YcLC845AMrYvMPSN6O2OKZKdBFL8wiWyEoQltuYdgdRsAlx1BBAB4?=
 =?us-ascii?Q?tMdLQoU3WkT5Gn8LaHCr5CDWvMec6uSJq/Hws4wWoEKSXoc33n0oh6norjKN?=
 =?us-ascii?Q?1T+WBI6SDD+oQd8aSXER5zh7fDw6uRDzMygmIFeLJDgR5BXvjQTDGnrE42YB?=
 =?us-ascii?Q?sffniHKn/w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 723aba93-5460-47e6-30be-08df5224d383
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:37:03.2634
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H0uVMD19fXU17PDqEjbxI/S6W0sSR6vA3O9j8rU7Y1C+wH61vds44X8hRxoaSdlR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6777
X-Stat-Signature: 1ohbq76ys443bqajsijdf76ib3eqg6r5
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D4DE1180010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796402231-440995
X-HE-Meta: U2FsdGVkX1/O4EbYrVEqkalckN27Aidp4ccWKrR97yGSXuKPXFDrosX55dTi0eguq0cJmlUSBYWI1K5JLuTpweHOXsYs8/XEnRznRELAunQzp5bS8QTDALGBnVKyq0Qe4NWVE1d+I47lsjvm3vTeYpMCgVjtiYviFOFgiQ7v0aQqdA88WU1RW2W8DkUL5oQgPkNzJBmHRzCvtMfBVkRYOZdx4CpZkVhm867bF3b/fIKMsKNOcg9vaaRwkiHFzfmQfzRb3mvLTTS9nc0LoqjzIWfBU/ydgbtB+UhEA5r0AQNAdPESMrCyCCUbNAWfRkJU86gTeJjVNjIam7rL0Sj1JGa3RqV7+YhR7N2qS9GVI8O8wFPZ83Qg0+jL+dgqFEyNG2kAsS8fdT+fiJY/avRN2YJy9T5BMDPpIG+fou9qt2W5WEFrS8JhcbHqnZ2wBIwH77j9ZzMjrFcxi0uCmIhW+8L7G89/FEmjJUrhQt0z/nr0m5c2dyE7m/VnSX5HzzPgqjvJGX9yeZqFVqkOJ7k7aZCTqwq7322AJIHAmGdHMhT94AvKjpe1z0Jg69wLTW4GcAz5ZFrKuIQau5btMVbUGd/K1Y3n351P1iQ/Fmu5UGD0lTc0ga5nKT76Wneu+e8LozxTEtEF8hlACeCkkP/ewcokWfY398ps3zlSDXT7Li3UDVoB4VTa7dGIKrW118pw84WTlhKIk5xayOZ+Dawj0xXzfWS/bK73I+WHiG189iF/+iPgBNnZbd3h0h9IydMGb9fYJDoS2Sx2t+xShHEWAaRlb3ZuhOcXqikKy/mcRwDo/KQuVBPLumkmjDGMiy5cXID0kQub5uXV3RXJxnxjTGeYjTUrjnJuR6kpLe6JZ1Tlk2A1LgPg6Ggfu69PbE3YfyyhwTEuCOsa2QXnIGo5kJKTUJgTUUsDywWqyAFew73D7LY4wm45klAiI9cvPuRjNll2/BMDQn+CV4OgGyJ
 SrSSR5Ho
 JGDIWhTvTq/y4ugpFWlQdgRDDDlrN6z4zVMYWLnStrmHyIdky8YtFACd6QDrs92VsGPSxqm/Tw6omb00PToDDTDWvjUetGLat9cgebBSCNtPtH9hj4ODxMJhzOdcAUDa6wOdbRcjFXgpI2Q1WdRsOFcjXNb6l8/U/OMzSBWA4FCdY8RROyUfcLzUZsQ/AZecf9rSAWlz6s8WNq2/Y6slvt0luU44QqUaqaad7EbL9CfFIYVLQUbxheaHNe0L9JkdgIQHSdBgHuW0bZgqgxJXyUHnSMgCjMVmGYNwHuwIiyw48MTNrVpqyJUXkxBPnH+BQYyTEJNi5371KBAcicHVncixXPGxaUtIv0TeVlKrZM6uXt9yY1ioblDa1NJRUZSx+LInLZC5FZfEf4HftFlCScml+hT4WErhHbn/5DNKf5Dg0KriYMUzo8LOK/ZRE+0EvvOS5b7ymXz171ocW2/oz6bGIOlZSpSlw/5OSl3/22OSz1pjRQv59Obg2OCSNiSHu3u32NQ9eUJc2kmetosE0inJnFOpE9kvUSGXE4nCD4YBB5dfclW/495ifRn70R1haaSqFjRsMm1T1OJo1Ej+PmgFoaSyhAgP88JlNCUOqhskKNPeM8vZBLzbOtIf+VelkqpnY+NRd6OzumjB6RmTHdN9b6JPjGHb1EjLe+mNSkPtMidWvABcMl+CbdUUoSC8w6EGcV6WnkesJEstPf+LHFc++I5nuoJJZpi6phy83cV/++RIkF6Jwv+rSp6xQRxkWjlB3GETCYBBeOdmzmghNwBh7xg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1 Dec 2026, at 23:59, Chris Down wrote:

> change_protection() downgrades a writable migration entry to a readable
> one in change_softleaf_pte(), change_non_present_huge_pmd() and
> hugetlb_change_protection(). Each of them open codes the same choice:
> the new entry is readable exclusive if the folio is anonymous, since a
> writable anon migration entry implies AnonExclusive, and plain readable
> otherwise.
>
> PAGEMAP_SCAN's write-protect path needed the same downgrade, so
> softleaf_migration_mkreadable() was added to leafops.h for it. Let's use
> it in change_protection() too. Each site still handles the soft-dirty
> and uffd bits itself as before. hugetlb_change_protection() only looked
> up the folio for this choice, so its local goes away.
>
> The other places that choose between readable exclusive and readable
> migration entries, such as try_to_migrate_one() and
> __split_huge_pmd_locked(), carry over the exclusive state of the page or
> of the old entry rather than downgrade a writable one, so they are left
> alone.
>
> No functional change intended.
>
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  mm/huge_memory.c | 7 +------
>  mm/hugetlb.c     | 8 +-------
>  mm/mprotect.c    | 7 +------
>  3 files changed, 3 insertions(+), 19 deletions(-)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi

