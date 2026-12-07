Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3DAC606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CzZgUOL3
Received: by kanga.kvack.org (Postfix)
	id D29A16B05F9; Mon,  7 Dec 2026 11:12:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD97B6B05FB; Mon,  7 Dec 2026 11:12:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B7AD86B05FC; Mon,  7 Dec 2026 11:12:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8E8356B05F9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:12:24 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2DBC71A0962
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:12:24 +0000 (UTC)
X-FDA: 85517679408.19.EC3C323
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013044.outbound.protection.outlook.com [40.107.201.44])
	by imf22.hostedemail.com (Postfix) with ESMTP id 45A06C0016
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:12:21 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=fail ("body hash did not verify") header.d=nvidia.com header.s=selector2 header.b=CzZgUOL3;
	arc=reject ("signature check failed: fail, {[1] = sig:microsoft.com:reject}");
	spf=pass (imf22.hostedemail.com: domain of ynorov@nvidia.com designates 40.107.201.44 as permitted sender) smtp.mailfrom=ynorov@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796659941;
	b=WGRBaRuOOQMJmu1L/UDAmpgCImUysuvYM1i9idLCgEEhKRoG1SzeKMT71o8Zss/X9odLec
	Mn4X7uuedbEy3HQTFEYWNAHFVVAcuFId+9cDj+oHKpxDYfeAdaw/6Z0fY55KS3gD/Yko+x
	VnV4+bI72AHE9d/sux1IyTQhFD2nrN4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796659941;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i9jL3ksgUyIiEcIQHKpsBDLrLgC5qZ1/XhJtfWyLgRQ=;
	b=cjFEw8gqn/zcgFY+11cOaxn5vkW0/s9RYcWwF/LzYHP05zElsPpTo++7KXm6xYVgsJf+qX
	VfyEN3FUM7L17mavHjFP8v1c2q+FnSM66KhA+MEinHLT2WEqT7V2uhaHuVlC9rA+nIYQIc
	fjSdfK79RN1sbUx3U/7EVRmOz16R1jY=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=fail ("body hash did not verify") header.d=nvidia.com header.s=selector2 header.b=CzZgUOL3;
	arc=reject ("signature check failed: fail, {[1] = sig:microsoft.com:reject}");
	spf=pass (imf22.hostedemail.com: domain of ynorov@nvidia.com designates 40.107.201.44 as permitted sender) smtp.mailfrom=ynorov@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QgnC7C7Sc2iazI4Y4hdVuMzu9idxLmMLU6toSaEmrDxyASCdj7dza4K0F8jWE+oVLPxjOWnUFRZQqqatsl3pQTBTbgMZ800xOCemds3Ail0cPEGKFuPbTB91QlvY1QhCg68ldpbgSY8HHvagLa/h5u9ONrrZlzI4hrHUWLLmDURKLtooXSGGNEF4BvkChDuGRd+S+ZjGFvNpud2EpSiAHetsbg9x2AS8SHIv8qlWpoiZZ6MbM0D33ap8iQzw7xZFm73UCnk53or3mJrjdUtKB8ZCzs4TkUcvKs+qpAHONlmtm0uENRxYGzbhFP+l7sSdLZKaZbEJdChzBuB//8uq9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VG5tAsg1/Bn9ggfr0trwUf1ANkuXqvtw0bPilvtblGY=;
 b=lgijDRsWWLR7WxaNrKlfFtLzBsBQpcjZDrhSjpCR6uuBdx6q1gHF/RiQ9w3Nyb9o4BTgCwWknf9PHoSXIGJp2as2NaV2wakjVPgoZZk+/XRl4fp4F3NoRz13iJiPZsn06SYC3KZgQrmDHfLN72ZTuQnj/YhIfnOCvTFt3iYky8JSFVwnfie8YaFlnSRMn5+5SJAiRVm3FqPQgJ5Z3ZGSYEzMwUuemXoG595JBK+kcMMVnZHWSrS/S1ev6AQ0hBw5tryOIJnUu3hFQ2lZxb0qla3ND/qjO4eo1jN8LFcttH4ceNf2RVutHrwi50fdtKIFw4X1wWr/DBLihKrJMiqpNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VG5tAsg1/Bn9ggfr0trwUf1ANkuXqvtw0bPilvtblGY=;
 b=CzZgUOL3jY7pQJCAsHPClFAo0P/PO6EajLN5sboMwAuER9ulJm1a45pxS1Bgzh/ZXsyxG7aG8J/hscb2u9jjPhvlcIAR3YkuUsRfIf8YAYSR7tUDT4Xc9dLqFzSyL+42E0TcYqra7p2nzGmPt47cEfB4xRyfahQMpI6I9drgRS5/q+NAJWDq8XQleUORLltvQxSVmG17/PHs977Q6ivFKfd9/cWGar55OXI2WrP5R9E/MidbJxIgEf5M+dmg2vIkQKlLVCpuo/7A0hwHDDcqL7/ovN0q/5Q7jyV5HBlD6gz1XM1jSjDQEB6J6xnKGYbNNwcITiS7+6bynRJwt2bx9A==
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SA0PR12MB7479.namprd12.prod.outlook.com (2603:10b6:806:24b::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:12:14 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:12:14 +0000
Date: Mon, 7 Dec 2026 11:12:10 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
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
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <axbL5UqJuopSuMZ1@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury>
 <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179640678376.2841792.12783333256826172134.b4-reply@b4>
X-ClientProxiedBy: BN9PR03CA0039.namprd03.prod.outlook.com
 (2603:10b6:408:fb::14) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|SA0PR12MB7479:EE_
X-MS-Office365-Filtering-Correlation-Id: 533e08d8-d1f2-406d-09d8-08df547cdb1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|366016|376014|23010399003|7416014|22082099003|18002099003|261102123227099003|10067099003|56012099006|261022075727099003|261021121427099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	cmuTWRgGNxlG4mbIHmaRnJPRZbFT+x0lsCsImkuqx6b+OZWDcRTDtqIJcHIRsjFf7G9+t04e6PB2SS7o1KgeLwY7mqbPmEeOgBZQsGx32ojKyOi2ED+Pi3816IUY/NE7HWZWxpAXRTdMnUEl/SvQqvUeXArOLmJHrOoxhJr3x98teDXWep1berpQ8qEhK1S+wUxyu3+VpfD3Qlfy2l8EITwPN7UYiJ+efc+sUt7guIZSElV7M4CASnyx4RnDTYBXjVtiQuYjIzShhiPnNhylwmnn/QaEOEUQK4kb7Bnm0E3nszw5w9G8CZEfbaN0R16gK4B/XnGBHgipjiRPMeotK4OrA/7a9MOYRhlODFP17YDVzsvUF7h/IJ8Cg7Y8tKxNHuxds9CMdF4OtgY45h+NZyr/xUswC8OmW5aDdvzNANL4PkEkpDLDeJuFbQUIwXuax63qxXtNiRtWlYhyUajoPNRifzx/l7bbLIVI+W1zyqQdjWGrxzHkXgYjfSQMT1dEf1pg+ORIHH83ytHyTE5+Z+iOkfNcd8i7DAVtruFtQZqL1E8vt3yEXoSX0dSX5+WvOy0ZoDEWGksaJET/7Eexe5k/ss2NdsqX/pUNTtXXZfSzHcouelPSFtbxtTwhBtrApHw60WgDzFdIkTSz80mCvHFUg3d6sm8TySsO0RQPE64=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(376014)(23010399003)(7416014)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?wcuGhhbWEOz2hqwpcrGfKQ06Q4gqDIys5nem11mc7YwJFcz+YsGhB3HgTi?=
 =?iso-8859-1?Q?5zmkt5FByWpUOfNS7yXxFdk3AvYwjdxJonYk5Wy8CI7n42jRsDdYoZxQJd?=
 =?iso-8859-1?Q?+NhchpA3Cive0ZV5x5nTpzZziBH8jw7VLaHxgy8jJRrzGpbOrp1BCTg2uj?=
 =?iso-8859-1?Q?GKiVgeWRLYlweNOweTc52fTg1PAYPoLF3DpxYyDlI2drGf+fmH6vEnjsj2?=
 =?iso-8859-1?Q?C5+CbB+AFCzq1W+TBe4R3smTIi52TenzqSk3CWr9A8RnjmvYrMz3blx+ey?=
 =?iso-8859-1?Q?kcBg7wRdVFM1K7L5zBvt4TuNsAJRBow2tX2uFoihfkVTqFR5LB62IOT+A+?=
 =?iso-8859-1?Q?SQdoe1f6DsQOK9UIHllr228cggk3tdOU4zFkimQ059WLAVVckwcFxJCRTo?=
 =?iso-8859-1?Q?YgkLx7DvzH23voVK4VPRkn5NMGbURvnks0STPJ9Seh0jiFE4XcgYM9LCqG?=
 =?iso-8859-1?Q?viyyMdL0HyUv4UpG5z+1j30e8s15MGXt06LLspbUnF6Vy2AzAQtSlPmIAN?=
 =?iso-8859-1?Q?8iBJ0GqMhpo/2vvOrZgFLbB9Gdsq9NlgFNJullFj7yT0ryoE3pEYvmqUER?=
 =?iso-8859-1?Q?Q8URzYF1OLrHOvQ351P9FdZqGcv7gVo3uwl+hxmV/hbqeBGhjcSJfGKUaQ?=
 =?iso-8859-1?Q?N33D1/InfGIKLhb1rbdxpIbiUaZPIe+EKmyEzqO8yOTa8fM/NPdLAqEYZ6?=
 =?iso-8859-1?Q?lFBipsEGebbq9K9OYIGqphzNRrf+oEPINO5NZDaYuqNNXnc1XF1ipIZZzZ?=
 =?iso-8859-1?Q?O/akCSV5MMq1SZc6yuzO6HPg+WrYi3kFEIype2B7cVEoaG3coeyXALTKh5?=
 =?iso-8859-1?Q?u5qZEulnu549b1EzcfePNAT6afB2AiG2N4njmA8UM9kwdtsT2gTjYjG0+B?=
 =?iso-8859-1?Q?Avc445LHcQJptm8cVo5ANFgMuVZVP+zRIYLy1j88Mmxb1OR55JiRuhL3HO?=
 =?iso-8859-1?Q?6mY93DYV+OpdwNUTprImf8GsEb3l5hTOzksSHY8pe/pRGoUd4OPqQ0y8tR?=
 =?iso-8859-1?Q?uxHNgllJa+0UC7q75Tm+WOrZDUv8IJLRVQJxU3zFdXXC928beMlJvRmfzM?=
 =?iso-8859-1?Q?kGHiXj9yU2VUDgQbTA7fGa7wzEhLS9vAVud3A6shPejVbujt5LBq5Qv8ew?=
 =?iso-8859-1?Q?qCg9Q+VJc/IzkEzvjvjPgja3/wlqoOBWy9fHMTCtlN92hIjkSNmr3KY0bt?=
 =?iso-8859-1?Q?hHyiOe6IAe/0rQmEkKlmCAsYz0IkysD4to3gU8wgu/ArJaEAdZboPVwNN3?=
 =?iso-8859-1?Q?whqgHiR8huMlgmpkYwmUA8yRxNBEi2HFtiWOKQMSpkcGrOgsUS4yVltOq0?=
 =?iso-8859-1?Q?G71o0F5qP+QkjxfFP+tvgPyzGXI0n5r6yOLyyTaL1N5rO+w2+itMIgpsOq?=
 =?iso-8859-1?Q?0SInonO2pEQGlpnamaZECmdOu30eORMNgJRd8MxN3gXDxdnyn5G+FQjQCc?=
 =?iso-8859-1?Q?zal7ojJXpqPE/01+uAiWXARqLnfFcBFEqyyzgSF7t2pkJipItWJSit6Mo8?=
 =?iso-8859-1?Q?8isb3Qcs9hYcNnjD49LhqEQuwi4v7VCk6ppIqTlWFwE4ih7jrFOgKmPO0M?=
 =?iso-8859-1?Q?uwhfckVPv1/sMy4FDYz43/bebLPSCoEqzERsotawH4xQOD8hnCUzhNFYGT?=
 =?iso-8859-1?Q?1++ZOHYvBzC7y1YGBE0G5VxlsnRFeqWP5FKcicpaGMMBUzUSQAK/ctKENR?=
 =?iso-8859-1?Q?d3/VgGuOkd+hRrNQJjRDUD0NjQafG1ylSeYn+uS4UsyQ+yYMx6F+EWAdHY?=
 =?iso-8859-1?Q?o9r5/xRsjA6JjJjMNtGdGyhvRqo+F7SmYgYg1pykuyjtqBM35Q3IgfqkEl?=
 =?iso-8859-1?Q?VjD6iisIUaZeirr+zONNctYdur7fKFqFSzmc9fDIltQIWSdKpH9I?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 533e08d8-d1f2-406d-09d8-08df547cdb1c
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:12:14.1346
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zxHF1dwrxEZvu7dtwSN3MPHiqNJjK01skn/Zy//tSlf/8x//Ma2CmBfSF+78hu3541LIuv1vLgVkYJIMsjlKUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7479
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 45A06C0016
X-Rspam-User:
X-Stat-Signature: ohwefnh83z7gn5pk61ds1kppjig9qt9a
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796659941-905832
X-HE-Meta: U2FsdGVkX18TTsbYquNqQVCA7oZZQGmBA4YOd3X2oRylob1/yZwXTs184Fa88j1DwnnInJTlRhXY67ssdXG7Y+qoIMfQO0f7Je0m+x/9ZzOw9EyezGTfYyPxjzkTs4BIiAxbNHbrjxCNXKfh7v32J9M72NwtSy4zswL9ZaJiUTck65XFRrwLU/oTloI8s9ozUWg5BIhAkQLfsalrsEnOzzqXe6QozPH/z+jmCGzWlJ5xUOyY5G+3vTAX3z5giJ93go+xTnoLUQ9J0N55Xsb+rvnnpTD0adoKKAU4z/4yRVbBEv0MCS6FIp1Go/dzjJaqGjGIiT07pox2W938WwnFnDrunTv3zbAdCCuOwU8K497h/24WelQtNG1ctKOgWHRAqRMFztF39Gin0uA1L5E3NI+dJeMVXP6GkDVp5DT95NKeY4kBJjUrSCBs3+is2bkEGYgONwrb8FRC//mp93Yb0URmOVBjvW9cf2NUYUZ73QncxsysayhFVpLnAbIKOVeevzzUvHbswKVFIT537opDxupIoe7uDTfNAHuPVmTkEFmLtGKlIeLbpfTUp30BupC2wLJrmIB+d+WQGvt8/FdiKgDPvdK1GkcE5ep/xFfCxj7fTFAQbhTAKrF5/onfO/hmGU40VtOXUS8p38XJ+ShwXl2wyDwOx1y2HhaGvPvUrAIgeRuKU8e4nBAf4aE4B+CsPX0bC34qJZVLqpaGzYJ9ZvUrAML2tNfJjOmHaliPa99rY4CWCiohwRDW7TJxHqA2Sefo5zKdax/lvxH06uMGyvamY444Y3D7aJOTrusa4tmfGjsNzUY/mbWfcijG4dMECbtl3xFGox0UBndJVZAit4aYBCSL3v68F2sO5zS2FxzCVNppMcmpPaRXvi4ZmufuouRitre2+A87Y1XPUNrADDYVrYe+4RUp3v0H/58E+QjmXJV1qS/cdRqQiSOB841yNVKCI4flPQ4X0qXkEWN
 s6cJfayx
 PzYBJ8pf2zi6CgOg2hqL0RJf8useYCclQYq+SBWy/apKg1iyuYD95iz+VU5G0p4NfuTmKJ5ezfpl3alidxG9pzrQGuQmfyrxRQUFGemV53jlJZUGDp9+pd8MXwlXoRJtRCpliHLKhZKd/a8wVfzuL+qhHzGd4Pjq/c+xdissWcotRIHrgtnHHjRjOMSfISmxmDfeWGjSSlVObwhgSTsKgoTZLYTpT4sT94tjZiLSXQTBC4Vz6looQ1O9EypfKABEHqWjkk409baJ/lRcgbNwuDTiaCvElQZAvYCEXo3ddX+1KhbVPbiHW0wlRfj7Y2CBSRTV3Q8PKyNDIkuE03VGE7KMFsWmsItcCE9diEx7PV5qZnK1TJkaE5xIRnACeNSgZitOA4+WTwjU90B5oWTdSAupbqrXPb7R6DAu5UL6NZU6WCwi2xwzMYYpK+thbKXW0IHW5k2VsheH4On/ePXgTUb4JjjXJqE3ECsJBHhBEQr0hOOcsgAIXmLXyaLQmW4+zY/7/6I8n++UDbFHPMUZXSDHDYMrGg6EohLXrbRPG5mZy/m48hskgyh9lEOf9wsM7VmqmzmP0FFSFqK/K+9yaSC6Fat1q8PkrTt6rdRvF98X/hKXQYt1w95gg/E+5ir5eIg1B9tUjnaocnmAcgZAU2likLl2w1dAAZANUQWL7zMdIsAWACKsQV8SUY0DwzxZLRV7PNMnLkurLKIynm8aI5pt38u1RRAymZIYFQtXclML8Cxoa5KYMa1w80DMa3bfDRiVjc1n+hd91vocddxL5FCmWYIFHN3DVO8gR1OcIroYZF8WPlDOfy+VirRyQyrgSrYElkLR1+RmQImqu2M8AJN3KTkM7vudBdqqXyTvzQu0AYt/eSWuqNZYd8lmGRgKprZmMUl5BfKs3Mr0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 12:53:03PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-01 13:52 -0500, Yury Norov wrote:
> > 
> > set_mempolicy(MPOL_BIND) is 5% faster with this series for MAXSMP.
> > 
> 
> just for additional context, you're saying calling the set_mempolicy()
> syscall is 5% faster, or some other operation associated with the bind
> after it's put in place?

I measured the syscall itself, repeatedly alternating MPOL_BIND between
singleton nodemasks. It took 133.87 ns before and 126.95 ns after, a 5.17%
reduction. The sd == ~1 ns.

> if so, calling set_mempolicy() is not particularly hot-path behavior so
> this isn't really useful data.

Lorenzo asked if this change has visible userspace effect, so I
demonstrated that with the most obvious syscall. I'm sorry it's
not a hot path in your workload.
 
> > Performance: MAXSMP vs 1 cpu x 1 node
> > 
> > Baseline:
> >  - cpumasks basic ops are 3-10x slower;
> >  - nodemask basic ops are 10-32x slower;
> > 
> > This series:
> > 
> >  - cpumasks basic ops are 3-10x slower;
> >  - nodemasks basic ops are 3-10x slower;
> > 
> > Before/after:
> >  - cpumasks: no significant change;
> >  - nodemasks: 70-75% faster;
> 
> This data is confusing.
>
> Baseline vs This Series are both slower? slower than what?
>
> How can the baseline be slower?
> 
> Before/after what?  The series?
> 
> Please help me understand.

Here we discuss  2 issues.

1. The effect of MAXSMP on kernel footprint and performance.
2. The effect of this series on MAXSMP kernels.

Let's compare cpumask_and() vs nodemask_and(). 

Cpumasks:

 Configuration    Unpatched         Patched
 1 CPU, 1 node    0.2586 ± 0.0043    0.2585 ± 0.0046
 MAXSMP           1.0074 ± 0.0247    1.0051 ± 0.0136

MAXSMP takes 3.90× longer than 1/1 unpatched, and 3.89× longer patched. The
series reduces MAXSMP time by 0.23%, which is not statistically significant.

Nodemask_and() measures like this:

 Configuration  Unpatched        Patched 
 1 CPU, 1 node  0.2567 ± 0.0043  0.2580 ± 0.0046
 MAXSMP         3.4804 ± 0.0408  1.0016 ± 0.0073

Now you see, the patched kernel uses runtime nr_node_ids, which is 1
vs MAX_NUMNODES, which is 1024, and it makes nodemask_and() 3.5x faster.

In the HTML attached, you'll find more data points for different
NR_CPUS and MAX_NUMNODES combinations. The overall conclusion is:
switching to runtime number of nodes would accelerate most nodemask
ops 3-4 times with this series, and switching to the sane configs
would save another 4x.

