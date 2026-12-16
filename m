Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B54D606A6A7
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d2ShpunP
Received: by kanga.kvack.org (Postfix)
	id 818EE6B0611; Wed, 16 Dec 2026 15:04:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AF846B0616; Wed, 16 Dec 2026 15:04:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6207B6B0613; Wed, 16 Dec 2026 15:04:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2FADC6B0613
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:04:06 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A9D99120B0F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:05 +0000 (UTC)
X-FDA: 85550922450.21.9A4270C
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010000.outbound.protection.outlook.com [52.101.85.0])
	by imf31.hostedemail.com (Postfix) with ESMTP id C582620009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:02 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=d2ShpunP;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of ziy@nvidia.com designates 52.101.85.0 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451443;
	b=jUBFnC6YfF/pxrR9WJSpNfNimbntGs5otKmxBQLWCe29SmLW/Q5NbiMjLzz7Z3It94RwXp
	kymeOVg959JSs3lAvMnCai3TKY7HxacV/WRwkNbgSHdLyBhqCq7sVIcG8FBBaQqS+6/W8Y
	JEvXpaIftVMw/IOyvxSDa9nS9p/UoFY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451443;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NhQzJeUlk8mUhxO90RyUnBZpgAFcZdKyFE6We3++BJE=;
	b=0WQN3WQU5YbpkmB9RUYnAF2P0F0HxkrqoaXiV4jIwUWbqSRSYlEbiRSOjUbGyiuJxRMzgF
	zBwr4PXupL5I9lG2bjK3LeThJBUrN+Lw52aPWVicXclKWXJPlbqpV/k32N411qpAvG5YAK
	Mb54w9ncoHvZmmU/dVnbwLnKZ2xNIPQ=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=d2ShpunP;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of ziy@nvidia.com designates 52.101.85.0 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xhGVFEI8a40LROYnUDsFjfe2c+8IxW/0J8S9dN2bHR5o5Z7ISae3e8F88XMdwW87hCy5s9h/hZiDzXjofRamQk1pFR9h4bAmWxm1g08BdXK4PIHfh3nWr1S6dVbx4pmlvsYXSu3R0BlsjmoHFURfN8u8zCV2xT3lVAy4s6DMQP1CwFmzVrqIG+lQ7kekwBudxPgc4lP3PS7V4Wnai2AikA4rYc+14t2p2GA9DovO8aWdhevYUj6T+pzFSecz9js/REgKd8zPV8ja2IOvzLhZ45PsZ6SPieyLwTMG2YfZc3tC7QbyfLIzL6ThCzNuj9fuLJ5I4u4MczBxA0Th/hieaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NhQzJeUlk8mUhxO90RyUnBZpgAFcZdKyFE6We3++BJE=;
 b=a7D1Mz06ckSgZrE8RwVijC54bk6q5XPdFiylmD2mq/67txWl9ihEEqhHMitGTQeqZt2c0KBejQKhDqRroC3IuFy6SZwl7k2A/uK5WcvlyIXTqSxa4r4AL3pIXduBq2zumPODIKswqADY3LE77OZySb+GxSHmG6J2A/9UcxVsnaHB56iUWawLWZtmcCjxIe0PzYqcI+ix1tO3yBxtNHViz9eNEENzNcor80P/KNCgoJIwbRkhonHLLoJ71E51dqSrRSHvlPNdLLuQ2MYfIGUjjEAEU09KyoTzZdjZd5GIHAp5+TMHzmXkorQ2tkCCg6P35VPmPSECAKLhZHIMvssdEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NhQzJeUlk8mUhxO90RyUnBZpgAFcZdKyFE6We3++BJE=;
 b=d2ShpunPCPF5Gkd+crsP2ahFtWrGdZVV3Bbh6bnUZoIFfnC53OjR9iaDf5Nt9iJck5jO6oXf3s/40QyIGgQoUGFQLrVNEjkJOUv+y/G/iJ/LiApGxmSMKLg1dja9tLofd8SUKHHxANLCXLG7KzdKfx2SEwoLmK3qSWM8G/12nFDLq2SF6lWwaNuB94TIanWrol7dDT15ygJ4TnHLAaiwD5WCX3FB6p8KbKNrZs/oegudku8NvzqMtlQxk8OYjr51yEZYFzINoizwaTkzUswk6ojR5Eso5h1j828j6g2A9gRQ6EhgV3FqxLKbIPUgyJKIkAb+sPgo3I/+AX8E1iAqzA==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:50 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:50 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:16 -0500
