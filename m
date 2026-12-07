Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A423606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pz1rOcVX
Received: by kanga.kvack.org (Postfix)
	id 7024D6B05B1; Mon,  7 Dec 2026 03:34:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D9746B05B2; Mon,  7 Dec 2026 03:34:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C84E6B05B3; Mon,  7 Dec 2026 03:34:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3B5446B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:34:44 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 401081208F6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:34:43 +0000 (UTC)
X-FDA: 85516526046.25.5858443
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
	by imf13.hostedemail.com (Postfix) with ESMTP id 324C92000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:34:40 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=pz1rOcVX;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf13.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.85.71 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796632480;
	b=ET+NfXFFlCHa22ibzw6UV7T3L3nTSz2V+ih4L5kaa1v1ypWVnGO25cA7P9ClJRRQEfK/vD
	ZjpXhn4DCxV7Hrm8DiR6eRWVaMysJALh4U8rTOGxhkAyLH8pmWqsp963OwJhJSi/ihfxF4
	15TmcTqNFxmAI08waDsz9TLf235p3sY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796632480;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KfH9wuBOWQmo02SwuW8UjGJDx0vqlZQVcSfimj+kNkY=;
	b=KlDsxtIO5MKcn5kp61e/4MTdto+1bkjbDNRxUNEk1alWFuSON1VVNsi/BXlmQPnbT08k4E
	lGUnmKjL4H7pPQxymyJ2S7L+eE/9YM4Y0WiXF0ERes2p0QETgiQdKPvW0cKBd267Omdd8F
	i22G4Ez7AsSBUUZTmpl0tpkyRHhBILo=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=pz1rOcVX;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf13.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.85.71 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DpBkgHyHgFTZRoqfrACsObQOnAaZQszb7nNtgU+y05N5p8ELy8mFZWuR9Hpbl34DAmO/YPeyMBCU6e9K2BM5rA9emeWKGdlYSWvclG1wDRAsEV7bJJyo6Zb7vuJMQkdvFS/POvTDml/vkZTgEgQdvrM1Lz0x/PRGk3lQfuehkbllrtlWVXt23O2BccJHUdha8fkgJIkLmu06ADxjjyveHHDLZA6ZTk8qeNKE/qT0nZ0XDVSfOnHiB052XXcaSucyimLV39MSzixo0gKhuI8GrigjZCqxQE1JdXnC01g6576JL5iedDdTxjZZ8A9WceIfc4+x4Yza6m8GRcmGXw8Yjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KfH9wuBOWQmo02SwuW8UjGJDx0vqlZQVcSfimj+kNkY=;
 b=H93rtpJx9uCOsyD7q2eLKfj+7ulZ0MBMpELj8TksHmX5w7uosj7J+tCbz+5Q4MJioJb/t5V3In8g9sfGi/lyzDs3i+eeR5Ozh3HavEhKxHIyOaHYHDTLEubU5sh208MvO51jvASI2zSzfJW4YPBIxcXq95uf1PKpSFE80CvbsEI+y3UQQhnlWb51/ZeSu0KoQaUuYFWNTCpu1+wPyoPvBLGO7oBAmVe7C3wMQcCOp8np99u/dOCcBwsawu9TutOZakPrcHYJuFKoFaWSEkYqMozfHtuiXwTKKWysJGhwgA+IT5yF8EA4cWJIbIPQgdmpgTO95JL3r/9lg06hafk+aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KfH9wuBOWQmo02SwuW8UjGJDx0vqlZQVcSfimj+kNkY=;
 b=pz1rOcVXdqa57iq28ue1uzpXPH23OOuAfsLbhpcNGeA7vZhfqd/AEEFesgdREzfaGXDl1991HVH1zs2pwNPAG8BL9jPBw5S/8XXMOFSuvvGfock+e0wy02e0wJ24h8z6IVpUf+Xz+lgm2bvlct5DF1YzChOer1zH0zO3Yt3SbyY=
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by CH2PR12MB4086.namprd12.prod.outlook.com
 (2603:10b6:610:7c::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:34:36 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:34:36 +0000
Message-ID: <1451c0b1-d58e-4a3b-bd2e-4ef2f3b243b8@amd.com>
Date: Mon, 7 Dec 2026 09:34:30 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: sashiko-reviews@lists.linux.dev, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 rdunlap@infradead.org
Cc: Arnd Bergmann <arnd@arndb.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, Ard Biesheuvel <ardb@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org,
 linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com,
 Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Dave Hansen <dave.hansen@intel.com>
References: <20261204105341.252273-1-pankaj.gupta@amd.com>
 <sashiko-outbox-251420@kernel.org>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <sashiko-outbox-251420@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0310.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f6::15) To IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|CH2PR12MB4086:EE_
