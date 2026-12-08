Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A003E606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bPD0F978
Received: by kanga.kvack.org (Postfix)
	id 7F3A06B05B7; Tue,  8 Dec 2026 04:09:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A4B06B05B8; Tue,  8 Dec 2026 04:09:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66B6D6B05B9; Tue,  8 Dec 2026 04:09:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3D2EC6B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:09:37 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D775B1C45EC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:09:36 +0000 (UTC)
X-FDA: 85520242752.01.60CBB0E
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011012.outbound.protection.outlook.com [52.101.57.12])
	by imf14.hostedemail.com (Postfix) with ESMTP id DB154100015
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:09:33 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=bPD0F978;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf14.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.57.12 as permitted sender) smtp.mailfrom=balbirs@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796720974;
	b=ZMB4EogT1x5c3DyaJPYH7tSiZtGCJM3xzdqfSRHB1GXWOgnkjcVsavCP5JtSryB5tWGz2G
	asWtHlCfjFsFFqzW5NnvK9Azdp8JkLrt8I9/oLaHW0N5JWq80O19b+UsUe26rD1TwVHARU
	Ovj6e3lFpDjs9OqrR4aiVFsuiDWda1Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796720974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E2Q07+RcN92u+b5+1xr+988cZ6DN5sO8mz6xsxGreoQ=;
	b=U4CU2R6SB9K9z6VwJ521buYOdPv0+GYJNvr9V7AyzPbAnpkU/Mbc+eD5yGtTUvBPTa2APn
	cxwTSqvOKb2InBZvBCABiTPIma1oBnIttdLLjca1v1pypVnLQiIk+Qkj4sKebWUViIvjPl
	8jOvHp7hQ5g6KYGxMUtX2jNd2RHsQv4=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=bPD0F978;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf14.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.57.12 as permitted sender) smtp.mailfrom=balbirs@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R5J2MeOt1Qm7DEKoMHw9FaeicQDpreDGGKUuWrfzTYX/Na6sAEmZLrgw0y6XgZCocJO1jeA6ReuVboxps0yum5YLZSd8j3+EK4YUs9TvJfjNyWbFwvB0tXhRIildwbpQV3fJPp8AdPwlrKHNS4SJ82OTUgXDr4pNldx5W9ZQkgY/n0HDX7ogTimVIce81wQJYg7fCzU/I83x6JDE7lY01chnOKaWahg/TbTUqo0Y4f5Jp1LYMHiXb9tmTt3qdNXljbZyrAVcOLLfE47v9Yjy1GsEdCIiO6ZQG8o4HyKaNsvuJxhGstQKnoNzwYJPO0p/VDFk/wyIH15DXEW4mls6GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E2Q07+RcN92u+b5+1xr+988cZ6DN5sO8mz6xsxGreoQ=;
 b=iUdaImPHZuGpwqVHTDnDUTONRalwO4lvZyLvyZs5yVEl7OhP4C/Q5rN5YgBKcgfPSJGj5/HrCK9xO2tuVGFg3BZhUvhbt28A114ZqggFXNWEB+FMRTAvZyxkoRf+x6ENpdewKCAltcrytdiwGRZaUe7FFx7oqXuAh7L5bb9Z5ruw2rB2hS9/QfcgTTh2DDHEmipeh5hq0SqhQttgOw6FSAP0c9ioTMVoUoXwmoY+pebo/lZt8wKkixsIkMYyEB7JTNlqE+4SyzM2cZhADbdjDHP+X7T1QJgzwnaTFOeOFvhrlp7KXoDuPGeLlQ+9wrn2e0elBlAwaOOwBd6IHmgWWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E2Q07+RcN92u+b5+1xr+988cZ6DN5sO8mz6xsxGreoQ=;
 b=bPD0F978B9yr8e2DCGA113NQsCewGfUru7KLAIECruh3Hoz7yQOKcAaKUkZsA4tIONQNDfxSSIn9UX+oQnp+bFsFfBAXGRXroWe1Qz4X9J0UYs/VjqPizIJY04gZL2z9yIYf12yXduMKnrox1JWo7SKpjWdTvC6DPz7MWUaxFPALOB7rusn1TjYUL3BC6xlmTUqi6fJlXH4ztVkwQ25idiJP9UHcV6qIZDRnShmVzIt0CYKY7dqQlJL1GvY5Qotfb0uMpMrmcSuqlu9SOxp9dyX2g6XNQ4GZglxtbu4pn4zw6MFn0QQM7E0oydRYxOuTdxz+T/khNJBq3sV8jypD3Q==
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by DS7PR12MB8275.namprd12.prod.outlook.com (2603:10b6:8:ec::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 09:09:27 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:09:26 +0000
Message-ID: <8e256644-22b3-4fbb-bdc5-62cccd23bc64@nvidia.com>
Date: Tue, 8 Dec 2026 20:09:16 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/10] mm/migrate: do not clear device private entry in
 set_pmd_migration_entry()
