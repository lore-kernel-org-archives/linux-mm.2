Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BD5E606AC61
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gyTt/rri
Received: by kanga.kvack.org (Postfix)
	id DA43C6B05FD; Wed, 16 Dec 2026 15:04:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D55CE6B05FE; Wed, 16 Dec 2026 15:04:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C43996B05FF; Wed, 16 Dec 2026 15:04:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9C15E6B05FD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:04:02 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 25A6540B77
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:02 +0000 (UTC)
X-FDA: 85550922324.08.C880683
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011052.outbound.protection.outlook.com [40.107.208.52])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2882140019
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:59 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="gyTt/rri";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451439;
	b=w2NSw70KVrMl/dezqxd8znNgI4sHZCjgLJbtNrUhwIiogAKw4o2bYNIx4h1AYhp6sGdLCy
	Ci1JAtwgx3+Z+iClj9RmFXu/cK59CQxcI49PmjsN8r+FNVBjkXtV73PWjpsg5HGb6fEej8
	NVfEvU+/6JYEudRo//aJoK7tv+E8HGc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451439;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pi3BsGRXo7xz0xqZLDPsFD7t3WcTcoX3WxROiMK8a68=;
	b=2WtERDW8X8R6HjiUqacJrV45jRs2qgWZtCAsG74Yp1N98ragztCTBIlzlrIyD4wsT6L09g
	v2qqMaFFCPBtb96x4rgDEoFQ7cHQYrW+yjk9fhnsxZB3ZGqDPCE8C3BJNAW0z+wjCM6yvb
	dqslduTjA55ULrGE9gGhqpMq/YGs5YA=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="gyTt/rri";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rkh+XlrFktGgpO/El+5BXWYFon1xVxgFyhkKtk9NSA6+0A4tlWfrjSno6fCCZAeS7v21WMzew6v7oROjjk1ERMHkxxS9HLBig372veLgIvuS3HCJvIVwnJl4sHwrBJvzYLcSKrCf0PpOnLLQau6L+q06cusEKpavoUJAiRU99HDaqQZPZCrnr/j1eKLLMuCopjnJIZMOcVCXbKzd6tWL9HHkhVrSdSQ6lvT0B30TzhVN38daUCOaA/XlF3YebCMkpsnS1Jvb9poP1XPvjNWf8N7J0mJSLLOgeSsnUZuucLlq/rol/9F+co2o1h5nK1MAvQxn7hT3s6saAPF1iLwpag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pi3BsGRXo7xz0xqZLDPsFD7t3WcTcoX3WxROiMK8a68=;
 b=jgSuBR0Vy2U+etPWpVvQCPFbf3GZWLVZGA7ZbbqhfJMsHAWZU3Z0YLp+W/BGom++3L6qFTl/myUNxnxpDYdMpwGLTIItfUYNqTclxPKgPGqiMCF6sd+quZE0CfYUB61R+YG+qJOa1ZUSn0vasaDWbthFxFyxD2oqHEnhXzZu1ZgMIGudOwmw5TN/pgg2ZuyhRK1Q9uWvns2armWlDtiG7HsfidxdfltrdssUNiHISsaatfT5VpiEE5EWpKgjE8KoYSdgxIqIlwM6f7m9cp6ilCgkOflLELtERAUtiI1J4K4J+vEdTOcnCTdbRtWtfooeyy9t+RnPJNbwCggjFwFM5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pi3BsGRXo7xz0xqZLDPsFD7t3WcTcoX3WxROiMK8a68=;
 b=gyTt/rricy+mvbRks2c6qNPmLRqUbI1ybUmb/vCfFsQfFQfJUPns9LM8IsTO37mwoSuOmvm7jXXo6ppDCPuotQOGmIhKmibNmN3y1NC0YyJt6P0X65tXXAgfEZjQXhbDTDvxpS8ve8rLGhvU6QS5NBYZ2/GZi2800F9p9EcvfpdRrrAAmcNE+Ti9iNKM8o1lz/Ehkmp59wZx/CWw8zPF1b+x9NX1bvUANO1G00UNdpfz/h0Y9DyX5n8KZTSpDV2gq7x+aYa7+0AzEtkJIzru8SXPktSANMsxbKrEUGFwy2FYnD+23o2CuFSeh64MEKw2KJPRHVbAk7VdjB4HoN2M0g==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:39 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:39 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:09 -0500
