Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3ECCD606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 09:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YCCBqISN
Received: by kanga.kvack.org (Postfix)
	id 52FFF6B05B2; Thu, 24 Dec 2026 04:41:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E13C6B05B3; Thu, 24 Dec 2026 04:41:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A8C86B05B4; Thu, 24 Dec 2026 04:41:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0E1286B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 04:41:55 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E73D9140B43
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 09:41:52 +0000 (UTC)
X-FDA: 85578384864.06.C7C7F9F
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010047.outbound.protection.outlook.com [52.101.85.47])
	by imf20.hostedemail.com (Postfix) with ESMTP id CC4831C000F
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 09:41:49 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=YCCBqISN;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf20.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 52.101.85.47 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798105310;
	b=OKhuj7xooYs2m1M3XnGVxc7ZBc4cVmc9tuJhEzHdQhbxvmJzThoKyBKmhC9tgWK51ssItY
	An9nIFdgl3V6mwdt+UXPKARng4auuKGFnvXUuee5rjaZMS7qXUkAptXmUY1XgnCBJvGsYK
	Po28ylN2IN7VNCJGlHMcBhy3C9w/ayU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798105310;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BVnF1FklbaC5UFbk5XuSO1e5sNcR8rqI6puEOOfxvkU=;
	b=AXRV/l0WhQtf7w00jMlIB59DB3SoTEuF4ml1gjRjE9RdYVKCNA99ZXra7wIC4C3OaahuQZ
	/UKaPjwtB5cX+DkkNoE9TiNz+3X9hdJsgjmRTPOoyxf1O/5aXQbNVGICSFkDlY7pmknQQz
	LMm0BBut3VbGIGppmOMzW3YDMU5a9gk=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=YCCBqISN;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf20.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 52.101.85.47 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y89WIFRg1FFwfUcpCapMyWd0IGVgFGCu9K1hiliMk6PlzZS8LkidRTxakxEWPJhpBPk5J+hkVfWOj2iiiKhxwolH/8JKK19/YGeSi53QTtXTkXdAeGis3ZYbxOj3giJFJuwg2D+LMOrbaQ5ilPZr0Di0gLBQJCPEqXGLDmAS5zdq0dkDXsXQv/6/4nSK1oKLODjeSuU3wu5v8DUZizz2ogUiJLFP4LUEqqyra3xay1qazC5G6CyiCLjdA+go1jn1mgEHN2X5WIKnli+2otZxOOBmca1QR1d7rBuWcCzxq5TkfztO1Wh0IYbqi/HaEMGw2sn6fOkx56cr0tNsG7RsEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BVnF1FklbaC5UFbk5XuSO1e5sNcR8rqI6puEOOfxvkU=;
 b=FZJ8a/j2rlenTbNTgB5n4wfrZshs1SG5ZOI289uPe16oWsaJTD8rpBv0seB5rC52dGzwPNYvO4BDK+YhafrTsMSQ/Rf0/i5PJ2MRyr2RbusWHPAOlAkZ8duUQLEoWOCGitmJ+mOgDZAM3sXfLJe5EI6F/fvw0Am6geoQtrFCZy7HdN2Imsdavn5+AjhvFAQKrV3B37nMpMt79VVHkAjRZvhAg/FyV3EUCXgLXDiWyjdideLntMhcYNdJENaTSsH7JnJwejdxlX7ImTcXnZb7DwfW5vxxtHdK58BYTYrQ7CsPw9lMaZ4ftPvZdbt+NyRQ2JznOVZc09iq/6s4BUzuqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BVnF1FklbaC5UFbk5XuSO1e5sNcR8rqI6puEOOfxvkU=;
 b=YCCBqISNMB1Bndp4YsDD2JFgt1hurn7HDvefdp8JB6bWvz45kA+q9Kj2Tu26gqbvcSx6TJASCJtYkRKHk7AK2hzNgb3x7/mZIGpPuxrk4Yr4lE4gpYSpp4znkcltGVWZkI4qzfAtMSUtn1BB2tSuSbrRy2t6mxv3IrFRaDVPl28=
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by LV8PR12MB9182.namprd12.prod.outlook.com
 (2603:10b6:408:192::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 09:41:43 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 09:41:43 +0000
Message-ID: <1dbd72cf-1d4c-4b54-8fe8-d53e4a5c9b7d@amd.com>
Date: Thu, 24 Dec 2026 20:41:31 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 23/23] swiotlb: Make rounded shared pool capacity
 allocatable
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-24-aneesh.kumar@kernel.org>
 <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com> <yq5ah5gdk794.fsf@kernel.org>
 <69043123-0cfb-422f-9452-54e1ab3545b7@amd.com> <yq5ah5g33wf7.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5ah5g33wf7.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0122.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:209::15) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|LV8PR12MB9182:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c368427-5d6b-403a-47cc-08df61a21e5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|261021130227099003|261022115727099003|261021135927099003|261021123027099003|261022075727099003|261022105027099003|261028144727099003|261022113327099003|261026140227099003|261026121527099003|261026130827099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	UasuHfy9qOtT7xb9yv53Zz44gw6b2ERuus74T5MWODEh3WeNggFaFI+f4odlhvv0FC8+VcpGKT8LuD+XTWGs1tPsv6q158US29mL5oYWBbzCwumNTCew+EwY7X1j5Uj5EonP1wghFsH/huXCvrfhXGsXcomTxR3Myz5KjuG4U+29Eadd/nENVqdOo87t1F7gFXxQAaQsVP/xq4Md3jSjOm+Znkq47s5Q7vlqxnaNspejN/eSFsU2YfHFjUd6t2YQh54rDIMhoTCOVFvcXI+4vmy2TDxLwdO3UpobKrT9mJrOvPPbI6+u06U/GB+f9LderDVT6vO7kBj6GLb/2i2R411P6EwT6eClG8gGjf0ZLIe4esoHxjgxjos7mKPO4OlVYftU9BqD+Fs0vlzXQX2ZU56lFBC6sbFTIe2yrlg1NiMY8MWpcxSz39D7QawhM2wuYdH+0hVGpqkYqv71DMCHikjV7mr9NNWDb+DErx8SFdi+e6BOjt98/BQwkwci23EHpMd2NBxRE6+cgd/7MOrPfwCvoqOzS+pQHk4q2h046lFEY+VHdpUnL9mhgewjyQfAz7KUMmxRFXarHUq5wzQRz5I13T7EfoRJyDWIbDM4EaUmQ1EeogknnrgmURB5/9LOxoNxQ9P1XPT0OGswk2mLqFi/rAXxxPMlG+q4RRebeWA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(261021130227099003)(261022115727099003)(261021135927099003)(261021123027099003)(261022075727099003)(261022105027099003)(261028144727099003)(261022113327099003)(261026140227099003)(261026121527099003)(261026130827099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NFJZQXJrSmxFc2VaUDJ2MXV6bEF5dTVIK1RhNmtJNFI4OTRsTWlPR1AvRjF5?=
 =?utf-8?B?OHZYM2hOQU5oT2JFbk9UUHpueHZncmNoTzdaZmQvcVdrRnNqWGdFaHdmY1J0?=
 =?utf-8?B?aFdHaVJLT09mcEIrbHpxYk9xNWdXVnIySXR3WU1FK29rQmxvTEx4eGQ1d3Ez?=
 =?utf-8?B?Z3g4OHVKRkpESDNVb1ZBc21zSVAvZWpZcEx0TkRNRVY5WUlQcVRGREtaVHNL?=
 =?utf-8?B?VDZLWVZ2cmQvS0NTTDdTQTI0MmlUZ3Z3RGRDWXVUSU9NSCtOZERKaUFFZmNq?=
 =?utf-8?B?YW9EZWhXc3Nyb3ZHb2NmcWJOMVdiaTN0L09jazZvZUQ4QTFvVHlpSldYSXlH?=
 =?utf-8?B?anpRMlNtQ0UxSUY1Z2IyOHZEUXliWSs0MHBqcVM3UzhiZUN1c1pEOHI0TlJQ?=
 =?utf-8?B?Zk9uR2tvNW81a09qOUlFbCsvSHVnMHk2MUFtWWlrV0pnejM5YitZOUIwdVFI?=
 =?utf-8?B?SndzVnRRSlpDMHdNK2tlMlhUc0NnR0JFRGw2NnM0am14aitsT20ydGp2ckNo?=
 =?utf-8?B?Szg3S1dDNk5sTW9BSlJNNTh3ZnZkN0ExZG5Nd1B2dTl5WStzakVDWGxFYldJ?=
 =?utf-8?B?Z05PbnZndXFzWGxGb1NyOUVYV0RWTUhJNHZHWWdFaTYvZytxa09TNHhtM0xk?=
 =?utf-8?B?MFRETWJDa2dwUVlyVElMK3ExdzZMeEl6TzJCdmV6TmFPS09rbFhnQXkvUHJy?=
 =?utf-8?B?SzBHQTBQSjY2aEZ0MVJuVXNIZUVxQ2FFT21tM2dUcDdWeVlENjQxR2sycnI4?=
 =?utf-8?B?UFlmMnpxditCTnkyUUp5dzFneFBmLzJqYmxEaFZmRHBXV0pOeTZZWHVuT0ll?=
 =?utf-8?B?dWJ6T0ROSnNtUEwrWmNlOGNsZU96eDRvdVVOR0wrK1pyL0Viei9OUGFCR1JC?=
 =?utf-8?B?dEY3Z1lzNFozbXg0Q0tBY2IwdFlZVVZCc1BjMUhwbmc5UkQ4dzNyaHI5cWty?=
 =?utf-8?B?UmcrSXNCdFlmSnJpWDB5NmZ1V0ZnckYvNXFMeHlhNktTNE95NkxqV0t1RktO?=
 =?utf-8?B?WG0ycTVQK3pVZGZGaDNLZzE0MFdoeTM5WGRoZWJvRFFxdy93bWN4eEgxdjJM?=
 =?utf-8?B?V1lxbEZEOWZvbk9NM2xvclp5azJrQVNrdVlKdm8wRGhyUSs0QkdncXRNNWVp?=
 =?utf-8?B?VFczMWxBc2dYdnNqRWc2em5xdjE1YWxWV253WG4yeFZJelVCanNURFhZTWhy?=
 =?utf-8?B?Nnc1WGdYbDh0dktHdVdDdStJWWdzcmI1R2ZxMjZ3RXJJQ1RraVpwa1lBT29s?=
 =?utf-8?B?MDAyNUxKOWREWERiYTJzZFdOYytJNEx3NzllTkJWRHVMOFhlblBWZ3FUd1FB?=
 =?utf-8?B?STE4bjNJSkVnOUw2MHVNTkJqRi9MdzJ3TlhMQnNuZGFQQnN3bFo3eFZYZEE5?=
 =?utf-8?B?aGtzR1g1U0gwMlpIRW9YSTRXcWw4QWhKRUhyZDIwR2RaUURTU3dOQWJtNEZ0?=
 =?utf-8?B?QktQZ3NCbGdYc0dYdjhZcGFNWXdXRWVpUVV0ckpTaTRBcUl4MmVZVDREMEtt?=
 =?utf-8?B?dnVPU3JOM0gwR0hUeHEzRE1Bc3pjNlFFL2VRWGF3VWNJUWdnOS9RRmw4SXJU?=
 =?utf-8?B?OWdpN0RXQkNnU3FVNjc0d3BiblJtdUc0eEkzWHlrbjJPNHZtOW1DQkRxeDJX?=
 =?utf-8?B?Y1VLY0x3cmNQMWw1eXJUbUNoYm5YS1ZpTHlsbG1xTjJ3OWI2Vm9jWUFFZ3l6?=
 =?utf-8?B?K00rZVQvbFpnR01OOEJxczY4dzZrV3lrdUNYcCtqdWF0bExONHlPS0NMMEVz?=
 =?utf-8?B?bk9iQkljMHdkT2Q3T1BRRVlLc3dhR2o2UXZGM0xIdEVOVFZKTXZDNDIrSllE?=
 =?utf-8?B?enBmL2FyczJSK0RlYTRpa2hmOUd0SGNhT0hiUVQya1h3bit4WEhoQXhiUWRL?=
 =?utf-8?B?aUR3SVJ5bW1rUVZTRnluS1o3b2NjNG14WlYzN0JVbk9qa25pdlBsMzNSMlFp?=
 =?utf-8?B?QVB4TW5MRUdMWHFKb1pJUUVmVlpwb0p0bmNESHhwOGl3RU9GeWIycjNTSGcx?=
 =?utf-8?B?YldvajBLTVZ6UHFyYkhJa0Z5bDAyajVyT28xbEFhUFpxa3QvcFZyb0lZQlR3?=
 =?utf-8?B?RFhidkhLQUJRdTByTTVhdVFWdG5ISkdCSDRXdGdzTFdIWm8xNDRLWm41Uml3?=
 =?utf-8?B?Ti9UYVpPUUFOMDJSVGhENW9IbTRSVEF5ajkvL1JKSndWM1B0M1VkSjdTSWV3?=
 =?utf-8?B?TkV0ZDNzWmxLcjVkMlpyU3EyMlVnS3BiMFJ0aVhaVkFrZjZzTzhybElCVUtm?=
 =?utf-8?B?Z093anI4TzE5WXpzTVRQNGJodnN4QmZ3U1VGbjdYM0xERFZEMmQ1Z1RNS1Bo?=
 =?utf-8?Q?fa7C6C4ysMbfHo5Y2T?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c368427-5d6b-403a-47cc-08df61a21e5a
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 09:41:43.4216
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cu8wL69ohJdSzQANQ2oFg5RHZHAQ0q7HlqdjkknKQDm6Lmyf1MqAr778DG2EwuBgndy+hfnzaSwYl+/xHt6S8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9182
X-Rspam-User:
X-Rspamd-Queue-Id: CC4831C000F
X-Rspamd-Server: rspam03
X-Stat-Signature: prso11iirqth8yj9u3ritima9bcd5wbu
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798105309-138790
X-HE-Meta: U2FsdGVkX1/9PsrG1UrshS/gsoSGLAzD9bqosh7JlD1m8f9dZqcMy/YxhN31kuyP7kISSY2Wca8tN9cTPNC1AHyxUjI5zxzGISWeQ8RufgtzWoSSnTpXc5NQjlDnax69rXo9WAq/r6G2BU3pXECr/hEfX+GwCZzrCg6BNXhPt0mB/1TXQDg+PAk0yl/ISXlvQl89/NXiKaxsjp9y7V+I+6nkeFdZrpEpv84xTo6YwAG+47e/3vyeUUaLrRyBEzoKMbs/o7kt8oZV6BjYTBCBpbA0XMlpNK8i8oM8vUzr/lZlzf0RFXKy9cRd4CgAFLsRoZkCaIipOSyfG3iZ5Nn0seASXwb63/qxoB6Lk0gDyW1zT2Tv4mn9ag6vx5hNyrXqPNGOw2Y0tWEf3jndjm+YJoxAGRjZ8YqkTJheP4j27hXVTEHHlhUYPu1MHiTGAjMdsIqyYh4xs99j3HjiqBsPjhEEC00xMTpXAOdC/O5pUTWJKWDuubIjHTH3cYqP7sSacUuOnkxeCj13xHwl7Y2ZMpTOOa0tVTk1E/zu4metUHFMzWzcHvs+X2gqWuYw7/urgu6/PQsNCz7+fGRrxdAvgPBV6BCY43pxMC33n5EDIC/WLIwR6i9XDWVqTt6HZBa2WrUiSoeinWGhBhyKGcdJxRASYfqUy5PaUS+drVtjkqTnmCr2NHubkU4Ke8QnYxJ8qMp/26ttuY3AjJy8WECUNCh+39BAJZtwPCKL3Eq9MPqn1EuE0saVEuElUIK6Lvc7FTdryw8cALa2911goqux1Oks9mwjFkZIyXniNDhcu3IGywaUg2nyF7dRcYwivSaibG3zaRluM+OiKONAD1W9oDNK4sNf8/UrnsNr6dS0anzDJWCH6jsBgWGOxzEnN9dXxPGuf0gEhtOnok7r+CkzWanTUz5oOUmNu5odGBOapAYtNLYyAGxeWBdON0bxSJoEAK3kjfP8k+k82GJu0nL
 WXOmyXze
 fWMdYiaUr+hpRosZssGhXmof+9iMnpNfEGpbiDvBP9n+4R2CRl5ZivvaPslG/O5pCLl/5mqqpAS9zE1Uhw4U5NOrwGOjQcN6UkL6V7eS2KKjzwQbCT15MMgd/RFHt2qXbE3cOZvFcTZ14SQAUIQ6QeYcM5cAZZOZunQaAbgTrBBtajtbk44Qzijz307STJJDhn+8PZN9uxtEWRpcLM6gEUzoMsj1ylYm1Ntgsd4qNKpwnwfjxO0cSUZNcB02/ze1kWlMufIzmtuL7DcWbhRvJHizbjOO/bI47cPBrgNOh+3WM6CYabwuWdlqMo+A99Bks9UIWqP0EJqkqBrpNCwGVlLrRPVlPiIph5ZyDLR5V6B+zwPy744BkonRhZme+5OHJZSVWykgmRkTqH6aUiqyWB6lJudiNqTrL4JzTeqXECy/65ebl5tM8BYqU01xbmScOYncYp1UjyLcchm5YFjqs8bA9oXX0AZp9lQpQY92PP9qkUHoye7Bb/tS8X3EsQ9+mtLm5JMH2RI8pKTnAQ7AhDS/qzBPcX99TcTFxAtQ5Cju6I0RWpikwSDwz7lkvxHSuTwNs9ATxuqCoQVFj13Ej0/iTKhP0X5CDDn2DIg1eSuz9simgVeecT/eYz0ibuUNHH97yaR4zHBsLpX5r4eu6qgIAXoV1hWkYGV1S8KHqTbtmUci38Iu7fgjm67Z2JbfuXH4i7lInpTHBfAJblIc9mCSvEjvchP4sqOcKoooMLxB+nPdplN0LtSnrVOH+MWU+wKYFAgPhJ03fe4tDObACOcccY942oE4xaXnCLGK0ULgUl9OZlyXftJx1NYOhMUL9pyEOJNKNUZtcakbymY3hawiTu9lrJhXV8IQU6pyLFFLkQDgUVkKdlx+3gApCLaDsVuIoQUDR6V53ECLDO7xlKwyEcShwoVA1Qz145SSMQhRxjLI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24/12/26 19:38, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 16/12/26 18:35, Aneesh Kumar K.V wrote:
>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>
>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>>>
>>>    [ ... 117 lines skipped ... ]
>>>
>>>>> @@ -496,14 +508,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>>>>>     		swiotlb_adjust_nareas(num_possible_cpus());
>>>>>     
>>>>>     	nslabs = default_nslabs;
>>>>> -	nareas = limit_nareas(default_nareas, nslabs);
>>>>> -	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
>>>>> +	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
>>>>> +					     remap)) == NULL) {
>>>>>     		if (nslabs <= IO_TLB_MIN_SLABS)
>>>>>     			return;
>>>>>     		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>>>>
>>>>
>>>> The loop is trying to allocate 2 times fewer memory on every iteration
>>>> but swiotlb_memblock_alloc() bumps the nslabs to the granule size if
>>>> the requested memory for nslabs is smaller than
>>>> cc_shared_granule_size()). Hardly possible in the real life I suppose
>>>> (although I am considering making cc_shared_granule_size() return 2MB
>>>> on AMD) but confusing, do I miss something?
>>>>
>>>
>>>
>>> No, you are correct. Once the request becomes smaller than the sharing
>>> granule, reducing it further does not necessarily reduce the backing
>>> allocation.
>>>
>>> In the series, rounding to cc_shared_granule_size() is internal to the
>>> allocation APIs. Callers retain their requested sizes and existing
>>> fallback policies. After a successful allocation, callers that can use
>>> the additional capacity obtain the actual size with
>>> cc_shared_alloc_size().
>>>
>>> The dma-buf system heap is the other example. alloc_largest_available()
>>> tries the existing candidate orders even when rounding produces the same
>>> backing size. Those attempts are still useful because the final fallback
>>> allows reclaim and does not set __GFP_NORETRY.
>>>
>>> Other examples are atomic_pool_expand(), which reduces the requested
>>> order, and the SWIOTLB allocation loops, which retain their
>>> IO_TLB_MIN_SLABS limits. swiotlb_init_late() also bases remap retries on
>>> the requested order rather than the rounded allocation size.
>>
>>
>> May be make IO_TLB_MIN_SLABS = max(IO_TLB_MIN_SLABS, cc_shared_granule_size()) ? thanks,
>>
> 
> The intent, as mentioned in my earlier reply, is to keep rounding to
> cc_shared_granule_size() inside the allocation APIs. Callers retain
> their requested sizes and existing fallback policies. After a successful
> allocation, callers that can use the additional capacity obtain the
> actual size through cc_shared_alloc_size(). Allocating more than the
> requested size is an implementation detail;
> 
> Using a granule-aware minimum would avoid some repeated attempts, as you
> suggest. I would prefer to keep that as a separate optimization rather
> than make callers depend on the rounding policy as part of this series.

ah, I misread, EOY. We break out of that loop when requested size is <=IO_TLB_MIN_SLABS. Sorry for the noise. Thanks,


> 
> -aneesh
> 

-- 
Alexey


