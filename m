Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08BB6606AC4B
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mIaS8ETu
Received: by kanga.kvack.org (Postfix)
	id 73BC86B05F6; Wed, 16 Dec 2026 15:03:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 714086B05F7; Wed, 16 Dec 2026 15:03:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DB7D6B05F8; Wed, 16 Dec 2026 15:03:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3190D6B05F6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:51 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B752C40998
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:50 +0000 (UTC)
X-FDA: 85550921820.01.B71E606
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012053.outbound.protection.outlook.com [40.93.195.53])
	by imf21.hostedemail.com (Postfix) with ESMTP id E20581C0014
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:47 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=mIaS8ETu;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf21.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.53 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451428;
	b=vjBiicotwia5EAhjmwJtW4/KOAQvdex+QXn1VfCyTk9h3BS7uuTQby3EjZEwrWKW4gHRPb
	75rmiGbXLZVW27KgqWiMHAVi1mbfRN/KkdcOwPN9ydIzrTGCC0en6+oPq7UTTRU1bEHqi+
	Gex6wv5WW1J2orHnf+CxXRt1ZW7wE6o=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451428;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aUjzEizqCibW70t2pHfFT5M6jUa8e/TG4+IhfTndfnw=;
	b=v7kRgk/mUj1l0YzRgJCRz/ambrChmp5ujGSBTbGjAXYm/GwebuBhuD+ho9tFhkWsmBs6V9
	n4M+V+VCtxDt7mnowGV0fKPZ/3ZmJbuD/tDZlyaYG8Toyo3bewVJ85UpkmCq7b4UoDhsE0
	rxl+FI04dXpAq57AqLgi+E4jbWeaaDs=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=mIaS8ETu;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf21.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.53 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mW+myEhO/a0dnTeGioOrVdhnRArfYh7Qq/TFV6XujvsLJDKQ2eY6422HF+qdXihNmympAOTHI6rFxu6UMVywxfguIN92eCh8UeVsL7624R6NkR79r5ZMqF1ffd+QAMRkbtdYirTNuThKXZp5gX82I6KKs4oMdIUvJ1ZIuFLIc26z0yDS1nK4cmfZhNE6eIDrvnum09m7Zuke9KgRrBEVoVddQvXWx7MzAn269CzWPxD+ghG5UjeLxaJ+OkOpKicWzJqjMFYFQ/m6oDH+Bhdi5nEw0zVvPNqpcKTZ3I6qebgualt+hdW0CePJ5wGreZMolYxpseLhIwwXPc9Y/gOrNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aUjzEizqCibW70t2pHfFT5M6jUa8e/TG4+IhfTndfnw=;
 b=rvhiJsqjj06M3O2MPJ0WPe0MYEHILop6NVy17eMl190fExJrP8PJw6a4xZgfcdCOM2dtff78QGsrYXehag1K4txMObXe7KjIgn140gk+ghcEWq7AYiOK+NYGpgapEzrpVr8LwdXMfuuEctCc4r5JMx3VHsTueUca7WNf0O3RoDsgoiKw5MeyWftsA62E3Sqis+jhkwjZxW9/noMU8UcS4fIzxVl2wV/ArQqTctuiGIPWSVzq/KnnDoj9uUZriW4p2UcNXJ9fDFTd6+RxoCYyUSnuE8/ge+qnRwpDPN2PVM/HPDX23IutkGp8P960ikEMU1dh8iX3Y549ve58KKcG3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aUjzEizqCibW70t2pHfFT5M6jUa8e/TG4+IhfTndfnw=;
 b=mIaS8ETumuNuFYVCYVFyBEbyChwlvM6WeJ/Nca0l8GUYMk5IgfFprFIZrl+wtTmxdq58CW8bcL1rbx6ecFBCxETjVLqqdf7afUJZngS3G6qRVlFEywWGl8sHquZQqHLjkYX9o3sB07lNquvT+MaMxkqQiA6et9OF42vIncQx7V+Tq2fzVZiASpFoKCmJ8ux7IwJmpT9GrndzJjCSsGloBr5W+Wc2NxxCfDuuKAm8hdF8HryhZ3967FxtAVmtA/eY7hCZN9rYsHFIyPX9fIz5Q0nLZOBpnsoCyYOOggynUP4zpxztaoNtQjnO2pVHf5mNcOZnAkosL1O6zOLWYvgvsw==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:28 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:28 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:03 -0500