Subject: [PATCH for 7.6 18/26] mm: remove PG_large_rmappable and its users
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-18-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQZPR01CA0151.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8c::12) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: 797ef3b0-06ab-432d-864f-08df5bafad46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|5023799004|261009223027099003|22082099003|18002099003|261021121427099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mPjMHMIKspRzB2nUG4+wqdndTK0ow7tbMKdGOHsX2RePHXzkIVgv4ynWmH7XoqLCHIMgrGnycKbECQus44Ifq6WPys2myDcZ9NWFBqCxCJcJtO8V3XTq1fsWuvprzb/O7DUZg8hi/ewB+Thb/IAfd094lswVsj+zknXUTNdhzltrHUyulPng6N0vZUZaL33QCeViPMlP4x9rtFiCdp89b6qGbsCMLQmootQvNgxQd9JX/gcuhoCTBLFQVYgqW/TRDOYwyRKhrt3mxSlqlNQRt7e275quanFbsqgkNxy5OQxilF1E7/IDn0crxYrFx9IBVFZI3o1mUCe8JpaJ+zcX1XBz8O2PYoOTRpoz28Wq5FnFILh8K12cOP5kSGo8P5rObAgnifpal5r2GOqsyu/ieEbcwvB/KyJ3lIg0lzWhuQuwgbhXK8xpvLf87QqKSN1bwjwsuZkTmqIb7r+vVEJIiohvc2J3eF5AJHY93OMaHuVLtpnJ/xzY+13/L6/8JsF4+tYeSybjlVedVrQnAcFzhzitVDxLl1r0cWeFjbE5JUzTgDKYwq1WerPcjnfpu0OUgBnyaOzR2Cn6V1zFrNYqNa9+6KWZJ1MomPzp6FarZ+ixJsMg1zpIhgqFjI8/rPF96AS38ibYK6F9XhLH1Gb+sKznZ0dMTzRu2/tXNNRLTqM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(5023799004)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bHRienR5ajZmRFRGVFNsOEM1Unp2VnliMy8zZ2VYeEZWZGVQd0x2c0J5aEN6?=
 =?utf-8?B?SlBwRDFlVTNCMlVkUHgyWlVvYzdaYnVCSUVIdDlvM1VVL2JCSGRhM2drK0lk?=
 =?utf-8?B?QmpHY2xPMU9neDY4RUhnZUQrL2xuS29NZzIwOFp5K2Y1c082OUFMK2IyYjNi?=
 =?utf-8?B?V2dBNmo0U1BkWXdHV3c0c29OU1RmWWdWRU5ZWWZxRGVpMUNxclZGL1htS1Rx?=
 =?utf-8?B?YXF1Qi9QM003emwyVk83NHVMUlJFV1ZXNzh2djlKOXJLRHpJT0s0TmU2OUVR?=
 =?utf-8?B?Ukd4L2ZZRVVNNTFKZEhjMzZKb2Z1djVXMis2VU43WGVPSStJNWw5blhKUkVP?=
 =?utf-8?B?MkpqbFU2Q1lVYnJZUUpoRkp4NlZIeTZzdjB5SzJNNktSWkNYb0E0RUJmam5x?=
 =?utf-8?B?eHJxSklVOUl5eFlQNEQ5RW1INjlzeXlRQUpKVkVEY016SU9WM3llTHEwbnhD?=
 =?utf-8?B?R1plbFlJdlhZaXVDM2ExeEdzVXJWdmp5K2drZVNKNnBnV2VMUDR4UklLbHBG?=
 =?utf-8?B?TzNyaTJjVVpjZDQxMkk2QjROYUJZSEtsVU9yb2hoRUtVR2N5b2NiRnM2dlda?=
 =?utf-8?B?OU5wdVJGK2V2SDhGOUo5VCtXaW9SSjJJTmQyVkI4YVZWb1VGZXpUZk1vaWZq?=
 =?utf-8?B?MDNqczhTS0hpSmw2a3Z4dmYxVWNnRUdEWkJHZGRGU21XREZJUGordjE2OUdC?=
 =?utf-8?B?dmkvUDRUWWU4elh5dENoT1FPMnRkQ2VZSXhTTU5Ock9qTExGTFQ4K21xeE1t?=
 =?utf-8?B?UFRWUjUzMmFrMkNmWkQ0djBKY2huQ294UzJTejNvaUhDOEZCa1p0bXMrbS9r?=
 =?utf-8?B?dENRTUk1MGNWZ1Y1YUZyWFN1Sy9NeldZWi9RSzJSR2d4aUh0dlo0ZFdUOE9P?=
 =?utf-8?B?TmpHZVNTRWdOQjN6Y3ZvTkNWM3NWdVN1MWdnMHRWVlZVTUFiTEk0RnBicDdi?=
 =?utf-8?B?bUNpOE5tRVd6SkNuMFpxdHB2RjNMeFNQTTVMbXl0VXdlSHd4enZBZXRzNVpH?=
 =?utf-8?B?ZXhZQ3pCMGNURURaRHEwNG0rd1kvWTc5NUNiN0pnekVhNm00VWd1Zmg1QXRP?=
 =?utf-8?B?QU5pM3NsVTFlU0tUNjQ1WnRpd29CMTQ2Sk9uTCtSKzVreEkrL05tbW05T2NB?=
 =?utf-8?B?NzNFYXlJWSsvclo2TlRURVBjVmVmbVU1RzQrcS9nK3BxNzNRaGZFa1h6MVFo?=
 =?utf-8?B?bWU5SmdCOXVUZlpWSFlqSll2R1ZQOUx2ZE9UbUh4WTk1aWFZOUhDRzFqWHFI?=
 =?utf-8?B?MDE3NHhzTUpkSllQK2U2VXdpWWMwblU2WFF3aitoVFljRllxcmp4emU2cTdQ?=
 =?utf-8?B?STBFWUh0VjZxU3JkdmNNZTZoSjFvelRNRTNHbENKTCtHZER1dTFISm1mUWov?=
 =?utf-8?B?NUpDUVhhV0dxVmhvemZTaFY4L0hFWmFpNWYzb0doaGVuV1EweGJoa3RwbTR4?=
 =?utf-8?B?YUZGemJudy94ZjVjTS9RaSttZmxyYU45aFVwb2JTMm9VR2VOSFBVajNubFhj?=
 =?utf-8?B?VHlDWlVyK3VNWVBUalNFeVg0MGRzSkxlNG0yUnQyaWtkMlB0R2pDVkNUWFlt?=
 =?utf-8?B?YUZMaGdDbm8xYlk2ZEc1UXNtVW5pZ2NJb3hEdU55ZzVVL2JOdkZNNWZQLyt5?=
 =?utf-8?B?L1BmdFB3Y2xQVkhoUGhpRmpXb2lSdkhoUElXRXFRNWloMFRORGxFb01UalMy?=
 =?utf-8?B?VW5Gc1k3M1NDV2lCMjBlU2thNVBqeGlPQUlWT3cwa1l3eHg3WG1QY3dRdXk5?=
 =?utf-8?B?ZHByRlBHbEJ5cUpnNW93YUpJRjZuRHk5MW9xTFJzUkFoamt1MWMyTmJuOFZT?=
 =?utf-8?B?L0RvWWVVcmN5bC9XUW8rZitPVVJtVlVTS0R1YTV6Q2lXRitvYkY5bjQveS95?=
 =?utf-8?B?OXlXdlBoTy9oY3JlUEllRHJBTkpYUzZQZTkvbjBqaFk0dnhEd2ZlUmVJc09E?=
 =?utf-8?B?WTRjQWhsQ1R5UWNJYzAwRXo1QzN2U2Q4YVlJY0gwQnU2QnEvd09pNTVYYXdw?=
 =?utf-8?B?QzltVUIzUy8wQTEzQzkzTjVMUm5Sdnh4Tm9TR3QrLzNjUkFlOGF1U09RMklE?=
 =?utf-8?B?M0UvcGtjWTV0eXQzelRpOVJUMlJyaDZJQXlCemlwY0p6b0U1ZEdrZEsyUmkx?=
 =?utf-8?B?OHVrR2hPTXBaV3E2VWRpckw0bm5oS3FaRHFnMkd1UGhBNWFDNElaNFlCM1Nh?=
 =?utf-8?B?QmFtc0lhZVNDZHh4QWMwa1VmUUtMVzlNTE9uRFRVbmo3a0lhaHViZnJTS01o?=
 =?utf-8?B?bWxsUFZEakZsdlJrdmRRUDFQM2pTMDlYUlAyZHp1YTJxVlpIZ1RzMWh4Q2hl?=
 =?utf-8?Q?+mPqnEPLJeEAOJXiKp?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 797ef3b0-06ab-432d-864f-08df5bafad46
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:39.6986
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LVvaW5D3dWMVEfJxTMa/XMTSC5I5+Cq3EnYDFcYyp8AaRAE+j+pH3vBpaACYcKJn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2882140019
X-Rspam-User:
X-Stat-Signature: az3d1t68mbxa4tke3oog1ye7sram85ed
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797451439-825867
X-HE-Meta: U2FsdGVkX1+NAXPtJQuM0UybG2UCzwjfMsFwnAeH8S5tdsnxDhHV2+tu6JSF3MWX4MnljKe+KL+lwyQ3Dfl4hg8I1gJlGjpR7fkD8xkqBZkz+0XD8w5Gaj1qjA1EjblkA+81768vVYYUCXqNuiw4ExWOqBcjix8GqDuCU5Nro/9r/hxjrWiZnDi9UtFbLb26HCLXcUPGbEgMcquQawqe3sq9kUdYNvcfqPSep9PAusJGDQgMn+0A/mS8i37sLcBRGE1kBYZW9qwFjrVRnlWcnjtbkIkpbEbjHDssVgo+yEyXCqVos3eKtlzvzFVdlNpprP3N4reopeINkkMAtFVupYftmJP4Ne6V7pGLtTgCjLm2C8/BTnUsYauRlHNk1T9Jta4czLKYTaL4xOdywhmsfudWTJvNjezRYMSkQeUChv5k4+9lGEXzqYvCxTvUPAzzAhmCIU/TB0h9Pp9na6dl1cjrwCTBLdqE6LOQ7/1bDhuYSAkmQ8BXiMAs7nMUTEXHq9w10U8V3QfVLLG0t1sjg1rWSIOz5OGXWRYwHdQzy/KOM2scTQhbSlDBZbFcDz3ryo/M1toxzbW1oy4DrwN05rLR3JkCXAtSRIVeRVYrbpjiR23bM9ocQyADrmRNllLI7rX34KHu16yl+b2AEdt0JuPJxwi3naGs3YhfOYxgF+Wynh+eE/oGSXYC7KAjS6lqQXFE3HanP4y0TltJFy8ga9kCNSYmv9WnyWeDAdjoOGOTZUHPssVBmc2KpT3u+mCe/jYHclSe0NZPwpgw2emGTT/jKt3qYIqGHJE+J8GrzIeXk/aCtnRbueninOd19Y1mAAfxRzqQ9uR85p3MDcIuzbgEy+CBdXhFoze67iWX4Jj8UsNwRZmsno1cPqWoZyEE3/SQfG67ybW5UN2uBX5yAzWU+/aLnI0bxQNNjajiMug4VQ95piC3cdQ/kGGLDHD8dfxgbS08jGKv+3ejEuu
 R59KQ8Yl
 UtUz/JljzaKE3hdoMEeXU9Fv/EB/WCOZl43qZ+Nf7HUDtdOJWj1Fp1r1+zCL5dwd4kDu2Z7YsD/UmB0itsPyRM0H2lA2MuDkj/DuNTF5kqf8zhoRYJyV9r//xKpGxliP8uWbYmVRdT5Sfna/4vVgzkFeFlOsnG+4jDb02zJhJg82wFtEt5fX75GdW4+sfq/GunV+JuExGXd1OAzJDDfOO42m97/MK1tX2y1udDsbD6pkGH3q5NGeRwLRZhBrUt7CgZCR8EW2tmbuE2K4k0hAnZRTFXJa+0fZPSop3cObZ+dBQjnaxllta6V691ROGTfIf1zy+UA6c6MWkGnEmtzOwfX03e+Np4O9U8GFye6ohWyJ9716jmfh2vEficjAZUgJqBm92BmSVd9BmDAS/yniONJM8WPHOx69kkbk7LylvNMd8dUwgmLxXnVB7KG18rOLUUkUMarp2sjY3xnSyVvL8unjXNJklG7sYrKjcBdreYFsKuwJnUPrmU6RDEUZXZBZmnQUNyldqMkHcQALzVQVAfD8vBvu8aEkTfBxUCMa3cPoTt6e/ms1RHedRbYg+PX6RQ3tj9stCuRn/slnaUFFHq4c6rZKRowGmYXkn2myoZAwYFuOuqrAebJaXca89n+CFfi1Y/KHe4ZnbteKG7C3gFllopgXND7ppfAlQ1IMHPp9ncRbvRC6yrHG4xF1wC8s2w/YqDG1Z2EdiTbENDQWbJXY0ZMPPxaIS8S6QsRzpYEh67+h6RNfENybrK00rg1NzMibE91qBzVCxCHRgWi/uK9wfTtTgN4e0DQrqM+XBjbzWEE8WkUof6OXrQ86ZX75MxizJzgJ9Z0cqlrxqNJlIqO9UGAAF0qKvr3b5zfIjfQgxzq5fnfYxHqsMVXjWghnJPAUdomddkOKt3Hd5KA3RZfZAGg+tHZsA5JUtt88ed7980/XPQ290U17kFjv/uxIMvTuXhJ906UaVN1Wr6k7i9E+k5aNx
 olGH2zDq
 Sh8elhq569IsIp3xTR9Y5QllBTzknAZUC3TMc/sMSMZJxrQMYsrcfmG9wzC1bQ8MChAEy6LTD6urpKg8urmH3jXUSxPe4ZyXoPSwnGNgoEjKo3AWk86q6prt5t++sZE2Zh/FEqm+0kGebLK1Mi+Foe4yQCMcodmabyI2OQJCh+wiPx90vgTbmRjYOYyTJcWF5s5ni1utka/czGaCv0PIeGbnv3S4hOLx6mbbEeAgZdE4cezG8QpyM7eX74JnqGH0ee8qyJ4y/fvxHCO3YxrQsyaGOlJJ8LEXthJHG+2YR/dRzz1ozuozE52aP/EJf/XMk2cW/E4mHu3WqpsHX6AXsX8gWcwiYy4cLVn1fddCEc7Tm27ghCV5NGocXCHRjVGnIe88Dd3aBUWoX/I0p7uaS52uWbK6X2XNMxQgdh4scROGroR/uUnRGI8KQ8qstDimLbiHSJvYybU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With folio_test_rmappable(), which tests PG_folio,
