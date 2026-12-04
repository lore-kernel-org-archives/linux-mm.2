Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4825D60A2626
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OVZVk/ok
Received: by kanga.kvack.org (Postfix)
	id 3B7236B05B2; Thu,  3 Dec 2026 23:18:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3687E6B05B3; Thu,  3 Dec 2026 23:18:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 256E76B05B4; Thu,  3 Dec 2026 23:18:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E62AC6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:18:23 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 622631A0252
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:23 +0000 (UTC)
X-FDA: 85504993686.04.5228EF4
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012036.outbound.protection.outlook.com [40.93.195.36])
	by imf03.hostedemail.com (Postfix) with ESMTP id 702F22000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:20 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="OVZVk/ok";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf03.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796357900;
	b=rTlKRlHtsOwnO6uLMFz28bOEJWogPT4v7V6C3PUI4EKC3QBtv7ho8SxWReGsqJkpuE4zoO
	ytfpyTlqdKuwOgsQdJKDCeEb/fEUV2e3zOXda5ehUI2m31xzLEqHJ0uv2NXZr/A/MFvt8D
	Mbrls+oZ3LxKEEvtqJbS+eiDY7CuIz0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796357900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LwgJDDLf3Bq5CvmDL3PW1fh8CVkb4Sx/ShHGMlp6/qs=;
	b=tk4bcn9fMLBS88wL6TryuKocIDSXElV12ayqwW3RU9M1oVfXhVseobNJHlGFdV440p2O0g
	rMMbkkHqYOpUgQJVOIwkx5jiNNzEY4pxC+lQ5RsoXhBhA+xcmwZF/o9KKR8JzgOBgcL7Tv
	rQ/MVIIH3DA0XwlCFZ1Xp/e+hkkOiPc=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="OVZVk/ok";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf03.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AKK0oacRKZVfckUJR3XmJHyJ+a6zOZQam6voLXVCPTvxJ0XEtnt5KSB55G5vd5IAv3jyfdREQfV+rCflTAM+rvcrGFFXshYQvGIsTaaW6UNZPo5wuX9ivTSgpJ/dLgU+3SGHiNtLG8pbEm9+09oagI2zbPU7e8YWvCKtW6p3cJmwn7z3YV/gwgoscLFu/4boWBltOagcvZuIYw4bwvziS4zRHBuuKfKsLoUN1yZu8gempBC1s4bW+aWyIvFBCIc/PBPCzvZUseilx9Eq3doecalD0ik81xefE+Rz82w8U0pXMZt0XPR4EE771OK1J/0AGumcfQrMoXqYQBop+FCGpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LwgJDDLf3Bq5CvmDL3PW1fh8CVkb4Sx/ShHGMlp6/qs=;
 b=v7afOAX9oi+/nDCj+I6tj7rjvwtnOj0grhnlnaDch6jgJARvcmKviHA/9dz1JZbHGcBRlQeewKayn1GvYotY7pRrxFq7RZVTzr+RJynArgupehZw0wP/RmQBLWtRMe18pPGh+/3/3tbB987Gu1RGqcVLZ4EliLgCnt8wJXhEay+xKU90CHXoP61ODgSndm2bW0UV5qyRxzs8Uz5rp1T2ySs4e1URPdziIyvcBaS2UdmPoMS09z2LmH3t0SXdWbxI5JoeMMq7sTB4jLwpM3vMnhvkHRO2FJcG9ajY3dfnE76ZeTq+Uae/thEwzd22KfLFJL69bzF4y/GTxnN2x5RQWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LwgJDDLf3Bq5CvmDL3PW1fh8CVkb4Sx/ShHGMlp6/qs=;
 b=OVZVk/okWTKbrRjCy18JsDsv+N19f2ih2o2u/inqw3+xKWKcMKWvRuXlZCnziTfO2rU78PSQh5DsH7HHvjIuGJM6mYFC6rz1fBpZlI/LBd7xZFkZyj63idNzYo6s33GWeyUyCPuqHF4u8YEf0GaPzrB84T8re3Y+QfNgbI1ZcdgVDLeGKtW+BbRbPo0K4Z6B5TMsvGnMtCmVd26dtXeAS2/GT7wih3th3I/P46TEqiHl2wrw0XiB4h9zNBvJiy1adSOkLLLKi8a27MGHSQshXF2DK9eutXfI/QatT1CfrhvCmRZp7I4ooJbfHcFuVr3JUYK856I8/CZeF0TV1j4JYQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:14 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:14 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:49 -0500
