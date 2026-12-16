Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CFDD6073966
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mJL32Jh/
Received: by kanga.kvack.org (Postfix)
	id 05DAF6B05F0; Wed, 16 Dec 2026 15:03:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 035886B05F1; Wed, 16 Dec 2026 15:03:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E3F876B05F2; Wed, 16 Dec 2026 15:03:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AFE9C6B05F0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:46 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 456C8A8387
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:46 +0000 (UTC)
X-FDA: 85550921652.06.32604D3
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011052.outbound.protection.outlook.com [40.107.208.52])
	by imf11.hostedemail.com (Postfix) with ESMTP id 5C70D4000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:43 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="mJL32Jh/";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451423;
	b=RYpxbW00sbw+TzdNw7elAva9jWlAOUoWx1XfIqZ94VzEMmPn4oj7GvJlPosGL9qeBSH98q
	bIfsmrCz1wO68970667e0ivRjUybcMvVOipnzJG6hm25Xj6IsXhSN4Ii41j6bk7/+Aeq/Q
	srIwLSd8l4IbEu+gJ83aXbVthDAw7C4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451423;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C31Z66m8+eBdMJ18yWMg3bU9lDpmV+YWxzyb0eHxPHQ=;
	b=FdLJ9lynj+JQdR0hxeoH54+RW7FwJTyKiF5qNeO9epeRUI2HPM52cmAZVzeZcimYa13w/C
	ioGwifsQLmQGks0HS2lVJI3AY2TkB4OV7HrAmgsHejBPuOHrceJMbCknOIi0CYy6vadw++
	CiKkTYLvoK06JhMqt76PO72lMRB+49k=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="mJL32Jh/";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkGCRAvHWvIunIA31MI7KNFr6QrUA64aArB0HhWCgVwOyxHZIUcKuEMrwq01G/Csr9aweb5a8jLJgyyZ/ak2j7sO4RPAkK4sCOVdBMqn2NUhKXv37VIHRFY46rKou7eI9iDs8hIJOt/oxboZl/7U2RBYj5Rbx8LTopOdpuxNEZOLdNA+ezh8SmxyTCG/P/rk25yUhLKt1mM/ILmnJFd0vfnUSPisIlqk3SRcyI4HjnyLM5pVB8MEkIR8FUqF0fDHdF0hOt/Jan/Izi+WdrSOEHbNbJrWxLqkfEzHl8bORx6fk6gq4fSFUJOe5SO57MW6exzn7GUjOvOyxCH8f/3Jew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C31Z66m8+eBdMJ18yWMg3bU9lDpmV+YWxzyb0eHxPHQ=;
 b=fakFj2LrMZm4A9D82Tbkt1DFZxOJ/D7F2vZeCsyfgu0LWDhOjIbSNNGnOubH4fgQg2Rem6XVONzNR3hz6W37/crtPxEKrfnNeuRFdGhoT5W0wi6X0L1Hwfv5+y2DGh41XgJohiN+wP+48nFmwFZXZBoN44DwrfX5+3pkT+Z0/k9lfYiLlC7YahxSRungf5J8KqHU5S0rgxQBuu3CU9GbgWftImp93f4zuDd6Jb6KWIoUEwVkDkoI7ZcwMcDfGxoY1k2qH55bEz7b8iFSQowB9qiUISCg5BAfZJVlIlQCIEixrUsR9vL48Ry5ySroFUqfpi0lcbqPbRfqbXTC+okmwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C31Z66m8+eBdMJ18yWMg3bU9lDpmV+YWxzyb0eHxPHQ=;
 b=mJL32Jh/I1/toIln7dQsJm7hqUtb5FMJh07H6g/eXcBvfTbqvQ/5p29WB/5OZpmImmMJ2MClUqilkvesCDVEIavDKq9qMKGowzPvHCpHO/LeqV6MsmNWwoUqjQseIPgDI7rn6FKnx91Wqy/T8jrCOC/ZBNnHPE64LY+w/gjm8MVt4oRqPg/uhu8CEJ4UsXpzzH1rpYlHUOfC8l+D29TwOfH6s5SjOAjtDw3hX8xsjLpORxSRhEd16LH6zYFxxeo3pORk2kJ9SJGrtnzTAFz4DPEfVhIIMgzEOCefZ31wyjTG4hyAF2rkqkKnR7Af0ktVjhvjt1WxCqo6b1fDYckf9g==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:27 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:27 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:02 -0500