folio_test_large_rmappable() can be replaced with folio_test_large() &&
folio_test_rmappable(). Note that with CONFIG_TRANSPARENT_HUGEPAGE=n,
folio_test_large_rmappable() was previously always false; accordingly,
guard folio_unqueue_deferred_split() and KPF_THP reporting in
fs/proc/page.c with CONFIG_TRANSPARENT_HUGEPAGE, and also restrict
folio_unqueue_deferred_split() to anonymous folios via folio_test_anon().

The hwpoison-inject debugfs filter now regards compound fsdax/devdax folios
as THPs, while /proc/kpageflags still skips ZONE_DEVICE pages.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Oscar Salvador <osalvador@suse.de>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Harry Yoo <harry@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org
Cc: linux-cxl@vger.kernel.org
---
 fs/proc/page.c             |  4 ++--
 include/linux/page-flags.h |  5 +----
 include/linux/rmap.h       |  2 +-
 mm/huge_memory.c           |  7 ++-----
 mm/internal.h              | 13 +++++++++----
 mm/memremap.c              |  5 ++---
 mm/migrate.c               |  2 +-
 mm/migrate_device.c        |  1 -
 8 files changed, 18 insertions(+), 21 deletions(-)

diff --git a/fs/proc/page.c b/fs/proc/page.c
index 6aa99e42ec222..be2b478fa3465 100644
--- a/fs/proc/page.c
+++ b/fs/proc/page.c
@@ -181,8 +181,8 @@ u64 stable_page_flags(const struct page *page)
 		u |= BIT_ULL(KPF_COMPOUND_TAIL);
 	if (folio_test_hugetlb(folio))
 		u |= BIT_ULL(KPF_HUGE);