Subject: [PATCH for 7.6 25/26] mm/filemap: __filemap_add_folio() only gets
 rmappable folios and hugetlb
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-25-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Jan Kara <jack@suse.cz>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQBPR0101CA0229.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:66::35) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c16faf2-b5df-4d76-aba2-08df5bafb3f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	BTBHcnr8rrpltkf6ZLaKrkDJpLQWPeHQ4TaafrqJRVfrGEO5gbrIDXYwkGiwoDvcS/86VnuFb04z4/21XgFhDr6/vDIWLDwLjTXA+DBzG0x+mFKUh4NcFQDe99thCPDZBywiI4SKtbRqwYOOpwLFFM7c85Z7u34LYmMfgvuHvUsMfYxhXuPc0/Q7z21Ywkg/hq6tW7aYRbdKrDc84zlNaUMkxwGdaafb4DSV9525zXGOx9/A80zfAS2m2VgfEwcsCHn+9MNyzYuIHhn7UO/FppU4h5mN1SPvYA/BX9R1r5v6z0iR+d9d5dxXMk3Gv5bbAcS9+YGe/2hiytNY861EoGBCqHcMO/vSadIXZKyIXpoGhVvPFt1wTQo3d4MyXOdIEIK5TxI/5R5dPirlCh4w7c4HEtx9/Ni1V5R1g9OONizv1E8958reH/cqQ1W5+yGwhUjYRA2tWXBhkSGB56XBJgvHXy0RiWtkzAsEYBC6C+aLt3xPvSY1H33dLHhDB858/s6/CAXKoWvd8s0c0GbIA/LW5b1jpulnmvsCNvVG6ndlzsXg298eAFBhKsqcSklVLnmWu6vAXwRyvRe47cqFi7bcohDDclaiJo3vPXQjxhFfy7FErJ80j+Tw9wDiwBS72oVTOC5x8naaXb4kZBL9Z69+X69pAX24rSLQOvImAMc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WUhVU2ZzMXBGQWpEMkNDaURUTmZyQ2o5a3M4WXNYTWdBVmpQUWdiNzh6TkEy?=
 =?utf-8?B?aVQ0WUo2K1pBaC9Eekt1TEhlTCszamxNUTNGODhvTno5cVVHeHExYmhxYXYy?=
 =?utf-8?B?V0FsYWYxWnJHOWo3WnUwemZRNkUrdlE1c2xDZmZXMUxHRkxtU0RQTmhRYnoz?=
 =?utf-8?B?V2dVVys1SGNPRGt1SlFqK281cVVlRUo1SkdMU1ppZXBsSHNlZ0FWR05rTTdt?=
 =?utf-8?B?bTJxK0s0MWVoaUh3azZKVUlEMUZrdmE4L1hMelNBRDNVUlU0SmpiRENzMG1L?=
 =?utf-8?B?L0sxWUY1d3czMEErTTVMNVZHdjZDTm1qeVVTRXNqaDgzNUNnS0Z0OWd5UVBz?=
 =?utf-8?B?YytLbmNYenFoVldRenJJcVFpT3RNS3FYZmNBaXBDZ2FQZVMyWjFwMFVtV3gx?=
 =?utf-8?B?bjlqT2hTVVUyZUE4OHJxdVltdFZQREdDakIwNkEwUUc2Tzg4dlR5Vjl6dUNH?=
 =?utf-8?B?WFBoZExyY1ltaHFRb2hOUDU3R0toVHJjL3o4b1RkV1hOeGlQZENSZU1Velkr?=
 =?utf-8?B?UzNCeVBSMVZPMHFIek5YMkNUUERuWmNpSURhNHo4YzZ0OEFqZFIxdWI2N1o5?=
 =?utf-8?B?b25ObDdpclRDQ1VXU2FsNG40WEtRdVBMU29NQnNhU3VqK2U0MSs1VE9wMml0?=
 =?utf-8?B?Y0VLZTNDUDlXa21HWkloR08yU3Q1dDdyWEs3UjdkOFQ4WEdXYXJMd2hKWnZr?=
 =?utf-8?B?L1IxVVNMVjA4OWRVRWRNUURrSWxiTEV6UDhTeVljZ21lY0hJKzYyTkFHQ3Fo?=
 =?utf-8?B?YVNpL2I5SlkrVERTVEtPN2E5VzA4ZUZGYUJWdERVT3ppZ2FuTU56OFZEdEE1?=
 =?utf-8?B?RlpyYllBc1pUUXgyL3BqWHFQNmozTGthRjcwWmNpWHRPSks4LzUyRUQxNUht?=
 =?utf-8?B?T0M4YUhtQ3NYQlFmL0pnQUpUVGd5cVlaa0VITVo0ZVNQQi91N0RDRlQ5TUxB?=
 =?utf-8?B?NTIxbm94SytvczU3MTMwMUlZeGVocHk4enFTRTJsWTlIL0dyWXZhMEpJNlRz?=
 =?utf-8?B?WnZCbDFYU0RDamFWQkVxckVsSGZRaFYxZ3p1dXk2U3pXb2l2YUtLNW9udWdK?=
 =?utf-8?B?ZmI0RjkyZ0F1TEZsdUxTWVlMaXdQdDcwUnZZYU5waHlqZENRcFQ5blhSL1lS?=
 =?utf-8?B?VEEzQ0t4NkJjZEVrQWxyMUxYRmY4bENFeWtPMDFGNVZONEpTcWg5QVFPK2hp?=
 =?utf-8?B?T0V4eUVObFRERS9MZ0ZJU1l4OXZwT1lZU2hVRWovcWFMTEt2dk5yOGMwUTM4?=
 =?utf-8?B?Vll6cWliYUozSWxDNlRqaUduSEVNZDRFRU5DRFlzc1ZZek5ZdzlFZVNwQWY4?=
 =?utf-8?B?bnhwU3Jod3FXeTZFeTY2U1ZVR1JkRnFDUUlRME1zODdIeW9ibDNTdHhDYXcv?=
 =?utf-8?B?Zlh1YkJoUHNuTDBuM0kyemJVTHVQaDlnQ2l3TVJBaVRMemJvNjBTZ1htQ1FW?=
 =?utf-8?B?RUU5L3MvV1FSelB4VC9BQUtVcGFsMlVqT2FNc0JNYUwzNUZmTit4ci9rWUQz?=
 =?utf-8?B?UlJHU3Z6RE5EdXZGQUNlOTg3akdpd1krdGJSTHJGM1NOZ0xSOWJKV0hROWFo?=
 =?utf-8?B?NnZieXRlekppZENRZWczeDdxMjNGNkxmdThpenAzL1FjWWdCNFlLYTRWdzhr?=
 =?utf-8?B?dDBIYVRxam42ZlM0UkhGYS9scUJ4K0JCRUtNWnV4TjhxVm5RTFBSKzZ3K2lr?=
 =?utf-8?B?Y3dNMDF3WUxRVzc5UkJzdVVGYUFYZWRMb2ZOQUhVSXdCaHZ0Qjg2aEp2VzIv?=
 =?utf-8?B?Q3paTFJvZHVMZEExams4K1NJVUI4R1dyOXl3MXU2U29hR2x6dHAvR3FZVnM5?=
 =?utf-8?B?UndJaWhLMVFpQzdHWUdhVk1qbUdNUGdudktRVEh4MUtYdEJ6MStucDdub3c4?=
 =?utf-8?B?VlJMRkdjMlViNHV1N1VsL29pS3ZiMXZCUGtqejdvcUVoWGsvelcxS1ExZWZG?=
 =?utf-8?B?WGIyZ3Jnck1FcTB4a09zbDNUUm1BRVN5YktOYnBMSjRIQXZZNDBaclZQN0NM?=
 =?utf-8?B?RStTQStvamc5SWJ1SDdOVldiSEppT2lrY1djNFo3TzlqcWVPeGQzTjRxQnJw?=
 =?utf-8?B?ait4dU9LQTR0RFRWL09ZZlZPajZMZUQwL2FCOEZjWE1FeW5rZDEvT1RhL0E5?=
 =?utf-8?B?YWRHdFV6VVlVdnFyNTU5dHp3NEExNTRaZlhYT2lsNDhkekVudjQ3Rm9aaWlh?=
 =?utf-8?B?a1UycHBlTWYrSXFaVGh1U09reTlIY2hpSk9XRkRocnl2UlF6S01vcHUrS3BU?=
 =?utf-8?B?Zk1vZDYzeE8ra1FKNlhkeVNLc3g2ajgranpZbjBHKzlVODg1MXpiRXFQSVV3?=
 =?utf-8?Q?JK6KzOQ+DjVAD7DpP9?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c16faf2-b5df-4d76-aba2-08df5bafb3f6
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:50.7941
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tCCbl22S3yMdbww5w/qltYWAs2mWvEj6EeUnqKyluzfacrT+SkS9xWb9/kgrfBKC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982
X-Stat-Signature: bsws6trd8bwesz13nxr4skr14tx5oyan
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C582620009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797451442-454610
X-HE-Meta: U2FsdGVkX19oSEF2wMYmlkEhb6UDqbvulqK6lfGafRdszObRdUcCovmQBUuLh0m2VAtqWcQ90QAd6BZImhcYhIbYH1lEfuK6uCadNiHyAwP1ARLv8D4CZO4rrAk6y7p5SrkJJlpTpeMSxfHWMU98O41FVj6qVVWr0eWGvd6ZCgqzKyraEsNBqSUM402twmmpiNO7/iIhJAbsr/DynmtB3WIBz2lBlZKOcj4AjJUvhdFCJPDBrJDLHHwBGlC1Lyo1xAYdiEnM4y8vwO8Y8ovKR6aqgzhtfblz/DazD74VcjbJj7C1Z89jeZWsMXF21UL7dGEd75y6Xkpqf09uKALk95j2yPTMgZIH3uI8kxEgnIB8/FwyMJyoqNC/0/HWgb+HTlGyNtk/nl5d9Iy/hkE8dzsS8kQqorHlZHNoFB9En9VvoUeSjlR3GZCxXL0aHvSnNYcnomnjUlmKosJvDA5x0QeS1/btTdo2braf/xrHYJ4z46RRreOuAL0uB1xQguHKvYTorVJtnUhDlnaq8nz05Sl3bw5q9wMF/FoJNomHxRDWTBKKv11oR0NQ4ncWY/OWLF/I91L/VDTZMXJ6rKGwyWMPVemRzksGqhoXPIKA/qh0m7mdWSnqqrOZyjAg7ZyG9C6rD0nxFwDDNDiRIhTdbbZqZLXHfWrj0lHp+jLqkMip/bcjwWAVbUjXfgdCDzy9vPxBT4WkCvVU7IHGs7zwiGwfXAmyqVojClSgzily8L4FhdALYziNkPXmV0kiUz/iMZNYg3GObZK3eLIaGPsvldBIVpkYzvxNrXNksO56dm6+/5sGMURko92HearzrDySjO37xsV07rbq02tmEECp1/LhQQdDhwVLLtPbJrFFx/V7KKG+aZPVmdLR9yDQOFYbsMl/iBpXF7EVCh1tASeUpXqUffjGHWBrkXc0oFP3UFGt1hmFkj04MDhqkKb93+xbtGr1BYFoctxVs01TtGs
 2pUeNgJ7
 WW/my5xotmOuh4CnGQ7oBB7GkaPYT2dzJY2cuVMa2DY3Yr+gtWVwVEI58GyQ1/EbSDGsOvLc6GCqRP3EaosyisMtIhzlCA5iyfrHoLZRLpFQbmssFwzRMIS4YU9asrWaLJh94TiAs/rQKnER2Fb3tlXEPRPhnJa61ZPRGeJaHSeQ/ocM3SisGRxfforUvnFPszV3vcAg028zIr8YEj6fviZA53DDR7fyjx6wmf2yWQrPQmU7m/VWJziQo9J6x2kj2dVX0LRjfdTDBmdMQEo+pfcmrhX1LexTSsypBPgrlMJLNrqyPJskByBbUyxb8ldE9rS77DzHxM6NNu9tnu58lKehr1Dc7JGTSURvd5+rPvEYaM2LQhv3Xb3jtNLuYms0hEq90/yayVAHi4EImIoK2cIHuoJKZXik9sTAAvBXxaQkKUX/0tNPTJODu5DLNGbajFyl6BlhjOHNx/+1cQPZhreqOfhPyjgVpVcYapO0FQVlQXXrAQ2DZMfHe5lfcsquL5Lfiu7qM3TyYOXqd+yCrIpHiqg8nP7GBwLs2AjokmbUaSE7MX1Kdqh+fDfy4AgIviUnkFEj/NaJuG7WJc4fOevaI99qHpjxfl10ldCGGeRGXAYc+jD2NERg5MAfRg1E4YBJSa9t4cTB5Enoj42fooSjD6e9OVNMn3pxYs5XA0n2B3XknBZnmTUymx+oxUFT8fkMLNiL+aazxCV3Sew9NBoT1XV/uEO6GtnDA7BmoaRT1nSITUjBjxmKfuiSM7jzoUStNTEHA0AvNxp0gSOMPCK7AkWNk3OR/4Lekajj4ZOIJjNICZNj5VMAuyWfbfOe/t2ZUOt+osKhL2hEMggbsPFPXbXsNiVTjHSClW+8V5SuYa5TOH3njD5ZfxI5Nf/xKQYobrQ7DmEQ5UVMm0CiK5K3iZhFMuFL02hpjoTdABn33fTu47V3FLNIHErhNs0PJhdSdngsogmfrszZ6aRicfm/L3Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a check at the beginning of the function.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>
To: Jan Kara <jack@suse.cz>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/filemap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/filemap.c b/mm/filemap.c
index 4099a9a8fbf05..5bf029230d35f 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -860,6 +860,8 @@ noinline int __filemap_add_folio(struct address_space *mapping,
 	VM_BUG_ON_FOLIO(folio_test_swapbacked(folio), folio);
 	VM_BUG_ON_FOLIO(folio_order(folio) < mapping_min_folio_order(mapping),
 			folio);
+	VM_WARN_ON_FOLIO(!folio_test_rmappable(folio) && !folio_test_hugetlb(folio),
+			 folio);
 	mapping_set_update(&xas, mapping);
 
 	VM_BUG_ON_FOLIO(index & (folio_nr_pages(folio) - 1), folio);

-- 
2.53.0