Subject: [PATCH for 7.6 11/26] mm: stop allocating zero_folio with
 folio_alloc()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-11-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQ1P288CA0023.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::10) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: a5feafa9-abdc-4945-f45f-08df5bafa4d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7UBwMMbldIYimX4NL+3z5w6WYhUZNYViea1IHaX71tjZSxZUrVmtGL7k8su/cYa/dMCz7hPQHfKQqYos6V1Xfl01hikz+8TMYE28E9nR00SNdo/WwZHsthJwndfiXgm44mtjICIu+r8cEle2CvSqkEF9O7eWVhiTIgPvtn/w0BgORHQGTSoE6D3NeL2zmcS0PKwv6zOxFUXq5W+/J8KStVO+xGLK1XaUT/VeLzLpnsnJNhlfmceiCUP1e5HpiCBPxOPRjnKsiPMyrOgTKV7eqV64byOvgnSMyRwiRkq05moX1bVWnctWV1JMSkrHp5YLdJFZcda1WBD9jJp3H/ruUFBVw+0Gj4DfMDwZgWoaxzVzI/KNZBDDBgZ8BwJNEOKSaliccG8dFhnqENWO6fb7emIi3h3UsQpkdDYrKK/oahy86n1SDVcv4Pb7Zor8eG8IiEZl6ibMCpb+gIdF70T4bXpOicBWAlDculjOuQAefGaFiGapJxxDfIcFVISqnfdnpL0X8GXy2mack36JIgLpd7etR6P4DSDW9FGmXEAxOR/CwsWkUcQ4hxTOjzq2QQ+DBmXR3Z4sIpCT7nEgAXtu+fWo3eNfeVZpJ1SIU5xXUw0R8SoHsI164RPr/YkRqIviMcqvH4jQsV5BDsbLyOJ0WJ6+IQ7SiHvUbhvUaFbtjvc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Mm5wWWppUTRLNnRJb1B5UnNxVWRGWFI4V0VhcDRYUUtpSldZdmdaTUhodEZY?=
 =?utf-8?B?UTNCTmZuUTJmZERyK0JOdHI0TC9hY0xPQ2tlbVBTTFRXMXJFWjNEeGx5YWUz?=
 =?utf-8?B?L1lTdytmRldZalRETlJGeUVaZUE5RkpDd1c4bitOWGpzYVRpU1l5enlucFN5?=
 =?utf-8?B?MU1pRldzSGoxR0RjWlhkd3lQdUtIai9CKzZlSjdGVzM4OEF3SlZOSC9KU1Vt?=
 =?utf-8?B?UmN5STFOWVUrQkY1bXdPWDk4QWpjRlpYcWFSME03OGFtbnVFRStNQkFsY0dv?=
 =?utf-8?B?MGpoVzF2dmhuNU5mUnhnNUM3UzZCU05nd1FEZkNCZHBwQWVub0V5M00xN0Jk?=
 =?utf-8?B?VTNDVjBNV1YxR3M5N0NDRkc1TVgvTy83bmR2YnJJNWsreTAybU5zaUo2SGFz?=
 =?utf-8?B?eGxEV0p6WSs1Rkd1ekNxd25Za3dTSTZ5dVByc2tKdElZOUJZRjhTbEdQOFBL?=
 =?utf-8?B?N2tVSVA0RFZRKzFCaDNhY1IxTWs0TVZMUnBENjZTMksyaExDQUs0eG5WNDk4?=
 =?utf-8?B?eVRUck51bFNLSHFFdGhRT0RXZm5sczZQUThMcUtqQi92ZjdCUlA3MXJCZ29y?=
 =?utf-8?B?VnNCQXd4a2ZtTWpYOFlPL3lKZW5mNFJZZkRlZW9tRjhuWlNQelZVN3A4Tlk1?=
 =?utf-8?B?cUg3dk13a1B5Tkx6bTJtQ2VuZWt3WDRZZGJiejB3VzFzOGRXUFozNkQ0Y3px?=
 =?utf-8?B?ZFFOTTN5ak9mMFI3VEVVVDhxM3V4QlBvcStjTWtoL0tPcEpwUjBBSHVRM3JE?=
 =?utf-8?B?UWYwUDQ3OUNacEVmZVVIOXM1R0txaENMbVpUMnpDQ05JT0tFWFlpM2s0Z0FI?=
 =?utf-8?B?cmIxaDJja2JVWDBqREZVSUhFRkJxU3VFOVNLaGNuc2ZzNXhvUndrOWxlUjdt?=
 =?utf-8?B?SlNmMVdVZTVneHRWNHRrcEkzV1Y1Mll4d3RHazJkVENFZ3M3NTJUMHJVVE13?=
 =?utf-8?B?NEMrYVdQbEhGd3hpbWgyL1MyNDQ4Y21PdTZjdHpVandLakRiZ3hDdmc3MjB2?=
 =?utf-8?B?dzRHYVlPUzJMZlBydU1LRlVWZFMxRmwvZzJkVmVYMDR2a243dCtCT09YeHdZ?=
 =?utf-8?B?Y01HVG5OWjhLQnd5dzUvZVEvZmYvcnVFcEd5UlFxekVTMHRqWUFZWklVTjdO?=
 =?utf-8?B?SXVtTTcxbjhoZVBSZVBFcU1mY3pYcll5b2hqVU9ybUFJSHJ6RGRvc2N2d1No?=
 =?utf-8?B?ZTRBQmtEVm9uZW8zVkJyWHFiczJxbmFGdFRyS3J0OTNRZzBDbXZoNktqbVpn?=
 =?utf-8?B?eW9QcXo3UjlDeXNjWlhMQU90c1Rrc3BLYzE2WHowUnZSODVZVUZuYWgrWlNH?=
 =?utf-8?B?d2N2SWZmUGk3VzlUdkVsSjJGeE84Nmo0b0JrYWhKaWppL0xFWnVUVFpHS0s4?=
 =?utf-8?B?cnBQK0w3d3NlSEM1bWlrQ3ViSmNtZ21wRzJGbkQ1TjFYVElnTEY4bUwxUGN5?=
 =?utf-8?B?NXRKL3N6bXJieGdPR3hVZU1XN1dvcXZPZk5LQnRsTU5vRTBOa0FDK0x4elhU?=
 =?utf-8?B?YU9IYm83cWQ1d0hIM3lENjhGWlRSZWFMdXRjZm5VVjNSbm9CT0dMS0daK0xH?=
 =?utf-8?B?SXR1RTNNNmFZL0JNeVBVNEdVQ3RwN3I2dUJwZ3FBU2V1eUMvS3hsSWlBc0xK?=
 =?utf-8?B?dGNCN1ZhNjVPMk5RbWFORlhXVWpaQW5xTHFEZmEvQVlSU3Y0dHBrZHZTNnox?=
 =?utf-8?B?NHBDcEtVYjZpaFJMU3FSRnN2bDdsVDUyK2loWUhOeDd5Z2dWRmhyWGdUQ3pI?=
 =?utf-8?B?MEhYK2hxSXlSd0ZXUzRyNHBTM0w1SWJlbi9UcThtdnkvWkpsSXZtNExHL01j?=
 =?utf-8?B?T2VZbWVJTDVucDZycU9vTnQ1dzNOOU1mN3lkN3FzVGd2M1Q0VTlBZXV4QXRp?=
 =?utf-8?B?M3FkWVhPOUdqR1J6eXRvSkNuMDB3V0ZIVG1QZlh2b3VBN3lCTUpGVGxUNlFE?=
 =?utf-8?B?bytYU1l4M2xKcVJReFU5amVORHFJdDN6Wk1NOVkrN2tDUU1FWis5SWgvYXFx?=
 =?utf-8?B?ZkcvV0tYSVZwcXFuUytMOUpjc1poUHJZYnBOZ29penNwNUdYdlo2YlQxakRz?=
 =?utf-8?B?SGN3eVh0MjRlNmJuUVlrd2RUQXJoOFd1RmtDVGRLc1RCMjY5THZVWTcydTlh?=
 =?utf-8?B?MXBISGtVWWg0RzVYa1BlNXFMUTI0UEhYaEtQMDF1R2dkOGVDWTNaSC9nZldU?=
 =?utf-8?B?YXVSK3NjTnhtNGg4T1JRT2VId3FZWE5MdkVrNWN6cjBUQXR4a2NmWW0rNFBV?=
 =?utf-8?B?eklSOVlyUmo4aWsyS3FXVUltRllqSTVva2k1SmxSY0ZaaW9RcElCTFYxblpG?=
 =?utf-8?Q?s5mhtAHlY5bea9nqrv?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5feafa9-abdc-4945-f45f-08df5bafa4d9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:25.6088
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: taFqllQDevWCBq8BZZCwqPT0+7NflJeC2WtFqf7MKlf26HehB6ojVeaMOAzpblNX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5C70D4000F
X-Rspam-User:
X-Stat-Signature: yr59m11utqb75q7qmpq8dappgi9ze6rz
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797451423-696873
X-HE-Meta: U2FsdGVkX18d9eb2xrpvMu1wlDoiAQDnWwKYHRXYsUQgaUVDJ9CuTasTaDOrfipgwK4dJV+bEiW0Id7Mtx8gyXxsYm6U/o33KjlJNgAgTCmPENtmelZ4phSDh7l9CKVF4VUq3GV0Vv5gvuxmGdSBKGfjKMcDgJcQ8zvPBxeXhMuPCu/WRMbQJ3FKeYXcgMWBHf6Ii1VZOsUk0Aig/s3PAztjtQS7jPtS79taRC4VJhx8nBY7tBFc4b03R9y4EXEikxivtETq+MoctohVmFnOVBbMKLax+bJmpk8ivelDKhl4jG+N+bqSA7VnoOzvjxQupYZlkuMrKY6UzZvVo6SSYMX4VfchVsaMQH675M7byFIKrBRGaHzHg+s47pTsfNQlusUghz+eKnxi0Dfpl7hzEAXiDpEYYZ031RYPimdUHBQeAL82Zao23wn+bG5mjoO5LH4xe1vKiDncBHm1g6IqsNH9bo+GDPi5hhiLnF9l6GBtzMJKvO4B6el0NRd5dXsNXS9qDh04Bj3rjJrAxlbaSd8KXBh2myoN8HZaS3kAk85Dl0qfOnbl9Cn3OWTvfJaGL1gegK6FEhIeQBcT+NE9Sup2gpo6d/KXCJMrp6X9yR1Mplu87GIgv+zmvBH6+hh6ji60I0NubrWGIBs8tudGzpJoFWat7BQUBUg0j+Ao9PURdH6TbVhUC3N3XoGMsTa/5OsHcXWl58DL7vMRoQFSJL8OzeFEOfpdoHAlt3hp/BVEFydch26/n4zLlLsU5aTBLAzCKmCg7TORR9xQwby+lHH/5/2kCaas/nMaAE/el9OeCo3wooM838ytTvMRxQOR3LFZpzvhUCoUuJew8mTKKvFeQA6VIXpgZWxZBhKu13ocUUC0m+/f42NTW3eTaqPidePJU+BbXnE7yWnf01Or+Wa2sUTKMKrAzcwCuEJqoxCXsnU0gqO3hPxaopdnuTcQJte1TsqOjbIZ/y/ujca
 nWqA9WoI
 B0txYUGKY+fj+lwwUzZO+g7+u8b3RnfNkTcPTVRhZWr8KZxZF7AcYIOMEUrYw88ICWADj0NwizBI6LZPJ1hQ+UgcCS1lSWH0crp4GMhDb6YPeUqca8/aT+Dbh0FuKXgcTDw8hQfZLVDTDzx7NDdk4RqT6A3qPBQ6GGHbRTQERDK+L9Q4iw7hGL3boSrLzN6h976CX5dRFzQC5JjRPzd2sjsij8OevMnIUUDCYzK3eVi7R4MSS0KAHUcmRGxlrqA3NLvO79soeJVvkDM83ODzgl2YDbQmMDM9Kd9mXcM1ArBsukjSOzgY/czGFQX3PFl/Rt1XDQ+irdNFOfltFRsjefF/olZ487uC9ZyRhpdcDDgfu9br3Xje2yo518qQmW64kbN1dz5q8+qGo1NFnnk0JB8L2AQp0bhbSaNmM+5xZUEuSVBnp06k0dS+U4+/d6cnC/q0tiUaljKAdCA1jo1gWxiRBVPJ+HDUpkC6qn3PJ1rb6Vj+XEQ3I/n2qaxwehscSC5dBO7tgpsIZGEdHDaRrcgdEo2SYFJFlywMCMHDD76D2plLZzDoyA5zkX/MlNdev3JUqe6IQAb3lkh8jb0WwyxyFPefTh9DisHouEyh9nZMCVlaeN8sCvsdheyKUdZfhTQTOAJBxnh1oubbGUaGo7BDlsWGB9oesRozhlnps1/FlJW3/LtURzce5kf7TgW4hQXED+tiTmgvkglXwoZ9COGznBQqOHkTn9j4b6z5BLpuCHH6uYN/W5+X+pVR7/4XtXW0g67dLjSlnEuWLZK4ynDy66xnr9X49jFUSHxyCBlyrhIMnJRiyzWnZUHHft3aXb4qTJ9yeGG381oNaEUU4V2eJpYSzB3sM7o1LYR3YGZ8kPdKJ1ctv51C5EcbW4jNSlcOJdXABgt/QYjF0RI2R5iAGnH3tL6Wz8fB2Ujic1sNnrWDfJccBoWbwOeS4IvNSqnIXDugQBsRKnwkiXM3M+fcpx4oy
 Hbc0ygSg
 IdhYKx4RVIITmvkqf8FaLzvtHKQodNPVNrzw7SmrpErM/iR3ngVzNezX3ZgJIc7dhBKAkKsRkpy67609qFx8pWj+iSA9hOfQNWWC5wGwW49QoEdlTaO7c9JOsnF9ykRa1CuCGE99BswkzEwnbf7DYA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

