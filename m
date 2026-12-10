Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D720606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 22:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R69ZAuB1
Received: by kanga.kvack.org (Postfix)
	id 5B9266B09A1; Thu, 10 Dec 2026 17:02:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56A1C6B09A3; Thu, 10 Dec 2026 17:02:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 458486B09A4; Thu, 10 Dec 2026 17:02:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 19F586B09A1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:02:54 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B504C40563
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:02:53 +0000 (UTC)
X-FDA: 85529449026.07.77495F3
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010047.outbound.protection.outlook.com [52.101.85.47])
	by imf04.hostedemail.com (Postfix) with ESMTP id BAAFC40006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:02:50 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=R69ZAuB1;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf04.hostedemail.com: domain of fenghuay@nvidia.com designates 52.101.85.47 as permitted sender) smtp.mailfrom=fenghuay@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796940171;
	b=i0FkZ49/zPfiWHOIQQGIsX4rR6aNn3MolE1uybrTE0qFocuLuuZAEHs/5EZ/1tbFo8PQaC
	gFrtnC/SeSNVCABkBKy8c1SpMVbUjq9oWwE7CZEKJQBQMFWK8BghQSiKche6xB5V7RVHz0
	7jEJ968uHp6DcmZkEyFIfZyUinhgCHw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796940171;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v/fjUq8lMGsLwTfxGgPfKJdIIdysb4+wa/QJt0WpOlQ=;
	b=Z3jdtUkBmEeMLTCw5vDajWk5VEl/RZUm0J3tVONkKyHT+5JFwpOavgR5sJtW+eCNrPgfSg
	2UJZ6WSk4tfE8NvL810XBhnQvfVK63pXSGRoJpq4+WpLjLngo5De6lLKrU744eAx6Nppa4
	j+IMhE1tTr9aOVdYdrj7LBC7Odq5GUc=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=R69ZAuB1;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf04.hostedemail.com: domain of fenghuay@nvidia.com designates 52.101.85.47 as permitted sender) smtp.mailfrom=fenghuay@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rvCuX8OpyJSdtcAwW3EDHUhNYhyn/SkGZaURj8sTm9JLfmO4rNf9aNOanasXV/uA+tHI3598hV9OY0qq0VFyRNEKS+nX8FZkas9jcwwR4H2Ev8FDmd8+ZNhHwQh7HoAH/dItLu2cHMy10VFzb2zI+em2rCg8frBCkGR1aLwdu4Y/qicsQ2G9ri7qak9zIHkOwjy8ix7TSJqA7WbTJER6tKRAiyN/4ETs3BR5Y4WuFFjupUUtL+0ekMdisePmxSAeYpn9z47g1lqmKGlYpMrHZIEjyi3EunPGcjwHJmHOAQEN5dNMfKqs4TcqFEB7Y7n20AX3LRAOUcqmNcbQDGG26Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v/fjUq8lMGsLwTfxGgPfKJdIIdysb4+wa/QJt0WpOlQ=;
 b=RmGHRz7lKww/YauN/nbO4hbd2Enje4kYTGEkKpNaRCztjlYMh7zb2cBemkCSnt5uo8u9XuzVjU8eiIa2BHBsxYgCQPxDTA8um2h5s9kUb5xkqPpjegRZ5trof70cB5ODmCbhf6X7pbTvteIp+SaHb57Gy2PAV4TPsHul2CTvBvW2fxLF0RaWPRQvPByNJ+bz9PxEFIq5EOKGdDfpSX6w1DD7Zi9/X3eGqIpPBh1MSta2dQeLJPUhayLVXP0vQFXGZoNxOeha4d/geRyhwl6UUmrQ+Q0eVPdYCcLAPUT2VL0GN5C0K4F7qOrEsctClG4TNhwshzKG0wp/BO5Te5UCNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v/fjUq8lMGsLwTfxGgPfKJdIIdysb4+wa/QJt0WpOlQ=;
 b=R69ZAuB1qrV6PTQu5x+QD58vrTCTgxdIwZvk//QDYgqN1qB3Rhs6dYk2UO0388jpaL/UT3IJA9VWlLcoNggHb3M+aQwtjNPCxWreSDci99w2MN8aRk5+26cIgyCI5M28ZuF9xcsOdFtJG2TD1ZIApJ2jbhmd3gJnOw9i9Gz1Xt5qSZUh/9VqAfLoIyXNji3ykLVZikRM6PZ4jFwiJ+om3okbbV8dJ+JwW7kAsCdzDePnF8fXlu+ZEUxreyQYd5VMxxpVgWr74O0yQ6AEpYdWEb97JV0GrlVIfl+YzquPkOt3XgrcJROi3mUKgSD/gt7DG3Gy/Z+MHJeNjjuvJ8w9Pg==
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by MW4PR12MB7440.namprd12.prod.outlook.com (2603:10b6:303:223::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 22:02:35 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 22:02:35 +0000
Message-ID: <b1977c94-73b6-4e8a-9d95-9a3cee8f0f1a@nvidia.com>
Date: Thu, 10 Dec 2026 14:02:32 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] arm64: mpam: Remove unneeded include of
 linux/arm_mpam.h
