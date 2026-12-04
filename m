Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13076606A689
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uMwOzkZj
Received: by kanga.kvack.org (Postfix)
	id 0F8986B05BE; Fri,  4 Dec 2026 06:13:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D00A6B05BF; Fri,  4 Dec 2026 06:13:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED96B6B05C1; Fri,  4 Dec 2026 06:13:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9CC006B05BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:13:14 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 267311C23B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:13:14 +0000 (UTC)
X-FDA: 85506039108.29.6E4B08D
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012041.outbound.protection.outlook.com [40.93.195.41])
	by imf18.hostedemail.com (Postfix) with ESMTP id 34FEE1C000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:13:11 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=uMwOzkZj;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf18.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.195.41 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796382791;
	b=7bnQ8/BqVjq8uHfQ5IzaUBgeErx+dMi97vWNiYXWKYTgjuBNDIuLCuXLtOtSCs46I5HIYo
	qLxn5pQZxTNYZ7+g0mpkqGJdbz45Aq7ySIHVHxfXw8yR3Hene9yuG/2NeYHKhIs4NP3xWi
	F2z8AYfXRpQtzKq3P9otT96MRrrTrE4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796382791;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x9VOnQuG0JZnufCFKTed4ztdlxGobZ2zchc7ql9YHIY=;
	b=yk4CQz8PYx/LVhDY58tm+PV9UHSAjWHQv5ihP4uElP42EphFyIJYx7PNJsf8eT0olDaDKd
	OnS0TqYTNz2ZesgHl1N/5QET9zJRVvv7fPShT34gnPgZvBpway1IZGLCR31Uo1peBsQaRM
	UktNcS6mw2rNRAva+ETCRSdZ+fGG0BA=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=uMwOzkZj;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf18.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.195.41 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WiZ6yyLaNqr2tSaU2mqKoQWO4S572VaCCWgZSw+c0Jm+Jh3ymrbhaLfr5jRF1m8vywcqZg6y6K1+je3qDK1MwlIl7iZxpYxV+NESU4RpcA2GMlXODscBSptzm1DvxjHHTGwok8hjr7k3vuHiodOgbFsGfRbwLicj65LU1zX/01IsTsLW8EmE8k8Uldqhxx0R+oD6CeSFTfysSRNNO330muV0UGZhWWdxozPskKCbIagWKMX94bdb6iTnNtnD6qy6Ey0f1mAytpAbeb4/l5NbhachKnB1imangXIXkMsYl0/GE43nmD0N7gsOAUQcNok0rISOkV60N8CvFV4EQB5K+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x9VOnQuG0JZnufCFKTed4ztdlxGobZ2zchc7ql9YHIY=;
 b=wyPaZhtvIPgnr0KtVaWle2rR2mfA+SXvUoIV6vrs3xg9PepJKlpqWmhQRFKQYnLcjQt8gSHlOFNJ3idYdjBzFIyCznYiS0Cp8VzFvrZVZqud6RCNQOLNqK52h2qMDuWeTtYbWDzys6/Wk/L3ytx55udiYmaOwN5HhwK3A6n5PKzEGqu643AD6rCxNMpiMls+dTJgYpqmKAH4PHGdEHxV4MoDPJB+GzqJXi8VHTLw/FfytioFdXwV2R/S26Af/6N9Wb8JU8Da4VaNwSGCP3jBKkbNd3CcFfj3tRfHWjLGqH4eXpLySlceVWIsPo5+Yp2lg3MubviZm7wuPZmI59xVCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x9VOnQuG0JZnufCFKTed4ztdlxGobZ2zchc7ql9YHIY=;
 b=uMwOzkZjLa0zqAKXaDGowQz7pYLkJ6RqPYlftfIf1WJVKxV/S64RwoPmlRxu7F60uALnsfmObCpTl32mY/GlvXoNtm5472/R45C+xvtf7XCFpVClSRCu46dAFNcMuQT4172hZpMxkp5j73FpMuNew53KpVC0VyK/+tGgPXwWMa4=
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by SJ0PR12MB8165.namprd12.prod.outlook.com
 (2603:10b6:a03:4e4::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 11:13:06 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 11:13:06 +0000
Message-ID: <fe202c01-d6b2-4095-bd38-7f48ee81be6c@amd.com>
Date: Fri, 4 Dec 2026 12:13:01 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: Dave Hansen <dave.hansen@intel.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 rdunlap@infradead.org, linux-doc@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, Ard Biesheuvel <ardb@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com,
 Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>
References: <20261203113547.250526-1-pankaj.gupta@amd.com>
 <6d2eb0f7-a071-424f-84ea-f6a0429270b3@intel.com>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <6d2eb0f7-a071-424f-84ea-f6a0429270b3@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0416.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::19) To IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|SJ0PR12MB8165:EE_
