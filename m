Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5442A606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 03:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FqGleRHm
Received: by kanga.kvack.org (Postfix)
	id 16A566B05B2; Thu, 31 Dec 2026 22:51:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1146A6B05B3; Thu, 31 Dec 2026 22:51:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1E6B6B05B4; Thu, 31 Dec 2026 22:51:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C2B106B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 22:51:00 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 214741A040C
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 03:51:00 +0000 (UTC)
X-FDA: 85606531080.28.CC5E553
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012055.outbound.protection.outlook.com [40.107.209.55])
	by imf17.hostedemail.com (Postfix) with ESMTP id 0EA8D40003
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 03:50:56 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=FqGleRHm;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf17.hostedemail.com: domain of ziy@nvidia.com designates 40.107.209.55 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798775457;
	b=ga3ZqFvQY76G7qX7y5cL2HugDHulPjmDZTm6uK08UWI1kVY43CDLj5lWrZ3jJU/OoQsGs+
	91bP2HV5axB/O0qxgsOzxlQI8yhGnlDKt2XyOVzBYZg/RDSwDApKlAW+3GZYLwNOWWrpxy
	wg3EgJgTm1lD76rwe7tcOjt1Q/jECMM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798775457;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pvpdNNG3UG0VKvZ7GacovXA2SrpD3JJ26z5ZjozPa3Y=;
	b=swFITupIYE4V1taLqUAdyjJ2GwCrgcCyOz0ElFP34lof+hfqE9ke1WVQgLkF3RFupVc0n5
	Am4C5aC0UnFX9d/s6RXxumFXw0agnWKoRnpHgAXtbGYeeSCW7mA9maGt7MzSPxBeMir1fJ
	FNFp7b/Kl3FapzBPCgem0j84kQyKaGI=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=FqGleRHm;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf17.hostedemail.com: domain of ziy@nvidia.com designates 40.107.209.55 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o4HQycduLRSO2DUK2i9uAGNsZ7EySHUQBzUEZVnJCplatx+L/0FoxiJLqug/NwwxhBLSJkooSzUg0sIjumBaYe8b7UlPC3jfCL0tn2KVwPyeqECsbKYnvA/qOm3ItWcgrvS0uAovHG1+s/U3e+YPKImbN7hwKe6jXDaLjI85cnM84lWRUxBNNBexILyHpvMZdcdFbE/J1m9jUSYXBP6ubw5j5FR59jw+R6lpVh3OXdXJ0Zi5gZo2fCFw5gropqnKQXkf79ua4snwhsVdNOfp0mhYBPbeu3xu+0DQKjHBs6hDoWzuCeUMpRC2ScgSWHA3q6BLPN8PXdtMkhekwy1/2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pvpdNNG3UG0VKvZ7GacovXA2SrpD3JJ26z5ZjozPa3Y=;
 b=p7qEcfYtXMRpg06XBPpdIiWsoNQ7MNi/IqfSTf65rxDMP84Lur2BH8HIzwQ0BTQfcshTdMtx3eut4drz2C/jXm24KQU6JphT20/y8UpIB/bM8qyAUHk922cTcE6wSV23w4qeZ5jFED/x3WwAaUKgfymOTxk8yMEMAoyaVbCUyv7WLOCJPFDDQswi8xjI+CRnUSESiyf9jcO6oUaUrLKucf0SfdDy324Qw0+if+X2/2yAXtS7RDMhmLh8yWHrMeKDFYubaCrHvDvZoprjbtgB1qlV8GI7KfKd2YP7ydoz3hiVmZNWkAIxKCF0A9rdwlSwkjCh3Y9g/CxU90gFYSp89g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pvpdNNG3UG0VKvZ7GacovXA2SrpD3JJ26z5ZjozPa3Y=;
 b=FqGleRHmP7yd51QzXk5SUZKF90BmM1Nu6VR96Av8bPRjtEe08SS+zuoo0l5u16RCKZ33SckOXyt95KxrfDb6VgHpC6wUxdeoANGiYJnLk4/JL3qO+rinIBJ1IilAmKYjoMhWJVKkSCks4ZKElGvHRhiTI67aLbeTOZdGlYpDgyrIGjk+PQxGMJX8JOfWAggzy00hXPeG+Dyw2tnRTWazAlfTpIBwb4G/SkTLl2oXd7neXvsQ7mt8DyI/dfnHwyBveSauyER0Gx2IaU+01xp9xifWNzvFJDW4N2vzqMe2nWNwCNZxORRX1FcnK2m29HHRlN8rX7PajkcLusMUL/kXWw==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS0PR12MB9040.namprd12.prod.outlook.com (2603:10b6:8:f5::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9; Fri, 1 Jan 2027 03:50:40 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%3]) with mapi id 15.21.0779.008; Fri, 1 Jan 2027
 03:50:40 +0000
From: Zi Yan <ziy@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Matthew Wilcox <willy@infradead.org>, Hugh Dickins <hughd@google.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, kvm@vger.kernel.org,
 amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org,
 nvdimm@lists.linux.dev, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 dsterba@suse.cz
Subject: Re: [PATCH for 7.6 20/26] mips/mm: use folio_maybe_mapped() in
 aliasing D-cache helpers
Date: Thu, 31 Dec 2026 22:50:36 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <E6E3A604-D643-42A4-AA3C-13C02229B374@nvidia.com>
In-Reply-To: <sashiko-outbox-276132@kernel.org>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-20-ee31b3b253a3@nvidia.com>
 <sashiko-outbox-276132@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR05CA0086.namprd05.prod.outlook.com
 (2603:10b6:208:c0::22) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS0PR12MB9040:EE_
X-MS-Office365-Filtering-Correlation-Id: 908dfa7b-976f-46e8-297e-08df67ba6734
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	0D5yiIifAF1xcdQYJLoos5hjvMisEY+06pEBmQ9boMESVndRFoZY9XRVOpaO6CSw6ZSRt402bU1E103ArjuVdTjdxTlWpa7+0wXEH/neRMhM0Xeh1z4llWlbnzABNDaMhWh7igeL2E24aYVY4YoT3tgo8dqejEh7R9rn47H5RxXUo9qdSIfACfvYcI2bca0z4UHyaS8nGhipGpwaofWXD2NKmBX5tfS9R6AmY/NzqMBlBQKAe5wtU2HRxXJbw+nqDPql/Kr1GlOTftd6konmQe8MDa3ZI4yQdil5ZL+Irtro3IwEDYdAsfLxibGq/rmFnErJ/rBQF92LBzos8EpSgjqzk+5TjAqGS4DO/ghBF0e7Fx95JoUpB0tYFiMoBtstBcQOCqZSU+1NXScWNB9UmHceCoPAt63gZgYcABjtkpY1QiLY4O6v378hCv0xy8sJ1FClQK/YeTniCu1Clj/LKjl9OLOy2IwFyJXDnmYczFpDZWu7aP3zO1xoIV7U7T0L7bFmDkq47ie4bpH253zW/mY3TtDiWg+XqxuO3jSpzaPkFylZ8MWKRghC9W84lJSvvEKKLh1B7NOGScQuDMM7m8rEpznsc4eAbwClnIUIp81Dzgk+KQhuo3HpU5j2t+E6C1Mvods0fyRgxcL0j9N7pj1+twKGprTiRYWuXE0YDGQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RzhrSThNa0RnWVE0M1ZHUmk2N1lNMEZIWUd2cjlCRUlIQUtCNXJTcXdxSzFR?=
 =?utf-8?B?ZkJxRjMwM3E0cXNNVzl3V3FmZ25RM1cyenJHemtDOWxKRWxNenhZQ2R3VFhG?=
 =?utf-8?B?UE1QK2p2ZWpsbFdaVXdZbStFL1dIeDR1RHd0d2ZPSDF2TU82bTNMT0FkM3VB?=
 =?utf-8?B?b0o5N3FQajVjU25LSUxXam9RTFd5elJlRTBVeCtnZmVWK3cxSXJMRnNVZGRj?=
 =?utf-8?B?Szc4djduK3VXKzd5Q1M0bzdFelYyNkV4eG11b3lhTkl1U0FUZ0pVbXZLQXc5?=
 =?utf-8?B?Q2lEbGVRaWQzdTM2VUFSZytjU1p0VXN3NEVjMlZxRWtQai91QnJoa29uM0F1?=
 =?utf-8?B?WXQ2UVlBdkQ1ejArc2JTcStaZDBEa3U3bWdzVzZWRUhJL29ENldFY0J2TVFn?=
 =?utf-8?B?N3dLcEt1N1JiWWpocDVqVndZQUo4N1hwRU5jRFNOYlRaNXdsMHNZV2dqOUdh?=
 =?utf-8?B?MU5lRHdaTzZQWWRtd3o1U3U5UTY0T0wxS1dsTzZrRGh5OC9nK01NWmQ4eHkr?=
 =?utf-8?B?eVpKWWlUTmQ2TG1GaUJTYy82azdjaWFYU2Y1QzFoMFo1NE92MlF0d1FNQjhL?=
 =?utf-8?B?Yk1HQXdTRjJhdW1hTHJ6ZHYzOUdabXhweVRNbStmWUkxanNJbWVhN0lCVFhU?=
 =?utf-8?B?WGpFWm84eDYwcUtIdVRXNm45N3hlZkF1Rm4vYkFUWERvSS9ucVlQNVRQb3dP?=
 =?utf-8?B?MGh0cnl0cnFsTnBhUmhiSjBkWXlRdmU3OVZmcTdyVDJwOTQwaFZBd2dOcGVh?=
 =?utf-8?B?azBFOHVadWZ5NDNrNUw4TVRTalZmZ3kwdmxDbUlhRXoyd3N6SjZrUWFkOFNB?=
 =?utf-8?B?Nkd2NTdNR2J3eEhld2ZEaW8ycU1EeDhRMjc1dHByZ3o1SlYwK3hOT0ZlSFhq?=
 =?utf-8?B?SGhJWUNOVHF5OFp2RnhyZ0NXc0NONE5NZlk5MVNrMm9laUh6U0ZzSmZ1V3Ez?=
 =?utf-8?B?ZEtDeFh5NnZ6K2VobjdIMGdUaHVFS0MrNFFsQzhLUXA2U1F1SzJNb003T25T?=
 =?utf-8?B?UHpLaS9Zbjl6TSs2VVQvbGs2S01CekR4VDNRZVZuSEFPSGRranorL1Z1S2xq?=
 =?utf-8?B?bUJZN0htOUVCcGJ0L0Z0d2ZYa0MrcXYrazI2dDR5ZkRSNXh3SVhaZk9NMUti?=
 =?utf-8?B?Q2ZhMFp1YlZnZXBnTHdRNEd6aWxiclFKRk9FbzNjMThEa3l3TXNWYTZ4Y1U2?=
 =?utf-8?B?SHhDYi9GREVlM2JwVEI2MjJkWHVKSWJHeVh1SHFlSGN3SXZkSnJ4TUh1UFhF?=
 =?utf-8?B?NTRRT2ZiU2h6OUcvRmtsWkNNcVdTNE0vZ2ZCRFB2QXBpZU5IN2pWRENkaFFU?=
 =?utf-8?B?dDlrQ3FCMjJ5MndNbS9TenBkSzFoZy9rU0lJTEVCd2dJeVVpRWg1OGR3Qm4y?=
 =?utf-8?B?ZnN6SzZXdEp0SWlRN29tQzEwbmJNMHNKRDNQWEZ6bWZIb0tOT3dXSG5zUGU1?=
 =?utf-8?B?aU5nQlF6SkIzbTFIWnZGOEw2elQvWmF2N3FGa2pXU2RyeERodUJJNnZuT1Z3?=
 =?utf-8?B?cjBTYzJvdjVEU29SME4rZWdjRUZlazNMTExaWktTcHJFaElvZm9JNDVzMXYx?=
 =?utf-8?B?L29KdHhKY2ZhaWxEbzl0K2s2TmUxWHlVQThRZzFlMnl4RG9WM3laWGdpQm50?=
 =?utf-8?B?QlN5QTlPR0VVYmtDSUZ4UFhLTlI4RmlGdXpmYnpSQVMrOU1iaVkvQ1Byb2Nh?=
 =?utf-8?B?MUJTNW9yVUZzc1dJekZZQy9TVjl4K2hDakdjaGUwSU13M0lEV0IvQVJBNmtU?=
 =?utf-8?B?QzJ1Nm1GZ1hoTjNpT3ZMc3JGbEl5dElCRlJ6K0Y5bjl1VTZ2aktidTV5NkpY?=
 =?utf-8?B?cXdDN21lS0tFSmYyL3pHbjU2VEx2VGFSeUpvS0VEemdiNmpZc2x3WHVaQ2Nz?=
 =?utf-8?B?R3FhYXZFb3MwSU02Z0haRTRBbFk3aDBzWVZGa2lHcE9GT3NkQTUrZ0xRc2o4?=
 =?utf-8?B?OE9KeUFDYXdYTHI3T2hiV2RDTlRWRE1pS0o5QlBKTSsxbm5KWkdKb0xWSW9w?=
 =?utf-8?B?aXBLQzVXeG1aRXkyRWNvNjcvSTA3MEJ3R2c1eVIrb2l4QTYraGkwejdYM2tU?=
 =?utf-8?B?bDZsTzkybUtYdzZtcFhTNlQwVlNxMXRhM2lEb3ZGSTU3ZDlTRzMxVWtPOThR?=
 =?utf-8?B?WHA4dUFleENVcFFLbnJwaGpSdjJnR3MvQ1R4Tm41b2dab2JTbktJaG9CSXc1?=
 =?utf-8?B?L2tWMGwrdkloR09wTkI1akZGcnBUWVZiaHBrRi9tRmVoeTVjbTZFL3l5L0JW?=
 =?utf-8?B?b29xRkVOdWxYZHkzR21jN1JFL1Vwa1Y5NlR0N29UdEFYSFdnV1NGVzhqL08w?=
 =?utf-8?Q?y+KlkhLWVz3f6XijsD?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 908dfa7b-976f-46e8-297e-08df67ba6734
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 03:50:40.4534
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TVC9UoA7Jg8+FGxl2n18FY5+yuevPntUFJTzzGkAme0qVOq8kKIcPc1TbatsM4Uq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9040
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0EA8D40003
X-Rspam-User:
X-Stat-Signature: minsdcdbrgiqxou5tqb4r6bu1cq1pc4s
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798775456-508926
X-HE-Meta: U2FsdGVkX1/AyQSkhrHebaRPxatORYNRyZ9Bp4DuEHQsCRUb9WgK7QA2texh9qYSHzc1fO1L3/i5ts5c2hBA5QIiXdj/DSCEQgjtERelV8yuoQRz5J6sBPt99gbOF1/bLlpu/HymaDKIQIJc2pRDRzDXraGmQhCb7YxsVM3+XliTM4PFTzJ80tJp4jxQuX27ExnNdeLgn6Jw7t2q3WD4N0WYLdzoINqP1chUHkBZNUTJecDISqPbWO2xHaVd9fI+zDzhdU4uNbhJclopvaWi8lq3nGcD8cLqIhVoNQ6Jj3A+PJgY+JPOmeyv+xb2fv0wYSwIPXMLX+jStuHoxVb/6Zz30CN7ORuDeuM0IcUDF2OZ4aDcBI3m53dYcHAqoPA5ZQ+ObgTqBaCHbMwgsEsNAjMxHOLnmXdmXUu/m/xGwkH1XzYjhzZs1wYIOPw4aX0zNkq+PJ9YeGcyZAQoq5NoQVowxKbzacsdfK3VLwx/IM3lVzyVhera1rnO3KmsZogsSKPCpSyNYdX2MZ30trkRJItsOjMa3S/fpieSBHFuNmyf5wX6faHmkv3ICPp9QUKKpb+MTj8wytlnyhVwA0YkAu2NG+saZV3siULyzYW8BO9sQjiEIMWTX+N/lDjvLiQLj39epsCoYdd1F/4pJOu9YS34L/xdYb5g9amKqU1fMIGFRwo3EYk1wtUsyrN5Uek8iUUOJHNOQ6cyTzM758j6g21J2vzUsNebWgIaU1nrfcAmCe1c45R5Tgnth7H6iF4wzTWDspPlIb5A5nCs+AbWRJutmVKozDRVR+ZTGAboj0FkUtB/m1PkoUhPE7vaZIDsVsthm4wTjtdjtZKPfVmMByc5cPnhsEGEbghkGce3vEdJwRkSfKB807EvkFthSViXu8MxcwQ1pQQ05sABu+zaT8kF588tiITfFZ+OjeCtT82X+NOVlH6AjnuNnWBO/HYr+xbk102nXV9F/U4J8Gr
 HSMninxn
 W5acR83WjjxG//UWjQUi+7XanUb6eYrJGPQEfjj1fdSpX9SE4esv+Je7c1CJJ1+mpWc8UjPtiMgnoiQE/W+Dn+IDOBvMX2J9PswHPDBWwQogrXzFUvmDPVFEnNK6plZRp3izHq6SejedAVQ11xbxldbJmCC3Oj0QQP7WGXfzLLOvKUKoi15ppUvBzm8fBtBbS0mz1hJH6ThICjHbnjaRoV6TbYQ264Ps5CKXCQL/oInuTfOK9Q7wVIGCTQdCurisrlUicAUWE0S3yTbspGPrzeBskJkn1u2dnp2SCtZjW2abuqbVTAVGV/F9sYB8v/k3kifqygSe2ql07dTzKzHsWeRbZMAXzBbn/yzPouDDPopSzFzEkKa0iGSysg8Wbu0w8EeVwEN19CjPcIgkey++hxdQj8EQKzr5GRkalmgFeUEEHrGRc15TxfGb+M9+FJZolcRTRnIXBx+/KtzNii4I6vX0m8sdpo2nxGOgpbYeICgb2gZJFKwIfsD/6N7Itxtd+STd+lqzDb5Kib9Cct718+4iJqx8Exf6zpgCjNOhvkl+cNgeuVJsIJXss8DjQaJbHougqKwL/sgKC+hMdJN6rYa1wlEXjb57fxcq3JhlSUwxG718fBS9A7Pi9xWkdHHCcSpqwl3h9w4keqkmPYB1l7WiuE6RkenMKDx7mLVdpHm+3Sq23lt3Cpur1G4qgykQCu1EKc/5Hm3UZw7N/osGej1jtU9q7izT9MuM3dQDZaxA/Y/mypzlDeU72blc0PoHvXqWFGGYLM5b5ATIyGklx3wrb1lcK/6oZ2i31TWS9Zm35r7cuOTccDmYDz52QI0m0Rgkz2OU7Fl/wIEd5JEa7EeRstPWzKaKXg7G4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17 Dec 2026, at 15:07, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mips/mm: unconditional flush_dcache_page() in
>   copy_user_highpage()
> - [Medium] mips/mm: folio_maybe_mapped() demotes zero pages to wired-TLB
>   kmap_coherent()
> --
>
> commit c2973139b4fb6b6a9db3bfb7356b91e582286b3b
> Author: Zi Yan <ziy@nvidia.com>
>
> mips/mm: use folio_maybe_mapped() in aliasing D-cache helpers
>
> This commit switches the MIPS aliasing D-cache helpers from
> folio_mapped() to folio_maybe_mapped() to handle user-mapped pages
> without PG_folio, and adds a flush_dcache_page() call in
> copy_user_highpage() for untracked non-zero source pages.
>
>> diff --git a/arch/mips/mm/c-r4k.c b/arch/mips/mm/c-r4k.c
>> index d8aadd3dc057e..6eca9260bf4b8 100644
>> --- a/arch/mips/mm/c-r4k.c
>> +++ b/arch/mips/mm/c-r4k.c
>> @@ -574,7 +574,7 @@ static inline void local_r4k_flush_cache_page(void *=
args)
>>  		 * another ASID than the current one.
>>  		 */
>>  		map_coherent =3D (cpu_has_dc_aliases &&
>> -				folio_mapped(folio) &&
>> +				folio_maybe_mapped(folio) &&
>>  				!folio_test_dcache_dirty(folio));
>>  		if (map_coherent)
>>  			vaddr =3D kmap_coherent(page, addr);
>
> [Severity: Medium]
> Does switching to folio_maybe_mapped() force zero pages onto the slow
> kmap_coherent() path?
>
> empty_zero_page and huge_zero_folio have neither PG_folio nor PG_hugetlb
> and keep PG_dcache_dirty clear, so folio_maybe_mapped() returns true for
> them even though they are read-only and never dirtied via a user alias.
>
> On a first write fault to a read-faulted zero page, wp_page_copy() calls
> flush_cache_page(), which now runs kmap_coherent() and kunmap_coherent()
> on remote CPUs (two IRQ-disable sections and two wired TLB writes)
> instead of kmap_atomic().
>
> The same regression affects copy_user_highpage() (which checks
> is_zero_pfn() before flush_dcache_page() but not before kmap_coherent())
> and copy_from_user_page().  Excluding zero pages before choosing
> kmap_coherent() would keep them on the fast path.