X-MS-Office365-Filtering-Correlation-Id: 0cfc45ea-b688-49b6-0568-08df543cecd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|22082099003|18002099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|10067099003|261009223027099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	fkThmw0NjrC0zPOcLTtUG0BJexOFXpxqZ4bn6zwLDvucpwm+R5FPhkz5De1sJudSUgJe99CO0buHvhR2/j+GthizDKvRgs5G+i5Pfr4Yt+K38rWYgIfI0GN+GhGtj+dyxFljYLs6p3G87Hwv5BRxYw0J0PpA+04CY2s07e2rbmzT7K4C5ClfOAK93OFv//18AQm86S4ODex5PXH3dcYwuXbqWBclfz3cePheZD4Hfjsysr+m4rQRlexC1l5DnjWrVv0iRP9WtwIb098xNKUk3WHKhD60N7Wffb9TMGlBdoc87drogqOJHjAbc3I61TTHNhK/NBDWcnc/1LRPLEZYSihv9S8p+wMGS3mCdbdEPhPVNCEb+EzIhg6dqNPJBuebYNew+oeRwQs0rUUvZzsuFkgCJxvccG8Ht7I+4doK0+lwgCYhZhYuKe4CVDkg0nTAtfRUPWPue6sHKsQ8hI4t4wsNdh3FwhznvOtPISNpYemmWVwnoI6s4dwEADa+Ei3gr3AoK32lgflfgJcp3r3WaNQMvQvbHfI0CxSVQSiqMxI7EAv8Gv2ZQ6fCWKlnMYkFLNpDnJ0X8/NLxuK4Aceidg3SEGuvv/BPfGDFO5jmicTF0AbHrxEvEyGVEFtws1LN
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003)(261009223027099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cE1KQmQwUC9KbFEyZTBZNEFrSEZPTVZOYzBwOXFUajB4dk9maU5CcWFiYzdo?=
 =?utf-8?B?MjQvZU12Q2Y0UEJZVWFHUitYb1FKdUVKZHhGVVpKZGlmOEdWak8vRHhRT1g1?=
 =?utf-8?B?Q2tRRUhta0tReHYyeU4xcWZvVWRYdzA5enE1cm1VQ2JkRzEvMFdWc2ZEZWli?=
 =?utf-8?B?NmF4R1RpZHVwV0ZCbnpiNkdaUkZQUzVZUVZGVHkwcHlUYnAyaWZGWXBhOVhR?=
 =?utf-8?B?RTA2ZmltZWtYQ0JpWmtaKzkwdm85NnJ3ekptRFgwQXZJNWpnN2daK3lYbGk3?=
 =?utf-8?B?Q3hRdldDWUo2dThMbGprTzhySEdVUU44Q2x2bHF3KzZ6T3RXeGc2YVNKVUQ2?=
 =?utf-8?B?OEZmazdpdVRoM3ovTjFmTjhWL2hYLzlLZVhyUnloTUhhMDNQejRXT2xmc0o2?=
 =?utf-8?B?QytMNUxWNDFtampNTmlFWUN2R3cwUEVSdGEvaVBqNi9kRTUrS1RwWGNNSEpx?=
 =?utf-8?B?YmpGZGtsdTJIUXhFYVk1cFYrcGtGZ0NKSVJkNGhzSTNxQTIyUUJzbU1OSGxP?=
 =?utf-8?B?Lys4M2lVZzJTUjlGS3IrK1VTUXdBTkhHN1Y5ekpVU0hZb2tFKzdmZW11WmVr?=
 =?utf-8?B?WE1vOHhkcm1pNVAvOXZYSEZOVVpEc0MrYXhXVXU1aFJaWkNWTzFzbjAvMWl3?=
 =?utf-8?B?V0tOZkREMCttV0VucGdVU0hyTHkwZVN4QlZtWjUrTy9qKy8xemI4S0VBbmxw?=
 =?utf-8?B?aXZsMkFXSlBQcnZPT2dFSXphTzM1NkZwUEx5WXVDem9DTkZOUlRJaHpCd0FP?=
 =?utf-8?B?NUFQOStTSGdsdmo3UGZlQk9KZWtlRlJjYWxqQTdCSnZXNzNXUHZDblg3K3BT?=
 =?utf-8?B?ckhhRVBRYlJOMkhlakRjL1F5VlF1SXZFNHQyUUNBbDI2VjZGQW9Fa0d3Kzd2?=
 =?utf-8?B?MWhOTTN1Tk1vWDRkZmRnMlF4NFpmaU10SVlZWWdwWnpWNGg5TWpkZmFxNnNr?=
 =?utf-8?B?YjBsZmJrK25KdUg4NzQxZkd6Mm1RK2xqcldzaDVQT0RFaXJ0NHFURDB5SEdL?=
 =?utf-8?B?bHNoOUpmdGpmVG41cWNFTWttNis1b1hySythdXNNL0hoLzlMUlRNZjFCaXVx?=
 =?utf-8?B?NFpObVZpcWN0TGZTdXdtdEk0ZVZudlZIR0VYOWE2NyttVnlTN0l5aUgzVjdz?=
 =?utf-8?B?UHk4MnBoOXZFaEQzcDljYmVoaG9OdXNBeVBNYXRoUVg1NHh0TnV0WFRCWkR0?=
 =?utf-8?B?ZUNHejNoMlZYeVExeVNhNk1Qb25oT1dpZjkvemd4c3U1UVNsVENWc2kwMVg4?=
 =?utf-8?B?VExhVkJ6bGg3Sm5LVEM0ZUlVVmdwZDJDZXpLZEZFUTFwcit3T243eU1sOEt2?=
 =?utf-8?B?NTdzR1l6ZUFhTXJ6WVMrOTdGbUIwSXdUT2ZDRWdRQ2ZwZCtZZXF5b2lUSXEr?=
 =?utf-8?B?UmtRSWRqMjBUeTF4eGtMK1Njd1llT1pYVWhFeFRPRmpJNDQ4eGdvdkptc0Vj?=
 =?utf-8?B?anZsaFl3dkNQek9zZjQyZjlIN01vdlViS2czR2lNRCtRQk1kcUk5anFKQktk?=
 =?utf-8?B?MVF3alZOSGJCQ3ZsdXByMG1odjhwdEs1UUZaaTVSd3dBdFhJZUhtYjJSNk5L?=
 =?utf-8?B?akxuSWFaZWJPNDVBeDBWL0JKQVB5b01FQ0twY1p5dXFhc05POFpEeGR4SEZr?=
 =?utf-8?B?OElMUWY2YzdwMDdjZnFpOHNCdWRvVGtQUFRXWGRiZHJ1cWlHR3NwckVIcjZB?=
 =?utf-8?B?M3IxWUVSMm1EcExPWmo0dmdDNm55U0ZuYlFZRmxHZlZpVjV3a2thbGx0dWJu?=
 =?utf-8?B?bzI0QzlROWtmeDd4YkhYbXdMd25pNmFsRDBLMU56enJ3MDVUVyt1MmxYbmFn?=
 =?utf-8?B?Nm1hZGRTU0FQd0FaRG5jN0pOdElLazhKZnplelBNTnJXdkZyY2R6OUlxT2pD?=
 =?utf-8?B?NFIyOGpUUERHalRuTVFyU0dpbzc0aTRmZHlITlFNaWIwazRkU3B4blNWN2NI?=
 =?utf-8?B?N3AvZWQ5VWxuZ0VpRHlFci82S0g4dlJ5eGlYYXRhN1MzbjhOc0FWaldoZ1Jj?=
 =?utf-8?B?MlF3VUJnbnExRTRvS282Z0IzbS9UdmlqMThXMldydjZwaDYzWUdLM1ovbjRO?=
 =?utf-8?B?bkFNK2sxd29aL3BhVm5xRFB1dmhWd0R6b1poa3hpemRDa29uVEtkQXRsa1Nm?=
 =?utf-8?B?d0dCclZhRUgxSGVtY1k0NWJiVllBek1jN0kzMTZETDNYUElHZS84MVJwZWEr?=
 =?utf-8?B?M2F3aTJOcUpKQ3lGNmtKQ2IyRkJtd3lUd1puTmFHOXRwaTNYVUpWUlorMi9K?=
 =?utf-8?B?YUFaczQxczJPbHRDZk5qbVg1VU13UXpmdGNmdVE1Y3BaWUFYdU11Q2hiTGxt?=
 =?utf-8?Q?noJa4vHnJN+UKygK7g?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cfc45ea-b688-49b6-0568-08df543cecd2
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:34:35.9552
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 51owa49HOKwuyBSu3jPAY7bSOeAb0d8N+4Vu+luV0oa7XXcUjsYMnKky0WiAPALclb+JOiGgKhMRkMnCipBRpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4086
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 56tzipdh6r3x1wxkjydrbkegu3ceoxa8
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 324C92000E
X-HE-Tag: 1796632480-24029
X-HE-Meta: U2FsdGVkX1/yj/En1bASw8qEWQ/H4iHAgacq+mSRCDUc0efOrxGm1KoePyliwbdT4UluFrgfrJkbSNm4LwJ0eRIk/fZtOtNGj+fIlTrRbyOe/PTPouo33BQ5sAWSzDATH8T54b8nHKuA5Rwm3ohQSGlNOZhFDhcZ26Bzf7PgREXj2kagecf9PmUHw2I+RXGPT2COiR08OPh1s6Oid+CC/g70jhapU7xnrRy4dV7X7yTlW7Utxrt4yZZOUYh4nzuOn8idzQdJaEiAGYE3z9KW+eAsTjOKDmxXuPunsyfA3BcoQd3IuxEGq1sOp3i4Q+amesInuQJ/6uYeYi0/Mcw7ClGVaccDOJjob4zPuQBZ6mh3Qa4DNvosY/dC/FxmDZCExhTjhRg+KgOQv0+1BtD22PuDYTTjp2wvxZSf2TY4th9VsdQAlaj9FfUuHDXt1+8JUJf/mBT7fU432/WbYwjoZt2P+cPJPgTaYX/p30pco34ZEjYZTx+tfQlCJznJlGjNwHH9xiScVzvWjvZBfeBwupYEs0TBQQwPyJvw4zolrEliLny1YJR4oPGjiVtLwkPSWF/Wy3xYGBaAVgrAG4fcDv4K9RAAQg1C3x+Hlr6S71hJl6xnO4/jnnLz1Fzy82/lWRIdyqPbEmKGXzHW+tHSipShf2RnK1WoMg2Ilv0WbNGkWUYKlO9iChPCWgIZ/2+1N7fqSZgaR20MoLwwAIeYZ0/GSgyeIhdfGKsCzcS2B0k4SiZaa+e61fwSW4rR7Y0jVwD4KHLr+WFmeG92BUWduFUkLQQJIoywRFh2ZCbIBxP/oWAuzDJzOH2vPpdMQO0golBK/fZakhwnN0pwBfnRCLGfAVJyT7QsVMwd3Zs1yuJwjukmZf8IPo3YSfH9OgTTyLrnn0gztojdV4O+JG5O8enkAc80fnm3bR7PksJ7X6mJ/JQomN3OzszZpdMbuOJKy/62zz5dcdvO9kxGurv
 gf2AoNZQ
 OS3EAGFQgRWtpaiISWXMRtcQEuoVje+KTSwUXoLEVw1kaEME9Ao03aXi9QMbqjhVtooyf6IDfuFrTxd4rj4RdzrKTY77SvPPmFrO3tPEx4AYoCAMsRn7m2yLpDe5M6diqiGzGKHUognBpYe7+e+AmYHMepGFsorDqMeJsXuLP24cslxkAcwYLJyP1kxEcWVh8XhgqwX7l/2QwcguVbhK2EvvR/NYBaSn7BB1r+en6V9Olehz7rnowfr24Js1yqCcN5FuN8D9kjhivU+rrUHSDAyHyJWlWCDhN3Hc9HCGsQ0nB0mTqzchYfEZsvpa2kxSEQ0i6UDKMNcpp34eMyG5nVf/oaoh2pS1Dm1pEcsVB/FZBHvvHlQIS2kC+8Np11IndDQfJ9zkCj+HNAJrwJh/enQah7vIkFQNmorKEtTHgNExUlMg/ERjCEt4syJBKt2os/Dx1vyIMGD8uoHYB0Yok9YHayYiAuIVK92JyAmjTN/YUylkcEWWsP6ruSyVApuArfekJpI9rGZ5AIskBIbGrW1uvBcCo6XSMxLlfttvzE6UlZp45CsB973pm3dkubr42kwTS329bPDDqkRONi+/n7W0Z5Hr4/GKDmwwkUDrap/hvoXj/Xv8EybtNQwF7fEUQMb14eG9zFpUWiq4Y0qHzKUEedgSLxEY6C5PaY9B026pThALkvpICIH8IkdRWyx60Lv2gnhOR6bYIRqhQLvjlh/SwLa1kFv1vVwvoO7rIlsOaddM3Xjgkpq/b0wo0fG/xVV2LHoXbAhajIm5asVBk9zlTKBeELFLdgGP/Co0NlaNcgEfhuAvqH5YRz3TO9qjRFLyVJIBpjTHL8rwO+/FLLVkaYUoBct3iQT6t
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Documentation: kernel-parameters: memmap= and mem= in confidential guests
>
> This commit adds warnings to the mem= and memmap= entries in
> Documentation/admin-guide/kernel-parameters.txt stating that these options
> can and will break things.
>
> Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
>
>> Documentation: kernel-parameters: memmap= and mem= in confidential guests
> [Severity: Low]
> Should the subject line be updated to match the generalized warnings in
> the diff?

The commit log provides more details about the probable issue, so added 
hint in the subject.

Alternatively, the commit subject can be fixed up while applying:

"Documentation: kernel-parameters: mem= and memmap= can break things"

Thanks,

Pankaj




