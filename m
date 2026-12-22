Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89E05606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 17:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=UHAp79gV
Received: by kanga.kvack.org (Postfix)
	id 93B4C6B05B2; Tue, 22 Dec 2026 12:02:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 913BB6B05B3; Tue, 22 Dec 2026 12:02:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DAD36B05B4; Tue, 22 Dec 2026 12:02:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4F3BA6B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:02:37 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C04E8A970F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:02:36 +0000 (UTC)
X-FDA: 85572237912.11.6B51759
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	by imf12.hostedemail.com (Postfix) with ESMTP id ED7BE4000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:02:29 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=windriver.com header.s=PPS06212021 header.b=UHAp79gV;
	spf=pass (imf12.hostedemail.com: domain of "prvs=6816f7a886=ionut.nechita@windriver.com" designates 205.220.166.238 as permitted sender) smtp.mailfrom="prvs=6816f7a886=ionut.nechita@windriver.com";
	dmarc=pass (policy=reject) header.from=windriver.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797958953;
	b=2U/oI07c1LwQjuX7VpPvpnROQsPUFKErkGiHn5f1x8VPLhAh/RamJBaS55gYHolepbQ8oe
	pp8Q3y36Oz5CMgPpXtGpuOXQ7yVF701te+6ZFlVpJSG0YX9WnCLBrRd6uSfcFa6VEP31TQ
	QvZLl7IKTxVz9d0Nfni5ntm90RUuU8c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797958953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yHU9gQQdEB6KHHOo5Ydx7HdykuMsO1QMw4YR3R86/Os=;
	b=GMarzjnprMTp5rpXQQ13VOni5KtFmCZfwNCl2Gr50ZdugLIB9bl0uc6hwEezrNZ9NigfA+
	mjlih8OkZ66cECSOLd0952d73L7bzdBr8ImTcwywFZiijDKqqQyqw8sYlULzuVTmbaL8zZ
	kOalO0+O/8XjynJLQog0XJ9ctvN+JKk=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=windriver.com header.s=PPS06212021 header.b=UHAp79gV;
	spf=pass (imf12.hostedemail.com: domain of "prvs=6816f7a886=ionut.nechita@windriver.com" designates 205.220.166.238 as permitted sender) smtp.mailfrom="prvs=6816f7a886=ionut.nechita@windriver.com";
	dmarc=pass (policy=reject) header.from=windriver.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEO2SA921865;
	Tue, 22 Dec 2026 09:02:18 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=yHU9gQQdEB6KHHOo5Ydx7HdykuMsO1QMw4YR3R86/Os=; b=
	UHAp79gVdx8xN7OL7dU+PPxnTjBK1hjxMX81but2C+abF3cg67uSx/BQk5z1RgcB
	Z4ESesUxtmiU4ZB8+XAogTSbhxic9G0yiTv6TZbpZJ3GS5jKLZZpjiNRM0I5udbz
	Apw8hpfY3GYFJndlDwmM4/o8piyU7QB07YfYBwsgOMmB5rKYihWXoSdmm1A/6UBq
	T5lPQZ/xSOxEO0llKPjJ+drsfiVS2uVjnURYN4KU6dcUL5KbZ8uBbQgissVA1gZ8
	IHMII6ntueNE9TvB5EwSMWNotISPaXPHqmCVyosNUyobmCIhSwWfROtSZYLp7nbw
	2wYLuAqCnuxuWjbqZlA7vw==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022105.outbound.protection.outlook.com [52.101.53.105])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jnp35bd0k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 09:02:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a1JanABY+geveIMf04iY/FiIPJNeDUVI7dj+blYkOg91CKCN/9yr5yiySBO0BeLEyWfzxMvhjXxk1mAmIZerDhRcv/8oS6mcLnbetlmcwfUGjfjuXWepuqg11O2f+wiqrpqxa0fTnQiqbvCO4BxCI9PByz887SxQPO6t6OBKDuuvHTwxb8892rOs3r0uLx+M03murQcyBJdyT72j0cXXssBn8IY3FX8ISK20m+TS757dtfA2+CEVxTplVusCQNbH38wZjxZdV4QGFXNusl1gV9fpYbqFP/qD5DoooOfbNvUPVLHfUBCLAu6YExInRu3ZhEr59nJoS7/VU8PEL9pOXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yHU9gQQdEB6KHHOo5Ydx7HdykuMsO1QMw4YR3R86/Os=;
 b=yOXApTGPckxEnUokO1R8aKJyn0LKHodJ3tq7QD3icx4fY2c13Hf0nprwOmYiciFJd0l5CUkbi9XvHngrriroUQUOiV4dE675jquDuyLRwoJqL7iOq7FAqEvov9oMVaiU5FKWLE0ylp3MA0hFsh4D5fg1iDENzi1Dx8Dbl5h+UTlRAWxkjkm7VXNEBbPcwklhDzznPdilDlY9Rc2Y+11zG+zZHY24IoU4v7GIm5GZnx710sck1a/GiLA9KzS7hyE2+EQZMVSHt0iYoPWO8fMDX88Bs7xn/WFj6Le4QiGjeZU9wl+5GaHD/Pfxs77l7wYGBAh4WFrLqhsmTRq9JE6lDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8)
 by CY8PR11MB7267.namprd11.prod.outlook.com (2603:10b6:930:9a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 17:02:12 +0000
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced]) by SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 17:02:11 +0000
From: "Ionut Nechita (Wind River)" <ionut.nechita@windriver.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Johannes Weiner <hannes@cmpxchg.org>,
        Suren Baghdasaryan <surenb@google.com>,
        Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
        Harry Yoo <harry@kernel.org>, David Hildenbrand <david@kernel.org>,
        "Liam R . Howlett" <liam@infradead.org>,
        Mike Rapoport <rppt@kernel.org>,
        Huang Ying <ying.huang@linux.alibaba.com>,
        Marcelo Tosatti <mtosatti@redhat.com>,
        Frederic Weisbecker <frederic@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev,
        linux-kernel@vger.kernel.org, ionut_n2001@yahoo.com,
        sunlightlinux@gmail.com, Ionut Nechita <ionut.nechita@windriver.com>