Subject: [PATCH for 7.6 12/26] mm/compaction,migrate: do not mark
 movable_ops destination pages rmappable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-12-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQ1P288CA0019.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::24) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: 63ad0833-43f7-4d20-2750-08df5bafa606
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|6133799003|261009223027099003|22082099003|18002099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ag9mSISpZuWO7xQH585fRlXy9eAIt8+AnO0ZLlHR2jtsA1GzuI2YE+8wpEWkSQ7P6whFtYODxeueBOg7EByy4Eufn30oHjcu/g+gfP2lu6Ozs2Yktx3suwsQmpw0xzv4ij0nYl6q1d8rI/0/1oVjvATduWF2leQJStxSY4llcsgWKBDHshtbbx/9fpd+YgnTTRtnPOnZU3FYjLtunA2ybIkPAZwA9ZaJtQR4nxZwWWQkH4Exb3eAvhZahADDvfBIKoXYkhdoMTFjM0Nn7Rz39j+hcvP3YcCgcB4UAoH/6Zk6dhflk0GATgMfX2cGR3KnKpl4DhcK4n1ZDAzqb820gjUHx9+MMNLGgTqR6Hf7lC05xIozy/SY53rAc6YIgONdEUBl9lMT5tLU2UmfyEn8skeM8Pbe/pu2E8MyxWg8BbouQvBHPbwt2SFsly11Ml65Y9+DaPYixoJ+Q1G+dUHOV64o4QaCJqphlHEVf3lxhtnj385t0lttQVbAnrWILBJoegGvuAa0exqaKsrt3gxKWvAuWEEsbrulJmomR+Fm/0Mj0QoQfAhdzQa+v2ZBcsfVXLWfUTQeJgxvoVGueMnRn3Iuw43yK31gXY18NgJUQbAP/OI0U0i8U3b0LsB4zNRgcw4nbNOK4ctLA0Fn3k8HodCjnoeRbit084ZpBONSeEA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aHViL3EwaFpNc0VQVFFSbG5oMHh2aytKUWtXZ1dVbUdTa0hVQk9rTkhweGFl?=
 =?utf-8?B?cFZxQ2xVZ3NTeTQ1UTR2THdla1VBa2pxNDI5U0dUTm9rdUx6TC9qSlhzdTZQ?=
 =?utf-8?B?UUFobTFKK1hpZ1RJNzZtRjA1b0pGS2dnU0gwNVBnaDY4NmtCK25DTUhXTUpN?=
 =?utf-8?B?OHhjUHFrc3paalpwMnhpUm43V0NMOTFqa0RpM25vb1FHdmU4a2h3bUFmNnZ3?=
 =?utf-8?B?bUovRGJPMkpUWm4vRnMvQytId2N2WTlsNFMreWFreVNVcEkyM3laNHhtSWpx?=
 =?utf-8?B?NU1ic1lLazBXWW5vZmpTbktuL2hMa240cFYvVEhLdnM0djY0U2Ivc3lkTTMz?=
 =?utf-8?B?ZnNpeXFlVTlpVUx5VGhxT1lISkdPNGpjZ25PanVYbGpoR0k3SmZ1cTg0SnBR?=
 =?utf-8?B?aFQ5Z0U5ZTRTMHpmSVExSFh4eDA4QmxORkxkeHFuZXRBbEVwcStRcnNnK3Fy?=
 =?utf-8?B?dDVqMHVnYU95ckFzbVRwRFJMR0RSczFNUFhSYU9tNHpPaHBWb0xaTWFBTHBZ?=
 =?utf-8?B?K2ZiMm8xU0VMcml6VW5zYkJGVGJ5c2VqTU96bS8vVTIrM1I5K2xvdzJIZWNU?=
 =?utf-8?B?cnpaVzhrbHp2SEpkVkg2Y2l4dC8yQUgybGVPN2VDS1BSblR1YzZVS0RISEdq?=
 =?utf-8?B?YUxXVG55RE9tc3hhUGgvUUQveld3TVBRNnlXNDVyNGxGZmJDaUZUQ3lDR3po?=
 =?utf-8?B?NnN1b3IwRVh5S0FXdmR2b0xBZEJhN2RPQjIrYlExcWc0b1d5ZmtoVVVyTkkw?=
 =?utf-8?B?TTJidEJkb0xzcktUd0xyRGovZ1l2SHJKVFlrKzRHcENMb1FnVUQ0UUVER2ZH?=
 =?utf-8?B?Nzhwc0owZUhrNWFjZ3hGbmh3L0VYc2h2N1VzSTFGVnBkNHY4cEtZSGNpSDRO?=
 =?utf-8?B?V0RUYSszNWc3d21iZThvRjZYZFdScWJuNTFtWDJyWlhPdjhrcDV0OHU5ZW5U?=
 =?utf-8?B?aFdtRVR5cys5UW11eXRIdy93ZHo4QUp2dGtKamR6M1F2RnJrQUh2RFZlc1JI?=
 =?utf-8?B?MzRTM0dFc0ZWdXpiU2FXRDNjYnRlRWdUMm1PQUZUd0xIWERHRDVzZit6Q1VX?=
 =?utf-8?B?cmMreUQxbTlBM0Q5V01mQXpIdUI0T3NkcUpoV0RNSFpUeWlhZnhCMENzNG1V?=
 =?utf-8?B?cG5NTVltNjdkVnVZWDZzZGVLTnNnUWtmNnd3a1gzMDVxdHUrekFwRVBsRnVC?=
 =?utf-8?B?VnFiTWN3V0hySVdxakQ3eFgrMXpTVkQ3cVJFbG9iS2l5R2liTUZXQ3h1YmRx?=
 =?utf-8?B?cWIrVEZjMVRVWXJsSWUwbmwvRWloMmNEV2h2Y0NScnZJdzN6M2dzNTlSTjR4?=
 =?utf-8?B?MTRDbThQV0JhRlZHTTI5dVdoOENJMU40QUVSU3pkc2lha1R4d2poQWdMYnR0?=
 =?utf-8?B?UEZxU1NScktvN0t5ZHRUY3NWaTZpdStYL3d6bFhCUzNHQ0JCMFBhRHVtdkdL?=
 =?utf-8?B?cC9aZWRmVkhTVm9wZGVjaEI4WEFydGNYT29nUGlWVkZpNEZ6aTJvbjQxN3Zp?=
 =?utf-8?B?L2JROHZySzNuQlprYnBiVjdVbHNBWEY4S0l2UjIzOWNrWHlYc2EvSGx0UXg3?=
 =?utf-8?B?U3paZE5aVGZqQTArZktjeGQvY1NHZ1ErR0ptUGNWWktmaGFEZUg3TDdvUkxv?=
 =?utf-8?B?ckRPamJUNFVIRHlQZlNlWmJUMDVma056cVRXYTJqVXRFaXJ2N1drMXNIdW13?=
 =?utf-8?B?U0kweXUySXZvWXpwNEhCREdWenlWckxaUzFYYVFtVmZ1UnpxS2tNZUZKdzdh?=
 =?utf-8?B?L0dLUmluY1pQL1ZqZ2hJdnJFNFdYRVpHV3VkZXRGZWo5aXZvUzJpanV4d2pG?=
 =?utf-8?B?M3lVNWE5WTk1WHo0L1IxNmU5N1JZS2FwaXkzdFFhUkpkcE95dlNuOWN0N2th?=
 =?utf-8?B?WFkxakdWUUxHeThOczBEV2FzL1YrUFlzVVdDNFYyVlhOWnNLOEkvUG4rVlJ0?=
 =?utf-8?B?K2xjTk1remt2TnhGZFQ3Mzc1dTFjSXdCWDhITHpwK0Z5dEx6cU45bTZyb1Vu?=
 =?utf-8?B?dGUxS1VEUHBEU2l5Y05nY2NINTlyYml2VmFXSmJPUlA5eUhGOFMwY3ZIbnZ1?=
 =?utf-8?B?K25wdDh3SWNHQVZtczNRZ3p5anBBVWtzRnpWMDZmMmoyYWgwSmRsT0JOK1R4?=
 =?utf-8?B?RmpZVXlXK0ZpREhDdTJycXdQaXlkSFFLaU1ZN2NhRU5rZ21QL21vaG9NSFlw?=
 =?utf-8?B?T1p5SjNPUFowVm0yWUNJS2RQNi9EMjA1ZWh6TUtmMkd5KzV4bVp3UnhyK1dX?=
 =?utf-8?B?dUhjK21WZUF2d1BlYWhaeHJydHZBc01nbmc5bDFjelkxU2cyN2kzbFZCOFlG?=
 =?utf-8?Q?FQYukyZQTzt60V4Sku?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63ad0833-43f7-4d20-2750-08df5bafa606
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:27.4611
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hECleZx6/N2LyNzPwlAS6Kt9Ir8M/etGvFh5egAxEeXNlJ9m+X91UqYpM7UINb0d
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859
X-Stat-Signature: azc6s3oq3fs9qidx78swurxophhfxtpy
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E20581C0014
X-Rspamd-Server: rspam07
X-HE-Tag: 1797451427-909468
X-HE-Meta: U2FsdGVkX196UugMJE7wYcWxyO8Re7tWwB6kwWEwhY9HamQEPANxEqfyPQ65+OstMr8xPSybgGOm8XPbvY/srBhPdt0ViOvoceUJ+hyRZizNQRDShi/vQ7vWY1UQ8x8V42ctn2GLcBydmff8Ex80NAfLwMYmoaCwXbTtES1lLyccS8KmjBzM7PJTa9wkRkDbNtNGxOILbAG2EtHmYCeYLLuLC85HmXSQYqDlyn/vgt+pPHJ+++SvOZhU0jQtisU+/5WgZCUBxVYiveLU/ikMUgnMPCBRzCwtJ0EwxlX/baEFXrkU+OwBbjwpmEkR8M93Mywue7Ah943DReBi/Z77BcLfTCUVfcwkK1DlQsDv1IF3zCYSQdYQ7iD7daUYUielTMog49dAF3HGq4Klm1lMEWlhMn2nZjkM7VP+1PYV9A42IUTLn8tST+CnI/H6FX+mHxjCfh2bxMyACOfhKsz3+rTa2OW8ND5gxwEe/AqIVhcOe5YlpummYcm5FVzJywb/ao7SKNw+qZlEbwlxbdjWNQ1eRfLXBjePSQ83t0gxGRx6ZZWyJaBy1JZOuEX0ey+cZa/nSSgagAu7CRAMwdw0ZReZ7YMrVMoFzycOLCfENNUWyay9uw10MosP3oAH3N3ctzHPb6Uac5vMQpdW16fj4C6fU9qU6iyhgwR+mNtmLxgV7xGHGUEcrSYknWmIXoyJsTYB2zVlBE/NvPmFS8V7eqaqbv/LM739mqZVMosZyx8b84h+V11rKYaJwS9wvfr24IiMv1jguTO0nfKJGm8nZIgISkak6+K1w0vISKayxTRKEDSaWyL4lGN+Bl54ohNRjBwQ3YmFJa14unP6LQuJ+4c2Q+Z9EbPMxPZjf2PY0EoVm4jPZTHRgTqckJcLaQxBJ6Q3zaZzerrfMMNSdmbaDq3Xj+s435tS9Xmw7lzq9rPkTTwtnrz2kvt0ZZmOOhpQ0RPnOLEfp7tx4tyruMz
 oZ2VrJ8M
 HLTKS8Zy3SNp8Z3wfGZn24uQIk4/Zk/QSnR/EYpLjEwqP2NUazRE90rZJWykwFjSaYUngAXKqOISEX0AAw4GSdmOEDOOkwv2gi9GutGS5jhdD74RZXIlDt5lkbpcF0Uin9EMll+CZWGaTINicCenkbn6B5joCIxpYd7Dfi+8SNVR001xsrviL2ibLoG3q6aKNXuwt27tLPcKvD87TT9JXPucebxlkWnzXGo+lIgIrtLu955Ba8nRJNynRJByxEd12cz2Bzznq9KqzslKRKVluCupfK/a+whCk4iA8J9p/8bneTbV9M9vxwsDknF/fGIrhg4IY5B2XkTeu3n8T+0pgvappuFXsCejAUZRIewHyHWEz6FxjN+mVwSVp5wQBgWuQQrxXkMfPnv8wdBDns2QjqmLcyGkN0Uu8soRJuenW5yFN3WMcAfTwL1U27PMqpwOXfR5VQiZQW/2jpG2eYi0F2OExXbdjmEAjCKY6VhiBwSWNyp4ynGPij3UnYlqvovKxwCjiCIiLWPua0ArehMh/McwIjHLC1OIxYWdsKSEq459dgnblaYwb8aqOSjP1G4vMYvlS6gnxgkNHK9K4nYf0/87MKhj5rmyPtJnRGt+ciTYBlVrlu4IBx3WWfCNIKCUPcH4+gKcqB3pLOoHv3awc2Q//wP2FVibfWhKGKv03YttbIr9cpeJr/LqxeLelDVEY1DmdoSLHO3GBsr1qcdlBylgHYELlZHMNEnWvqP+rEN+FIx6hnOagrA66C5MRViVUJg0YRAsSd0+40PY5oPqh3jnhQan5vaaJyeym5UiO6F1kzlhOFsqZ6L9w4JCzrY46OxLj1c+2eGK/2wm4Zaw9Q5Og1V6eIRYeJbEZI/R+r2/qLwy9M280EZz2YLNYgD3sY5ahGZ67fWDbXG8lxUUEB+7qcHT+j4t21+cFns6iOJFLw5T1IhyIVN1iaCH1GfQ0TgzuIiO4Vh/tGKLjMXUXxNpQl0py
 YLtTVrJq
 +JqNIY+bOtYkNdHv7Bhyr2d7Kwc4jMN26g2ieYadM1FZktmgCUII29/bMgqOFJApUu8x0oIeSIviJyF2DeefphsR0a2o0Fueebfn1z/vk//LsH70Fd8xx2y4ko+A3l9Hr8pjw29KLvajfJQ/ioOLHKUqJV/MH1ZIAPjEXL94yrStIaC+Fm9/OczH/tttvsCC6GZe3k2DbG64AeztfZHi5jj0tHUlFz3v7uusGLFBS3Lp5OEsLynwag+WHQuxhHbeIgCZi9yQCQAtrYoaJBtoiwoIuMjJUHbxXfbeYLXttnEGcLF0lUGGpLQJElZWtDmyEN1lTzENOzRlpX5lbS8p5eoMQWd1b8j99PiELQuCwV+BKVN6gpqL70yn12yIVd+H
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During migration, destination pages for movable_ops pages are allocated
using folio allocation functions, which mark them rmappable even though
movable_ops pages are not rmappable folios. Fix it by checking the source
page and using the page allocation helper (converting to struct folio *
via page_folio() without marking it rmappable).

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Vlastimil Babka <vbabka@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>
To: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/compaction.c | 6 ++++++
 mm/migrate.c    | 7 +++++++
 2 files changed, 13 insertions(+)

