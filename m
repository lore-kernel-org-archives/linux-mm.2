Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33CE860A3807
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iwpzPBT9
Received: by kanga.kvack.org (Postfix)
	id 0D2276B05E2; Wed, 16 Dec 2026 15:03:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A9ED6B05E4; Wed, 16 Dec 2026 15:03:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDC796B05E6; Wed, 16 Dec 2026 15:03:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C6D8C6B05E2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:28 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5B4D1A0ADC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:28 +0000 (UTC)
X-FDA: 85550920896.02.292AA3B
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012040.outbound.protection.outlook.com [40.107.200.40])
	by imf12.hostedemail.com (Postfix) with ESMTP id 6DF184001E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:25 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=iwpzPBT9;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.40 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451405;
	b=ZR00IbIgpj7Heam0xoyI66Zdz7r8s8uepQQKO+uiVyFDQLwCwrPUWpIfg9mtU1NmYOaAKG
	zTjUA4E1rSTFHcBtuumA8xhuXaWrnmLGycFmDNhomiJvNtV5N6G0ZnUZdh2Eke3iaJWim5
	/mpo62pQgRPGhT/T4NmNfgzeIRXb+AU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451405;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yO7lSt8oTwTl20eqQ6iCidbS+ygL2KJEr0H45UcwYUQ=;
	b=FTwypZAa+96yi6ZaE/rcMZwiGI9vRNBfWtxeDxdT4+bS1Ts+u67fmvuAIgQ6LJHE2GhLI8
	ubV5HRrtRZNB8Dq4zcZRo9gs1OVptkzfEKOVzoUS7Prwc2/SYg7WiLTWVdz3+QpMSn07vN
	aGZgkq0jFUWdFBqzMQBCUsRBWJzX1Ug=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=iwpzPBT9;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.40 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UQzq1YyvLP6zKLpCbfC9VkA6TUiNSkpxUQ5nVXCAzRyNmerHQy+RT423W6UNuv4KQAGRbAqZUpTBmusDGvNgJaqLsLA50R3M/X4UUDdnB5q0h8cByWCYZRTZ8D8CyfHWntt7L2Z0feF9GjyR8RrVYtilI9eIHv2WaRGqDNYnwDzgLEiGNEgTATgRAiwj8OxvDKfLFwMihWrYvcdeuH+CFz8ezluigFNm67+VDb7jwtH0lQMc0BHs3mLjU+o31Ovd+25CbbnlRUTeQ+CxHVwfgO8+Es7ZXZs9Ia5I6n4kPk3aaIPkHn4EtEp2k/IRhmMQKnncHiEc0xLiaQuUeqm3FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yO7lSt8oTwTl20eqQ6iCidbS+ygL2KJEr0H45UcwYUQ=;
 b=jhj1iu61W7Gunsd5pSQo9we15T4OjXpToXXG4CEAMVVfFUYSI6ltwmT0kq06XC+NsjXkBIbbSksXj5wke6ofBqGS+2Ei2/P7H4gZXwWeOK3xexVpQ1uq59WNLovc8oyD6IQXf9oWpk3Esz4pEu3TqtfPFK69cQvsC3I17Xvo9tsrF4T/e/F5ERTkqZLyeTHVzdcyE2/foPUBAG2R8pvmwOVhJvENxH8iuNR20tv6zJhdW+GNS3PiGkbSEgV+o8EgKsYvU3Ia8UjauON9/Mq+FsP18yuQuE2smI9U7xyr6Sii9ghtXIjROFTJVfAfWvN6rlq5YvLQGMDwPoDRPoIT2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yO7lSt8oTwTl20eqQ6iCidbS+ygL2KJEr0H45UcwYUQ=;
 b=iwpzPBT95RIJWfpNHP3ufYDLnKRZub3PWikzBH+J7gsjSCuDBJU2WsrulVNo0BqLJoM9H3xdvVQI3O/sW/f/TAocZbO6rKAUewB1TDWGfzSMb7/wrdjL5LwTCTuOiIUSVs98YpSKxy1ZAa3ihcweDVb+TREcYcWKiJdhXKnIpbw/YmVkxEsZ6U0ONJiM6ck/1zQt8DQ9mJEGpmYSF/kRz4LUP3oTyAdR0gC99NG2GPdLd+2efj9DG/06vHTrjrLK9liJpfbV6hiOPNZnLvkMaUNFwtTimcg9dntk+NPIKDddM0jkCjitWGXA1adhYIUzlFg0YqRT/HvUzVBBkGO28w==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:07 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:07 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:52 -0500
