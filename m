Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51ACA606AC54
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LaVW57Gk
Received: by kanga.kvack.org (Postfix)
	id B5B286B05FB; Wed, 16 Dec 2026 15:04:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B321B6B05FC; Wed, 16 Dec 2026 15:04:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F9D96B05FD; Wed, 16 Dec 2026 15:04:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 770986B05FB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:04:01 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 18F66A0ADC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:56 +0000 (UTC)
X-FDA: 85550922072.13.9FF4B87
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011052.outbound.protection.outlook.com [40.107.208.52])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3A62940011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:53 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=LaVW57Gk;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451433;
	b=REZ9G78kL6MCT8+GR79sFcXO4i/YiwJ8SVymUK2gF7DAT2gqvT5h/931k+wtWZ6R/K/JVC
	viIPpRWBJ17IKmetVGEug06FIwVoadwvoV3d3XgoMy6RSAYlgMncmP8AShV6iG73tXc8tC
	DNvNgAc32w1mYQAxSJpyZpWd12IWYx0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451433;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2rvuxEIsOZMDG4rGDw3/f3yEm1M2mWbmaaa/NDGGQ/M=;
	b=2fDkKbYUcxL+xkKs0hEsn1/MmCsB4/RVmWan77PPmVY3uBAnNEJMpzaMKxADl9nL2is5Kw
	mvVyH2KS48QEnfjCDVsm/iViJDF1tX4XESWEnW1NumjUhWp+KGyxdjds/MesAXHWT+MdB3
	XXpihEs8ZH6B286YE47sUkBgiiM1lKY=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=LaVW57Gk;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A70rBHMMoyunIQCt/yAvbvEZM3jNeBH9d4OsXUSHsYxNKJyC4Biq9QxPZYqgAkEW9xUt+z5aU4NsoWIQY4SnmAOvwnQ54DM2c6+LLeZvFtIAGLLOTpGj9FDaVQNEI6oADpvI8DQhALsCXXzMsTMEeIjdjktQm+GOhk7OBi/kfE4LHosTrU8bQtPdegWYBsM9fph/U4opRDHPiQBQ6p2oio/m75yMPz0va3c/N3TN+3+3s9wA7NXFQ+Y7/jsZoWPvwcT7O8KIucUS44tk80L9WP8rrwbgJxPSrgaIXQak7q5niq5mzXlEZ9wQ16H8BU90fJCteGwaAqI+D4PUnfYOmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2rvuxEIsOZMDG4rGDw3/f3yEm1M2mWbmaaa/NDGGQ/M=;
 b=NkFB/Pae/OmU/leeH3Q6B8czdmHulvd0JWJLEu54gcXTTH/nvbvL+nE7CDDwGZUnO9H9xCiDCTyD9JQWTuM+kmabEpReqrbJm4EIwhTFyP2IlpT20IQeMhxynmxH1tC6a5jH45s4SQBbn8qD2x9bxr9GynG/8qaae76qqshSsmdLsw8LgVTNEw8oXQhOayu3VCs8uGgRsRFClCLycei+e+3J4t3ygrdz5gWSf93Z+p7pykQFsa19F2XOl/vc2KHDdA/Z3nY8jlfFt8wrwfJMt/ebvI/aIyZ0Hv231YsNrr921QzzuseKRU9snA18Mc4zZ07oOAqhP6s0s0PGCMXM1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2rvuxEIsOZMDG4rGDw3/f3yEm1M2mWbmaaa/NDGGQ/M=;
 b=LaVW57GkXFguO5tEAbFUL2ZKO/h939Radg8Y+QMf0w+K36u5L3lLj8EMBHQTPkpxzl2qGn8YZzHkCEQPFxiDdcZb6f+TUyInNgDlMcPH88NOuomCUYYqySJPSvzdTE+9dMRYO6StBYGFFJmGdIfowaAhAfrWRRuAnz3uwuDVIMk/yGSqGXrbs/KmXefLDqaLceyXYkF+P8GbuAVswzCi3tpvs/tC+kf5jqMQ+pRW5bhY+aT0Q4yDjIRK1MPufZx4IvWyRmBUMIDp9Et5mAdflVxra0byFoJs7vXHKHoipxYec/0h2xndt03r7R7SQxoVlEzjvdHBq+Jpz/Fd3Ja+2g==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:34 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:34 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:06 -0500