Subject: [PATCH v2 1/9] mm/migrate: do not clear device private entry in
 set_pmd_migration_entry()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-1-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, stable@vger.kernel.org, 
 Balbir Singh <balbirs@nvidia.com>, Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQBP288CA0007.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:6a::11) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: ac93a955-70b2-43ea-b286-08df51bd9d3c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|261021135927099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261021123027099003|261102123227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	AdR7Q7EWnlQB3WfxNIt48tB6Ncx74RjSDv7CApEvHjnY0JxL8qehAhmguE5MHHVuGHmhHbXPfv0hLeNpmAcPDqAlFX0JVibvzktJ/UdX/AtkPdkU4hKDT8oUKUndDSFZt2lknorjUzc/b5ZtwYLEnfDsPvdKxOtevsL0sZHhsUcNiyAiyNi72l7uikwX0PS0nKnBw4NQbBeRNXdwPcGO3wJzmDe/RdUSlMg0aEq64NhdbMxgugnFWuuxykPOoEe01OpIU6/2vazCG94nbvRopI1/jOSoJD1B+DeTpnyjPjyW+KKo45SxCGASE+y662ckP5DhCSnAiOSqQFf1Xx0rfc2vGyd+vAQOpLqyO+jC/IIdrtVnq7uKe+nTfB+YbamtWHDAyuPX7CeeG1WoMNY84uGxyqQ3/ES0UDLljh17lQziCcLr3dgr5ZZeL7LfFzr6YwJGNKRGRSfLVPETxmUYuinWC/BC8x5SbmVU9sq8sNQNkQSp0Zp3q/03bNsoG4BXzRfcBprf1kiLYiMd0tnaXA7bC7KpeuNyXmCObeG3qe4I3Wcun/urir6cUWaN9xE2pUoBmGP8bXMCU62C2vxOnzmjlNL+EZcFkHrQUCo/8TvYi7HHkKbEe4VZL3p1oTUUhz5Y0c+Se5zqnTAQKDoY6gMu25FUx0aHV6IhrNIkV2Z6CIz++5pzqAmyLqU/LBvWO5FyWzLCi8m0bYpAYpa9JA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(261021135927099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QVQrYWFRTS9GUWRuZkkzVjJrS2dOb0c4MTBQT0I0cDhWclhBV3NlcllIZ2ls?=
 =?utf-8?B?dkYramNBenM2dFJLc29xWDBWNmVEVytndkxqbHgxb1VjbGVFMGhtclNJcEVJ?=
 =?utf-8?B?MmtaUEtUZ3dJVkdTaEZyZTZROVRISWJOd096VVFkNmhhOW9rOXk2enZ1RHRm?=
 =?utf-8?B?bXhraVNSWlUxQzZnUWlRMXJNQjBvUlN1R1krV3IwMFFYR0hUK0JLZjhqbHZx?=
 =?utf-8?B?eG5saUZQZlRIZ3dPRFZPZWR5UVZsYndTWWhRclZlcVoyVEt1di9Nem9BQnQ1?=
 =?utf-8?B?Zy91TFhXenIvM014OFFGUTRGRUN1WTRmdmVOYURSS29mUnkvK1UrL0V5bnFT?=
 =?utf-8?B?QllMdjV2U0IzUDZTc0VydUxhejdYbndvaWIvd2JrZnk2OXNxUEhrYmxYTHA1?=
 =?utf-8?B?Q1hsc2FuYzFlN1hhSlBhTC9KVjJlOU00UERVUGhuQ29zL1lxQlc0ZGlrczVD?=
 =?utf-8?B?M0EzUEdWWHd0YjFWdE9KMEVCc0d3S1dmcEdsNnBjS3JmRlUvV2lZSVJHVEdv?=
 =?utf-8?B?eWdNUnpyMTJDbTNweXBycVVtajVPK1pIZ29neTBDUkc0a3p0NmZ2Q0t6T3Ja?=
 =?utf-8?B?aUhjMlpJZjl5Vk5wZWcwMzZBaFIzRHc1RXR0OWhaVkxWZVlRaVJ5T2hsUFFy?=
 =?utf-8?B?enZhblVyZEdyUDBkRnNFWjlMdGZNanZodkdWNndRMjI3SW1BVS9wRDVLYVRY?=
 =?utf-8?B?QmM4N1plVkRwRU5zRnZUOFg3MFZtVER1cjgycGRSM0FqVzFmU2szbCt5c0xY?=
 =?utf-8?B?OUcvakg3YmdERWxHMFlTa0RrdEpKaUVOYjNYNmJlSU4yWTByMUNhMUZZdUxP?=
 =?utf-8?B?SjhuVFhnR0NvZG00ZktTdC8xU0grQWJpOXYxZmljRWxQcmt1c1NhK2lRWllG?=
 =?utf-8?B?YWMrNWlCRE1EVkxTTkZRMFo5NDlOck1UWTJhWW54cGN4ZEYreE9pb1FEalVS?=
 =?utf-8?B?dUtQb0c1Q3dWMU5seVc0ZW4rYlYwL1B1VWFwREh4T042eFhBTTFSeWE5R0g1?=
 =?utf-8?B?K0t1SGhSSStCVnkxNGQ0dk5JU0FJUG5JOHFuOFpna3lGeFptREZ3bCtUUW83?=
 =?utf-8?B?M09JZEd1WWtHL2xETy9TcjR0eUtiNnQxY2h1Q3FEamg5dHFQVTZLQk0ybGRJ?=
 =?utf-8?B?a2MwSmZnTFlVZExSekJTbXNjWnZqa1RRVW9RTnNBSXR2M1J4bHpCODJpTkhp?=
 =?utf-8?B?Mk9GeG9tNGZROEIzWWZndUphNW83WS9wN295OEY5elhqSDc5cHE0VG43YUVS?=
 =?utf-8?B?N0E5Y1d1VmZ0Sjd0S1ptMkxCQVMxbFhHc0thNWNweFV2ZzBRRlJmcnNQTUlY?=
 =?utf-8?B?SzZ2OHBaSjluS0pQeEpjcUtxcVRveFp6ZzdxejVKSlhTTWh1aGpSaHFZKy9L?=
 =?utf-8?B?QUV2RGdyaERDeGxxT21MZklQSkg5NTErUjV5cDdmNXpuMWQ3d2NmT2dUd0dG?=
 =?utf-8?B?cTVrTDlSNmlpRG5reDFmL2ZwWlVIa2RpZXNIMytVQnVhSERMbDFXb2FvRWRq?=
 =?utf-8?B?ZkppVXlmeWpHOW5JZllzTkdlL04xekVpcGsvRXFZOTBNNXR4aEdIUkIwRzR0?=
 =?utf-8?B?cHcvQkpXQ1RLR1V1bWExNG5rUHZBaWRjNVBESnR3bG5Gaks1U0pJVjVJODBq?=
 =?utf-8?B?RFNwV253c2NvWUlESGlWT3VMQ0hKV2Q3VU1xQ3B2azNOQ1FxQXV4ZEcvM2xl?=
 =?utf-8?B?VXFaMFVPaGg1N05TQWZGZkdSSGZZUEozSTZuVnJHT0hod1JRaWkwWm5WRmph?=
 =?utf-8?B?cFVtVlkrRU1ueStBTjJjL1hTQnRXY1pVbGVXUWNNQWVCelV3UVpMbkp1NEVB?=
 =?utf-8?B?bi9FaTZuc2RGY2RZTXFWYVhRNEYyRGtjUlMxdCtVdVFsSlhSUWl2d3NQN3o1?=
 =?utf-8?B?bnZPcHhjQllvUis1bytWY2syaUtZdEQyWWhLYm83dEpvLzBGZzNRNkxmTDMw?=
 =?utf-8?B?RDltd2QzNWYvcmtNVkxXbWZPSkNkNGpETE1TOURQTUNnc2VISmRCZm9iaW1y?=
 =?utf-8?B?YXM3QlpSQVV6Yk9ycE5BRC9rUTJOdEJ0NGRyVDdqTlV5Z3Y2NlU0NWRGWnBx?=
 =?utf-8?B?RW9pQmdCRjMxWnRpNlh0YmRYaFVzUTVFeEdxTVdjV2dXQk5RRlVZcFFwYmVl?=
 =?utf-8?B?RE56MGJZSmlHcDNQMkRjSEZybmdVMm12cjhTdmVReEM3RUhDQVBaREVzcUZO?=
 =?utf-8?B?NWR0QzhYTTdXR2dkUFlFR3VkSG1HU3NGUWVGb0hUUDF4WTliOVBVQjFSZ2FJ?=
 =?utf-8?B?RTIzOEZMcFpYQzFVY1M1T2RwbHdkUWk0ZGg0c3VDWGxuN05SaGlmcFZKdVJN?=
 =?utf-8?Q?36PeETBvJfo3pIA5hU?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac93a955-70b2-43ea-b286-08df51bd9d3c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:14.0391
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CJWNds3upVlhVSwBWJFSjSV4WOS4y3Esu5sSxdZkDTeQeBr0dzO0zSv4mab1JlKS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 702F22000E
X-Stat-Signature: h9abujmahgzgsbty5mg4nfgagdqmru6i
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796357900-206436
X-HE-Meta: U2FsdGVkX18CPcLF3UrqU0o2JlmqRBd1zSw3EbHu9wbLaIHbSHD3T6xEyLg4/Wjw/kFHlzauyO2Yt7NllmAYhrY3OmQ+UbGphyOrM871loq/4RgRp8Vv1J2OwPFPt4MOt5hhmU3lJjSDFVVijT9hFr6r3upj+3ddRP807ZwormKmcllJW216ExBQqmNQgINnG2OugWQIqSxPUedI3oVOm7szRGw81+/y+PT8yZDQryoT5iRKUwDp2gna8iOjF0ew6e3FrCqRVbjWwQeD5CD/09r0C77aOezfQLbHszIBrhC/PFBycRIXm1A68CDPH5+UlsL3r/hyJcIxfR4zdh+0Etc3jhO4vtgAu4xzCb2suXvKSnBC7YoygMQvbMpO6su+DHnNUoUE0c3tZy8LD7NJKvHBIpns6da0mOFhZ/PpyezonSoExP72LWgDy8C3cAYUQvrVUJPkEUeJtt1D8zpEVCR52tM+MpFXL82YJTtRp8D2zv6UJTyP4VbvW8RiARYjISkoNArR+kE7qCYFdWTUX8wxzme/qtJ3axKQslRmtKLjaI9NenAvrudTQqAgpuRrS5LSjYybppCqs0WVLyc4bqmhHQQePZMEOr2qoefvJN3hBJaiXHXZFP817s7+4vQYaWEDSeeRyVqUvJtQSlUGHGbm78NLcOsjk2e2gb1TBNUPDO8CT11cy3UsfVGmjH+23e/cMEM17Ld7NeLoG/oQsvHftnHU6mu/3YhsU2b4CV8boa1UHKGQaR2k4S+BNkBrG47ozEBPyYjN0Y7MHU6RUd9QJhiUchTh+FZ11xum8553VTAOAWhdj+TTIih7sPjcubV0tEKg/ngd6gPRCbTJoNJpfTjB6BGeNuPJpIq8GN6mKUzSjB8F0kPoovpW0R4CcTLAh2cM2+UH73lR0ZdPnfKFoYcyHM+QNGae3TDiUoNJr470WRzctf8NYk5FBycbGBFETUgx4nYGNCa1q6o
 X9/l2S8e
 MXi9yxDHuK9YrbF+MZ15tqS85s4nGyN1Wzp/I3YYbPN7ZXhooIk0+WVlvZG0pTIXQ74We5C/ytB+jiv30RgMbtDmphwl6Qrzibspn2lKJ7xlibHNclP0JD8AtrnIUbFAu6DwSkRevxzxcK7LK3O8EOsJkwMJS1c4vMrDWWVdtbF5NAKxEX+md64eSK5izE2BObMhewP3IrYgGI7LXGiJArOlJk/wr20D4IkfSYm84i8NewrvE/kgZABXIdzOlnzJ75SbvKsX6s198wvVgvOFvRkC/lE2jfaHVNlWkVF7kAREULcq4UntIxVRdUev8m7/JVJ3QKRKNiAeokrZqMlsopOFvLGDBKSwKkFcPilq9CRE1CVA02Elx/s6aSZQQrIamm7cyNgmZ1c8SHw5r+/6ST48MsNIPUNLXLEEagyM/ZR/FDOgDBN96+dRoHiiUXoF8IT27rNZzA8YCgz1wG3UtBLNVx4/kuCJbXz4iat3YqQ++NpEWF69GTj2g8BkQV8so0ZJDjX5aFNdyV/+PBVmihfRFNeK2XfBgVfTSpFRPV2aIwQ2lSFz1DY17QWdQwOyKnBoaa1kXhNaxXTx9u120SdEH1x3zNP48io/hQ9/RidxqodZFsYFASZ4q9TkL43PtjCDXFYk3dN4DN66ZowJAwghXUILvIQNMcJsO//Dh1b/mzAsJ+WeEJRRr47AyZobX+6nFsAOFZO9XF9DTyLDQNwsFMKJH5l6YmK+7IGIEu4E1d3hU0VgIJBv8I6du+htKc8n6QP6KWvTtoTjx+UP1VGKVmjj9/zglsYayRuibIChIN9DKWElEj9yxObQRQuHUgaNPDDsdimbW7o/22yzQsYl8x64bNgFTRoWprSPaVvZXK29mtDmJ+NiTl+/Uu8YW8eXEY3Ge1KpXncCU3PwvSIzxVa1VtkHoToC3+jIHnS59GpTf3s4/DVyE9FUm/mSFnOvF3UqmhLJSLS4vroPDsf6ZMuMA
 e455Wln5
 utpHKGpyOQsyU4JRZnZNRSHp7VKetJ4A1y2vIZvCppZofz2w4xiHO94qQky6OuNcbx65bnW4LG4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A device private entry is never followed by GUP-fast, so there is no need
to clear the entry to avoid it. Furthermore, clearing the entry creates a
none PMD and a concurrent zap skips it. set_pmd_migration_entry() might not
hold a VMA lock nor a mmap lock. As a result:

1. When racing with munmap(), a "bad pmd" can appear, deposited page table
   can be lost, and RSS stats can be off.
2. When racing with mremap(), the PMD is not moved, so the new address
   faults and sees zeros instead of the original data.

Fix it by not clearing device private entry.

Fixes: 65edfda6f3f2e ("mm/rmap: extend rmap and migration support device-private entries")
Cc: stable@vger.kernel.org
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/huge_memory.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 6305b4e2a6b68..91f3c7e7a044a 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -5223,7 +5223,12 @@ int set_pmd_migration_entry(struct page_vma_mapped_walk *pvmw,
 	} else {
 		softleaf_t old_entry;
 
-		pmdval = pmdp_huge_get_and_clear(vma->vm_mm, address, pvmw->pmd);
+		/*
+		 * The device private entry stays as is since GUP-fast
+		 * never follows it and folio_try_share_anon_rmap_pmd()
+		 * below never fails for it.
+		 */
+		pmdval = pmdp_get(pvmw->pmd);
 		old_entry = softleaf_from_pmd(pmdval);
 
 		writable = softleaf_is_device_private_write(old_entry);

-- 
2.53.0