Subject: [PATCH for 7.6 01/26] mm: mark folios rmappable before unfreezing
 them
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-1-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQBPR0101CA0349.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6b::14) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ed456c3-9047-4b66-2591-08df5baf9963
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|10067099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261102130727099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	SZRHUMoRYZ8L3WjHEoBGBeHRjqsB1CjPGnvOhY6tV+SoFMCW430bFGqXB+TwYJJeyVO/xfPMdaXtXH8q1a3w6yQb1vyZiv9PCRVBj7yC3DgrMRtgu4sKYU/Gd5UCM85J9m8TVFxkvT/1l8K0DKlsQJCp9HBbU516TP8uaCgSbnJUc7zusxvtmeFyXrBJB7c0qhnaA9/uSpX76tsHTVyXWWN03xARExaIyHcDvrfiGidvVJDWXkotpCBI64ImZAcq+cc0Ier1FSVJVFuYr1pyqImmkUQbyxaQfzIg+LooSO1ekqBgO6us/gUiFVtkQ46rwSFmHut+ycGHOf+yIJD1+donZHg2jK4oDSs9k4EmnhkZLqo2MFiEDB1LJMao61T9FR5g05eyULHMNFB5WMbzrefXSyN2iYmK52a3rEA039HHym9bQpd5hv5HjieZphcTpcrDNyV3FgNbwemJrsKOuKh6RGYUP9rE8wetTXis6BdhnUSZ7pkVgtc6baFf5VZaj0u4oFKIs6NJppKESP54UeSfG7QkUjkVIQYuvWroKx0Gtoq4qY20aj8MNLwdtbi/gcqXyDjnihG7j0KUFbHSXFo4/6FCu1O76cQmyqDPlrH92SQJvvgZ7tv4CYaIdfZXaCYGKbInSBwM5JRRo2Q6mrqfq6oHaXcLJcAPice9vaw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102130727099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cllDd0RMQUtyUWpxVjZ6aGU4NjVMMm5nWDFMWXV3cjI5UHhCcElPeGptalBa?=
 =?utf-8?B?eWtvL3cxVzZPcDVQMHdRTXlkOUVYaERpRzhpYWtTcDB4NDZTaFIvTU82Y3hy?=
 =?utf-8?B?STJ6djRxMXhaVGtVdFNFQlJrUjdVSmYzYmQ0Q2E4MFIwNVVzVnM5L25hK3c2?=
 =?utf-8?B?TlNTN3lpekxoTHlTd1lLWmRkeFRlRU5nc2VzbDBMbkRnS3JZR2kxREVCcWx1?=
 =?utf-8?B?RC9rS2lkMWJ4YVJHT2thZ2gwaFVqT25SYTBFTHlhTmhMNzR3WlBZOHgvanpn?=
 =?utf-8?B?U0R2NVlBVithNFJRSDUvMlM4ZnBHdG9uNHZBRjNQUW43WXNJU1ZyYzBpd05x?=
 =?utf-8?B?Y0xwZ0JBdnpCVjlVQnFkOWJ6UzFPNC81VjRpL3IzRjVhd3UrTERubEpyVlNX?=
 =?utf-8?B?aU1ndks3L3NmK3pxdkFaR21OMUNMUDBUQVdDMGhMNjdYdWZPQ0U3aGM5bFp3?=
 =?utf-8?B?dFVWMUJ1ckJjN2dYMENGWjV0RVZIYVdFdHE2OUNXQ01yYm9IVE1uelNxWU9C?=
 =?utf-8?B?dlhubXFPYXpINFp2cUQyWXNRSysveTU0bURDSFRiWmtYdEx0Z2hSTDI1dVRD?=
 =?utf-8?B?RlkvanZnTmhkZHpYTlB3QWZaaldZQjVHdzEzU3J2QmtqM2NjRUtpZ0UxOUM1?=
 =?utf-8?B?L0FUL1BoTmNReCtYbXV0YmR4S3dkenNNOCtVdlh2b3UxNVhDY1JPWm5PUmVj?=
 =?utf-8?B?MFpaMUN5eWNwQ2laa3NTU2NaMjZyWG9TeUtrSEppQVhQRkJqV3dnbEZzSWtQ?=
 =?utf-8?B?OVc1YmlTeEo4UTloSjIzYmtFazhsemZLTC92azhIUVJHcFpxb21iWndzZ2pF?=
 =?utf-8?B?Z2RXL3VFRGF4aHRQNzFSWFl3QlJRYUZ5bHkzOVp5OXdmVW5iRkcxQys0RE1H?=
 =?utf-8?B?VS9kRHdYYWVIQTk5Y0wxK2lPY1dMUlpjSkNFN0RITXY2WU4wWE1abkJMT3cz?=
 =?utf-8?B?Mk5XRXlsWTlwaVg1MDZNRVNTNGlqZEhLSFVQVmlTOXI3WXp5OERxbVgzaDNz?=
 =?utf-8?B?eUJYR1F3ZG9ISmhwZS9OcDlmK0VIdHN1Tzl1VXpQdWxGWjl6SFJyeHNFUjVh?=
 =?utf-8?B?b21yMW5JSHdxeU5wSzh3SThqVDhuZXU1SW9SRytudkl4SVdJVkltejFpKzVG?=
 =?utf-8?B?ZlA2UThGR3I3M2gzMmVvSnQ1SHJsL1NLQ0wxMVhvOHpsaFlPeUFPSWZGTlVR?=
 =?utf-8?B?RXlicWk3Z2FnSjVlTXFGcVZkYTRtWDJnMnFWT0E2elNKSDVXWTB0RFZFQ1Ey?=
 =?utf-8?B?elcySUh5b0Zad1JBNVV0WjdSUFEvaXBkQXkwejVzc2RIZlg3Nit1Y3p6MGRW?=
 =?utf-8?B?bWtpQSszS1dLQnN2ODlhbFIyQkpiWkJuMG5zUXh2UzV1Rnh1TncwY0lrMU45?=
 =?utf-8?B?MzhZZUk1ZysrYzZ4TmF4UURVVEdGc1BWY3NEOGxnekh6ZjRoajFjdmVOckgx?=
 =?utf-8?B?cjBzbUR2YUVvNGU2V1k3U092cGhmNXpHWTExa1RWakxvWDhCQmJNTkdoWDN3?=
 =?utf-8?B?V2RTV2tJSlkwc3pSLy9EVkFLMTlsb3RkdHg1cWV4WWJaUG1sL3lCUTU5UWpE?=
 =?utf-8?B?Z3d6bUNEVTBWdkNxRlhrbElyZysxK00yR0dKeHdHalUyNUNOclZ0K1hyZVFB?=
 =?utf-8?B?ZmdKYWZ3cFBsMUlEOUUveWdTSWlSWEZyYTdlejNPQlBtWi9kZE5ReUx0TjBm?=
 =?utf-8?B?TlZWR3o2TXAwbGY3L1ZySE5vUStibEZuUVlVSkxxRGlMcHo4SGtMNTNuUU0y?=
 =?utf-8?B?WDhSLyswUzFNWWlmNnZIR3VsdHlYM0Y2T29lZ1VCQm5jeGF4aE5UWkF5cUJE?=
 =?utf-8?B?eXl1M0YyZVdpKzF5akdqd3JnekJHTjFLMFduUjVhNHRwWnpZNmFOdlV1UUZv?=
 =?utf-8?B?QVZVV0FYTWdGSndhMTRjMWVQa3VnYkd2NzdFRGxIYVFreE5iRXhpTDNCNWRw?=
 =?utf-8?B?dkZjb2hPcUVaTnhwM2I2U29WeWpBSkhjZVhaRDAwQlRtRVFna0ZhSHVIbzNK?=
 =?utf-8?B?N2Z4aDJvd0JNL2w2NitXTUNqSTh4RDNnTzY1RFM1MGRuS0xDRGlvZ29zMzNi?=
 =?utf-8?B?MEVSYkhIZWM4em5JYzVtTjdqM0JQaHFDdGdOZlpUa0NqZXhac2JXMmZIdFkx?=
 =?utf-8?B?a3NtY2xWeVR3SmZXc0E4ZHlhYU9TS21nMXNLTStjdXBJampsV0gvTytiWkNY?=
 =?utf-8?B?UnB4ZHluMTVJT2NTQXJ6bW8rdHVNUlk0NUlkam5acEs2V0krSVFCYXkrb0ZS?=
 =?utf-8?B?ZmVPUjhmSFN2K3RKcno0RGhaN013ZTI4OXVGbkY1UWlZN2xLUFRTZGN0V3Zt?=
 =?utf-8?Q?MjB/MKAe0dMtBQ8+Ep?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ed456c3-9047-4b66-2591-08df5baf9963
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:06.2339
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fJJQrrFQUHmMAS9+m2U2pDfIjFdRVrNhZqgeksOjvLXO/2YiNRVMlksLjK6lLS9f
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jgccisbkb9tmr5wrsoodnxpbnpctf4qo
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6DF184001E
X-HE-Tag: 1797451405-874720
X-HE-Meta: U2FsdGVkX18dINDL/bl+YChwxypQvU0N6urD2Jvv4iTPiEu3gu7G6lnOzxWMl1sGLZNZB3L3maJVEZ8OdLF34yruI2rwQTeNNyR/oGBMHD4fg35oCuRZL2gLQv1UmgSgYpmHvrzMdbPeZZyS/IN0UKyZRQ0an3zT56Nis6rmKInGIgesNbyOBx+qnRUnkTgutQZy1mK2UuimcfaPTmFnnKDQZ9DD+pOppgfLlKNLpMNO28m6IVbB/Nbl/c4fbI5A29w4QGtJMMsmXpSHwhbbSq6bFqwCL6OCS8OSY8g6XpE8gm7ypan9WAEHPy32PvpFahhmJWOesrrPrg1zRm6BGHTtUDF6WZmE/WQAZTqP7Rw235+RN9gBP2kFYbS+vj5GZySrzMJI4M3/XxnjO5Z1aK50hozHhrt5Eq6l/fJZLtQ59r/D7sPQQQqDQhEg/sfBD/Teqtcxxbj7OEMrgEN0XsjU9K85n75di4kN1SHWmUpRt0gVCmRz80LmlqESewQ+xv/PF04D/aK8n2uQEq7XpkoVnYoDDfE0oXz9noB1nvA1LUhXayJR+1Mj6i6EjP9oAC16cIe2Tu4zRBRWjjDwMWqGvs84myCWHd+RqLFxV/m8XXUWVZs2cr6hto8wnd0lfczUxEkWVId72fTrSCt3rxjVfrvwu2jQ05fstyhOos/YgH/bzCOyXTtIJg5jcZN2O2+jUPSSsQJ7bs7aesqt1yEupu4X54DQJg1ol6TlyR0cjWL1d8lPvpF0wtXRCK4ls03ks/uYV8vFdNr8wgpEO85RUX/soH18rbsFkxc4N6j1Y3eAl0nMZYE4rX2OMvTmuUTkHGghBshDk0kqDf4iXud1XdTv4EGQqoGi/ymiJ/BYMYT7l8yQzVmPM046Ez4HokXaqi+4oWTdkFJkkultJMyz80VwVRonqBs6M2D0i146r5jPr52PsY54v1hytYs8Xsl67bKE3RzUJea9Fs6
 XsfNBmTA
 Zm0ZiA5dLdUiFykhZCcoWRYo5czW7Uomj1PyjSoEkAsMoD/hNL1UmUC3+1AWa76We3Fn/znLd7O9tFxDMDT7BPsAIEteUvmkgtBsdFx6HSUbIINB8/YxIPncL2Jp0sB8tZOmBAVTf3cowuQnu3iKZvjSVwfFkcKidomWi8zgpqPXOBRTTLeMRgdikOOtZVLJkafqntx78phKGf4i7vjLXTiCrfyQnl2Z7HikaCfZdRESvEPC9iE2RQlGPUVzST14KXAHjZXV13R4FDwHTACOiwcdMsaEiyiC+DPOhHOpBBoz/oxe13Ae/XUjpLyvXYl/O+wGFwkcKZ3FGKc1nbfwaKLPFLmvWIKA0PDmn1AiyhmbSilH6pT5Z14hUg0D9z/g8pmglZV5Xv35Vh87+H7FLCnLozNGrhEYItmHSjUFSWVk3TLLdXhlBOGxTjOmzJ9eBGBqcHKa9hA/UbgiSDi7myvYQMcdeH3y25ZBn1iMcYbcAPfjnbs+AMrbxtbJy96HxFXd5h/z94pztFJcM6LKSCspOaJzYAisiBptYd+NUK2D07OQPNb5Jkn75Hg7jMOak4YEtio2T69EdZskRSPQeuty9EkjuFXvlaJk8bqZHBcw9DR/9eCrflPCcsb+8UvZrMz4WBY1xh4TREUE1mpDkq7QdvBmkRJWclDIz5w9OrFgU/pRuLe7j+utgllElocrl4vpUpHT4NP0BDLeE1PIobiD8KcKXD5GSb8XDHHjKAIvZEFckkiZMtgIJWJWdWXBevGRUdKiX05za20NFyeBihYLOZ3AE0GPyUxPYyTBa4esckJxV//GTyvPY1VbVIieuAE5tisOmaMoN58C1aFnqe/nxb3e3ZPxwNqXp37gCAaf6BKKfFPcPUkSsIGTnKoiZbDoquQ9+6Oq1sa5s+8Tx3+pFnfjyTJ3tsLdzGek9wwZK0ZVu03VRPgBlolRmZ7iAOXGMWJml9XdBuolw40+RJDZ//HD/
 xylwOCqy
 VMNSdF+4waqqvfTc8JivIdb1UwPsbyvoekYJ1/d2bYRxx0Gzvndg4BF/BnN9MW1NObn2/CqfBkQ82A5OCNQt7B3UlrHGxpI++OASAPOK7L/qfO/Z5xv1Bf9y7QdvZ+uiah2eSnPfCAg4zbT5jhPFBMdBYQDdBdIuCmHjo7lBvjPgrs8J45xvlIDXXo06D/0t7I6XMEYDGbNdnYGbf9o5rx04lB7RDGoWxE9Ozehg3dvitq1ElqQX7uiIljNt1n6daHQilQfYYZ0BRiY/5lvAP8pZbgW3FSkWo1+1A3Hqav9ZqWU+I2R0N1jlu/th8f5WGfytWqHf5VI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At folio allocation paths, a page with refcount 1 is allocated and then
