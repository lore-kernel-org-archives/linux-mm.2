Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC14B606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UNEVi54c
Received: by kanga.kvack.org (Postfix)
	id E1B6A6B05B2; Wed,  2 Dec 2026 17:31:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCD606B05B3; Wed,  2 Dec 2026 17:31:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C953D6B05B6; Wed,  2 Dec 2026 17:31:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 50D206B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:31:39 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C926B140529
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:31:38 +0000 (UTC)
X-FDA: 85500491076.23.CBD9508
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010054.outbound.protection.outlook.com [52.101.193.54])
	by imf14.hostedemail.com (Postfix) with ESMTP id E9914100010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:31:35 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=UNEVi54c;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf14.hostedemail.com: domain of apopple@nvidia.com designates 52.101.193.54 as permitted sender) smtp.mailfrom=apopple@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796250696;
	b=BIjsDIfSMeKKIHLOtmBDRP5XiRfsHuL8n7WE1DKSLppmxkfFuF8G1LOLrtCR/GaVJfKcDj
	VsqPy/5J9EnWUBnoZi0p5h7uYqf/OCAYoArHfrA0z9BYU/9KdqZdWqHtyLkU88zEbYCDWP
	u24x50s+Q0d3YLbSB6bKpYWye3jG2f0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796250696;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v7Tfs6YStkUs854cqU9BstCnUQfnK0xU9mIZy90RGlE=;
	b=a9mEwNbkujq3mAE1PtilVj+KNcdaORXDW781FSzS/6IBEPy+HZWahWc6C2N86rPKET79K2
	tWw3FIdI0BtIOsThaAAu2IZco7kC7+FDibAVFH6iioq2UQ+OGoihAAL8PdcjNnUNsns2PB
	yxFBuUDccZVqAJcOTznpUNaUOkGmkE0=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=UNEVi54c;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf14.hostedemail.com: domain of apopple@nvidia.com designates 52.101.193.54 as permitted sender) smtp.mailfrom=apopple@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mKJegblisBx9uF+Rk83NTexV32AcZl/m8SXLTqLBc4eiG6Jq/iP9Ug7kAfdyXwAq4GuNhJJlJL3+CC1pxU4dN1pF1hCAXjzRDvp4DVETiPCh3Wwo+McTF46OO4VyuSQmcAWRjNG515opj8nk13Ase/sqi+R1DKWkUxETc6ecfP+MgvuPR2easRlZRu8snD4IETA8/czGMizXkrhl4Ti5SXD3JvXT3M6KIJPR4kKnm+luH6MYzmJlH22oKhUzlL76gaHtiUpMO2UltfVO9C8xh9CgT1Y/R6MDvEMlzhnn4Aey8YGPX26NbqrC8JoPFNFa8975rbbBay8ZV/q6U8oDZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v7Tfs6YStkUs854cqU9BstCnUQfnK0xU9mIZy90RGlE=;
 b=CBR4wDVDL10Shuai36I3+sEfU7Pwpc3fv6qgrc6UEhBDizcuTwJ0N3a2z9yxFlLMnr7WiVCzjKAdt52EjcGTY0+mJOrZ6ihk3slq0Oa45fuLQ6mA3J3vGa3fvuU8tXCXG+PaogZY7uajIbA98izb/yBtHTmd62fZ5Bj0iHzKqbbJJrPTZQDWqQS/F+RJ7jEyVl8MhyRoPeNHTva86/Xak5GNUGrI3lPfDoedUWtD48TJ+5/b/oBlQjDAkeX1XCgfULEetWOfX7iWvkRllB/duWHKFWAX1qMNxsyn20n1SvuvXx3JLdUVQZzRwUXFffL+C48RoJ1Ei6TENa5cgkiK8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v7Tfs6YStkUs854cqU9BstCnUQfnK0xU9mIZy90RGlE=;
 b=UNEVi54c2Qsp12GNMW/9amoEYdlJRrkD3b2tpdCTsOT1u5FqSNIEeDTuHX1Jh+baBZX6pGNr7EYLXm7yTq44TQb0Xg+5rbzYbPqI1n3VJVs4U2dj+o7Dwm9MNcAh5Uj6WxmgZ5Ud1kbut34z3VUyI06NWfLfq+sW3zczhHnUeDEyDeAL8Dc4kX2sI2IjvzBjo1rNc7bvkT7dI/9ZVzKh9qojsafHUxrTi3ZLqIxnjPb11vW2UR53bI+7m9XD2mc4k6ynFFuOztWGi4moqMYBq6+CaXo86HrFu8YDLo+cVYMb3WqcOp0BBLkGWv/nYsTTYuovJItw/Q74DDqHg4hqbg==
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS0PR12MB7583.namprd12.prod.outlook.com
 (2603:10b6:8:13f::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:31:14 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:31:14 +0000
Date: Thu, 3 Dec 2026 09:31:08 +1100
From: Alistair Popple <apopple@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 21/32] mm/migrate_device: mark folios leaving device
 memory dirty
