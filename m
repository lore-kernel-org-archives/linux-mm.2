Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D16E0606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 02:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Sc2CfR14
Received: by kanga.kvack.org (Postfix)
	id A80DC6B00EF; Mon, 30 Nov 2026 21:43:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0A536B05B1; Mon, 30 Nov 2026 21:43:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8AB786B05B2; Mon, 30 Nov 2026 21:43:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4BC636B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:43:25 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9B523A0C4A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:43:24 +0000 (UTC)
X-FDA: 85493867928.04.8459C34
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010068.outbound.protection.outlook.com [52.101.193.68])
	by imf21.hostedemail.com (Postfix) with ESMTP id B44201C0004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:43:21 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Sc2CfR14;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf21.hostedemail.com: domain of ziy@nvidia.com designates 52.101.193.68 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796093002;
	b=VD6v+Kt/CU9L/mmLQHjwfd1PNZ21XEZz3S4yhzZIHBPnj7TwNoC3tFVgV/I77QNGEdWj93
	RWq5ZJbZqCSU1P3RL0qn5WxT9EnNDpqtoPmytpaGgm0nUNNjHdK6PVVczoYd4/Qb0gEHyA
	Ky9OZj4M5W1mMvawFVcKvgFojMFu0OM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796093001;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IUc0w47WN7Oe8yL8+rTOW7hiitJ4OgUX6Q3dXrx593U=;
	b=41eguGToquIbUCbrNlomsAqDwsFZNDi81Wv/eSmdtQvRMeQ+afg3ntgSNoK61CC4eQdb1K
	ILFNxnhMKyJQbsMpVDvPQo5Z8IBO+TQgnqF8XlEX2hDLC1QeVxF45F2kzCIIZTwpqFM7Ul
	Ytbzc6GA8UN4Buw9gwx6uluL5bPbt3Q=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Sc2CfR14;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf21.hostedemail.com: domain of ziy@nvidia.com designates 52.101.193.68 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cydiVl1je2abUnvJKD3kG5VgN8k2UwvmqwctihMHwLCpY34Vof5lHh6OkW5+oH3+BeiD08P8tgzet1UiAhAg/wSiwFrsCY4l0lNHY55lGROo/Ys9O02R485nlEJInPFMwavVbKOKB/s1N1kSkJPx2mhNB1E5nUeA/D2/HAkFbQCnw5+9L+5sEFKiQlLO/onm+so49Yl4MPqG0VtSgjrcI6wrgG6zk5BqvqOJj1deZSTBa0aFLcmpjyX+gi5/TrCj7Tw5VF0bU2cvsTerGMxJsPmyVmjZgq/Je2DAmSHIomCUKWa7nnIFyU7pmSN4QumH+8+Tv2FtTNZsfxCZM0C9NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IUc0w47WN7Oe8yL8+rTOW7hiitJ4OgUX6Q3dXrx593U=;
 b=D5psZ4dkO1LHTf/WnZOPcprJzPDj9jTWQZEGtddWb/alIR71GU/L0pmSIP8mItGrYtejO6Zjt2ZbNt36YhLQENVDNvI/yKeK4SWxOoSgHHGjCrS1UKaJb8ctxfo2DbTj/xk7TLP3D9CXNORmMlOMXU4/HVuSFFkjgT46rCEcAyrwoscfDxJ1XuM2CBpXCj+GkEkPwQMJzukPDKZdU9juRXWRLtr2aZMXOxPdfc2NnhyEtj0TOSsC+Bi6oMTvjyDUeHjzhh4yVOtAIAD95td1A61plKjsGxy3HWO7j4xZ7aY+Zs9Z5bkEABwDqBPN/+5b6x2vaVQbB4Hx4Km+fRGHIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IUc0w47WN7Oe8yL8+rTOW7hiitJ4OgUX6Q3dXrx593U=;
 b=Sc2CfR14tj5bAjdL1HySVpdMBtapPskuwC6ssNGEmpZ1H5TyQGQMeGZ9ddSu8PN8ReHWNyoANVV0CK+W3LSEubMzvyvaChCcegngOpFeeoOVjeM1ofMgH6REQSdhm2wzlFu6c967NH8RxP/+adFTqwrFcb+zwlJrmhVptL5N27kU7HIc9zKUTbMr8UlZqbRCS22IIo7hse4bXEgIhKsQYKEh8o8J2izdNt81BM/suhnoUvuZjIX4bEN7yOCk7qkdDzydpbDA8jxS+H6eMR7oGE6cZ1jwR8dFCYTbKR4i1Wssc9ymRSAJ0JzW3ixoXoEpuIrWHvvNY4Tz9qWEDvi4iQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CH1PPF5EBD457EF.namprd12.prod.outlook.com (2603:10b6:61f:fc00::610) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 02:43:14 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:43:14 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Zach O'Keefe" <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>,
 Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] mm/memory: allocate the deposit page table with
 NOFS in do_set_pmd()
