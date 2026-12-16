Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBC34606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 06:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t5WtJWfQ
Received: by kanga.kvack.org (Postfix)
	id D57386B05B4; Wed, 16 Dec 2026 01:23:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D16046B05B5; Wed, 16 Dec 2026 01:23:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C04F76B05B8; Wed, 16 Dec 2026 01:23:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9AC526B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:23:49 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3AF2C1A02D3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:23:49 +0000 (UTC)
X-FDA: 85548855378.20.468F342
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010015.outbound.protection.outlook.com [52.101.201.15])
	by imf14.hostedemail.com (Postfix) with ESMTP id 1D52D100016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:23:45 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=t5WtJWfQ;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf14.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 52.101.201.15 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797402226;
	b=o3vAPi7UNni3NQuyTbyAynjEt3+/78S+eT+wAIlpGbaoupz3TNcvexklJZra/cmwLBJkSE
	q/TdLpPbNp1m7eC4QNvycvDjFfmoaOT+wQ+lE2L2AH04QFPcef8dpPiRO2vcpRnS/J293Y
	zR3v7lWrVr4POYwt3CIAp4QpjdnSwx8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797402226;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g/4U0Yy/3SFszEYw72G1S2sfmTEZRaDhdAJc73Q27lI=;
	b=bgY1/sfUi3GjFX9n18VeGFcJH+ZxyN4RvsDygo2dwL06ir1nQum/zSP5y3jheH/UNblQGn
	H53DPrKMENM6W7gNX8Tsk0/x/H3kse4JDhkR752HZp5wQaGo1W1ggdfS5nEV2YasCGgACH
	GE0/djiwAkEVJus+ZElEY7hURib/O0w=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=t5WtJWfQ;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf14.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 52.101.201.15 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OU3gyPA1rw9Y9etkerxRwNsFFcXsFRo+PUgo51x3UjM4o3D3p+2eL1Z0HQP6G1AGKdhuTA2nt5SON/4UP94ociD5rR2nGnMBS5Zpg4+zI+4q2/XvMAAecBxr0I+OvPpHW3tfjBA8fgAAg3R7FPZdzWLwAnZIwHNZDzQ9zugkcljphQ8S+IDXwctDE7d0QGnIApgcvDLOkmjgFpP6xLTLeXb2RilDb1WjOEIlS3Vic1X11TX/r1Q0N88HVU5NMM8XOxJxSKbCmow3U7/62BO5zBPzc6PsN110qkFelannGt+jNoYsY44FYmq7VQl34ggtxuhaE465OrDhO2qgICak5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g/4U0Yy/3SFszEYw72G1S2sfmTEZRaDhdAJc73Q27lI=;
 b=ZMfQ0cwdGQS//v/8I3SO68QYIk3Oq1usBN0DT9vvDqoOHsD6kUMU51usdj3MeLK6RyzFRZgBk5DLNT4DF+6yjyp0kcF+/udkq0FFtOOXAK53Zk7K3L7TACaGlJ8z6QbMnX1e5GCq6ZKAFKPeRsGdQkGtS69dvdqdL28pcDACpU13LtsdmT4soebxAYOU9CmNMjSGm1tmP527bkEki6aeOI5Vw1Vphexu7xLh8XymR8zhZ8Dyhq0Ub94XHTXGv1SleZWSSUh7ouOgJhVGG+9KB7cAKZGqlkCGKquxpaMY/td/h953XLdVa4b5SsmGGm2qcl9KtYFuK1sCrEr6mg2QIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g/4U0Yy/3SFszEYw72G1S2sfmTEZRaDhdAJc73Q27lI=;
 b=t5WtJWfQo7G5pmxZjlxcs+UdNXooMyAviI/g2oeJhariTg1ZjwDutH7GXtnLscyrNeumUr1raYaPAzNhKXJ52BpWJnofW3/xtPINmSN3s8Am4cH02x1fcCG3h0I9/LMEGg2WKCRGh6clnnhjc8Vt4g7lSVJFbSuFbMb9UqIrohc=
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by DS2PR12MB9775.namprd12.prod.outlook.com
 (2603:10b6:8:2bb::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 06:23:41 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 06:23:40 +0000
Message-ID: <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
Date: Wed, 16 Dec 2026 17:23:28 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 23/23] swiotlb: Make rounded shared pool capacity
 allocatable
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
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
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261202095446.2029567-24-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5PR01CA0091.ausprd01.prod.outlook.com
 (2603:10c6:10:207::8) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|DS2PR12MB9775:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cb8b5ef-c02e-441a-0212-08df5b3d206c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|23010399003|376014|5023799004|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ateIzTVW17atdJQsOuW20OAtbMGQnFsA+7dr8SY5orx4RagUjhM5/5k7nKw/XX8RGFcdneqp6fYlXK5NgP3TFLBK1fG7427D60/L5a6JFTIykjaM0Sm+VSRi3eziNbjiHE7mI7ryDSBwHOvFOq8duDl5uuoZHpGWIk/31PW9KAF8S+SgwjmPSP5cmmesrR+o0/kTgVFNXl/8Iow5tlWxr+h8HViD7hFjZfx+9fUNvSKhWkLaP0l30K8Pv1UatMeh81bvZrqcIWnDHMSdeGiIJMN59kxpZEIbY/Vz/pBf7cUPvH+TwzxHLwwHZCbl1gYfbE775wHbMm/KCl7NIL9LGbId8gD51RtXNY/Q048SGw1xy1xdx9tEpLofIw4glKuL1nWu+6xV4lV+toRi+bHWqiPBjnasifo38lD+J0VSD9eDiRr8ggWKIuu/R1t/Sumk+ybNm9YLKfSHLd6cR60OaoaonT9QO+MqXgEis0m+ei5HSetmDS8SHG6zBwkKHePLUy9SuYAvKqOEHDBxOlD2Z5vgLqUuoIOjk5ERKZXPtXtCaTR9IoKFhs7oFr13pOariRKnkrDYGuGfq/YMU+0gFzC+xrYOOhR1gpMW64e4LQawZ3OWU//jJOiyqRkOY0956POlznyXOjmT0RuTMaTeH0ONQNjG4I7gquFOkxkXyQM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(23010399003)(376014)(5023799004)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N0tDeHZGSnNtS2FXc0QwcGt4VEVJbkVKSzRYS2hkYTVwNjBtOGhQNVRaUUdV?=
 =?utf-8?B?ODRGYUF0Smpqd2h6MEE3TFNzTlFXa1FtVnJCS1ltRVgyRTlNSkdTN2hOd3dZ?=
 =?utf-8?B?cXViM1Z6UitqVUdtNHVwVVhBUU52Ni9WQkF6aVRCVVMrdUhqd2ltc1NCc1hP?=
 =?utf-8?B?N0NkL2E1S21nbk5PU0pVOWJvWUJXaWNMMW9NOG1uM3VIam04MGhWS0V1cndS?=
 =?utf-8?B?ZHcwdDFLbWNVem1TTjhJQkl2RFA5TEQvcXFaUTRiWE9iUjBoTlp6NTR5d2tH?=
 =?utf-8?B?UXU0NU5ScGk5Ymc0UGFMelo0WDVNWUZTUXNMU1hSTTNnemg2MG9XSUNMek5X?=
 =?utf-8?B?S2d4RHoyM0dmalpBQSthU1VGQlBkYWNRTUpEL0NuZjVuelVUdDNVc25JLzJx?=
 =?utf-8?B?WDJaNndFSTBXRHdvbG91cEVBRytCcThobGRiR2Vzc0tDbDYrdHEwNHBHK1Zu?=
 =?utf-8?B?bkdzT0FVWjVlSVZQemJPSU1qVnI1WmVZcFVBTW01WXBBSnpHczlYTmxQeUN5?=
 =?utf-8?B?OTRRSlpMeWFVZmdyUjhpSERlYkFRNTJGdzlmZnNZRUt4blN3ZTdwcFNuVysr?=
 =?utf-8?B?bHl4N0JWMllqOVJWMHpPWFNlSXplMjJaN1hTT2ozYmtLYnBrWHJZbzNoSElU?=
 =?utf-8?B?d0NXOGdiSVlhVXpvNXZ4RHNySjM2aEExRURaaEZPbUFySmxzMUxINjhVeDhB?=
 =?utf-8?B?UlRjeFlLWlpwbnVoeDZxZ2Z6OXljZ2hNTFZZYjZJeHlxdUpKWWdYZndMT3Rl?=
 =?utf-8?B?blRCb0M4SUxiVHZIanJVbmY4dGg1bmNtU0ZOVkVKQjlHK0xSU1k5MWo1SXFH?=
 =?utf-8?B?VVJFZWpNRER6L3pobnJvbGZ2N3hRa2ROcDVEMS90S1RJMjRiVmtTcjlLUzN4?=
 =?utf-8?B?cFNHVk9XY1RXWjRUZEROSG1CNjhheDJnOE9SaXN2dG83QTRYek1ISGRBM1N6?=
 =?utf-8?B?blZXbXBMbklxYjZoV2thdWlCeFkxYnRpWDNGRkRHUEtLVlpzYWRCNTJiSEh0?=
 =?utf-8?B?bDB4KzZaZldyUXJId2hmcXk1dVRML2h4NFdvcXQ2N2IwNk5sazlndklxWUlH?=
 =?utf-8?B?b3FLdk0xTXdOa0FHRW9qM3ZKWXpiSDMwczFCOWoyOWpVRkJYZXdtVUFUNGRR?=
 =?utf-8?B?ZUpRcm12emM2NnU5c1NKd0JUNzV0Q2V6TnJnbmhicGFubUsyWnZOMGoxM0RI?=
 =?utf-8?B?UXpJaVd3bWN5MlRVTThCcHJZUWdJM0pMbjYydzF1eS85MmhIR2NoK1Z4NFZX?=
 =?utf-8?B?bGdCZ1hqNmVzWjNTTWp3QUVKQldGRDFZNFlyWWNRYTNuTGZLcm9JYXhFc2ZN?=
 =?utf-8?B?cGs0dThIL0dwaml5QUZNV01kTXhPQ0c1bkZTVjM3c3ZVWndackh5Z0NZWkF1?=
 =?utf-8?B?eGljSGtuNk1mVjRVc05GM1VLeDd1TWhlL1NRZE1nVEt0MkV4aDdPMExzWWNY?=
 =?utf-8?B?dmVQRlgrNTNodEhNeGNpL1NZYkFYSnNXVFBtTU4vdzRIM1N2VmN2L3VpRHl0?=
 =?utf-8?B?d1R4K3ZzcXNHckhDSGJuVXU0RnpoaTdhOGRTVjlTeSsrN04vdWxiOVYrT3Br?=
 =?utf-8?B?Q2JscTFZWUcyc2lqOW5vTldpQnZoVkVMenVia2ZDYU5nUlhBbFRXOStNME81?=
 =?utf-8?B?RERtRWsxK2p0cDBBS2toeFh1RlpzS1I1elVpc0lNbFpOSi9ucElkMUk0UDhm?=
 =?utf-8?B?ck9iWjdwODBZdUU5eUVIQldZeEU1dzN4L3A4aXNNS1d1WnRlcEg0VnFuZ3lP?=
 =?utf-8?B?VktOeXBJSFFYT2ZNalBaZlVhQVdhOUJtMlBsZUZpeUhoK0hMTlA0cVVJUjBv?=
 =?utf-8?B?UjgvNElqYW01NW9PZ2ZzSHdSc1ZQSDRqdlNGRHRORS8wUkQ0dFZBY1NKNWhm?=
 =?utf-8?B?THBiTVV3dmZnVnkzQXFucStJaFprRnZnbEFUVlU2SFFoZVk2MVJMOEpSZ3Mw?=
 =?utf-8?B?RHdFTGI2QWhrM25UYm43TGRwc0p0ejgvT3JBZGZyWHAweHY0aHpBSUloVE9K?=
 =?utf-8?B?Yzh3RlBZdmtTMm1sdk5GdW5UMXd5UzFLSjVVYnJ3SnIvbCtreHBIU2hWQ1pj?=
 =?utf-8?B?YTVERkJmc1loeW01ZlZaQ242YmpMYlJNdlptYi9OeHU0QnlDdzBsU2ZMeTZm?=
 =?utf-8?B?Qzk4enBoSWNZQU9SNUR6TXhWOERJdmZ5TDF1c0pmZEFQRnJJVGkycEdDY0kv?=
 =?utf-8?B?OUtGK3RqRFpBZ1F3bGdmR1d0cUgvbGt5R2Q2WnRSZmFLbmZodUg4OUtzeGR2?=
 =?utf-8?B?WlJQKzZFMkpmV1dZYlh3QVI5QmVBbjJ5eno1UlNZVDRVRGpNRDZ6QnpyOHJO?=
 =?utf-8?B?U3ZVZlY0WkExRTBka3dpY3hTYWllOTNIeitRbm15Q3hVK3FiWGoyQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cb8b5ef-c02e-441a-0212-08df5b3d206c
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:23:40.8042
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0GsLvlyyIEYpWUtg1qocClZhwsXz96WXi5UfJdRmX46hUIiaUGkJy+ZvOnZCikgNX7yk8/w1y/JLgr+azZh/jA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9775
X-Stat-Signature: gsaprb1ebgxf7sh35ia5opfpnoog6ur8
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1D52D100016
X-HE-Tag: 1797402225-827304
X-HE-Meta: U2FsdGVkX1/ej5I8IsdP33iJmthh/FygP3I6GzmiNJTeuLshXPOmDs3x08SoHRtgivKxp9mC7cINr+ivDYlPtciJoXutWgEDiAylg6GyxSvLpwvPjBJy+DeJs79qwvsCe88g7cC4O5n/xmY6dy6vIGdK2b4ZbsxeWO1cpAFFZP3vPaY5jU3efpMgD0ZF+uLX3BWSmDsi3B0sCHz8Koy9Uc2LT6ynwibCA8NpoV/NPzpUd7793c8j+UWtOfW5aIJje/LXAogmuOtLmsLF6hhsebuKAW9z/sPSzSusFCd9WpHZcdk9AUXxz8mR8KBpmyfqqBSVbEcAQnnBkjAEVB4wAoBcqMuaPYTW2cBuC4DxV1DKTnBC8p4YzS/MPDMXgXUzbFL6wC3u8ijBqT2aB9UTSyZjzhoozdH/lgBi/WujUIjNHPaSy24lT/ZzGB3amxi4m28wEdAZzYs0j3sPs2nmCf7jooJDbTJfQG5omfIX8yBDGFld1bx27qzu+f5XreI38OhLVvxg0FAvJKOYj2ftwpUpViEtzG5JNgH503F4UQ7oj2abUm2gMu5ADfcoelQcEZdsFBXu0XX0mj283OXUCrjlGJum5RqOWfr+MjVaINlvgLovt56vtvJxG2kg9o9u45uV1MpjmFOJRFyolFxg7m58i4hABzgMSer30ge96wrlOsCHUoIay+e2w8/OUJuKDj06PF06fWZSJfzj7xlJlU42EdX1cP90gJxRhdgVqCp5SY1y/aynbjnmliQi3RaBhawyZOKpzX72/KBiiXg4w1qk/1+eTqnybTYftj5S1BcYLhNJUKPM0mH8LCUCfgb7l08ooCfK2lf8LO8BeM7R85c2fdI3n2XcMbMaBm9SsL4jbxuBaRJvtxQoyoIBmBje1ywD80swM8P6CY+0bsLl9/R2DdL9t89uER2WYM7Q/J76ScaubypSnpQGjlG90GSXchciX6ZdVhEPADZwgHW
 797hZt6b
 GWWVlp2fyHK20wb9KqhfiZQHG7zTFmhJVV3ZUGpb4jpXIZD0kPtZ7xiOe5MaDVGxdV2VvazA0FUveccfQsaLyqaXIz1AuhtIGpbvNCQMi31FIgDVg1+SX8imhtbScfPKIQNveyvFjoc2p18kLVYdV/WKxTtRR4bZfxgDCRHYk0nRmkDdl0C1wwx24uiov22neWMh7A9kN5RbbQK3Hy54l9G6hfM0AcO1B+yDu6vPoicS2Z5VJA5lT7h19E+5slCv4zaIM+JEdBJIhUUXBF/5wt5N1C4iyg9LMPkerrOpHa2JsVms2dkhpA783n0BfYZjoe03YMQc363oYPyReLCTXaOTzVqK6BEsogE5+Ei97dcyK4xpfDWX1v68XFGiIKhkzRtPolFHVnA/XoBnSLNtD4bFMyq4xPCuvCfL9IbuMUu5J3oC6TOReh9UQFPe2mkN41SnadJBBsasf5ntvxvwsD52s2NuxEOcNQxUfa6SR2uNOLifs3/eaEMw975JYlK6XT7AgAcyc8c50XKDY6OeHYW9Tvhzbw2SLYUnHBA8VlQHJdv7pcpZj/C/6cRXI+DWfTUX4fzSEvn6UGV9nbNF5DuhtSYMMVKaHWD+DBe0tDyWegDnjfnvJmXb4YhzsUoJJv7xksh8nTLEvR42XFi6EEm0ZFYm6L50RQHBIm5cvzixgZXfasjOic3Da+MC4Z8QMHWfT9rIkNDC+Gprg4i00yLZOneMYLInVf5LY2mn17utpk0NQ4sOvNoeyqOQ/s8TnE/J8FN11qjBNzx37ZnDCDJGrPeSdaUUzH2BD8FRWMXlQP6gu61O5JGIsn1oQ+r53C5fA1uJtODG0PbiMtvQWwC4aAHNahb7Zc+N7lZJYy+44nQ/+Agk9EAyXCExo1uhrvMxERHhGSl4LnJFSs8LuGBrc2Nc4hArrqQAzmnsuJfF1/SLdGt8iMoj+1NEWgvyjLW2IwTlpA2/g/4rzVHugh/PIuw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