Message-ID: <axCaCUNU1w8XComu@nvdebian.thelocal>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
 <aw-ZHVSvnUWE2zr9@nvdebian.thelocal>
 <2a677bfa-6800-4c83-a5dc-bc791cdbb24a@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2a677bfa-6800-4c83-a5dc-bc791cdbb24a@kernel.org>
X-ClientProxiedBy: SY5P282CA0031.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:206::6) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|DS0PR12MB7583:EE_
X-MS-Office365-Filtering-Correlation-Id: dbd3cd8c-94b6-4267-ad0a-08df50c3f93b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|4143699003|18002099003|22082099003|3023799007|56012099006|10067099003|11063799006|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	t591q6VoOnrOabouov5mJunloolRGE+qzx4zk9l7Y3+6EdyAdWP4AZcFHM6Hbdy87vBRTUxTEVD0JNLrSmUZAa3nKDR8eZBcQYB9a0i2qh5qlJ/X92mLkbmRI6D46ij8VxkEjsubfPNfWpLZhtHGoAWsiLsjmPENLLdkmJA/Q4TgnrooQcQMhlLkw5CBgZW+QBPOpA/AyuLCNcgMX28wk6qitzS3ZnpgpphuHqClYrqYK79rO3zeLxIzy3KU3QQR80XtUajNUBW+iXWh980n94lSUQ8pVa9zsA1MRcNMQCbMturnXlU9ccuov1Mk57xfBzhbn69P795Xk+YsxCdzX07JYlms3w73cFC1wrqZwMAPkw9Fl7YDoEu/HIRaj8ZKwZniDUrOdM+WlKWI+k85bKfy7Mbe9VNsFu+IxtqIq7C9BFzd9e7TkQcv+G6TsnR+KQ/gYk1zHM/Tkdq2wXAJjh8eqjepTRJrh+k7CsllEEnHKxdESrowvnhQxSnlBBBGSsQZdsLhyge1XDp6PKuDxyOOpghubKk9OxMdx0StABuyG2ENMXsvoYJuNHR682JHimyv93meo3vdzBVvdryH8TiBoRoT9JpioNnSxS9uv6ccDxlxzwFb/2EFILYeV0Dr++/jRysaOAVVIV05u7dP5AyQTgAvxdyHQnBcUISIjZ8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(4143699003)(18002099003)(22082099003)(3023799007)(56012099006)(10067099003)(11063799006)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zBWWM5SLuEm4ktICECWIkz75kkDgagwbL0FlXSFKVpMUmsX2RlhNSeX24vck?=
 =?us-ascii?Q?m6WkUc5qleGiT7t3E9r39dNjR921Z8OnX6S5+p63dYFuKL10ylGE2AIg+JvW?=
 =?us-ascii?Q?WGdspqiE3l31ttsEYrf+7w4jRu8bkpdZUdwY7JCLjXskwameTMdhI1HNAUKc?=
 =?us-ascii?Q?Q8cXtmaBW1mNpHXsHcXqBbuZB4I6Kgs7ehz76Uei77i+R5Z+aS7OKdPOmtUo?=
 =?us-ascii?Q?gnsp3TEumchbW63IPDUpIC0wd5uUWUMSIXXeBACK1j0W9SFYg9UUNG/aks6p?=
 =?us-ascii?Q?yxVQpEMy0NJ6M8RT2s7ADuRbDYxYsziJWPf6oVVhSc4olKqm93igKy+kAOI2?=
 =?us-ascii?Q?WPu8GsR4BUUFM79krCI4NoiK+G/0h8Iq4MJ3rWNS9jms++irJrZKxyOIKh1E?=
 =?us-ascii?Q?kxpaSnSQmSK5YgSkGmsZPsMTrZdIrwpyL6oC1z6uOBwJG0grptPVM4qnU3+N?=
 =?us-ascii?Q?xtd1SklbCT/iwW2NAeodbsVMUlQbqxiAD77Bhah0yoqmqH3Re+rbamhzTxc/?=
 =?us-ascii?Q?++kwCzWAXGyxf3mG7RrT7iOPYZkaW6/yxRB/1ETPwIVHs9m9SfWQWieybkP/?=
 =?us-ascii?Q?CNJrrvX4k4pQHgJNk+s21r9Xt6M/wa4OOQs/Fml6hW1MD1m2CxqBfoFz0eVQ?=
 =?us-ascii?Q?VE9jpRdtY8ocAcgH+0IehD3+7yieWDKXmIYr/I9jqwIvJm1Do+KVlCywZ7gd?=
 =?us-ascii?Q?VnginpAlbOFad+bKX4Pu6LJjzvvM2WDQkxam//Yq8igeX82TgMMs8JSwx8Zm?=
 =?us-ascii?Q?B+I2SuTEVl2wo7Ew6FcJvV3FsYs8iqDUcGXxQ5XMXtLo6cDon999UFcO1z27?=
 =?us-ascii?Q?4w5XI6C/YXqp9q9BwKfQGSTdODXS5Z9o4yleMZ08BFiy4aJ8sBFZKRzidGbp?=
 =?us-ascii?Q?Vm8YfxMgWTtjzf4c/ZOFLXPWVxg6rMGcfQO7n0RSA6+nR3lm3UtbB1sL276Y?=
 =?us-ascii?Q?3of3L8+NMYRTpdzVRfYBczoYBjtRL4OqU4+AauLOYOIw3sS4OmBT1l972Ikd?=
 =?us-ascii?Q?Yu4+g42P47WZBJm+4Vff+7ohkCVkFOA98oL/H50CEudb4FZifERwrdwcRW29?=
 =?us-ascii?Q?2iQ5gldY3Xxo0tqLVpXBo92ZwtbDxEpoAoXIbJbETpqGIc55MvRvbEEmhT7s?=
 =?us-ascii?Q?61DeS4FSv3i/CB/QYHzNlEQjm2BZXTOF3RsAriHWMbQEi/8Ucu5TFk8+4x48?=
 =?us-ascii?Q?3yJu54+NgKPrhCHJ5EjRHZMZL5R1JEvLs7ePEgzL+uRzLkmrYvAy39eIlRb1?=
 =?us-ascii?Q?8ItgoNIy/Komny3963SXWYkCp94UA9dWSnaeP+pjbpr6pzaNfOt3BGHe7F7X?=
 =?us-ascii?Q?+7kGMK0V/AdfnOcRrkpMqrfY3lYbXzjMEr5DYNkXhbnEc02Xj3AP+Ocq6Rgc?=
 =?us-ascii?Q?qiq4BoMOyPGcLe3Pb8LJq16cWX8j9xYnowlCZvn5MxEHBwokydg3/IspWM2a?=
 =?us-ascii?Q?DPMH8jrlJxEsCTCZw8LzaVMqWJeTSmbyQLHDSvcmd6+1yT5mcJ8VICa84Gos?=
 =?us-ascii?Q?7IHTRHdMD25koEYg68NkfpjQxvqxw8yzB4iZFFOYHfRjXgrwH8LwbzxaHSZh?=
 =?us-ascii?Q?HMap00VnM0AkhUnbDvostY0+nVw6L030C8NIR1NIPeTL6DcmElawefzcgb2Y?=
 =?us-ascii?Q?4defduPap0HcaA95gjsQi6BYUYVA6FMNY6hFBkbokWgRM6y8VKyaU6TVOR3a?=
 =?us-ascii?Q?MWqEkQqG8giwgrIexJVPRVQhs74sNhcJouNyNdw/Fs0QW93IKV0TNgpXsMQH?=
 =?us-ascii?Q?VMGx09kx/A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbd3cd8c-94b6-4267-ad0a-08df50c3f93b
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:31:14.2694
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n/JAkga4bxD9Ynyry9NRnSAIFYuUrPm2eR8yiwtMjKogjspO6IHT79D5vkF+9tmOhUbffTSPWPCXzTpQorzB5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7583
X-Stat-Signature: sq3i9sec6f85fi1dydkqc8z4ybx3k4yc
X-Rspamd-Queue-Id: E9914100010
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796250695-236518
X-HE-Meta: U2FsdGVkX18PLL0e9wW1NMCEM/IkSv7aO8AIu47Os+wKEE7qTEjoASZhrvcyWjphDUUaorlG5pJc0EFOJagOMtxnzshKRKLendOFKYKi82mP1nJ8OPzOjlbNisy2XmpTSrmeM2z89qJIkNs2anI7rPBVMXDVc2TS20gqrBFYvoHPsYrfacBniwsryQUKJzNYbI9jZ4eRBktRBgi4cGPTGs1yrJltB8s2P75YD6cgIhlBxElqYjtccHzgmO+pS3ZzZxjmpPbAVeDnZD6FWUFqe6gKnYtYmeZaOXo99agVRfdJe3FbKbhyiiZLOuPf7eP01XrkAUvxoaQ9AEsPJB3uQx31suGyDrhECuTTbsgqyuDA0sUycO54F8HCUsMZdFtaJFN+/zI/TaohM0K62rQ/vFg4zBdKYVsgau4vlSyfFrrgHZFlwAfMm3kyUcUET9stL61zNu3HYEOna08oLn66FQRzcKn9aRxiyuBJXgcy3Mulojlwp7sNTqZx3FvcnGfZHL1I2T2CQd2ytAf8vumRqF0yfNUpsXxi4dypfx03LQDDN7L5HFxIMh9jIWjEJIc47AoZUdUTEGp459xfZoA0FM6TjBYaUOzxk4b0c6W81SBjokyOM70HfPjx4KukewEuIHVnUR5K0F7cec+rUtZJijzYP68gZPAu7WPdSl/HGLm/GXZTWd4Os7NM3MGPkNRoWXuzOxhM4eBX+07pmBidWdB1P5qvd3/joYF9PwC9514E/6fN0QjoRB2v1RrKzsoXiNPe5ssyUX1DihVaG2Q6/QRfC6QZIluCjL/XN9crAYGYPaF0ThNcDDIHPCjbul4AnYLzJkEL4J9LNv3qYLKmqdjIFquDqTH1tF82VKwNSgvW5pjaSIcnC+f0VTJMxLX728NbRWNYcNMQYB4AD+L+cusjKfw5QXjBIEAmpsGgQ6HuNyoRHw5uyFwRiaL0OA8Gumdvak1LiaYtkPejQv3
 LHRiVbac
 NzFS8xU30WCP0B8P4NNTx+te1nKYVpQ/pCGAeksWfLKqdM9ht1RhLbmFjnAcH4Cbov3K3JL1edM/JzfuUiSUgv01lg9n/f5IcOpx3gfJ9RbXBa10+agsJFg4f1ijvKSWuoPIsn65EX0MKlRQoverrZSJD4STQufKKBARHOE6AdVtPEiWLtC834wfuu8iEuGJ9+6633Ql3/ssiiWW2qMzIvVqBdFywnZiSy0z+KQgsk4o4rWYMzfR/PM76CuNbM1GWpWeiXZcm6iP5gI6ffZ+9a3xv2kSQGMC9IVCjl5029gChERoavJi7+iF6ewACymv92Obuv16xnBwf3DVrPpA2Sn5d3G/c06VJlYHlmKtD+j8W/NIAzUqFA9er8LGDrB08w/XxGRvcWKSR75O+AuLvpOpv/k+VxsgIMjfWqX4b7UnAY5lXE4c6wiKpi35sWzltO5y0vkZmATl/zoLKSKjXmSmOjnyPt08gaImSGS8UYEFaBxU70r1NENGjRvsMndhzUc7Z7m90GWelpjWfPUcWJOum3WWrLKayZS+ZQittWwicIduyaW2/+HsQaphgsfYXYfabC4QxrlaOhyNrPk4mTycLYPW674iwMKGOCEZnHpLTm/1Xflu62kF8lGySMjCkS/jY20BykKEPWPMPqXytY2icDCVSP1nzRPTz5N8pp8hFHBB5peLEaRziuGPm0QX0sVKCqUzL/J0mdAks4C3LZYcTvXfrPvWvyh8fwXFrrROSkKcBE9aYvKae5sFv80ybyw12qfxLZ1fx4ba8pFlzFc6wLGsTN8RA4Adl902gtv3M5Gkro6qAk9jqQceZ5ed9Uw3pYMbABgPiMyc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-03 at 02:34 +1100, "David Hildenbrand (Arm)" <david@kernel.org> wrote...
> On 12/2/26 05:15, Alistair Popple wrote:
> > On 2026-11-29 at 21:06 +1100, "David Hildenbrand (Arm)" <david@kernel.org> wrote...
> >> Device-private page table entries are weird: they are non-present page
> >> table entries, and the device can write to the memory without the CPU
> >> noticing or the CPU page tables reflecting it.
> > 
> > However the device itself could know.
> 
> Right.
> 
> > 
> >> So there is no dirty bit on the PTE we could sync to the folio. And
> >> usually, nobody cares about the dirty bit for these folios, as these
> >> folios are not on the LRU. Device-coherent memory has the same problem:
> >> it is mapped through present PTEs, but the device writes through its own
> >> page tables and does not set the PTE dirty bit.
> >>
> >> There is one problem, though: when we migrate such a clean folio back
> >> to system RAM, the new folio will be clean, and will be mapped through
> >> clean PTEs.
> > 
> > Unless the driver marks it dirty before finalizing migration. So this could
> > be part of the driver contract - it has to copy a dirty flag into the folio if
> > the page might be dirty. Of course no driver I looked at actually does that, so
> > until such a driver comes along I think this fix is fine.
> 
> Yeah. But the question is also what it buys us. ZONE_DEVICE doesn't really need
> the dirty flag. It's only relevant once we move back to anon memory ... so any
> such change would need a proper motivation in why we should care.

Agreed. The only case I can think of is if the anon memory still existed in swap
and subsequently needed to be reclaimed. With this everything ever migrated to
ZONE_DEVICE would need to get written back. I doubt that's a common or important
use case though. If it was presumably someone would have noticed this bug sooner :-)

If we ever support migrating non-anon pages it could become more of an issue,
but that doesn't seem like something anyone wants either so I don't think we
should care.

 - Alistair

> Thanks a lot for the review!
> 
> -- 
> Cheers,
> 
> David