Date: Mon, 30 Nov 2026 21:43:11 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <A3AF25CB-3793-47AA-BBB8-FD0A065129EE@nvidia.com>
In-Reply-To: <20261127091344.113688-2-azpijr@gmail.com>
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-2-azpijr@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MS-Reactions: disallow
X-ClientProxiedBy: MN0P222CA0029.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:208:531::34) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CH1PPF5EBD457EF:EE_
X-MS-Office365-Filtering-Correlation-Id: 20234efd-73d5-4802-e90c-08df4f54d8c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|10067099003|56012099006|11063799006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	FlbTzu/buz/w2Oxv+O7gqb1IgPtQAqv8O7xb88bKUYQGvUwI8dar0FOjz+2trHK/GcwU3TJ7ew4dtWUByt8Sb3sRCOMm/U2982jn+2QAiyD+xl2Zotg4rTZIk8tpWo+pYDwFfBK4CSSsYCkDI6MfPiQnDPO3MW6CShTzQcgAz+OXQeJfeuk5wqkYa4ZS8UbyQMaNedX7SWNMUhqjh1IN/HtxQiI1R2yS5cPktPhlxss7M4nIsioK/8fpAqk/JJICObsaK0eTgzFMJtl095QSum1NUsL9AEr9JaD21Pxr9tumeXcUe5lPe2p0WfozFdJf8RRfBJAgtu3cso1CdHBIXjYDnLNUDnSguCPyl3C57iE5z8oQu+mhb7NM/SEgBarGag3FWMw4NFTmsHoYMhvIwSHb2lr5d6kaRsoP3vj8OkQpRcBEaRzv1SReHo7D0MScCOV/LTi+i2TnyZC46m6wISg5hWbA4VCcVRysxPQaeMWwLbAAL8brzkJIO+5X33JEO+ILCrtwsTmLI7OGzqwKR1TObcsm1tNLmyttw99IEZ6ji63CB47t0nJXcbCV/2z46WohBfjypI84u/tUMILqfHoEk01VpAbC4VeS8GAVbUQOg0wpp2aeC7jvK0LETi9tCUqp7fNkA6rtsOe8L8ln+cA/kmdIX4nL7NrdkpmaPoY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10067099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MnVDMExiay94V1pxeDlGMTc5Lzh2akd1dHZMRGU4a2hYVXJTcTUrOWVydmZV?=
 =?utf-8?B?NWxJdXh1SWJUY0dpalpxWG1xUmxQdE16WDI0YTM4UFoyZ2V2S0tTU1drSGp5?=
 =?utf-8?B?c3hJTUdVbHVjYkZQZENvWTNiV084TXZHRFE4OXhwQTAxZ3JBcXA4UXVrOXp3?=
 =?utf-8?B?Q1FobjZWZmdxUlBWYm9EM2pPbUhrVENWRGZTUmRWSldySEVTcnBzKzZYOWM4?=
 =?utf-8?B?UFNyVVhzOS9CdGNmSkNzZW1IWWN3UWx5NmJWSnpNeHlPalFKQmFiQWl3Y3Jm?=
 =?utf-8?B?V0FQZXB1WHFxa2N2ZlF3cDVibzhHSEdIYktMdm1KZlhhLzgvS3JDTEhjVC9j?=
 =?utf-8?B?YUNRb3VFcW5FT3V1VkxKakRQNDhCNDRIQ0RmdFZWd3Z6YkZDSk5xUTg4OXVS?=
 =?utf-8?B?anREeW9wUEEvN2FENmNzN3RzTkRYMGQ4cm1lWVdNbXpLcnhnenR2MllDczFw?=
 =?utf-8?B?RVlEWWx0S2JKdXhNWVFBWTU1NGRIdlF5ZTk1MERoR3dwdGhMRXFkbjUrOGV5?=
 =?utf-8?B?MHdpK05DRG9YbFlXVUpWcG9EZzdXM293UlRsajNIa3V2ZmdHY0JpcXBOWEtG?=
 =?utf-8?B?MTZLeWlySXhFY01UZlZsS2hHbTExTVpWZnJySVRWZXhiV1BhaHpicU5kZjdo?=
 =?utf-8?B?WHBEZldHK3VteW1SK2tDazlkQzNXdXdQVC8zVzRRNFhFLzVla3BhRnlLNjl2?=
 =?utf-8?B?U3ZkajNFbCswdWRWRTdwR0VtdVIycnB3Q05ESjVtamMxQjRudExYMlRzMDNV?=
 =?utf-8?B?STg2elNzMnBLRzM3ZXo5QWJqM0RxQUprUTlXWTgrL0RFM1BvdmcxWVRyVEN6?=
 =?utf-8?B?L3hvYytaRld3cDdQblkyUjd2eDhRcEdUL2hnQ1ZmQXJXNDFIVnF3Q0hXeVRn?=
 =?utf-8?B?N0szcjhtb3paNm5ZNmY2NUJnQmlENThNcFdVOG4wS3czMThBRW5WK243WC9M?=
 =?utf-8?B?ZlVoQzhRYStuQXVFakFBaHVONU1vY2t2Nkp4RGpNTFhEMkRyOFN3amFRbldN?=
 =?utf-8?B?M09OcUF6S1BjcmE2cjMzSXpvejVJTDZrWVNLeVJiSkp4N2crbDdiZ0IzY0kr?=
 =?utf-8?B?cEQ5UnZKdUhsd3pwNzRnMEZRZy93cFFmRlJrUmhSbzZ1YWMzUStiTWlJTUpi?=
 =?utf-8?B?anJwOVZMNTdmR21mTnF6Vjk3L0VKN0pPeStNbk9TenNrRUEzY2FaSUd1RjBy?=
 =?utf-8?B?OElIUG5ibm56L3N1QVc3OUFKcXUydXRrdlFmbDBheDZXSlpscHZMaGJ4T005?=
 =?utf-8?B?SDRyVEZsOGpFWXg4cXBmM283Y0E4bXc4RldZUU1JOXpkV0NLa1htajIybklN?=
 =?utf-8?B?L2VQbW0wVmNiSUZKMzZXa1dnRkdFS0kxUlUxZjE1bXJkTmRxTmNSTnd0ek1z?=
 =?utf-8?B?MDNRZDJNclQzNkhDV0JWbWJndzJrQUdRa1kvdTh3U3R3YUJpYXRCMFppaE5B?=
 =?utf-8?B?dkNlMjY2OU0zU0pkVFhUQ1hJamNMTStUZThSQW1ldmN6TTg3S0wvVzIvcEpu?=
 =?utf-8?B?YTFPcDJERGJ3dkZiS2xxYmlCM1Y0bXQ5K0RZZTdXeUppWm1FbUttZ2t3MmtP?=
 =?utf-8?B?VEZTdWFIMUtvTW1ucHFySm82Vi85eTdCZERIZTN0cHNRM1JMQUNRWWM3Ykdt?=
 =?utf-8?B?NnprR3I2UEpNalNDZzlMcmRqWTAvK0xYZFVDZGczNndyQ1RBaW05blNpaHRx?=
 =?utf-8?B?c2ZWRFBQQXF3SU5TaFhMcE9OdjEvK1M5T2VHcnR3TjkwU2hTU043NTlXV3dm?=
 =?utf-8?B?Wmo3MzI0WDVrY1JvcysvSjdKTjlCRnBjQU0rdnVRd0V6Q1NEQ2Yzd3JQTXVS?=
 =?utf-8?B?U3ZoYUVDOXVWblV4bGRFcXd3bmpEblp1Z0dydUM1OXY1aGFHMmF6dGtOL1J0?=
 =?utf-8?B?WUFIQ3ZuNGJzd2xXbDl2T1I4Q1ZlbFVOUnlTU1Q0ayt1azh3TlpFQjJSai9D?=
 =?utf-8?B?SzltRTIyZWpxbzBGZUhYdDZpK0dpRjNCN09kS0g0UExWbk1OaHJLR0V3ZnFa?=
 =?utf-8?B?c2FURnZlVFQvNm5oejRXOVhhUnlwUE50cmNJMVRTdGlCOVRPSDlwK2ZoN0Fw?=
 =?utf-8?B?MkxaQWwzSE83d1o0d3VESVJRNXlobyttd2pPMWZSTmlndUFwUWh0ak5SMGNL?=
 =?utf-8?B?N09RRE1sUjUvVmpLRDJ3dklPcTc2Qng0VHNDRi84QXk1a2pBbHNhWGUweW4v?=
 =?utf-8?B?NERzVENWdml5TjdKVnZpdFlBcWxpOG9OcjVjd0ZEMlplK2x0V0d5SzBoWFgw?=
 =?utf-8?B?bUVNR01vYW5iUjA3TUlwK2lnVE1XckFLMDVWMFNUZk1zOVZPM3U0Si9UcHFI?=
 =?utf-8?Q?V5fkSVkBu244S9IXcS?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20234efd-73d5-4802-e90c-08df4f54d8c4
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:43:14.4213
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fb/wVWrcNPGhY+E5XYMT9dqCwc10j7edVRQs4yPlgTO5n2g9lAD2fzdh5MvmxqPQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF5EBD457EF
X-Rspamd-Queue-Id: B44201C0004
X-Stat-Signature: bqqjikpefj9tnjokpj6a8kx7sw8up7uy
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796093001-242657
X-HE-Meta: U2FsdGVkX1+G2/YhI7IDWOn+fHPMvWQrbu/6UIl1eWgZ9rgwkbGkWWivACzYiYL7gpzAjmoVT0Q1hqqEYvv23euiDYnjo2LN92mwzjMpKC8UStLKOGVQudtIY/zIn+m1Z8b6m5qNpsnSvxWnnxpcVfggvxEAwnlNeilLC382xSjgm96vgq/aqg7Dr76VvDo91clLV5HjaCgE6VCOdyAb0lzTK7afjseBcD7htosGJ+nrw4v1b2e60KxMmi1qvKTwbOajfF6QysyOkELZPpSlLB5W0M8l3bw1KKWfwSgoWeLa3CmXK+AwhkKcKaMJRq9UCX8jjXNrjOb5WdfxiEPqZ0H0KPF86EOXdMxSNr0EzaNR7nMKAC823issWUFZ6RovQEC23PE/PFGYyCWqqbCIQplPfGz6RiJEEemBhyLXc2HzbdoJfP2n+R7jN06hINVWbFVWHba5QfzOM3qxjZekMEayPe6iaM8jsU+76/2TzC79xMUzHM903FtNos+Zl43BBflMMc/z7ICL27GDvQPT7h0UQnjki71NvEQSr0Xhnb7xma/ebyF+OCGnxJAbfG2dDNzZmLc6csL5fMb1Og/K9zTPayYev30KbIfn3Ed+bAU2in7jeufxTPF/LyLO8Ysy/Woej5+X89zNN9v0sj8vmAT41UVtS+/Be+fNWsT0mCu6iPRMlIq3YT36iWB5trT3br+8Xh8awipwO6iPZoiu6cDcfF1sDWKp2WS+QtgjfmG3NSa54cPoQVbWbD4wNuyWQqigdZn+HqH1mrXeJnvIO9JGoDbOYQ9s85yPwefaKC0ufbk5gy/sBE5Tjc/y4hSZBKBcR3E3uQ0EEiOP3LIxsUcvgCvG4tw+NeevcwiXGXJJ7Xh0MptXTTBLiPcpd1EeWYsLavbLA4DDHwwP/SRMhqzmhcG9ZWq5JZq+YuK2WzKi9nwIHhgn0Q3DgIlL8cmkFu5GUc9lWZIvRUhiemB
 eDy1PQjr
 qL0fRa3qoXQj8ds/xMg7SAKpt2+JnPePGXiPH8fcFYC2QBwYCtV+91pYEdL+PSJ8dTE0+GfelbO1oTNgVK9saS4YhlVxgGAFTtTJuZZgBFNDboyjJe5RVe9+Bm+XEf/5f2A3HfewSBPP2zY3Hu6hIjBOlyLcc5soj4yljWizeDS4gUW/QrEcicxEr716lBuyc5XBXWhlpzS8g0IytwSkH2q7mmzTOJBlxzidhn2Tpp2Gj7KXpSMnni7K+S8fDOtAH4SQHjsW42JKuDeOhoLcj/z9BidOQVhHxTBtZHp2XZIZRyz87iHlDKI9K672gaezffMcNYGwmuFsfXx03crMfmRHt3oy9huXS5ULnP2cCw1JyZYvCV+JZ0CsPUdNa0icsZcPEvboG766lLO6qKjYfvLNXsqf1YwWzgedS+NQr0SsRC0rRnZ39IgDXiO3DR/1LXkXUwN8QV5cOMkHjkvufE3LGyJULKIgfw3KnjvAExEgaxUtKhGo/2o0Vf2c+36n+BfT/grb/frXHmZjxAOdpV2vLzHzFkQp3m+YDZqrIZRqG2hKZBMu8XNpcj3qKA3K4BEPz/JyEM5z+jCbV10ICxKCt68BKYzs4eiknJdYPvwqbw5ijmiX/RMxjFVRD8zGmKWMSQrhpKT7LzpPZjdcRWA8ErkF/EsNU+DxzxsqnmTkYH84NM5UVBeOzx7kQhT5LxrtVrlBSX4jmHuE8SmkL57bd0M+UC6Le2guFDcJUozvap7HXhRDYFxQerS6kIteAJaf39PYThZQeiGejuBDMOmZ6pvepGzmKFjVmfT3+Q+ifJuHPFAJp/zsJJvUGzfTu/yS3NsnEm5ChSdI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27 Nov 2026, at 4:12, Jose A. Perez de Azpillaga wrote:

> On ppc64 with the hash MMU, do_set_pmd() allocates the page table to
> deposit when the caller did not preallocate one. Both callers that let
> it allocate hold the folio lock: set_huge_pmd() in khugepaged never
> preallocates, and finish_fault() has no preallocated table when the
> page table was removed after __do_fault() checked the PMD.
>
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim, for example the memcg reclaim deadlock on cgroup v1 described
> in commit 63f3655f9501 ("mm, memcg: fix reclaim deadlock with
> writeback").
>
> pte_alloc_one() takes no gfp flags, so allocate the table in a NOFS
> scope.
>
> Fixes: 34488399fa08 ("mm/madvise: add file and shmem support to MADV_COLLAPSE")
> Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---
> Changes in v2:
> - new, replaces v1 3/4 "mm/memory: never allocate a page table in
>   do_set_pmd()" (David)
>
> v1: https://lore.kernel.org/20261125100058.15200-4-azpijr@gmail.com
>
>  mm/memory.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>

Makes sense. With Lorenzo’s feedback addressed, feel free to add

Reviewed-by: Zi Yan <ziy@nvidia.com>

Thanks.

Best Regards,
Yan, Zi

