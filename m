Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A722606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 09:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rXLsHAw1
Received: by kanga.kvack.org (Postfix)
	id 860A16B00EF; Wed, 16 Dec 2026 04:33:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C2AB6B05B1; Wed, 16 Dec 2026 04:33:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6634A6B05B2; Wed, 16 Dec 2026 04:33:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 39CD76B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:33:38 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B914B4023F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:33:37 +0000 (UTC)
X-FDA: 85549333674.16.AEFFCB2
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013023.outbound.protection.outlook.com [40.107.201.23])
	by imf17.hostedemail.com (Postfix) with ESMTP id BBAE84000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:33:34 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=rXLsHAw1;
	spf=pass (imf17.hostedemail.com: domain of balbirs@nvidia.com designates 40.107.201.23 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797413615;
	b=GLXGxYf35sM7jWiUjzeYwZ1OVYCdShgXXeKpSoPoOA3Wnbbkb3Sa0cg4DvCyBaJLKD5MJU
	tg8+heqSuxhGSTVnBStRN1y5vx9Kuyi8JjlRV48JvGxLELvn+keGAz44ISUSTPuoHjCwWi
	xlc2NNLm+f37p8Z566VjH8o2m/exkWU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797413615;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KoRqq0Ki7EaPMhoiWCHI38xsf8wrxt7vO5wbS1oogWI=;
	b=5ATvfIEAY5LmO8QgVjXhnMDEYHYiYzIrLziUxpvsJQ4MlRHWGvTBFeY+inEojqkhWdK6TC
	xPhOv2n9KKtAqv4NX16UGs4oQ+2dQ2USb46y5e4QcMI5B7qRqZmj0FjvebRFi25v4EEvcj
	TeyHJBiwyP6AyoZuo4dURvR8QeHQaCg=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=rXLsHAw1;
	spf=pass (imf17.hostedemail.com: domain of balbirs@nvidia.com designates 40.107.201.23 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jo2S0O3dFe3DlCesixc7n/QWT1SKI1nsC/i+BjnFsR3MeUOjDQGrhzvC0RkJk1UL55z0l2/GPBXdxA8FUxJNz0HZkw62k+WLiQguZKBgXE9U2SkLVXm2wgZA0Lb76QypiqI95yHy9dJHvEW5MNpAQDQtXKtAhFl2STyDmwD/+Mxs1VpbV136PfmytGc2b3W444H+57o3reOWx7+CNap1hMnEB3ksofCHHjm+xvWMGPFncDTaBntaC5ZhB2MKw8N2mStmmhavhxaskIHrWX8LyzNMhuNlA5JJX43O/1VyyGHOyXGrNFRN67B3PtRQ8tuz+zqhtTf+/nzH0KtRZ5y94g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KoRqq0Ki7EaPMhoiWCHI38xsf8wrxt7vO5wbS1oogWI=;
 b=S61mZWsq1rFjNV1fstLfyMCponXx031Ugn9RA4GOcMBj72e+C802pvrbtdTsLigqkdDGRKwI+K3TlZL8+gNFp8L7r9SofD8pEdgOw4RDvpBaO92pFE9aLbfiZCAvHKPvCtbdnrHVn+wMeJLgQYX33jYfyMk3RnHOUXyqGAc2yoaVv6lZuH8dzRrQ3B55dV/WHQ0oqCQjQvjdTE3ATBgDyU3Pv/89x+d3+cNt3Xp2VcBeLcydgcrqEp+QRPD3Oc2Um3dZgtoXbItGwtOGHN2BxuP1ti4kInGggiaDRmMkCHr81sh/ScXsomYzIgp3G8sXEpgXZ8jBK4wMPjU1Ajx2sA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KoRqq0Ki7EaPMhoiWCHI38xsf8wrxt7vO5wbS1oogWI=;
 b=rXLsHAw1xuhyBpMzJr/NJQXmZcVQsu3Oy8G4AY/+j9jko0lIx6A+OezSpqrDO5iXlqV1X6XXbRfTDAGztgeLj5+nwZcoK75tw22mzJPsCAguZ4MrKq35rdzMg/tzNP7Wg3ExjW6+xbIzxeQ6uzlwqKgrLYJZtQ9rr2irWI5YkRyPAMTTXyUGxRO5WQv6y6Fyyg5jc07O6FmHXz1q7FIBDloXKLgJnUj7dPXa8PqzItaE9ANbKyF6fnRoUdmGdSeHjP9jiaAfCcINghiLqkFpX+Bvu4f7wznTpAaTCJG/FQGtyWVfG1sLto/MM8RoZ0QxzbHlpuk+dzP4wGZTnU+J1Q==
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by IA1PR12MB7567.namprd12.prod.outlook.com (2603:10b6:208:42d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 09:33:28 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%3]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 09:33:28 +0000
Message-ID: <a81e31b2-b774-414f-a844-cc230525f7cb@nvidia.com>
Date: Wed, 16 Dec 2026 20:33:20 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 2/3] taskstats: fill missing fields in TGID
 accounting
To: Bradley Morgan <bradley.morgan@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, Balbir Singh <bsingharora@gmail.com>,
 Oleg Nesterov <oleg@redhat.com>, Yiyang Chen <cyyzero16@gmail.com>,
 "Dr . Thomas Orgis" <thomas.orgis@uni-hamburg.de>,
 Shuah Khan <shuah@kernel.org>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
 <20261215112109.2101048-3-bradley.morgan@linux.dev>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261215112109.2101048-3-bradley.morgan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME3P282CA0137.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1c4::16) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|IA1PR12MB7567:EE_
