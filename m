Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20BC260A5BEB
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gCWSJZah
Received: by kanga.kvack.org (Postfix)
	id DCB3C6B05EA; Wed, 16 Dec 2026 15:03:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA31C6B05EB; Wed, 16 Dec 2026 15:03:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C43906B05EC; Wed, 16 Dec 2026 15:03:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 963CA6B05EA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:38 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 22BEFC0B29
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:37 +0000 (UTC)
X-FDA: 85550921274.24.06425DC
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011052.outbound.protection.outlook.com [40.107.208.52])
	by imf11.hostedemail.com (Postfix) with ESMTP id 186A840011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:33 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=gCWSJZah;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451414;
	b=x0keQmMadxBf4V0b2BjE/XZ5/S3QtgvyIDyHFcdOnPdrGUJQdQmjDELbKtuamjyoz1Be2z
	kpONZfS3f0q9xCSaYpZVq3EIa5/Dk439XKqPWEOAIn9ZNrPdR07eEurWDG9YhcL6F0ev4I
	GP0xZp19NrZQa6ig1ATvVUpi2QzvkT0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AzqU6Qhmm3ZOiIK9GgxpHFWp/vPDs4W8+d9UfwDo9Zc=;
	b=1D199vWxAe86JUHeex7EqDMWj6QUScGg7XIel1mw1RuFpFHECf9YcS2mF+rxijw4QzObVs
	Yo8tDVaHDKbXGK4O9JaTZ6gDGC2iCWgCUFwODT7sCtD1uuoHC2bW4ryVK+HcBFy4uJEyuy
	76EukyOfKg8XEtcYQgZ1iw0KTQA1Ye8=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=gCWSJZah;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zUOFXNt1uZastpCYEHdi5SALLtle1DzcMK66Tf0SNc+RIfCyFz44k8A9osTEz9jOdLP4E/bPYpiiejHzICg+K+1iIDy1npAnroDUXDaxV1RMxpMBOzTNlCmubGaM8ZWnn7eFDFvt3E70SEWgUxPSt0t/Ww3NZD4Oar3bTES5Bdc45CtiHdicwXIWL6e6VSjikI1VZWUPRBZK2xPn3lYG9WBD5Zw8muyREhc0a9e4i/Faf9Sd7JByw2NoR44aSqn8tbZPzwntTO9EmoDEOug9pj5U3WOy3FcABjUOmotheIMgWNyRexDnt0yN+ruGJ59MwbCB4w58Z30Q7jnvUohUUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AzqU6Qhmm3ZOiIK9GgxpHFWp/vPDs4W8+d9UfwDo9Zc=;
 b=TAtOgjMRxp+U+Q6T5/YZBApcO2B4g3hq5w5RgVQ/dxRKZ+LUHlRoPEzJvEFPjS3L/4MAFuUnyTY0tYHoEK1q16+R+qPjHjbAwdIuguUI50X/k363pEVeYCxXVp0sSYZOjosApNf5yxO9R5VAXfy4H3zH0exGjCvCcgoRNtUiE46/SzJr/TQL2klw/JfgWMe920PBkytRsbhY4siLKWaqT3ay8PjPoRGrRDsfoPMgqL+DhVFMmwNxje8HXio8MnH2pIpcRuUNtoarvGmxeILNhaigAN8jNuxtgLT2WYPXsYvWvymEcyiEY3IB39Cn6A44Tup1GJ5H89ujffRFA/yZxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AzqU6Qhmm3ZOiIK9GgxpHFWp/vPDs4W8+d9UfwDo9Zc=;
 b=gCWSJZahMN8B8aQ+3LJP8hP2yGqGofAVJNB8Abf2wLvTHVQG7LFIziQQBUPOCcVq5QLqUAt7axFtr7FrlwNuvguU9rer0zmoAm4M5MnNS9Gj2W8zUgo3UUXYDwkNL8SC3tEsPXltxA7sCfxeJ9oP1bcu+8rRaxW522begR2r14JYCqJQ3Z5g76yeetA06q9m4DsrpWaqQv9nLGcSv6Ra7w1r/5jiWWj8Q6pBdcDKnARBKrK39ewzHjCkvlgPlSx7TmcERUuo/VeS7CiTukyTA7Zakyb3wrfaCy/0Pf9vE00hCoJGcr0Ngdly0wrAM0DuEt8MtMzBJIefpQI3SyC4Fw==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:21 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:21 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:59 -0500