To: Zi Yan <ziy@nvidia.com>, David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Alistair Popple <apopple@nvidia.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
 <20261207-anon_vma_uaf_fix-v3-1-1f2bc85c5583@nvidia.com>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-1-1f2bc85c5583@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MEWP282CA0023.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1e2::11) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|DS7PR12MB8275:EE_
X-MS-Office365-Filtering-Correlation-Id: c0e56997-d57f-4482-aa24-08df550af571
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|18002099003|22082099003|921020|10067099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	HkPbqNC5s1MNgD2CZ6nFS8StBzXr9QGDB6PaW4gUmbBFcr8jAnM5oRFrQnX2Hj3Dc1WH0xZz6DkwWaELTMlW5PCUo2mByWjALf9FYCrdCO87ttEgCr/mMPPzqzMnHgRKZprPQAazJQ1vliUCZZ3n/4k55dCFFGIBxlXUHns4OLs3svenm1rPpE98PvEfLIOVroZEhWmUSJf39gUzEIdCId1a1eiNQSIs4wsqnjLoKKnAzpPpFUSW79QHbvJDw9Clg2yqL+LhzbIr5isHznC2by/z0ogMWA93ZVDIoZ8SA02PW7ZDBGsqHnwzWww8XwUlYflyj1fktmX5OL6RFFetRycTxVRd/AJK6f1gJcDEvlUBTCw72OEef8T3eLAi+aJ+MBkdqVEBUN/0WBZVvmBrJbejOrOuECwhJDZ6f/ntx5R56NUU6QDZ9TNlbXlVQmgTY6THYMy9zArxVh+7oUdWPgNQMjjGeY1ahvAJj9sau5rLvYQm7YRykCgx+skxWlUEMv4ukCCCY/1znjxFE5Wf2gaEvWJm3NVzsH3iPKnPiaA4LQbtSjDKfWuzOBL9KFheUUdyHe9X7LkHBKZmHeCZ3xG1+B+yC180oW2Ipm3j/1WdEd6SqgSr0Q/uwqfk1oqYTBAiqUrtGF6G5wjaWFVqWZexKTTPZ3Jye+qL/Xw8Ptxt0v6VTX2Hykhht8itSAgpeeUzQPF/W5KO5d75AsvCZg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(18002099003)(22082099003)(921020)(10067099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M0c0ZmFQNEpFN1RKU25uS1VzanZzcjRLczVCVDZoVHBGYk5QR25VSkVhUzFs?=
 =?utf-8?B?R3VPMnBTUENwV1RzOVFoc242ajYvNzZKYUtHeVdHQjB1bWsveWxWMzMyMW1D?=
 =?utf-8?B?YVplMzBDenZ0ZFY3Z3VnY1pUNzlORm96U0R3dnk1NXZ5SExMN2dYYnFxcHNE?=
 =?utf-8?B?SjVORU5xQklmcVl6cFdHbVR6QUF4dHMrVVlZZ0tFdHlvUFNRSGNzeEtNaERF?=
 =?utf-8?B?YUFzMlIrMWJkZFZrMVJhRGpMNHFiRTFGR1lQNk96MlNxc3VmMTA2Zk9vU2Vp?=
 =?utf-8?B?Z2dkVG8xcXZXckhuMnUrZnhRcGZMRzVXZVp1RjZwVy81eWo5ejdEUTJMMkQ4?=
 =?utf-8?B?RkRnZkR2aWlERDFHdUl4NUZldC8zQ24rUWRicnVkUEszQlVxQk5QWWEraWRr?=
 =?utf-8?B?ditiWFIxVkFjbDJwRDVkUG4rM0RialAyeUVGRi9xRDVwNTY1b0dQdjNNbG5G?=
 =?utf-8?B?SEVlbFEzVFE0NEpsVkhiR2JwaUpHZzNNNzJRbXEwK1BJV2tycnA0Q05abkgr?=
 =?utf-8?B?MFN2MFpFTXdTSnkxV1krMXZpcXBJVFZRZnZSTnphcTBzNFRVTmpxalR4bEJj?=
 =?utf-8?B?bFJkQ2cvVUFEQ2NKUDRHNng2L2ludi94bm5yV2xVRmNKYWl0bDVvVWppcGZG?=
 =?utf-8?B?TVgwSGRTdWc3WVVjWVVNSmsxYjJlQnhXTDYrRlpIZjYvOXkybHFuSTFZL0h0?=
 =?utf-8?B?dnVUQzgzNFFObGxHb2NTSytJMEJ2VWM2Rm8rUGxIK1pCOXlMbVZodk1iblda?=
 =?utf-8?B?V0FHa0djM1hmRkpES3RZMy9MMGVrSzlQZUJKUDRiUzNlZmk4WGtXbHVZQ0ZE?=
 =?utf-8?B?a1o5cllMeG1iTjhpQVJ4dDBBYXkzOFRXZWR0RVpEaHlyR3hSbi9GU0JBdkda?=
 =?utf-8?B?RVV6MFFJMngyRnk5WGl2QmdqK1V4ejJZTFpWREp6TklKQllzU1F4eVR0Ui9a?=
 =?utf-8?B?WGk5Y1d5cXZkck1ReVFoYXdldjN3anBQcGpPby84QVovcTFDd2ZSa05mR24v?=
 =?utf-8?B?WDMvV3EvWUtmTHpibGwxdW9HQTYrT1BQYW51MU9VSFRRK0tCMTZzajkzWDc4?=
 =?utf-8?B?OXVhSTNXRkVVa1hLUGtxZHFGVVc4WVZZY0VMRnNEOTFYcEVMRjBvaFhpZ0Nk?=
 =?utf-8?B?c0haMTlPK1dNRGpNeDQ2bzZrWjRRc3FuQWhVeVU0TVRUM09GNUFYSy9YOStl?=
 =?utf-8?B?anhaM0dJL01mdmY4bU9zWDkweWxVSjdOUWI2T3Q5M2FDbjNmd1F4QWxKUjlV?=
 =?utf-8?B?RnU2ZU1ZZkgvT0VtekZZTkFrRHBNMzJyTXlMcWRnZUMzZDVVZWdLU1FoU045?=
 =?utf-8?B?Mm16VFdIdnZWOUFaS3YwMlgvZVJMNVNyNHFyVS9KM081OUhFTXBaM1FSYmFq?=
 =?utf-8?B?L2dWbGwzb3BLWUZxYUFFUHA5cnc1eVUxNEw2QjJKRU5IbzlKT0pRWWZhbThK?=
 =?utf-8?B?NzVwMEFpeUJMUE9nakhVT3ljeVdpUnFFNnp5eDlzZmlRSExPRGNxR0djNERa?=
 =?utf-8?B?MURxQXhIQWVXNEVBR0ZrSmlYL3krdlU1ODdjV29kM1l2L2hJdmxRczYyUnZ4?=
 =?utf-8?B?TU1pWEc5SVBvYnJjc3ZOTFV4WmR0OE1pbmtFS1F5Skw4RllGZTFuM1Y5THRN?=
 =?utf-8?B?TkQ0WUFJWU0yRzJmTHVLb2dCdWk1bTRWL2pYc0VNNnQwZmdRYzloTi9RSjdv?=
 =?utf-8?B?MnFsem1uOFR3VWE0V0Q4OHRLcTBGQm5nK3VwM2xtMm5kSW5KbWc5cG85SzFa?=
 =?utf-8?B?MFRJVm1UTk9rR1NWNjJNcUJsTkhnWU5CQXVPVXlqa2RudnJjREZSRXZkQkpa?=
 =?utf-8?B?WWdlc3dxTFd3UTBkNXhqWUI3NzNYTmF1QlNKbndYOW9JTmhvMElnZEQwbW92?=
 =?utf-8?B?aEQ4SGZ5bzVSR2pqbFp5RkhHazZ2d0FJblJ6SFo4R0I1QURyY1JMUEVnY3Zu?=
 =?utf-8?B?TnB2QUZMWVY1VVNXMXpIZXNWNXN4c0hDQ1FVUWt6ajdrSXdnK0NsdGRwWEE2?=
 =?utf-8?B?K2NnODBpMCsrN1pFZjNyeHk3VU05TnE4QVdHaHBSMnZHcnlmeVNRenhXOXJD?=
 =?utf-8?B?UWNhWGN5ZWJsSlNmZk9KaTViSGdlUzJIdGRCbkFxTlFkR25KTFh4cDRra0Ro?=
 =?utf-8?B?YW1hN0dnZ0UwS3M0L2tDaGl2V1J3VCt2eWFUVnR3K2syaHdCYU1RYmF1cWJu?=
 =?utf-8?B?OVNqeHJCRWthOHYxMzRsMVJxTjQrM0R4RmF6aGhIdWVlak12NFRydUxCdU5N?=
 =?utf-8?B?aGtjTjhmNlA4bHRmeVFqSWxyWlVvRkZ4Wm9WdXdIVExKNEptV3BDS1hvK0VJ?=
 =?utf-8?B?QXNrbE0xSkw1Nit4RjVTdU9hbi9JQ2Z4OHVrREcvUjVlMTkyMnJqdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0e56997-d57f-4482-aa24-08df550af571
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:09:26.8712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /mnQBWdN7jueu+kC/TmHMWRKQLlIICWsFjN8mQb6xUIhjAD4PsExUsmJRbxrAa4wLzby4GSALRSOjsUDknjLaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8275
X-Stat-Signature: 4zm3q1bidmo514mzqe6sc5m1geyoac44
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DB154100015
X-Rspamd-Server: rspam07
X-HE-Tag: 1796720973-611431
X-HE-Meta: U2FsdGVkX18wxlGm55cX2YlEvHF8JHeLzOYKMEz/CdQNKOX8CK05Y1iFKkWkw2HUbgqUgsQ9+M7QZYMETM6hole4EhrPSJ9UwhJM+7ydFRpG/4GVeQepDYzOXHzeTRxbjRxYqsQ/Cj8ycE1OXY/I3huecScWot3saygtohC1y+qFvV47nztq+DUSSpOFP/9oMfUl6z+b6kdsaifUI3Wel1WMku/lqZEJ4Mt85RUkFRH2jOvrPJa9MMoEmonng7AT14osj1MGnMDpycwVe+kOpojDW1lM2/horocuwIPmelVk1iDgrenkG45nGrT3MJoMc4Ur3KkFSjexjKBvOE9scMRdY+B6TXixBQsAebUDgbhutWm8EkED1t5ywqiG3+L9hUG7zhjXH1hxG1Tnsf6baPgjtufm0SqoV2jYS56JmpbZN572exrn3KBTA5IPFraTuYKITlQK0MNfdPbjczoUZv6IAhatNTk3RT0UGPistXFfvGCYq3IpcpgwiyIex8Lk9Jg4nNHIkrovqX45PlYJs+kgYyh5WFYESW3fplEcy1/sHOaBxEn8uuTX4ouanU38IY+3wVBESNY5hbB95AOnwTpfnT73CwygdebLyQDUIYElzZeuc9xaGUD222CMISV7MK6e1EAq45e+OY8+UjdIHv3AUXt4vaKEAckI53G2zRMWqZV/SRXMripPqP1gpRFu1YqRicbRo48gJGpAPWaAKM5WxJyQiPVBAx+UX/RR2eqZTSGsvewRI1gRQ1u+/soescE/noQgagzMzo3GPcXISZxSSIa0UfFS9THQrcWp9Rvs45IGwyTxH/nBszLVQLcf/wO6g9mjq0oBTpxnnP9V0dzaMIG0wt1d4vpoVIbrqvtMtxcTkjYsaSgtbamzaIt6n+/xbeb9ZE9mwrdaEIHVuj7fQkfh7Zf2YDuAcyrMtl8bqKpYw4m9YqPPJICHPl1iD80I8PQ7Wr2hr0Q0xuI
 v3I/4OnQ
 iFo/z8hPYa37bPYOCDpFGCsXBjblAbqO6wiWT14k5+ugk8aGffpUSyvuEwmNxH0bcbE6PFF5zlJGaCluI/YP5NKr76JPFi0TCQcWnJIQ5l2kE5nZNd8sAlANcPiGxxbfPKKtumMIf/3Ozb4rD1yI1E7PWq++B8SGs9PkD1HNRsytvHDjfFRKDIAZaLDGyMrCvK0nBcqdVAdMzrIL/IlIjaXIqp7MiYqDDHJ/wRSuIb3PTvHw4VcD7MniJmdCQy929nFUbWfboiptc7vpwc78AHhSjnd9KItXc9dC0mbm2ZVWLEeQBoRyzOCOrchELVLnMRDT2NbTb0X5wB7HrhQJmwVHs0wy/Hc00Z/SkhoOBcvVgMTCwAJSRtpRZUMySf/AhX7OC40UK37rv8V3xCbQUs1Bt0as/rdVch+j/UASm4VlXN7eq3VmtBelJDNtxqdrMQr//FXLn/26o435rH+YtCoUHHtD1+FPNhTVx//gMScipg+35GFn2NKBsz+rD7tDGNmqjMOv/azzBQ/jfPCtOioRKJ/SUXIp3UqvcOoY3ZoFhDI3OVKX7olSpzJ6VoKe6k66oL2Ys1bdSWyEweOcuNjQpU/lAzfhzmED5FYmPWic/mQIw7C6uMmyY9Yh/ynzLpDLuybziNxioVMg22aaq61YTcTg97Vdn0MUQ7W8AqsKHsNnOO/2djvan7QYYGuTalYfvE/OVrByINRqZTT7U5KAdZGr/VuELUriGU5rSI4Z9TZTKwAcyNREATp29caNMqPmhjYCjWuFO8dH7E/2ZnxJcezCXNlUGy04ytb/hq2tXUGWlhrW3oMKPCzQukzquhflYh//uCt5/TzmTos44YCveCayK4xj/HLLz1dL6dZJ1+hh3ZljjHm5HKaOzA+Qez0lz0dyfxGAT4DL9uJ+6J9OECV+aFY/UHifoK2e+o3GU3XyDVtkTIwzxLX5674s0EW9+HDz0cAem9f6uma1J5+8b9Tw+
 VeCI1OMM
 7ZHCcl+pyDTMH2TXCt/O+tDWMSqXiswe6VZPN569C3Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 8:38 AM, Zi Yan wrote:
> A device private entry is never followed by GUP-fast, so there is no need
> to clear the entry to avoid it. Furthermore, clearing the entry creates a
> none PMD and a concurrent zap or mremap skips it. set_pmd_migration_entry()
> might not hold a VMA lock nor a mmap lock. As a result:
> 
> 1. When racing with munmap(), a "bad pmd" can appear, deposited page table
>    can be lost, and RSS stats can be off.
> 2. When racing with mremap(), the PMD is not moved, so the new address
>    faults and sees zeros instead of the original data.
> 
> Fix it by not clearing device private entry.
> 
> Fixes: 65edfda6f3f2e ("mm/rmap: extend rmap and migration support device-private entries")
> Cc: stable@vger.kernel.org
> To: David Hildenbrand <david@kernel.org>
> To: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Nico Pache <nico.pache@linux.dev>
> Cc: Ryan Roberts <ryan.roberts@arm.com>
> Cc: Dev Jain <dev.jain@arm.com>
> Cc: Barry Song <baohua@kernel.org>
> Cc: Lance Yang <lance.yang@linux.dev>
> Cc: Usama Arif <usama.arif@linux.dev>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Balbir Singh <balbirs@nvidia.com>
> Cc: Alistair Popple <apopple@nvidia.com>
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> ---
>  mm/huge_memory.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 6305b4e2a6b68..91f3c7e7a044a 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -5223,7 +5223,12 @@ int set_pmd_migration_entry(struct page_vma_mapped_walk *pvmw,
>  	} else {
>  		softleaf_t old_entry;
>  
> -		pmdval = pmdp_huge_get_and_clear(vma->vm_mm, address, pvmw->pmd);
> +		/*
> +		 * The device private entry stays as is since GUP-fast
> +		 * never follows it and folio_try_share_anon_rmap_pmd()
> +		 * below never fails for it.
> +		 */
> +		pmdval = pmdp_get(pvmw->pmd);
>  		old_entry = softleaf_from_pmd(pmdval);
>  
>  		writable = softleaf_is_device_private_write(old_entry);
> 


Acked-by: Balbir SIngh <balbirs@nvidia.com>

