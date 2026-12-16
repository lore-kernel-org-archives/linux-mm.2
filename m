Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49005606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 03:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hIbS7TjK
Received: by kanga.kvack.org (Postfix)
	id 222076B00EF; Tue, 15 Dec 2026 22:10:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CC306B05B1; Tue, 15 Dec 2026 22:10:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 094836B05B2; Tue, 15 Dec 2026 22:10:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 76ECE6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:10:03 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E3EED40851
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:10:02 +0000 (UTC)
X-FDA: 85548367044.09.14CC680
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010021.outbound.protection.outlook.com [52.101.201.21])
	by imf28.hostedemail.com (Postfix) with ESMTP id E8639C000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:09:59 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=hIbS7TjK;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf28.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.201.21 as permitted sender) smtp.mailfrom=balbirs@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797390600;
	b=yAAC8LveTrkIda3A4438e7Ib0IzCp03l7fxV6RFO81vwqZk7Hqqp5RdxZF5mM5WNIDzI8q
	2siI6WDTHb4bL1zmQtkGKXNGECrz8FVyXCG7BgzqQTfnOZe/lwsh5rC9HTxSKQzAQnOt7V
	qnndxyHBQX/Njr1EnunitZ3VoH1N3po=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797390600;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aW6l9xmTRS8gUpSjMEhTMmb7aycAWlogQOQIXy9XBAg=;
	b=LE3f84lJj45fblBiIUzFTpWxoZk14iowu3ifvTyE+PxJV2xuWIRHjz+OpXUzGhMeFkmeOE
	/u/4DLQh5Wx9vPx1LKXqo1rjbRS7s/JLl1i0ZTBFjqRCuFbHMyaI78Kver7uDiUsPNehSe
	5ZqQ7iF1564kO17CDy+32klXy/roDKc=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=hIbS7TjK;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf28.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.201.21 as permitted sender) smtp.mailfrom=balbirs@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=axJ4u2LqosAJiL3p41HKckEYi06JbWr9SyCepW28cnsimMHOF3CqJ0uCGXEtN5rTpa4mtUsbvD5UnudC/Unr+OlfrmHOFt++jsqgdFxd5jDsp7z+Z9z5KLGnV3du3YU8/ZEg9fU1HgXw9se6qcNW4incLRchBzK2rxR2EPFkpo6kH5PvF6T7+40Q3p5ABmoj94voA8BizSy2Ph44lSNBIcg4zmmXNyadMTNW55x4/okKRugN4S09Z6hGcDuRd4GgSPQrfupFG3X/lBE9TG5N1etiszAiS002XC1yY2kNTFqcRRtxTrbTlVJahasXQwK7j699UKdOga60gw9awInqMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aW6l9xmTRS8gUpSjMEhTMmb7aycAWlogQOQIXy9XBAg=;
 b=qm6B0LjAN3XGmqmuHyykNUNQmjCHFycU/wAt0UE0WEkkvAWTmHlAkFou0HFtrepNweYNFIVza4O4ETg0zs9iPBmaRTEl3iFKkx4HJ5hYoKwjS856IPI1EQUF3raIIh9pyotFQa4lmYhasiLv/WQgnLRcskWQx3htGUtBoS03yL2TeaYb0tnMX9MmeFshjvU5cOKJ9sZx2xfrri1yTgD9OzqeMQ3+EHnvgc3ASuDvb64rseEvIlZPRtso52N3tBXAeG24sogmLvSJ50emcWF++P15ltRXuCrpCKhstB6vgyYyFKInorisHonJY1nkF6HsEQHJlsAzE40L8GdrDaF7gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aW6l9xmTRS8gUpSjMEhTMmb7aycAWlogQOQIXy9XBAg=;
 b=hIbS7TjKxZV/CariozwfDbr7zgCoWCMgvmkBVTsww55f5CaV7dzDoJmqLihH8R3RJrAv1FHdD99YQDSuRp1WvM4bMKbZ8fIqrdd2H5JkdfxjcvxywvJUFT8C5IbvZ55qB257+9QHJ57EuzRUZ4DXvBDQvHqqttSq3jh02Ydzo2pmhCBfMWygstTDrTIbIGA0S3ORkFeMZUT5UP+l5OYPuc37WPzhSgNlN0f4oXyZFFaMvopgUz3TFQwi6HVqDR9V9qgCUiTjgtxnOFU4BGfvph1Z2xh4LmQ+mb43dotccGRUiys9KOqIfZTCjUyI1TpbLT10adUxBzYSEtHtSAvEOA==
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by MN0PR12MB5860.namprd12.prod.outlook.com (2603:10b6:208:37b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 03:09:53 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%3]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 03:09:53 +0000
Message-ID: <d23840ab-2eae-44fa-bcad-d4a27032c719@nvidia.com>
Date: Wed, 16 Dec 2026 14:09:41 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 1/3] taskstats: add TGID lifetime task counter,
 version 18
