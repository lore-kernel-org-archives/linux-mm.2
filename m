Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9510606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BpwdwETO
Received: by kanga.kvack.org (Postfix)
	id AF8256B05C1; Thu,  3 Dec 2026 12:06:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD0086B05E5; Thu,  3 Dec 2026 12:06:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9BE396B05E6; Thu,  3 Dec 2026 12:06:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 75FD96B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:06:10 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 120251C4141
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:06:10 +0000 (UTC)
X-FDA: 85503299700.30.2D5FEFA
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013052.outbound.protection.outlook.com [40.93.201.52])
	by imf29.hostedemail.com (Postfix) with ESMTP id 39134120006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:06:06 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=BpwdwETO;
	spf=pass (imf29.hostedemail.com: domain of ziy@nvidia.com designates 40.93.201.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317567;
	b=5pIZkP2a5yJ95aKA9KNJRpF/ggvKtqTg3ynRJZZcWqm9TJzsNTUVNpTnH4qldgfh/c6j5S
	iPFUX/iyNjJNd9pz9rQnMhlZcLykxtxVO/iWuRIhHNIV1/k9ueFd4Q6pXek9O2bvvOEAYF
	f30huEiiWfT69WFscyZO7HLC6R67K18=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317567;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kqEPehogcTrsTxUBb8DRmPrl2mALszecoYot+tPh5Ik=;
	b=ia0C0M5KE8wKFyZUSSywW1bTsyRzFwz0bk9reXeArHnoYS6RD9seW/Agm2rvVjqkvp0pv/
	DoYu1BSDuQfqT3DBsw5XV+mZgEJ3NgqTLbVx+Dtlyy8gEgaCg1wCHD2El19x0O714UBqxQ
	cx63f7jHBFLCL1+f64RpTwi/1rD2Gs0=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=BpwdwETO;
	spf=pass (imf29.hostedemail.com: domain of ziy@nvidia.com designates 40.93.201.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dCCxrn1VW0JezEMLzwMXGIbImJW+O8gENoixA6IOhVSt/J1uHUOtycli5zWNz4jaiOCZRd4cuhXANjo9IbTKE/Zd7k2IRfVFdUvXF5UJZsimzy7nhPRIKdxB+waDy/D7JZBecddnMrAENryhq0UBC7lU6VBVqa3T0oXHQf4s1+dwmhrpmIy276S9KQNTFeGFZYrEuGOauEjHYgcdTwjJkR4mGqfbn7v23A8fRlKglrc8GWYf4x8CyzgCUNrq0FdoMa3fvnSsj1oAAeRDN88lqt6fIR6kpQFYzbVMdBbbr5qxZ9Roti0zR8FBml9pKHIMXuhZn5VEv1gPS2Jyw1eU7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kqEPehogcTrsTxUBb8DRmPrl2mALszecoYot+tPh5Ik=;
 b=HX0n8vDGTwPAeO57mU61ozO0OplK0iUzWeXE9cgqS8rk1GdWayRkbJnyaIseUTw7Nj+g6O88wR2WhgOgYGR1EX6we2FIG+OOuRIf/QWICKy90vg6LOD7S1I4WDnKs0oj/EXDilZZ5H5RARQQDwR2WKXS4nr3GgkCoAJ/+Oxcm6Yav8L2o/k/XOkzVVHIKW29J51NVQXjRgvD65DfIXtIutNBTMspS48NejKa61wp8DT7CmrurZuZXyJ9H2d+AjEv8FVE5I/ommz2/dZY834GgNPZOkEH9OarsiMtwW74vR1g+47EzNUuxZ6GDLqFBz+bi/8EfmqX7i8OZOT26Idesw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kqEPehogcTrsTxUBb8DRmPrl2mALszecoYot+tPh5Ik=;
 b=BpwdwETO5kJtwJZt6D5jXaD2IfuPmE78TaQUaSXWgbfxtTrhrdI7JKiWxqjMSFyy+ByC7YHGm+CerAMnywbfyGFRy/VYpFjTklgcjXOAM+g+La2ta2wXnHGjsMt76WSoMhIE+y3KY/qVUJ5aPoCXVISjTbi38wMQypVjmGJGQNrOtvjE45q6DMg2G+Yy5D6WtGyeoe1R9w/ho9o0/XTa4OJ6xqOjbBXB5gMBSyzyVuGWnUKpIpDJ9Pk7yrjOPPjvzij71baXVcswSPNTTrBceoLDCuXhhsu4mT7QYwwnwGsIOMRy3nALBUdHeJ25btX7XBruY8xgyIVyB4t/zqK9bg==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS7PR12MB6189.namprd12.prod.outlook.com (2603:10b6:8:9a::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:05:55 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 17:05:55 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 12:05:53 -0500
Message-Id: <DNB9FFSLL159.2Z1UJ6BMHJ5DB@nvidia.com>
Cc: "Suren Baghdasaryan" <surenb@google.com>, "Michal Hocko"
 <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Mel
 Gorman" <mgorman@techsingularity.net>, <linux-mm@kvack.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, "Dev Jain"
 <dev.jain@arm.com>, "Qi Wu" <shijing.wuqi@linux.alibaba.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Kiryl Shutsemau" <kas@kernel.org>
From: "Zi Yan" <ziy@nvidia.com>
Subject: Re: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
X-Mailer: aerc 0.22.0
References: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
 <2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com>
 <3eec3d9b-bea3-4deb-ad2d-7ece5b85cf4f@kernel.org>
In-Reply-To: <3eec3d9b-bea3-4deb-ad2d-7ece5b85cf4f@kernel.org>
X-ClientProxiedBy: YQBPR0101CA0317.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6c::11) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS7PR12MB6189:EE_
X-MS-Office365-Filtering-Correlation-Id: 49701f10-7a6b-4cbf-e11b-08df515fb145
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|4143699003|56012099006|11063799006|10067099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	2OFSJFcltQyiaaPfiqyePOQT/1oMD2yRM6XTGMKmlhgdoZYr/hiijNb8uPcO99ybFn8RKQkYv0exIprqzoP5QeKqP+DuYMIVhgy20MYyr2FHFrH7eYbKmYmFId3gUPISWs1FlJe1KywYOJnvfSvpwUMD+A0jtu4zNMMqEo/W+BsYcy25r8GX360+LtSUsJzRFmuu2Vy6I97yRg4RDxvg9Kpk7nQWFnYusUOO3IjGZ6YFa7oalcucEzTMstRPyzuiuyvEg0beKTW7VqpAoqWQQMzccINRG51nMgSsou/mJI5IzfgbPzyh75oNxIGk99Nw22wmxCsZqzxGt2p7qvHBHG6qfdj+8Jt0UaEyk5RKuiKeBciA5Wtf0tivmNGowilbcgI3XtfO17f9DAqlDkoOYYxP3/TzxUW2EYghLjpyKHebQmXhKqWOIHy77tYP/njtKn2t8gzVBoyqOD5/CAadhSkz+BDb/G+CvuqFgwDc1nUe80tFx2qUfl7F7WB3RU0x7eOk+xdZJW3FSPvfWTk794cb++czAa7lvb10C2EVffzPrZV80k2IlDB/30P7WWJI942kNCyQnVMmPDSaIdYvBEFIafD8GUPXoqW5gmlx5/ZinusL3NNXxBS8M/jA/snzYGw/ULy+FtXkYS0gwnEnBBXuW7xc1ZLM3mKJvd0sGiU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(4143699003)(56012099006)(11063799006)(10067099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V2t2MnYrRzZpTFg0dmR2ZlNhdmNVWUw5NkJqK3EvRHFXUTJ0TlB2bUdlL1N0?=
 =?utf-8?B?Tzc4Z1E5Ni9uUkIxVkxtYVJiU2I3czJGR1VLY2hxMWlDRE5xSXpFalYvMGNY?=
 =?utf-8?B?aUc5akxGb0U4ei9rUFhLSDdqQmE0SDQrbW9DZTAvQ3hRcmRVRGFpTWZCSTBo?=
 =?utf-8?B?WWJENWU4dnI0REd0OFRZSXJ6aysrU0l5dW5haG1Fa3g1OExnc3RaMEhrejYx?=
 =?utf-8?B?WXJzZzR0UHkrNTI4blMvR0hRRDduajJEbk1IcjFiaUVqZ0ZpMXVqZjRkdmVz?=
 =?utf-8?B?UGhyemVCUjF4N1Vzc3ZHaURaZkFETENiWFBKazh1U01ybnBQeWdtZkwzWTgv?=
 =?utf-8?B?L2NDNmlJWE1ESVZadFIvNlN2WHhBMXJnTVB5Q0lHOEtBL3NvcUVxbUtZV0hD?=
 =?utf-8?B?R3BPeC9kREoxNzlFblpjcFBKTVdHenFHU2s0Wnpld2xVVFB6b2dZU3VKNWNB?=
 =?utf-8?B?dDFKMWxKM1Q2K1RFbWJGN2NkRitJd3hGRlNyZW9QYkJtVUJLU05UcEppYlZO?=
 =?utf-8?B?KzZHZmJ4VUhxblBtT1F1bXVkMkFmL3RPK1h4ZnliVWdpMlBqLzBCNXZrSUE4?=
 =?utf-8?B?MUVvM1FHdWdBZnZUQVVtd1JlSjRXcFJIeUwxanBremYrbTdTT0RWbnRQUXA5?=
 =?utf-8?B?U2s5MTBvMGV4Ykt6LzYybHNVSE42UWZaRmtnVjJ3REZnYy9ZcC9NVnB5TU9E?=
 =?utf-8?B?Mm9qQ0tvZXh2T290RWdWQUdNb3I4TFJnUStXaHl6Z09QV1JSZkdhdkJpc3VB?=
 =?utf-8?B?V3JjWjI1a2FSclNOM21pRXRnMlBlTUtkSUo3aVhSdUsvSHNMZTFHMUNad0hN?=
 =?utf-8?B?ZVBBTVVEak9qZE9QcDhjbHBrL2MzYXpsbGdzOG1DdDA5RHFYRDRoMHhoY0Ja?=
 =?utf-8?B?Q2l6VDd5OGU2UmQrWkJ2ZWpxOStCc2lCSGJwcWlGMmRselBkZUsvaGlyWDh6?=
 =?utf-8?B?Yi9rSjBCMWhmR2dXYlFqZUlMRWxjNk1rRW81M0lVZnp1aFRNNnorQlpaTlRW?=
 =?utf-8?B?V1ZhTEtrU3FXY05pT2pHOWJQZUt5Y3hGZ0Ixd0NQMTdXQkhIa3FzeXFZbGNq?=
 =?utf-8?B?VFBzUDJXUEhNUjVFV3hTbzlva2VBV0lFM0dhM0duTkkzOHo4YjEwM28xdEdh?=
 =?utf-8?B?TzdraVE0WlY2RU5PWGdjWHpzQjByYTJVNHVqRmxkZ3VOTUJaN1orRFVDZjBN?=
 =?utf-8?B?WVJpemVDRktWMWYrYzlGenVGeGJod1pEWFUrVUhnd2FQOTRObTIxQTloR1Mx?=
 =?utf-8?B?b0FUdnVVVUhmaE4yd1ZRQmI2NzRRYlZZbUh2eFIxeDU2cENZbTNFZ3NnTUt0?=
 =?utf-8?B?bHZFaWpyK1ZuanNHRUhHbWVNMnFFTUo4d1N4ZnpHTmY3d3hzZGRhWmxNeExM?=
 =?utf-8?B?Vm5JNm9vNnF0REM3dkFpR09EanhJK0Y5U2QxTDhzN3RKendlS3ppNGE1dk9R?=
 =?utf-8?B?RzJaR3NLck5lZ1hXUWs1YXNhMFZNM1pmb3A3ZGRJQjQxSE8yTXo2cFpGeUN5?=
 =?utf-8?B?VjNINkxUVU5BOEhwbHU2ajJRVDk1TmQ3cVRSKzlPVGI0Vk1rQ0dXNmtNVzlY?=
 =?utf-8?B?VXJlNjV6TGJraEgxV25ja09ubjN2WDZyMmdiNmtib0M5RG5GNmhJSEFVUUpl?=
 =?utf-8?B?TXhINGdhWklocDhoNGpKaTdHWnYycWl1WXZWK2N5aEp5QlpYc0JNUVpOVkFx?=
 =?utf-8?B?SXpsb0F5bnVtd0V5NytSeHNmQ0xiQnd5NWJ4amNQcG9mR01HdElJTGI2VXN6?=
 =?utf-8?B?bGJGWVI0OWtjcWdFS0dnbGhWd3hFNU9RK1Jyc3laL2FJc3U4eWlvMno5RFZj?=
 =?utf-8?B?aTBtclRCdHpNN25CQmZNTVdSQm1hQkFYVXVTU3h0RGd6T3FtNjMzcVBWTXlw?=
 =?utf-8?B?Z29Tek9qaTlaN0QvOVR5aEp5VGUvbWhJQkovMEU4eDVEZlVBeVZ2d2tQdWMr?=
 =?utf-8?B?L0RnMzRGS0F6SHZMcm9KaUl2blN4YVZWaElsaU55ZEkxTEgwZ25SWlJzUmdt?=
 =?utf-8?B?S0FIOGJjNGpXTDdFV0puUnFOMmhiTzNmVHlzdTJrVDRadXQ0bUR5OTFxdmNJ?=
 =?utf-8?B?NHdidFJySTFWL2lvTEpPZzJyS0lJZGJkQXpiZEZnT1pDTjlJNmxmelFPWTl0?=
 =?utf-8?B?STBzOWdMckFnWm1jcFdPMnUxRFFJbCtROENOd3A1bTM3dTAwc2ZKRGpSYlJW?=
 =?utf-8?B?THRGSGcrbE0vZCtPbHZiV0VjYy9QbGRKV0FWYld5RHVHMndtMlZHV0JiVmpF?=
 =?utf-8?B?SmJtL29UQWhVekF2b1JjekNOcTR2MmtjQ1Vzc2xGSU9OOExnbXdBR3NwZU43?=
 =?utf-8?Q?nm3/Lb8gD/FVrDvRTo?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49701f10-7a6b-4cbf-e11b-08df515fb145
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:05:55.0308
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KyGD6BVDY/jg8J0KZhrBPz6N3rDAB2cXdCJqisAeMKpXuwb7BjHm7uEQ3+X8g2QE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6189
X-Rspamd-Queue-Id: 39134120006
X-Rspamd-Server: rspam03
X-Stat-Signature: xqmx9idwyhb7bq1w1dhzbeai9qyt74zs
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796317566-105145
X-HE-Meta: U2FsdGVkX1/1vtIJoF9+aptL+dQOByHE1QD9SPkOoduegKCLPWqQTEbsEVqiRMG/oz6oLS7t4eGZSiNdz21UOxSbMCFqRhXNVuXOIALAXODw0v5SGL592QyI6Bt2/Dmp2/XxN6qOQNuM5Tnj+e3PbMSKyNyXmtHkezUeAPNKq38V5tR68L1OrNuvw4n0naS7XP8tjghyJRfHZIqYNW6qQmO1qzoCqif9U4h0YnbafX6vkptoHrZXaIl3Q6i3hGZ8pxlWAAMR7C67qa54mdoK1jqd0zGJ/J79Qnyj9SQrxXvVvfmLkYQTCqiXn/Q9Ol0Q0UTUUpmnNkr8bKiMkqinkoKPaJiicOK6s41alO9Eul04n+1PpOmZsMUTD8CsH16PGXqGFUfNdqNhh7q6VgnFMbLO1v9psumX//G1Cx1L6HX0Ob3Jbz2Dfi27hesNXPIsqBYtg9bI37KikZtb8tbK+4AQogaHz6QwzlCmYWfLgwgZ0+fhz/rNYEt1Lm/axfrlSnVLv0JESCt8xnS8rQcOjJfIgmTaTjhAuYwBk0+a3ybDC8dJXxRpmFtSLwTbHMv05ymoz+U7LVLZSTOTPsP6dQD1TkLOwB2YOoPwVizCBOOoL1xjEJ0Py2HkcKVjVE9VbvzSsEPCxZlUUb/lu0P1rp1XjiHA4hjSThxbyO2lHqF8LkrmGPI3WLe0cemFyii7SZUa60V0qTyicKy45yRKMVGS7F6VEzg+5u071X5YHE6iGH9g+LF3wi5sdgedzyYfu6EDJmJxhWR3hutpdFAghpxyL3mWPEmzhcVYB9gPo/+W+dJEQhfE17LsFAojlaoY6vYrK+kBwUsgZENf6Cg3c9HpfasNqm5GOX0HEq4KTVVh7f0F3pjs0QlkDLvEFo2Ew+xn/fFeShZi6ZvJP+a+C5fXoaJfANecPe4vyamG7xXXDZsTYfbxCgFAS41YA7tLZfi/zEXBn2TBADjOTzo
 AVPpAAkf
 du0akTstUKO/NN6fbLyJjQAcY1p0HkLUvZqNt7ZcHr3PHxC6OKRqrzge44Bl96ZaLCwZf18gcBHwvK2l81vwlug13mdQ0jeoeZ3UKOMyg40eW1S0eMgXeIIvLiOmcqlIt7e67pE9uWDUhnn51hof6QOL0uOtvr/0yX6ik+q+5/n1sGoJP08rRn3VEQ82DgqQcm+idFL/JWe5j8w45l0SvGH5AO9onUT4mxYBvn8sShEHfXSTr0gYroDZcAMY5w3M9nu/k4ho9OtrIWql9YNET1CkHQhbbTFKqnU6/YV1A4Kuk9rX/69mY4DF/CMbaiBza04RfooooQuNwPf4t/53CfWYTYiH+tm9rr2Ey50+iYUDl5NX2EF6zJmBowQpA6QM/xhWHqcRPTy9TZAKyYTtCzYjQJqk69GO7771W9WhBFB44i6h+Kvvx6HKZNaHMz2Png3c72egtToEQzHr5tLLDNfoHD33JkFVY8x+cal2YUa1iCiQrzd9ncRnSueISu6DZhamPGhehGsoyIFg7g38J9co7vbwrlWBLN54A0fvg1scQL6Lw+0APoIDpR8sB/YXh5nEae/fWLnnUqdl4cQTqvmfte3Lu/YSovDwXboRChkf198Ih7SgWGN77f37qYRDeD0Q/UWoG2373U0gb2ReGotGAWk+TFGs0T71NNxkh4KeFRtAcslcbwvAzxnrC5ARGlmzA4JEnQya9tGntbV9ZXUnCfjx3+ZFC9Qrd0saMn4aaxEwFY8Fcp8UVPaFMO3bfp0TGHzEgfFNnViJJfBpXUwa6j+RNFHBWlpUgnPxBYnCC8hoYsfnJ2muVhTKtG3/FGXL56CCvJvZxd6+HNVbnaLEPnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 6:03 AM EST, Vlastimil Babka (SUSE) wrote:
> On 12/3/26 09:34, Dev Jain wrote:
>>=20
>>=20
>> On 29/11/26 7:53 pm, Qi Wu wrote:
>>> compaction_capture() filters CMA and isolated pages but not
>>> MIGRATE_HIGHATOMIC. A captured page bypasses the buddy freelists, so it
>>> escapes the ALLOC_HIGHATOMIC check in rmqueue_buddy() and the
>>> nr_free_highatomic watermark accounting: a plain blocking allocation
>>> can consume a page reserved for atomic allocations. HIGHATOMIC pages
>>> reach the hook through PCP drains, which re-read the pageblock type
>>> before calling __free_one_page().
>>>=20
>>> The gap has existed since capture was introduced; commit 7e8756d7ad22
>>> ("mm: page_alloc: fix non-movable reclaim storm in defrag_mode")
>>> widened it by sending non-movable order-0 allocations through direct
>>> compaction when defrag_mode is enabled.
>>>=20
>>> Refuse HIGHATOMIC pages like CMA. The page then enters the freelists
>>> and the allocation falls back to get_page_from_freelist(), where the
>>> reserve checks apply.
>>>=20
>>> Found and drafted with AI assistance (Qoder); build-tested only.
>>>=20
>>> Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compa=
ction")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
>>> ---
>>=20
>> I think the main bug is about policy: IIUC a non-highatomic request curr=
ently
>> is able to take a highatomic page only via the PCP. Once we are in the
>> zone a highatomic page can be taken only by highatomic request.
>>=20
>> So with that in mind I think this patch is correct for its scope:
>>=20
>> Reviewed-by: Dev Jain <dev.jain@arm.com>
>>=20
>> But the bigger question is, compaction_capture() captures a page for an =
allocation,
>> with no context as to who will consume that page. So for example with an
>> ALLOC_NOFRAGMENT request, we could mix allocations in pageblocks.
>>=20
>> So perhaps there should be a check after looking up capc->page, whether
>> this is suitable for our allocation.

If the page is not suitable,  capc->page is freed? Or we hold the page
until a suitable allocation comes up.

Probably we should put more info in capture_control, so
compaction_capture() can make right decisions.

>
> Let's CC Kiryl then...
>
>>=20
>>>  mm/page_alloc.c | 4 ++++
>>>  1 file changed, 4 insertions(+)
>>>=20
>>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>>> index 2fef4092c913..4443d715df2d 100644
>>> --- a/mm/page_alloc.c
>>> +++ b/mm/page_alloc.c
>>> @@ -735,6 +735,10 @@ compaction_capture(struct capture_control *capc, s=
truct page *page,
>>>  	    is_migrate_isolate(migratetype))
>>>  		return false;
>>> =20
>>> +	/* HIGHATOMIC pages are reserved for atomic allocations. */
>>> +	if (migratetype =3D=3D MIGRATE_HIGHATOMIC)
>>> +		return false;
>>> +
>>>  	/*
>>>  	 * Do not let lower order allocations pollute a movable pageblock
>>>  	 * unless compaction is also requesting movable pages.
>>>=20
>>> base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
>>>=20
>>> Notes (not part of the commit log):
>>> - Checked against akpm mm-unstable (890dc639d8a3): compaction_capture()
>>>   is identical there. The in-flight freetype_t rework and the
>>>   "claim blocks captured for non-movable use" RFC touch this function
>>>   but are not queued yet, so this applies cleanly to both trees.
>>> - The hit rate of this path can be observed with the
>>>   mm_page_alloc_extfrag tracepoint (fallbackmt=3DHIGHATOMIC).
>>=20




--=20
Best Regards,
Yan, Zi