Subject: [PATCH for 7.6 08/26] btrfs: use btrfs_alloc_folio_array() for
 folio allocation
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-8-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, David Sterba <dsterba@suse.com>, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BN9P221CA0016.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:408:10a::18) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: dae40237-ec46-491e-c1c0-08df5bafa19e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tNFUYO95YNWA76tABHBAXEffqBLg6pH07BNPoYnSEf5bch/8kaqn/P0s8P7fLhSrfkkkmOVWvWIQsqo1G/H+3DizMb8PkwNucGxs8ymK4xd1B4zCn+2aazV1xnSxSZOdMxvpBDLrWnsx/pA5eKU8Wo1OINVeoEboO806cXSGUkEAIsx6I2qX3TaXP1APfJGtNgAGCFZqguVzARSj+Sz7qjLnyPavTR/Nl9z0GMN3hu1ZfbFI0t7owRcr6kMkPLGp0m1bDw8BvbRJDyVUbePl8RXZGPugNSlajHfqyXzNS3ABr2ZSJ1/GXOX+8zrwsVyhWwJ1L50bVLpp6eVqF+3Bw6JMALwmyaQ04/bUNxEgraU1ap6/iLlLcU9CThEJvtwVT/zbHbtFxAJ+o1fFoHugNVmIVQbvN0AjFHHD7tj60jrZoJkd3b/Z2yiSWaJFLe+5ocZJi23xZLLiO7Sa+EE6mN/+4aPvJxvcPwX/IERTCBT/mO3qNTQRPTtBaf5XP+LIdqZ53PryBE68WV1ioytxUQqobwwU6A/p1+op0wluqtpb24WYPcVcZBD2W8mcXzX0f10sIAtfDAmLO99X06+BfvlrlBvMlFpTa6Vm7nupy+xICOdNkKXrnCczYmda6OtdyaI53H8EGZzK67py0f/5rhubtMydID0MZrj3Y8+0Vy4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YU1NeVdBc0FkM3hEUG5GOUxqWERJeFNGTFNRMHVVZXNaQkJqaDRRc2svbEVI?=
 =?utf-8?B?QzdSRzZQaVBWYlJTeE4wVG1wcnhIYXFNNzBveXJ4T0V1R0MzekxiYnIyQzFF?=
 =?utf-8?B?VkJDQVBBZHJ4SDI5dktTMlBRSDBkWDJLV1czdlU2ekdFTWw3UUI4VnZ0NnNC?=
 =?utf-8?B?SHhSRGNINEUyMDhsMU95dXV2NGgzZzRxOWtQekVvcHlLbExEQyt4MmtkcWpn?=
 =?utf-8?B?Ry9PUlVNTUJvMXZzMnlLcDZsZUNyWU1JZWRzUTJHd1M2NEJiM3U0UnJDL3NM?=
 =?utf-8?B?MXpXU2s1T1hncW5OL0JILzVKU3lhRjdRdDBRZklMVXZ2UG9vOEdOWmVSZ0xG?=
 =?utf-8?B?blN1enNwVFdMV0V4VVNKTncxbHZHU0ltUDRkRVdzMldxM3hrN0taN3VzR1Bl?=
 =?utf-8?B?dmFSMkEzOUhLZzhLTjlBd0NwbnFqNFRBdGJUdzNTSjI4OVhkWFB5UjhsbElm?=
 =?utf-8?B?clhOSFRnSlRWWjBBYlpaaTZleWUzZlZ3bjRVdWxkeE8xUUk3cXJFU0F0Tk13?=
 =?utf-8?B?SHJYL2MrNUxueno2WEhXcmJCazhzakIyLzZudzVDdlNnV3VJUjlTUXZhMXZ1?=
 =?utf-8?B?d2o2clFZTXBVVW5jQzRJZWY5NlFxeHZFSngzbG5UTmJmUWRSNmFxVWY2QlRn?=
 =?utf-8?B?UjZJaGEzVGlNQjdPT095a0dCdU1sYlY3R210b09UUWplSWYzRllKVXQ0Ukd4?=
 =?utf-8?B?YmFIWHU5UDd5SCt1QURsSDdJeUcxdDhoQjlPYWJhZnJFdTRnMXBndGZyWHpr?=
 =?utf-8?B?OWlDck54QjhzUXA2QU9vald5clg2aGtEaXFZVjl2cjdzM29UYW1jazJvdWI3?=
 =?utf-8?B?V1R0R0JtQjBtUXNXQ3paalBVNDl5WU9FNStDTE5jdWFEemhBV28yMVhJV2Q2?=
 =?utf-8?B?MXNQM2tybFlEK3l3UGZYL1ZzRG45OUZUT3QxeWVrRDBocXo0VXhZNWRDU0c5?=
 =?utf-8?B?amJnNmJVWEh2Z04yT2RpSCttTWFDcWxrbjZ6SWdxRmw1VGRXVS9OODNhenVP?=
 =?utf-8?B?QncyY0Y1cVI2TWRKdmJmQkwweG5aOWxLR3B5aWNodmRHaVhweUkrV2hUbTc2?=
 =?utf-8?B?d1hUdXpheHE3TTFiTjBGWFMycUVXelBFYklWVmE2dlIySWtXcTZOMlc5QmZ4?=
 =?utf-8?B?QmFnZ2Q5TThodXI0V0RzZGJ0aHpUWDJsOThwL294SlpqVUo2ckNIcmVGMHNx?=
 =?utf-8?B?YTFGLzZQYklKTFVxZTRKbWxUcjdUTm1MemY2cVh4aG9BUXl1bDk3VmVQZ2FM?=
 =?utf-8?B?VDdRUE9YRzJKcEtXaWx6Z1g4SmtOVzN6ZnBYcTRIdU91SDg2enFnN2Rqbk5B?=
 =?utf-8?B?WWZoSzlSdGdGTkhPdHpaMVYrMityQ1RqUHE2RGxRRFhRMVhmRWVnR3Zhd2JD?=
 =?utf-8?B?SG8yWVFvcFV1aHZ5R1Z3WXpTVjI1d200djdlL3ErM3RNY2dkQU1MZTNIMHJq?=
 =?utf-8?B?eUZlS0t6RUdBWnkxNThjcm9sbkRkSi9PKy9nRTZTemxTTmw5TXNVY0ZyZlhD?=
 =?utf-8?B?eDRieWJrUzFVeGYvN2piSC9kbHNwT29KalhGZ3lmWTE5UUQ2SGs5TnJWS01y?=
 =?utf-8?B?L29MRjFtVzFDS1U4WEN6QzkvaHk5dm1oWWlJM3lkSGV5ODdKaG52ZTgrUWRL?=
 =?utf-8?B?Y0U0NkVFWWN2bjY0a1ltL0lzTjg3Q0FpVjdqa000Q1F1LzlYVXpRQmo3VFhW?=
 =?utf-8?B?SHpQaE94ZzZuUTJCem9qVFYvRHJHTGhxak84RU5pbGsyem5ONHQwQmxPb3U0?=
 =?utf-8?B?aWlpUEFuei9oOWppZ0k0SGhXU0VGejNHZXBCd3A0cjg3eTdJb2hTOERLRVRw?=
 =?utf-8?B?Y3JPZmNCMDFvSlBvekdvTEJjRjlMVktRVE04NFRzSWwvb1V5VUZKTjB5OC9B?=
 =?utf-8?B?S1RIRkhidjRpLzRiU0ZpbFZqZXBmYzhPQ2J4UExBVVViUG9GQUtQb1dRSVhx?=
 =?utf-8?B?bFo5ZERpN2xJLzdTbElMUEhJdkhCN1JjL3MxQ3RZVEtuL3NYMXVSdmMwUGVH?=
 =?utf-8?B?ZTFRUk5lckU3T0s0UGFYeEd0ZHhsTThrcVc3QnAzU05kbEM5TEhuMGZlcVRy?=
 =?utf-8?B?b0tsTWpUaWhueTVtTVNyNjNEZUhrbG9Gd1pJeUhCY3lCaXdDSmMwQjJTbmxa?=
 =?utf-8?B?M05mUkdsZ3l4ZXlJdS9UckttNGs5TFc3T3crQ04zTUZzQXB5c1djUWdYOFhh?=
 =?utf-8?B?OXRJT09HWmFwcHJYWTJQb2o3TjZEeElmRVphUWVYRWxrWmZpWjFyeGNrbDhh?=
 =?utf-8?B?Q2JrM3pLTlkrMmo5cUQyNmlUUWJOMFFacXIwZlRNdm9rcUtGOW4yc2FjckZX?=
 =?utf-8?Q?3hgnggbCH8UZb4IIf0?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dae40237-ec46-491e-c1c0-08df5bafa19e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:20.1098
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7G3wm8Piglnhhp7KgWfZiZ8dv4DHnwcKBpgZKKzOqGbWJ9LVFhPEk/4BOriyBkCr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 186A840011
X-Rspam-User:
X-Stat-Signature: qzxeh5f45wjgopomkqon53gwu6c9pehs
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797451413-483929
X-HE-Meta: U2FsdGVkX1/sq2idjhwLJCMlD3u+d4pMd14mnA1g4fuOkvsDog8rZGgvtGpMz1PrsbjNvMpu4FuFBrWokr1lm5VZMG3Cxwjjt8/dxjMIUGePotWbo3F48Poj6cFJyq9Y/45M7mYH2HZgNSh3pOxthxUpuEynPFWmZkR0AImFFgu6mtTo7aZ0c8smpUvfq2Ieh9TDNiahoNifULBOgRaLd3AE9ocEWOaE3HYTbLvzSV67SGClX6ycYxY3MNOQXKGczM835wAX9JQ12vPfH+BD6mxlJNNqdS4jBDjgjilY/6rKKALy5GC3le0EGx7Gbqn9YokeSjSIbMHoF4SkA5TJibY12SRbsaK2XA/afg16wPnySElV75d/nCqQds4xX2NvTsQHXoSzB/uPqM80DKC3Z6+DkK6+jgXNVz9VeNqUXG8HCRJh7inBq895ESbRUxkEKKXbkXb1QCwsHuuYhjA2Ls85po45LMF91qurTeCliFkZPmkYKFuONNgzFqakHx0A5oV4GRUcpTdBJqy5Xj7CGuT+OOaeiy6PT6+d4Nhs39+itZDejPmHsjw+bCWfee4Mfte6/Qcnru0n3hOa4PsKfYiNZV3/CxvMKr0MNAs/Dhp9IzkaN8yx9YJ3mwfAXFsXh0Ds8KOIoy2e6KZUYQll1HHX+kJ1JDkxoi1E/N7oxLH0kNp/iUgBYp/eCSs2+4Xi87DMzUhf5Ql+lYPfFkx3gGplOviR97t17R6Y59VXDJX+dEmo9CRMjlGQUzFGS6Kc1MBIoO/gtwqUxi0G8tOdYyrfAf/fB7K49637bVrlIsn+XiG7mL7Al0pwqDcI+SdIr4WF65Ji367u28YT6Sl4S0s75m7lg3Kyy8pd1SWaTHFp8Y6fnaw8EBOjxS2ydpdF0cOuyivgPCIP0rsOJRgmJmad82Lh6FhMfSCFfvfw2h77PdoIJS2+JvDBW5hiQ97Yi47+rMsDLC8t7zoGX8+
 OKgWDj4h
 GesiKxUCMSjSl/2IdLHBiGFj9alSyJmmwXbT+UXrLmYU9hkq6IelndFbuzG3mpWT6u/5Mjo8E2C0Xei2qyFTyfhC6roXFI6FwbQC+lGuqYua4zsGeII2sfnPRSjjGJBBJlnx8HR84rDqjHoEcqLmAkEEr2sVxeDjqK88jbQ2KqH6eiRxYTo+hlUGT6Y2g44Vyv/dj8vF/dv7zFM/yaHJMcvuiPG/0KDyjV8UDgpoWIQ/gkl9tajuUovabFLjiFQ7jWSFJ69NNXRNKbnwuLRXWyp4L7WKnlS/omZqsVUkKgWBMiZMZGytKxCK4ADusEjWdvCzqyNa5Q0TwyD7o8Svk4O3hsrxtp4fNVNpPKA7D1u0b6wTcklw2lpAlWVyJwCsGAtAuf3MBFdnP8g0ollOk3iJrk1wtNfm9jib/joINApmcsuGrXuM3akUVc4NlR6+xy9AyuR54do4O1W7CW295a23eEKVPL24N6zeYlxDi9tLpw10ZfkjtN2Fx6CPJ8m2HHkwweiu3MVP84BgUZVU5gyV4xm6dThcBXLYO7cq2mc12Tc4+rLnU+IFP3lcEVKfMbdE1+ltztZPmGlmmml7tPEAadXJTnnzIFI5QDtsZqzB7M+vtkwnxSZv/o90uLvKYbGzqiooOhVLwgwyVTYr4WinTtBBCSRBB4vIH2nLmdyinQSzkjWbUAIjgxktqObOQzcR6MOdIMdknuIU+oO4z5vloSGDu4CDV+IWTj96c/hCxZ+XwCMHifhU+iWWcQVFpgPYyZEiQbceRrEtj74YBfLheFMSSQdPDbYqSCNRFVeZWI/j1De01T8N+b7zb4bwBIYncX71+ZMrWjRb6R3LXAawrsWDUl3Y+yoDNkN2tuGl6iVgpFIld1ahquO811GvMYdaQKCxUpXT3agXPZFko1zlMWeDElJQPSxyP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

