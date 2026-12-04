Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F178A606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hgrPVPeg
Received: by kanga.kvack.org (Postfix)
	id 1CB5A6B05B4; Fri,  4 Dec 2026 10:58:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A2C96B05B8; Fri,  4 Dec 2026 10:58:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06A6A6B05B9; Fri,  4 Dec 2026 10:58:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8FA006B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:58:57 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 35339A04C9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:58:57 +0000 (UTC)
X-FDA: 85506759114.22.C398051
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011028.outbound.protection.outlook.com [52.101.57.28])
	by imf16.hostedemail.com (Postfix) with ESMTP id 59D2D18000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:58:54 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=hgrPVPeg;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf16.hostedemail.com: domain of ynorov@nvidia.com designates 52.101.57.28 as permitted sender) smtp.mailfrom=ynorov@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796399934;
	b=SNIqa4dbQedGqRSdQIfzTNYxSDvebsv66RTjzGKgbhUSk1OXBBz/OsAeKOlSm2QKWV/7GZ
	APbZsZJdCK+98vQfxvIoP+KPZNVed4ACfdQrg6CLKisF8zTPhCVComUchkNOfF5i2WtCE7
	MwE3QmmBb213eVkn2u8qkq9aMxNMg2g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796399934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mZCbKpazGT9yKUj3hDXP9ZQhLX1LcywrTAM92jhITAs=;
	b=hWo9o3snTJDFs4H2jgnelD5TK7k2R/rXlDxlFNgPt6zGTHRkkQNueRdvOmAmiRs5gsdu/3
	22NTYjvUlI/OwnJrMvFU9EImQIVssAMy4QO8kTNm2rsDiRgniDny7E/YjDjDKvCVIU7pFy
	5zZFlglAeA6sWVRzdbBhOvkZSBxQ8ZM=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=hgrPVPeg;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf16.hostedemail.com: domain of ynorov@nvidia.com designates 52.101.57.28 as permitted sender) smtp.mailfrom=ynorov@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pt52+jJ/s6NKCBLee5jcEZx9HlnGBq9SNcFd2mQcv1souXdQskSyVAZTphCaaloB/laouNmqzx1+Q63jwnJzg6LBHbNHMSCHdhkveQQL1ZlNURtSCZnUo81uywYZnhsPCxhtTQlajQfsC0GNUS3ZODU6QpWm+Tq862bTa8js2mlXTdiexqzMEFEvU9gXGoeyn9DOAAnFKDBTzVF9UbkxOQO85pKpoGz98pFFqbxKdL+dcHNKQRU0iIszBratAfMfLYk7Sc0dhrXHiKfgpuGgpVvRrBlz1JOszcX/5E/tih+9nJC+6imksD6KH0hSQwdlzxEGSl17U4m6W14KR2f4+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mZCbKpazGT9yKUj3hDXP9ZQhLX1LcywrTAM92jhITAs=;
 b=IZfHzecC8ig8lRsk4qfKBhjWQp4fF4n5MPAp+QtFnyNOipnGQORABTlr7RkKUO9KrpVFSeXAAFg5zT1DmAOLkqr22XngBT09M4YDsR+lvQcT4KHKpsjKiS3BpJxqxpy+CaDEzgy+deAA1mGwDHvbUPhuU+z/NsZknD/0pokHMbSbNzVKBOCsKXK1hJAEhG/WeXAuSPSrtOBRsB9IyEa1iKgxvXdeJDfMq2lgRmMkNUsrdsRZvfKrrB0zlfwgT+/H8gB5PP8yZzQ+CKtBxmfhVuJPaUekL49IoaPRhW8HX3D1qaz2keldA2FPMgjuj2V6HQWeAxEBh9zc2XTzLJHHBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mZCbKpazGT9yKUj3hDXP9ZQhLX1LcywrTAM92jhITAs=;
 b=hgrPVPegPR5pOSfYKwEd/AgOPzxq1e4EJUrpwAcpGGYYSWOjt3FLGQ5QWvaj3eybmsBFFsRhv26wMfKNn6pSboh1hvqK+DZP9LnNA6caIo963ZKgWhd+bJndMO1ZwEWhdswxcNGxmAFxb3LTRB73wutk/oJXIfEVtk1wGcdg83lqqcjjiXzR30d8gEHUAf5t9u8L2Lo8jOmHpr6rovYm8R08FzTK9oDrrxC1T+dZvG9BQCBEBn+7mA74LIWgRoHWwd3OoKVkyn4Dey5Z3dioLZ7dM24F4iYr586AZYA8/C5ik4txykxzRb5VwkaNM2hoNxfKd5p0a/iXSEIl9w5y2Q==
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by MN0PR12MB6102.namprd12.prod.outlook.com (2603:10b6:208:3ca::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 15:58:47 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 15:58:47 +0000
Date: Fri, 4 Dec 2026 10:58:44 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	"Liam R. Howlett" <liam@infradead.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 11/11] nodemask: add cpumask-style operation size bounds
Message-ID: <axLjHvU2UAmjseM4@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
 <179606877701.412063.14508847057119050581.b4-reply@b4>
 <aw9f3BAkEtF3-4TF@yury>
 <179635540504.2841792.2005044088717378533.b4-reply@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179635540504.2841792.2005044088717378533.b4-reply@b4>