Subject: [PATCH v3 1/1] mm/vmstat: decay pcp->high of isolated CPUs from vmstat_shepherd
Date: Tue, 22 Dec 2026 19:01:12 +0200
Message-ID: <20261222170112.32786-2-ionut.nechita@windriver.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222170112.32786-1-ionut.nechita@windriver.com>
References: <20261222170112.32786-1-ionut.nechita@windriver.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR04CA0107.eurprd04.prod.outlook.com
 (2603:10a6:803:64::42) To SJ2PR11MB7546.namprd11.prod.outlook.com
 (2603:10b6:a03:4cc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB7546:EE_|CY8PR11MB7267:EE_
X-MS-Office365-Filtering-Correlation-Id: e90ae89b-2285-46e0-e9b2-08df604d51ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|52116014|23010399003|11063799006|5023799004|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261028144727099003|261022075727099003|261022105027099003|261102123227099003|261021123027099003|261026140227099003|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	Tm360xCrbCfNpQG0DLit8iscv7K62eUIonHZ4PwXvt/KWUlpjkHvFBIiDlb5FJuz0mqK2j59ZjiOAUVZwF0nn6OZ4BsDh8TG0sqmzTqHH7ZAIdlvNM6nciDNDYoBTbEH2pwz64SmaFAwY7Bt2XNPBg5XfI8ew4bRdJTSKCWywOw+dSKVexeR7lLOE08gA1OAZz5nY3pErRWdUoRN0pdzsk0/BRpQ2G8V+r/ZnNdFcybVbvgdQ+f3PIOBa2LgZqzkic8Hc/RJ/+YSIIij8t6VQoHfzPKVSFahcnbkslPpVdrYHN1S6AakjJD2L/jClVZlt6+7LJJ1RYy1J8/25r58HmcDfl+0I4+3iopFdzC1/H72cYPLTd/JkLG9eBJNz7U/TPGZ9K5LT2JHafauDoHqalvuE/f1HlYbp+JPSW24bxU9tZSLszh1oKi6DRKo6mmwFidFs0XtWBLgtOG1s54/WHc5oq+ru+JBaetN36RjQ6qOv6fgq+p8qMIn5hxAH135qj4k7zelA+ltUVErMmqunBK0A7dzzatXKF7RqyWfnniNcW3crHBfq5qvAXAmJBT57wHQe51wYDr2w268MXsNbh+fRuzn2vNjllzODSz1HuH/CtxISI16RaLthdYJ4J4RDuWovTjEY2bj5lZD9QXZjuXNRXFKRr3VSxlC6ybU/ZWhJrCZHw25n9fJfntYbCe9V1cA880l4ryZdi308S0fee0ZGgznRbGPReLS2h1QVok=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(52116014)(23010399003)(11063799006)(5023799004)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261028144727099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021123027099003)(261026140227099003)(261026121527099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nEvDE0XMPIK/X5K6cc5l5siQSF4Ei5Nx1p7amfgCJiruiwo5oITy92DsE7FR?=
 =?us-ascii?Q?b6SNC6evy2LZfqGt2iaq0sIHZnOujeXcbjmQEB1rMMrlIDo2zHxHfW4J3+yK?=
 =?us-ascii?Q?wd0CWqcEGWJiE4SX25WX5XHMP5Zx9RTXPdejnj6riTe6pfj2AeYKNP7HOW1d?=
 =?us-ascii?Q?Uo0UPnAf3DOsVVeVNyB62Bi6z/klLP9pMDG1yIHdNHGVZwsZTx9Y0uCSkkVR?=
 =?us-ascii?Q?FSXjNljJRVFrNRpGZp0ZCCgWsNX/Hiy5Rspe2AIqZ/MadQoryL7M86wIavt0?=
 =?us-ascii?Q?SQx/uGzP15yJUIMgoR4HGusQjAHiR+5Vseq38pIsDPV+Io+IypIm12si3OKC?=
 =?us-ascii?Q?NDQK2TtULIZi8I1vS+JBNwPN8Rk1/+6klKDWUHNWwQHgdXy1GwC+bqtlUu8A?=
 =?us-ascii?Q?Ol2ukUqncreGlTEC8VkWSl4c9E+5lrXEl3iKGdeaK4p9zb4GXzI9CY6zrVH6?=
 =?us-ascii?Q?IrdJOh/QyOO7/PqA0TvGI2gH//Pi5R5ObnKAkafTtzR2DO/CT9vDLXiE1Sg4?=
 =?us-ascii?Q?COT56V5tV09syUk447p4IE/buV6uku/ZGxqtAdMpd6Pl2Cea+Nd1ksVfH8dF?=
 =?us-ascii?Q?qRvMHsEcqp4kInH3hTri9jTIfywqOYaV0yQtNrPKk2cbBDQ7kdnslCUHfPoV?=
 =?us-ascii?Q?LkOQXmYLkMaj/VXr7Kx3V79l5ImX0jiqhBLMxXU3Musjm6II8E5P5rOcdAfE?=
 =?us-ascii?Q?xPH6N86BBUW9VlsZE5ISPc74diPvMXVYDPSGq42u+6Vbo3BcBIc2oM8mINv9?=
 =?us-ascii?Q?0gEXiqYqqUpldA8p1itREzyTstrSw8ALm/iVPKpnd1opwKWZmiKGD7oqkDnF?=
 =?us-ascii?Q?Aefx8HeK9EPVZrygqNwSCUr5x54qsO12w3NLNxVMdl7E7PYfWRFz+GlPJp8J?=
 =?us-ascii?Q?ERoiIjmSb5lzHhMC383Qr9ec+QSljduHaEBE8z7hU0LNvRa3m1b5PBc2aN0p?=
 =?us-ascii?Q?Jl0MBue+yoqiNb/iULnmkZpevDJeDpjlRjniANViuydnfaHdGUYxhukaEowl?=
 =?us-ascii?Q?PhE/n4kX92ji6IKfJYFid9bA46Qn4MCo0apdn9gW8vuU3r9Z/ijEXMwnAYI3?=
 =?us-ascii?Q?8zESusdVYB+i52qQ7vyOzMNmWX7A2T0mLbE7ybQML/gmrJVx1pjYVYttNlSA?=
 =?us-ascii?Q?lR5XO1bNLbeQs2fhieGYrB5cBCQcoM1ccXhco5paBQsDlfcaXvNVBtTKmv1x?=
 =?us-ascii?Q?9qgG8uWM767JoYvBW/l8LiHOdKwZWdFkTcY3Tllf0aQBMC5wMxy+19S5XsMv?=
 =?us-ascii?Q?Z6DGHdwX9s51i9I3pjz0aQQksakhn4o6q7CSprraggMGCl4Ka5v+OEoc9n7V?=
 =?us-ascii?Q?9w7NTWxdo3qgcldTRgG40MiZZbLd+xbRqVsefgRsxhNv9r/1hUcOvISDy0Pv?=
 =?us-ascii?Q?Mao42GXvNcqTA8f1th4lxCULlgCpPUhbPB0ZepOU6yz+L0Sm6GiY63EIrsKN?=
 =?us-ascii?Q?sj/Ck6UnJy3af1H3/S3+rKuWnZDdxCz7QqYYV8njf+LJ2C3qV6xEEYBIFsoV?=
 =?us-ascii?Q?4+9iKuK4w1iYjg/OzEOR3zHyi+l5CAKGPvmvffMI083B1z2Z6hjhcX/dLaqH?=
 =?us-ascii?Q?FY9urxwqqS+IrsVKN/72QfL2JNpHEQEy1ak8qqmHWmeWXzlqkQnBkg23cH4s?=
 =?us-ascii?Q?vJ0A4AwhAhrHBVl4Tr4VraF5z26GaoMJ606yb97d4MzmTJ+ZsuR4Gwr80Evt?=
 =?us-ascii?Q?X8vr8fnBjeFaCvmBAa3QmuhIcsa5pAiuwuEbZYIRoVVjT61JWtBYh4ZILRTM?=
 =?us-ascii?Q?X5EqJFNqDfyvxYWWqxlDgm3ps/C+py4=3D?=
X-Exchange-RoutingPolicyChecked:
	FZgnJ5iUw/ztF+IQrfc+3qvlvwxx/YBZgWh6hYxnTlaHXdLhsifxiBU2UPl6eXkBobLSpgZA4H+OmOnppQI6aYVXaUhcObuBgV8X/123owqyxWCnMr+fQtrTWXjxcRZ9cl1YwyJUU09yeOtcqtukNecH5qCKcFqzTsk2kx1SgGMe/cZR1JZy26H9EoUlxc0CdpTc7em99rJbappSzzvihNdx8NlUm+BHqP41mlw9mBg2MskzleeFlLH/aP/1W2vucm30RCMIB7CZghPkXVepIDEYMP/NCgRRs5B72fTXBXkBhKOH2uOC9C38RQJOKh5GYbTZLdwRQU2RPKQqn9Tf/g==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e90ae89b-2285-46e0-e9b2-08df604d51ac
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:02:11.8739
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uoW361AJg/aOflsWxl3O7n8L2ulxupSVWIzdvCafieaC90fxGDG63F6FnF14ga+TOVSPojlEgctUKM82FI4BU+xGjlnG9P3IXZLM/mg2lJc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7267
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfXw7B43KKliCV9
 Ba7XLVzjgxYpzDFSQtyiLB8oLngTfIWx6QEBKrodjnRQS5gTazX4p+N/HMe+7TNLcMfFOL5ab6Y
 qYBBH8NsYwygSM2bZJLuzJCdpALPwQjRaoNtb+DDm/l21EKpXlriY+MEAW31ygA8ZfcGeCQE+q0
 ojpQ+B6JpPq0d6u53PPrG0xEQks+B4wzYPdNQ+zlOSY2QU5Xe0gMMVngC/OdwePU7indJHprsBV
 80lk46atJrb6rCZHGMUl6gN36XGCBBeS08JZoR/xNYiE3lSfJlwPYwS+PDD0CW8CkdNSbUnWH63
 j7bx5BaaP8OZq7e35S3BLpQ5eU5p30+evvmFwCVeTzhhLgQfbyEhktoT+DGNq+oat5LEyB1zO/Y
 QWKAUwvRNoU3LlyhutopgYJhR0Up7iue+BTaf9Pko7lXY6U2mNlmNqEdauTR+uhfY7XFp7TgKEv
 /lu+vasZXzeN2bRdc1Q==
X-Proofpoint-GUID: r98B4-LNfB4oazjbBZz1DigmyKvRI2ls
X-Authority-Analysis: v=2.4 cv=QO/91QLL c=1 sm=1 tr=0 ts=6b2aad1a cx=c_pps
 a=+zE/vu+0lv1VjxPw05mSug==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=aaLm65_eoVc3K42U_MQA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: r98B4-LNfB4oazjbBZz1DigmyKvRI2ls
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfX0pWUM6/awd4/
 on+lbMd5EFQsVtSsiHjmQf0mXxXUQrn4J7u6j2tZSzNLCOX5kvnckmAiI3CVJ0DUq+hxwIvESne
 WlBNvwoMcNnb6401lDwyISg++ZcOCif2qdVGNk9WRkUX9qd3xlPk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220051
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: ED7BE4000A
X-Rspam-User:
X-Stat-Signature: o8us5q7qmworwyisy78o8ppd7ap6bz4k
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797958949-447686
X-HE-Meta: U2FsdGVkX1/ML5Ba7FBPBEJp0tX9MWry8Uu2uDP4HWXjpoimPHzG/fy4AD1ASOyDvSF+wc9qdk42UUosB3kGqEP4YqoYtre/ZefQvMwpekwIuowNM4YurCIpH8hnOjgbtszrnTBGxR2G8GqVY9KdYjJCPSVsUQzA4TDkTVLnNufbNtv/Pt0HqcwQypTqDfaNWF+woa+XG5d9yibodalFsftYA8hzvKk6f4mqsBoP7JjC+EisU3kt8pQMupNIz2A6R1iGvGboUs8/AZ4qevP1asADWyEQVWCwuv1ppjj5oOytT8sfqpEAdAo6h0jDr+cYmM8FlrbqgQamiBNKPo7o4MxGCD1uOxbXFfQPfraXkSi90LVhBBBXxlgFv1Ez7ND4fgrOUbfCJ9w9efAkQysKMzjV5CqupyP6avR6PH1a2g7XHP6qLxqRhESuEg+rwBEGmb01rwGyryacDmO2s8Z6wVlLf4I1iOq0yywzMyQSu36sikW36qdEt37C/iGb1hnMkVCdoFCgY6CEJS91/cbXkDg1PiJKAymuMfybC/5ceJiA9SLT1csTJuY3IiK+dURMp2YsB1jFBzNM7c/+cV7vVVUO2AXl4dXKO5AzLnqbYylV5uQzL8Jguv8FySdr+5+km+vriYXHpAFd36/xgRrlqlPzQuhCk0HuuR32sdIpwigKb2SWaA6OQ15QV5odEN2z5MwlWL9w+KS3l5BYqtRkdsNg3j0kptElYk3fpW/rSfePtYboUn3FS/jZEY8pIa6Lkic21Smu7iYpqZTww4B0GsU/vYyNwA0dSGsLK2nor/cSyynhWw2j4RbldAODLb/w/3S2xzNMGkNsFPmGhPN2Haemy2UYp3SU5IlBMqkDCRNdQHHjqXe1EPaxltpDTkNW5UIBlix+u/9BVwpPymesXEBpPs14HKdLq8DmYQeskDXxDS5R2aLFWCIjh2OpOwLrJAVqEkQ4KW9YX+TVvqP
 IuIrCPbw
 wTLjU3VsWsvFz9Z9xkH2fMsuKdCgkuNVOTlkQW69d+zMPG2kQ6SshbHCHaOfEnulb89m0UZWPBjH9OOndUazuUsKVx1fLegDCk3pp/3PZB6EXjNwuLaVPvQVIjeY3cClFyZ92v5hc6YTcvUt7xxymefCPXDicJtJjmJlafTWHPcyjRsQu+Y1GkaiifqF40FrCYkg2RXKN/YKE8s2EaIgrjVWKDquC6lyY7y2kjYeeIEWrV3upCuf3p+IcBPxWfUZOe0AhHe8ENSp9SVJIfy99T30MhllLlNjwihSSgkm4fHXYZcRePjJETSxW/HT9V7Q519mX+8YwURheD6sNwpv+AJub4X/Cc+okKsO94v/S6nesvKxyWJPhLAzJcUGe2hfDkxkouSw8aKAgtAq8E+kGC9rh+eaizk4EMTzTKLwMTAV1e/kIW877DcjaYhLqODQiW2pFcZIQpyVn4SOSj8+YBNvRZyriW3Vpksr5BgXAp4w7HIRRokPH42aC76BXTYRvYCBE1atRm67dwsoBFNBPhxgEg17LKIkzo5GVVMfXeqZM2bJgitAjOfvneZvu2M8SCCiifGmSuTQWAjYRQ4DB97Jl2DpSkseWYwd2QFIsNw4PnoXNkcKMpOW1ubod2NUYOtKlZVuZjCtXGXEJwsHlDR82pqbjTipa79ma2J+8DBGGDHHTIkbXpMDUHh9VZCC6mOLV7RjdzUjuVmGDoIdtkzjPK6NGSdRoxmkxRURuR8RDvKPg6rSukKUTPY5u6vcoO9oCAvSpQWYUdVTKz+CqR0DDKCyy5bDb7h3TyFa7zbCtCaUBlu5q0I9T9ndlUJ0kkIH6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ionut Nechita <ionut.nechita@windriver.com>

Since commit be5e015d107d ("vmstat: skip periodic vmstat update for
isolated CPUs"), vmstat_shepherd() never queues vmstat_update() on CPUs
for which cpu_is_isolated() is true, and quiet_vmstat() only folds the
counters with refresh_cpu_vm_stats(false). In current mainline these
are the CPUs isolated from the scheduler domains (isolcpus=domain or an
isolated cpuset partition); in older kernels such as 6.12 and 6.18,
cpu_is_isolated() also covers nohz_full CPUs (HK_TYPE_TICK).

Commit 51a755c56dc0 ("mm: tune PCP high automatically") later made
pcp->high grow on demand, up to roughly 1/8 of the zone's managed
memory spread over the node's CPUs, and relies on decay_pcp_high(),
called from refresh_cpu_vm_stats(true), to shrink it again and to give
back the pages cached above it. That path never runs on isolated CPUs.

As a result, once a workload on an isolated CPU has allocated and freed
enough to push pcp->high up, both pcp->high and the pages on the pcp
lists stay there for good, even after the workload is gone. Those pages
are neither counted in MemFree/MemAvailable nor attributed in
/proc/allocinfo, so the memory looks lost. Lowering
vm.percpu_pagelist_high_fraction at run time does not give them back
either: the new limit is only applied when the isolated CPU itself
frees a page.

On a single-node, 64-CPU Sapphire Rapids system (256 GB) running a
6.18-rt kernel with the workload CPUs isolated (isolcpus=domain,nohz,
nohz_full=1-31,33-63) and a containerized telco workload, about 28 GiB
ended up on the pcp lists of the isolated CPUs (pcp->count close to
pcp->high_max on most of them) after 8 days of uptime. Only
drain_all_pages() gave the memory back (MemFree went from 126.5 to
154.5 GiB).

Do the decay remotely: for isolated CPUs, let vmstat_shepherd(), which
runs on a housekeeping CPU, call decay_pcp_high() on their pagesets.
decay_pcp_high() now takes pcp->lock while it adjusts pcp->high, as the
pageset may belong to a remote CPU, and evaluates the excess to drain
again under the lock before each batch: the remote CPU may allocate from
or drain its lists while the lock is dropped between batches, and
draining the amount computed before would take its lists below
pcp->high. Remote pcp access under pcp->lock is already done by
drain_pages_zone(). No IPI is sent, and an allocation on the isolated
CPU that races with the decay does not spin on pcp->lock: it falls back
to zone->lock through pcp_spin_trylock().

To keep the interference on isolated CPUs minimal, the remote pcp->lock
is only taken when pcp->high is above high_min or pcp->count is above
pcp->high, which is only the case after auto-tuning raised pcp->high or
after the sysctl lowered it.

With this change, pcp->high of an isolated CPU is lowered at the same
rate as on a housekeeping CPU: by 1/8 per vmstat_shepherd() run, and by
at most batch << CONFIG_PCP_BATCH_SCALE_MAX pages per run. On an AMD
EPYC 9745 (128 CPUs, 8 nodes, 6.18-rt, 112 isolated CPUs), after an 8G
allocation burst on an isolated CPU its pcp lists went from 62475 pages
back to high_min (643) in 50 seconds; without the change they still
held 64446 pages 300 seconds later.

Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
Signed-off-by: Ionut Nechita <ionut.nechita@windriver.com>
---
 mm/page_alloc.c | 64 ++++++++++++++++++++++++++++++++++++++++++-------
 mm/page_alloc.h |  1 +
 mm/vmstat.c     | 14 +++++++----
 3 files changed, 66 insertions(+), 13 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index eb64be8f8..833533de7 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2604,11 +2604,18 @@ static int rmqueue_bulk(struct zone *zone, unsigned int order,
  */
 bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 {
-	int high_min, to_drain, to_drain_batched, batch;
+	int high_min, to_drain, batch;
 	bool todo = false;
 
+	/* pageset_update() changes these without taking pcp->lock */
 	high_min = READ_ONCE(pcp->high_min);
 	batch = READ_ONCE(pcp->batch);
+
+	/*
+	 * pcp->lock is taken because the pageset may belong to a remote CPU,
+	 * see decay_pcp_high_cpu().
+	 */
+	pcp_spin_lock_nopin(pcp);
 	/*
 	 * Decrease pcp->high periodically to try to free possible
 	 * idle PCP pages.  And, avoid to free too many pages to
@@ -2621,20 +2628,59 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 			todo = true;
 	}
 
-	to_drain = pcp->count - pcp->high;
-	while (to_drain > 0) {
-		to_drain_batched = min(to_drain, batch);
-		pcp_spin_lock_nopin(pcp);
-		free_pcppages_bulk(zone, to_drain_batched, pcp, 0);
-		pcp_spin_unlock_nopin(pcp);
+	/*
+	 * Drain the excess in batches, dropping pcp->lock between them to
+	 * bound the time it is held.  The excess is evaluated again under the
+	 * lock before each batch: the CPU owning the pageset may have
+	 * allocated from or drained its lists in the meantime, and draining a
+	 * stale amount would take the lists below pcp->high.
+	 */
+	while ((to_drain = pcp->count - pcp->high) > 0) {
+		free_pcppages_bulk(zone, min(to_drain, batch), pcp, 0);
 		todo = true;
-
-		to_drain -= to_drain_batched;
+		if (pcp->count <= pcp->high)
+			break;
+		pcp_spin_unlock_nopin(pcp);
+		pcp_spin_lock_nopin(pcp);
 	}
+	pcp_spin_unlock_nopin(pcp);
 
 	return todo;
 }
 
+/*
+ * Isolated CPUs are skipped by vmstat_shepherd() and therefore never run
+ * vmstat_update(), which is the only caller of decay_pcp_high() for the
+ * local pagesets.  Once PCP auto-tuning has raised pcp->high on such a CPU,
+ * neither pcp->high nor the pages cached above high_min are ever given back,
+ * and they are not accounted as free memory either.
+ *
+ * Decay the pagesets of @cpu remotely instead.  This is called from the
+ * housekeeping CPU running vmstat_shepherd() and only takes the remote
+ * pcp->lock when there is something to do, so an isolated CPU whose
+ * pagesets are at or below high_min sees no interference.
+ */
+void decay_pcp_high_cpu(unsigned int cpu)
+{
+	struct zone *zone;
+
+	for_each_populated_zone(zone) {
+		struct per_cpu_pages *pcp = per_cpu_ptr(zone->per_cpu_pageset, cpu);
+
+		/*
+		 * Lockless peek to avoid taking the remote pcp->lock when
+		 * there is nothing to decay; a stale value only delays the
+		 * decay until the next vmstat_shepherd() run.
+		 */
+		if (data_race(pcp->high <= pcp->high_min &&
+			      pcp->count <= pcp->high))
+			continue;
+
+		decay_pcp_high(zone, pcp);
+		cond_resched();
+	}
+}
+
 #ifdef CONFIG_NUMA
 /*
  * Called from the vmstat counter updater to drain pagesets of this
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 5a5a90907..fde345e83 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -358,6 +358,7 @@ static inline unsigned long kswapd_wmark_pages(const struct zone *zone)
 }
 
 bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp);
+void decay_pcp_high_cpu(unsigned int cpu);
 void drain_zone_pages(struct zone *zone, struct per_cpu_pages *pcp);
 void drain_all_pages(struct zone *zone);
 
diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6be..e3257d8ea 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -2148,6 +2148,7 @@ static void vmstat_shepherd(struct work_struct *w)
 	/* Check processors whose vmstat worker threads have been disabled */
 	for_each_online_cpu(cpu) {
 		struct delayed_work *dw = &per_cpu(vmstat_work, cpu);
+		bool isolated = false;
 
 		/*
 		 * In kernel users of vmstat counters either require the precise value and
@@ -2161,13 +2162,18 @@ static void vmstat_shepherd(struct work_struct *w)
 		 * for all isolated CPUs to avoid interference with the isolated workload.
 		 */
 		scoped_guard(rcu) {
-			if (cpu_is_isolated(cpu))
-				continue;
-
-			if (!work_busy(&dw->work) && need_update(cpu))
+			isolated = cpu_is_isolated(cpu);
+			if (!isolated && !work_busy(&dw->work) && need_update(cpu))
 				queue_delayed_work_on(cpu, mm_percpu_wq, dw, 0);
 		}
 
+		/*
+		 * Isolated CPUs never run vmstat_update(), so the pcp->high
+		 * decay it performs has to be done remotely from here.
+		 */
+		if (isolated)
+			decay_pcp_high_cpu(cpu);
+
 		cond_resched();
 	}
 	cpus_read_unlock();
-- 
2.55.0