-	else if (folio_test_large(folio) &&
-	         folio_test_large_rmappable(folio)) {
+	else if (IS_ENABLED(CONFIG_TRANSPARENT_HUGEPAGE) &&
+		 folio_test_large(folio) && folio_test_rmappable(folio)) {
 		/* Note: we indicate any THPs here, not just PMD-sized ones */
 		u |= BIT_ULL(KPF_THP);
 	} else if (is_huge_zero_pfn(ps.pfn)) {
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 0abc933fdb45b..330984a738460 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -189,7 +189,6 @@ enum pageflags {
 
 	/* At least one page in this folio has the hwpoison flag set */
 	PG_has_hwpoisoned = PG_active,
-	PG_large_rmappable = PG_workingset, /* anon or file-backed */
 	PG_partially_mapped = PG_reclaim, /* was identified to be partially mapped */
 };
 
@@ -898,10 +897,8 @@ static inline void ClearPageCompound(struct page *page)
 	BUG_ON(!PageHead(page));
 	ClearPageHead(page);
 }
-FOLIO_FLAG(large_rmappable, FOLIO_SECOND_PAGE)
 FOLIO_FLAG(partially_mapped, FOLIO_SECOND_PAGE)
 #else
-FOLIO_FLAG_FALSE(large_rmappable)
 FOLIO_FLAG_FALSE(partially_mapped)
 #endif
 
@@ -1220,7 +1217,7 @@ static __always_inline void __ClearPageAnonExclusive(struct page *page)
  */
 #define PAGE_FLAGS_SECOND						\
 	(0xffUL /* order */		| 1UL << PG_has_hwpoisoned |	\
-	 1UL << PG_large_rmappable	| 1UL << PG_partially_mapped)
+	 1UL << PG_partially_mapped)
 
 /**
  * folio_has_attached_private - check if the folio has private data attached
diff --git a/include/linux/rmap.h b/include/linux/rmap.h
index 9f5bfa317a5cf..a74e31d0a7579 100644
--- a/include/linux/rmap.h
+++ b/include/linux/rmap.h
@@ -340,7 +340,7 @@ static __always_inline void __folio_rmap_sanity_checks(const struct folio *folio
 	/*
 	 * TODO: we get driver-allocated folios that have nothing to do with
 	 * the rmap using vm_insert_page(); therefore, we cannot assume that
-	 * folio_test_large_rmappable() holds for large folios. We should
+	 * folio_test_rmappable() holds for large folios. We should
 	 * handle any desired mapcount+stats accounting for these folios in
 	 * VM_MIXEDMAP VMAs separately, and then sanity-check here that
 	 * we really only get rmappable folios.
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index dfa0ad8f524be..f05dbee3bb490 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1273,8 +1273,7 @@ static inline bool is_transparent_hugepage(const struct folio *folio)
 	if (!folio_test_large(folio))
 		return false;
 
-	return is_huge_zero_folio(folio) ||
-		folio_test_large_rmappable(folio);
+	return is_huge_zero_folio(folio) || folio_test_rmappable(folio);
 }
 
 static unsigned long __thp_get_unmapped_area(struct file *filp,
@@ -3932,14 +3931,12 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
 		 * which needs correct compound_head().
 		 */
 		clear_compound_head(new_head);
