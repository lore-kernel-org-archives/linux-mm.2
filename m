Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44295606A682
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pWLafr3U
Received: by kanga.kvack.org (Postfix)
	id DF5BA6B05B0; Tue, 29 Dec 2026 13:19:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA6296B05B3; Tue, 29 Dec 2026 13:19:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6DCD6B05B8; Tue, 29 Dec 2026 13:19:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1551C6B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:19:45 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 33DA0140A01
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:19:44 +0000 (UTC)
X-FDA: 85597833888.29.BE0C348
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013028.outbound.protection.outlook.com [40.107.201.28])
	by imf22.hostedemail.com (Postfix) with ESMTP id 28006C000F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:19:41 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=pWLafr3U;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf22.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.28 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798568381;
	b=tiwLVeT0qXe1Z9unny4bPb7ECiSfAwVQNi8KDjPTJkEPrkcqTayWGJgrTtkPMdg+mVswKR
	8ODZoTaUplR0NoBaN1qhIh5lrJD0LGSvCvawAzXBS3tjPT29UIze0aBWWTsGbuwZHGr/EF
	/PEF1lCUowoxzcOXk2kDZFziAJj2VMM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798568381;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AhAeoMKBPKquGD+QTA21Bd4GExOwIdTuw0C3wDJQDDc=;
	b=76ehYo0nz8IqfxGHQVuur5oEnKZ6ulY1ZgvdrOPRAX7qRIfcJWFAlcOgOv5hq49tTW/B/z
	YzibcOPq6jgQ2iLwP7f/ADE+vG7+a78PE16NlKvcJEM+pr9IklFk+/TGd8JbmyrPV+QtYR
	wpMM4CO3FwBoEFE4qoSttLqsCrjIif0=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=pWLafr3U;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf22.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.28 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ud2Onp9g58zJwlW28c48Fn9A0EOMtLdJrHxVkoVn2onNM7ZsARbpq3MjaV+QjmN8QCam+hll/j+MGQaZa8Ync/Qc4u4I9o6znOyeCrnMU8KrMHD4tex3QvxsqHBiw4046dFhGVKZAbth9f52gvUCI0pJ2BVHmyghbFahaH/9kctRFqJcrl3hNfsrfRKqUUrtszF21JZrkVQLYkx0iso3PZl/9Vw/3dDwp4yuDbKUHLpvcRA/ExwXAGSzokpc0eDxTUwx28S5cqLJCA1O4ZpjUzWuFdOmxDlYYRrVCnu9FF3v8jMkjncLhv4E11DKjkCZyzhoX7l3PhYkCKg3VRxkfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AhAeoMKBPKquGD+QTA21Bd4GExOwIdTuw0C3wDJQDDc=;
 b=FJvrEtSkhnsEVyRociW2Zp7PS5N91Y5qJEIg/MAMuyP3LtmFqJDS0pJ39pnMrtf0LIzILRpMKhaujiIskuepLMYF2hPMvqt7OltXCM+ZTX9c5B8FXiWgPQpN1GcK+l9T9aMtcLmO+DueiDGFQZOIQ3DUJjrXiTaUNohFzhxPmruGIZOwLtN5K+wcscigbwiaOlHNTYyNTWf5vlkW9TWKYwWzLNnZ52t5tzUCAhsQo5aGC8S0Mj2eelj8xRqyUi3GbPmS8DzkAiQfl2b/6n17biiMA6wdSmMcEc/+YIQTNIwB5/AS0rAF/nCglE6ezR/NvmDSo/7yuv3z8vDWc+8KQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AhAeoMKBPKquGD+QTA21Bd4GExOwIdTuw0C3wDJQDDc=;
 b=pWLafr3Uq90moTI4zgVuWk8+E4d9oDezNvzneOYpnSnAM3u6izmjXM2N09nB3T857Qen0QAQAVsVZUHI2nuwYN+PADnQwshBvr56Rm4TziRNeRH+W/gp6p+NzS4/pusvTY5Olv4ZwTxDSHkEdMCNo21tNeIw5dF0oGFxgt40jbmxs0Lp+03x599spgfnzbGLt6gdrwCHc2obkyiBXbQzHZSEN5M3Wtpz4YUo5zsJWt9ewCMiJ+g6Bf8hQELQ43GWxb/oFck7y92lGp1tSbEnp3wkgUSZebaPV/BlP3kJWK0BKMf98hLqV3QfUO1U8eNk+dFeWQyJsabREPNhPmPqkw==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 CY1PR12MB9674.namprd12.prod.outlook.com (2603:10b6:930:106::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8; Tue, 29 Dec 2026 18:19:33 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 18:19:33 +0000
From: Zi Yan <ziy@nvidia.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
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
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios
 except hugetlb
Date: Tue, 29 Dec 2026 13:19:28 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <EE247620-6B5E-4419-A219-1EEB0A80AD0A@nvidia.com>
In-Reply-To: <20261229180107.906818-1-usama.arif@linux.dev>
References: <20261229180107.906818-1-usama.arif@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR20CA0061.namprd20.prod.outlook.com
 (2603:10b6:208:235::30) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|CY1PR12MB9674:EE_
X-MS-Office365-Filtering-Correlation-Id: 97dd007a-4ed4-406a-da79-08df65d8494f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|10067099003|261022105027099003|261009223027099003|261102123227099003|261021121427099003|261022113327099003|261021135927099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	nGNhqgnWGbF8NLtokQKnVBNHmprwxyT5H/8derDNotm3IFofBQ1uYlIO/Uh/bQxEUa5udcTqUJ2qJKbNfA+G6yKTf+RVdkQlAsM909MAO/fvShZp/iO4t+XSvuQMEoj5OmcJ1fbdC0njKu3Y7rev90YmPk6628tSqF/lNk6LMZn35SvGyvPYzp1l2uyNqyqPBf1r6QyTcW0ohIG4t0ih2vRPIZdYrR6mG1dwIa0Z+H9KXHoXhKqm2Yj3JSkqStPOW4j84veYLf5PJ8Rxw3GxFH/k1ZOKZExpf0eMGHQ1P2Dl65K7jGVpKiraWHh/r83H5yQba45OXMdYR+/a9nZfY+czhul4AuM5R2rqr2CAB+t2FO2ZjgATsmKftV1sNayCxOC9yFtuCemzwP8oUgJE/028EIPl4RbU6q0x7FuWQNuH06V0PpcbmGSQW1rnUdz54hrE44bfJbOIAhfCtlvXZ4K6gchowPNajrYZjKocZJ04mcSCrURy+PgjuNt+hUnPrrDCMila0puxpV5nTIo5ilAdP14xwsbuwhe+JmGoH+YkyvRJAS0JeMJ8wKzBKv/2tpRRNWR7atgqyx1WGq/fNIpbeavmvBApMSP8jJkTsZLxTTtjxEfelEZEfVg/6hdKNh3I0f7Vsh9VESHrD/ZcVIFBGbHE2EAsuXyxQZ4jmKY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022113327099003)(261021135927099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bzFPc2ttdk9OY2pnN1dJaC9MUlRJZnB2K3l3WHI3UU9JNEJsNWlCdGZaeXBp?=
 =?utf-8?B?UHVJYUwyUTlMbTBzbzMwSmhTeU1mTUFzYmpZZlVscUZkUjVpK0lTdjh0NjNu?=
 =?utf-8?B?YkE3V2F3aEdVMkhYL2ZSZjZUandoSUdkME1CZ1pocERMT2U0NGZOL0ZLYmxv?=
 =?utf-8?B?ci8zS2xKS3U4bzBSVWJ3d2N1WjI4bHJ5cjIxUWdGRFpsQy9zNXNCaWJBL01o?=
 =?utf-8?B?aWFUVWlPVHhnalRBUWRhSnRkdytrV015aWV4Y2Q1RHZqNjZKR1J5UmRCdzFs?=
 =?utf-8?B?ZG5lblgwbXIwclFCT0J3cmRCOFhHamJqNlF5L1g1V3FHeVp4WFk1c0VvN2kz?=
 =?utf-8?B?cmMzZzkveHgycTdBakp3elJtb3NIYmJBWVFlQ2Q4ZUdiUEtGdjM1Y2FWWkxh?=
 =?utf-8?B?R3QzK1QyU3ZCV3N5a2NJWFhOMW1Bd1N3ZHBaUHRIS0JuRWZhejcwRGNRdWND?=
 =?utf-8?B?Q2oyQ1BLVFZYbmI0M2hBY2NBOXo3Z1lBMDJaLzl4NUFxaE5zRWoycjJZQXAw?=
 =?utf-8?B?Sy9PenZmVzhxQldEbmlPWUwwdi81YkRBR1R2eEU5ZGRwNGFlRURVcFN3NFQw?=
 =?utf-8?B?anFOZjFoeEw3NFNmbmxXMDJTUFdweFdFR3V4dWM0VGwxY3AzME9Bb3h5YWRz?=
 =?utf-8?B?L1ZWanU3MnpkUjQwUU5RZktPYk1ybnlwM1F0eFFwR00yQ2xIN0lDeXBxbkV0?=
 =?utf-8?B?TVkwdThKODY2MlFhMVl3RWkyWmQyUUtERGF0ZkFLNGJ2QkU4OUFnL0sxMEhq?=
 =?utf-8?B?MFlMY2VhbEN0a0JkSDFnMi9FVzZSdE1oUkN3d3lKQ243NVQ2Z3B0Z1luaWo1?=
 =?utf-8?B?RGxpSWIxKzduMEttS3lLWW55VXFzL3dRWUJSWlQyUGFNenlHYnJ5RjlYd1My?=
 =?utf-8?B?REFRR04zUHdPUGw5UGtxeVNoRit3YVEvYUVKQy9Cb2pkWXFPTEdacnQrdVF4?=
 =?utf-8?B?eVJZRGgxc1hXRUhGMGthdkErNjhsdGJGOERtUlRLdGtMbkVOMTVmb01sYUJn?=
 =?utf-8?B?YUI3STlvMWkrWktLMzVuQlA4eUp5dTBMeGg2L09JanNiOFF3M09pTVUwMHA0?=
 =?utf-8?B?WnhsaVdFemc4TlRyT2ZFKzRPeE1DaWFwakkycXA4UUJSTnY0THA4dFRYRmc5?=
 =?utf-8?B?d1VHRHUwMXUzUWNyNFBtZ1lSZm56anlhei9PQUgwUlZ6UG0wRGtpU1pydExj?=
 =?utf-8?B?T3hFTWIxUmZJQ3IrWGRWRGljQ0taSHRwNUNjUFpCQXh3dnk3SWtmU2ZkVDV1?=
 =?utf-8?B?bHN3bjhGcHlwRjFHQzBLZ2ltMGhWaHZZdVJHYmhIdk52SGpudVRqbzRIN2dk?=
 =?utf-8?B?NGxMMmlVOGhmSzFNNTE0SDRUOVdWbmRHSndHMUN2ZzJRVVZZejhyaVlQdzU4?=
 =?utf-8?B?N2lmRUNSazFpcXJZQVFmbzJ1cmdGV3hmTWFYZTAxRndvSFNmd3ByTGd5MTZr?=
 =?utf-8?B?STh2bWJkaDNaN2lVTzJ1amROVHpVNW9wOXByUnlJU3hmRUdDZHdPeTgyR29q?=
 =?utf-8?B?QUVKc3FZYXVRNitKejNLazFxU2JUM3hPeC94NkhDbTc2SFRnTUwwZEVPTEVs?=
 =?utf-8?B?b2lseGNhMDhwOWp0WG1pR3RGd3d0TG82RlY0b1lSa3VLVW9OZXB3V2lseVY4?=
 =?utf-8?B?LzM0SSt2WExqSDJGSU1jRVVzeEd6Wkl4Tkl0WjNRcklwU1FkUG15UFAxcFZH?=
 =?utf-8?B?NUNIRGtpaWE2QWt3WHhIMGVwdXBuaXZtYVRrVDJRZWVRRzBrcStzMVAzK3FF?=
 =?utf-8?B?T2V2OElqU3dhQXVqTDlCdkEvRUdaY1ViWHFvNFd5YlMzNmJqbnoxWlNTZ2d6?=
 =?utf-8?B?N3VpL0xhR1Q2aXJtcGV2OFBaRXp3QVR2VVBERklod0xJT2ViZlFhSDJWUHlR?=
 =?utf-8?B?V2dCei93aGVWUXlHNHo1aGdkMUt4L1NzZWdaM2IzYmx0VkRxbjYzUDlkb1Zp?=
 =?utf-8?B?SU1MSWtnVHJKNUxCdm5Bb0xvR0xtTzgyaklyaGx0cXhMRzRQZVUxamZNUmpU?=
 =?utf-8?B?a0NEMFNqdFNGbTZxZDRBQmM0eXVyaE5WTzhEeVF1Y3h5WlBtQnBPMWdyS1RJ?=
 =?utf-8?B?OCs2TzNERXVlNEFKSWJtbWIrdnhTdVZhVlVIZ0hpTG1yR1RiUkxweWtZS0x6?=
 =?utf-8?B?dFNPSXVKdkkvLzkxSDRRT01tMExnMU1uOUtXSmVQS2l4U01rTnNnRm5PZkU5?=
 =?utf-8?B?T2hXK1lhdEVyeElvMk80b1ArQStKSW5jYm9uTUFlWGdXMFR3WjBiMW9FV09z?=
 =?utf-8?B?cUpBb0syOVYwS3RvbnlVVXZjSEhublQrTmp2c2c0UC83dllSdzdTQm93M2FF?=
 =?utf-8?Q?yQZdLP+woA6oz9y3WF?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97dd007a-4ed4-406a-da79-08df65d8494f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 18:19:32.9143
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Be4AfRt/U6vkM6gwHdr/TIWParO33DoNXnoNd2z2Hy+8IbVFYIYjWx+hdgv4ou3P
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9674
X-Stat-Signature: 3nyj9to86d59bw5gqr9itjsn1uzqus4m
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 28006C000F
X-HE-Tag: 1798568381-509212
X-HE-Meta: U2FsdGVkX1/wjNY0cDNy2piyBmgBeEs9brinXQlgpJevYpqLIsINos4G1ooy+7u5oRlWsQHyFIoSrFf9gafkpWWlIatrsSXEv2Kjjd4o9+Kl3DUhYWTqWQXPycbvRGZbq6w9bTjqT2shteEzUtKtaXVom5jcRgGVHawU4Fl0H7+dtRf4T8RyMAmUAu5TRNFlzI17KC+AF/JLlWW1jg0CtGQbQWMCI4Qz14SdF7emtWrTaNgoLTod37dKIawzXHtlLeDsCcHAX3Vo7a7ouTv8WxuIf8e5i07/J6nip658rFyiIFjb0GoTdo4Ja+i4xGlGC7ID03BPj6KP6LLqJMbg/e5ihwlpseLAwSkA0zeknQ9OrHjLwr1lE2Bv8fg6XcJ1WyP9EoDxDV4otzaONVhT1DjG3yck6tNuzHyFSwo2m/b8PPAeBO9Erb+Vc9D0lYLtqHeMmUB5oeR2Wt5TruV4mSJr5udR0qjf/PIU19Ymhwz28yFjQjc3wvxdf84g4utfD1gGNPRizs2a3QVANA0rDvo34LBXmob3qZDGXceYFrOHIAk5gf0mz7FRm8n7Ew7i5bNrExHTvG1GlNLUL/Hf2708SovFG7bkcoLhUkZr6BgRRWq5/kdl9rvFVlhVjzUtpD9qxNdjgXxpVbwylVlqevtgRpbD6IHcYLkU5sUh0lxHCpXWyubEX8wcO//1SL147/2AAE6pl0DBFHgNSRRZkv7ftztA8RDKxHFfY3C0T3+NvcfawiR6ug2v1SovSGSsbwHaVej+RJIrwaHojE/pOwa2yl8FZYGZ2us59vNZUE75DfjZeH+3R6NN9TMnmi9OSmWZn/N/fbZZ0QAa/woTPNwLvxWplU73M/IzEuW/Bmn0jiHt99vV6PVgDPvINIt4RYENL2nudW0P43fpWaMHcT25lQgaRGr4nhQQm9EGXkiRADshmcToDYroFrjFAN5SPnD4DDj3NE+ZVIUAWyQ
 VVu0D86X
 /KfQTN0r4oGXMZ/Lb8j/7B6n520IkP9Yv+ujFnkGj6nEQzP9iv8TWL71Id0CCr0dQTSFhJRuQ7jBY57j8xRW9qHVA8aFq2EXZlcX4xfGNDEdPkfDlN4+R14oUmrG8sPbEjZpBA4qqoiAiNqF9RqY4iDVvOYNFmgWsSJtfDd+y8kLSokA+hwiByELWXP55Y+NpSKoZxWoc4Mv4fSBk6+XgLXRfepvcExs33+qy7CPPFXkuEM3a19m9KlF0XbDWRTxOZlBMYV32WQFFL9/ugV+7CbFf0bE7CQoUKvUdX4lWU0ZYqc6HaQq5p74aYIOwinu419MAZ3XMsSPAzHfwp9/i8CAf4i0TljNjlqaDIhtNSGW87PSVehq3hPQXWmZUX9/OEhoixblIGtXsz4ghi+caZhn0uweEKUgtQLyyutyh33M69LSbNogAu6Ph68TUbuB3+KSCMURaf1eHvSQKKjTakqH2jwS6iRK+qkvXRjFTsqOT4ItrXMs+8cEvMFzOZges1wunF5EruOwFZSKNtT+kvOcioAKrbcn9kDnqF1ZNe66lsHXRoJXMn8MqChmQl2AwtLogImT28syFM1ngNxw8IRMRoe97SH6sEvJ1+9K9R61fuz0TwXg3sp/RV7E5tQF9vaqcWLtfhyUtCUQnio/T1pOT8KN9M4AOkoqtxUOt3QngMMBCdVvYHbpnyZYPg7HF4ynGh0yKXxDHgEYhybvukJB50ZIcv17l0otrq0aT6XNQXQ3PO5Fl3QLmd+XYl853CtzCpqUv88mw53HcFdeYxiKFy/jkV0us75NZ/GSsphdD9aZ0dtU3ZX0ZZwW9e0eC4/Gj/WLOgkJQxFAhberYaduA6IPO3WUUOZz4Bm65rfPAApSVeBnr2+acc8i+B6XNunl1F9mRY7yeE34tG4iHSmQNcXmUCRNxHFNIAq/pgtSHtWltGILV+SUmwoOHyJgr5Ql+0XM7WxzlcdxYG+M2p0TDv5ip
 Avgnsbc7
 fYHd5IalyIHiG1auEVFenE5iVUDcL4F/uwyXCiF/OOIvmQ2DLCPMTD/hQ+J9VWZ0PkU/fctZVXEEO2W+4FBMfiuuBZui7J45KTRyN1UNDUNi0KZS3G3foydS22/4iTw8dnVSgaPRa23c6j4QI65G0kOrPx+FGi6i
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29 Dec 2026, at 13:01, Usama Arif wrote:

> On Wed, 16 Dec 2026 15:03:04 -0500 Zi Yan <ziy@nvidia.com> wrote:
>
>> PG_folio is used to mark every page of a rmappable folio, except hugetlb
>> folios. hugetlb folios have their own rmap handling code, so PG_folio is
>> not set to keep the code separate from normal rmap code.
>>
>> For PG_folio accessors, only PageFolio() and __SetPageFolio() are added,
>> since PG_folio is only set at folio allocation/initialization time and
>> cleared via ->flags.f directly when the folio is freed to buddy. For fol=
io,
>> folio_test_rmappable() is added instead of folio_test_folio() to avoid
>> confusion.
>>
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>> To: David Hildenbrand <david@kernel.org>
>> To: Zi Yan <ziy@nvidia.com>
>> To: Andrew Morton <akpm@linux-foundation.org>
>> Cc: "Liam R. Howlett" <liam@infradead.org>
>> Cc: Vlastimil Babka <vbabka@kernel.org>
>> Cc: Mike Rapoport <rppt@kernel.org>
>> Cc: Suren Baghdasaryan <surenb@google.com>
>> Cc: Michal Hocko <mhocko@suse.com>
>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>> Cc: Nico Pache <nico.pache@linux.dev>
>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>> Cc: Dev Jain <dev.jain@arm.com>
>> Cc: Barry Song <baohua@kernel.org>
>> Cc: Lance Yang <lance.yang@linux.dev>
>> Cc: Usama Arif <usama.arif@linux.dev>
>> Cc: Kiryl Shutsemau <kas@kernel.org>
>> Cc: linux-mm@kvack.org
>> Cc: linux-kernel@vger.kernel.org
>> ---
>>  include/linux/page-flags.h | 22 +++++++++++++++++++++-
>>  mm/huge_memory.c           |  1 +
>>  mm/internal.h              | 11 +++++++++--
>>  3 files changed, 31 insertions(+), 3 deletions(-)
>>
>> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
>> index 0da1f1ec2e230..0abc933fdb45b 100644
>> --- a/include/linux/page-flags.h
>> +++ b/include/linux/page-flags.h
>> @@ -101,7 +101,7 @@ enum pageflags {
>>  	PG_owner_2,		/* Owner use. If pagecache, fs may use */
>>  	PG_arch_1,
>>  	PG_reserved,
>> -	PG_folio,		/* Do not use: reserved for folio identification */
>> +	PG_folio,		/* Page belongs to an rmappable folio */
>>  	PG_private_2,		/* If pagecache, has fs aux data */
>>  	PG_reclaim,		/* To be reclaimed asap */
>>  	PG_swapbacked,		/* Page is backed by RAM/swap */
>> @@ -571,6 +571,26 @@ FOLIO_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>  	__FOLIO_CLEAR_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>  	__FOLIO_SET_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>
>> +/*
>> + * PG_folio is set on every page of a non-hugetlb rmappable folio at fo=
lio
>> + * allocation/initialization and cleared when freed to buddy allocator.
>> + * hugetlb folios and zero folios (order-0 or huge) do not have it.
>> + */
>> +static __always_inline bool PageFolio(const struct page *page)
>> +{
>> +	return test_bit(PG_folio, &PF_ANY(page, 0)->flags.f);
>> +}
>> +
>> +static __always_inline void __SetPageFolio(struct page *page)
>> +{
>> +	__set_bit(PG_folio, &PF_ANY(page, 1)->flags.f);
>> +}
>> +
>> +static __always_inline bool folio_test_rmappable(const struct folio *fo=
lio)
>> +{
>> +	return test_bit(PG_folio, const_folio_flags(folio, FOLIO_HEAD_PAGE));
>> +}
>> +
>>  /*
>>   * Private page markings that may be used by the filesystem that owns t=
he page
>>   * for its own purposes.
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 9bb4b7bb37ef8..dfa0ad8f524be 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -3861,6 +3861,7 @@ static void __split_folio_to_order(struct folio *f=
olio, int old_order,
>>  		 */
>>  		new_flags.f |=3D data_race(folio->flags.f) &
>>  				((1L << PG_referenced) |
>> +				 (1L << PG_folio) |
>>  				 (1L << PG_swapbacked) |
>>  				 (1L << PG_swapcache) |
>>  				 (1L << PG_mlocked) |
>> diff --git a/mm/internal.h b/mm/internal.h
>> index 23c6b6d19b6af..eba5cff203763 100644
>> --- a/mm/internal.h
>> +++ b/mm/internal.h
>> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(st=
ruct page *page)
>>  {
>>  	struct folio *folio =3D (struct folio *)page;
>>
>> -	if (folio && folio_test_large(folio))
>> -		folio_set_large_rmappable(folio);
>> +	if (folio) {
>> +		int i;
>> +
>> +		for (i =3D 0; i < folio_nr_pages(folio); i++)
>> +			__SetPageFolio(folio_page(folio, i));
>
> Hello Zi!
>
> Do we need this on tail pages already? As far as I can see, the functiona=
l

Yes. This paves the road to memdesc where each page=E2=80=99s memdesc will =
have
the page=E2=80=99s type. For folios, pages within a folio will have a folio=
 page
type (to be precise, willy=E2=80=99s memdesc has file folio and anon folio =
and
hugetlb might be hugetlb folio).

After this patchset, the plan is to make page_folio() to return NULL
for non-rmappable pages, so a per-page flag is needed.

> checks all use folio_test_rmappable(), which only looks at the head page.
> Only the DEBUG_VM checks in patch 24 and dax_folio_init() itself test tai=
l
> pages. Could marking just the head avoid the +47% on unzeroed order-9
> alloc+put, and the second set of vmemmap templates in patch 16?

This is the performance cost of the folio page identification,
but in reality, I am not sure when a folio will be allocated without zeroin=
g.
So the cost might not be visible.

If you have a better idea on how to reduce the overhead and keep the per-pa=
ge
identification, I would love to incorporate it into the patchset.

> The DEBUG_VM checks would then have to test only the head instead of the
> first and last mapped page, and fsdax could mark all pages at memmap init=
,
> as you already plan.



>> +
>> +		if (folio_test_large(folio))
>> +			folio_set_large_rmappable(folio);
>> +	}
>>  	return folio;
>>  }
>>
>>
>> --=20
>> 2.53.0
>>
>>


Best Regards,
Yan, Zi