Subject: [PATCH for 7.6 15/26] fs/dax: set PG_folio on a fsdax folio at its
 initialization
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-15-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Dan Williams <djbw@kernel.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SA0PR12CA0029.namprd12.prod.outlook.com
 (2603:10b6:806:6f::34) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: ff0b6299-7841-47a1-6a91-08df5bafa962
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|22082099003|18002099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EiWuSyA+HxqaNdGrr8F975EGkiXcThQG8qjBeKNlN3wL1CjZv6VsdNQwYTSUaAM61iNHwLmR7Ae5rmM/tBEMoQRGF6dF/9o0Z5jSTmycCCt6+kOw4+0GP1MB2p6Kg2eZ+FFHe3bLqC6BqA759V1fyFjTwiGabsT3S1ZRU65vco/3DBerqMJ3xyROIGCflboT5Jl2awAjvgrSpZjQZ7ZirryzLSM8pNT0pJaodwooYC8x+Oz8DoAzZ5Wkd5pRguEt/52APtHT7U9Zk5FAHjJhWc4GfnFOtvfOSQrJucAHcD6YMbsFWTOaI1rOwhnJrxmW5kMt0zzu0mNIZqr2qKJs8PxGIiYlOzxSYJNEN/ITri33EfqfIp/AZBJnptCteCOM9zuXOEPeJeIcr4qlfQbPs9F3VUS3VQCLDTQ1ub5D+tzc22IBPJYCuH5MD/5it21MfxpFd8BcvDzXN34BFRDKjQAPbbeH2/VuvLE0tqr9FyYLU9OIm8TjwgXvar83yKHJ2KxVHPKA9neoyfaMIC32izOCkALwS+UYxcZo/bybDTxotnsnDU0vlEqDhuxPqdGamUXod32LBaNhyU06rnKbTfRYcS44DmVS+bF+5JMXHKm/ycvLIdeAU2gV+1ZF8VWCM28FpgSZe9uHFPbgqxJhXQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L1RSOGREaEI0ckY3M2t0V1FsNGlTNmlJd3VOVnZkZEtJaXBhVVFyMkpyNTZW?=
 =?utf-8?B?SDB2OWt3WThGZTNlcXdPeTFFU1M3c3RvcjV4N1VlZFRnQjVROEFCQVlrNVM5?=
 =?utf-8?B?SHV0WVhBM20zaGRmYVpudHJ4TDZPVm83Qkp5Z0hKY01SUHBIcG9FamVuaklP?=
 =?utf-8?B?KzgxQUZPUzVLYjdqQXlGUG5lMW9WejFnT0F4dzZJL3hDYVZhWmFIbHd2L05h?=
 =?utf-8?B?N3lwemwrUUVaSGRhSGRnZEM0QUZ5clc4TVR1eEVZWlFkUFNMU2pXMmZlV3ZE?=
 =?utf-8?B?Mkt5dDB2ekdZQWZ0cXRuRGdDOWpVdHRXb0t0U0FhSmtNUExLRExuT3k3NEtw?=
 =?utf-8?B?WXdXMk9KRzFESHRkTlJFK3ByVm9hOHN2TjAwRlMvUnB0VmtYZlA5N1dieHJI?=
 =?utf-8?B?OTlhRkIyRURCRjU5a3RnWjEvR0o2OFdXRW02aFIvbW5yUm1jVXZLOFAvWkVM?=
 =?utf-8?B?L3dCbTZUdUliM29vMVVYZTAwOGN3WkZDZmNpYldSdnQxMjF5ZFBSOXdzaXpk?=
 =?utf-8?B?Y1pDQ25acC82eE1BZDBEMlhzT2gzNW03OWI4RTBwQ3lOZWIvRjZjZFhBSUFm?=
 =?utf-8?B?RExsSXRKNm11Vy9uT2Q4STFnRnFWQ0JMOWhkUWdYZEpKanNlTXlSWGZQWnJ0?=
 =?utf-8?B?bWkwTjhZQlN5S1VPeG5Pc3RKekFKUU5keXF1cjZjVGFvdVM5UVBSZXdvQmlX?=
 =?utf-8?B?aE5PTkYyTklRMkFOR05UWTdRTUJjaXN6K1d3WEs0WTVyeDExL3ZjSy9DbG9G?=
 =?utf-8?B?U09GK04vbTNibTgxUnB0UXIrakdDZ2ZzSEZnN05rWnlXQ0IxZUR2YmRUcnZs?=
 =?utf-8?B?L0RlNDJ1N1I5bStMWjVGdVRSbUNubkszYU5oWk5OUW1SMjhUMVJtb0gzNzVW?=
 =?utf-8?B?MzV5UGluVFdXYXI2TktKQzI2c2RSaG9RMUU5Nzh2dkZQMEVJNmdzMVBqdVhk?=
 =?utf-8?B?S21pWjByZUd4WVMzdUFqa0NHR2tUZk95NkU0S1JUamswOHlaUHE3cDdGbnJu?=
 =?utf-8?B?Q3pYUFdLSEo1NENPR3NnRVV1c21aUzdZWGhrM3FGVmVSSk04c0tmeFZWUXN0?=
 =?utf-8?B?Vnd6OEZiaEVoWURQMXh5cUlmdVIrbE1HM3RIQ1BiOFA5ZkpERlNCL1E5Unp2?=
 =?utf-8?B?Ry9sbVBnNkZmVEZadGZvenZTQkRqRWtjOEkwbEthWXlxZ2NrblluU0ZuT3k3?=
 =?utf-8?B?U25BYm1DWVZzNHFtelovbFhiZ0lqOTM3ODQ3amdmZ0pLN1BGTUpQZ1A3eXVl?=
 =?utf-8?B?SmVVV0hhU1g3SkM2WE5NRHFvZnNmMXo5d0FzZkJ1NWxGUUJIdURRWGhMdkFH?=
 =?utf-8?B?WUFRL2NxS1lNbzFsRHM0QUp0dXB0cHRuV2J0UmVwMkRWc2dZeXl3S05GVEJh?=
 =?utf-8?B?dlhsbVZsb0pCY1F2MHUyM2szL2xkVExnME1kNVpBbEFJRGU0Myt1MlBSbVhF?=
 =?utf-8?B?QjlxVWFTWkllQjc0b21uUXhoZ3BKRDJ2WVQ2NmdmUGhKVTYwVHZCbGE0alVq?=
 =?utf-8?B?aTV3N3FCNkhPVWdtTHJLWGxab0VuVHBiYnNDWE1kTnVPczRyZ2NWdHlmQ0RC?=
 =?utf-8?B?L1JSeU8xKzdOdDRYaVlDdGFBU1gyZTFKTnlneTQxZURrUW9MaXl3VkNpMDI4?=
 =?utf-8?B?Mm9aVG1xUC9XeGFmdTBxVEJ3WlY5TnZLd084U3hheUk0dEFMSktnSUN4OEZa?=
 =?utf-8?B?VTVjN3lVR2R0c0lnZUpNMWxsMnpaclVBc0tuU05GVDJPZFJ0dDRTeU5HL3JY?=
 =?utf-8?B?U3AvRUlXL011VURqSi9XaXdEL1FIb3hTQjFEOGNlbTJzMWFJRTB4dWhnRjl5?=
 =?utf-8?B?a2ZaVE1ENSsyQUo5Y0d0cTgwa0d3T0txZEJicTUrUjVCRzVKV29YaWYzdkJU?=
 =?utf-8?B?ZlRWTlRvK3c3ei82VGFCNGRaT2N6VnFCTmxkc0dZemVVMExjMjc4bDBrcXd1?=
 =?utf-8?B?bDdmQXY3MVFtbndObXd3TlhsK0FsSVhWZ04yY3E3NkdQL3lsNW5iajJ1aEtx?=
 =?utf-8?B?S2hHODc0LytiRzV5dCtxeDltd3V3WDhLcFFFNFcvdzlyc1FEbHpoV2Y1ZnNC?=
 =?utf-8?B?dUdjNE9NV3AyMTZkaE5BOVpIdEo0NGhkTVFBdmdGYUtTd0ZLTmU1Ujg3RytT?=
 =?utf-8?B?RlNFZHIzRXhxT0xUN3VzeVdnNERuOU9NMXJKNWNtMFd4L0drZXZKR2cyMmhC?=
 =?utf-8?B?NEQ5R2x4OGpYdXlScDVITFM1aE03ZjIwdmJjL1RNYzRZNEV2cUVFcmV0dnJF?=
 =?utf-8?B?R2tSbWFpUktHM04vRm16SFZLREppcitJQThJRG1VTGFiSGZ6bGJjODFlQjNE?=
 =?utf-8?Q?xMyaPnwvD4+f69J+hU?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff0b6299-7841-47a1-6a91-08df5bafa962
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:33.1118
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cq6os6BJPAxMPU/qcKbyK4LP5YMpHG+fNIz5r/Cq0muDhjevUSKW7bb+trm0qqsj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3A62940011
X-Rspam-User:
X-Stat-Signature: nzykh89su5dswnmj3uco88r41j15tk8i
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797451433-408929
X-HE-Meta: U2FsdGVkX19+tYPi3o8IEXthPeqBq/oX57+BXluvzJQs/Te3+r8erKsQtv79bWBIv1DCWca5u9/1xEH90cPp4I9Ch4gQTdN9FFHeKZDQqdLo1ttIKsbnimiMKud2ffYMgmLwLxj4rIsZInXXdoJ1MpeKe6SJuZMhI7caetqpeFveG5YpKi1g/Z2PaXbT1oSJPMFQVHAgdnpvIc/qPxvnxJFGEAqLSWJfWKGfGA50Cp7OypYowvUkYpzv62XDQEplfF9zWGEmZdcbJUUaVYOYUxAQomTPbThAlVc43xjN0kJHkY+5oAARjkCmqG14UhQb3jSRMNMKeNpm1cF87HH3jMGXoozMHJm4uZ3vxCi3SfeXZNXzKdXeJVnv+TXgZSnvx0z0c7ls1xb0qZu31e1Bu6T+nifaJY+dvGQKpilok6NYC5SWzBmfd5F1c4uoTDYYhIZ/NYZFN4v+j+TN6G86Ibn7HLe5oG0KLNkbs/r1y3IaqWeSsEtIcz+LeLQ6Qm34mlkkNm9jgaUrG3Lk9w9va1TP6y8wMnI65BsVRm+gNcplwARVb49j2DjgOAsczxDO0V6IhRfSqXHDmm08+M9Nzke3/esjaP2EduZE2EP4dFezBeNP3t1tDQUCHOGUp7g4CmFFyi617olOl+aRhxxYcwBBuTCrwS9LhsETKY/Q0G07DFQMkZrmomCmn4k3XUS2QdrNeyFIMWosARTM4/FCQcac34q888oeReuSPqG19HFESrCNhE4nTN9BWcFbRAx5hjKXuhlsMHG2HDsFPGtInTX2tRchA5p7bzGzbk5SAPtFXfMcmYwUGsP1aB/8WG0EzE8iHU7QfwkERIaqAvQpL6fu4vlBfSk3NwUq0JNUJjESkB8fjmJG/dfOpU5wqGUPwTxnv2qds8IpvJTx46bxug7kRU76NOOe30l+xP/AsSnsw73ufTd30XVwwwpTKWO1/hCZTE4OLqSzVJ4OXhe
 5x2+zfEy
 jstnuY1dt4hedxU6vv/DSJcVTK2v0k0EbsdZdWNhFuxEfHbmRH6qqBmVWu1Z/xwwWFeDjn2X306mK5rVrlrEJ1q/3DvFdInSb21/yiQB+CjT6KbGVgvpWsXjlCYcJXS5gPsfyEG+K71xVdYnUAKuP/T7GRS8BL8DvKtlAE336prUY2lrCiFogGzc1/xHmF1f9pTUN6ESY8GvxYQs5icQG+qRItxtMzE+u/NZN2WKLQQRbFQUYoEfNSrpNpjincbHTCdt031YxJPHNfF70Gd2Nv7WB/4R6qIufu+EYu/z407mDhRn54b8R+4biVu6qZyMDq88aSaJrrSsaxLRQ451qyPfyt16y7L51KV54XjV4yC1bqk6dVNTuPG7qj8oOMLRcWXF3kmcML7/uUXtUIHpfpZu3FsqzhfER9wEqlxKVwvMhv1Q3TKRnwRIlwkhwtj/fscUJe1kFaJZXACBW/tyY10L0l7DZSousp/KQkV1oXW5HPxxeLqdF/1mv4qo3gpb1aoGMeHVQrwvGV+D5oZLqLKrLco1eUUl/4SRjUFHwaN7WF9SBJm0P4ojCF/cX7ibcNP5h9P6Mbuzdr8eVHYHyjLmBw3IOBj81nAH1uwpGbqYx8goVhLLEAAYHP7zgsJL5Tjv4C8r81QSS2hYpAUn4SXcHgFRoQ4YFNCOlAo1i7tPT1QRbzZRXPbXpdbb3zPQnAsXfGtqPRlZ9oRkB1PM390aU5193UGu7rP2gvAlIff3gUp95TVxH48xgovDKhPDiZVlb07ePlCG4+g/nk3Xxuk5TOuR0opgqdCg3JhVVanypOZZUpZ3Juk8Efax1OkF0vF8YlUJHt3PdkSqcDzxFmr4/OvhMXQaTds+L6PpRBwM8zqBsfG9AQ9zVeGYuXe8GiLZc9o7tkn3tl9kgF7GF0YDNS30Tv5ZFUeBDWEbIr73I+qGDk5466HKtymJFOGNo/Hl8R7c3NMptJIG38fqDfF5LJ8In
 3JH71SOA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fsdax folios are rmappable, so they need to get the PG_folio flag. Do it at
