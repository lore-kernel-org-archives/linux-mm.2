Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8333606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 00:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=e2nAh4tU
Received: by kanga.kvack.org (Postfix)
	id C858F6B00EF; Mon, 28 Dec 2026 19:32:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C35A36B05B0; Mon, 28 Dec 2026 19:32:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD5E36B05B2; Mon, 28 Dec 2026 19:32:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C8016B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 19:32:51 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 96A16A838F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:32:50 +0000 (UTC)
X-FDA: 85595145300.07.E1F6DC9
Received: from YT5PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11021141.outbound.protection.outlook.com [40.107.192.141])
	by imf16.hostedemail.com (Postfix) with ESMTP id 8E881180010
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:32:47 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=selector1 header.b=e2nAh4tU;
	spf=pass (imf16.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 40.107.192.141 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com;
	dmarc=pass (policy=none) header.from=efficios.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798504368;
	b=wFn/CSjJX6Q3z4uTg5wh/b+I5h8nDGsj0UVN5RhLzm+tFTX7egC3BJ1psR/4TItBBMjBxF
	K+ywThfrT4bCH/c/TSkNW9RQ4BJkzL2hkc35ctDoyKPuvnUNwb4yPjrr8M2Z8Tav98uEho
	MaxtCByCcLOn3dC92qcE1dSYflLLdrs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798504368;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9mAJNyLJbG5mNH+M3blSH4qJ+0c102t048bgy9ldPSA=;
	b=tUY4aS28FkpeSTFI1KB2Q7X1G1M+ZQi8dNwcz51G1cgtPBqEERGQsbSWayKA5wYDkuNRS/
	6MmMWDqzM/MgT0cPC3LVUbgqXkSBP+GnnlKL8yPHDj/kpEy9V+6T/Css+oEhmEzFs78h+D
	Bojyyj5kEd1PDFHpS3JQ6H4ozpHWS0o=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=selector1 header.b=e2nAh4tU;
	spf=pass (imf16.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 40.107.192.141 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com;
	dmarc=pass (policy=none) header.from=efficios.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SXWcP7Y+AWABw69sXQ2vDehvKNcoJyf6/yg1gfzhYTHRixhZn+tWwECBSEYTQChn95OlYaKm9AiNytD3+Q0SXIQtzXqGI8nXIO61DqqMZDgneoyGQKbVx6iQR1IBOKfM4sr6NfmPaaGhyCHc0mcaYYfhpiXKEeWfv1IOuoMi1QkL15IcmybkkRW1wjoF94oo2PzD83XFA1joRg4nhhpQt0SKMtBK9w9eT986+1GRnQfKIWWeEpyQFukVzDoRxPaIRbEtdhOICzPqf1N7hCybmF+iVg/FT/N2vi6qcMvtRDrsD3O0Y8SCmDZodEm/yQVIbKcNnA3CVXQ20DYhnSG41Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9mAJNyLJbG5mNH+M3blSH4qJ+0c102t048bgy9ldPSA=;
 b=Ou6QSBLXcJFztQOSdHMaJvvJ1DFY6nD0G6EXZPtz/TB0uv76qMJ5j5+zIy0QHu/Lv2i3cYB85T720tGWGjg1sd/Z7kJP8DFNiJZiHgwgH5Mf7P4NMqM6tmk5uW8aZZb6SgsDr7fhiw9XU72r6E135J2JMTaEmcz4OijusJ7XGohxcohp7/sNAF22ZX5yunamfdBf2gKlmS4RLky5w3siup5SWlQfpwNPpmsT/BuqxI5u/vHNKh830AkNXjSzr9uZ/s3MEkgEj37X4097t50Q3zZy7ZpYm4twczg45P3HaTpd9KDrz207SqMKhP+R2SeeKBpNE2T3LBo68P4PPv5S3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9mAJNyLJbG5mNH+M3blSH4qJ+0c102t048bgy9ldPSA=;
 b=e2nAh4tU36SBbxMZwK8NihrNmeU4GjYcAGsfOUBXRdu1Xx394RJIboZj8sawhot4mAPvdoRuug9AfYFBzqVmWbpFhg3yQJmksSUW5HFotbcfw9DnJ1TRr0UVC2q7DfUxSBiHdQsOA0Zr0R25uMarYbSfwbN0gFSwQFh8nXvUurjCzO/StKdIHCe3n/lgu61lIc4L97afFxD31hWJMR8Zk4x3K6hXf4wMRXn2tqcFNUb8DHUdOIEFPds+c2dTCIGu2dbAevH/hGCWMKtkDi6ZvxV65Yi5VuNhbyUn05cX8fy8/ha4z9zSJc61Lyb4akEAwPFOScHTKNBcdCG0jqfbSQ==
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT3PR01MB8611.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:78::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 00:32:42 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 00:32:42 +0000
Message-ID: <ba39db82-258d-4257-b37a-90ea96b21909@efficios.com>
Date: Mon, 28 Dec 2026 19:32:38 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [patch v2 2/2] mm: slab_kunit: add synthetic benchmark for the
 slab allocator
To: David Rientjes <rientjes@google.com>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 Sarthak Sharma <sarthak.sharma@arm.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261129212551.1812084-1-rientjes@google.com>
 <20261129212551.1812084-3-rientjes@google.com>
 <b53b0914-5c9a-4876-8a65-05f7c9436b7d@kernel.org>
 <668aaa27-b0e1-1787-bc78-c3faa65fcce1@google.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <668aaa27-b0e1-1787-bc78-c3faa65fcce1@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0017.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:85::13) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT3PR01MB8611:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b905ac1-2982-405a-d790-08df65433fe5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|261223233116899003|366016|23010399003|1800799024|56012099006|4143699003|18002099003|22082099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	BX5SCRx5/VsYMoO37wzh6YW/dpwXRZ+28MVI4/S+8A0fu4BAzk9gheW+7t+EtR2XAA4p/6jEKNJOc9JKji6LesKEQa2n1p9ecsD8AVzfiNjbXLihIM90nG1giIrGxFRiGDMlGLJVVDKROMe9dyc2cOokIsLsoX+B7eM4KDvNIrwDx+A/BD3AbLg2k/2QoGEdxFPPPHXRjcxF4iYf3vcjUFdbo8b0I7F1BcgE3hpV8uoIOk+OUbeQd9q2ca2Kkeb36poJOGlAwrQfJ6Bq+LB+CxQoTGtPwF83c5FHpmqxWL3KfE4upJAo9M3iXEjl/KDjaJj/paqilbjpWYCq7mpuOvGuJuuRtZudN+uOetaFOOV6uVhRhu8ySut0KPOprMwYdtgrV8yscyeDn0ZIV8je/rwfEgWXMA5r1MfPjZ7L/jEyNyxfZTYhh4U8ygSnlU7b0QSpQHp9QpFOCmsD0IOCX/e4VHKkLTwe+ypLRB4uKLElk8TZHso3ri4OPh42NRbyvwSVq5snBszm4LfUx51q0xwyxplhMqzkfgbCVhe958YOekYQeeG9DLCVIyCUMsS1GZMRZHNZUJcDcZ4yTakzzUCWiQPK7uOdi/iAAWp8y7U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Nm9CemNZVmtNOTQyL1RDNmg5a3NiNkU4Zmt4N0hmVnRWZUxwUUZwV3JMaHoy?=
 =?utf-8?B?NncrQ1E0Ri9XSmgvbjlaQVYzVS8rMXczbE9kR05ycW1OMkxoZGErVmEycDBQ?=
 =?utf-8?B?MGxvcmhqWHJWakNFL0NVc0oremdXb3AxYXU4MWVsZHBGTllzOGo4SEZlSnA3?=
 =?utf-8?B?a2hsK1dteGJYRmJiQzZ3UGdRVlVGdlZ5Zzh6RXhFT1lFcnIvVmg4WUYzUHMw?=
 =?utf-8?B?SHlWdHBsUEp6cS9uUkI2ZVRSZVlidklmWjJqZ2VBWTR1MmI0enBPaHhoRTYr?=
 =?utf-8?B?Vkd6aU5mdDRRVkVDUTN2S0tEclZpRmxBR3Rid2FSZDFISVNsYWpzeHYvdEdl?=
 =?utf-8?B?MEhMNG53NzQwLzlLUTZGWmw3THZQay95TUxvT1Z6OE9ZZjBob3FYSlRPemRE?=
 =?utf-8?B?YUhWS2pOS3hQbk0wVnJSdk9GK3p3aG16TVBIN3p5Q3l2eEZmb3NFMVlpZ1Ra?=
 =?utf-8?B?TEYvSWJJSWZPMEFtVWxPTytkaDAyVXpoKzc3QkZLWHdXUjdZeko4dmZFUVZ1?=
 =?utf-8?B?Zmh1OWRubnp1ZGtWdWcvbUtiNlZ2VWtXcXNKR1kwSDNoZFY3RkFrNTZBa2tG?=
 =?utf-8?B?ZmZMK29SQUIwU2xaa3E2Vm9vcGNKS05TMzhRNHcvblpVcW1PTDQ1b3NOMU9S?=
 =?utf-8?B?cGNvZU5pR0pnd2lObzdRUTlQb3pwc2U0NlVwa0RidmpPaTJEUnp6blR1eU5I?=
 =?utf-8?B?Vmc3cVFrVndJVDhUeDZ4bDE1RVR3NUNJN0I3ZGd5YU1DK09XL3hUUGhkc05Z?=
 =?utf-8?B?WndxYmdHaG1yTFU0OC9WdVExLzBiTndXMDNENXh2SGNhQXdUZW91S0ZhVDJs?=
 =?utf-8?B?K2dyZ1FLV2hoQUhXekcwY3hOR29ETndYenhFUEk1eWtobUVkekFhaU1oTU5Y?=
 =?utf-8?B?MVQ0TEkyZDkwY0l2cXBocmZYRXM0b0Z3VWFTUHZrZ1BqTXJGdDBXS2h3QmtE?=
 =?utf-8?B?cjN0ZHl0VXB2QS9uTnc1RVVOSlE0elBwUmptOWJIWmZPOVN3dnU2a2NKSGUw?=
 =?utf-8?B?MWV6WjRXeEw0cDNsa1ZNQWU0S1dKS0xSeTBQZ1UyNlVPTFRTbE1kZFV3RGJY?=
 =?utf-8?B?bWJoeTNDYVkzWm42aDVESEZsOTdhNzJSVXFqTHVYTWNMRFNDZS9ZZzZWOTZ2?=
 =?utf-8?B?TjJaSC9TU01DeHBqMGdKOTlRY3BDNU92VkV3Q1dxVnhLNEU0UkZqZFcyaWpq?=
 =?utf-8?B?MlduYUVzWkdnVjFTQVNPaWlmSXNBbWFkV0pQOGNRVFdvM0g0T21VQk5pUkNP?=
 =?utf-8?B?dUZyalRGOEtqTCsxaXk4ZFRzN0w5RVM3VHd4eVowQVdiaUNyK2R5TWgyOHFI?=
 =?utf-8?B?bDh0WUlja0lxaDJubTBlbDBtaUt1TEs4K0hFT3N1bkxJRzREQ0JNYWljd0Zp?=
 =?utf-8?B?M1pwTEo2d2psaStFTnBhMjV5R3AwUk5Fdis4M2VrQ2xDWjVycmtLdnBhWDF2?=
 =?utf-8?B?M3hvR3ZwVWYwWWxjaEVXbDJVbDFva09SQ2NTbU1KTXZHV3NicGZiUUhYdFFa?=
 =?utf-8?B?WHFUZ2lnQVE3eDEvSG55aEowaXlEM2pnUjZ0TDBabDZPUGpoSWtkakFXRklS?=
 =?utf-8?B?RjNNNEZJeFdGbW9PN2JNejNtS2lGYkhxSzlXMEx1akRTY3ZhNE1xYlkyWGdw?=
 =?utf-8?B?dEpvME0wQ1JqUU9YMWlsUDJPWDhpZHhrUTczQ2lZc29WK3RZcFNYU0x5Nzd3?=
 =?utf-8?B?bzB6SlB1dVNaR1ptbTF6TEpMTWlzWWVPMWxCaFcxRGdTbDFmWlVmbnR6YzJt?=
 =?utf-8?B?TEhLRjJWY3JaOU1QbTN5SXRuMDJEV2VacGptbGVKdDNocjRRS0ZJdnM4ckZF?=
 =?utf-8?B?d095M1BsRE9KcnFYR2Y1dWgvNlJLcTMreUQ1UCtaRGp3V1k2WjdNV1BwREUv?=
 =?utf-8?B?dklzaWFBbW9YeDYrYkd3TTVqVEtmcklOT09wUUxOMFZ6VEJVYXp5SWZ5YjhU?=
 =?utf-8?B?RmUzbDRsODBPRUgySkpDcS83Q3o2WG5WbkhqbFYreVg2cHhIMkxhbGRNc3Zy?=
 =?utf-8?B?ZTNHRGp5bDFmMks1ZTgzVjd2UUZjakp3U2tBc3hsWE96VU9HYldwWVJTVGRU?=
 =?utf-8?B?dThEOWpNbE84cUtDQmdrazFEeEdJZTZWbEF2Y21YOC94OGUya2ZrNjlMdDFl?=
 =?utf-8?B?WjlrbE5PanBzTFI0c082TWZrNHpscDduYkFPaVMwUVQzdnA5ZU42VDBvaTUy?=
 =?utf-8?B?WG52SnZkL3k4NHBzRnV5UVFERE1XM3R1WjQ0QTZVaEh5VkZNSHJPMXNWc1dR?=
 =?utf-8?B?ZkhGMkZja0xUaDF0RGo2RlU5Y0lsUlhuL0o4T3VFcDhxa0Q0T1hsWEdQZG03?=
 =?utf-8?B?ZWd4TEtuS2ZyVGUyRGE5Mm1yT0VVTklKVFpuU3U4K2IzLysvdWtaMkRJV1cx?=
 =?utf-8?Q?PIshWcJlFgKYOdtw=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b905ac1-2982-405a-d790-08df65433fe5
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 00:32:41.9970
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ll+HOXrta8eMS27+qD2meQJFE1a2awrvCR2WUcRTW9bS8uQPcEFgLM/8dXxdlLUDV7OfC7WF7lgA3NG+RmbCxdj1JZ7uUs0l+IP0NSEnyr0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT3PR01MB8611
X-Stat-Signature: 9udzc65qau4tuxxe4fazti1u5935s1xs
X-Rspam-User:
X-Rspamd-Queue-Id: 8E881180010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798504367-362298
X-HE-Meta: U2FsdGVkX18XRAm78tPA32k7EHMB3aIc2fJWblc7zlrGxv53dPzx5BFw5l2TpkVxrRCkD/ZcGoAA4WeVzrFS5kHajaPHthWDXokabyn9Q/9yqlIZyvXNfLLh+MasNkVFvco6iYBUa7dm1+RvJLBo7uwnE18qqfEqUVJMbEMjqOD+Bbl4BQyVsBIdmSVUyIb29lWZrAdBZWuoA591Siw/hUyWjr5ATKduMi+ZBzdNx5lDm/EEMPVave40jxINS8lgYnRRZfPuQtdJQsFCj+OhjtDn8akDVFfVnJKZCuu+8KJh8j0Te0wPZ/nwG7wGsjfsvi0PFvXKnstQmmyzuyHAc9iqiiNoNARRDGCTsSX4u4579M8L+o8qapKvcevkuT3wfEYGD5oLMgRH+CthWcv6oqolP5Ibevv65a9sHB0NlILwjY4is1khd0Q4sNZgY2OopxBTxpcvUcJKiRBFgESoM3GRAtW5XNf/m3x9n1B/K2Sjw7Axm03KmowxWqLi6P+kbMCQVz2DS+fARzgp2zkqjGaYd4W+EvrKR34Uh71gS1duvXOjK0d5hvxfeGEaZGBarKehKq8uQIKQKGP6+u+euodNv8ml6rJ5O3TFeYKY9IwK4x2YJswhDSwk95lNCe15cPPs8jlcMzxWm1b7No//mFysBdEjch7vZBAt7RJB2fVqY7HA9NBWfeWCdF3sFhphQ5RItAYbYQfalUuAzGFu0VX+u9PB1v/sZmj+efNruIaCIeUD/FxnedmsbEL81kN8wfssWNi0cDAozB8REamBQ7CuM/kty17xR5/Ct5ERsMPnYGHhBDDCF0Q2Z6vvsC/DNZwXwWnpanOD46oPTBQUwiNxuf0JzPwBtfaoHUbJmgKAznfEIvNTPzVeUXGOzQclwHl/x8erXzobosLuGCoYCsQcsJhb7Mc1MPHkV7f/CIjSOBEEdX/xlBihpZurPMnpc8EtayxFJXJfH3JM+qU
 8aezBO/C
 MXDCy8dq4ix5hELB56xrwPXJLeUjSnIjcgrOIyIy75paM00Q75WPbHoGpWyWWGjXhg6xZ9VCCmX6iCshYw8JUSFhQsawgGoaBuTrltraVGjrDv6t79JIPzTdqGDBkRczZqJXxOEC0gOdT57X+VB/j6xJ6y57wDBjFkYYshUZJeG735heYEPF6AOk12SmboKI2rBc1y7c/tffGi6NnM5ANHmfkQVD9PF+s1REqGlTo4fq53jo7potVvSn2fMWiW4UcVNZW5hpERd3qbzavEkOL4zsw2gXl2pqWXzsS5NkO67OlsSSZAiwskZDnfwEHgZB1UsZHGhDW4lFNbLDZXBesX2iVTML0RUqlfgcwuS5jjfbOyJNJmNEw5AThNg5q1ryaKDbh4apCkdFo/FMygieZuQeZyAbDgkaaaiH5G2M6RhBPaUsNAhGNUStky6Jo6BzXU5Z6vVBCkFrbYfD00+AvW1kIv/03//LPhzQDBKERi+RgxlxfnMf70dKH6gtwlOht1WpVgVWT2iRJmqq+5Wqu/SYfSSuAwtrxTysZLfeGOoXRcDOqPI7ADKq/xu9xftf5lcHYSH1RyuZa7YRxgzVVUE/wBn3VT49SoLR9PknMPWfNYFCJZPhEvV0rBHq4n5sM35jEmkQ+HMKBB3vsi4DKl+dEUo8c1PrAD4icqxpKKwlZPzs3SgfSAAIJ6XPFeTZIP0Vs1Gfynkol32tBNAaistA6JHG0/UAsRyvp/CPeHQ4yixnbaJU/a7+rrP+WqOsGlNiu8dIDhPwwpfPov4xWRF2dbZaQok/iMS0vCGL/8xggN5+Wkmb0Ojw0s24UTuP3Xxw1h2X/8JDDebQokkK5lvl+R92NyM8XiuHkk6NoHRdlftk2W9YeN9x0WJztA3GUKKyli0ULEcenPXmRYNwirDFJpdFM9Cdh7+nbdXS+4UqSKU4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-05 21:06, David Rientjes wrote:
> On Wed, 2 Dec 2026, Vlastimil Babka (SUSE) wrote:
> 
>>> Signed-off-by: Christoph Lameter <cl@gentwo.org>
>>> Signed-off-by: David Rientjes <rientjes@google.com>
>>
>> In this case the co-developed-by should include Mathieu as well? And then
>> also S-o-b to be according to the rules?
>>
> 
> Good question.  Will include the co-developed-by.
> 
> Mathieu, can I add your Signed-off-by?

Sorry, I have no recollection of this code. Maybe it started
from some very old benchmark I did in the 2005-2010 era, and
evolved into this.

Either way, I don't feel any strong attachment to authorship of
that code. Feel free to add my signed-off-by if needed, or just
remove my module author line if it makes things easier.

Thanks!

Mathieu


> 
>> ...
>>
>>> +
>>> +MODULE_LICENSE("GPL");
>>> +MODULE_AUTHOR("Christoph Lameter <cl@gentwo.org>");
>>> +MODULE_AUTHOR("Mathieu Desnoyers <mathieu.desnoyers@efficios.com>");
>>
>> ^ because this
>>
>>> +MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
>>> +MODULE_DESCRIPTION("KUnit benchmark test for the slab allocator");
>>
>>


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com

