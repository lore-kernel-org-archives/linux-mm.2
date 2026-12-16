Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3572B606A6A6
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Zk4rlV12
Received: by kanga.kvack.org (Postfix)
	id 602E96B05E7; Wed, 16 Dec 2026 15:03:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D9E06B05E8; Wed, 16 Dec 2026 15:03:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47A426B05E9; Wed, 16 Dec 2026 15:03:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B3CCD6B05E8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:32 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 46627A8387
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:32 +0000 (UTC)
X-FDA: 85550921064.24.247B250
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011052.outbound.protection.outlook.com [40.107.208.52])
	by imf11.hostedemail.com (Postfix) with ESMTP id 52C2F40002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:29 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Zk4rlV12;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451409;
	b=uMoPvC9BCFYevAOHr7do5XurtFdK6xrbbiVISIs1A+qCVZ+/bUDHbkmhqYSKKCAiOIuuZX
	XFIHPCKmJVUa4R/sGK8ZUJ5NRaHqMbZsHbg06aeSFM2kV7X+hFV5vwidizFaVThtCSrXTf
	Yu3Yq8MkNjDs/B9IMBJM04eS6IfkI2w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451409;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pvZLivSZL+LA+bMQ2BOmweFC46F4+bYmxmMwUVQnfgM=;
	b=6CiMVPL2jgRMyQ8BnyiQ+IoPrWFyT3rkUaBhM93eZSb/CfO5IJxpyUhvlfYkRbG25pBqs0
	WgpeZtaEtYLDlPkEuPK/sHgaD3yhAtgriq2lQARttj36Z68HYU145ZqYIWltathfKT0+x4
	i+v5OJkzUB7T/MEs3grRXkH5BEMu6zE=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Zk4rlV12;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q91jwPEiaaicyj+y9n47o8jynsMuX3N3XDv+S2C+tkYbBhcC8El2QDKpsEw5Q/BegCVYLmlTE6fd64Cc81kOaqdQ9FZmdb3JDWUAkPJIA2YG3p9mflwyvAA8LCB7cJLgugq3fChyTAFjAxLzzwdiQUfVVUY7Oo7pS7Vli+IEJQXwnqJhw35GauRsAaKd6xyIEMdAgGA6/OMG8mpm6Bk9X/I1/ikJwdLetuKl2D0I6qCDnrcKxgkNkbaHbwh+0Vd8qrqr+RN0taYRl3J1jv8PN99/IqtZ7ylsl+8eYPvqQ+y0+fu6+rAsO5JU05LfwKQEt6tDtA2uDdoy9X4Ma+6X5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pvZLivSZL+LA+bMQ2BOmweFC46F4+bYmxmMwUVQnfgM=;
 b=rassegVpz0B6F0XgjwJQtrxJK1I3WfWF3J3G/pBpiQ/PJBIF9JTXAP3xku6gNpiUQhnw0g6xJNdgBB0MuxUCjgezVeR3GEapo8vKbIt4oo6wh67WugiZaGc/qSTDtxTvNkM+iVxq/m0KfI7AH9dXxjmGu08FKcso6DorfBTRKjIyQcjUYLRKrQoTgaap3oD8a4MMkqImml3dUAMcG5ON7JnsfLP4KBrBI3Gn/ereCH9zp0iHtUjER+7yjikzPiySbpULZoAGJy457aIFnNNBqLlRcawgaPmycJ+Io1kZqd6lj3qYa4KVF8N7AfRSoiQeFp3g1E6PDYAOxHaU4pRi2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pvZLivSZL+LA+bMQ2BOmweFC46F4+bYmxmMwUVQnfgM=;
 b=Zk4rlV12YnD4kcBIdA5DvA/gtrBKvcDS8/5Uwo/lzR6tK+zzrE1vYJcH4dBxrvgecNRUJP+BKpe2iTvTeu6PzjGWXsg1VAzi4Ocv/fndhx4pgX+UiyewxBqSjAWhT7GIholZqAWJ7EVeZV3SGwy8lRr4Ij9gH7K4GHSdhrNcre4JzBVVlGNJpqo20SjW8vIo1nm2cT14r6EUBI1lkNI2hq3V5oYOdQRop5anJlECOPKU9KKsQglzRV/iulc6acAQD6aowtgHTUNtWdOhK7YuwMFqw89etzi78wMzzXqrplsrruBHlN242jgkiqhFrzQexshhW9mpITwLKlAu/x3Vow==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:18 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:18 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:58 -0500