Ack. Will fix it by excluding zero pages.


>
> [ ... ]
>
>> diff --git a/arch/mips/mm/init.c b/arch/mips/mm/init.c
>> index 352718e43f697..6fe5f893cd96c 100644
>> --- a/arch/mips/mm/init.c
>> +++ b/arch/mips/mm/init.c
>> @@ -163,9 +163,19 @@ void copy_user_highpage(struct page *to, struct pag=
e *from,
>>  	struct folio *src =3D page_folio(from);
>>  	void *vfrom, *vto;
>>
>> +	/*
>> +	 * Untracked pages may have been written via their kernel alias and
>> +	 * never mapped into userspace; flush the kernel alias before reading
>> +	 * through kmap_coherent().
>> +	 */
>> +	if (cpu_has_dc_aliases && !folio_test_rmappable(src) &&
>> +	    !folio_test_hugetlb(src) && !folio_test_dcache_dirty(src) &&
>> +	    !is_zero_pfn(page_to_pfn(from)))
>> +		flush_dcache_page(from);
>> +
>>  	vto =3D kmap_atomic(to);
>>  	if (cpu_has_dc_aliases &&
>> -	    folio_mapped(src) && !folio_test_dcache_dirty(src)) {
>> +	    folio_maybe_mapped(src) && !folio_test_dcache_dirty(src)) {
>>  		vfrom =3D kmap_coherent(from, vaddr);
>>  		copy_page(vto, vfrom);
>>  		kunmap_coherent();
>
> [Severity: Medium]
> Can this unconditional flush_dcache_page() trigger unnecessary full-page
> flushes and broadcast SMP IPIs on CoW faults?
>
> Because highmem_init() disables highmem whenever cpu_has_dc_aliases is
> true, page_address(from) is always valid here, yet neither
> flush_dcache_page(from) nor kmap_coherent(from, vaddr) checks
> pages_do_alias((unsigned long)page_address(from), vaddr).
>
> During a preemptible do_cow_fault() on an untracked page,
> flush_dcache_page() reaches r4k_flush_data_cache_page() with
> !in_atomic().  On non-CM SMP R4K systems this broadcasts synchronous IPIs
> via r4k_on_each_cpu() and evicts the page right before copy_page().
>
> Because __flush_dcache_folio_pages() leaves PG_dcache_dirty clear when
> folio_flush_mapping() is NULL or mapped, every subsequent CoW fault on
> the same shared page repeats the flush and broadcast IPI.  Guarding both
> paths with pages_do_alias() would avoid this when the colours match.

Ack. Will fix it like Sashiko suggested.

>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_f=
olio-v1-0-ee31b3b253a3@nvidia.com?part=3D20


Best Regards,
Yan, Zi