X-ClientProxiedBy: SJ0PR03CA0092.namprd03.prod.outlook.com
 (2603:10b6:a03:333::7) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|MN0PR12MB6102:EE_
X-MS-Office365-Filtering-Correlation-Id: 98c4b468-67a9-428e-2608-08df521f7acc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|10070799003|11063799006|5023799004|4143699003|6133799003|261009223027099003|18002099003|22082099003|261026135527099003|10067099003|56012099006|261028144727099003|261102123227099003|261102130727099003|261026140227099003|261021123027099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	+Ja+Rz818bkv82Od3xaPhtTyBWreL9FYIQZrppe/MLgOdqIDWRbJbuGxgwLDtFsGtH7+gPfU8yuPQBhRetYAJMQ0fIi7xMAXh8qvKvGsQrrMnt5bKAsVN3Y5H5OhsHW9uLJLbxMxzhrvWkOzzb2TbdeaPwTESTdRpLezDWMA2Km4EjBj5tOabmxeYHKqCevITHGBR2t7rHhGHEoAnKPp1U8cZTaLhuFo1gXIhLFrKt2Ho1Wv72iQ0fsOCXvEkIwwdK2RwIDHwQTSOK0RHjVk7fVghpeXt+/ILi0oCQ6wDlWXueuiWJJ5uqIACym292PzTznqHNtcFBdhpC/fjyDmTJckntlEXlAa28UWIr1g7xty7xe/7028LK52a73d7UK+i3n/iEaDslRTP0ROtvZYbtbXPVCDdcPLpdIf+mfHmeAXXOfN7AGJWT1GtA32Te/c0Ym8SxTwuYe3H77OoCommQLxY1ncUitLJRMkW1TayLEOuBQZp3EgPorIN0hpWe9aHO31CEiN/MMM8ysuQaOiud9Q/6B9VBZ3y0N1HfrRjMQ0aHc494cDED5+dpvL4Xsq+JvYgE5//EUNVzg/TApjWSrCkKX5DAl1qvxo5usBW04NVfLmiccMZ3uDVlgHFWoLBvKwkCR2Usr70VxXo8bS0FfA6rL5PxdVpM/YtCBTM2U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(10070799003)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261026135527099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261102130727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?z4XvD4HGmoXjrNPa/Jbux9tUNDL0+korq82qO2zLeSjfETKqxuM5++992zeG?=
 =?us-ascii?Q?VTWSLoDztCdVNdquPv/5SWHUEStD4cvuQf0v6rTZ0b1dVB6uUFcAbiFKeZk/?=
 =?us-ascii?Q?2h4vsw5KlcgLdZ6AxAzj5etk6R+ZjxZUC/PEzq48MWedCrWFAvJ9dW8ZS8RI?=
 =?us-ascii?Q?pc8/b6pKPuDwUPOY/CdYRHzHdMDYjJyuRC7j5uOcuBbU2M6/lFHnnjGSPGg5?=
 =?us-ascii?Q?lrdyyXFsbxjs3dH0cUgm3eKOAlrx3VehbZKBBAKc1f2FOxoS05bSQ3kgSjjN?=
 =?us-ascii?Q?91jO0ZN0USw8HX6euDyIXd72iu9X6DAK2xnfjSmCeiyV9+didhabqJbmlaRu?=
 =?us-ascii?Q?FkkX4H0yfuBLo2umiZw9LvXK+6lh5VOgFBqEeYtlJisusQcnlopFEg+kvdDL?=
 =?us-ascii?Q?ZRIB2ACqzR7cfjmS51BNAP8EDh1k236sEjnahIpfWJ0u8XvDtRBgN63drvM9?=
 =?us-ascii?Q?NpRei8qVDwFRE5nI2DiTK0Jhc4A0i5znk5sqfXMPBEaHHoEA6Kk9bA1+MBtW?=
 =?us-ascii?Q?2Yi2TalAs5flIwQQQbq4/jLnPzyOe71W7IY8kERKnHeS06Bklye+lZJ8Z8/5?=
 =?us-ascii?Q?p3eM3dhkCmFuEmPknCXwlV1wPhA8lRTZBVp84tQHy0/Ls16WdLkKbNP24By7?=
 =?us-ascii?Q?uYBh3Hzjv473OqWoPrjiN1h22lDE6/2VutcQi6yWRFrDI8XrQ/H3OgX7qw5W?=
 =?us-ascii?Q?EGIhDs2cwq/H8SaEp/pQK5gM2H53U4guJFoQtEUtLAQMl4oHbEJrUFmhMj7q?=
 =?us-ascii?Q?ctHHKFxde3k1uz7eTfxJwf0qx/uXjbGHPfdHHb5Gt1gpjBrIJ983ue3ItKb3?=
 =?us-ascii?Q?8GJC6E9UoZK+3JA//EZ/OyL9Mzfvju1FanyGurMSeZpPGXzmstJltVyLpliR?=
 =?us-ascii?Q?Rbbt6Jod3CCWKews1LZLxSWgtwfma5ROip/EGW0exFoaScwoFI2A6iVkp40f?=
 =?us-ascii?Q?hqAnzK4tnHwXNSijA0ddZgpsb4Btd7A7TkXr97pR0BJa0MlvYFZ3QEhN/vh5?=
 =?us-ascii?Q?LJmNLtHQcu0BkR3dPMjWLSjh0rkWgXEtBjKXhzzS4zJ/5ZK6GCUD4kNcbl69?=
 =?us-ascii?Q?wEV+j0B9tvCcs1MvIo33uslLu36cObjX+WTIcLBqEzKegtIZ9gKk/nIZ4nVt?=
 =?us-ascii?Q?lYeM5QY6WOw2B5g4PdufkJdS7gK9GDafsHpZHHBOW7+elZBOgoDTlqZuu3tN?=
 =?us-ascii?Q?KhY1NplIbLhO2k49QrCaHfuidvZ0+RlcqseV9dboXfI/den6kMNCTyLo+9oz?=
 =?us-ascii?Q?hI/NrwywrWYAGPgfxANWiaA7xoY8oTGmJ0RCHPxxATi92JlYRIHq9WB3u3js?=
 =?us-ascii?Q?8gNDejw4GaBu7KIowkSM1N6zoTsDrJAfYnbU/TQrL/eTbrLK4pwQP0QJcYmS?=
 =?us-ascii?Q?Gf+BZDBUOvfdPmw+Zi5NjvTwybYeB7ft+WZIm5mvhkyy8yDI3tdVjK+ydWOH?=
 =?us-ascii?Q?/JrE/4AOIV3lT2BGYqXnouNeEeqlkyRSa+/JwT1xFx9cyq9fHRlEPx73u/Xy?=
 =?us-ascii?Q?g+mYswGKz7Ir3AJGkPCcLeS74oCvdg1R1P1YljjCGw96dHw7cupWSCibfkxB?=
 =?us-ascii?Q?cyMUrcYs1azDI/B9tgDOAdPbXWUtKkR6M4fOfYYEgPEyoEAxWP7Gz3Rbr+Kz?=
 =?us-ascii?Q?SwYVKyfk17BZEJbPDI6h5A8W33zzYpUa85GwoGL02Dl5+b4t6g4Yg74DUDSX?=
 =?us-ascii?Q?Zt3tKlaOAo81+EHdCLmlta0II7rHgg/R1Ai6izbIaQoC1ygN0/P09iHVB9eb?=
 =?us-ascii?Q?PKugM3BvLFcmOT5L4u8xXFw7XLRAiQLJANFGNaW0V3B77ThLUNr9?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 98c4b468-67a9-428e-2608-08df521f7acc
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:58:47.1791
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fLXM6Uvxwk+ZSpsll07TV70m/C9Qo8AZ2UmeffSM8IUzj+PJr4ZbcOfSz6PQF28ZW4Gizsz25pVPbzb+HyTSrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6102
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 59D2D18000E
X-Stat-Signature: 6ded5q4txyidd8c7gn8ercspny1pie1h
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796399934-644577
X-HE-Meta: U2FsdGVkX18BsxIa9qOIYaRzzHWuGzTP9ekgAZGPUKTiliye8UvFmvWUHXsraD5jm1ZBCSmPSTNHIBQ6zk7xo+j8NIxWZjh9IB4B32NTJ/eXyxnLX7B+OYzjNICMFsX/obtRvW5hPRkiGzfKbWPruLHHh0cBth+cr8cr2xPDWixpeAj8BD39DxftUWB4vgE1Y4mVag5syNQV/6tO5+lpLtZoOI3Qa1B4YtpiagpSt2kF9qp7D/SvNHrwjKW9YDgo46I7C6gTphB7bLW2Kw0kyIC0IA4+Mp83I9uA9lDaSeGT3+XUR1zYIwuUmk9mfGeVDUxxTUJ/OgnrmU5Grm9rOQxm0GM5SwXXlxCllIbqcoGMztrS7VRfHbZ+vB/jiPlKfCSZN38vJneXTEQoLRbiQPV8nz24EO7qvUCHdMNfG0h9DComGI7dPErkG+dbAbnNUwuAde18TDUn9c5bvLMqRvLTzrf11JviNZBUlmDqpNtZsvFIz8FuhbkCCCCAgZMVF8ns4/qEGShagDwIhqw2gu9qql+jQ5a/OylaoBuU8+j/xmP1e71mZ3TM7wR5CzzFgOVx3WikPV4X7tfprBeCGk1Xp6FC1JJUiXhkfxMnutp3zJ2y+SmG70baMcexz9r5Gy9U0DuzI0x0kqP1b58lZqfSnTiaTyJYUIc7YsL6ZWnmztRYxSDJdZ3vZks9kpectTHXrX0BD5Z0BBK9Z3BFFGF64/RyI49jhEcGI4/2o+6uKtTbFcHCT9PRIVk3ki3kpyFeuqCAlo/kB7w3Xk60xOKZlA3IHhcIiTEiljd1pfktvjQbr+7T/0UfrWHQkNNEM/+oQzZi6M5RIuLkEk+ui4I0kj/KhOq2Gc1Gn0KhvKtlfI5FbvPBkGNpFQk78RyQAB0l+reQ0YKxA8mvJmHAiBD0lRWjaJZBw5QKN2uqURSSS0Hkc+SDcgLwtSXM83HehPfYKNVEoJ4hkBcLZy/
 5JZ5kVOU
 41V5OxaeCd/GCRuEhRiSRbvz3VBHKDn3ZSApgZU3XlnmsErNU7SMfiMkBSyEkA/62N8KAe857615riWJglN1c+wdxpPiIAQ3n0y8uUh4VJ15PSu8lO6R/mW/z4XawJKO5tin+GlJtrHdtU/1oDmzumg5Px4Y6GYqbehL1vlsY3sOlaXGi+eSBUtIgGFL1Yp6Q8RWWU9JGudBFDtsLC7NvL1icfadJD8OuzqII6TIWbcfuvNIW56ME9eY5A40QPX3S+0MOW6vtFGhjQpyt3kdXKrL1SfKByCqvZcsKaaCZi7LwAzuvRiHBzWqNkBZ2usizMV0+JC+3/3rey72px2wAr2+FXjejy79NJXzgmBO//SUGV/s2HI1zEtT4tAtr8rZlVRLF1jxlQ5Y6ztj8FKt5zbV42ctPko/Il265AJu7wvcjyXrw79MJht/B4zfua9znVZyxh7PLzFgt45guwy9ZDAG/gctoyFp3dIBvDRuNXSlGS0QaslWHXpToXW44Hyw+U3idsX5BoMyXMyoNa5h0SnFTXDgtmLi/y+fUMAK9xwy83XM3nKTJ4OKkkYRZfC3xHYluhGnBBWdfXX5sZIE6DLHVnWy9r22R1zEtS08peiVntV0hP2L4r5IhFYB7yHfb/CtZ6VSba5IrppVsGj3y8FoPC73PIjlUPmoUQoCYRcqZfIWkt3Z79l9IdcE1bmEtuOmWO74/o6P+y5JC+yW03Gav532K7d0AUAFU6KrbZdOIQNkEjK2KDDpCT50tyssM0dlqHzhtWqTUKs8BXhcwsf0KOk5Dyok3UkJ1l/r12k+HSlD4b10wPnBk1xDbERBM3yKQEfp49x4W/YM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:36:45PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-01 19:01 -0500, Yury Norov wrote:
> > > This breaks cpuset.mems :
> > > 
> > > 2 node host - {0,1}
> > > 
> > > echo 0-3:1/4 > cpuset.mems 
> > > before: succeeds - result: {0}
> > > now: ERANGE
> > 
> > Here user explicitly refers non-existing nodes 2 and 3. So, as for the
> > patch #3, it's unclear, do we erroneously accept the invalid input? 
> >
> 
> You assume they're non-existing.  They're not presently hotplugged.
> 
> cpuset.mems can contain valid but empty nodes, and this is allowed.

Not sure I understand... Unplugging a node doesn't change nr_node_ids.
It is defined as last possible node ID plus 1.

Even if your topology has 4 possible nodes "0-1,4-5", the nr_node_ids
would be 6 in this example. (Notice, there's no real example of
non-dense node_possible_map.) That wouldn't change if you unplug
any node. In fact, nr_node_ids should be declared as ro_after_init to
highlight it.

> > Any example with explicit boundaries is vulnerable. The above 0-3:1/4
> > would work fine for 2-node machine with MAX_NUMNODES == 1024. But if I
> > will recompile my kernel with MAX_NUMNODES == 2, it will return ERANGE.
> > It already happens on master, and nobody complains. 
> > 
> > > echo 0-1:1/_ > cpuset.mems
> > > before: succeeds - result: {0}
> > > now: {0,1}
> > 
> > Did you mean 0-1:1/N? 
> > 
> > I'm one of those who invented that N notation, and I'm pretty
> > confident that "2 nodes and 0-1:1/N" simply means all node".
> >
> 
> Before the patch, cpuset.mems parsed range endpoints against
> MAX_NUMNODES, then checked which nodes the pattern actually selected.
> 
> After the patch, it rejects anything in [nr_node_ids, MAX_NUMNODES)
> before applying the pattern.
> 
> For example MAX_NUMNODES=1024 and nr_node_ids=2, 0-3:1/4 used to succeed
> and selected only {0}.  Now it fails with ERANGE because the endpoint on
> the range is 3.