converted to a folio by calling page_rmappable_folio(). As a result,
speculative references can succeed on the page with refcount 1, e.g.,
GUP-fast through a stale PTE or a PFN walker using folio_try_get(). They
can then observe the folio before page_rmappable_folio() has set it up.

Reorder the code so that page_rmappable_folio() is called on frozen pages
and then the folios are unfrozen.

This prepares for setting PG_folio in page_rmappable_folio(): the flag will
then be set when the page is frozen, and published together with the
refcount.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Vlastimil Babka <vbabka@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>
To: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
To: Gregory Price <gourry@gourry.net>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Rakie Kim <rakie.kim@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/compaction.c |  3 +--
 mm/internal.h   | 15 +++++++++++++++
 mm/mempolicy.c  |  9 ++++-----
 mm/page_alloc.c |  5 +++--
 4 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index b4031348a7e61..a1dad032fdb36 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1890,10 +1890,9 @@ static struct folio *compaction_alloc_noprof(struct folio *src, unsigned long da
 	post_alloc_hook(&dst->page, order, __GFP_MOVABLE, ALLOC_DEFAULT);
 	if (order)
 		prep_compound_page(&dst->page, order);
-	set_page_refcounted(&dst->page);
 	cc->nr_freepages -= 1 << order;
 	cc->nr_migratepages -= 1 << order;
-	return page_rmappable_folio(&dst->page);
+	return page_rmappable_folio_unfreeze(&dst->page);
 }
 
 static struct folio *compaction_alloc(struct folio *src, unsigned long data)