To: Reinette Chatre <reinette.chatre@intel.com>, kees@kernel.org,
 mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, david@kernel.org, ljs@kernel.org,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, surenb@google.com,
 mhocko@suse.com, tony.luck@intel.com, ben.horgan@arm.com, bp@alien8.de,
 tglx@linutronix.de, dave.hansen@linux.intel.com, Dave.Martin@arm.com,
 james.morse@arm.com, babu.moger@amd.com, fustini@kernel.org,
 jedrzej.wasiukiewicz@intel.com
Cc: peternewman@google.com, yu.c.chen@intel.com, x86@kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, patches@lists.linux.dev
References: <cover.1796411500.git.reinette.chatre@intel.com>
 <682cac9ba0f6fc9d0639f84498cbce4e5a256b28.1796411500.git.reinette.chatre@intel.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <682cac9ba0f6fc9d0639f84498cbce4e5a256b28.1796411500.git.reinette.chatre@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BYAPR05CA0003.namprd05.prod.outlook.com
 (2603:10b6:a03:74::17) To DS4PR12MB033229.namprd12.prod.outlook.com
 (2603:10b6:8:50c::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|MW4PR12MB7440:EE_
X-MS-Office365-Filtering-Correlation-Id: c12078e4-596a-43ae-fa1c-08df57094c14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|4143699003|5023799004|11063799006|22082099003|18002099003|921020|56012099006|261021121427099003|261021123027099003|261102123227099003|10067099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Q2OfC9HoW3c6CdxfP2pUcnEiRAwQkzAqmOc7b5c6KU7fMbm1/L/+aXMKMwltcP4wcjAtuxrVVOj5w6dY/byTs4RxrGHJo9YPM6JzZqj84z1Mnr3Ve0ZyDhF8BdXeLLshyANCjWlGIMhqdxulI4Af01O+Wgrn5MWku3EC1Inre7nEgofanHUmjRielHGyzvTML+VcHCVSn5/dZP6zT8cjK0ZOeauCq26ewTtoFpex6wv6ri9Tv6zEAguCKcbf8GERrSihtUxCRs3BCt5rjwhCrw2F62Oiz/jYTkHkWZeAYXGcNde4++LXHI/TJZp5RK3jPZXpHcMozlhnMj3cFNzGSK1XVXpZ5ABZd8LbAmVMwLC6OtmQJGitQjW5ts9cENVvC5o1e/r0UWjg7U6IK3vvVJjLbm7wSFF9y6kfC4/DSLLRKjSPSA6xN3N9rzoyKMf3QsDlw6gyCpsQlvUHpNJNw2xRq8iRhAEH4zFsrg43RGYRP20VGjCVJ6UuJs2a4hi3Zd60evsus/dX2Q6IlG6lRJqvi4NLPbTs5Z3JsPBDX3JM13dYJPLKYhY85JaPI1T2YXOaCzTV0NuuNOfkEdfJQDvqLed8tp+s3Z77vHLm3EjcdK5slsyTAR3cFBCQdBxB5sOXJfuYsmsDhgyqxGRQeqlDgwGQ3xJeXuhAO9tRhbRYHGQEGsvldN4YHr6AX4LvxRmugRtVC46dwKbwUUdQBw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(5023799004)(11063799006)(22082099003)(18002099003)(921020)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TEg2NzNGVkQwZlNBYXMrK1g3U29GN3NZb3Jwc0RTY0Uxa09aZXVhMExkMzcz?=
 =?utf-8?B?VHplUEMwOUthUzYyTmpHK25PalQwZHJZOEVtNVNneEw5TE1wNTFmUVNWaC9K?=
 =?utf-8?B?VktzU3FESUo1OVVIMjk5WlFRckpseGJmOHo4bEpPenc4dFFVQVU2SUMzbmRv?=
 =?utf-8?B?K0krYmRaNDZHWVprNkxYRU1IVk9tQTFKTGpxeFJYZ1hBZ1lweUdsTlZiRWZZ?=
 =?utf-8?B?bjBLQkZhQXhjSVRRMlJzWjFBOGYrK2g1M25sQUpXK0ZIQ1pQYkpZZnBRQzJm?=
 =?utf-8?B?aTYwVVh6cVdSb3c0aUZlbTBXbmovTUhmQjBBRFQ4d3lULy91WW9WL3lzRTQ3?=
 =?utf-8?B?dHZoeTErc2E5bEtpTTNXdnFybnlDWjBsQlN4N1FHeWVUMjZrYzNwSHZaRmFh?=
 =?utf-8?B?Y3VXaWNSRTRrcndadFJNYktOYXMvY0h5TGY0dWN5V1h3MFFLeXBUWGpZOTdh?=
 =?utf-8?B?bEE3cHdhUHFYeUZva05seVJIV05TUlpsUEN3TCtHQno5cllmR1FzY3VlN3pD?=
 =?utf-8?B?WnZSMUdUaWYwd3Z4NzFzL2U2bit6eDJIUU9zU3VnY2w1U1B6dFYxMm9waVNn?=
 =?utf-8?B?MGRvQWlwOUYwN3VsMzFhVVRUbzNMRkVieThLOEJoU3FyNTRsc3NZSWowNE9h?=
 =?utf-8?B?ZTRFUERWcHpURm1MTnBBaTRSY3FYVzBPaFZ1NlltenE2ZUJVYTcwSnZQUGJN?=
 =?utf-8?B?VU10a0FPMkFDaVRIaDk2UngyUUxCb0lTZ0ZMRUxVTWlQTExGMmVqU1hFRU9M?=
 =?utf-8?B?SU5UQlQ0dk8yaUU3YVdGU290RDR1QWJFMEM1K3BYUEozNFNobTIxclh0aS8y?=
 =?utf-8?B?MExNRDJMVHBFVktOdXF0a3ZjQmhNNEpFdXprdHk4ckdndDVqakUzSTJlZml5?=
 =?utf-8?B?OFFGQlcxVnpqc2xTa2RwTHE4dVlwV1JhcWpIRHFRMGlGdit1cE5lbmpkRGNK?=
 =?utf-8?B?eGg1UXc1OWN4c0N5bThXUVdJUFFocGxxQjBBaWVXSkl1TnFmLzc1emlCdW5m?=
 =?utf-8?B?YWJBQ0V3N1VLeTNqQXJVZHV1d2E5cnlFbG8rOC9PdTltOUhCdjkvR0J0UFpW?=
 =?utf-8?B?T3M0RU9yKytLY0ZtUk1RT2JtbHMvRXVITGlFMm96YmVVMnlEc3JEVFlVckV1?=
 =?utf-8?B?RDluc2pVNyticE91VU52aEJBZ3ZhZXdRdzdrM2IrRGlITDIrblJONHhrdTJv?=
 =?utf-8?B?SG9aSEM4SjJhOG1vQWkzVmdwY05HNEFzMVZZbzFxRlVmL011MlRxS0htZE1B?=
 =?utf-8?B?VUZOMG9TZ2VrWnF5aERCRXArdVgvbXNqNy9nNmRockZFNCtzbkJmV1hSdjcr?=
 =?utf-8?B?Tzk5aXZDcUZidmltLytQRmtwNU9NOHdyUk5NUWhMOGVOYTVXRXVXNVFzME5W?=
 =?utf-8?B?U3FCQXBqUVllWXFlRUVCUUdoQlQ3MnRpMVJKQ21OaWV2VVc4Unk2ZUZoV0tT?=
 =?utf-8?B?UHBVZDhma3hkYy8yRmJnRk9lcDFqL0VtZWovR0o1Z3A0Y0JibkZTRE5BS2FP?=
 =?utf-8?B?MHB0cjJLb2VXTm9pNlptRXZyTmtEdk1FY29QWEtTUVdXUVErOWpoSG43UGYy?=
 =?utf-8?B?THhmVlBNOVEyRnBlYkJoZ1hnaDVzdzNIbVpGYjE2eURoS3NCWmt0cHhyZkhs?=
 =?utf-8?B?R2J1VTJmYUhXblN6aTIvMnkrTWxuVEozVGMzVGN0S2FTblVKdERENk9UaW9H?=
 =?utf-8?B?Q1BPa3FQeDlHUXdhVzlLR3JmMnFvTHB4WUkwMll5OFhhU0pzUGM1QUtyVDJM?=
 =?utf-8?B?WjBqaUNGcGZ3K1hUclV6cWhMSTYyU2crbm5acTMwUjBoMGROZEkzSVBwYmEy?=
 =?utf-8?B?Tmd5L2VkT2czTkpreTFlWVp3RmxyaE5TMER6Ri9WNk1wYjc4b3hRY2lORVcx?=
 =?utf-8?B?WCtCQmNLZGNhbFM0UzhnQWxiU0NmK2hYN1EyOGdCcUZtRlhkN2dTUzZISlNv?=
 =?utf-8?B?cjdBR1VNUlhHTGlwd1g2UmlDUmh3OWlTRmppa2FGT2wvVThHendqTTJXeWRM?=
 =?utf-8?B?dS9HU2QvZFFSYmJVSTVEbGpocFdLVi9vb1NiTXAvMmV6K0VHUEN2TzlKVFhJ?=
 =?utf-8?B?Wk5URzNmbzBwTHJ0c3c0YUZJb0NuTW1vN2E3TWxNZXZhekdsNlFYS1h4bThq?=
 =?utf-8?B?TVZiSnlSa3hIR0Fub2xjRCtlSkFGcHdTSU9jNnpwQ2FkRlVLUm9mQ01jTFEv?=
 =?utf-8?B?NnVidFBlL25scE1QaElIbDQyZ1Fqck9SYVo0R2tudFNhalpXQjVVYkxxU0JW?=
 =?utf-8?B?bE1PN3hXNmVnakJiTE0wT0I1OXkzcFZLaGZyYys3ZFV6eVU2alo2UW0wNTVB?=
 =?utf-8?B?UzJ1SlVSNWJiTmkxOWVEVUI4Q25WV1FzZlF4UWtBcmJFUnVWUDlUUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c12078e4-596a-43ae-fa1c-08df57094c14
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:02:35.3888
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5SXm5k2bXyY9lUCx18efj/wi+i/4uUWccB/44PQuV/gcTmhGOZk3UUwzuc9XlV51ciQ1s0Udj0Ucu7iqzWn6SQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7440
X-Stat-Signature: b5sarcjyxoye73g1ibbr3s6uwstwox13
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BAAFC40006
X-HE-Tag: 1796940170-203637
X-HE-Meta: U2FsdGVkX1+3cRWfkq5fiWdtIvTohwWaXQKvwbyGx3L8kc3ruLBvQD8IyArBuwLh3E6kenDs1aO7r09F/4a/44flSKqXkKumCjENoEqygAYL2lOHcwIMrWewW9qSp1sKoJiEFqk81o4fmuQM6lGEVWdf9Q5GtjHZOgwLuRtIY5lCz0PxjOWF8d1qihVcuZArh+Jr1zIgTN1zJxtA4YzRSlaV08cdEgEHAZE7C8MMSOUru5PMSmtwINgDxH2rcZ8HFTubeZj0plaV2qrD37KrfCMXiA6ZRp8XSduCAFjLpxu6bpE7U4UXb1kWYkC37aUBn0iHmd9pFyeD25g8IkfrnwKC97Z8En/AupVeiEtlHz/+brShB0qUYrF8MEHDbkotqmS9a2BcWP2hWMI3/65+at82AQA8yZSSpWJe1QxGdjNWMv5Qu3E2sBNdHkAqUk+ERhkkNflXFiCp5ouCsKe8GvICmtmFz53ckTmfxR+u04eJCApjvpHFry2oMwxwQnDNSshYsWVU+72zQ61Wtd8Hn4qAUKlfkiLy3P87ZTB/2x9WdnbJfmCqmxNMW2dPkm9KQvHhQFHUebIjdKsxQ9WPv6XVAJiebLQa2R6KeNiERwFVh5fx9lhEeSCQrz3g6cY3oCUD+OEL+jOnscUvsTE9AEGOVsrazMpzx93d81UcPmLcKFpw9J7zFpcBfsBg7fS2Lzlu/OQqj4GwmkGX1MA9wHbMungCEwGWOFEZrZA/8hGi3tvhC1+oZiBbFNoqEO5v/z8/TdNfFJJFHvMSi4G/t1t5XcNruD03uQeSJGVEFMQNTIIuvrqEFEOV32UDUbLERjGKcT542/S9WaCiJnS4dD9JgAl5EOgBsjY7CaH08vUiCszKqyHLOExprQVhYRnSpx6oMV7zYNU3prLffgFLZNhINQdw6O9FJxeiJHgEdD1if2Ueogm2HRZv8alQL5qRe0phChWJa2CkjvPzVxk
 +0prm7U5
 IGurVn/b0cFXoT/6SOYCFIsBnBuMpUryLSDjhZKSa1ZJnlo56GNyD9LMvoAeNwC8Aew0Euc4CaPqeZu64MVMeIjhYSEbyA40DWaAW/98Qx0m3KyycOaF/Tn8tbwKNexcRN8hQNav2Tlg0LhiCn1o9dRtwZjH8PftRcNG7re5ewAor9YDrBv18juEjZWHoEGYjGloTsHseStkU5dH+riVwEXdB2Uz+mGqJugZcyLsyubR40Xipw1353RvcZW48progdedgBRh5B6Mm0YusO+7qnCfxM/FUyJya4y3v38V/1o7HaEU6AyW5li8seIWejPpWgN7x8hl55JDZc0nw9kuxMr4WgubM5FRCr5jqoGkuIEtk4GWFbJM/sG26Lz4pQaRIh6pv66g70WcDKi0HCHmbrWAjd4iCv10iZAkFZWpvSYcxaRDHYxueChSRpAvj5l28scOUUmNussrAGp/CmwaeqU5bcXRuPAh1kUSP9UhLIUNP8WswthAHvBP/hh0sko2bH2PJP84cDfq+201m2T4twJ49r5+OHIvGRrtDKukeYwSuCIdb4VhOjkTnw1l/NycPXs1bOMjsB8RFhssDadi5YIa2MwSu2dwqNbX0MURAtF+WdAZpsWPMEnGABZA97d3oj/j1+puSsnfRRQjtH8ckz/hujudRLpoLyH3V6nEFr8lAevOCr5rm6QpYAgPqjGAYwWMiZLwM3FeLRSpE0VUudJPI1FhNyOLZByD6dwcgBrdulIQlHc7361FLeN5VYsAp4gLPr+W0UnFWnLrdW+I4RQdBCZHtzKb9P9Z/M24nviBir+sCVhBmGRlIFfqIOWZsnKi33Ep1xqcMqnHd8cv9E3v+X33aSD15b2cvdmGHQ4QkFYI7sZkW7IuvKJD+/VG2kEax
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 11:15, Reinette Chatre wrote:
> asm/mpam.h includes linux/arm_mpam.h but uses nothing it declares.
> Every file that relies on linux/arm_mpam.h includes it directly.
> 
> Remove the include so that linux/arm_mpam.h can include asm/mpam.h, in
> preparation for using the task MPAM accessors from linux/arm_mpam.h.
> 
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>

Reviewed-by: Fenghua Yu <fenghuay@nvidia.com>

Thanks.

-Fenghua

> ---
> Changes since RFC:
> - New patch.
> ---
>   arch/arm64/include/asm/mpam.h | 1 -
>   1 file changed, 1 deletion(-)
> 
> diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
> index 70d396e7b6da..05aa71200f61 100644
> --- a/arch/arm64/include/asm/mpam.h
> +++ b/arch/arm64/include/asm/mpam.h
> @@ -4,7 +4,6 @@
>   #ifndef __ASM__MPAM_H
>   #define __ASM__MPAM_H
>   
> -#include <linux/arm_mpam.h>
>   #include <linux/bitfield.h>
>   #include <linux/jump_label.h>
>   #include <linux/percpu.h>