Subject: [PATCH for 7.6 07/26] lib/test_hmm: allocate folio instead of page
 when order is 0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-7-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>, 
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>, 
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>, 
 Usama Arif <usama.arif@linux.dev>, 
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BN9PR03CA0395.namprd03.prod.outlook.com
 (2603:10b6:408:111::10) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: 841002cf-6fea-4cac-208a-08df5bafa046
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ezeG6McO/Q8DX1TlO2VAZt/z0U7j0Yo8N01GFjjJ2e0drlpkzsa9dXNxLkq2FRq/ZKUp2GOcuXe7iGtxO0vV0ytPhkk8NXwCsNt2TDmBH/Ga3ywjMCE/wARJQNjEsTjINzf0l9JRfUUGlOEyD6vaPLFR8FgmZdyBsHbLBywc1BQa1n9u3HL44bSi50JrZGkNWGllYmLnMAnfVR2RDFD2I22TKjSDSD4wjvUhbwRKFUP0mUT99yAXr0uMq5GxTvHJUgGAQvOGBG/LuAvy5IBa6E1LSpKgLn//Ctfy8fA65UFScfS8kkvB5DTzHM9qz5gsxyyOGLcpropPfrQCbqvoZmIxtaXlwNSxIUzOW+G1EZ01D4ktfsHz3gD4i3ozzO+fYSbQG6D+8r3JpqJt/gpA+ygxN7WoohHwYbM9gFgsbvm6Sl7mYlNpxyT4BWs4PLvueXM8Vym2TT5l+gPIToJGI+c8UG1dM+CPJfNgglgeoVuUoD0aWfhy8HIRv6qYr2jgUQGBTHPPpAohWWpEm9G1vG7osSdhOZU7wD2ZfRKww2NVNS5ms3dhXrJ50k0SmrGm2461oK33chONDFchvAXZCz1nVaTcUBta06VnDEVvmbFMldouJE+8kCkIaVyyuLtzCB5JWGHwQZC2hsqqOdm6WsiFQ5J1uzni86IigorXFV0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bWZxNGVML3Arb0g4TERKYjVITXBBSDFpclFCVXQrYjZPUHd2NElxcmRwVGpG?=
 =?utf-8?B?SmhXQXVidU9FdlNyVFBmSFFXTzRIaklORndtTEFVODNqMzZKNFRSQjYxQ2Y1?=
 =?utf-8?B?YWJaYWh0bERGdnZ4VXc5UTQ0K1Uva0VxbnB3YkF5SWs0QmhDQ1ZHbHFiYlkx?=
 =?utf-8?B?MGp4UGw2RkUrZFNKNURBTjFHRGtYVmI0NFo5SG5kd2tUVjNSdWo5dXpFVGMv?=
 =?utf-8?B?R3lzRmFxZzVnMm5nZjBlNVkvdFdQQVAzOFc2dTFzU1lsdmdBcW1LNWYwVHEy?=
 =?utf-8?B?NHhWN05McWtTZld6eTRmVnpJNm1uQ3hLK2t4NGZYQzRleVhVYmwrWDRRaVFj?=
 =?utf-8?B?NFoxM3RDR29tWkUrV0ZVaXdKTjJoajB0aVlXcjRERlVlVmZjdEVlbGxrM1V0?=
 =?utf-8?B?NnJjelFNbFJMYzlLanFwODdLQm9CNjNKcUxUZHBHUmJrYk9TbHdGQUdQYzM3?=
 =?utf-8?B?TmNjb2dobnBJNDVlcDc2azkwbEhFTlZTTkdpYzJFKzZrTE1zM0tDTUdPTXYv?=
 =?utf-8?B?UTdTK29BUVZ1Rk81UDIzYzdlRmJBNlh1dXBPdi9ZSzU3WVJmZEEvWlB4Qmpz?=
 =?utf-8?B?eU15TG1zVHFWd3ZnVW1aMjVxKzgvc2dkdHpGTm9Ccm1LRnljVHhaZHZCUmpv?=
 =?utf-8?B?RCs5QXVxQnIyb3NlT3pCZUVteU14ZXhmbDRGZytzQ3AxR3liSlVHanNCVUpT?=
 =?utf-8?B?ZFN5bWtQMzAxQWI1emRXejlYSVR5dmd2YWtDTDRISzl3MUUyVzNTZHdadXNz?=
 =?utf-8?B?UWFEZUhuZTd6Snp4aGJGdTMwajRnOUV0NDY0ckZYazlEcVBLbmJuL1NIVDdN?=
 =?utf-8?B?UzRyMGZBLzVRd0YrbU82SE9YODdTcCtJaTlqN011VnF0SU5LYkZOdTEwem5Z?=
 =?utf-8?B?bkFmU0lwdVd6QkhLYW5vaHcwaFQyZTk2NmxKdGlaL2JXYTVIbkZjaG00WVZG?=
 =?utf-8?B?b2lmWVgzWVNKUEw0N0xTQmR4YjJNKzdTTTFiZ01EdlA4YjFqWUhBMlBjQjBJ?=
 =?utf-8?B?dWZqN1A5N3Ywd1R1UHhlWkE3Nm5uenNzOUxoUGhIVllkU3AzdkxxK2hJN0Rv?=
 =?utf-8?B?MnBZV3dockpleGR1eFVhajZXNHd5cDcrZGJLcWtadzdiQlBvT0VOR0JuSnY5?=
 =?utf-8?B?ZnNna0MwM0VVejNmQUJxZ2h5bkdzMXZYTlAwSkl6djZmTWpkOHdTdFF4YWdR?=
 =?utf-8?B?WW5TMmRob3ErYm5qSlM5YjhQZnpVZkhqQ25rQzk3cmVUL3A5eVo4MG53MVhV?=
 =?utf-8?B?WEdMRlAyZVlXREpmVUpmTFhPS2xlMjhJaUxFenRHbXFuMHl0UXpOVkhCSUZO?=
 =?utf-8?B?cGlJUzA5QmdpbVMzMllZRGl5L0N6d0lSRmlMOEJFS2hQRmRrcS8xMWQ3V1Jn?=
 =?utf-8?B?SC9vSWgwQTdNM0srSDlRV3RKTU4zeHBrQzZicXdSV2F5dmRZdDlqbFBLMzlx?=
 =?utf-8?B?b05EZDNndVZtUWVmblkranFZa0tMdzR6TW1Qcld3a0RwVWxTOThFczRRNmhH?=
 =?utf-8?B?SXFGbGcrWDE5TDN1NExuaGtkemdpQ3ZJa093WlZLWDVHa3VBZTk3OFN4bW10?=
 =?utf-8?B?QUtlWko1Z2xTY0RGQythS3k0Zkg5aUhkYUd2aktVbjRKUzk2d3plcnJwRjla?=
 =?utf-8?B?MHhJUnQ0ZVhEMERYMjhPL1hZQTVGRWViejFpdUNwSkxXOElYc2oxcVpOUlhW?=
 =?utf-8?B?K3lod1BXazJzS2FVNjI2ZVBtSyt4cGEwcytrWEl3ZEtDQ0VxOHdwUFJlbTcv?=
 =?utf-8?B?VjRGSzFUSUg1b1BoZjR1QVk2T3ZkTlFSQ3ZCd0x4bWlYdU9KOHd0WlJVN0l6?=
 =?utf-8?B?V3dmcXdoME9GdEoyQnZjM1dXSXduR1BXSDRvV2JHRzRFNDFaRnpyVjVoZGpG?=
 =?utf-8?B?UnAya2VhVUhVWExUdElKTHdMZ2E3SEpSUUtKWGRqc1lQV2F0Tlk4Tm50b0ZM?=
 =?utf-8?B?dG5ZNzViNHB0YS81Q1pEbDFxOVpESmkwbHkyZGJVcEpIcGtIak81eS9qd2xv?=
 =?utf-8?B?T3dYVklGd0NpQUxMREJXSkkyUnFPYnltUDhHM3FwVWUzSFdHbFVaYk15OHRS?=
 =?utf-8?B?ZksvZnVDQUpXMlloZ0QzaWZyK3pCYkJYMDRvZzNvS1JCRm8rdXVici9DY2xX?=
 =?utf-8?B?RVBNQ3RoRnZ2TGdpMk8vWmNkaFlCa2VPSXZScEtQZFlWS0tYVVY0WTRZSVNF?=
 =?utf-8?B?ajRHSGtaeHJpUEhKSXE4K3JNVTFpOS9idi84NUxCUDhvSGkrVWI1cnpvR0VC?=
 =?utf-8?B?WEJXQUg1QXhLZHB3cHdFeGZGcDdPTE1Iano2MkVXdWpPc2RNRnFqQmhWeDlo?=
 =?utf-8?Q?9Z8bw8Ky1B426o2Y/C?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 841002cf-6fea-4cac-208a-08df5bafa046
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:18.3222
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lLvZVoI6sXcYoF9n1EaK5hH21mHaEulu/Rvcx3WuQ5tiju6Joqpwt6f8qV+ZIf8J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 52C2F40002
X-Rspam-User:
X-Stat-Signature: it8qse19m5ddn1wmndxgbztyc9kiybfs
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797451409-802277
X-HE-Meta: U2FsdGVkX1+5uEBHZlFUXNLTZzmy5O1XLGFZ3YkG0m50K1xpp8O6pi6Bt/t45dr5c6eECnt5NtuS091xYkvxnJskMKKh7ZSfPDXFegt2kw33NBeD5LmcJ3TuxuS6QZ+Z/KiN1EG+kOrcYqYPBiAHVQk7whzCn7IXKDHPKQZWDhUuFMqSrXuSfah6OGuy7/pnnDR1NTxW2Xeb2GsMJWKp/ut9eVvyTqU4KPYHYyU87KwGxNksTvtl/5FBVgvAEF8vRqCT8sp99SKprbfQH4hVIibi4kOE7Hu5Tk7s7oLNkIRCbIq48IA4IzY6++Mw0IGYc5FbbIrhyC/0fx7Trs3QXCXm2ZjSWv8KOVi6oEa47S2NlRvIgr9zGVBf8Rx611VR9UYX+U0CyaGvStcv8+YQt8YFVz3K/3DkH6YeWnIK/ioKEvSn+rBsncUnoIH0DuTGwfw4PDCpDJZoicgjAgnfQO7u4hn5juqVbtuRamctBgzD0cxucLoraGQMdtbn6F6oAcyu0+m4KuqqcqcYLxPYWyD2NwYQJklxbec3QK/LsQsf0wd3XvBd7VvQIAOB7/z7TvPNmvCmnitOG8IZQXuITTgzk1qJEuHInaJ5maoObrGaMKkS5ywKmuiWrY8knmo8ZzQz0D34vTOrWp+XjdXM5hFypdiq2tw88l88ySVQcj2VtDMKP0IyKm0X7rBhJF5PSsfv5l/wFfrj4OuiE4X/SG96Qbcs0Lfw8+tSVlJWYbhtlGQft92rrYcfT3v4zmA25ESzV05TEgpPTpKuG2yFdMHGRcBnlojXRdi56e+PaDcvRxE2Fw7xhoQHeYBUbd4/9bxr8C19gkUFsUDzlsmgcrwHDXnUjrZmYSMlrfzbxVtFXLbo4sXfNaXCUlr7tjuEfF+gZM15qq3/pSlqVY5viN6UrnmYKVZmuhYRuDLXytahhy9M8/YDQlwxsbUqoPTLgTVeiFpCuvryQK2Utnc
 L7Hv6VkM
 k6TXpsHQI0w98b7tnIvc0tWWhYX3sE6wIkh/JsxbeSl/uUVvzoHY6uQnsxkubRs3s4uptCE9iejnB5+5m53j1g9APzxCtZaMZjQmeyKNQV/RBvhjpQCknE2AFUau6kpgvyWrBUfKOo5WI0GNmRlGSG1shiQORjWeIqTfhWsL/JSvglV+WBtlPfdLsMSzABskxIdAhnL7RUniSdrjnxZ4aC7LyPxeBZZybJuMeaPCEk8XfCxG3m+D73jF9wPNWG508kKaztPvWLU9/265PcBn07xuJIi+j5RjszSx23lR26O4ndRSEBOupbh9yXqan3BYjLhV72ZjfB4ZAHgOu7by6jNza5sKwIIqb4mYfPxerIMA6tsr1XrDPxwTr0BxLJ9jDj4+E5b7v3DhyNKbqFzNckuuM/YQ8zZvoW5esFEWthh+kDivDFUHjPXQL+/HIkmexZyIDWuUcOprxrkHbwNruPrfMPmGW/xNrSkfpeWpSvQdxIPjSRQovo39HVvWpaiu6QKJBXDpd18xcZ69k0RFxmkBKghGoykeRGSpIAKukClhzQN8GJrfV1Pd6yfbfjPtQPQy2PBw5Xh+h+ntDUmVE4eGF/4yctIgyMUne+++Lt3zUSNh38dVslXxlfq/zW0/KVKneLHziVQJpBq1zXk+5nhmrMcwQyo4vfg3/NJSJM3V29rbmFwL/P9C4X9kF03bENe/nmC/UJdEPdzBwg2DMlQC4StzijywxMwy7QDJfy4jcQwi1EtgtcBzN1vcKS04TiNLjENnmKh5fUrapICUEFFYAT3gNAJ4RJgFbIZivyvexWqE3wucyfxfAKX1QlaVfYzN0TqUtEiXLB6YhLnbpcsbgbQ6dCu2AH8K/0lK+myIK7BP4+vh1tgLsDDLusij97lPlSYOkyxBn9Da72okeSwYZ1lEl+KMjW+CFvYi+S/V+Pbmv93+OzAFnWA1x2oAOsGgY2Z+igeP4NxTWFSICpenYKfhJ
 cTikrCZW
 HjxjlETdinjV28vSyG1Er+psZ0nBgieOMYADEEzldREhz6YW3QPb5uk7gtqrrugo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Match high order allocations.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
To: Leon Romanovsky <leon@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-mm@kvack.org
---
 lib/test_hmm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 8ab6b3ea0e5f4..25ef6a25918ff 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -218,7 +218,8 @@ static void dmirror_device_evict_chunk(struct dmirror_chunk *chunk)
 			dpage = folio_page(folio_alloc(GFP_HIGHUSER_MOVABLE,
 					      order), 0);
 		} else {
-			dpage = alloc_page(GFP_HIGHUSER_MOVABLE | __GFP_NOFAIL);
+			dpage = folio_page(folio_alloc(GFP_HIGHUSER_MOVABLE | __GFP_NOFAIL,
+					      0), 0);
 			order = 0;
 		}
 

-- 
2.53.0