> CoCo shared memory may need to be allocated and transitioned in units larger
> than the requested object. Before this change, users handled the resulting
> capacity as follows:
> 
>    User                         Rounded capacity reused
>    dma-buf system heap          no
>    DMA-direct                   no
>    regular GIC tables           no
>    small GIC ITTs               yes, through a gen_pool
>    early SWIOTLB pool           no
>    late SWIOTLB pool            yes
>    persistent dynamic SWIOTLB   no
>    transient dynamic SWIOTLB    no, one mapping only
>    atomic DMA pools             yes, through a gen_pool
>    restricted SWIOTLB pool      no additional padding
> 
> Improve the early and persistent dynamic SWIOTLB pools. They already own
> and transition backing rounded to the shared granule size, and SWIOTLB
> is itself a suballocator. Advertise the rounded extent as slots, size
> the slot metadata to match. This makes the extra capacity available
> without reserving more backing memory.
> 
> Record the rounded capacity for buddy-backed shared transient pools too.
> Keep the original suballocation size for non-blocking shared transient
> pools, which allocate from the atomic DMA pools.
> 
> With pool start and end recording the rounded backing extent, use the
> recorded size for memory transitions and freeing without aligning it
> again. Keep the atomic-pool return first in swiotlb_free_tlb(), so those
> suballocations are returned using their original size.
> 
> Do not attempt the same optimization for dma-buf, DMA-direct or regular
> GIC objects. Those allocations have independent caller-visible sizes and
> lifetimes. Reusing their padding requires a shared-granule suballocator
> with reference counting, per-object mappings and accounting.
> 
> Note:
> For the current 64 KiB CCA shared granule size, SWIOTLB pool sizes are
> already multiples of the 256 KiB IO_TLB segment size. Consequently, the
> rounding does not change any runtime values on current CCA systems. It
> instead makes the code express the intended invariant that pool metadata
> describes the complete shared-granule-aligned backing allocation.
> 
> Cc: Marek Szyprowski <m.szyprowski@samsung.com>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   kernel/dma/swiotlb.c | 40 +++++++++++++++++++++++++++++-----------
>   1 file changed, 29 insertions(+), 11 deletions(-)
> 
> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index dbeb600cbf24..2ef9cdda4d7b 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c
> @@ -329,6 +329,15 @@ static inline unsigned long nr_slots(u64 val)
>   	return DIV_ROUND_UP(val, IO_TLB_SIZE);
>   }
>   
> +static unsigned long swiotlb_align_nslabs(unsigned long nslabs)
> +{
> +	unsigned long bytes = nslabs << IO_TLB_SHIFT;
> +
> +	bytes = ALIGN(bytes, cc_shared_granule_size());
> +
> +	return bytes >> IO_TLB_SHIFT;
> +}
> +
>   static void swiotlb_mark_pool_used(struct io_tlb_pool *pool)
>   {
>   	unsigned long i;
> @@ -369,7 +378,7 @@ void __init swiotlb_update_mem_attributes(void)
>   	if (!mem->nslabs || mem->late_alloc)
>   		return;
>   
> -	bytes = ALIGN(mem->nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
> +	bytes = mem->nslabs << IO_TLB_SHIFT;
>   
>   	if (io_tlb_default_mem.cc_shared) {
>   		int ret;
> @@ -432,11 +441,12 @@ static void add_mem_pool(struct io_tlb_mem *mem, struct io_tlb_pool *pool)
>   }
>   
>   static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
> -		unsigned int flags,
> +		unsigned long *alloc_nslabs, unsigned int flags,
>   		int (*remap)(void *tlb, unsigned long nslabs))
>   {
> +	unsigned long aligned_nslabs = swiotlb_align_nslabs(nslabs);
> +	size_t bytes = aligned_nslabs << IO_TLB_SHIFT;
>   	void *tlb;
> -	size_t bytes = ALIGN(nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
>   
>   	/*
>   	 * By default allocate the bounce buffer memory from low memory, but
> @@ -454,12 +464,13 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
>   		return NULL;
>   	}
>   
> -	if (remap && remap(tlb, nslabs) < 0) {
> +	if (remap && remap(tlb, aligned_nslabs) < 0) {
>   		memblock_free(tlb, bytes);
>   		pr_warn("%s: Failed to remap %zu bytes\n", __func__, bytes);
>   		return NULL;
>   	}
>   
> +	*alloc_nslabs = aligned_nslabs;
>   	return tlb;
>   }
>   
> @@ -472,6 +483,7 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>   {
>   	struct io_tlb_pool *mem = &io_tlb_default_mem.defpool;
>   	unsigned long nslabs;
> +	unsigned long alloc_nslabs;
>   	unsigned int nareas;
>   	size_t alloc_size;
>   	void *tlb;
> @@ -496,14 +508,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>   		swiotlb_adjust_nareas(num_possible_cpus());
>   
>   	nslabs = default_nslabs;
> -	nareas = limit_nareas(default_nareas, nslabs);
> -	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
> +	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
> +					     remap)) == NULL) {
>   		if (nslabs <= IO_TLB_MIN_SLABS)
>   			return;
>   		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);


The loop is trying to allocate 2 times fewer memory on every iteration but swiotlb_memblock_alloc() bumps the nslabs to the granule size if the requested memory for nslabs is smaller than cc_shared_granule_size()). Hardly possible in the real life I suppose (although I am considering making cc_shared_granule_size() return 2MB on AMD) but confusing, do I miss something?

Thanks,



> -		nareas = limit_nareas(nareas, nslabs);
>   	}
>   
> +	nslabs = alloc_nslabs;
> +	nareas = limit_nareas(default_nareas, nslabs);
> +
>   	if (default_nslabs != nslabs) {
>   		pr_info("SWIOTLB bounce buffer size adjusted %lu -> %lu slabs",
>   			default_nslabs, nslabs);
> @@ -684,7 +698,7 @@ void __init swiotlb_exit(void)
>   	io_tlb_default_mem.nslabs = 0;
>   #endif
>   	tbl_vaddr = (unsigned long)phys_to_virt(mem->start);
> -	tbl_size = ALIGN(mem->end - mem->start, cc_shared_granule_size());
> +	tbl_size = mem->end - mem->start;
>   	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));
>   
>   	if (io_tlb_default_mem.cc_shared) {
> @@ -824,9 +838,6 @@ static void swiotlb_free_tlb(void *vaddr, size_t bytes, bool cc_shared)
>   	    dma_free_from_pool(NULL, vaddr, bytes))
>   		return;
>   
> -	if (cc_shared)
> -		bytes = ALIGN(bytes, cc_shared_granule_size());
> -
>   	/* Intentional leak if pages cannot be encrypted again. */
>   	if (!cc_shared ||
>   	    !cc_make_private(vaddr, bytes))
> @@ -883,6 +894,13 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
>   		tlb_size = nslabs << IO_TLB_SHIFT;
>   	}
>   
> +	/* Account for granule rounding in buddy-backed shared allocations. */
> +	if (mem->cc_shared &&
> +	    (!dev || gfpflags_allow_blocking(gfp))) {
> +		nslabs = swiotlb_align_nslabs(nslabs);
> +		tlb_size = nslabs << IO_TLB_SHIFT;
> +	}
> +
>   	slot_order = get_order(array_size(sizeof(*pool->slots), nslabs));
>   	pool->slots = (struct io_tlb_slot *)
>   		__get_free_pages(gfp, slot_order);

-- 
Alexey


