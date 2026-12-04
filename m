Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 450F6606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iwkiO3vo
Received: by kanga.kvack.org (Postfix)
	id 533436B05B8; Fri,  4 Dec 2026 06:08:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50A636B05BA; Fri,  4 Dec 2026 06:08:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D31F6B05BB; Fri,  4 Dec 2026 06:08:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0D25E6B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:08:22 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 86399A0375
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:08:20 +0000 (UTC)
X-FDA: 85506026760.09.015AB11
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011021.outbound.protection.outlook.com [52.101.52.21])
	by imf28.hostedemail.com (Postfix) with ESMTP id 8C73AC000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:08:17 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=iwkiO3vo;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf28.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.52.21 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796382497;
	b=SoO+UIt10v+QUrZJ8p0vkD9eJOkeMMXCqUJxGLY8MYQaa9zEU3Gk6NBbsNHeSXkpwzIYk8
	cg54MLc93q12IJYIW3HI+Xfg1r3/4Vq5nofbqeT2gWT4wUqVQ86wJwkGETE0x+wGNFAybh
	71rwz9IFWC9UjkHfHQleChBhb3NY2eM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796382497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+RdPjMTDf2rnsRmQ/YOqkDGudO7q1mEdHMqCBC1kLPc=;
	b=ThDkHLGZmK62iFHWtWFLzsUIq/xS1uW4XRqJPuxklQaasw71rhd+z9w+LFh/BG6NrNxFK7
	us4UNs79LkitLAXy5Ovy5ylN/xS3zxki6OduWM8T5zNY5el1+LSd8jKr223wkotUzPyzfO
	fd5yl498ImEhMkXjrfvgv8eu7eT9Smo=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=iwkiO3vo;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf28.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.52.21 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tKyAD+Po4CDQZa5ykPTKkXdeqbgwzwbDaEW4mJEpC752LBlohxR7ow7ewQhNlajs/iu/cNPu03xwjXdaJC6GIrS++fyfpqERB5q20DR2RR90ip/SBrbKxb6bsuydmVjCwZFrOVYHoJI2Q/S6aSj9RZ4Wp5v/ohrIpHuFt5HRrXlyBkynY4Kf4ojSN8GY8QQhI4Bx53zlsPFZsp6DxyaVEDT6QalfHGizo/ilwlmCFI5tFM7k92vu7G0XHCcUM4NTl73GuH95aGjrAAB3HM0KX7L8KA3diInGsfGncJ1aIkAc5XERiZyplSS2jkrd2upcnZCfAZ3/PYb34JKR0GIqgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+RdPjMTDf2rnsRmQ/YOqkDGudO7q1mEdHMqCBC1kLPc=;
 b=A+mgat2+cNzuMKHdJvar1cMiVGIgRCERctzfJCf0JuSlXgNARFd4W8ZA6R5WnnKjJb4xtQGUOiKCl0gu6j0s1VsK7ZTJCm6r2BVts+NRzzy6aJoaWfMu6GH/0oj+7uDaaUnYbYdN79RJIQ+94C2pm8lVnRh/NjMCl0gJgfkowur07GqfMcrvZg8wbIUDdKv7sc6r+jLJShN5pPPTX1Hwc+RagFmLKgXMupITRAfvfDoCBaVonjbY9dKuuNAclkqUSkIjnT8LDLqdNhGG95EkCwAU8FynzmfonTVf6l1SI+HmjcPSKSF7ZNngTgkBuZ7HDsXhX6oAwBRaip6gMqWyoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+RdPjMTDf2rnsRmQ/YOqkDGudO7q1mEdHMqCBC1kLPc=;
 b=iwkiO3vo+nZQ40VLZ37XGrsp07fd+eBq6SGvdeKc8Ct8cS/36ZUlmMsY2l63iNQ3iT1f6fX52huMav+bT+MgQefUcItouiZk4YektbnRyQOL4sxdwm9zZtI/Y2Z5aB9x2mbhERqJWXK2bFS4AE0upSBEu9jGFmQSYBneAGTc+Gw=
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by SJ0PR12MB8165.namprd12.prod.outlook.com
 (2603:10b6:a03:4e4::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 11:08:13 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 11:08:11 +0000
Message-ID: <f4497352-9cfc-4f0e-9be1-0b7cfa8e3082@amd.com>
Date: Fri, 4 Dec 2026 12:08:05 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: Mike Rapoport <rppt@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, rdunlap@infradead.org,
 linux-doc@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, Marco Elver <elver@google.com>,
 "H . Peter Anvin" <hpa@zytor.com>, Tom Lendacky <thomas.lendacky@amd.com>,
 Ard Biesheuvel <ardb@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-efi@vger.kernel.org,
 Pankaj.gupta.linux@gmail.com, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>
References: <20261203113547.250526-1-pankaj.gupta@amd.com>
 <axFxTGjnrzmpWVLx@kernel.org>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <axFxTGjnrzmpWVLx@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0406.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::11) To IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|SJ0PR12MB8165:EE_
