Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40873606A6A9
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 19:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ArXlDH85
Received: by kanga.kvack.org (Postfix)
	id 4EB816B0608; Thu, 17 Dec 2026 14:29:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 476976B0609; Thu, 17 Dec 2026 14:29:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 364F46B060A; Thu, 17 Dec 2026 14:29:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1A3556B0608
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:29:58 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9E904140403
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:29:57 +0000 (UTC)
X-FDA: 85554465234.14.949D167
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011066.outbound.protection.outlook.com [40.107.208.66])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9C705A001A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:29:54 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ArXlDH85;
	spf=pass (imf15.hostedemail.com: domain of jhubbard@nvidia.com designates 40.107.208.66 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797535794;
	b=2nFo0RQksvdjRR7OxdOUlwH5DdllEVLG+AfQZvrlvJsiZJfCHe/6WZiglAI2V/bNICyq47
	p34spv8led+c7Y7Vh9fCXmN6s2Mc1VmUOrQCi5MkUhTcqHxJiG1gAQPzzixVqgYVzGw8ZP
	LeXzWGxFdGQBf560f5zlc0zmEhwH43k=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797535794;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iDIQNEFx0+HsBFmelhiL79KwPL+xDof+zt2hwaqRvL4=;
	b=Nn/l7YXXm3x1+1QGcr7YjlhKdi4o8pM4kFdsNWSdsCdk+WVF8knHna+p7AhDrDj7Dt6Rd6
	EjBl0opsPoLSxAKS1A/rHKTcztEtPr21MJWIZUD1jCnZdOaVUfGfPeL+ep5Sc7r8jFzC+W
	iea3zFkeJcKRAEontLAcbEU7s3NGXmc=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ArXlDH85;
	spf=pass (imf15.hostedemail.com: domain of jhubbard@nvidia.com designates 40.107.208.66 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R9elLNE55ijWpisjOucDHNMp1LmzplnM+kyy1f4Ohn0MirFUtZ1mC7PQtNJr6OK8G4AD8Q3VJe8VMI7I5NO+CJiu5f2WK0CF2stg0ll03HQXoGnqV4rS9nyf6DZwYXfID0D6O2N+v/8D0PJK4hB9SV8sXI/s2eTvMjKWESWy+usVB6Z3v7xBwJuhU7kDFpp/+v9R20AtqQ0AgpATzURVUB+zhHJhuO1T0QWSIEHOsLAck/LRH3RaKeVHo9Cm4NphGxV8tjkpJPV2vkfuKiWCf9aL3I/AWCgn5a8g3c02N7lT9sBi/NG2F/zly4KUU7xr9poLkoQ7ho22IN0FxdmbWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iDIQNEFx0+HsBFmelhiL79KwPL+xDof+zt2hwaqRvL4=;
 b=npK+Qvr1FPNUjo6zKoQ/hi5yyS5JqNUxgJMqJwoJTNw4iLb7gfRoQ0+g5d5FasVky8Y+DDXH8pk2AqkFjYo2LCILvH/qyMm26Q9ZKOnxk8pwlrGEwIKTKd13uy1qG4yprX2pC4KN96Ta9j7Plkm6wE7Mc+txce2Zhw4jiTj/WYgITgwiNAcMHx5YWfkp0u/qhKBR3C5HT8/AQQlpYrMwG0aXOBWS+3yhuk9ZgRuTncbDpgxeYUK9VwAo3OuX0wsRpBax/djlCvmq0yMu/0+laP/kiTg7430ImBVc9a5tDuCMHFWLyb2W4jRHdgshqImZzZY25QoKvU1fmxheMsWT5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iDIQNEFx0+HsBFmelhiL79KwPL+xDof+zt2hwaqRvL4=;
 b=ArXlDH85e95fI3bzz0EMwfR4svVHdvKRDN/22xLlhlZQ34N+oE+HHIooSr5zzd1m6hdjvi1BGUbbkqfoE3sL/xxIBFdI3v/IHjr0FO2i3Q1g/MLtOaQpFmenfogSxMHJazdtyVHBR/IBID1Kn1vNaFP9pbI9YfbJW5fGPfFQvu3RiBE75hIXQZuNObs4FJ0NVUraPULr768Z/R4xApytaEFX0XQ+ZmVAsphGXXQ1weIu8m1HG9SD8vohjciI2ZxjN3fMnESCVdBA3JQunWK4q1EzTxAEceNUDMysyLiUKKC57hp+SCpULtIok99/L75ogK8Lkdfg6mxJpE3MKV0R3w==
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by LV0PR12MB768130.namprd12.prod.outlook.com (2603:10b6:408:3df::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 19:29:50 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 19:29:50 +0000
Message-ID: <02854069-e927-4bdd-a379-488657530d43@nvidia.com>
Date: Thu, 17 Dec 2026 11:29:48 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/5] mm: gup: make mmap_lock acquisition in
 __mm_populate() killable
To: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Harrison Crosse <harrison@crosse.dev>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
References: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
 <20261217-infinite_mm_populate-v3-3-240e400d76e4@arm.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261217-infinite_mm_populate-v3-3-240e400d76e4@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR16CA0016.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::48) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|LV0PR12MB768130:EE_
X-MS-Office365-Filtering-Correlation-Id: 588446e1-951c-4ec2-8076-08df5c741e25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|7416014|1800799024|18002099003|22082099003|10067099003|921020|261102123227099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	nnk9rT7D8GfxDmNgg7c4On9qQs+9RjlPW2TeQYGZFrk/d2eoQleWIxTYwiQL/mh2DVU3K9v4ax17SzBmJxSauBhgG6nEWbI33wPi83FwAsB0nY+AhYtZRiVmnmhjaExrKvAY31Z9brY7HemFgG5BpvwJhmcO3w7PbiE36QHGwhCvFdxJFXyQJJubHGWToWyZ0xmOKyPA24NA/8swQw2VaWqmGLalWRt7Vv7vvCAf1+FLcNmVBeJB0ZjBMYzHB47yaF84Qfq8Rfac4XzyU9g6nQDSIQzS13ZlY3CyTG706GLP0p34MNhahePK60YMqfhE2BP48bv2X90kqa3gGe9UJHsxUHodZY+ENbUt77Tyvo54YRK8tmympjs60dpU4f0AFh1zKgJmAqFAIgOkY7R7hZN4MF4VJ06ksZf93rQG6iWFfkvmIkvcD5WVDd89JM4cvLuQxPIn8/BpFATnL8qKh5aLKl1vFKTMlFo+rcYaUyBXoG6fMElZLjExAlsFsfsN6U1bWZq9fbMT2jCVjWO/zUzYjU/5zOTftKENxGggRBXHaKQwhX2XE5dv2xWiogLwtshNJil0p+ensnfgtQvcWe3psIB1OC0IP2OqttUDYI5H1cgVfXhTM9h31cllGMSIeTZa7g6LgkNK3DMZAnmtNW18PzLEwpC9C1eaqwnF1atqpXO1JbTN2cLDtSSKUd3AMc92hpYVE8OAs1zcYjUCXQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(7416014)(1800799024)(18002099003)(22082099003)(10067099003)(921020)(261102123227099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UEkwZVJCL1d3aTR2SkJCbFl2K3FpMEgxWitqSktUbFlnd1lRelM4Ulo2cGEz?=
 =?utf-8?B?bTc5azl5dDVIdEpYellsRTFrb3VIakNBcjhSRUN5bldpUHF3U0NBRThKQ3FG?=
 =?utf-8?B?cGkvSlFhbkt2QW51YkZ3cE1kaDRxQ3Vlcm9xSDlPVERTYVpZM3hCVXh2YWJW?=
 =?utf-8?B?dW9FVk55L2NyTVFERC9KSDF2Q0tYMVV2Y3Bnc0RyMXZnbUx6SzQ1M3Fac1Nw?=
 =?utf-8?B?UUYvRXJOaW0reTdDNldvQXNFMFJXd2JLL1ljRmVrUkpmb1RtbXpSYXlockpM?=
 =?utf-8?B?TUZTWEp0RjZZSGNpUFJKQ3VrSEgzcVR0MG1oSVpEcEFkTjkzbmgydFhJU2NN?=
 =?utf-8?B?LzZBbUgva0lJcVEvLytwSm5kbzBCUUhBZGNqSm40aTFGUDE4VDU1OWhuVXpx?=
 =?utf-8?B?V0F0ek44WVM1QkZ6WmEweGRoWm93OFNvaTZmd0gyQmFzWmg0d281S0FLQ2Ir?=
 =?utf-8?B?RkRHWWlvL1FTTWNBeE00czJhaFhTZFh0RUdIeGJpN1JLY3EzeDNFVnBwZU5q?=
 =?utf-8?B?cENOcG9xUHZsMWZhVHpvbkY1czdLcXVzWlo4OWQ4Zkl0QVpPQ0tFQklsQzN0?=
 =?utf-8?B?VE5VN3Y2UVU5aXc2YmdQTFlPT3UxbmVqUmxFWStQOVVYdVk3VEtDSVJ2TGJP?=
 =?utf-8?B?N3FMQ3FSYmFTcklZL2d3cFJ4UldLbkIxY2xPTHRaK0IrdXRZdWJWSW0wL0dC?=
 =?utf-8?B?UjZKcUd0MkVSZGJZeEViS0M0WlZLR2NGV04zNVlBMHJ6UlVkZG9pOHh0MFRM?=
 =?utf-8?B?QXJjdjBvY2pQTFd5UTZBOEd3ZlVIcXBFWWhjV21YZUdjakRISEZjdU1vR3Ni?=
 =?utf-8?B?WThZbG1Zc2prY0xnS3NrQ0ZCblZ0L25NQWZRUFYzUThodFVMaFlVRFptQnhP?=
 =?utf-8?B?cm5IRUd4Z1Z6RndNVC9Mb2pCd1YyRS9BNWliUDBaRSsyL0p0UkhsdG9IcVQz?=
 =?utf-8?B?ZUNqR0J3bGpMdG9salRmYWJoWE10YnFXcGVHN3l4UW12eXJNRGZRK3BVWTVL?=
 =?utf-8?B?WFhaemRyVW1WQnFpS3ZBZkgvSzIyUUxYUzNIcU12bGdTOU5yZ1VVWmxWY1BK?=
 =?utf-8?B?eGI4ci9IOUVTdUVhRXpYQTJ6cjgzUWNvRHg1Q3RlRkozNGp4ZUZBMUJoR0Yw?=
 =?utf-8?B?MEdLSFFzM2UyWDg5Qmhic1ltZEUwTEVOZ2crSytOMnYwR2p3UGVTdFdMTnVD?=
 =?utf-8?B?UVRvNHhFUE1rR0VuMnlLckFMV2RsKzcxUU94YTNYZWN6cEYvK0VETGtnTGE0?=
 =?utf-8?B?Ti9ZNzFnRGRhbW5GWS9ZdWdmeG42TUw0ejR0K211SWJ3aVlwaXRHVEUvRTcr?=
 =?utf-8?B?VG9OQzRvVGl6Wmw4OE93K2N6UHE0SzNnS3ZTaXQwSTZBeVpoUGg1YThYUHNy?=
 =?utf-8?B?MGJHL3pWQ0M0eUFFZXA5d29DbUVlb1JobTM1QlR6dFhpQ3N5aGE1VmtNR0ZN?=
 =?utf-8?B?MGR0azY1c3R5WU1kZnNFQi81RUdoSjJKNzJybGhzQmJEL1ZGYWhwRERjRHhr?=
 =?utf-8?B?dEx0S2I5SGh5NjdQTWlqTHpJSHJOV0tSUSt4UktHTXRzK1JPc3V4OG9JcElh?=
 =?utf-8?B?SmtBYmF3WENTaHBrWGRUSjdzMXd2aTBGRlZMMEhsOG43M0pLNVBFbHhYc1Vu?=
 =?utf-8?B?T0FoNWNDOFc1VXBwVTE4UW8yZnNuVVFZQ2p0MjB6SlRkb0U4czlKUW5LdDQ4?=
 =?utf-8?B?bHV1RmlvbVJHSXU5OHZTWWlRRU5ZV1FRSmh2RjdsaEw3SEt0VG40WDdnZkxU?=
 =?utf-8?B?dXpDT3l6OUlVdDBGMUZuM3lkUTJqN2NIbUc4YndDeFNEWjlmL01Wd3hxU1dn?=
 =?utf-8?B?NzlUOE1rVENwdWVBUzZrTWtaWnJWd3YyNEJRNGpTT2FJQUZ4bWRhcWFmOWN4?=
 =?utf-8?B?OUlPc0poV0pnbUpSWmlvMTIwRkRoMWZ2ZUI5OEQ1d0VIdC9pODN1Qlg1VTdv?=
 =?utf-8?B?K3RWNzdkTVU0a0ltY3VmR01XMDlxbmRoK0NKWlpGQmJpYWtPdWpyK2dkei82?=
 =?utf-8?B?Q0xvSjA5dGRVYVZvTWtCUHM0aGRJdHRhMzNPNndPVkxmUDFkQURCT2lpNmxH?=
 =?utf-8?B?UzlrR3d6NTZLV3lXamxrZWVVU2xIZllCWWRzNDFUVGdhN3pCRS90M3dvZnNt?=
 =?utf-8?B?T2hkb05UQTNTSk9DcVdNdUtLSmpZeEROcXR2a1ZmNGVHakVQdVg1WVpLNDhW?=
 =?utf-8?B?c3FBekRJTGF1ZWNhb0NMdW9XUENQQ2hXUFVGbUY2RitDRnA3b21la3N5clcz?=
 =?utf-8?B?S1o0U2JZMFRBU0JWL013TUlNWkszczJLUnJ3N2dYWWlqYld5bGk3R2IwMjFV?=
 =?utf-8?B?MGk5N0R4OTNwU0V4MGkvUTkzVkRKM3NpaDJ2WjgyZFoxYUxhN3NIdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 588446e1-951c-4ec2-8076-08df5c741e25
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:29:50.2885
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zEDETwE+Xy2KCFOP11pinjM0hZXTekT5fKfAKX7CrRRJbzV4BZPUATCCn/OYNjJhZyBz3Sic4fZeOtCBBSXNaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB768130
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9C705A001A
X-Stat-Signature: 1tpyfr84sji7bjbpfr58j9u8p346qtaj
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797535794-54600
X-HE-Meta: U2FsdGVkX193HeyaMozN3xz4SKg/eDCAn/ntXCY6sFGr+RduxgTMaRXdgAFSI3fxidebg5/WWIOhV+6lTzgXst4cA8ueeIwI4NPF2kvK8ZQSWi/4FMv7Y6h0IRsE7QB3hqZ3dJv7hUfPISdxRxqHSFCuVNmHXf5a3BdF6txh+A0zRuVe3iDOxINMcfDDksFZqsElDLCDpCKYZZMX+F21usJ+IwPQAMcK1GlME/RQWSkdlGsJFrMbdtzcqjlNWItXDEUgvzMQuwamSrLe8Z4IabbXjGs6eQmm8dEylAP8XkXL8g5oYegR+bjBImhYztWnBrk/xINS7NCvlP63ake2syZVBblYTSb2XFdkZbyaebgk85z9UY6H4PtNHO7fIkq6OjmvWo/+gVLwmRaVjDLiGA1/P6RmlWyGCAinrOxy50oNp+bCQAOehg8XFGMs4+rDvT05/v9BuqWltSAUhpW7X1QtEqZUVKsFxhdgu9BdMw8Ztx7D0+6J/PQZFv7e8kSQtmjYHP5/JXtI3cYvTAGL8M9bLBYk4ctqeNwUHaFXshjEmG2E0hANxclxgNxUaLgJLWpbLv81Ddw3xx80+Xq+vS76FbS5z2Q46kgYBP95jXtyPIhjQ/uMCIuhxyszBzz+IDGUQnyHrhYoro6c3sx1EBP85I5MpCIJG4LDeFy3pNbGqYotW4vbRZYJzxADfms+oNGci/NRrxb3PiGElFrresB0InnkpjYxUbz7fFw9ALMXjh74dUUwsz7beLe7TctEejA9R2AF024LIGH/xJYquxKhcOjRV5Q5nNK3NhtpI4FpQ9rG3YxK8+ScVnco78vzFel4Du++F+IdKRQrYNecZAzMdRMBLUlXTb7xmvuWFmQUghaBoPVyxKiLY9iV3+nj5B5ByYXPbzRewQQ1gFninYaD2NT5akuTPHHBRJYLT8cGQcjtfgEBOsV5M2NB0RxbsrcoIKE8nrz4EYdicN/
 LpQ1TeFk
 AbWFhx7qJeCVETxBmxbj2Tw+WiMxlregsnQAI7mZLzXe8uV0F58rlkH2Xxz2Uvi60UOASj/igfdyEiXALavOZVC0mym87zvbB8SQPybwRFl0+ojWjY38KLkNiQ6X8zvJ+u9oxL+DeFl2cQjuJkxN1GMJcYKQn1rxWhy86VdhglskmU4Hs3/FM99t3QHMSd9/il0hn01lzZRdBAf5omSI7BPIqN7TRVq5jd5e2Z9kUCzsyKx1Ha/qYkIeyfQQ2076rEuJ2jUrBtFSCQ0dFPbTc2l+c6KHz+R5kZ6s1efZ+vNvIW7pP44kSrPg+qqVC4Uy1wXU181Kozvby97LvrsXWrvSfNmvHzmUy2b4I/yOR3ir9O6WBX2JUGuvUbPdIKGsw3RCdfT/ttFLmkuQWr96DSNdeXwOeb7aXD5DIb4U9cNdB8wBJosLBRTwGSEi0K8kq0UEBOxRTOYO/R0+2ULvsGaNC6N8/DbHqGT9kUAfbV9mgmbMecY/nsmfun4iPVQlKIABDfoi6V3AtD+6DdIoMUuA5R0tB3ag/8YX4+3sw5YPgeba5Z+BaD5wSwJQtNs4ws6Y+kS8xkZXSobSpU/ffXUrnJQ8Wu/Pv1gU/0M/j0N+s00fp+euZw4YOv7Wb8BndtvAI8AdMYzjUXbI79ZI5NJYyarzEHXW1IBHdOjlH9NRDnGqJSWQhWaqnTa2fs2d1k7ID771qfjgZA+xKkVuPVZiQmuoLlrmuKU1YnO/kmXhhRIIAvTshJVbZnjBQJf/h2JaywJ9EZPxwVYwLmLvX0eWPa8cwnrPS7qt5olL4igIY8Ze1T0NVYCHOXuoNiIqBbiJKSIqXFSuIlnVmXL6FOpiwiUeVYtmPYi9QxkD7NIsmJ7o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 5:56 AM, Yeoreum Yun wrote:
> __mm_populate() acquires mmap_lock with an uninterruptible wait.
> Under contention, this can delay task termination even when a fatal
> signal is pending.
> 
> Make the lock acquisition killable so that a pending fatal signal
> can abort the wait and make the locking behavior consistent with the
> retry path.
> 
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> ---
>  mm/gup.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index 2e564167c72d9..331c0ece3a6c8 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2051,8 +2051,9 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>  		 * Find first corresponding VMA.
>  		 */
>  		if (!locked) {
> +			if (mmap_read_lock_killable(mm))
> +				return -EINTR;

It's a fine point, but I think it's better to return what
mmap_read_lock_killable() has returned, rather than hard-coding
what we think it probably returned.

thanks,
-- 
John Hubbard

>  			locked = 1;
> -			mmap_read_lock(mm);
>  			vma = find_vma_intersection(mm, nstart, end);
>  		} else if (nstart >= vma->vm_end)
>  			vma = find_vma_intersection(mm, vma->vm_end, end);
> 