alloc_eb_folio_array() uses btrfs_alloc_page_array() for order-0 pages
and page_folio() to convert them to folios. Change it to use
btrfs_alloc_folio_array() to get folios directly.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 fs/btrfs/extent_io.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index b2739838c6462..8b88164c6b48e 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -708,16 +708,16 @@ int btrfs_alloc_page_array(unsigned int nr_pages, struct page **page_array, gfp_
  */
 static int alloc_eb_folio_array(struct extent_buffer *eb, gfp_t gfp)
 {
-	struct page *page_array[INLINE_EXTENT_BUFFER_PAGES] = { 0 };
+	struct folio *folio_array[INLINE_EXTENT_BUFFER_PAGES] = { 0 };
 	int num_pages = num_extent_pages(eb);
 	int ret;
 
-	ret = btrfs_alloc_page_array(num_pages, page_array, gfp);
+	ret = btrfs_alloc_folio_array(num_pages, 0, folio_array, gfp);
 	if (ret < 0)
 		return ret;
 
 	for (int i = 0; i < num_pages; i++)
-		eb->folios[i] = page_folio(page_array[i]);
+		eb->folios[i] = folio_array[i];
 	eb->folio_size = PAGE_SIZE;
 	eb->folio_shift = PAGE_SHIFT;
 	return 0;

-- 
2.53.0


