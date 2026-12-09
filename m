Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A764606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ffXoDwbW
Received: by kanga.kvack.org (Postfix)
	id 7E87D6B05B8; Wed,  9 Dec 2026 16:18:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C08F6B05B9; Wed,  9 Dec 2026 16:18:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AF7D6B05BA; Wed,  9 Dec 2026 16:18:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 314586B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:18:32 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B26B81A0533
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:18:31 +0000 (UTC)
X-FDA: 85525708422.28.C7C5870
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011045.outbound.protection.outlook.com [52.101.52.45])
	by imf27.hostedemail.com (Postfix) with ESMTP id E9F5E40012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:18:28 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ffXoDwbW;
	spf=pass (imf27.hostedemail.com: domain of ziy@nvidia.com designates 52.101.52.45 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796851109;
	b=1YjQCEdUOpfyd0vld4fdD3RrtEvtVjmN+Sw0kRQzHvEtkgpJyoUWlPGQ+Po97uuvhgevw2
	75+D07QVN7uZz/CFKZcykOLSxbxQdNwkok5Xvu1oNf6Ov4UGpSo+7t7iyvQzOH91B2nb2D
	A2jRNeKBRm7XEgGDr792Nb9Mv5zpdfw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796851109;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ztqn1KaSS6zzGfb7F8YLev4Nemg+CyqNf4h/al2FBx8=;
	b=s8pw9TJ7821IDJ34tcbS4osPFVXF6OUJHBmrJyGY1X/2wfWbiaP6M/UyaqUuCNv4rFP3AJ
	1NAc9Q84Dug2YnnWZfB2I2QOH9ZKwuejzt++1bUCsuJ9Q0bY7sCElSd1u2L7hg0RhIxHlb
	LFuFYiKpV5YJP1XhW+RkwAt8TxVx08I=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ffXoDwbW;
	spf=pass (imf27.hostedemail.com: domain of ziy@nvidia.com designates 52.101.52.45 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v0M0Gw2ZQiTHD/RtLZgPDrkUt0iCO7ncvDWbmV+gJkEiPK4jAPl5WL9QRgS5pl84T4nS0cy1XIjBhNSkvy0EsfPB0tdbXY1GUPXukm2rGv0BqVZkQT/46A8EFfhB+RcMpYBaSQPJFgDEkEUtsKJsSTKaGKBV2issGulKqdZiaXNmlpxRZ/ZIfeL0bqjC9PiPtxBiY0+9+qwrYAG/2u4BjTObJYlbevBBzcza/zWvDSpa6PiBseH6WSpytpZzmaSGOp7ss+7QFHs9cqHmDdmpCYhC8zLy5VPxQ2NfQhMMqp/YVufs7vd1z+IEpKBedyKxNFTLcZztlJxkfpwxtt92kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ztqn1KaSS6zzGfb7F8YLev4Nemg+CyqNf4h/al2FBx8=;
 b=MqyF0bB1hZfrVUJbG7/2bg4YFFmC0VG3LvEBq6mxNjLWqq9cOh2J+IOi8UBdU7KdErNBLrsONOpjggbMZO3klmknlto9MChAEPtQ/XLdpRPJXrw6ByMdWWqBX9hkVf9vkTayGjpavG2HMMf0CWV31zP7gJzOBNIguIgmbTrnpesafVNsxq9ka3GeuLMX430YP/OcPvAahGihXgy5DMDsgzy3sE9Y1djoWWXJTmfJtAPCwLqDUiO3Bz336eMeRSQI4L8wIQl7y7GVwbrl1IJnybPD8w3Db4vymM+wzqUPnN/PNPDmwwZjOKck+qNxt2YDK9ZZ9L+BdlUNUgO4qGkS6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ztqn1KaSS6zzGfb7F8YLev4Nemg+CyqNf4h/al2FBx8=;
 b=ffXoDwbW+Q/qNBbbs4g8lyVEKCDA9P8JiEuE/hdMP5thd/GS5ETJx7MeXc3GhzpuIkCq7m9QCie3dZmZ7zWC8L64Mbp+TdC1maL8q+3W2Tkhu2/w3SWvoPTW3LZAYOErG/1sW1fn3wLQ7KZFNrhDk8ut960vnZGmuhufyom7/zYYdhZLESYp+0yag6Ge6AgiJq5Ok+UMb+9g+GQnCZDF+7lwjFCnl6A9A/wb27LhjrhX+kOppsy7GBN7BbVXB9RCAUfyAxmJDNXLxc6pWQ+wAqIULVq6/aeLIUWY7K95m+uD9WEhHiv4c+KR8lXKZg9HJupvGi6K+KchkpZYR+JbKQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA0PR12MB4382.namprd12.prod.outlook.com (2603:10b6:806:9a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 21:18:24 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 21:18:24 +0000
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
Subject: Re: [PATCH 4/4] mm/memremap: call set_page_refcounted() after
 preparing the new page
Date: Wed, 09 Dec 2026 16:18:23 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <C68B00D1-768C-4601-8495-ED5D90A00878@nvidia.com>
In-Reply-To: <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0102.namprd03.prod.outlook.com
 (2603:10b6:408:fd::17) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA0PR12MB4382:EE_
X-MS-Office365-Filtering-Correlation-Id: 9826ae27-0f79-498a-273b-08df5639f589
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|22082099003|261021123027099003|18002099003|10067099003|261021121427099003|261102123227099003|4143699003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	QDnUiBM15IaP7Jfj6oLbhGjNnCRJJHTl0qN3J2P50e/x1AawFgpdZxpVWYJILLqbldfkl7oEogOqNE0yne3sLDLtK71Tr2BUcjg5JFdi2X/wV6gUWn2sZ0IUSBw/hMrR4q5ofMLAxZhbAqyOlR6OjcdzT6c5bXgJzFyDilt2EJbB5CUqPjf6JaqXdmZosjq8BAz+oui7f3E/WZF1SYK9+68niTJbf4oKiArQ39HVvLUc+XJhcTL6l6UE4ZlsXoiVgp8Z0NUKEPDTOIWmQw3UlDPov4mRmT41CwZAZV9KloB6mB0zpy5NCXOXhuoObHHLyA3HWBcQijyfuZlnuQ/GRUt6R4DQsiN6Iz63JcAPPnCRvfGNr5WtG7S5qZipkuiPrhpTqo8j/KHMFbg9nYTEjKqWdvLm8iwLPxLxfqEnRX0vOMlPfLjo9RAv7B0fANRQYDLzsmB0LR5eMohw7/srrxmdlugaMj7PsfXeemH9V/QIjVng/HKNxkC8o0SNvBUqNc7ro/UJHRwSphSzz0oD3vSc+pclsxBWiqQfOvOPNi/i7nWdtyKGC5gtxLbKVPAlS2jEUroNvidMZ7Bh03u4xbol7lGuQh7q7oMIG9EUIq7aY6qvw0cMSedATPYJB+PxTXdIC+NNyJiHAh0+SsmiynC7RVXxBhuPlX3dv2jVtHs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(22082099003)(261021123027099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(4143699003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SDZwOKiYo5ZD/U2y5+SqlbVHaVdDKBENQM8JZViIZK16LxIN7rFyJy9Q73Eu?=
 =?us-ascii?Q?P3hdy0fqMxzaas7xIP9P33zAsazCPeQJXSi4yhPv7jlAbBWrMoTUD4Z+fIYy?=
 =?us-ascii?Q?YclksMOhUvKjVK3CmjvWXktoSbP9DlUYrmnnc8ADa2ESO7TWBZjv0iko0/uL?=
 =?us-ascii?Q?5gLDnQ+09X0u/uQUt2zWpFrmNLkj7+gXM1bhFvUMBdqAP8N2LhvYnu4LdcQW?=
 =?us-ascii?Q?o7mVr9jGDvXNKI9G1M725kQiKuMZkkU0iHZoMbRa5SWoDAp15Sa0JyR5K9DB?=
 =?us-ascii?Q?NIKGqvmOuzbRkBZnl3b2Qoy8ZES+WzeJNkTMpKdgnFYaFASoxOSRpblsQuKK?=
 =?us-ascii?Q?MdNM55+S2jRylCjTalDsgO6rAHCrSLtCDAeSac/8G2BV60cmLaE/azMY+yAG?=
 =?us-ascii?Q?wGUb/C9nn5tKAHjK58Q2ksbaXuoRVWvy9gZOZrK2Srzts7RaFPVvkqdR7WYi?=
 =?us-ascii?Q?xvNakiycR7HQmJHsZavx2M4G8MMQvEoyAAwvs7V31ZdjeL/nG0l7a+s0YQkn?=
 =?us-ascii?Q?SQOR8+Ka9LkLMTT0sFS46AeDfxnRdY29lKXj1wxILo7viJEYuVb3VB51U0kf?=
 =?us-ascii?Q?42VzSif69bACA6i1zT0u1bzOItR6hVqhcivREfhyT15U8CnhxVDDFuwXXCQi?=
 =?us-ascii?Q?CWk0hr6ajTK6uiOW/l6kFiFV7+bHEiHJhYl19zugJ1xB1WqG31XJzVgFZIW8?=
 =?us-ascii?Q?YsnrRUkh+a5Ntu3j5wUwgZWzFmHqD8Tg1ZJDhLdU22xcp1iRe3Dc75jxM9Vn?=
 =?us-ascii?Q?DsuROb79HKcAp/lta30AJpYl01DjDeojFnR50oPyS6+s3ux3o6KQqFoybqmg?=
 =?us-ascii?Q?yfqCIHegQ/dsut2Je1ZLEBLuQR9Gomi7qGq0j89gNUPHE9daxgmgVZTRiBST?=
 =?us-ascii?Q?jNxNlQ+v+jp4tOcUwVohfioSOa28MR6RGGL1cqCl/GzdT4Ppjuhn1rzbi45n?=
 =?us-ascii?Q?x/44M6zBJ0TX2KEQezlQS6eaGLZV/xhK+ErHKMn+TdDU6WV1aE6BPO6FQrT9?=
 =?us-ascii?Q?rtpSh38q7CHqs9228BjroiJM3zLBCd1uF4jSYVr1qbZVG/dli97gtYrnwmo0?=
 =?us-ascii?Q?6dkB9UMnNvm62pCbu2GbtbnY4cJJzbUdj4kcM1YcKsTl4tZ1lx7zXcfNnoBi?=
 =?us-ascii?Q?sdIlf4KPKUczNlFq3B/ABTCIJfxmm7u6cdlN+nyzvg38rxbyMfFj9Fgte226?=
 =?us-ascii?Q?8wZxS/lmio0Dt+Q5+c/WqTGrWHq9WHsZvw03HcPm/d7abNbqFQeGJ0rlVP7O?=
 =?us-ascii?Q?602XP1wxSiY7xF+QA3kscc4BZc31R79Xz8nv8LyChO+4V864iJ4xh2J5wArV?=
 =?us-ascii?Q?F82UwfaCPiZr24VI8arE+kq49qLczrPNngBG14720abVO4VpFvwnhy/K9VJa?=
 =?us-ascii?Q?oqv8YwV/eWPz/upqmDfzw5CBzb68Axf3Ab/aAZwyED19gcnzZgEl4Y/KUN/1?=
 =?us-ascii?Q?MLFGLZeKEyQGT+V1JAfNm8TQGQVVXtjjBeN0smNNqqVYG83v2kBcNhOE7J9S?=
 =?us-ascii?Q?fIeQNSCpkDikRVFhT7AYAQwDVr/owX4CkSq4yNDeephLRPf/ldsD3mhiTTG8?=
 =?us-ascii?Q?n7TIUJykWkv/ukrTSdXiUUkgqSMaHCkYoJqEmjMHADB2gbDMj82sLgxscysb?=
 =?us-ascii?Q?8CktEY+R8NMtE6sad1Jd+vX9fct2PZt3TN/KL1Ui6bm1L4PVcEYXmElVldN/?=
 =?us-ascii?Q?CveXhAjfBtjH3so2xTyQCDDPguMU2YSGPbvnoQ0eq3slZ07H?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9826ae27-0f79-498a-273b-08df5639f589
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:18:24.3070
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fWFg0N4EYHdNotk3f9GJUq6xhBNno6QS+ld+yXZADJnGBz675WZYb7rES0277HUs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4382
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E9F5E40012
X-Stat-Signature: y3wamhxn7pzh17c45hxs8adujh5yajac
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796851108-752921
X-HE-Meta: U2FsdGVkX18OQyG/olZ2i2IKD0g2KAOu8rEHTOTRP3BkcJKTCnve/j3QtLJhDCLCXbm6PVv9FA0uEX1bCxLYIL9Sq6f/sx/lmTzdhNyr4LkHqeFSqimQllWLeXTcpX9kFewonfjesBemN1qJyk9GRmKDqeYQamGemmLe1qm9xJ3JhcCb81Owwbn3cq/3ChRedANlrrRQrIX72G5Vaear9CYqO6eSToDh02vG0/kNR8RKSsnjyXyfdLAeHQsRre3mfyGjEjxejYnc+oFAet07MLOXxnlkOrLLkEIHUWxxmxfZBcoss5VUbialDzvoeM7IAdACREBuiEMxH9qqKVFuoOVImFS5ME4OmaeBSLKR+N9ZJYnBNP3pT/zolPvGv1Xz80fgTdeUXSGe8N7v9aCYyTenhRWlj2d826YFnxFn0gs3sBD+U216H5VzlB0cd0jknGLstFKr424UTkC6EiYXxcYpTJgmz3gQliOiuMys7um9Haq1hI2Ov/lgVNQ67PhNbZMOPi1fBz/ElAGQuxYKG9cizpzGsw8/QS8jZzv3789mTg9BcOGFPI70q1a0+k3zjGKQSaQXcV6wkXjVjUeyWqqVn4f1zlmz8X7v//RspZYo+BoyIOt366KD9g08OphUJA9a9fsX/sL4621Lenmuy2429LY7y9WKBlQv2/H5JbnZAsvoDa5A0StcOvYAtw+RQaHfHrVx1VUWCNbgVGCEhW6EtmrRrXSICrLJH9U36GnVeRNYdya2Ln7dBwhWi3KHEMLLMstAO3aTA+bAwPoZ3pYqPrQvKcpMWOoKMzEkKzs7A9Ahq5sVbGlF7W/NmTU7IQOsf+SBPxd6DVpM0/xjnwLZYKZzQy8dNrqW5JOcgWCUwFGnoyflYAfopmyNRQ0yGiS34EhCGj0BPU7PEmQLU8S4pUXmJ6TfrA4sOfChUy1Mze8Ia5JqOoQ8z/VB99OFafmV3DiPi5QsG9fllgc
 QHJWwhbs
 IQHJ3v1XgAoTDMoK4BX7s5gOIJW5iy77pOg6ozKw8z1GWoekQ/7wndc3/wBznz4oCLjquZGcI+SKVFZ+1rJMuuW2W6uDYoGpX0W5m1lNX8D1YS9czrBiGgk3ES1F/vDjzUoAKWJanWff61+U7rX2+d3XvCZ1RS6YAX/NI11yB5ADtuaHVnpMpDIsw9u3XPOzORAWgTK6OQwGSGw8th7LmqDy1iXmb1LIg79RmEJOr0ycjCryWMIcEhkQLF1WWOKeMVOE+Au5pVHZhp4aV0w8Hbum2NXwqIQjr8F/nuglTmzqsmW7YViZVhn+DqLNsUOZZ7ehivztFGtwgDCBM2xUnXVs3FBIlYHfxxdQtcaepGrtbQNruMhcwebuBluYj57XBrR3c3GAHDXAGJq8hq+WrRRa3/aI7geax2wUUx+SofKuOo7/c9wtzB8cmaHsWWWqEw1gDOZbdug5kqM99T1Q9aPfv25tCsDkWtXugI+7aCVHvg4d5ftz5Sfu21A/oVtZikL+87swhdJTU93kMcU8z7x0P/kSAID1BE6dGN98K1D5kqBQqzG6VXRgADBiQ79htalLvlgnq7pt/J7LpZ7OQUHKRj52BdBDPHReNE/Ka7I77QN2CWzt6lusMJzcZGPelEsOXgJwW2oNZQUXuDBVBzdV3QgEJ7pa2HcbnbE7t66tM8moX0zeen30KJSuGPuhfaa7r1vmQ/Vd390pFkf0fz7uc0KeBienIguetok6UrjfSvwZtda5OtuoxDtPg6F3t1u+zJVMTecqcLlqOh3jiMIFAsg==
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
>  mm/memremap.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi

