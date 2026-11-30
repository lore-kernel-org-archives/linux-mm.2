Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD8BD606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YyRpPwKh
Received: by kanga.kvack.org (Postfix)
	id E24EF6B05B1; Mon, 30 Nov 2026 11:30:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFC6D6B05B8; Mon, 30 Nov 2026 11:30:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC43C6B05BA; Mon, 30 Nov 2026 11:30:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A6D6A6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:30:18 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3E047160B2D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:30:18 +0000 (UTC)
X-FDA: 85492322916.04.C607162
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011024.outbound.protection.outlook.com [52.101.57.24])
	by imf13.hostedemail.com (Postfix) with ESMTP id 994992000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:30:14 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=YyRpPwKh;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf13.hostedemail.com: domain of ynorov@nvidia.com designates 52.101.57.24 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796056214;
	b=qF7TlPf/eoNZOVW+TwXDllzpfHAwWkQihtRCx/gZ/J430gBiX7zZV8JxSyEWSbZuMJ4UNm
	xw4AVqwyqRrsCqu/4BSoblk9FZtde3y1hji6X4qvojj+g6ILPFslYjB45n7n/yu8J/cxQZ
	0f7RSl9nDtVvT0/N3gXS2ragLpUHuRM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796056214;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0EiAFpQbif0CcsBgoXle2tBqSqHfsEdycCj33NqUiDs=;
	b=70A15gC3ArT/Tn91q7X85v4hrSA7eAkX/BhzUIt4SKz4eUSc32Vh0SsJBe0yyxu59I4oDS
	ihnFnEFyhb+G75DYpzOq1NiBL3DSqDoEznyKvJZXFsSpXpRWp+HxgMcBm5EO0yvFVCSNrl
	35cxnE6lMGfQqD9S3NscOm5KvAY6gd8=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=YyRpPwKh;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf13.hostedemail.com: domain of ynorov@nvidia.com designates 52.101.57.24 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jVZ2+UAcjVhupSB3uhlvXf22FI21NZTMrBmP+BqLTWVf0ewH8EJC8bdKzsWKOClBgWnaM9XhnpbguhYlmVRjfGM95u5/JnF74JJDNRaHt90ZfN8gfeYmGJa2fY3HqEHFajl8m2gqPFFNnjouCYi/MlWuWSZouCj3x7e3akZ9r/3Wzo2+f4r/8KTB+bPopHWiM0UY3RdbOoBm3g/+03LZaDcSFD9Gq9Mv3U8a399hlTu/roK3a29VeHrVZRdvdCiLja4Sn5jubVxR126v0aNGR2yM/QUbZeOc+c5V+XWhWGyYhhOwSmoVL4+FAEZH7BszI4nLvpnHNJKEo9H6HW70pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0EiAFpQbif0CcsBgoXle2tBqSqHfsEdycCj33NqUiDs=;
 b=bMKGga6BrwgsMIEDrcYB8uy3KdDVB0kKhC21B0dPNZHim2IWmTeboFT9T/WK0GtDg3/ao4vahbcqBu4s0RhLTy/Q6wrxkWBybXlVX7CKKxh7hb39sCmMIjtr64cOD6SkNAjE4W0rD7N3HrB2VMRa81nRRYUUjYO3ZkrqKn2MB53ThDzj+KSZ3PtpT0w0n+aFarGjwsM9GkgorFllwOGwsBbpzniw0xqWbQQezV8+SYBVJiqaUmS7fR/mvjO0VkyMck4rffY1GlaiAIiTuYZsp1m/fTYQAmnW4BIGE/s2t4Gau/rKOzElUw5WZE6oVzWnV2xeMz0datmoasFvx+w3ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0EiAFpQbif0CcsBgoXle2tBqSqHfsEdycCj33NqUiDs=;
 b=YyRpPwKhKnf5Vf5NJDGR/rs/pRFYjwrbPhGfrfmFsy7RwBXAeDGqDar8urm+cayQcc7p/2CjKfe8ME1IZery7I8skUKJqORNUPuqA8z0QSf96TSb6cxvl3qBEWijH334wwHDM9YYWRFCZvlx1BvVZ4B98dCS6rR7Da5mKKZu4DeVGCdHC9Xr+NAg6foFX76QUnWfmnjFejjYUT4DyAm5rv7cGl8c9wgZDCexbuhrFQAIPRlqdCtkgbrHdBKu3HqWf5sxm2rVm2YTgF7g9nmY6LrwBINEaCiqAQ1eNFrN9DkRFwfN002opcDblgAFpuf/5ogdK0FGK73XK5WpBYXjAQ==
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SJ2PR12MB8805.namprd12.prod.outlook.com (2603:10b6:a03:4d0::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:30:06 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:30:05 +0000
Date: Mon, 30 Nov 2026 11:30:02 -0500
From: Yury Norov <ynorov@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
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
	linux-trace-kernel@vger.kernel.org,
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
Subject: Re: [PATCH 10/11] sched/numa: bound cpuset trace masks by nr_node_ids
Message-ID: <aw2kivt32qCDRpof@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-11-ynorov@nvidia.com>
 <sashiko-outbox-239132@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-239132@kernel.org>
X-ClientProxiedBy: SJ0PR03CA0023.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::28) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|SJ2PR12MB8805:EE_
X-MS-Office365-Filtering-Correlation-Id: f3ec09b6-491f-4ec9-b066-08df4eff30d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|10070799003|4143699003|6133799003|18002099003|22082099003|11063799006|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	Yp2jolGYzBiyfILuAPOsyVEoSL9DIRV/Juq/Bce8lOa64Thqk08Niin17B+kJBALfAGXnUP+GSAopMap1WEM9UdKINqPGPLJujNrGLi4Qa+905427D3ANIM9PORrZSbmqM+oKR+RmI4P9sGjKBhubzXdBBsN6bVgoMc1/xZvu/brZ+CmKvt1DPKw06dyuowo6ecSKTPJF4p2/qgESuzt7rWgZz6RQlBg3hQzWF7qXwYdPaNd0+joBtASjP93f7Ci9IIECcfLrfeynzyreDF07Aen8FHuMIBFLxGhDKwJU/wdQH5w/udZKZT7JujvuJ/qrlfqp7iNKMzz3oXhn+VoWRi2vVEQCARuamrRvjPD/uHjdl840a1dQU6rUqZSBCqr+E5N+ChutyfEehH6jVlVjQcB6cfVAgJjvpQQuQ+tMGSiiWB7Oy5aTZ4oo51EWrL7ZMg+qVhUVMNeNGIqeY+H9zzTMq9JdeksZA2h9dCGTZXfZXDDOOPsVVFd8UfhoJQpe8u53SKlfg/JeWVYXs4wBolfB1g00Cj1YaNTVkQQxm21zEGPlBewtyxR8Fcqs8pwkpgN72s84N+jl+zCEziRCyPWGv1/Z8jNXUrkCxhjmoJ5ZaArAGpXQ7h3cGStcRzORkwDGw9Ywe+d8CtdfVazqhPksr3f/sfUkfcBToV8T64=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(10070799003)(4143699003)(6133799003)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?n9kNnaohO7CSG9DOdwV1x6YwEZxt8xEt/rdwEHZW22Ifiepa8hI7eeTHR79r?=
 =?us-ascii?Q?TczZAw4avADXJUdXSe9SuIQ4ZbhX233Ahx1h/LJeOWHTk+A5xOu9Ezjuihha?=
 =?us-ascii?Q?E2B62K69gwoib9cRefJIYIkEZEyuqLaWkovZhE6Xby39wL2/PdN2lX6mMQqy?=
 =?us-ascii?Q?Zq6O/G+PZj667G8cWbZwWapy+OjC0DETTa+bvUMT3nAw3jlnZlpY1y0N9Ygy?=
 =?us-ascii?Q?cj+VieAXnHvcowjuiaIrG6bvMdgBfHmJRruq8jJVcPcrYkINkKQaCkzcmAp/?=
 =?us-ascii?Q?0AKLDD4Z1PF6JEBzrUYiHzvAZH/rRJHSB09Qx87C71m/Omj79asIc5Z2PAx0?=
 =?us-ascii?Q?kvpHEBPst7pgZ4QOpscvhL0aV1accmi82WV4uy78tQUfXTpMIC/6U8iW4D7K?=
 =?us-ascii?Q?Vcv3sDeUyHwb1l5tPDcEypqYF/1OhizQ7cE5G2M9hHCBv/UNfZpldJ+8Dh6L?=
 =?us-ascii?Q?b+3C5IAQYN1C3iDFYeCO2CBh7G/jmo3Hl1VuZbHblm7Ro3Ew8D6T64Q3rqil?=
 =?us-ascii?Q?bY/HcGAgcMygR/s5cAs+oTsoy+lkChwtucZjvyo99f2zmt6dpMDp49DqgAmK?=
 =?us-ascii?Q?S5kqSgAYEOBfSsnyC1vbFy6FhQwPv1IhOgfwK/2VFESs+KvLfR5flMxZQXzR?=
 =?us-ascii?Q?4lgKn1awe+Ke2FPCj7OqPZ65j+hQqes49yA3TEhr5TFohSah4vu9A66cKeTy?=
 =?us-ascii?Q?PYp+7tF9uiubldoEqr2hoYpdB+aYH1ZE/evROp1LQt0UF/TFGMJhpaJVi0Ag?=
 =?us-ascii?Q?iBFvgcelAfulWn5XEufsxBjgZYROZlU0WyITxOeTgTSYWoE8gTkv4YAP0+0i?=
 =?us-ascii?Q?loqzqR1xB2Da0ygjkXNCPNO5q3SrdDWzMxM4NXSVIrQVb56Xa0d8WUHw901/?=
 =?us-ascii?Q?RLuV5iyTVTaNNx7XcGW03LrlkrNu1u6nNT1PbM1U+J+qKFA1drHfjTgt9Qxp?=
 =?us-ascii?Q?GAr7LeYg5+MtmTbIM3nGpQeika083VN8+J8kzkDuFjc1VecjETCb0Dy2Gz+C?=
 =?us-ascii?Q?U5s8yNHK1b5cXkXTtBAZ57uUBNPThA9qBLy9akPS7ImOUnSAt/2JIlf4i1YV?=
 =?us-ascii?Q?3pIVIoD5mJCeV/e1qQz/bxKQVGEqMBS5dH6jKtCmhWDZd04LFf3AEa50LFGB?=
 =?us-ascii?Q?ofYNZ3ET5+pJtrE3rkgJZePNMssMs/qFZ6WqrO9vNZMnJK7MxYNm1HYP8EF0?=
 =?us-ascii?Q?rhCXNu+6FkNITPFEQ4x4GB6pHEzG9wYlK03KmpDjKmRu/E3iXQwXxqHqesWv?=
 =?us-ascii?Q?2tj+HQwYxYgyDL6zV4FyqizyMcViadJNOB60ZM9QaDEgKeGFyontptNs2C22?=
 =?us-ascii?Q?+F1LJFu9XtEnpBowB5ER7xfjIZvvITZ25jH0JCkEs6hnYGUtiUQqBcNfIwIz?=
 =?us-ascii?Q?/bafeqOSYhCu1svTK6ZbscB/HprAQMt6d2GTBkxUgVvmG6lIYsxsJJJ818Ay?=
 =?us-ascii?Q?/oWH8Ap1SnBcaI6JfNGrG1s1Xzy7dZ1TdoKqgOkgE0wDFZhrTLgPg4kCcW/C?=
 =?us-ascii?Q?Mj66cXoiahv9Gvjo4BpvMs7cY8poHPSRj/IFA3znUjqPWqJHt5E+oL36mPun?=
 =?us-ascii?Q?2tHZuzLMTLqRBrEjhy5rxwpqMyiOyEQQjoYMw1llMXFgy49PJhbhQsub7uEO?=
 =?us-ascii?Q?CUWjiHEqQqKbXQ6ljzl+mNXePnS/koq8qn0XazXWuQqqdmiIENkTLiy/s+g5?=
 =?us-ascii?Q?j/TlDYwB1cQeTjbzGeMAlvFuZc+J6jytIG6fNu96At4ASTRcMic9Q+or/9AR?=
 =?us-ascii?Q?UVcKSTwiE+d7uM648UEusqkFoBkzCBhQ0AZL+zoXyryCZVZrXkM6?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3ec09b6-491f-4ec9-b066-08df4eff30d0
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:30:05.8282
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +paGoYRb6KqNYXza3cCQ2Sl6VLHvVZJ2RyHppGHZuUEaJyI4XmbTBC8t8xO/Y/5BQ54U3zRCVm0Z+j5HV4IDDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8805
X-Rspamd-Queue-Id: 994992000D
X-Stat-Signature: 9w3g5z8tysepsy1ea5wyyxnu9uok6y5q
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796056214-559131
X-HE-Meta: U2FsdGVkX1+zma6iNTIxg0AxEfh8OabKkb0WhmORhK3+iIbg/DQe3pKsAVNPt3xhVOb6rUG16vJ1kvhQCh1bKrguVApQBa1R3ewvLbI1xRVLvyswd1Lo3deBjbo9oY7mc28yHJhtT664wcTnsbY+VkDSX1Fln8jTIodQPSIKwxAS5yBOave1NLxgYC3Aj4NV7S5nNWKixqPU7enscxSgt9rQJsBUiIr2lpULknyfJVho4mZAeUh/Uj7NxPmT6zwVgiOboh8nHBPHkeYHsnLKH6YgcjrMNUjKP2SzUL7aQ/PReJfvOfnqx4GtNnOERQSmffCjqf8yvrv1nSDUFfals17MRRXc9+WPHRGCl1KAwdnb+vm/27dHx1byAZaPZYKRgSXnjtNAeWGvrD2kA2r0wy5AjIBS1aWkDu6DGCHpb3iW0P25Mre2mpxuHWpZWYpke3twqoSyGz+4W2XcZlUvNV1DwIEsml0lSHgclvXN/VS4frRa8T85AxHNAGcbLnVc8m2H8z0c1EvBe41YtqfUUdUMkVAlGc+aERvDp/ZFbWtjnV82ltPFl0Riov1pEjODDM70T2oqSOhFA5RwlXNuBTdqldcE/NFU07di7gsLzvSdeoGWf1vD+/E26YOLfFA1CBzN4drdj0o3MGDUeNMc7Wl5fmJM5igoaiYmftoZ8yQHK0GBQrvvWS/0+T62o5d8FVklnqWWC6ehQvEn8i4pLVUprj0Jy5jv60rA57defQDAESdzaDKHclpJBsiHWugYsdVefdS1A8zAjxX2CgrHVOO5WCaELr0in9NmGoSc+sCIxRwAkoxxK9oLHuXOAX05zthsu/m5SNgmTKPu4jfj3abt+dZMkzMXUnn9NnIwK5qCNS2xmSPe+gQxTRmznEXmiiSZkIWZ502nxnC4gdnPjAT7df5aQtZnHumfJj35hnmDbAOzlHeIHsLYfrZAmxYy+BAxPiIHnPqr4R9O3qg
 4m7sl6pN
 Emxa0ttbVxd5G06PJx1X1oe5HWXCBuOF84HlcGJA00fWH8BHogZYTWqLkAK/RBYFR4CgYqFdcYHMmIj3CRMCYQVO3JM5bmBoiAlgihi/gyG3+I8+MGlDichy7lNcqV12LwgZbrXa/9VESJZ6ynv4bVU/0ixphDA1eprGjq0t4QyzJAaWnOgn9ucYGd6KukxKNr8GbuticCI1sAefAMDuZc+NymURS+3CceYMAcP/xPEUF3roghzpqaZP64nDI7ywqeYyiAN/GdBx5W7diVvZMP/+6ZUc0pLERP9vNfY2QFwd77QoV1KiEIQgSsCh/yilIpi0ZbhHFSQ19p1pWwvUNdOvGJmc+mtLfA1V4ki7fjk89ZEA1TMtafliLb9jUcpanFnLbqVZsmBdeYOXfPpuBHNl6RML5w2qFE2giAy+ei4KDEOCu6y/fRY+SmMw7AIVd2EUTSihYZAmiF3tt6IB8T2BCoX3AN6ZxWWa3Wwzn+rIEmzlKd//LciT9QMj2wn1H9WNNyWgOfKT15XZcWenyKSpCydoHRf6q9erxghpNFAG/xulOyeRlsPfcz2CV8uNIy2K+C0N9mBOb6Wxz/ejODNtZUj29dI4l0U8/tjmCisAdS2z4Q4BqFkBTycKQXN1PaHjW2kN4uazhOi2pcZiI4Ua/+aL7Jv9VfafNLixJmKGpkfJGaiIMN/cpxAN5SBrgifHs0pcHvwyK8SyfkH7kaVxJlRL0g/T634I/Dw/8qt5a43AHFtl8vscEOjlNQSkSUjpW8sG289FEvSVq2SlgjZG7/LP/rVqxdsaXg9rkjCHCIK9hY8ESwIAbb43axgNBN6djsbPV3gR5+vmoYjs6Vm+qy0YKcVnFILKL7TMpZoG1wRh+pfj60RsX7Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 11:02:56PM +0000, sashiko-bot@kernel.org wrote:

> >  	TP_printk("comm=%s pid=%d tgid=%d ngid=%d mem_nodes_allowed=%*pbl",
> > @@ -802,7 +803,7 @@ TRACE_EVENT(sched_skip_cpuset_numa,
> >  		  __entry->pid,
> >  		  __entry->tgid,
> >  		  __entry->ngid,
> > -		  MAX_NUMNODES, __entry->mem_allowed)
> > +		  nr_node_ids, __entry->mem_allowed)
> 
> [Severity: Medium]
> Does passing nr_node_ids to TP_printk() break userspace trace parsers reading
> the sched_skip_cpuset_numa format file?
> 
> When MAX_NUMNODES > 1, nr_node_ids is a runtime C variable rather than a
> preprocessor constant.  Stage 7 stringifies TP_printk() arguments directly into
> the tracefs format file, emitting the literal identifier nr_node_ids into
> print fmt where tools like libtraceevent, perf, and trace-cmd cannot resolve
> it when decoding raw trace records.
> 
> Since nodes_copy_and_extend() already zeroes all bits from nr_node_ids up to
> MAX_NUMNODES in __entry->mem_allowed, keeping MAX_NUMNODES in TP_printk() will
> still format only the active runtime bit range via %*pbl while keeping the
> tracefs format file valid.

That's correct. The fix is simply dropping this chunk. I'll do it in
v2, or inplace when merging in bitmap-for-next.