-		if (new_order) {
+		if (new_order)
 			/*
 			 * PG_head is set above, so only set up the remaining
 			 * metadata on head page and tail pages.
 			 */
 			__prep_compound_page(new_head, new_order);
-			folio_set_large_rmappable(new_folio);
-		}
 
 		/*
 		 * PG_has_hwpoisoned is on the 2nd page, so set it after
diff --git a/mm/internal.h b/mm/internal.h
index eba5cff203763..ea70b01a1d1b8 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -800,10 +800,12 @@ static inline void folio_set_order(struct folio *folio, unsigned int order)
 #endif
 }
 
+#ifdef CONFIG_TRANSPARENT_HUGEPAGE
 bool __folio_unqueue_deferred_split(struct folio *folio);
 static inline bool folio_unqueue_deferred_split(struct folio *folio)
 {
-	if (folio_order(folio) <= 1 || !folio_test_large_rmappable(folio))
+	if (folio_order(folio) <= 1 || !folio_test_rmappable(folio) ||
+	    !folio_test_anon(folio))
 		return false;
 
 	/*
@@ -816,6 +818,12 @@ static inline bool folio_unqueue_deferred_split(struct folio *folio)
 
 	return __folio_unqueue_deferred_split(folio);
 }
+#else
+static inline bool folio_unqueue_deferred_split(struct folio *folio)
+{
+	return false;
+}
+#endif
 void folio_batch_unqueue_deferred_split(struct folio_batch *fbatch);
 
 static inline struct folio *page_rmappable_folio(struct page *page)
@@ -827,9 +835,6 @@ static inline struct folio *page_rmappable_folio(struct page *page)
 
 		for (i = 0; i < folio_nr_pages(folio); i++)
 			__SetPageFolio(folio_page(folio, i));
-
-		if (folio_test_large(folio))
-			folio_set_large_rmappable(folio);
 	}
 	return folio;
 }
diff --git a/mm/memremap.c b/mm/memremap.c
index a8ac234d8cbc2..53f8afd3205bb 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -539,10 +539,9 @@ void zone_device_folio_init(struct folio *folio, struct dev_pagemap *pgmap,
 	 */
 	WARN_ON_ONCE(!percpu_ref_tryget_many(&folio->pgmap->ref, 1 << order));
 
-	if (order) {
+	if (order)
 		prep_compound_page(folio_page(folio, 0), order);
-		folio_set_large_rmappable(folio);
-	}
+
 	set_page_refcounted(&folio->page);
 	folio_lock(folio);
 }
diff --git a/mm/migrate.c b/mm/migrate.c
index db25810094004..d3e093c923a36 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -622,7 +622,7 @@ static int __folio_migrate_mapping(struct address_space *mapping,
 	if (!mapping) {
 		/* Take off deferred split queue while frozen and memcg set */
 		if (folio_test_large(folio) &&
-		    folio_test_large_rmappable(folio)) {
+		    folio_test_rmappable(folio)) {
 			if (!folio_ref_freeze(folio, expected_count))
 				return -EAGAIN;
 			folio_unqueue_deferred_split(folio);
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index c2c5dbe603d85..9bee88c353714 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -863,7 +863,6 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
 		return ret;
 
 	folio_set_order(folio, HPAGE_PMD_ORDER);
-	folio_set_large_rmappable(folio);
 
 	if (mem_cgroup_charge(folio, migrate->vma->vm_mm, gfp)) {
 		count_vm_event(THP_FAULT_FALLBACK);

-- 
2.53.0