X-MS-Office365-Filtering-Correlation-Id: e6bd08c7-833e-441e-1f91-08df5b57a403
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261021121427099003|261022075727099003|261028144727099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	A5fvpAXytx8CV23LUPDoxEGfHVoGttdwbmDmiQsO5vr1UrJwrdzGWilMa9AK16jYbqzUSHPSRbjJR+mSim4pzJQkIQT9UelT8UUEOOcOa/PpoxhhlddBRHnnT0WcBW2iFoLQ0ug4L/LDT/iQl5wOEgvbAeGDsmVy81N6YguXfc9p6HWGK8KerTt5FML8ChHX/TahIU2cyMcWDPN90ebnRbUHtWMUMnAPieMQTCw0qZshirfUicBGd1ygKvAT81ZUij4nALbQSyqdPkTvMYu1FT0RXHUm/O8NBvsNImRXNjDhq2ZrBi0KOiog9nhHWwC7pSMowFPzv5mD3boisPr4WJQRkjSibNwf3WK77i9DhldhxojTmvEeLpXiSETPU8cqGMdlNcVQ683lT5jpaNSCJnSdO8RGGN/aP7TyvoW1a9+pteCZ1NwZB7fUB0Qi81Wr3BZT5reX+FSCVo4fT+B4wCOElpxQNbfFVHvv4n05OxTp/Zngm6ghDvRen8tWgRmLCiekqYMThEbapgpGuZCOSLPB8OhrW93oeWOgcAGlnr0BJxaUfQCdvSVcjrCBmTX8aFP+GPLgwiwE0TCyePxssInm1SPUDDqJF8KUAgBVMtjzFWD2phQTzXytgjtZE795CYTT2wjjQGZeGocaq9oEIrYFeyIU3O8Mvi/PQDZLXsE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261022075727099003)(261028144727099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OXM0SGJLQkZ4RHZkUnJpbnJaU01nWUR4ZUhSak05enlkZ3NMcy94VG1Vd3pY?=
 =?utf-8?B?T1ZzRDJVeHNYYVhuT21NODdiSlV1VFBhWTl3ZGx6YTZiemxHY3ZNMlZSd1pZ?=
 =?utf-8?B?RVRPWUVobGxMZlZlTjlYMUZQZTZaRzc1dzFHK2pYWFJHK0t5aEk4eCt3dXcr?=
 =?utf-8?B?azd0WStERUVWcGZKREZHYjNVamlHNHZHdDM1OWZLU0xVcDlRaENmUitUT0NU?=
 =?utf-8?B?SlZIOThEMGtGdWxybFZLR2VObkZ0dmw3Y1BuS2t0c2NXV1MwTklWSVlEajgx?=
 =?utf-8?B?ck92QUlUOW55eW1JbDVCbFNheng2MTltS0JVMDRndytJVmIrVmR1NW91elo2?=
 =?utf-8?B?WWc1cUZ5U1NJU3BVRjNuNWt4a3JBbUVYSGk2ZlhFQ1VITSsyWVdWM0FwZU5q?=
 =?utf-8?B?ZmM5ejNqbmVtM1NEOTYraEdCT3hIY0NvSE9pOUU4K3B0RXE2bXU4bURGUGVk?=
 =?utf-8?B?cnBlRXRhTVFvUlF4S1dzeHlsTjloR2lUeUNCRDhKb0RYeWY0QkJBNUp5T3c1?=
 =?utf-8?B?aG90djNtNkF0M2phWHRzUjlzWmNYUEsrbE1ZUXhwS0pMMS9ubm1iK1JSZmww?=
 =?utf-8?B?T0VNb1o2dS9IbVU3YjM5eDFRQVQ4NzByZXk5VS84cDRISStEWnJDTkI2WHhF?=
 =?utf-8?B?dFZVUDlTa3dSOHFRN2N3aTlhWGpUTWZ6RDhxQ2FnYWFFcmxkeG9IbUxBVUs4?=
 =?utf-8?B?RStBbjBreWs3Y0VRQ2RwM290SnJoeENVVEYzakZNclVXS1UrVXlUSUk2YXUv?=
 =?utf-8?B?VUtCTW5zL1hzNWhzQ3MvV1dlOFN4K1dFTmVCcHVxdjNSNnpUQ2g3SjI3cHIx?=
 =?utf-8?B?WDM5VVJ1SHUzQVZJTWpPSllibkRZZ0NhV3U5MGR6aXBQeVRIZXNQdUNVSW1Q?=
 =?utf-8?B?RzU4Tm40YlpxdXJWUkM0ODRLNk9wZWJmZlVYMzMxUFlROVlTdXEydkpjVXY0?=
 =?utf-8?B?TlVzOWpQVXNCZy9wcHhibFFoM3BaTDYxaFFqR29waTc4WFRBSXkwRVVuelFW?=
 =?utf-8?B?K25CQjdIK1ZYYnVvSG1YZ21QNEhLMk1wMzlIYmdJU2pFMFgyUGRoTE5oRGgr?=
 =?utf-8?B?aGJINlZYaVA5MEZoQjgzV1lMTnhhWngySkN6OC80bUNCdkZkd2VYTkZ0SHBQ?=
 =?utf-8?B?K0VFQndHaE1vampvL3gzbWJKd0ZqeTU3UU12TThvVFJETXF0Nk10TFZ4cDJL?=
 =?utf-8?B?ZlZ1MUtpcHh1eTQzajhUQ1pVNHc0dEJINVRDQU9VWGt5MS9hS2VHL1hKeWtD?=
 =?utf-8?B?YXI3N29nQzNQdFphV0t0ZTJnWGtyNGUwelFOR3orQVl2SCtTMytaVm1scDNH?=
 =?utf-8?B?ZjhQSlJ5bnJYbVI4Z0lHY0x4Wng0eEZiZmc1VS93dWVDQ2Z1YVh1UEN6dm03?=
 =?utf-8?B?anNVN2kwUW8yZzEzRHZ0c01Nc0pSQWxsRnAwV0ZGUGtFenRlbW9LZXBjMCtE?=
 =?utf-8?B?aytpdXNzNjdhcGZZeHFNdnBBcnV1TnhWdUI2SnlwNUt2WTRENk1rODg1MVlH?=
 =?utf-8?B?ejhKRk5YUGI3REFxbm84TlVpWjNDLzRiZUIxdC9pUFh6YVAyTzVkdFZhSFp6?=
 =?utf-8?B?azFBQjBFdzAvZ2VXYlRCWjJyWFo1Tk15SDFNYzFoVDdKdHRzSlVmamxpMWN2?=
 =?utf-8?B?NmRDVnFwWU5uWmFET2lUQmZTR3NHQ1VVOWNDTXZ1WnBFL3NGVm1YZmh5eGo2?=
 =?utf-8?B?UHhqMHZtTVNnam5wWHJvb2ZUcGxhUUE4dFZhQ2J6ZXk4Sk1qVWVXMHpGWjFv?=
 =?utf-8?B?Z0tHa3BmZ3ZlNmFJOE5raUxxSWQ5S1VtbU1XQmVFQWdRbCtzUHh5NVhSSWdH?=
 =?utf-8?B?U21VQVhSUkFOblUxd3ZYVGtCRStRQ2c1YWRPZVREMUZDWGJyVjBsdWlqdWtn?=
 =?utf-8?B?M0hvSlIwRmFScmRnU2xtZTFaN3FvcGd4T2d1OUEya21yTmRYWWViRFNDdmpm?=
 =?utf-8?B?bGhyWE90ZEpiS0pCRkJ5RWFaL2RHZC9mSDdkbUlndnFjZlZGUEwvOEJIbTZk?=
 =?utf-8?B?b0pQK1FNT0VQQkY4eC9XWnpoK1ozSkhuUEVNS2JGQmRzdDhmbkRTMkJCTTVy?=
 =?utf-8?B?b285RFpvQzJFQjRHYWQ4d2Q1RU5RTFNLamU2Nm9GMzNjazhOUFZXRFVrdytD?=
 =?utf-8?B?M2RiRGdHRy9ESTJ6aXNYU0lLbFBKcVUzM0hBMHRtN3k1dDJTTlhxaklvOHM3?=
 =?utf-8?B?RUt4V2VFQTJwYVVYbVIyaGpqQ3BjWWNwbVM3WHprM0RyVVYwUjdVc2VnMXlq?=
 =?utf-8?B?eEZhRllhNGp3TFRYd1JBV0FCUUp4dXZlNzVpY2hhcWdQMStycjAxU3BxOEpD?=
 =?utf-8?B?NFpFRUE0T2ZPbGoxSnFoVE1MUkJOamhlVnhwalZISHBTN2Z6NDNMdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6bd08c7-833e-441e-1f91-08df5b57a403
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:33:28.3025
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wU/LQUHaO4Sf4W9L5nVy3x4AIeqdh3b81ZGEGsB2Z5g1qFIvacC7BlzB3YCel3BQRnuNWfZTG/5X1iiTbQuHpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7567
X-Stat-Signature: y1ebjrrnh6r7nag4deo9ytzi6z3jojxe
X-Rspam-User:
X-Rspamd-Queue-Id: BBAE84000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797413614-75832
X-HE-Meta: U2FsdGVkX1/h/sPCafhKdcYHuXQ7dmVJA64uuFJ1JDfOgymDKTGuAY6uUkWz74QYDg18SL3BqyRgim01CjKrwe8q+/n9Czek9gRUW6ZYzU47blsOD781ppVC3AvFd4t3OAIy4e1Z8Zewhe94UuwE6ihh+8ko4lrU5ZZMtK1+7PcrEXKDabK9WcdmFwRUHDfG8QksNrjH4KtbG7WMEeVM4zIqmEZu3ieDkWT2IyYoRpi19pz4hAYabinMdYEMVicvhvYOfg2qyj/Ohr0RxQwrFV7Y7rPbSVNtdFa7eWmaZGhYs5tmrCRRqfwfFl14wD6PC+L2iNuiDOcnkn3CqjRWJLRZ3uxBSTckTJsDgPaCAkPy6j7cmh1RYfsTHU0+RPeolrlXs7VTxkCcaUtUaBX+TjwQNzoBXYv6s55P+VJwuD4CuHaeXyLEm/JXgGZZUjy/H7AhMeDqYpEwHWsT5yJwSvYG5a6Mkhg3f2THyRd0eDmR7/vBmrvCkuFzoa9NK+qslODKY/h4mMeMq5obKm5kgdVWtkp+hqH/3Hs9PMpSWeTY32nKYuG+QXFqvo50ng4/3yeA+OKWdgDnyVpF0fB0VeYkQlbYzjn68NkpYl/mxTzNQBVDibNG6EHQUOK5YY0Co1Ka4tigszKwwrs6GDQS4OLOyuG65SOtoHpTriCcdIy8EqPHVFI/uMsgpyAnSXjbL+ouXDyphlVitvgg1Jfew4kv0YSF4UpZBDFgcNsNlgKL1EOSJVaWY4CpogLfHjx/xgr3CSGp1c/9FAKHrCeoDFUIwdiKFZNVcTPywVgkF+XIC2y++M0cKPLsIqGxGk4JEpE7eHJFbvw15rNjGEu+J+w+3xsdBuXuwAz2fDCTEIHeF9IAGOFBMehFZSBcyiXQIeZkYUwBfxZvRQ/9+/UxGXCwWEQQsRQafYkHWC7WrRTAaZpSvFuDk4I88uHdclgI3A9yKNIaLf5TKYAqzq8
 i73Tpnge
 /NY0huWJ1X7nK+QuGHK0nCkjiZQHJszu3mme8maPnuQEpjk6ooBXrOr5cxjOhSc9LSnLAlBJ2cD/VOqxojgksdzgTBaR7pXPGMgzgmeg2T4kI8SF7EZGMXbGSP/bPOQsx+q77FVT2DUxadNARt0nWDmQw/EjUqeTuJ3ob6xVxQVzWJgaW1yc6+AOfN/8QelXPaqqD1ckavWPoqeycMObHIdt4NwMPlp4FLeBUbzFqqgqUo5jyDnzhxFRrGQFGU6tM2GyOyYSbFlWr4gnqxK5RX3dkjVBj/q7INWP3mRYWZjxzSUgohqhFwHup1dIL6A/qwfWi5Z0MskwpPyNHxjLAk2BWAIGfJ13ddrHk4HAfBurHseeEcnsqUwgaC5MUUYFC+IoVrVobX7JDWu/GS4z8XjXkqMytx0y+0LhLIxFClQ8BOqRPzp+woli7OxYnGV58D6tp5Ky14TvOE/wH5QhiJQvnDNCf3/QheUNrkUrJSlqVqmK/HlVrs2QxOItQAaAviLakpS4lP/ju2i259FYWlqhGLmG0a8VAwGZZhhokw6dGR3H9Z+1nAskFY8mwW2ZkhSSOA6ji8Y+ByT49PLd1S3PLFb3jnsgyk1acu0qmZ4+DwokYnlroUbtEy2nNp1jGk2sqo083tO6F1szs4xeFqfMpMh7cP1OyfmLChjcvlhCZBunopnAzK8YlSRWtLyGx5g6qo+HRG93wMuDYdoWzo0ymsw+w8BF0uL3EHnGflNL35oWKklwSYtJdEqRVbj0TKtgeY/c7tZqaH26vWTB7/oebD+/dYVEdzQNfdnQ3TTCw6qqdvAcMG02QHsXpoeGC3kx/DwzUVh/j4yI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 10:21 PM, Bradley Morgan wrote:
> The TGID record is still thin. tgid_stats_add_task() only
> accumulates delay accounting plus ac_etime, ac_utime, ac_stime,
> nvcsw and nivcsw, and everything else in the record stays zero.
> Thomas has to count every thread himself to get the rest, which
> is the exact overhead he wanted rid of.
> 
> You cant just call bacct_add_tsk() and xacct_add_tsk() here, they
> assign instead of adding, and bacct sets per task identity fields
> that make no sense summed across a group. So this adds an accumulate
> version of the extended accounting in tsacct.c, xacct_add_tgid_tsk(),
> and does the rest in tgid_stats_add_task() itself.
> 
> Sums across the group, ac_minflt, ac_majflt, the scaled times,
> coremem, virtmem and the read and write stats. Max, not sum, for
> hiwater_rss and hiwater_vm, a sum would be nonsense. Group walltime
> in ac_tgetime, set from the group leader, not summed. Well, the
> counter bit is a edge case within itself, dead threads counted once
> at exit, live threads counted on each query, the live scan is never
> written back so a thread is never counted twice..
> 
> Hiwater and exe are sampled once per group, outside the siglock.
> Yiyang pointed out every thread shares one mm, so reading it per
> thread just bounces mm_users for the same numbers, and sashiko
> flagged get_task_mm() and get_task_exe_file() taking alloc_lock
> under siglock with IRQs off, mmput() can sleep in there. So the
> query path picks one live thread under the sighand lock, drops
> the lock, then samples that thread. The exit path samples the
> exiting thread before taking siglock, taskstats runs before
> exit_mm() so the mm is still there. A failed sample leaves the
> stored exe alone instead of clobbering it with zeroes when the
> leader is already going away.
> 
> Link: https://lkml.indiana.edu/2603.3/10973.html
> Link: https://lkml.indiana.edu/2603.3/13249.html
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  include/linux/tsacct_kern.h |  3 ++
>  kernel/taskstats.c          | 92 ++++++++++++++++++++++++++++++++++++-
>  kernel/tsacct.c             | 23 ++++++++++
>  3 files changed, 116 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/tsacct_kern.h b/include/linux/tsacct_kern.h
> index d8ddce26e..01f06f331 100644
> --- a/include/linux/tsacct_kern.h
> +++ b/include/linux/tsacct_kern.h
> @@ -23,12 +23,15 @@ static inline void bacct_add_tsk(struct user_namespace *user_ns,
>  
>  #ifdef CONFIG_TASK_XACCT
>  extern void xacct_add_tsk(struct taskstats *stats, struct task_struct *p);
> +extern void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p);
>  extern void acct_update_integrals(struct task_struct *tsk);
>  extern void acct_account_cputime(struct task_struct *tsk);
>  extern void acct_clear_integrals(struct task_struct *tsk);
>  #else
>  static inline void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
>  {}
> +static inline void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
> +{}
>  static inline void acct_update_integrals(struct task_struct *tsk)
>  {}
>  static inline void acct_account_cputime(struct task_struct *tsk)
> diff --git a/kernel/taskstats.c b/kernel/taskstats.c
> index bf517788b..a5d5e88b8 100644
> --- a/kernel/taskstats.c
> +++ b/kernel/taskstats.c
> @@ -22,6 +22,8 @@
>  #include <net/genetlink.h>
>  #include <linux/atomic.h>
>  #include <linux/sched/cputime.h>
> +#include <linux/sched/mm.h>
> +#include <linux/mm.h>
>  
>  /*
>   * Maximum length of a cpumask that can be specified in
> @@ -212,7 +214,7 @@ static int fill_stats_for_pid(pid_t pid, struct taskstats *stats)
>  static void tgid_stats_add_task(struct taskstats *stats,
>  				struct task_struct *tsk, u64 now_ns)
>  {
> -	u64 delta, utime, stime;
> +	u64 delta, utime, stime, utimescaled, stimescaled;
>  
>  	/*
>  	 * Each accounting subsystem calls its functions here to
> @@ -228,17 +230,88 @@ static void tgid_stats_add_task(struct taskstats *stats,
>  	do_div(delta, NSEC_PER_USEC);
>  	stats->ac_etime += delta;
>  
> +	/* group walltime, same for every thread, set not summed */
> +	delta = now_ns - tsk->group_leader->start_time;
> +	do_div(delta, NSEC_PER_USEC);
> +	stats->ac_tgetime = delta;
> +
>  	task_cputime(tsk, &utime, &stime);
>  	stats->ac_utime += div_u64(utime, NSEC_PER_USEC);
>  	stats->ac_stime += div_u64(stime, NSEC_PER_USEC);
>  
> +	task_cputime_scaled(tsk, &utimescaled, &stimescaled);
> +	stats->ac_utimescaled += div_u64(utimescaled, NSEC_PER_USEC);
> +	stats->ac_stimescaled += div_u64(stimescaled, NSEC_PER_USEC);
> +
>  	stats->nvcsw += tsk->nvcsw;
>  	stats->nivcsw += tsk->nivcsw;
> +
> +	stats->ac_minflt += tsk->min_flt;
> +	stats->ac_majflt += tsk->maj_flt;
> +
> +	/* total tasks over the group lifetime, one per thread */
> +	stats->ac_tgid_tasks++;
> +
> +	/* extended accounting, summed, hiwater sampled once outside */
> +	xacct_add_tgid_tsk(stats, tsk);
> +}
> +
> +struct tgid_mm_sample {
> +	u64 hiwater_rss;
> +	u64 hiwater_vm;
> +	u64 exe_dev;
> +	u64 exe_inode;
> +	bool have_mm;
> +	bool have_exe;
> +};
> +
> +/* Every thread shares one mm, sample it once, no siglock held. */
> +static void sample_tgid_mm(struct task_struct *tsk,
> +			   struct tgid_mm_sample *sample)
> +{
> +	struct file *exe_file;
> +	struct mm_struct *mm;
> +
> +	memset(sample, 0, sizeof(*sample));
> +	mm = get_task_mm(tsk);
> +	if (mm) {
> +		sample->hiwater_rss =
> +			get_mm_hiwater_rss(mm) * PAGE_SIZE / 1024;
> +		sample->hiwater_vm =
> +			get_mm_hiwater_vm(mm) * PAGE_SIZE / 1024;
> +		sample->have_mm = true;
> +		mmput(mm);
> +	}
> +	exe_file = get_task_exe_file(tsk);
> +	if (exe_file) {
> +		sample->exe_dev =
> +			huge_encode_dev(exe_file->f_inode->i_sb->s_dev);
> +		sample->exe_inode = exe_file->f_inode->i_ino;
> +		sample->have_exe = true;
> +		fput(exe_file);
> +	}
> +}
> +
> +/* A failed sample leaves the stored values alone, no clobber. */
> +static void apply_tgid_mm_sample(struct taskstats *stats,
> +				 const struct tgid_mm_sample *sample)
> +{
> +	if (sample->have_mm) {
> +		if (sample->hiwater_rss > stats->hiwater_rss)
> +			stats->hiwater_rss = sample->hiwater_rss;
> +		if (sample->hiwater_vm > stats->hiwater_vm)
> +			stats->hiwater_vm = sample->hiwater_vm;
> +	}
> +	if (sample->have_exe) {
> +		stats->ac_exe_dev = sample->exe_dev;
> +		stats->ac_exe_inode = sample->exe_inode;
> +	}
>  }
>  
>  static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
>  {
> -	struct task_struct *tsk, *first;
> +	struct task_struct *tsk, *first, *live = NULL;
> +	struct tgid_mm_sample sample;
>  	unsigned long flags;
>  	int rc = -ESRCH;
>  	u64 now_ns;
> @@ -263,10 +336,19 @@ static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
>  		if (tsk->exit_state)
>  			continue;
>  
> +		if (!live) {
> +			get_task_struct(tsk);
> +			live = tsk;
> +		}
>  		tgid_stats_add_task(stats, tsk, now_ns);
>  	}
>  
>  	unlock_task_sighand(first, &flags);
> +	if (live) {
> +		sample_tgid_mm(live, &sample);
> +		apply_tgid_mm_sample(stats, &sample);
> +		put_task_struct(live);
> +	}
>  	rc = 0;
>  out:
>  	rcu_read_unlock();
> @@ -281,15 +363,21 @@ static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
>  
>  static void fill_tgid_exit(struct task_struct *tsk)
>  {
> +	struct tgid_mm_sample sample;
>  	unsigned long flags;
>  	u64 now_ns;
>  
> +	if (!READ_ONCE(tsk->signal->stats))
> +		return;
> +
> +	sample_tgid_mm(tsk, &sample);
>  	spin_lock_irqsave(&tsk->sighand->siglock, flags);
>  	if (!tsk->signal->stats)
>  		goto ret;
>  
>  	now_ns = ktime_get_ns();
>  	tgid_stats_add_task(tsk->signal->stats, tsk, now_ns);
> +	apply_tgid_mm_sample(tsk->signal->stats, &sample);
>  ret:
>  	spin_unlock_irqrestore(&tsk->sighand->siglock, flags);
>  	return;
> diff --git a/kernel/tsacct.c b/kernel/tsacct.c
> index 48320684c..8b8c4fac1 100644
> --- a/kernel/tsacct.c
> +++ b/kernel/tsacct.c
> @@ -119,6 +119,29 @@ void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
>  	stats->cancelled_write_bytes = 0;
>  #endif
>  }
> +
> +/* Same math as xacct_add_tsk(), summed. Hiwater is sampled once. */
> +void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
> +{
> +	u64 coremem, virtmem;
> +
> +	/* convert pages-nsec/1024 to Mbyte-usec, see __acct_update_integrals */
> +	coremem = p->acct_rss_mem1 * PAGE_SIZE;
> +	do_div(coremem, 1000 * KB);
> +	stats->coremem += coremem;
> +	virtmem = p->acct_vm_mem1 * PAGE_SIZE;
> +	do_div(virtmem, 1000 * KB);
> +	stats->virtmem += virtmem;
> +	stats->read_char += p->ioac.rchar & KB_MASK;
> +	stats->write_char += p->ioac.wchar & KB_MASK;
> +	stats->read_syscalls += p->ioac.syscr & KB_MASK;
> +	stats->write_syscalls += p->ioac.syscw & KB_MASK;
> +#ifdef CONFIG_TASK_IO_ACCOUNTING
> +	stats->read_bytes += p->ioac.read_bytes & KB_MASK;
> +	stats->write_bytes += p->ioac.write_bytes & KB_MASK;
> +	stats->cancelled_write_bytes += p->ioac.cancelled_write_bytes & KB_MASK;
> +#endif
> +}
>  #undef KB
>  #undef MB
>  

Acked-by: Balbir Singh <balbirs@nvidia.com>