diff --git a/mm/compaction.c b/mm/compaction.c
index a1dad032fdb36..571ab64177ba3 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1892,6 +1892,12 @@ static struct folio *compaction_alloc_noprof(struct folio *src, unsigned long da
 		prep_compound_page(&dst->page, order);
 	cc->nr_freepages -= 1 << order;
 	cc->nr_migratepages -= 1 << order;
+
+	if (page_has_movable_ops(&src->page)) {
+		set_page_refcounted(&dst->page);
+		return page_folio(&dst->page);
+	}
+
 	return page_rmappable_folio_unfreeze(&dst->page);
 }
 
diff --git a/mm/migrate.c b/mm/migrate.c
index da41c092b19ae..db25810094004 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2342,6 +2342,13 @@ struct folio *alloc_migration_target(struct folio *src, unsigned long private)
 	if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
 		gfp_mask |= __GFP_HIGHMEM;
 
+	if (page_has_movable_ops(folio_page(src, 0))) {
+		struct page *page = __alloc_pages(gfp_mask, order, nid,
+						  mtc->nmask, ALLOC_DEFAULT);
+
+		return page ? page_folio(page) : NULL;
+	}
+
 	return __folio_alloc(gfp_mask, order, nid, mtc->nmask);
 }
 

-- 
2.53.0