To: Bradley Morgan <bradley.morgan@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, Balbir Singh <bsingharora@gmail.com>,
 Oleg Nesterov <oleg@redhat.com>, Yiyang Chen <cyyzero16@gmail.com>,
 "Dr . Thomas Orgis" <thomas.orgis@uni-hamburg.de>,
 Shuah Khan <shuah@kernel.org>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
 <20261215112109.2101048-2-bradley.morgan@linux.dev>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261215112109.2101048-2-bradley.morgan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MEVP282CA0043.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:206::7) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|MN0PR12MB5860:EE_
X-MS-Office365-Filtering-Correlation-Id: 987a04c9-e1be-4eef-8312-08df5b220e39
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|5023799004|4143699003|6133799003|22082099003|18002099003|261028144727099003|261026140227099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7NYWwNxmc1V7/M1V9dnLY+6Zm+cVUSU6Uat59zV0Ewuiq7PeMZSWhKvGMWuEx76rH3kwxkQqjMmCZXHPuD9ENVLWSdReq4FiiXePpBqDqOnlofZVjlcSgJp3tuZ/rp3Mb8JvBLkg9B/mobRzaVKGgApEzJLMhPs6R6YIRFSOO3ot8O418fq+LiDA7v+VQd4H4onlIVzjRG0M92q4OvOQuvojQ7mSyOV2nTm674hatLxbWaXVhjHBp9PAVq7IESwMXD2QeC54r3s3azOVhhTsudXXe368r83ktDNIwObdCzlCFQ6w5ZMYFfbIusSxTlRvVtZwetmISbvwt27w9c5XxJWqkzXeadfhQgBPbhI7P3d+alGVLmjNMy8Jc6/Lv1EO6cdsHByrE32b0qma0I7XwPP2oPK5tUDGwWRIOfJnNMl1pOUohWtz+nMq1PICmq4rB3pjALq1sdjp2aVR6OScSHPynVN9MhC2jREl9SvATYheqTW3Fja677pANdtZtoOpvpdCTwYdU7Ulp0LeDHJ18vpyolF5E0lpkdFRc0lRea2+qOmm3aLiSbE82mej9t1xWABNDQQdJHa4UlPKK+DoAHwygVENMBrTHu86wRiYZMTcBPKunBrmPY0BXpsOgL/Lm1m/lf9Pgvsqq+mhEqk9L9OjIkvxkStIFnVCjwqTcEI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(5023799004)(4143699003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QUxhOXBEL3dXNStTYVAvYWkvVEJPTElNY1RDUXpIQXBQSWg3bkdCSURLSDA2?=
 =?utf-8?B?ZERDeXJ6T1NiS0xMYnlWd3JQak5UaVFtbjFydHgxc1BnUlhEdTA4SzJxQmps?=
 =?utf-8?B?ZTVCOXNQWXcvTno0N0xvTVpuZGhaT1FaNjg5RDZxbUNVOXh6QjFDcHFlTHZC?=
 =?utf-8?B?YjIzSlJiczU5bE81c09QaWpzdUxkK045YmlRTFF3dUYzcVJsQUkraTQxNzBQ?=
 =?utf-8?B?SDRwVzhBb2pILzdENE9jcE53RzhNYkgwK2RGekRJTHRTaEY2aU5XYnVlZDAy?=
 =?utf-8?B?NlpPN2lycDlGTytVZ2kzZGswNWNFSFk2UHdvY0MwYVgxNzN4bkpuOVhCUThY?=
 =?utf-8?B?Q3RUSnpMNWRkenFpY2xDZEdOemd2bW96K203RkxlcEk0bUlYQVdYb3lRZDFv?=
 =?utf-8?B?UEdGMk0zUzkyRHU3YlkxKzVpQ1VsdG9HYmw1TWx3RXpjTlI2SkJUemJOZ0FE?=
 =?utf-8?B?dGo5eS9lQ04rdUswMVYvTHl2M3M4OEFFTytqMEFIdHEzWWtKclVydGUxamYz?=
 =?utf-8?B?SVV2dUJlR3pkemk4R0xSK3UwY3Z4a0FrdXdNZHluZi9jWkwwTndWVCtGRXZZ?=
 =?utf-8?B?TXozOC9DWnZTVEtKY1NtTUlkVG5BS1M2RkxFb3FXRVU0SjFKVFoxRVV2bVJh?=
 =?utf-8?B?Z0Y4M3Jpd2xIOWRkc0JQRmk1YmMvMGZGck1yeGVLWkhBMWZLOWlYdzg1RUgr?=
 =?utf-8?B?emVjejRWVmIyY1ZIZ3NUeG5ya1BZcHM0ejhKZDVHaVJWaEZlYlZ6QVVaUzVK?=
 =?utf-8?B?ZFlmalNndCsranExTEdJbG1JUUJSVHRNZlg4UzVqU0VaWnZIUXhoUjBodk5s?=
 =?utf-8?B?WkNOcEhWaUoyY3dPS0Q1RjNLZ3FydlRCb0ZvK1BXUXRHazY0QUlUaXBGdlRw?=
 =?utf-8?B?MXhma2IvTDI4NkswSXgrQ1JkN0U3OW4zSFhCUStncEdWemZtRVU4WlZpM0ky?=
 =?utf-8?B?bTBZTnl3QVZFQ1RyTGJ5UExRZlhSVUt2S2ZaVW0wTTZWR09JcVkwNnJnVXBa?=
 =?utf-8?B?bjhIZkttSlExTWdpOTNZZ2x6K0xwNytpL3k0U3hXdHU0cjVmR0hCcTRKWnJm?=
 =?utf-8?B?Nk9LY2MxTU1Hc0E0Z2VkV2FEQUtzSTBBQzZldFZMelAwL0dBenQxUDY1ZFYv?=
 =?utf-8?B?ZlBaVWtrUFQ5Y09SWHQ2Z01GRnkrTktBalBrRjF3RmZYRVBHV0RQZ2RjN21V?=
 =?utf-8?B?Rko1aXRkRUFJbWd5WS8vMGpJSWQwMkcyWDFKYTlyWUZsS2ZrNjM2UlNkbWR5?=
 =?utf-8?B?M20vN1ZLVHhjQ05zNWN0dXp0MzR4NDQxTnVvOUtmWTQ4SWpiUU9tWDd5ZzNx?=
 =?utf-8?B?Qy9EMGlSZk8wb0dKOU9iZU1PVXdIdm91R25uRUNkdlZnUk1nbHBMME9CWEUx?=
 =?utf-8?B?WlVseVF1OEt0NGl2UzQzNDVlWnR6WVIvZ0VtU0JERkprR3dVeHdFVmZHWTc1?=
 =?utf-8?B?U3NFOGhJZVlwSzRIVkdFMEJxMzNPQy9HR3RleWluVTNNTkl2VE96L3FIZ2d1?=
 =?utf-8?B?VG44anROQW1xTldJRkRwa0lhTTg4RDBTQjBIbC9UaHUwUXBmbzBoRitNR2tS?=
 =?utf-8?B?SzRJb2Z1Y29KZVRJL3NhV3dNMEpBMEpmdGJnZDJWQklESkNmSmU4SlZXdGVH?=
 =?utf-8?B?OERZVmp4T0xaTlR4UVZabUlTV2l0OW00dzQ5MEtJV2Z3bDZZR2MxbGY5cWpv?=
 =?utf-8?B?U001ajJJckI0MXpxM2t0SC9kM3JOMzR1MkpqanJqREFnWUhPNW5rTUlhVjF5?=
 =?utf-8?B?NzZCL25STjI1RjFqeXJlYll6ejBSaGZNUmxwMWFoR2FJU2plcGtEK2JHNDV3?=
 =?utf-8?B?cE1JVjZrQUpBNzA4RjZjSXJ4eVRUMyt5L2tZKy8xV25qWXdKS1ExQ1JYVDVi?=
 =?utf-8?B?cHRkMHlJb1R4U1BPQ3pLZUVQOVQ5ME9rSjlReGxHaG01TWJ0dFlpSktPWnFO?=
 =?utf-8?B?eU5kcG1keWR3N2txNi8wdmtQdmxpTjdJaEV6bi9KUUtXR28vNzg5bm0rZllS?=
 =?utf-8?B?VGtBSC96M2pYZEhpTXNUMC9ycEw0V3FLa0plOE8zT0xGL2JTOENJSmxQb284?=
 =?utf-8?B?Z0hnaHhmUlkvMVhEeC9mQlR4ZXNhK01RUWV6emV4ZUNDeE9nQ0ZSSUEwcGl4?=
 =?utf-8?B?bmV5VWlWREN1c3VsN2tuV2w5bVhEWHNNNEFjTFQ2YWZNdDR1UEhJOTB2R0RS?=
 =?utf-8?B?NnNYTXB2dDRRclFFMjhjNmYrR3BIQ2NIUG1sS2xCc2o1VktFK0c5c2oza0lV?=
 =?utf-8?B?TDNFQ0U1ZDI2SE5Sb3dVcDc0Z0p3YlBGcmV4V0dyQVVDSUhubGlGeGx6QVJl?=
 =?utf-8?B?dHA1ZGhabzFQY2RFRGd3Vmw5eHhvalF0d0w1eCtrTHg5cVJHZlF5QT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 987a04c9-e1be-4eef-8312-08df5b220e39
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:09:53.6712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1YL38MpYKAil4yL40PPxSHKuaxnNSLJxBe6phcCCA9gYcDtcQ+XaKBjKto25EQSiAUtSECmWBQhOKB4ciKuCUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5860
X-Stat-Signature: o5jh8kgqyzb75f7jq7aam3jf4zmae7n7
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E8639C000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797390599-676523
X-HE-Meta: U2FsdGVkX1/sikJT4X3eysyvGGMCzBNhArxa5tSOVvK8ky4FA2cXi3VdPSA/KbJMW6i7JQsQ1qlRwpT9fdNrwQzb0l5IQ7LOy0WBPrI1ohBoeBux0sF7rnS7TrU0jztE3zxZYurjCjTlixV6n5hiGlgXeUbVlwa3vrCOxxslUhvqFsZhxOeoePxJq595Fuq2R4wzXPQI+QkkyxEupqqtHYYtHNNJDwn8rl8OmviOKzdsVT+ZUncFfBquYv1+BaLJfnFN0CpatjWemvZB5r2rpRLm1we0cQ/6Hs+urdIpxJSuCCORcCXaN81ad8BxQtjFs1sEwPuTT8KPA+F7bafgwrgTUO38aHCt9a2cS5V8nKEX8A4KD2E+mvvlY9r9H24VG9oLm7pMwmz2+6ecp/bg8+P7yeC8Gn3V4nnS3gEkQVSR6xTxoLdJc2wziWm8UymGlVVY1+qPfiQzzU0m/3DLeNpocc6m7t9fNQZInNc3+ZrhUxOTHYl4kX5snVi0uxCiKbOoaqrCn2D+QLElg6T1YCW3aEOXkffbQdc7Pr09aTsS1uIRiBe9T6YIvIQVKYsI+WfpG+Pn/mQacXtL9tMvV18S1zn+XQM2rJFg48bLoqlenIDFZwRKgygeKiOojrmXITYypJS+ILMt9V8Q8JThZxL6wjj7eE0CcUlxODbonpjX+xCG2gqEqQWZC04E0p5VAldhKtWK+jIAE69fPYQSAZTKoiSAl9Bl/WoRYJkM1bxuosOyT61mHSJ7cQjPy0q51AT83nn2ofT7TZGzn78KX3SchCGjhKopH5b93SFDdy9b9ffz6OI/I2SMKWrft2HQ7oUT5SrC49kkJdcoDbyIaa/OjSlQ2r0usJtrKAJ7lsdhFXWtdn8tcSWtTwksvg9vs1aWMF5nyIGc1L5Lbh/2ZIvllUklp02ajotDvHoBCVg0BD/VJGMbenYtYvej5dr6pv2G8z48gAKEUB599a/
 bjQSJYn0
 I7en3nbAeR3rM7EMUzaCEJO+fLmQtaDfofEgc2zcv8S1KcwT7dVDcQfREnkPksLwt3RC9nWwbcoV23rW+N0Kt90r8K5xjAXnnGSWh2qfT7M/J4+gHhXjXIPm9fHrFYZDfSRYo1okM2DadfGcR/p6hmd4PiCqJ2Ql/rB3M6ltfyf1itXaLlEd61+dxBuUuJTpfrhY2v61E1LHfIOJ+m4QDODfowKxd3HEBAGRJCcxLhYjmjnLWmOp07UclmqJWRofkDa+WRdEmQG0GqcJwM7mqgEGrHnyAjCGBQX3lR/Wt8Yddu8a5fzYbSTGuJncFp9MDQ/UH7luEzVt9MG/R5CgouyjqJLF/Cz2Ss89NWE9X6mO6YxsHl9wBU9JZD2Q9dTrPGM8BxzM/MY1FtOyu1V9Maj9IrLAmGWl1h7K5P0Z54xx9qauze9oitqLCDaqXDcsLS9w6meZCNeOppINPXuoPFH20HK4z5xOHZo3TnTfqfQ2Oh6pqBpKtQt3i/0T4V3UvDwCx7/lVVhIRIr8Xs1W3/0GPJKuaazhf4NTGhm97Z7ZVu7/XU7Dm/tbhpbKDJ41Rdfa300SEYjdi5xGCa6OBHuGTiDgvgxL0GcGOMkWc9b2XPls7I32q8QDXNcq74yYV7Tb+itljBW0O9plXzgRnklIcMiydM0v9JBBqNxkhhQ41MDbOZhJDBaqviVDnaNU32vmkeNVYGDOWuc9QtQSWIZd6TD6dKKTKjpED
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 10:21 PM, Bradley Morgan wrote:
> Thomas asked for a counter for total tasks over the group
> lifetime, so he can get tasks per process from a TGID exit dataset
> alone instead of counting every thread himself. There is no such
> field right now. TASKSTATS_VERSION is 17 and the TGID record has
> nothing that says how many threads a group ever had, e.g, some
> counter you could read on exit and be done with it.
> 
> Add __u64 ac_tgid_tasks at the end of struct taskstats and bump
> TASKSTATS_VERSION to 18. It goes at the end, per the rules in the
> header comment, so old user space keeps working. The tools copy
> of the header is identical to the kernel one, so it gets the same
> change.
> 
> This patch adds the field only. Nothing fills it in yet, that is
> the next patch.
> 
> Link: https://lkml.indiana.edu/2603.3/10973.html
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  include/uapi/linux/taskstats.h       | 5 ++++-
>  tools/include/uapi/linux/taskstats.h | 5 ++++-
>  2 files changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/include/uapi/linux/taskstats.h b/include/uapi/linux/taskstats.h
> index 3ae25f3ce..97c343598 100644
> --- a/include/uapi/linux/taskstats.h
> +++ b/include/uapi/linux/taskstats.h
> @@ -35,7 +35,7 @@
>   */
>  
>  
> -#define TASKSTATS_VERSION	17
> +#define TASKSTATS_VERSION	18
>  #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
>  					 * in linux/sched.h */
>  
> @@ -241,6 +241,9 @@ struct taskstats {
>  	struct __kernel_timespec compact_delay_max_ts;
>  	struct __kernel_timespec wpcopy_delay_max_ts;
>  	struct __kernel_timespec irq_delay_max_ts;
> +
> +	/* v18: total tasks over the group lifetime */
> +	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
>  };
>  
>  
> diff --git a/tools/include/uapi/linux/taskstats.h b/tools/include/uapi/linux/taskstats.h
> index 3ae25f3ce..97c343598 100644
> --- a/tools/include/uapi/linux/taskstats.h
> +++ b/tools/include/uapi/linux/taskstats.h
> @@ -35,7 +35,7 @@
>   */
>  
>  
> -#define TASKSTATS_VERSION	17
> +#define TASKSTATS_VERSION	18
>  #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
>  					 * in linux/sched.h */
>  
> @@ -241,6 +241,9 @@ struct taskstats {
>  	struct __kernel_timespec compact_delay_max_ts;
>  	struct __kernel_timespec wpcopy_delay_max_ts;
>  	struct __kernel_timespec irq_delay_max_ts;
> +
> +	/* v18: total tasks over the group lifetime */
> +	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
>  };
>  
>  
One note on "old user space keeps working": the struct does grow by 8
bytes, so an exit notification carrying both the PID and TGID records
grows by 16. Please mention the size change in the changelog so that anyone with
a fixed-size receive buffer knows to check. Also, have we tested that old user
space, I assume it's with the sample with MAX_MSG_SIZE set to 2048?

> +
> +    /* v18: total tasks over the group lifetime */
> +    __u64    ac_tgid_tasks;    /* total tasks ever in the thread group */

Nit: the two comments say the same thing, one of them is enough.

Also, what is the use case for total tasks ever?

Acked-by: Balbir Singh <balbirs@nvidia.com>


