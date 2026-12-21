Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 215FB606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 20:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MLN+Y9xx
Received: by kanga.kvack.org (Postfix)
	id 46EDD6B05B1; Mon, 21 Dec 2026 15:40:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4473A6B05B2; Mon, 21 Dec 2026 15:40:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 338E06B05B3; Mon, 21 Dec 2026 15:40:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E957E6B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:40:33 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1DEAAC1567
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:40:33 +0000 (UTC)
X-FDA: 85569158346.13.8E72107
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010045.outbound.protection.outlook.com [52.101.85.45])
	by imf29.hostedemail.com (Postfix) with ESMTP id 2C3BE120006
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:40:29 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=MLN+Y9xx;
	spf=pass (imf29.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.85.45 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797885630;
	b=NxPcr2H6bAFNQTMmJvy1nvchya884Mdxz/Kfv47JMjDkVq8VFkzOXtmStJRWf+IEW77kUT
	eaFXHNYUCaNZ+vIFxaJu8VhBk3viduWKL6ddmV+Greg/axb+N33kk9NdxhRamYO0FggvJY
	biJfjHVhswWDx1tNtAWKuak+Hcaam+4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797885630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6aNKsPptm/XFT0Y/G7VKu/7kqktQZ3xF9isSjSsnLJE=;
	b=Rzs3KFd4RPgNJwhjHJ9qTcFlo3tUFRc9pEwNuDhxYryA1YR+y/RguucY0FCLdiZGm0pXpA
	/erstfD/ksb3DNGb6vbOqAXgzjqjQgKuiLQn0e3KpaEJX9TtGj3anoxhrJ5rNAeFXq5kMI
	zyUyz8vakE4hG0yTqXAZGvJ76NuHUgQ=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=MLN+Y9xx;
	spf=pass (imf29.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.85.45 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xhR1XtMJPzLJX8SwQ2R2nIiMQoqJsc/5/ZSMvyTM04sdnPYg6BZQCqr/5rkpcvbNyWIfoQ1wWHCfPVYHxPxbWF0myhWBkqrbiPkX5cSQhznV0NdfdHBzTzhgUxCdPZgw26mD6N3y8YUiiAkVhZwrMReZtkG954ESR146nu2hU4gdyIqTSu1WXnlvblks45FQP3uBCXYMq9014l4NpNJRvD4JUQ4E1rdzrttByj0Ql8Dn85QLsp0o+8Jk+UrZVXpsnshkDMjMzdnEIlt+BfrZcxvJMQYMsGlhS+NZDzdy+x3pNwyNBCcIedCPPpmggtpWVKtmWtteCXOixXUMx96yvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6aNKsPptm/XFT0Y/G7VKu/7kqktQZ3xF9isSjSsnLJE=;
 b=GWDmYkOVzWFVWkC4alvUP5HLp0IMTU35nZL5u04q6BZ7q/sF8WGyqOG356/8befEYnaJ0qhkR5wCR0w2PRsO15TlEjdVqFSMD+Tzs87a5FI1BYtP318KajshCwOzbuyK/ALyK6IUxM8Ck9c5S1ph1QKuGjsKTMdoCniheK2BUvjh6zmvalqvCdBSpt/4Dh+kLFxoKaFPByNjSk8pE1UUok6q+CRyVJ2fGJyx9XfQAQ2fTQPbFZ0Xoe2RwvFcvZ8cJuR0RGUhTbkBgTTNbWc4RiGXUxUOP1YWjxJnofgb80DUisZKx93czcTkROzTTz92HQ3Fziq6RnPzymWRJoIfQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6aNKsPptm/XFT0Y/G7VKu/7kqktQZ3xF9isSjSsnLJE=;
 b=MLN+Y9xxF2HdUseTTjC/RRWS5lRayTTRZ1kP+GtTR5ky9/VW82lakhF1Ri1HNQK4qmZeNRDZLD9imdpqenAA9sO6JccQ+QAOkWBbzRSu6BQnm/Dq7ytV8MTG0iKMtyv4NnIuTDlUksvq0u/vH/+00PxHtr/AxCSTb55QGEFcG2+t1z6pQSCgLyu1kVNqo43Rn8ASOnS8B9XHyUbhcfQG57VQXko5ovk2DgywBWUg/3ounkFj18QzQEt5k/bjGKsD1bxwzb9ULY4UPpNVGQVKAKrbI67H0redbfzLhkzb+Pc1tGJEXm1vPWN26AHBN8BZzOi0M3vnGGYQ+3Tc81zSkA==
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by PH7PR12MB8426.namprd12.prod.outlook.com (2603:10b6:510:241::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 20:40:25 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%3]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 20:40:25 +0000
Message-ID: <4ae2908a-4299-4683-b9ea-3957e7f66c8e@nvidia.com>
Date: Tue, 22 Dec 2026 07:40:17 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/migrate_device: skip migration when dst is compound
 and src is not
To: pavee.zheng@gmail.com, Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME3P282CA0136.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1c4::14) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|PH7PR12MB8426:EE_
X-MS-Office365-Filtering-Correlation-Id: b09808a9-52fb-477c-092e-08df5fa2a427
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|6133799003|22082099003|18002099003|10067099003|261009223027099003|261021121427099003|261026121527099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	KZ3Sm7J0vjAkkgVE//KYQWl+dgv1em+BfIQvKRoPMyA+QP1d0H/tf99n3PjxK4gjJUhngppl5DnKFFCZUa2eDGxH4Se49QhMc3eEWmzoJ7fImFgKKhNRqRg9n1HHWWUjYJUd7dSIXHM1xIxSe0FQb4F0GUIaB8vYPnuJf9QsBgQ8t69r58iJB80kvYgeJYrvW17fYA72MbgXOAei6eLYV2oSvNzoBS1uE1LxdJQ7IFmk3XyI6HpwZMrZF8L3HYU2/10yiGf7WcVTrBFS0W7aFJAo/HN2Ba3A48ODl9nTqSzK4YjyY529ErgwjD8RJXtJFAIfblAnzEYaZ+FvcsOYK1UHc+QyyNsD8MI4dNTLUmMoSIbyLtLJhZ0prST7J+SJOAhiEupPn6p+PaO6f1rTuYBQ1nSoUPWtpIzX3RkdJ22NSjQP155iZS3xzwC7PCcP4NMJz0JvwkQ1Xhe5oNjJVRNYTiMquNrYhGvVM0raSk/1zwYVERCIBQWyPWUPE6MAtJP0Jxge/gshUDwzr2EPHkVoN1+vkFea70SrxvGHJhcdrce+iBObjz6/1649dOkQQWSzwXVNawJt4TNARtZHMIs9fAU2j4Y30iIqOUkt202j0FhxmKgU+d8x4TvBaiSYJZR4iwfGXaaMPiJEctus5w6Pa5Vl+krgi7CsA8XvipI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(6133799003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OWQvd2thL2hvSUwyYlhtRWpwSXJPZ0pESW1iOGxzTG5hTHdxMWpkWVc2bGxG?=
 =?utf-8?B?aERrWmhIVWtVbWxobGdrMnFJT1RYdWNrNE8vT3ZhbHJHbmRFYzMrbUxSdFF1?=
 =?utf-8?B?SDduUUZKTFlTY2hLdkYyT3FtQUJrL0o1Nk1QU0V0SC9BWmRleFZKVkt3WW85?=
 =?utf-8?B?YmZwTk8vQXpPMTBldC9CQWpXbEV1LzZ0UEgrenZTdTUrS3VzcUIyV0FpeUli?=
 =?utf-8?B?aXdnallYTThPN2hWQXdiUmlXUWdUZGRZYjdZeG51NENkUEt4dmlGUTlLMU5C?=
 =?utf-8?B?WVdocmdCVzEydW1oaHFKeGd1MCtaVmh1K0VrVVFhQTNFL1Y0QzcxcEVuWVlO?=
 =?utf-8?B?UmpnR1pGTHEzNzdzSUVmREdqVW9YUGRnbEtNYVl5U2NwRTd3QzFzUGwyU3JL?=
 =?utf-8?B?Q0orRjh1bUFRKzh2Y1pIems2UTJDVzlhMUpaMVczSzArQ3BzdXpTd0dZNURj?=
 =?utf-8?B?N21tbVArcC9JbytNckJSdnhyR1NwcWE4NmpCWUlrT2F6THF4VUVLMWFhUzZD?=
 =?utf-8?B?d2J4T0d6S2ZudG0xZDRVMk03d05DWkpkTTVNZXVaLy9aLzRUNzREZXJHT21r?=
 =?utf-8?B?d01mY1QyZFpROVNqNlNRY1ZEUGpoMExvZUNTZE1IVksvclRFaFZRK2sxUit1?=
 =?utf-8?B?K0ptdDV2NXdXVjh3WmNYdnZNanI0QUEraStoQmw2bEtvTGcvNTNBUUJVUjRK?=
 =?utf-8?B?cG1oSEw2RWgrb2pKUEdHYzRDY0hWVUdSZE45bVBrakVnN29RNktsNHJBUVpt?=
 =?utf-8?B?MWpOSzRRZXZUUkN2YXBFMFd3RlA5NUpnaUlZV2YzSzZWcUVJcmhQY2FIVkNY?=
 =?utf-8?B?WWE1alhwM2liSjFCSHdWajkxLzUyb3hMVDZ2NWFXLzI5MlhtZlBPY3hmaFFF?=
 =?utf-8?B?eG9kOWFud1N4SHk5czBBTFdjR1pVc2JtWk1Ya1VWSGRvUWN0bXYvZ3ZmZ0Jq?=
 =?utf-8?B?QU55T0E2V0plREp3VUtleFc0WFd4OFZyRGVwTklqb3pHTzVTSTQ1QzZwU2xr?=
 =?utf-8?B?V0x0VVBQMVRVSEU3YmRGVmgxNmdmcUxRcVRyc2duK0dteTBTYnMxOVkrdG1F?=
 =?utf-8?B?TjNGalFLZlIvYzJucVMyQ3YrYnlrNlVEKzZzeUtvRVp6QnpvdFBjZDAwZnJw?=
 =?utf-8?B?Vml6Z0tVM2NDVFkxY0xjRi95Wkp1c0tDS0pxUFIrTFh0ZnpjVkdYOVN2aG1V?=
 =?utf-8?B?ZnB0L250UmR6MlZ5b2pJcXB0SVhXNGNKaCtBQktiblhYUGxvY1pDUEhGUGxY?=
 =?utf-8?B?d043UUU4VnBodEd6S0FyTHpvZFlCdUNpa3dkMWRud1VlWHlSL1BwMFh3UFR1?=
 =?utf-8?B?bEE2YlEwMmxGWmh3WE5nOUlKNnV5czdRS2QwdlZNNW1yVlRkbGNuNDZxeVVx?=
 =?utf-8?B?bTA5L0o1OHlCTHk4bk1MemRTb1pqLzdEZ01jOUZ6NVBPdWdRbzJBRk05UUlw?=
 =?utf-8?B?aUpMREhrL3JlSTMyVUkzWTZMUE5XemlqUTdQTENNWTc1eXZFNE5yZTFuM1N1?=
 =?utf-8?B?dEh6YXViL3M0cGo1dVBJQ3g2THI5bVJ3MlY5UlUwemVSV3poUzd2bVR6Tktv?=
 =?utf-8?B?aldBbVVCbm9VR3JlWEI1ZVJKTEw2UFB1VWI2N2FaOG02bkdsZW1aZ3JIMjlz?=
 =?utf-8?B?QVZERjhDWHl4Zk85UkIvMThrVkxNWUJiRGlRUksxRTcxdXgzS0lEYzc5NERL?=
 =?utf-8?B?RG5rZmhwaE81U2NZSy9GUkN1T0dDWmRzUmtwZjJhS3c2TWFPU2JtWURsSFlP?=
 =?utf-8?B?MFFOQnI3RkNUNUZ0UHFLWkpMSGdhZFkydTNTOGQ1TUdDMHN6amJwL1FLYkRJ?=
 =?utf-8?B?WXpHRE1JRDhieStHV1N2TDM5WktNYjBIVis0Tk14SnZ2WVEwUWs2dkVnc3hX?=
 =?utf-8?B?YXVybUZSbkEySG42MXVCYmkybkpwdlcrSU94c0xTa01qL0ViSTBKQm5RczNE?=
 =?utf-8?B?T25XOW1MWUlqMXJBaUtiRkE4ejF4R0xUbmRNdkxJVHQ1QW5kSVNUQVBXbW1P?=
 =?utf-8?B?RHRmZkliQ0pmbG5EdUoxYUFhZG1CVVFBaUo0ZHozMlZDSHR2THZ0QjY4TVpr?=
 =?utf-8?B?Nllpc0pCOXpWTHpINW00dXY3VURhN3ZuVWhicEozemVkMHl0U3ZWUUtmM0s0?=
 =?utf-8?B?WjN3czhqNXd0L0paMEdZSDRxd3RkQUN6Vm9tRWlqNjA4MFJqZ1JYSFZXUTJ5?=
 =?utf-8?B?aU1kTW1HWlpFc0VKRVZFeXN1TW5sQmQwM2pFQldseEZ3U0JtMHRnaTBTM29i?=
 =?utf-8?B?SnErekYwQWxnK0RyV1czVUwxcXUrZHgwUG9SOVgzMFJsa1IyM2dqT0lVYys2?=
 =?utf-8?B?aG84YXBLNnFvTVZLWjQwdTVVejhYSU0wNCtIU0s0dnJ1aGdvRXRiZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b09808a9-52fb-477c-092e-08df5fa2a427
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 20:40:25.6146
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aeGb+8iRpZF1j2RMjW38iJgFimYSPSwJKjWakPilfzAQoOI8O5xCOF9cN+k8TpndGDVCRTqcuZ9PVypenqVHFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8426
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2C3BE120006
X-Rspam-User:
X-Stat-Signature: pa8yzafma4ia6hst77chehqdxpgxnczb
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797885629-275793
X-HE-Meta: U2FsdGVkX1852rJ9BfuocWTyhKRUG10LVIjcuVPL/DNlNVHhULUYNf8cuVKBdJICmLj8Ax0rjCLtT99dJU3nxGVq4RWKlA+zgVC4/gK0nJURUHKeZUyfVr4NUNWGCRsJnOHrX8piqXYVnrjm9fKTKqjYTDFIBeVUxNkq1cG+Z8I7tIlpbGlMCBi37Dmm+R0mrLuZ3raAWRRsMutcW+3xMYGJ+kkWjyMKwmOWQ7uapcttRMOn0lmPdtcxWUmOMReZt69rqsxB//xXoDWbxPQtaB0SL29ebg39Loglbfi785T02tGitH+wChflND6GFljNob/6IF+LAtC/SZ2aZQxV2G8cPZEKLiVRNOSCdRzlraNLQfVLe0+PlCLCo+nBPi9RyagM6rE7aksHUxO4clVejJaIY5jiXFKQmk7D7g86x12/owmf5rwebNoocvILOM2jaXUFwMTsG2zo7zNsphT/btlvyKHCR9nsunO9xGxVaeeayL6HdoMZ5YfFT0Rea9xPdM/0t7Y8DdlmpyFYYGcAuBa3J5sah/yjPYF6/Mht3thpwa+XFQNrjj4YOWHLfBUluq5oQAO5HKv+pGD2DTJxwANYkQxDRa8crhOOntWIfWwjCN8XROssO4+9DfPdNDFtJCUaRw4sC6+RJwb0z5J/KX4VKOR09+jgAhLNuHp51ZoXGZjSeKesf6p04EW3Ak8SKfaO08gzKHlxl8Es93L2TuGAWX3EuUP2AUw7NyMWcRxZyI63gdWOgnZkFQafmfA6MGoRmUlGgQlbzs5YWqlTNX2F6WrukyBlCH6oThRsfPKXKdtXtreyV4xgOOFN/NpMC0qngb0LEopcykmcCBTnZhvq/VC7w+uin46mP7I9oalMjeGZRVjuZt1gfFza6NwS+xaJN2ZR30FJNE4eGOvXtLnTHRA7xM/xe79lX8pfoimEhr5vgaxH3gjIxpQIc+7p6RixAK+2wI3D7hLWaaH
 7G17GNQD
 2s1BW6++2l8dOEOs053sa1p0kJtqHJSL4lnUyUITDnb58a+nxS3pu1WiYhMaQi1yjRGpHp4cbWAm4pMv0oCoUVpQR9HrffGEHBbaMPF6vbj0WZEUR0xbCGCJQBV72R1j4pUS5CEarteYIXqaPvVPAB4+OCHs8ARP03SQ2tF3kuThFrVjpmVKWIbGTOsU8pgFMbG6uMBVG0SNyjJK47q511VASNhxb48tqAXfIEdgNsDyJS2xM+5GFHvDHE0H0MgWv5Ptqo33CmJM9l77vgOnPdYlj4kPZs53eRmzUdkXQgqSrsPUhKdSy3xiTzeFRx15WtuxjtPLWNE8hTgeM0KEr67pCfVQ/3h+baDZCwSo3fgRGfvZJ7ft5DMjd4U1M3odMDSK6KWfcdv6GPnbOPbQbo45BH79dmZIpeEsOeBZxUsZljt9m0IiI7NkJz81/yP6Hpej3ycbN01tCRQ28JkWFAk03WHfuZvPthmWOqDq/OEBW7+G/kbzEuyUAG9J3IBN/DbTm1pLyIdsHDLvGk5Tj4AmneE/K8UbeiBh0pwRyrEbvNO6lCCmmeYejEyG56FF5jmIFepp1VHfMQcJcTWkMILr8hwO0EdTILnSCEN7fuM+yaOXe4Xh3Pz1i76SmAdclXJQICAKckaXsuxLEV+ciOVTwiPl9PhQKRVq+0n7Z8GrCymnRJQzcIpK8ZRLgzpXUWl4SlemkY1XusrVHOm2winAvKo7YQMqpDPXs7nfsb6KZ8CJDwTuvm4oNcVCF/3zTvEiuV9gsFf0A2Asm2e/N0gAWU36BgoZSm5TRj/ul9zT4ZGEzaRz/tK8DSwXP/tlfIRn+k7Qzl1/Q1WcZ8JkIfJi3A5qYav+2K302BJiDBrwNPG0RfT/rToGis/Lbm1vsActJuEmU5xRQJay5g7tE4lr7KYBQwx+94qcWKDU4AOtThCA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 1:32 AM, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
> 
> When __migrate_device_pages() sees a destination entry with
> MIGRATE_PFN_COMPOUND set and a source entry without it, it clears
> MIGRATE_PFN_MIGRATE to abort migration of that entry, but does not
> jump to the next label.
> 
> Execution therefore falls through to folio_migrate_mapping() and
> folio_migrate_flags() with an order-0 source folio and a compound
> destination folio. With CONFIG_MEMCG and CONFIG_DEBUG_VM enabled,
> mem_cgroup_migrate() triggers
> VM_BUG_ON_FOLIO(folio_nr_pages(old) != folio_nr_pages(new), new).
> Otherwise, folio_migrate_mapping() copies the anonymous mapping to the
> compound destination without accounting MTHP_STAT_NR_ANON and
> mem_cgroup_migrate() moves the single-page charge onto the compound
> destination while clearing the source folio's memcg_data. Because
> MIGRATE_PFN_MIGRATE was cleared, __migrate_device_finalize() then frees
> the destination folio (uncharging a full compound folio and decrementing
> MTHP_STAT_NR_ANON) and restores the source folio with its memcg_data
> cleared.
> 
> This mismatch can be reached in nouveau_dmem_migrate_to_ram(), which
> caches order = folio_order(sfolio) before calling migrate_vma_setup().
> If a concurrent partial madvise(MADV_DONTNEED) splits the device-private
> PMD after do_huge_pmd_device_private() drops the PMD lock,
> migrate_vma_setup() splits the source folio and populates an order-0
> src entry without MIGRATE_PFN_COMPOUND, while
> nouveau_dmem_migrate_to_ram() still allocates a compound destination
> folio and sets MIGRATE_PFN_COMPOUND on dst[0].
> 
> Jump to next after clearing MIGRATE_PFN_MIGRATE so the mismatched entry
> is skipped (with nr already 1) and __migrate_device_finalize() cleanly
> unlocks and puts the untouched destination folio while restoring the
> source folio.
> 
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
> ---
> This analysis and patch draft were prepared with the assistance of an AI
> coding assistant.
> 
> Compile-tested on arm64 (Debian GCC 12.2.0, defconfig with
> CONFIG_ZONE_DEVICE=y, CONFIG_DEVICE_PRIVATE=y,
> CONFIG_TRANSPARENT_HUGEPAGE=y, CONFIG_MEMCG=y, and CONFIG_DEBUG_VM=y)
> via "make W=1 mm/migrate_device.o" (0 errors, 0 warnings), and checked
> with scripts/checkpatch.pl --strict. A full kernel build and
> runtime/GPU/HMM testing were not performed.
> ---
>  mm/migrate_device.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index b4660eeb975a..8b6396b666ec 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -1223,6 +1223,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>  				(dst_pfns[i] & MIGRATE_PFN_COMPOUND) &&
>  				!(src_pfns[i] & MIGRATE_PFN_COMPOUND)) {
>  				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
> +				goto next;
>  			}
>  		}
>  
> 
Thanks for the fix

Reviewed-by: Balbir Singh <balbirs@nvidia.com>