X-MS-Office365-Filtering-Correlation-Id: a3a09559-d227-4fef-bba5-08df51f7923b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261021121427099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	l3klif1Kk8BN4tuKrPuJ8ds6cb2LXysQC8lQvt6kcdkwS9geqgqyev66dZt7EqMs9dVCSnQbwGfeKD4y8qmZpxh2/+L9f8iTxotNBUB46BwCx9NFGO+xJe1S5+8lXXGCOvloza01caxqSZ4hKZNzc6XsFV3C8mWtFrYIWQ93RAxdgISzaTboSfngxtTbJp+I9z3ES/1I3/JMdwBRVSjJO1bMPVKbRyz3kR4yP/70D27ZyuN7RMhgXciR3RziSzLGQ2unnhjJNrFix/51OV+D3907Fsscxu9ye9omifMa24iqnBE2hK/66PPt0VbeDhbXcxsvMKNiJlsfxn2TZh1A06haIDrNrupEw/CRraLZkXHJBPL1PcInPCefgPLvFhJ/xFyETciIOvRZ8zTCy2GpW9Lq5ZwL8Ptyv7aC7TKKvvyoO1bsriOzEKHlrejjV3Kh9zIt0S0YJ6J8N/sHJ7/M3RBo3cvG/jAI3kE3bTJFmXNh3/l+ZMkr5w32kdiPJGl3zqHUt7aM3oHAuMhqw0RKDPJV31XqFoNA/5QbVkCq1+J4VAXAxdRP1/aial8Nkp2xl1h/YNUCG6tPl4OCah6mSJ+ug2+rjG6qTqdaxUUFgzLsQHPv25Lhz93BIgZxXw279tDML1G0sv/YxOtW5uDBcw3mZf0mhf5c2pTxivki+RM3vU7mHbc8N8fZZr2VmcusP8PDVnGVhgRX7uo9/CllYQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261021121427099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MUFHdC8wVzhkZWRoOEM2Rko4UjdYZFM1ZzBhb2VSczhmSTRlcHNjK2c2Yndr?=
 =?utf-8?B?MDRHaUNudzhIWHQrdlVXdlg0U2o2ei9PNGxQay9DRzFiMmJYcFRqdm0wNXJz?=
 =?utf-8?B?UXkvS0RLSmVDVFlyVzh4RHFuZ3BlTXh4aVFXK2Q1NEdtbmsrRTRKMDEyblJZ?=
 =?utf-8?B?SllQdTJrTU04MWRXS2o3S0UrUjgyOGN5Q1R2Tm1HcUZnb2VCQk5JL0pLVnlO?=
 =?utf-8?B?NHltbkJKd1dHamY4Z1B5L2svaEZKTHUyYmp6cjE3NUQ4MVJ4R3hlOC9SNUNI?=
 =?utf-8?B?RnVvRHVsSmpKVDRUNjNmTzl0RXJ3T0tibWRsWVJPNThzK3dqc3RmNkJNWnk2?=
 =?utf-8?B?R0RVbVJCaEVYdFltUmtNNjlTU0RBWGwwUXRCR0F6Qzg0ckhwazdRZjhYSG9o?=
 =?utf-8?B?OTJ1TkZmKytWR05CKzVhQkg5aW0ra0s5cDZ1WEs3QzBFWWhBczg4aCtUUmtz?=
 =?utf-8?B?dlVTTUxadTh3VEtGd0syYnhJRTZDc2hibDBWMFdUdDZkUTN5SXI1UE1lc04y?=
 =?utf-8?B?UENqU1BsZ21ZUzFROXhwTktoSHBSWk0wRUVoOEV6OUJUbUxQbFpSZVduOWFS?=
 =?utf-8?B?VFlYdzdFTUliRUFVbFUxdDhSa05nV29FcFBkK0R6bDZvbDlNTDJ4bHU5WnB6?=
 =?utf-8?B?VFZlank2aFB6ZDRVY0VBdVpsMTRjcnVlUDMyQlhjek1yWlUxYmhNZE01YnBj?=
 =?utf-8?B?Mjk0NktqZW96VHBra2RDSmNKVlBYK1BScmdqeE9QalZrZW5CcGt3WVNIY0tP?=
 =?utf-8?B?SVpONkJSOW1QRUkrZ2RRbDZoakRBUEl6UUV2RUROUzhVUUJ2RE82cDNLSTNV?=
 =?utf-8?B?RklubG9ERU9kVnJmT2pOc09KRTN3V3dmY2g1NGk2dWlxRkVzT2NxNHNqV0ZR?=
 =?utf-8?B?eGMrNXBaWjVhZmNON3lNcXFQNVJQOGpNd0pibC9JNzRNR3ovSStSWFdoVWF3?=
 =?utf-8?B?YlJYM0ZlWFBTT2h2eEY2TUYvWCtoMms4MGZITUNZc0pQcktHbFlvWUd0WDdr?=
 =?utf-8?B?TjdZWitiQ3dWQTNRcFFnTkhCTDZ5ZUFMeU1veWhFMzU1VlpNNXBEbHRQd2Ix?=
 =?utf-8?B?ZVNNd2NzNEJEMGROK1kwT2ZWTXh6Nm01eDJVQlhoQ2JSTEhTSUxPbzgzU2dy?=
 =?utf-8?B?ak1objBIYXN2WUorVWNnZUZERHZiUU5QUk00c2xIcTF3Rk5WT2QrZ1hjM1Qz?=
 =?utf-8?B?UXltZEpNYWpHQWxzMjdLaVpZelFYaUthYVdlNzVZR2x0T2VPR1pFN1pJWTFD?=
 =?utf-8?B?TnVmSEdTNDFJaEJQdVdZVEgrTVJRM1VJTW04cjJ1NG9PZnZJUk1tQnVKeTJW?=
 =?utf-8?B?QnNiQUtyNXN1RllXcWxpcnUrWlZEZVE1cFRKQnF6TUgyRndVMDhOL1dwSTRI?=
 =?utf-8?B?YldVWFJleDJOM3BSTEdJUTJrOGZFaEE5K1ZKZlV0VEJlVjF4MkRSNjZ4U2dW?=
 =?utf-8?B?TVdQTU10Z3oraFVUUThLU2tCQWxxcEZtVGw2MlJxQjNGUGV2b1VYZWJPZ3BM?=
 =?utf-8?B?WEc1RUJwN3BjbzUzLzJJQS93SU5Ya0hidHp5M0ROVE1BWCtudVhVT1NxRnU4?=
 =?utf-8?B?bHdFQllHd2FBeWxML3V1VmJJaTFXdDRiN0dvRXVpT0l4a3p1Z0ZPeFdySHVm?=
 =?utf-8?B?N2psWDRsV29FMmlrTHIwNjZySlV1Qzg4ZCtKQVhscmFFQ085WWNldkZyZnpO?=
 =?utf-8?B?aWtzSkRmNS90VXBTdUI2bUl0MHFtcGNaRWJlZTJueFJtM0xOQVQ4UGlJelBw?=
 =?utf-8?B?ZFM3Y21IM1RoTXZxT0l2QzZnRHkzeFNOdXh1NFd3ZW02RjZVK0UweGxQYXBi?=
 =?utf-8?B?WVQ2QlM5VjhQaXZCaGQ5M2gzMTJPZ2dWTTEvdG5CWnBKNmJEVGtjOGk5ZXJw?=
 =?utf-8?B?OUJhSGZmRmVVYjdxMEliblkwN2RoOStHZ3dyZGRjVENIcHJPS1p6bXR2Znl5?=
 =?utf-8?B?VXVLcnZZSzd5dFlsa2pvZ1Z5V1IvSWlpYXBoUk4vdEZLQVk3RlBsVC9oMkhX?=
 =?utf-8?B?dkNuOEhsUldhZnFhOXphNFhtRmt3dG1tS0lTVytMNEtoL0pSKytMVHNxaGJk?=
 =?utf-8?B?K3E3ZTVBcFpjLzR4V1JEQmV4MkRnbUhlSlVnUjhGQVBQZEo0dGJhajVYOERK?=
 =?utf-8?B?SUZwRGtkMnBlQUFsVnN6OHlxQ0ZsZnJmTlV6bWZzVmxTSGwrWUFZMmY5enhS?=
 =?utf-8?B?Z3ZRYzdBM055M2hPaGx5Y2FiaENNdjdNbmNNSFcraW5lWFROZFg5Qm1qa090?=
 =?utf-8?B?WkZVYXhaMXpSbEhNczRoYjlZbHVqWWRPTndwSlJxeUY3UFR4M2xuRnY5eXEx?=
 =?utf-8?Q?TD9CSiNBIvA9UCs9in?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3a09559-d227-4fef-bba5-08df51f7923b
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:13:06.2556
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4snonYmoaGkQKMxaHB8voJnLLthCuHiUpsGrPGN/GiDW4mBRSknKar6M5sJCpL8fT0Z3hVksOh5n0ZSin63fzA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8165
X-Rspam-User:
X-Rspamd-Queue-Id: 34FEE1C000E
X-Rspamd-Server: rspam03
X-Stat-Signature: uueum3x94ify78sfdnc4opkky91fecdw
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796382791-46512
X-HE-Meta: U2FsdGVkX1/lho4rBdkZ1S8R43HBPy3F0YP8su5YDOSMwM7TQbdMbh3SwFIUQifs0tg5D7DpGBOj4nubx976g/3dinOv2Im+ikNmYeFASyrCeKZ1jbdceFyThzRiqffiqafqPLp7cgI+hypgEoMNdTiY+dTR/0mb09+xGWPlm1s8/uA/GPcZj/DGVwINJN1SV+/m8twOYUClq6++TStVXRSTHejYGnEziL2v2YMZTHZukYVDYGSBOt7IhSqsMyscNCI0R1I0umK/PcMuVptYQe67FnuJI3iRbTi1rboCRWWpCBZ+ifQEnpqC21PwbCSAroANZ5kZCTye8QTEHq+cn2SaDXNcs23+sGVTg3bQpcsWoWvxOVFSk84zKS/g1Og7c522NTfV8ig0NMrwB1LUO+tICIBgAFtptdF/mimZKDSgygQ/153Ks2n4jXGh5LZ+/tC5OS66uh5RpLqfrJmVpUXDa9ToyA/cw5toCDV5HgJh3rs1bJo3QJUFYEazzio/4M4b7duXE1EZXmR2KTQctrxDyOd0aN1dvGvyHW8XkOAM0Uh0QSvTQc7xt//kU0rXjs4Yszqe5Mas2Iam9ncJDXwgrhaMHIbJaHOBQsHS6i4Lv2jwbtg9q8qPcW7ZpqmMeF4QbEEweL0BbJurViWoHEDT6U2EcyoL43LCa6S0bc3O6W+nEV0/kB6+9ZkLyxYgmGmoBWmbcJKFOCD5e1ZIx7DzsE2Kdl9gB187ufUFBjphqqNsIQiNmTb5aVIevWB+YGMoV0UgFkGgVGkr90ChXH6alxbuxbnbskBZEqofnKWFLqPTb+R0CfKNqaJ1AGyfNKbyni9x5IYZgZ3EAiMoWT4VzkIDGIXMxxl5NZDCkibzUuMOYRSatwMf9uBaq8UedpcHxnwYzhg3pFZpCqXZKFAu6LtYVIS1Icy3q0edAeaa8t22hLYdwWHO5x+KpW+t92odomlFU/OASaGoS2+
 5mq+1n2y
 2EtC9A5cJhPLiwUtt43FdLjXLrA4oblnIkzgD0rnGlNdqmTw33v0RBAuDZXO7Gw8Kcj/gt7qvomx1RWpFV6rA5RSnoG7kKgFjNAKy6cE7yBTnSxTZU/J1RTASeb0J9dIxKA2WNVsMyyfrF8GsDZd7nIdRreBYuBVtHmSutYRTLeunfLUYy9sy1S6+mH0d4QCuiBBKskoUm0hSDiv4q98KOx/xZ1Pj38QOoP3d+Z5md1LGe9GU7qeIVVYTHKFkP/8uQ4TVKqbXSKPjU+ykCVqqAfos2eP7eMdjUgVUOLaSd0QBUB9quOowaUg4KTaloSsp9hb486OR5+QKbuJEgc6oZt0h1nJ64a5B2lzubMXeE73L3fqpWj63IhtItCRu9N0KDVMLLs/dBkaWJL4kOjSXi1vvGX406DVSpUQIexm/TcfUdPbfRXlKnuIyboRW11n1fWeG6D+k+rc/qrC79kp1uUi0Fivuwlw9OikbtvaxP9j/JTNPzKiBJrkY9go0zUCjh1NvAJQ1pezP9vXgw/BwlnHIeRLW72mMB1DPWR4K+Mukv3d1ViY9j2if5sEbF+3fCNmZpBc78iGvmwegbNwLP//A9L4n78ZCf6mbamduCXoBUXLG8J6Sthmb079VC2RQBAgVxkHgg1EeW6IvaQY8psrFWm54n/qt8VpTLGtoUG5PQj3pffGq5hEVRFatGZ8/51Cq3me5EzLAlEve2EJtnTKS/WZbQP0u/RaDbFz39CfkllXsFtdLdgUO2+yNb3fRsdy9aglQDXTDybF/7P/qoitRs1xVgjpze1cWFAzNugRRSF4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


>> +			This option is best effort and may break the mutual
>> +			consistency of the various memory descriptions provided
>> +			by the platform firmware.
> I'm not sure folks are going to know what "mutual consistency" means.
> *I'm* not sure what it means.
>
> Why don't we just say it can and will break things and stop there? If
> folks want to know more details, they have git blame and the changelog.

Sent v3 with this wording to provide a clear warning to users.

Best regards,
Pankaj


