Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EAC5606A338
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=D5BzzcKX
Received: by kanga.kvack.org (Postfix)
	id C6A646B060B; Fri, 18 Dec 2026 07:17:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C1ACB6B060D; Fri, 18 Dec 2026 07:17:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABBA96B060E; Fri, 18 Dec 2026 07:17:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7C4556B060B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:17:48 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DD7FD406F0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:17:47 +0000 (UTC)
X-FDA: 85557004974.07.267141E
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010034.outbound.protection.outlook.com [40.93.198.34])
	by imf29.hostedemail.com (Postfix) with ESMTP id D956F120005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:17:44 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=D5BzzcKX;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf29.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.198.34 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797596265;
	b=II7T5uwHOa1XUhM9ghf0LNOg8FIQImKqwgeVeC+kfu7Lwgw7lZ0AD+gtIez7vVohfNvF9S
	KeMJ04jbYFon5O4XOKUTZfKKNKjzj9ljM67KWVz+7E6zmLTDdlymL/io1x0g5egGEihSlg
	/BW3uIxpARS7GEb0RfcUK4KJXI48w0E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nfTyyyQZC0KDaSA6jQ63uRCHkLcMP8twOAtsQN9Pv3s=;
	b=BgR7IYi8OyM5PQOcjVuBd+3IXrf5S6guXEtBxuEOv3XpKabLlm0myuNGJZXPD+UixX7Top
	3Wj0DUWoYGc8F81u4SOVFudObLROFKmMRC90mkSPr3lX1Q4w2o8oUryvAZJ6K8nbOHO0Md
	8U62wjPG20BkwKo38S+E1fO0v/N2aTk=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=D5BzzcKX;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf29.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.198.34 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E5SVN0VA/CzEH/hDKH0ilwuztLGF8RbMrcSuEnCQUq3mTqX2reHYqg3w524k5dsHIWHxxEplY5T+Z7IpKHtIyijRvSJpglyp4KdM+MNlydC0OFxfG8jhfLP6fdP+E9WmKvohH/iIke4gh/IP8WXfMj+0as5zb0Jh2AbNQpEXeGRLtQ/RXEONv6HsMpXN7gMgg/uWlhpEslDbFzSY/hCyNoxAW2w4FafyUvrSuSLmGNmanS0ercU5NnEbMfz76ViEwltt8vdYxzb5UjD9yFiOx+NXJj7msKgPM5grmOOajtIjwUvXUZQcN9iiWzo2Spv+lvAzehnKC//LO/+QFLzO9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nfTyyyQZC0KDaSA6jQ63uRCHkLcMP8twOAtsQN9Pv3s=;
 b=NRxDmsfNJN7BCRH/m/JgYqyHrd25TauGy7ijmvb/oPcXaP1pjEaAljOR+ZLzPRjd+u2ZUIbudR7ri2l3elwdPOfJtVS4u97CBywkX8I4llgeiO9qcRiyrmMEx8gBUnnzztbfEKdgjqX4D23j66wmnBTwHd+tsRBN3SbC+Ep8S6JBcl7kXREA5QxX5jGq2szUdvr4sgAuqVECoq6i6ZM4zECohaC3U6xSlC+uwdsflc9xUMM9r/VvQhHYkhQMk8Az55SkBKsUVQ3abbSRGiGBslpwBvkNzFR07krVwtMtZxb2Ov8to/ky3vlEibtJdKyekerDCi+xqSMGgC6uQRXL6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nfTyyyQZC0KDaSA6jQ63uRCHkLcMP8twOAtsQN9Pv3s=;
 b=D5BzzcKXOu5HxdEVoDasRarXRbFI1vaon9cBHFkGcEb2uryPlIKRqLAIpxdkc90uSNhODoRYJJE0WAl5Tq+zhQIHpN3YayJFi1dakTCMMplXWaDXJ1rTpBZp3Jl1V3EuP8qolY7XJfvD+LNN4eLG0sW/iGH9x4Rhef8gLyeyf7s=
