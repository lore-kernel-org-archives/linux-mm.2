Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 702D3606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=skIxP5Nh
Received: by kanga.kvack.org (Postfix)
	id 646FB6B05B2; Mon, 21 Dec 2026 01:27:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D0D76B05B3; Mon, 21 Dec 2026 01:27:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 471256B05B4; Mon, 21 Dec 2026 01:27:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 14AA26B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:27:51 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6E2041612FF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:27:50 +0000 (UTC)
X-FDA: 85567009500.10.DCABB61
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012059.outbound.protection.outlook.com [40.107.209.59])
	by imf30.hostedemail.com (Postfix) with ESMTP id 626B68000A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:27:47 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=skIxP5Nh;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf30.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 40.107.209.59 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797834467;
	b=6l+a97JEbPxxKoD96KZQmGi9eZi4d+wb6M4XFgkTHmyLupjJpo9MZU4APt+T1HfG92BBtU
	fjiqMgpvmltj+yXF1EN3ldFciXq6KRKFHZmd+y+CALL8g34NP778tqHVg1pYkjfgOWFrG2
	2Evl2KfVQNJgeZsRRcQc8YxSZr/k+gM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797834467;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ACh2e+WdaYCgb3Y/tatquavjmXqtLHzwbz3/hhtEReE=;
	b=vCkBt3OecIWowrzEk7QKAJTuWlcCbwO/GvVx2w2Goe0ph5Aj0yDbRqZyz0+IbWCG0Rg77g
	V3f+kRDYnL8YHt8+0iPhZu2aOEUH1eOglRtDmqEjj22CG7F1ssCgIaTx5+BuDTgDf5JAsM
	G/HXa44USYpXfMkN6+XLG2XE7Qm4ajs=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=skIxP5Nh;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf30.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 40.107.209.59 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=upkC8EYtj4vzKNZSfCSAXgwmPBTYJvpbbeUz9c515awIPZCNzg296T7jjAuyIW+AH54kZUj9E2Qlbv3w2sTt0LOu4vndCVYkNrUfZcwWaOaod6Kw1GfFQZZ96xTSS8ApC/VitaimY611Cn//n9JWQ7q33EBMSGlZTKbURpVXnkDrlErX1IYl7oVgZ46l8HuV79UoB6E1sjMVWI3IvvN/8E+2iVYAkSGeX+A5R/70HlpniAeD6C0zjpWfOJ/6WD6CCbOXHJoRs5HDsTpd3xaKRwuU/fvAiE4prWC8/rEsX6IaLIFQPwMfA3bAl3DhVkfzXRbecZqYWVIaRrTWGIK2ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ACh2e+WdaYCgb3Y/tatquavjmXqtLHzwbz3/hhtEReE=;
 b=DXAFH/iWWZdHaziP74tfPAChIRhU1khMVN4u8hh1jpOcXdXZWjy/H8SEW9iVg3P6M/wWCxxuEYVeu9mtgip+olLUWdsOLvrohYBpbXTqkWUHs+ZCZ0owhgVGqbZI9oMjqw3BqqmHS8vempZ/dzfd+hRndEAhrbo9nrhxAqq1N/YooDZ+PA0Fmq8gieF3Tedy222mq4J+UZVw7mtO6rew+5QqA/R4oFHe9qxUXefV29a21Nmld5SryuDQXx43XF5WOnYX9D+qT2afNpQNSYosqCNdCD22LRjxwCPGZImzPYE+EsBxe6BDSNLcIklbFlwEWNovPHtqXOhcy3Lhp+kZAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ACh2e+WdaYCgb3Y/tatquavjmXqtLHzwbz3/hhtEReE=;
 b=skIxP5NhSLzHfsbqR10t/PztkAq+G1Q9iL/AX6dpYZlxm891LkNmBPiygF8XXTalbSvo2iRsqXPWeBohx+dUfm1jfwvAL6EN//Mg9pK0Dbf6PmBgitVs9I/iXKjKSmJylX6FRUHGGpeurqLoEUHRFwEMe60uVAGO9UAre+J+Bp8=
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by BN7PPFA8145BD40.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6de) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:27:41 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:27:41 +0000
Message-ID: <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
Date: Mon, 21 Dec 2026 17:27:28 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
To: Dave Hansen <dave.hansen@intel.com>, Borislav Petkov <bp@alien8.de>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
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
 Ingo Molnar <mingo@redhat.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0177.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:249::17) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|BN7PPFA8145BD40:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b490e67-124b-4a19-cf93-08df5f2b83d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|366016|1800799024|18002099003|22082099003|10067099003|3023799007|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261102123227099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	SUWFZNvqZVoDBe3WoCbOcmSmJhLUcHuUnmxYibYBRbKgJh5r7bALmJmo7D7C+8OqwK9YJUP49mesXBIs9Y1tUp9XfuQxQkutxpINECFJABTHvk2247WMMU8twnihumtX8l6rRmJRWaBkAv8BsaECu6cqHJL+OE1HSXHsvUxBDE4c3PpCqHL/aBb/pVdLbmoJjpiPzpYvtwMW+oE933dBEznVoaYm29fCJC94+AbFu1V73I0uzDsEV42yUtZEla6vTknm3sH7V4eIsB0XxvDQqwZMb0VMP+31rB38Fm9u7rn8x5ysxLsssx0HVdUZbpdt+eLumKUEmb4yK7PLDH8b/YJOoVMiyG0KSC2i+MITfSXNNjjDxzOGT3H83kdioSw0hAZUC1V5oPoREwswFLBqQKJRzK8LLTne6AN0naIDy3gJRxBaao89VqL0GtgBQTNHH9hSfaF04F7zVm5Xnga71iPDwDsuwlMfQIlZXWSV5WEiN4TfjGuGqUgUpW1eGMUHS1t0ryNkDpQD3mIRwqPyX8EdVie8IvuEoOZt8UoxwwL1VRib7mY7lMfV8xTYfIvwEWQY0WojCcw2Um/28214iMkMcldYrC1mgBw6UIuz8ScFeVEY+9V21lN+zx9JXnXIBAs786shbkT8CQac8Zsf6HH2cQV++ESHE634hgXf7Ac=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(366016)(1800799024)(18002099003)(22082099003)(10067099003)(3023799007)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261102123227099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dGFQZzRubmdRTE5yQkFZTUIzQUQ2eElUUWl3Ui9LMU80WHBhMWxKRWkrc3BG?=
 =?utf-8?B?NjdwN3U0WUw0NldUd1djTnVaR25oUDlGL3NKeUxoVmY5elZyaUNpSVhmYnRz?=
 =?utf-8?B?Rm5JSWFMdng1T05iVmRpMnB2K3RLVkZhc29JVS9OeS92L0pzRFZ2STZzdnhP?=
 =?utf-8?B?enJkUFN2Y3g5aDN3Qmxta3lodkZRWEFqN2duMTQ5Z2wyMkljejg5b3RoaVBs?=
 =?utf-8?B?cEJJQzMzNnp0MWFueUZOK0FYdHczQW9zNVRqU3lwc3p2UlFCdU4xSUhRUWhx?=
 =?utf-8?B?V29VbGgrOXZpU3dxemg0WjdEMThDaldLRnN5QUVXanBtTzJZUGFuNmN6RXZ0?=
 =?utf-8?B?NW9aN3Yzd25DQ2Jha0xyMFIzWEJIWXlBdytzTDlEWFFHZlYzakFtSHRVWEhy?=
 =?utf-8?B?WXQ5cFdZL1prNVg1eThmaUdZdUx0cVZycm5qbjlicXNKZ3JqbjFwOHFpbU5W?=
 =?utf-8?B?bllqcEFNWGpOTjRWWVVCM0RrN3NRQm9NYzRQRkRGVUJFL2ZwN1RLQjZPdzB6?=
 =?utf-8?B?VHdoV1UxRnUxVm9XNysvVDBQMjROdEhnNXdEb1dBUWdCK1VCbHlrTTBlekZ5?=
 =?utf-8?B?UG1jSUk4U3Z4WUVtNjkrQnEvMWs4VWF1b3NLQ1hJYkFGeDBuQlgvTkRlUkk2?=
 =?utf-8?B?emxqcHkzbUpjemVtTnB5L25pdURVZFNxZEsxZlFLUk5oblMzUjZTVjNwMUZR?=
 =?utf-8?B?YU5IWDJHN3JtWWkwWnRGNE52bUZkSzFodjgwVytLeGRPeGlBZkNBMEdsa25t?=
 =?utf-8?B?eUtyNXM0RFpSQU9wanNKd0lzK3hCZjdrQzBWWUVXMVRYVzdFNTdSQTJoTmdt?=
 =?utf-8?B?N0h4Z3FvNVlTYnNuWHY1d3UwK3RHU2RsL3g2cHJzWWNRNStmeEhGeFZHUWF2?=
 =?utf-8?B?VzZQd1k5R3RiSjNxNE12UExZRUhQa3Y1M3pOVzRxR0lmRkpIUmVPMlMybzNj?=
 =?utf-8?B?cG1pYW4vNDJoT1NXSnpSb3hqUzRvcEtYMTQrbXMzbjA4OTFaQm1xUFpDSGQ0?=
 =?utf-8?B?blgyQ08yKzJyc05SN0x6NXY3S21sZGJmOE4yZjFzZEhFandZNUZsTnpVYWVY?=
 =?utf-8?B?TGhGYXRISy9IOW9WYkNNU1B1b1VFQVd6eHhoNHlwbUlMc3NhdzlMUXo3NzRn?=
 =?utf-8?B?TjVUeEJyQlZleHI5Q0taZkw0TkFNRjZ2bG9JUDh6L2tHeEh0b2JCemhNOFBl?=
 =?utf-8?B?OW1ialhHVFNBM3RMNUFUcTVYYUV2TklHZmxCWFAxZXdiNzZwdXR5aWpkdmc2?=
 =?utf-8?B?YmNnUE5lUEhrTE5SN09nbVoyamF3b21kQ2NOdTEzWFVPUUhQU0Z0VHFLSDFU?=
 =?utf-8?B?dkxzSDJsUUxuL1BDa0VTOUtVOTdjb2ZQc2s4S25sVGhEcWtDNVRTMG1tb0ZV?=
 =?utf-8?B?VVdneDJLUmxaS3ZZRUtxQjVWQStjajYwMkNOZjZqMmtjUVJkaEFubVJOOE1H?=
 =?utf-8?B?Z2I3RWl0VXZuZ01XalFVTnU0QStFQlVKZUpWeWYwRm1DUFhDL0FYamwzeTVw?=
 =?utf-8?B?ZmRWSzhQZDhjOUNwNExGRkt2L3hGN2pnd3VHL0svR0loNDVSc1lIT2FlaDd1?=
 =?utf-8?B?aktGN0NQZWNIZEREYWFEYnd2bFMzbVk3M2xnR1ZnUzlPNDJqZ2VmTFdrTzFR?=
 =?utf-8?B?Mk13dTVvYnF2alJzUUdzZWpWVXBkL3hNRW55NzRLMkV1SDF1c2xFWGVJdW5O?=
 =?utf-8?B?MGxYN0hDUG02WUhIbjBMS0xlVzRqT0JEblVQN1VTOWs2eWl3WWQvVHVhdUhF?=
 =?utf-8?B?QjloWE5kSVRhVFcvWlhsdHZTU1VmSXllVW9pdEx5MHNURmc1OWsyRmZNbzhX?=
 =?utf-8?B?ZkdxS1RBc2ZYU0Z1NktySUdLZGNPVXlGMVY1bGM0eDBqMkJWVXlZQTRFV3dU?=
 =?utf-8?B?SndMc0k2bG5OK0pFeEJTLzNiWlZpbUV0WWdjNU5XSmgwSjRNZHNEM3Q5cDJW?=
 =?utf-8?B?WUJWdndMZTRIcFpWN3ZYY0JKdnhWVENXa0liRGJGbjhKeXI5RW5QdElxaGh4?=
 =?utf-8?B?NW56b0I0ZVpBbEw1VmhzVG90VThMRlBFS0hmOGtKeFJOMC9kbkNubzl3Vm5J?=
 =?utf-8?B?UkNEZGVlTWIxUnlaNnZYcFh4TmdGeXk5WFNZM3dOM1dSTWhTRjFkRXFEbG1S?=
 =?utf-8?B?SW8zYTdRaHFFdjI0cWtpWVZLT2hZbk1VSGppSDBXUElCTlJhdmtJaklrZzlm?=
 =?utf-8?B?NENmZmR4bWsyOE1pcmZGOUNGdGhWS2NrTmZ1TTQ5SFJPQ2tDRGl4bjhDQldh?=
 =?utf-8?B?eTRyYzh2NEwxNm9XLzUyckllV0N1MDFGZEV2d0w5TmlySUxtVmdna0NZMGZs?=
 =?utf-8?B?RG5PU1hNMk1YR2JKb1M1UHFRS3VSR25ZYllhMm1BOVBzQmlDeTRXQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b490e67-124b-4a19-cf93-08df5f2b83d5
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:27:41.1082
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IU5a+w8NIH2/TEPMs/2ErCMYeiRPQdVxC57kHzhbQ2LMgRtEpe+qKg8Glvkpwqx4pYhVqt5+lKcTpor5OTfBDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFA8145BD40
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 626B68000A
X-Rspam-User:
X-Stat-Signature: yg5998bipfgk799t7bcnsraqkk38b16f
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797834467-447661
X-HE-Meta: U2FsdGVkX1/sBX6OfmgGw/eCYTwQ/icTw1tTG8oagGESfglEHqppKCb5FaEv7K78rx2HnznYmMu/5g9+RfESbOTQAlUm2vXpdSxcxChWOwN18TSUuNsVoSp9hdN8T7j35Pg58WRqqBJ6nTVOmqv7ftYGnoH5TQeckoZV5Lx779emAbKwMsKDTnGDj7DONLf2iCOaZLdI5r8G8WMJdDDchhfoNsCekJJJbFYgagdE9ZgsuorCQ1Y7bJ99AzrOwuhaYZ3Oa/tGBc2SQw8RtDB1dVHiRa2JA0n1Su1pjCWzTizcQkFA+ebMKPi+M0YlLiYHlLUAnhl+c6oQzRfR1sQuKGqWheoBV3Q9Spzo7WkyhjOLqQIq0MVn8vlFhtK8QhTrYHhCcJOlbei5GsLuBW3fPihPXvF1b/XKysObdKNo+XWeXvSDE4Vw3vV+GhpSsX/zR7bp73uMju+E1gpRfvexfGZEikd+UEjl8M1WBM561a0dyM3ZjrYm4dsM54XYmwKTSaXwNbsrQCpFQg9/mSgtk1N5UEM9qyfTIe79DBMj062ovNe2xD9DLSiO6cuAdZTMr1uaXpBBydwzMCmSXRfgf3uBrxoqtTwN5bRCVlowq4RZ3mEjUceMy0IeT0a3g/UQP65lHJwXGdzb6YiLD1iIM3Krqwkk0hBmxbda2/PSXcFsO6TS0LuiKOHPPTsyU/oeb45gd9Z9d0hRJ+f8LMVREOWqOKzMgx8bQ9tQKPdHOtVP+sFBHvudauF/cwIDsPmPTb4n28RhQUr8NUmlPsY3rVQJ99YlThuULfSR7jVlzOO5L6ihKXKNPsuuadCc38x0hD1C6FWq8lAAhLqftc5qzYrkDm8cJsGAoMmP5HCS7/mo4E9HoAxoYjnwPGIR/26pgh60/YN/JLLqLmkxp6wtTGZ/aYzJ6BCf4NqddGs7hl8DcM8z1zjzl8luM6MafJ8SC0dijH90W3HqVb2aJAG
 zBLk+we5
 CM+gxlNgalazLKRy+2aDG07xlmftIwsfqO0GzxDNSN9zvLEowDv3L6ervQmujDki9X2laJuVc5r4dvgGnneHCMNIZ93ZyOn/u0BNP0BbZyLWbORcjrJuaWWjV/fR3sXQ8NBzR8MuakKGB2V4avEksqV4u6qugRBWVE0h+R83du2F8B/fo6Zo3p/J/X4BWHBfTJcxc1xYoVSB7aycNvG9c5YzJ4IkKfRLrTQ181Zug2rEUmIChmkNuKt50Rodc2c6OMD+B4owq17oRRfUcDEzthqiqqobklP7lggaYjXxf07h6lvGTlZzAdFxther/V0AGwBISG8vj4TnrXlDnO8QVg0zHErkhA1P0Ju33qsTpbsxIGxzEjbkuFqQxzIC/2oetLjTchgkGpmCgU1X8Vt5cO1viG3dj0crgLvQ1fskcV7NOFNBaeTOpSVy3Q6rxM5uWl2ZSPERV9/aXTcozHceB2NfI7flTJcU+0x7sYisDJbApmoDtLlnnZOGgunL804IZpU69lsnfdMGT5Ssbmu2RzrMLVxqfhIPO+wjGNGaABL1s3jagCAS1lhKa7x5xAuS6TKP+a8e+IiPwYxN6oM7B4NJjdW1qLRaVIPdwdj5yN5oSEbsFY9ZXOW+beXusCsqIN7TT4eb2r9P8qGEHVLFCLUBm/doKFOnwUgwYAqEeXA2HWBx+iUx0WSz6IE9S8dw6PViieazK0rsdaVaYemwivCJUl7XLoCpvUDNX2YHpIaAJv/7y8+UxD6ksCpIzRyqgYz0ecgMz9nC0AiYSQehxICKTIsSOOygH3WFBfy4yxdN5/4AUg5s6LTfv9CUUhHZ4K8n+xRdjk2V3Qo6uxsu0k434TGcw1h9DxkS5koKRRiuhTqY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/26 01:51, Dave Hansen wrote:
> On 12/16/26 18:42, Borislav Petkov wrote:
>> On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
>>> I meant the CoCo firmware stack. As you can see from the existing x86
>>> callers that need zeroed memory, they do memset() after a
>>> private-to-shared conversion because the conversion can modify the
>>> contents.
>> What CoCo firmware stack and what does that have to do with zeroed memory?
> 
> IIRC, there are SEV (or maybe it was SME) variants that don't hide
> ciphertext. 

The ciphertext hiding (an SNP extension) makes the hw return FFs when accessed with a wrong current ASID (==wrong key) instead of returning cipher text (what all other variants of SEV do).

> They change the memory encryption key on conversions. Reads
> after this see the old contents, but decrypted with the wrong key.

Correct.

> It's not quite right to say that the conversion modifies the contents,
> though. It _looks_ that way, but there was no actual write to memory.

Weeeell, in early boot an SEV guest preserves memory some time during conversion (copy somewhere, flip the Cbit, copy back).

But at no point the PSP FW knows/does conversion or requires memory writes.

> TDX also _must_ write to the memory as a part of the private=>shared
> conversion process. You get machine checks without them because TDX
> endeavors to hide ciphertext.
> 
> Aneesh, I also think it would be a valuable exercise to collect all of
> the "encryption" users you are targeting here and explain what their
> properties and constraints are. That seems like excellent cover letter
> fodder.

I'd add that there are two distinct cases for zeroing 1) hiding secrets or 2) getting guaranteed zeroed memory. And 2) did not really work but everyone knows to not trust __GFP_ZERO so we have memset(0) right after conversions all over the place.


-- 
Alexey