X-MS-Office365-Filtering-Correlation-Id: 4bea7c0b-5804-4ed1-2813-08df51f6e248
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	laRRCSYH4lf3MNMdcwXZ01Ocm0FI6GzwbhupIhLdol1qMTR9cBirscTkIW/K6YbSOnerwrm8oBhy2cqlaR84U5GOgPt+h59tDMrCCWQWI5VudyTzNIClTiLYw7xG11Vvk3XJ27izFzSjhDkQoVbXa7oakqGxbJVAWDsoCNeZ2uMnwVzgAF3drtpyuu1YoOR16E2Gjlt4IJTAkrWU8xK2OmCSf30wOAxEnZmiHnf7+v0D8dYs40rFumsa6cRuIPbApofXMujJFPquDBXaLuGre13wz3Dt2FhVll9cvBYzPsPasUM/9MNxEvbmmEXbiEwbu4bvbCzmiA6XpsHYCnvQpqMDbeAXj41I9CupAaQz0xFv2mmEreC6tvtrrLMuytplaHyqIk/J/y00a9yTdik/2bC/ZyKI8N5RT/bMM9ovkIJhR8SX9vdqo28Evs+LdXxSQhCPwqR/d+x4egHumFb+Y+f05ZDfljMgQaxvT/iA6k/TxTNmf2aICjMnDK6aZsTnRUGAyn0omI/Sp07/mUU2MyFr6wvHgei9FdVsO9hvxvIOnffvUVvWwMRnZ6Zh5nKWDKF6h0OKC1KTup0k4H7QUcBtP5H+HNgYvF4Zk2bCOOc/sT99QlOmGYQSZXQIOPCN4BuuIvofeZNGpeLOkFf3881YDmjG8/99ZNuLmYKrR14=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S1J3NmlmZDNSK0ZwQWk1OXBFT3JzK3hQQUt1cHNES3c0d0lRTmhLM3R6M0NC?=
 =?utf-8?B?a1hqWjlNbmhhenk1YVNEeGNsOXcveFBOdnhlRzl2dE5ocXlqR2M4SllTRE83?=
 =?utf-8?B?NFNWaE5NdjUzSWxtQXlaN0JHUG5MMFFBR2FpOGhvU1ErbnVDR3pzWFFHTzZF?=
 =?utf-8?B?QzZvY0tmZUdyelh5UFJwc2Ywb29hbVZVdEhTWjdzSldOSFV4ZTRIOVNxdnhj?=
 =?utf-8?B?Q3JRNUg2VVh1OHhOUHg4MVJoVjZWWHRFUkNhMWplN1l3SVBJYm9LQXBwQ0ky?=
 =?utf-8?B?UXhJWHV6NzFIWHY0R1dSUnN4RmhPSjhCcUcraXNCWW9LUGhiYnlDbFA3ak9s?=
 =?utf-8?B?OU5RaVZlRHhPNmZZWkN5N2lObnNobkcydlVjR2M5dW1IUXlnYzllWFRqTFov?=
 =?utf-8?B?MFRweEYrbUJYQk5XMi9CRC96VjljeWJGT1lmS0NkMVEwenZZYTVnRGFKMW9u?=
 =?utf-8?B?dWc0WUFMeUg3L2I4QlJVRmUvcE1ZVU5BeVZZeFJQdmVud1lxeUd3TXBodnBt?=
 =?utf-8?B?K2Y5NDU3YWZ5T2hBNUNWL1JDaWJXMFBjTFk5dXRsYUNWU2tHVGdsTWNHVmJy?=
 =?utf-8?B?QTliUWV6bVBnYkJHNG9oQTVLdGdsYUdlUDdVVnVqNkN1VzZ0WVNNUVVDOHhU?=
 =?utf-8?B?cU1MMlRpMTJaUUt0WStqMy9JeHUyd3JnN3o3Zkt3SUExazM4VWhCdjJJcnVZ?=
 =?utf-8?B?Y0pUMTZKTlFzdERzTDZkaDFURUdPTE4wWkdaQ3NzaisrdWgrVy9Kb2RwOEdm?=
 =?utf-8?B?SGxJT0RvdTF6MmdHYThrLzJxc0c4am55KzFNQmRleEJhWWpRMCtVMHJGcWI4?=
 =?utf-8?B?MS93TzRHWC9oMURzc2RnOWRtdHJPNEtSSjBENFZjNTUyVnZjTTYwYzU3eENh?=
 =?utf-8?B?VG9SY25qdVFaK3ArWFh4N2xVenBxOGtLdE1iSlNEWVhhblFRZXZycGYvWEZP?=
 =?utf-8?B?ZEVzc1p2NDVibFJ6TGVVaTBEa1dPTGpSSThUMzNpbXZZQXdmbjJXWm9DcVkr?=
 =?utf-8?B?aHIrNHM1aVZabU0xWDRBSW15MFZNRTdhanhjK1h2RkNYQ1NVUEJLM1JFSXVi?=
 =?utf-8?B?dnk1L1FEekJ5RmNoWm9LOU5iSmovWiswYVdpTGhKQTVIeElzaUlPWWVhUkJN?=
 =?utf-8?B?ZWE4b1VJa2hESGVYeFFqbkVTR3VLR1JEOG84Y1JtcTR0TVIwak9nZlhHUjFJ?=
 =?utf-8?B?M0hZRVM2YUdibXJ0WVRCMEZnQTNmbUJCWVVlcUlySG14SGlIOERuVWhtL3dv?=
 =?utf-8?B?S0l5ajdoeXdRbUNlV2JXZ296eEhtZmRXQjhSMkNFejlKQUo1MHYwTlB2dW1L?=
 =?utf-8?B?RDY4RVNrVHpySEp2NllXbnlZbU80RFF4WUFWOVowVjFiWnNPNzFrK2wzQ1Fk?=
 =?utf-8?B?SFNHVUpTSVhFMUhiNkQ0dnBhSWQwZE9RbEJUeVN1SDNYUnl4SXVvbkZtTzBz?=
 =?utf-8?B?UVhrLzAySjZUN3UxZktTOWtRRmRFSlUrR1FnMGJzMDRQbTBSNXE3L1lmbzRp?=
 =?utf-8?B?UVk0dWRDaXB4Q2V5V29LMmgvYTJ6OS9HMTBla2xLNjlDc21RRFRLWlFXNG1h?=
 =?utf-8?B?NUtyR1lXUDNxam9XTUNvSlZsTTNKVWpjdElyL0NaUXFGWXBOanJVUjlTU3J2?=
 =?utf-8?B?UWR2dzBSTkFRaFRyd2tvbnlKWUwwNFhMNXVGQlYvV012QytkbCtxNWNZNjJx?=
 =?utf-8?B?U2l3NE9MRlZkMFFmVnkxMmxsYjh0d0ZuQ0ZjZ0Qxak92dEc1VWNGQjRYS1M5?=
 =?utf-8?B?M1drdjJiV3NaNXphS0RwTXVwMWRJMEttVXhHR212dzdpTFZwUVpLZmJlWkd0?=
 =?utf-8?B?WGhISWMwK1hxY3FvUVNaVDRIa2Fqb2RmWFZ3RjRYUnZ3VE5RU2ZERXBrbmtn?=
 =?utf-8?B?N01TMkhQcVFjK1FDSjcwY0h1em1CWm1MNlNjdERpcEw5QWNPMThON2dMdkpN?=
 =?utf-8?B?MXVMOEZ0UnJGU2h4V2lFbTlVdWV4L0h0L1BJK0t3ZzlGNytycjV4NFpkQndj?=
 =?utf-8?B?WHNsSVBUVUluMjZCUC9jQTVuVFI3dlIybTJlam1Jc05pSEYwem9IUmI0SVk4?=
 =?utf-8?B?bjc4V090NGJ5bVZJT3dSMUh3MzJvK0daekFvUmgxVlJ6RjI2aUxBbVBQT0JF?=
 =?utf-8?B?aUgzaTRvNTh2NVlNdnRFM3hnM2pJekxGSUFSd1lsV1FBeXpneTJBZk1FVjdm?=
 =?utf-8?B?WkhCQ2wxT2xVMUk2UC9rdmFEaGk1NG5MeTFUWDB0amNHdGRod0ZqbmllakI0?=
 =?utf-8?B?MGlnRDg2Q1VWdmtnZmQ4UTJqUTNwZitLd0JQaEo4eEFqQmovWEZLdjFxUjYr?=
 =?utf-8?Q?dAXxYRzuKI2qBC6QVN?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bea7c0b-5804-4ed1-2813-08df51f6e248
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:08:11.0993
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sc3MgMjVAlCboXCuSv2s/YeAQ9VtGIwZZ+zTLXsER5QbksS3fZInh+lBy6fmSepxw+bS53nB989MekIE10h6uQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8165
X-Stat-Signature: thjmm47k16kng1b37ko8tkopa5gfj9nh
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8C73AC000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796382497-351407
X-HE-Meta: U2FsdGVkX18N0M9hVX2TTwjItGMDZK/PTncnzxCH0qlTi6z1abzNZhPZbH25/+JMQ6YTfp+w7M9n5dKYa+QI4gl3eQSuUn6xdEYEnKJ2AmFK+i+0wg5s1+HDDJJktFyFSMAn1aZLlp3hnn27RRqejrXkcVRauy857ZpnN00eVGEKqyITubzpiHSSPi8OEv/TTAJ2kO/98KqfP296EveSsF7e5LRkMfV1WmQI4w7MVqly+1pz4OxnE1+3VpSBqw55nB1U76jc/xrO/Sv5EIjn5Tv8yMleiQAOBeGIzgYzScDvK+1xgqcHGQDc40TDUjtdgKnnQI++/WPU47A0Ah6NkaPN7z7NdQV4dx9grUUfFE1IwIdlykUvCkm50YMVkg8+bhFOCHZDe/OzH+mZ4EjweK0xWe4A0JAqGqFirIEEwnFbpFtOzKTWvF2Kb6U26Tp/vtMqhW/iquQ6kzLj3WSsNZUYifiMGQc6lIMQTHySVYxZwsyGrn2R3uz1expCGFljUzHYjDPKuKW/iAP2iZTLVjcovScV7deg5TYpOpb7T4gQH4bNCPQlJN5WK0AI7ymyJHPq9hj2r+e8A/rbwzKoISoBZ53VYiM4IGpHhGtPVuAokbse/EnWP31eiyY0aTugrK5f3dLPNg+IwmlSTuv3K8/fQnu0l6hUTD1J+uyP3gbEJaBvZYvDqDT7ahjRsX/M5QZz8ARI7doiIIcKXHONW3lkdClTN+UwQ4VeNgd7K0E1E2KTXgX5o/2CxFaQOBb4UBWVSGSD/097eqa/LcnQ9Wm94CDeJvgcUXJqdO59WYZY8JwsO8/f01i99AdyHuUFmahxOvJjI6BkmAJDrykD8Ozy92PLBnyBoi3S5QphQIa5nngw40LJvW6aQAGBtdsIbtFMvqKFi4r1hHdgTTtJ4N5K1d5z4nn4OGaD4uMwNKSpcf3piwLYCkrufCXnfTQ3N5cEi0kHEYpefZQXmqW
 c0Q1+hor
 0XK3xIGbI82Fzf7Om2EWTSjBnlTv/nd3YKMG08STBdRdNmvaluzvBjRU2BRLAwaHxHJGmGkpI4s78WJrt9TtuTqBsDoW/0Xet84c1tm78+eyU+rqbdxRygdr3Ulaq6W7fhrzffj+LCTQL8V7Cznt7mCWjuOSkAGFMKr0Pz9RPBmtKTJMrNHdr2FM1H91wt0XMfZiA68D3KHtlFcI3Q+t2EVcPahk7Wbh/wKqFSd2pXah/QAYo/5xGd/9xldl3EJKJxDvXcbftMAuTt7YzK4U6/KoMTfCMgvI+M9w8HtMsibDKRHVzD+8P1mmGYvbIAJ3jbpvHw07bA8M81ojzOzeL/mMRzpGy8QKxTFg+XNM7y1DHJ/qLZ6LcdjnwZ4LetkWIoABkjUlaGsSWDUwVdI/9rDFvJ5DWPI1FyZgGSQ56lbwLRBEzwz7qudc3jv4u+0vKuYW57hLHSScppTg5+HK1V49WKFrd7pLjGwZ64vfUR3mgUvyh04edlLqGRN5qe0KPSaMMOWoH9AyMvLKE5Ord3KR2igipiqiP46CXhwag+7d/XriJ2qBbHSdhW6xEE1qvnqcU3g1bo+jJBVKfnOiocbzm+vwZCgOncG+z8/bF+XCcnGIJDFjm+x7HYcpbeWRf7a+z6HW4wqCVw2HRqoeWgip3Tu/xTtOmVQNqju9njuB4ZTMl2L6msvhdS1RFCKEb8wpJD0ZNEhzD1f8miSiXVFe8F5o+1y4D27BxxbPGQKA26gUb04QapZ4uQQhE0pfR/WW6+r/HWHTwJ4BBMJRdb6fqblcnEuyv3fIP2Y+V3iesWAc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>
>> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
>> index dce9b8f3ae98..9636e662fed1 100644
>> --- a/Documentation/admin-guide/kernel-parameters.txt
>> +++ b/Documentation/admin-guide/kernel-parameters.txt
>> @@ -3930,6 +3930,10 @@ Kernel parameters
>>   			in above case 3, memory may need be hot added after boot
>>   			if system memory of hypervisor is not sufficient.
>>   
>> +			This option is best effort and may break the mutual
>> +			consistency of the various memory descriptions provided
>> +			by the platform firmware.
>> +
> I'd move it out of x86 part to [KNL,BOOT,EARLY].
>
>>   	mem=nn[KMG]@ss[KMG]
>>   			[ARM,MIPS,EARLY] - override the memory layout
>>   			reported by firmware.
>> @@ -3971,6 +3975,10 @@ Kernel parameters
>>   			Example:
>>   				memmap=100M@2G,100M#3G,1G!1024G
>>   
>> +			This option is best effort and may break the mutual
>> +			consistency of the various memory descriptions provided
>> +			by the platform firmware.
>> +
> And here I'd mention that other memmap= variants are treated the same.

Addressed both suggestions in v3.

Thanks,

Pankaj