zero_folio is not rmappable, so use alloc_pages() with HPAGE_PMD_ORDER
and convert it to folio for now.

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
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/huge_memory.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 4289a6f294792..9bb4b7bb37ef8 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -266,17 +266,17 @@ unsigned long __thp_vma_allowable_orders(struct vm_area_struct *vma,
 
 static struct folio *alloc_huge_zero_folio(void)
 {
-	struct folio *zero_folio;
+	struct page *zero_page;
 
-	zero_folio = folio_alloc((GFP_TRANSHUGE | __GFP_ZERO | __GFP_ZEROTAGS) &
-				 ~__GFP_MOVABLE,
-			HPAGE_PMD_ORDER);
-	if (!zero_folio) {
+	/* zero folio is not rmappable */
+	zero_page = alloc_pages((GFP_TRANSHUGE | __GFP_ZERO | __GFP_ZEROTAGS) &
+					~__GFP_MOVABLE,
+				HPAGE_PMD_ORDER);
+	if (!zero_page) {
 		count_vm_event(THP_ZERO_PAGE_ALLOC_FAILED);
 		return NULL;
 	}
-	folio_clear_large_rmappable(zero_folio); /* Explicitly not rmappable. */
-	return zero_folio;
+	return page_folio(zero_page);
 }
 
 #ifdef CONFIG_PERSISTENT_HUGE_ZERO_FOLIO

-- 
2.53.0