This is another example: nr_node_ids=2, 0-3:1/4 and MAX_NUMNODES == 2 or 3. 
It would fail with ERANGE on master just as well, and this configuration
makes more sense than 1K MAX_NUMNODES.

From user perspective, MAX_NUMNODES is a random non-exported parameter.
It's unsafe to assume that it wold have any specific number on any
particular kernel. The only portable way to avoid ERANGE is checking
 /sys/devices/system/node/possible and /proc/<pid>/status:Mems_allowed

> Maybe we want that, maybe we don't.  We should be open about the change.
> 
> Another scan, this can also affect the tmpfs mpol= mount option.

mpol_parse_str() already requires every listed node to belong to
node_states[N_MEMORY]. It seems like both mpol=bind and relative are
first checked against N_MEMORY before doing mapping.

I'll check carefully on it.
 
> At the very least, please note this in the changelog and make it
> obvious. I will likely test this all a bit further.

Yes, I'll mention that, and update the documentation.

> > I asked AI to find an example of using N in the group part of nodelist
> > description, and it found nothing deployed. I asked to check all distros
> > and major apps that would immediately observe this switch to runtime
> > nr_node_ids, and it found nothing again.
> >
> 
> "clanker says this breaks nothing in distro code" is not good evidence
> because we don't know else is using these interfaces.
> 
> It's good data, but not itself an argument to go forcefully changing the
> ABI without discussion.
> 
> I'm otherwise ok with the overall direction of this, I just don't want
> to overlook these rough edges.

We've got our own judgment, clanker's opinion, then -next, then 2 month of
RCs, and almost a year on master before this change gets to major distros.
We can revert or fix any regression anytime during deployment cycle.