dax_folio_init() where all fsdax folios are created. In addition, because

1. non-atomic op is used to set PG_folio and
2. a fsdax folio with PG_folio can still be accessed through a
   disassociated entry,

PG_folio should be only set at creation time when a folio has never been
mapped. This avoids losing concurrent page flag updates.

PG_folio is never cleared on fsdax folios since they are never freed.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Dan Williams <djbw@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>
To: Christian Brauner <brauner@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org
Cc: nvdimm@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
---
 fs/dax.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef7..03cbd995773ff 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -458,7 +458,8 @@ static inline unsigned long dax_folio_put(struct folio *folio)
 static void dax_folio_init(void *entry)
 {
 	struct folio *folio = dax_to_folio(entry);
-	int order = dax_entry_order(entry);
+	const int order = dax_entry_order(entry);
+	int i;
 
 	/*
 	 * Folio should have been split back to order-0 pages in
@@ -471,6 +472,19 @@ static void dax_folio_init(void *entry)
 		prep_compound_page(&folio->page, order);
 		WARN_ON_ONCE(folio_ref_count(folio));
 	}
+
+	for (i = 0; i < (1 << order); i++) {
+		struct page *page = folio_page(folio, i);
+
+		/*
+		 * PG_folio is set at the first association.
+		 * A page with PG_folio can be mapped through a disassociated
+		 * entry, so skip the non-atomic set to avoid losing concurrent
+		 * changes to the page flags.
+		 */
+		if (!PageFolio(page))
+			__SetPageFolio(page);
+	}
 }
 
 static void dax_associate_entry(void *entry, struct address_space *mapping,

-- 
2.53.0