Received: from LV2PR12MB023797.namprd12.prod.outlook.com
 (2603:10b6:404:301::9) by PH7PR12MB8826.namprd12.prod.outlook.com
 (2603:10b6:510:26a::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:17:29 +0000
Received: from LV2PR12MB023797.namprd12.prod.outlook.com
 ([fe80::5b55:a3c7:9785:2479]) by LV2PR12MB023797.namprd12.prod.outlook.com
 ([fe80::5b55:a3c7:9785:2479%2]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 12:17:29 +0000
Message-ID: <1dff3c8b-b8f1-4340-a898-397ef0dc200b@amd.com>
Date: Fri, 18 Dec 2026 13:17:17 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0173.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9f::8) To LV2PR12MB023797.namprd12.prod.outlook.com
 (2603:10b6:404:301::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR12MB023797:EE_|PH7PR12MB8826:EE_
X-MS-Office365-Filtering-Correlation-Id: 06730f72-3804-45f0-b368-08df5d00e26a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|6133799003|921020|18002099003|22082099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IxuXvKq8KQFMq3yFh1+T66X6VhpHDJtOypPcV4sudVFfJ+OexAWHKwK1nAiqhobeUir4n2TsbJ8pjDAH9NI1yYVA2CCX2rULmZs23XzYGDD/At0gcmmp0/DKGrZA/eKYouU21sOeZ/BiL9J5VGeqDiYpjjJKIEyqRGNItxDld51ZiTIIkip2s+QftEnc8IBleQMLf2BU06xJTP1rdwjdZ25uOvzjQrZxebtqU9k+4JWrEkEQrcCF10rTyrwrvj4PbqW1cVuuSKm0DpLzVptlZn6d8oMcRJND9kvACbbmfhVSc0hNJCcUWQh1IBfUmtBpPGoigMZtxnvdZJWSYfAB7mskhk+Otog7zqdQc0gOnawURFWi4bWq5A42+x3zcak3/EEkG2yjtIBSBCL7I0IPQEbQ1eKAMO0wQvzvXYdVKb/PoJzEjhmfwuBxvY7uhb9eBvbuYRT1any2VvpteupWL4bOzrvZnIZChGC6w4RaHmRYfsfa8+eQqQPhLCtIXymeMYtEbYWLqUGJk76L2+5/ww7inoHOqdx7JIfi/71mXUKnoaa/O1LRbIAsQZh05zc1NBkPktj0waLbd/k+kv5Nq9EXBuYgYZkIl3hFEvG9ix1jU9OivB0Nx4c0tunV3ZE50RrfmvVu3X/aau2VJ4DxgQSLABLO38opc2Fekh5bZ5ym/HvWA4mb+Tk2rbj5JUmir8r0jZf8DbzEmtKGmuaNNw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB023797.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(6133799003)(921020)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MEt4STZEdjlWdEtZZGVmMXp0VWZ2K25FSjY1Y05YS0NLV25yTEJYMFRERk1u?=
 =?utf-8?B?KzJ2c29IQ3VESVVSMDhSWC9WTmxZc1ZiYi9oVUFKMFFmWFB3TDRIbEp2TklD?=
 =?utf-8?B?ZTRrb0N2aUgzTk9OTjk5ZXNYbGVIaUlNMmgwTHduWW5lL1NONytFeFFJdmVY?=
 =?utf-8?B?NEdkdmlCM3Z2L2hTcEw2Nzh6UWxwT3dUc0piRDF0SmdjWmVNclNRU2NMU09S?=
 =?utf-8?B?dGEvaDVnc3ArUm90NTZtMTN6ajN6M1FiczVVa0JnakFlTmFIOTBYRnM0S0Fy?=
 =?utf-8?B?c1UwdHBWTHUzZmFrSno0cDBJaUNLUTF1blVuUTVhYUpxMkgrZ3A2NGFReTJ4?=
 =?utf-8?B?TEptNlkvU3hZNmZMR3pldENKOXd1NE9COFJmYVNINjJ6cnVXMHp2dDk2bS9h?=
 =?utf-8?B?NEd2Q2lMdHhkMjR0Vnp0NzRNelB2MzkzakRnYkxSUC9Pb25JQkVKRFBIVFAv?=
 =?utf-8?B?UEU5RGxsRU8wK1V1KzdCMXZQMTM5VExhbjlXVVhBNU5XVnZWRURaejBWTWpJ?=
 =?utf-8?B?ZFJZUk1wTGJyK2pvVk9ObUdxQUpSTERWck40a1RBSjd6SEl6WUJFa0o5SG5B?=
 =?utf-8?B?SmVRSE5zS0gwZ1MzSFk5N0kxUzNReFAyVFZSVDRBM1dOckhoMjU4TjJPWFM0?=
 =?utf-8?B?S0pmdkF1aFg4NXlSVDFXNVU5eVZuYjRkb1JWV3hRd2dubkdRZ3lCc3o0WU5E?=
 =?utf-8?B?ZGlnMUJhQ0dhUkJKc1pkeVM3dnFSWjN4QzcvdEw3RjMwc21lLzJmUEJYQ2Nm?=
 =?utf-8?B?RmZRM2NVY052MEhQejVpU2RjN3RmRDlyVWpxY29Fb1Z2dkV3TUlTak1tWENM?=
 =?utf-8?B?NXpkVUNCUDIyNTBUNmlIQ0Zqb1p3bHRqNW96QUpUVDVqTU1NV2QzK1ZuK3d0?=
 =?utf-8?B?Vlh4OWg5ZkZsL1RheGZsSVFnaG1vSHZwWkhjbFpQaS83ZU5lTnF5ZlJ1RWxF?=
 =?utf-8?B?VExZb2xoY3RYVm1Yc1BRa3hXV0RWYnVFVG9KTWcxMW9Bb21WaEJiOGw0Q3Jl?=
 =?utf-8?B?UVRNM2M3REw5RDdQdmNzbW82TXEyOU1vbjZrWjROTjdSdmdoa0ROKzBMdEZK?=
 =?utf-8?B?SU5iUVdZQ1dSbXU0WFFzTGtGS0lXWnJKVkZjUi9tQVRBbXJ2eHpPVm4zcHJq?=
 =?utf-8?B?TTg3YTJ6c1c5aGhhclk5Y2ViN2M4L3E4SUUyQzZoOG5RdkZIa1Z3dldmZkdh?=
 =?utf-8?B?VTFBOHBROVN4YTR0MlBLRXE5T2pIVk9vMUh2cjVZc2NneGpFWFJzQTk0dk1i?=
 =?utf-8?B?VUF5N092VGMraW4zaDVHOVBwbThiNzUxQjlOSjJaRTZrbGJjdkllUk5CTmN0?=
 =?utf-8?B?anpvU1BvUG11Smd4QjFYQ3Q3T3pMK3BCbXpJQzRPTTI5MnIwR0QwVGszNThU?=
 =?utf-8?B?RlIvZi9ZTXpLYWMzQUdlS2RwaFFQNTVSWnN3SCt6R2l1OGtNVW9ucGh0QVlX?=
 =?utf-8?B?aDRpUU8wTHpRVjFiMFBhYS9rN3lzNHhnL1h3R0JYSkZ3dllmQjkvZE1sQlE3?=
 =?utf-8?B?cGNUdVpDalpleGRNd2RUbE8wQ0dXemJCMXhtMS9lWVNIekV2ekxaelh6NTZU?=
 =?utf-8?B?UEEwNUhheVBLUHpoNUJCcnFjRlBQSkVuNnBpWDROVlM0T0VwY1YzK3lrK0tz?=
 =?utf-8?B?L1RKZ0R6N01jNlVhdUNsN0JoeGhiaTRKakxnU01jUXBueTljVlRpKzJjdUF6?=
 =?utf-8?B?Qlg3MGFWNzV5U3NpN3hIOHJIcDNRZXdvbXNpWGVqWENDeWFrNTQ2TUNQS0tn?=
 =?utf-8?B?S3d6RHBjZEFvMG1ZWUFXdDMzZ3dWRGtCSWJHVi9LOVJ4VFpUTG94YkVCdkpE?=
 =?utf-8?B?TW9WRUx1aE9YdFFUZCtiZnRQYyswQjl6aDdNbmJtTHFKUHBIcmlmZ0JuZVUy?=
 =?utf-8?B?OG5FcitYVVoyMEhTS21rcVo5eU5ES2RxVjBsTkpvN0VKcnA0Vm9GdENybHFr?=
 =?utf-8?B?Vld3VEk5NkdzaFFRNGppS243eFZZTGtRMEpjYzRwb2d4dzNnVjBvOWZHaGZM?=
 =?utf-8?B?RW00VnZCbHB4Z25xWm9EM2w5Wi9BdEpSUElFaE80aFpNSlZGMVpVQ0treFFS?=
 =?utf-8?B?WmJJVVhTamlqRU8rVVBOeEs4RWlnR1ZEWVhLaXpLYTZoQ3FYSkZzWXZzQkNF?=
 =?utf-8?B?WEpya2hGTUdXeTArZlIrNWJYSWRlS3gwZlBVVUdEcW5hRHN5NEthYnc2WXY5?=
 =?utf-8?B?ZkRTcUNVMngxRFVkT0k4ZGRXdnBZaHJwbE10Y01Gcnk3L28vUDcvdTJvWmZ2?=
 =?utf-8?B?U3pSY3dNM3dLWXhKbkZyY1cwZzBSdXZsRXg2OUJJclQzb1ZUZjJMcFBHRUhn?=
 =?utf-8?Q?rriGxy/GR1RPOsa+fQ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06730f72-3804-45f0-b368-08df5d00e26a
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB023797.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:17:29.0884
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a65Su/HsPAqyhvaMNQ4z3ZZVV8Zn0j09wgIgXs4xqP+5V0pCmJB6lrJ8uTMheUcIxkv2vsH6oagBtrtJ6I38LA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8826
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D956F120005
X-Rspam-User:
X-Stat-Signature: f7paiuo5yy83knbni9w3bhsmastojcyk
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797596264-965680
X-HE-Meta: U2FsdGVkX180x1Rg3Y50UY9QOfc/Y/FDFQ8/Q2gn5WvhoFM1rX94oW0vsuFDYC5FAgdIEF9lrTG5trnJAQxDKcoG23y7oRY1dUi+em8Y5ZlAeuE0vQPv4gnpwivROZB3xYOCjZ6kuRQ/hNuN6b/MC0m8csGdO+9DghddNtlcO95yR2uZP2FULuA1dwvTfkERD8vM2FgxUZqu36HYB0K+hA8zbwp0zAZefu39cY3CrlFR5ez6xZAT0q943o0ZGHBK9ioixEZlk6sKamzLJqk7IslJnHJnWsDh46sjYbxVa6yhKz5fl1TCV/ROVzUXMl1rn7nyXkYwTfKELT409vzdhlDza7Lt3DI581i/oE913ckzVPRh/qM2eSvvXF18mQwgPgN5iClLus4ynsTPvQmMf4BHV3ST0LqhtGsKtKi4aJLS9o66aWmnkkJjrOzw2dCPj18Cp94QrKj73lQebsEyFE5j8Rtfis89OkN0bspyuh4DflXCu4gSbFV37fpiD5CSbWUOfadkReD2j6VJ7EtYmJ9/BL60VvLApXjeWo3VNTorPklUP0bF1ht26iOm7Ir1ZvGPMrqosISE+CDBFf8S0GIjYBjwCmjwXtqb6R990VUlMUcfpjzsI837EJ2iXlVhfALnstkNkCSydJMBggRY9QYDekUHVoY3dubZzwOMslvqJiQTTibqSjGqkEv8aNxTQnBZQhBCAv5LLy2GQvXBusT0Wump4TYSGJwJfx9iz+kkL2aIYt0nYz7N98XxJZCxCpt95D9pDw91JVc+uo1E9ZBRhx99FjWhSdOWaQH+6/DMkMsQBs6YsIrrtbVElvy1An6n8xVauk/dykONhoZTZDX6Z/1EgA79lI+w7gjp3UsfaDc6dKol6GWdHi89V9FpK6wXK5ng+abNOUTA5YaN19iqtDUm2GeP5O1Uql59FYr7zaI7GzuvB1OL+kvLz29TIxJ8HJwyCaJZGLOSQwj
 A6LTyxG8
 werzJsBDng5EkVTTBlHFMby9KCctyuIsHTuOypcTqn0C9v0kLXEQbs6ooMmkiluObJVOkyPzhA0PKNb0Tcu8vtZUAU3xMV0JuY0+TmAi+gaxGmxHnCLIlrfF2dhYDQpBWtKdWOXMj+EYwpbutwuXJfS/72lXWdkgrtmtFQ3qFj63erI8555p+PF1CWdRgCbkpo8Awb9cZysbUVvzp9dMjdlYHeCO+5ArgLPnvNmh1CJ1ry8DG66YRbsV1qJ98OS5g59Zqx60hftY0wY74ImVmGCk+q8t1y6kGZvpNuTFytSpDiZ6YaA14CJgmddCEBqKcQ17+CMvpQguRBMqzNjAdklAnM/0bOwDpOKLzHRrZcSq/KAaPeYQnyDs/EZ6jMEtQOJ836od7y/hXwzQGB9IEedaRmiwGlY+bbVwq1ZF8uzGd3D3DpTY/dE7TLZIIPSGowjSUGrLMR6UVHmfbzSOnCn1obUtP5XvV56XzERBeuaMWBDpB8jJWxvEZg1Ncv31ylrTzdb+FgyRGzDylpKaFo5ZfK8+etUzz0qkROw1k8HZYGg4WL7cnp33p45GlaQr2M0pJgQzkPshudhljSY0JSzc2zUIruaCq5FjgTBERGBexHELNefqDpeJT6KBqz3f+RsPWx0rzfDAswjtnED6xkzuC4rWhM6S2VMcYfD+0Ew5gBkrPDf6kw63EiXB2L7VIxk1+crqgoMDkTgErvXMLogpk1Wa+TgkQjL/G1bEUO9TZqr6BWFTZ0dxOAPjmwWoyl6EbztOuBxZgSvv+nmNo//H11A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> GUP-fast must not grab secretmem folios, as they do not have a direct map.
> Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
> NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
> folio without a mapping as not being secretmem, assuming that secretmem
> folios always have a mapping.
>
> However, truncation clears folio->mapping while GUP-fast might already
> hold a folio reference, and secretmem only restores the direct map
> afterwards, in ->free_folio(). Consequently, GUP-fast can return a
> secretmem page that is not in the direct map, and the kernel can oops
> when accessing it. This only triggers if IPIs during TLB flush do not sync
> with GUP-fast.
>
> Let's fix it by detecting concurrent unmapping+truncation by looking at
> the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
> and fall back to the slow path.
>
> This has low urgency, as the race window is tiny. Still CC stable, as
> unprivileged users can trigger it and it is easy to backport.
>
> Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Pankaj Gupta <pankaj.gupta@amd.com>

> ---
>   mm/gup.c | 15 +++++++++------
>   1 file changed, 9 insertions(+), 6 deletions(-)
>
> diff --git a/mm/gup.c b/mm/gup.c
> index 86a9447d3ca91..b3a914ff041f0 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2922,13 +2922,16 @@ static bool gup_fast_folio_allowed(struct folio *folio, unsigned int flags)
>   	 * determine whether the folio is file-backed, so a long-term writable
>   	 * pin must fall back to the slow path.
>   	 *
> -	 * Otherwise, a NULL mapping proves this is not a secretmem folio
> -	 * (secretmem folios always have a valid mapping to the secretmem
> -	 * inode's address_space), so in that case, we can continue with the
> -	 * fast path.
> +	 * Otherwise, a folio that is still mapped cannot be a secretmem folio,
> +	 * as truncation unmaps folios before clearing their mapping.
>   	 */
> -	if (!mapping)
> -		return !reject_file_backed;
> +	if (!mapping) {
> +		if (reject_file_backed)
> +			return false;
> +		/* Pairs with the fully-ordered atomic in __folio_remove_rmap(). */
> +		smp_rmb();
> +		return folio_mapped(folio);
> +	}
>   
>   	/* Anonymous folios pose no problem. */
>   	mapping_flags = (unsigned long)mapping & FOLIO_MAPPING_FLAGS;
>

