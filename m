Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A04DD606A698
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fgrj1VKk
Received: by kanga.kvack.org (Postfix)
	id A49A46B061B; Wed, 16 Dec 2026 15:04:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F7C56B061D; Wed, 16 Dec 2026 15:04:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 873EA6B061E; Wed, 16 Dec 2026 15:04:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 283416B061B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:04:12 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A46FBA8902
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:11 +0000 (UTC)
X-FDA: 85550922702.04.75E2840
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010000.outbound.protection.outlook.com [52.101.85.0])
	by imf31.hostedemail.com (Postfix) with ESMTP id BBB2B20018
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:08 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=fgrj1VKk;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of ziy@nvidia.com designates 52.101.85.0 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451449;
	b=XD2JjpOeudxN57lR913bN938rZjKWx7qFAwjug0s1MTJgwxbUUzyMHeYNU2o1biiXB5JdZ
	DPqGpA6M+wOJHka3yLbWF5UmxzfzzaDUjriRq+Ii/ypRV5J/LKenJuD/+KbzG6+GlCA0Uu
	1BK+emiwVJ+7ucRjSw+BAgaf+TAEP9Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451449;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UHKaVyqZEBO/elV2G8kAxlzsuG3FOjHpHx7qYlpyQ8s=;
	b=oUNozSSVCfPu7OdVuhB0cLIjEsCqB1bOJLVNkUt+8gUskJ0ZiWlLbXYUWl85U1axXvKAbB
	zvw3wqRFk+qDQNMQ91hVF/OWaB6SzFEEhj/UwfV3p1ATKEPgyMc/v3gTAiQL7htgvZbjrK
	koQ9z1w6K9akqBCCMDal5PBfkof+kLw=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=fgrj1VKk;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of ziy@nvidia.com designates 52.101.85.0 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JTB6crEaX3SwYJVPT7hncesMJzjBz70b3HbRv5oJedD/0Qu4v6cLMUgbzGPkiWSp30L8wfxls3YbVtS71MzNbwCeFuk45h3qPcCcbhrlS0AmchP1eRjEdtZHUfVd3kwLiCcSMS8YhNh0M7lzpGHfxCbFNCZysgihUnkS9hmTup498nLvgZ4oYonDUb7sRzrnOH2EzCbpcgj9Z+Q7vLcwKkKEr0x71EpTIZU/AK3te7lbF94VMHGDFW9ahK5/Xj0Nur06yS2tmht3BA1fFUkVeWhNie80fPIg9I8zr/pAerY06qrI0QMAFkYu1ULJsR6bQvSXEBKfcrctj4+ll/hbUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UHKaVyqZEBO/elV2G8kAxlzsuG3FOjHpHx7qYlpyQ8s=;
 b=Kl1O/pi5Mru9FdScYZnU4H/eIbwqhBV9q/X5FdUn7HdJ5x8olK2Ck0aAmj4CEXXVztR+BacqeCGGy1fxvlF7FZAIs2y2LqZg/RNNmS8A1jT+sWZd6btu2voiz7GiI23AYrqWutLB2vk0Da5C4hHy3c0EDHFdJLk9c2G/JCOhb9crPfqAybG9v4fXEegB/Tg7xCVr4G0tpya7HcnFhws7zICw7jzq03ea60sdg2cXZRT64StocgK+cY4fiu1Yhlc+d+YgMs8AC0ywYuRQpubFqoYyFWEQFcGkdtwxj4eZ1Y3g/iZRG3uylOCQVGM4UEZgeYudYJuk/w6KoYqAgwBlYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UHKaVyqZEBO/elV2G8kAxlzsuG3FOjHpHx7qYlpyQ8s=;
 b=fgrj1VKkf1D6dXDU2xLx+dgTfpWgvtO/H2HPhPhx8BxqtKFYbp4qCDwld7ApjQizIJrmC+i1g0RCf3h91EKdL7pp+QQa33qVs3uTQB/EoOTsM9gd0I26zUJFE/96mCeHZLQfTpQnjSe7LN7Vfm/qZMcGBU+yS0YQ39ab4UvBYGpx3xGG/qpwzlIL/FodFqdEu0eSrD4s3QFJXYI09Jah3SfcDYH7PMdAQBh/4p8blrjz1sGEgiNbAxJfTt9RM8tpxp+J2+OVCgyfIck52UJ6tkAFlrQ4HDu5NrI2daWYcI05zvJubQNbYb/S9AljGFJI2YYHGUIqs3wzEYaBlNix3w==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:52 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:52 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:17 -0500