diff --git a/mm/internal.h b/mm/internal.h
index 3b7fe16091fb6..23c6b6d19b6af 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -827,6 +827,21 @@ static inline struct folio *page_rmappable_folio(struct page *page)
 	return folio;
 }
 
+/*
+ * Turn a freshly allocated, fully prepared page that is still frozen
+ * (refcount 0) into a rmappable folio with a refcount of 1. The folio is
+ * set up before it is unfrozen: speculative references (e.g., GUP-fast)
+ * can succeed as soon as the refcount is 1.
+ */
+static inline struct folio *page_rmappable_folio_unfreeze(struct page *page)
+{
+	struct folio *folio = page_rmappable_folio(page);
+
+	if (folio)
+		folio_ref_unfreeze(folio, 1);
+	return folio;
+}
+
 static inline void prep_compound_head(struct page *page, unsigned int order)
 {
 	struct folio *folio = (struct folio *)page;
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 4e08ab04909c3..dba9cd5958e25 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -2595,11 +2595,8 @@ struct folio *folio_alloc_mpol_noprof(gfp_t gfp, unsigned int order,
 {
 	struct page *page = alloc_pages_mpol(gfp | __GFP_COMP, order, pol,
 			ilx, nid);
-	if (!page)
-		return NULL;
 
-	set_page_refcounted(page);
-	return page_rmappable_folio(page);
+	return page_rmappable_folio_unfreeze(page);
 }
 
 /**
@@ -2675,7 +2672,9 @@ EXPORT_SYMBOL(alloc_pages_noprof);
 
 struct folio *folio_alloc_noprof(gfp_t gfp, unsigned int order)
 {
-	return page_rmappable_folio(alloc_pages_noprof(gfp | __GFP_COMP, order));
+	struct page *page = alloc_frozen_pages_noprof(gfp | __GFP_COMP, order);
+
+	return page_rmappable_folio_unfreeze(page);
 }
 EXPORT_SYMBOL(folio_alloc_noprof);
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index eb64be8f8848e..a4695cd493afc 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5635,9 +5635,10 @@ EXPORT_SYMBOL(alloc_pages_node_noprof);
 struct folio *__folio_alloc_noprof(gfp_t gfp, unsigned int order, int preferred_nid,
 		nodemask_t *nodemask)
 {
-	struct page *page = __alloc_pages_noprof(gfp | __GFP_COMP, order,
+	struct page *page = __alloc_frozen_pages_noprof(gfp | __GFP_COMP, order,
 					preferred_nid, nodemask, ALLOC_DEFAULT);
-	return page_rmappable_folio(page);
+
+	return page_rmappable_folio_unfreeze(page);
 }
 EXPORT_SYMBOL(__folio_alloc_noprof);
 

-- 
2.53.0