Subject: [PATCH for 7.6 26/26] mm/shmem: shmem_add_to_page_cache() only
 gets rmappable folios
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-26-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQZPR01CA0093.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::23) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d723442-dd3f-4595-9499-08df5bafb4b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|10067099003|261102123227099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Q6SH/hGEfy4kpaD5qc9TgiN8Boo+OeK59UmiBWhQIghoDMbvnyA2nTONx1NbhoofTKS1UGC0ImtBDcouygZya0mEvoE8hekx9vinLLYYKN7SNW9qiwWY43lO29ZZyCvOVwc9tQm/QGqD/N99Wyrcdp3PmN3Gt7AjJra/CYBtXPQnH7Z3IQifH2ZzoH6VrwmjXt11OUkenQUCPGYJHn4+OHKezCUlxpm3J0fyuRQyEun04csmTmIPZvkZGlUKGjPpBO7sqNuBJa50nrmzdM4SB3mhS64+/fvsO9kI1qujbOzjZxjSdrWVNrsebUFK1zrzdQMa7WVj0JTrqrraiw5DAQiHhAYNuJ6Zi31ytYJV2oX872ZobZRcOMA7DxjDZwGpCkXpgWYaWJssAUl0tlgC65xyaLgfzkVMNaxa3Fq+qBh6xGql+X/Vewuwrmj94JUIuC0J2A6j7xWoRW+/GPl0hY+w44Ln5yvR9NvmA67esRwbd75hOC6dOnA0OFmXS5PfOMeEBgjTphsD/ztW3Esx5bQBoGnJKb9Ju1hbnxIhAp5rGx9AU92F3p4jMIYwRdfoDVi2FGs7CbExi7c1Wn7exPQLG5yjSrQQuri47FrPBhMeBmcTHdm2I8FKCzjEp8esSUwZ2Fn3D49ggG0gwe26zJxJ7/CSj9q2XSCVURdL/bo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261102123227099003)(261021121427099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TmhzQlNtdGN0MXVxQmNYbW5CNUlQNHBqMFExc1FsamEwRjVGZ2xIOUhvZ01n?=
 =?utf-8?B?ZlZkUG84enNwNTkzVFVMWE03dTRZRW03cnVxSFZDWFU0dytNMG5MOHJ3anlq?=
 =?utf-8?B?cVJnTkZIUFd4cmJVS1h1NVBadENQMFhZZTROWG1OUXh5T2dvSks3aXE0MEtD?=
 =?utf-8?B?RVVoeEFabCtoUFpMVXdHR0RYYUJVcXViQ0dCRGtlU3BwNTBKQlNHSFU0a0Zp?=
 =?utf-8?B?OXROQWQwdXowWktJcm1SdXYrN3JlOW1PNVV2MEV1azE5a2hZNlBzeVFqNUtL?=
 =?utf-8?B?aTZ3RExmMFd2bUZ4b3JBcFpOUTBHL0VtSkV3b0hhdk03K3lzTU5Ua3loeFBT?=
 =?utf-8?B?VGZ6S2gxYlhlZE9OcFY3ZGZKWlpYUU1obExWaHBiOXZrK1F2UitMMENmZThz?=
 =?utf-8?B?Y2x5aGYrY21JcHB5em54MDF2ek5EK0N6Wm9NV2xidkwvTmNuS3BQQWtvQUxK?=
 =?utf-8?B?YTJnN2pRUFcybnRUVFhlSkU1MmVYWjE4Y1dVTG13THpPNzBaVkEyRUtKbmho?=
 =?utf-8?B?UXNIeC9QU3gxM21NYnVmdGZrQzU2UTF6YjhOcEQyR2tESnVrYklSUCs3L2FG?=
 =?utf-8?B?eURLaklhWGtxVTZqVllxYVZKSUpWdWw1dDdmQXVjcGhIdTJzWEIrU3YzaE1p?=
 =?utf-8?B?VHZjVlZKL0VYUk5UOHd1aDd6emJYUUErS1V0T0J5WlhZWkZrdmQxbURBSTEv?=
 =?utf-8?B?OUt2WFhmQjVLcEVJSytEUTVQOU5jSXV5OTBIMVJTdVI5aUhKSjZFdE1aVnoy?=
 =?utf-8?B?ZWZkcjZDazdjZUo4UklSV3dYWHBRWGFRNGdDUXAremhEU3hWemVtRjVDV3Rj?=
 =?utf-8?B?cXlYL25Wc0g3WG12clFJbldIU0Rza21KSHFMMXB3MUxLUkRydUE2bHhLZnV3?=
 =?utf-8?B?Z0xrMlpkbCtxa2RvMzFYemo0VHAxZ3dJSWFPMVlhZE9ldFE2OE91R21MdVFW?=
 =?utf-8?B?UytNa0RCRk1jcUFVRGpOamhVUUxkOEQ2N3VtdXlEa3BMMnVPYUluSzVvWHkw?=
 =?utf-8?B?WXhwMzZ0U29PekkzUENJRDVvWXlsT2lEdEJ4d0ErQWtnKzhJTlRkU2U1bGtP?=
 =?utf-8?B?emM1MGVsSTR6N0lKaTdRZ3R6aDFmdnZzSU1TQzNOdE10V0svNHhBSy93T2FC?=
 =?utf-8?B?ZGsvTTkrc2pkUEdTc1FEcUVEMnhOZ21yZ3ZKbG9Zd3kxeXdPVkVkNTNnS292?=
 =?utf-8?B?UFJHa0Ivd283Qm91YWxvRE1TQ1NjY1JkRTJtT0lrRlQwdDU4TXp2c1N0bW1L?=
 =?utf-8?B?Wml4YW9HSHNJMHFWYzhSMWxKRG1temVKYVFpWFB5MXFQOGhWYU16OWt1Z1dJ?=
 =?utf-8?B?V2R4T2ovYjM1bW83TTNwMGJKd201ZmFKVEF6UnNIZm52bDdxMlNwSS9sTUd5?=
 =?utf-8?B?aW1FakQwNXNKYjJOWE9iTStvUzVWblFCcjVhWDlXNHpvekJHN09PZ0J0SjNW?=
 =?utf-8?B?R1pSeUJRQVJLRzFpWGtySUNrZnN1S2xFT1NPdGhhYVdwanowNGlFQWt1Y2JN?=
 =?utf-8?B?NjV2ZDVOdURGblhiaGtuZE9JSnhwZy9tbjQ2dlBxbWN2RVJESXhYQ0xqNVJM?=
 =?utf-8?B?R2JQa2c2SitFRFhnZEhacW9qVzV5SHlVbHZPa1VqZDY3WWswV0NjTTF0TGlL?=
 =?utf-8?B?Z3BKSkppN2E1TjhNL3NBN25YajMrckI4MXYzVWhoZ3ZQUDlaTmR4eHRYTFQv?=
 =?utf-8?B?SjlZbCtaSmx4ZXRFcU43a0h1MXJhcGhGbG54RXVsbzVlaXFmT0g4eUtickFq?=
 =?utf-8?B?aGJRMFEzeGFWWXRMeW5QalAyNWsyUU8vOWJtbkpld3YrSFczVi9Jb3FNQlBB?=
 =?utf-8?B?SldwYTJPTGt5TlFpanZkbmo5UFdwWUhsVGFLYUlkaVZLaEMxcmFQbFJRc0lV?=
 =?utf-8?B?L0JwTVUzcEd0U214MTdZZmhoVFlmZ0p1Yi9kaTcxUkE5YU5HQUxaNkxxRTlR?=
 =?utf-8?B?MTZudkVuYXVpandBK2RLNWN6VjAvOVJSaXBXbWhLbE9Wbktua2tUMTcxNzV0?=
 =?utf-8?B?aWEvVWRkSWwzSWdNbE1udHlQUFVkYjhra0FNNjFZcUlDeStjeWZoZC8waDN2?=
 =?utf-8?B?Q3pVaFFLMFVpSlhHb3ppOG1BUFdFb1dHNmhZMkZMY3NOeURta0R1d09GMUNm?=
 =?utf-8?B?QlZ2ZG1JUW5WUlBsRWNEUFRLUEpzQXoxeDhhM055TWFFcEphMVp2RWpKSmhR?=
 =?utf-8?B?blhuekJhZFllbVQ2RVVBc0RMRjZxakFvRVY3RWdCdUdUY2dVdDduem1NVFFo?=
 =?utf-8?B?dWhpTmNSVlJYaWVCS2huenVCbnl4eVFJZnNOSEFJQXNkMzR2aUtKYzVwRXpk?=
 =?utf-8?Q?xQWQCBqBl7hnjBxS8B?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d723442-dd3f-4595-9499-08df5bafb4b7
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:52.1110
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T35+dvbIZ/KglzLJmRCVufpJKg1brHrhs9Vhe1YJZQX2ch4Kr/wLtAd6faSCeHBb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982
X-Stat-Signature: 8o95fjpniicrf51ep7fksbpb9bmzayix
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BBB2B20018
X-Rspamd-Server: rspam07
X-HE-Tag: 1797451448-501871
X-HE-Meta: U2FsdGVkX1/d/EbraPq5sVHhsiyivBAERRZb02nwGqAuE3VmrtMOv9khzHM/MONmlTH8htuCZaHuQ2jIQTnOeFQghs3LePt839f5eHIaue0Sfn6qClhAVLTPGQVD7Bh+EhVzTUxhvc17YPupnrzU7/HgDYd4MW0Yzxs80pg9UJa5xrwF9TEwRoK5oKbSr7/dSaJooTK0MsMQ4gcvKRm/M7iAJ/dddy0dvuzSzMxk7O68/OGtrf5LCreT0QPX3un/F9JBWNSPRUzVc9sfoVxdTQLJRdf4DmQnDjhuZbFih07mABDyzp8vzJtlgtqZz1ukYGGzUq+M78Fuoxetl20SXz9/f6O9kM20xm84D2DdvZ/qewSpUv6Y/MUQCwrrc1UzAVQ9lamkftL7jRcTufOIAQMz5i+VbZE+QRGORQSk0/cI+OYO7mtRXmKltoDya5v/DFB14/iAXy4Wzltwxi07ZdxveZz8ldlAI7MbfeLy9reQA5LUkaVq3QBAkifAyeI7NeYzi2gvFdN10ABWyrZTTmZcUtX3gDpNf2uvy7AMUl3UOD1agHI32MSEqd+uo4OgvEV0DZc0AI1NcuZ9h4RRCzjJ4H1Z0urTuNGcsnOqke8X+Clpgqb7LrZ8KujlSu3Hf0pZslEVONjnNo44zI042WgNTaF1A0VpywzfBOfFz+MZ2yOoeE64rVM5Lq9rghWyMOz0OgpMEyOX5Oipey4QQ9RHsLXY5VCqSQg4If675AyneGwhQPTxkG2CcsFiy4lEN80hyAcucWXWvJRGimkrBjsoG7gvZs385uhXbeQXNKijG01eNjaboR/uFaHVDCgLokTXF8WIjf9z27TjwCs1EhBe5cRNC2aI0jGb++N2ZVojapIHwPlRiPS/798Fc1G1Fu8NUqm7Z9i4/Mw1K/c4Vigbqb386Q8+oXbdqVAFswgwiyoKh5GXnTgiyZ9l9IIUa57OKwPsoxJwnXSrtIq
 abew0eUf
 h7qwshXAooOZUh84KCYGytXbx3q1RH00pKYhsD13cPNJK8UEI07soLmZKwMKJp2ZLhe+pPeQT3ivTzZjaciIbsGTvvY4HZwbc/A1NmuAwapwcyduJ6YrD+nr9202iAnwe+hGN+Ry5X3XFOt3u8ipiSe3+dxEQPK68m0aV1Fgm01ZIs8AmIyt58mytu5iIiu97RupazFNd4kFVQ5CcAhfU4B3tfjQtQc4YLmBjgZiEdYWOrDbs5zVYu1YwhlhMpZTcwBacyzwLOsuy1MDsXbOL42QJ8hiBtMinaDPmctxm5ZIpWlMJUsCUramsRfFfyt2ql7VGqs4VIEcnWzD7P/sPO6eVmGWxPGGtbYFwaW9G0QJOqoA/pbfbsbvXtexWkBYSR1DjlAUs58/7UcQuMg1di+I9Azr1BcFVzBx4Er9b+XgBe70mJcdqt9+9DgHGSVdv3sqz+iEWtIP5lSUcpXn6/MeS+HWCao9o1wk5YAtF+fN9Km9vNpnkvkieyFvXumXvmbXCj2asTJpukh3mYJ8CmfMrWStzEZ4/2nP0W+13wAYFgUZNEPg6p964wJADsCJGROZOs0z4eoJX/liUN2sVvQBEPs9iBtRQLur7PSYa9x541DrfhMYKfmXPPB8Zy7xiMv7Y4oIN71g5QNQFHAXMI6RPy5PFqpuyxgr8V/7lsnBhz8aQZOZx1cR2XdVyRyMTi5rCP2V0x74rUAN2uNh0ICmPEmQ0ov0yQC+8sBvH6b/5qpe42cCHufJeDlPFq94kEF1FfTjfSOibR0H8KQIBbqlQtDEXzj1CqrYyg9P5NjhTv4aI7f6p6fAyhNKNcY5facvgDHLT/CYmuMIJtVNzLWP4wi0eVKpbPhqBHEP8XtxOns36affTnBhFKoc6iyvSuauwyXdfKnLwTsaMJ1H9L/2yxd21YohmUQaGZcYEgvJh0Kd9Rg3Jykic9V+kQZsCjwr1svDC7yYeKNA6Ni56SdCcPE4E
 pXRrLCQH
 1fOUKB8QpmVhmmympnCdEQWy/W29zlw6fnXXmg1CHNg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a check at the beginning of the function.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Hugh Dickins <hughd@google.com>
To: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/shmem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/shmem.c b/mm/shmem.c
index e7dad364bc410..b464f6fa4c5d1 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1149,6 +1149,7 @@ int shmem_add_to_page_cache(struct folio *folio,
 	VM_BUG_ON_FOLIO(index != round_down(index, nr), folio);
 	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
 	VM_BUG_ON_FOLIO(!folio_test_swapbacked(folio), folio);
+	VM_WARN_ON_FOLIO(!folio_test_rmappable(folio), folio);
 
 	folio_ref_add(folio, nr);
 	folio->mapping = mapping;

-- 
2.53.0


