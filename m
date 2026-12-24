Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EF94606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 11:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NkTje8Sx
Received: by kanga.kvack.org (Postfix)
	id F0E7B6B05B0; Thu, 24 Dec 2026 06:05:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE5CB6B05B2; Thu, 24 Dec 2026 06:05:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DADC86B05B3; Thu, 24 Dec 2026 06:05:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6F5E16B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:05:26 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E53061C40B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:05:25 +0000 (UTC)
X-FDA: 85578595410.06.F6F4B3D
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011007.outbound.protection.outlook.com [40.93.194.7])
	by imf03.hostedemail.com (Postfix) with ESMTP id AA71F2000E
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:05:22 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=NkTje8Sx;
	spf=pass (imf03.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 40.93.194.7 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798110323;
	b=XJNQ+HKJ1T9Il7CZlW5lnfJUI+SRYDs0igQS44+nEXl976RFaMj3pfFFbqu3LGNIWXY3AF
	jqI0utoqA34uOxVhA27qVcdIp0jl10bhxuHSVk2vbhgeJNO9IFy36ruO3zNqeBu9crmy17
	MgjJtIA9KJ09T5YveJV25vCLvKuLlGY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798110323;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Tzto/Qr7lV4j9HG2Va+rGAmb31EqRwoAZgEYlkKMevk=;
	b=d94d/ol0XQUPUDf/53ntIq3720HxQfzTKa/TR7AiqiUf91RFCBzHVMSpwg5SqvX/fCDRWr
	E5jdwW7erj6BBsqvClW4zcG/Ag8qH90C/vYQpj1q1AKjjVug1Dog6Okpgquz/58MkNrRAh
	a8/b9dHJj4isg3RcenBvHbQYH35J3fc=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=NkTje8Sx;
	spf=pass (imf03.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 40.93.194.7 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iTlH+uCqib3LTTII/kt8EFB4wOOJ3OEKDXd0igqtGoImDdXBZvbNG0wrZQISxkcUcbq5vxjmJI6oZYGgmWAfzYHiNzht5Ww8/c/cKQK6cWs62h9/V8kz1ggP2rcX4UejDZ5FXOvtMND/aA22HXTmKaXzNfsXAsBFjkqpuPCqDW+kA95l4qudCLxqiL0x83+3Y8ivwzoPHm7X4kowpSf3NFocPCYbAs41uGjQ9bCWYKPU6R7cf17gMerRdsNbB1BhPhh+kVn6KwwJTTzZzgHzYgRb/x7UnmHYgBCBUZVJLB/OG+cQBz2wHwduQC0PI/K3d+yWxHNsuGTfIQIh9ZPeBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tzto/Qr7lV4j9HG2Va+rGAmb31EqRwoAZgEYlkKMevk=;
 b=VF8YldZH7lZV+QkXTeCalTF5U5svUO4V8iUYzTkNjs8Bjoog6zSU9KCx3dW6MhxRk8s3zGBN4iqH14m/BMRbk4gZvh1im7Hok/Fih5JrY2mfblLmTeZBuMKaAGmTQ4eAh2s+66G38057KrdIRNdUHwBEdycSbCIUDqNjmTylmAn4XT2wKveaK47/DtrEfPGDp0i3x/SiRehu5ODUQA4aZYRGdtZaacX9msrdpgfr0zlEXD1y2jBbuWdQiMOda5kphEnO9Xs7XfpAOTdchQcj63JFh1WYgv422vTiSsgsxzyoQwsU+D+iB7ogyXSBC8AhBH1cJFxOTrtj3LBNJKUTbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tzto/Qr7lV4j9HG2Va+rGAmb31EqRwoAZgEYlkKMevk=;
 b=NkTje8SxxkCY+mUqjL+ZA1a9xCQAUQwOaC/NqGIaQblGS97dIz8DILafjZPqhPT338uhU3bWgAB0K4t9W1TKHwGkY8OWQ4k7Xt/rVNVcDlt2srVfpCS+03YYTGK82H1i8Yu12EVtiITpnjQNXsBDwrPQb5bjdGtHtlGK89D7SFk=
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by SN7PR12MB7953.namprd12.prod.outlook.com
 (2603:10b6:806:345::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 11:05:18 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 11:05:18 +0000
Message-ID: <fef0f1a6-f42d-4b5d-bb82-ffcbcbc1f4ee@amd.com>
Date: Thu, 24 Dec 2026 22:05:07 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the CoCo
 sharing granule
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
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com> <yq5ao6alkazv.fsf@kernel.org>
 <yq5ald5pk82x.fsf@kernel.org> <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
 <yq5a1p7gjsga.fsf@kernel.org> <2929e574-d04b-4cc4-b618-40f5f0aee83d@amd.com>
 <yq5ajykz3wzg.fsf@kernel.org> <b02e82b2-24aa-42a4-8491-a35e7975b115@amd.com>
 <yq5abj6b3sne.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5abj6b3sne.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5PR01CA0123.ausprd01.prod.outlook.com
 (2603:10c6:10:246::9) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|SN7PR12MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 75260cd2-e0bc-4bae-f797-08df61adcbb4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|261102123227099003|10067099003|261009223027099003|261026140227099003|261022115727099003|261021121427099003|261026121527099003|261022105027099003|261028144727099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	JnIfjWC+ZVmzDFnebq89mw8p+g8f8idb4zbgmz4u92fSy90SvlAFf87VCukVvmVn4QKw3UZanj9PoI1rbswORHfXK6jAo1rYXCpNlp0JxATwBHBD+9oQ0FqEZFvE3f5rHSxY6aKudgLrhB4P6t7onxpW6PMVu0BDLOcH+8PmrpjvRXSmw6r2gDmYqdRQIqE3TNvXLCKHbu/KF1CPlVw16gFD4Wy9iyW1vCr229HsJsfPudu9Z/OfK4+uRwdRNORfG8lSszlgMPEzVbj8mb6CMbLAhaTrpr7qtV/h6uTtCxHjosFOYe17BS6kjfcN0t0o+96KVasEQR6YojDX9zdnWs3u8HKLljgngq/qZuuSz/JfmHnmLi+6so4A0w3cqnRPaCYhuHZO/Z/yifh0tf45MYIrq68ADPKgD8rMIf1r3fzZJsDq+6AY9TT3aBQN9SwtxVVPfjzYGQ0hU+UACr0YrNpH4YSp2YzDoHTq+YBi3upFBEQusbVyobLEo7BhMGvuTFHmvLkv0koJdFKBpkSS5DkgQQjx0uFfntDOIJ6Ypyee/ZjRZ7aAvJUzNoC3nhdKfW1aXEis6qbpL8SGn3PY5211NB4k29dFmGnA2u1YTmXhem5gSctVUlveLChJwwi7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(261102123227099003)(10067099003)(261009223027099003)(261026140227099003)(261022115727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261028144727099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QktCUFdUZ09kZUtveExQRHQyeWpRdXp2Yi90OFlGN1VnNGFuekhCMG5PUlhI?=
 =?utf-8?B?OWs0NG9MTTEvYmdZY042WkloV3g5eXMxWStybm8vWmhEWW1pWXNNRFZMcFhM?=
 =?utf-8?B?U1NMYjkzeXFLOWxwRDZSSCtiOU1kamRXQndvK1p2NCtnZFBxbldEblQ5T2xZ?=
 =?utf-8?B?TXk1R28rZkVXNGxMQXZSZklmRkVWekFVUk9NSDZ2c2xoOFp0TlArdVlYT2pI?=
 =?utf-8?B?MjhXaWtnSHkvY0o5dFZCc21UMEw4ZXNzazV3ZDJHVGhIRWNkMktDMFpLN3Qw?=
 =?utf-8?B?TlFBQzV4NE5wVkoxK2FqYUNUVHF5WjlKTzNFeHNjYlc4ekQ1MnhHUExqejNL?=
 =?utf-8?B?UHVQV3VxTlN2MTYyMTFnYW55OXdZZnlJVjN0WmZaZ254a2lIaUpoOWxXc3FR?=
 =?utf-8?B?Y3JXbXdiOW9vSEk5N1lFRVBxLzJOcmpxRkc3RThpY0Rhakg3OHBWaWRKY1Uv?=
 =?utf-8?B?MXVFSjl3YTFVYStuOGFRRGJBUnhsdVpueXJxM2JrTUpLc0t5SmlOVVVCNDhI?=
 =?utf-8?B?TUx5QXFHaEh3aXpoY3UwVHdxQkdZSXY3bWtnUjlkUTM4SnJKSEMwZEd0NkFw?=
 =?utf-8?B?aWtUUm1PVVI2ZDdSbGo0RjZvVy80cEZyU3VMOVBsbXUzU1JmcGlINUdFcW5u?=
 =?utf-8?B?Z0wrbC9XNGRjSlBpNlpDRzRFdnltb2ZRVlh3RHh3UU8zWVVmbnpLdy91UHNI?=
 =?utf-8?B?VWR6VUtYZWNZQ0s1L2lId002bmRwZURIUmpmMnlSS3B2ZFg3NDU2bVBvVlEr?=
 =?utf-8?B?WFdqZ2w4RHg3U1NXUmtqRHdyN0VBeUY3NmpmcllVRGpoUVJ0UGlOTjByQ2tl?=
 =?utf-8?B?cUZSOTZUaUZaNGJqM3B5eFFaM0ZOYzJFU0dGZjVnblVBMERlWlZ5dWZRQjdW?=
 =?utf-8?B?TlhMTDNZUDZWZzlTTWk5V1pmWUJPaHp1bDJDRmw1QjY5dm5FZ0JhK3d5UDBW?=
 =?utf-8?B?N1pJQUQ1TGpWbVFlVXhSTWkwelpxT0kzK2NCUWkxeUh5TmlOeHR5STgzbmp5?=
 =?utf-8?B?THNmQ2FRTXVVUkltV3BKc0RKK0xkbVFHM21rbVdIbkRON2VJWXpEZm1iZEtj?=
 =?utf-8?B?OElOMG5nclFRUG9BMWQ1eWtzQk9VeUZ6dWl1VSsyRTZLbGc2bDJQdStsT2hv?=
 =?utf-8?B?T28yNlQrYStFRy8wbmlFVlZjZHIyZ3JENCtnc2d3YWQ3U2NZbHJtek9tSWta?=
 =?utf-8?B?R0ZxWS9DVDdDYkt2SisvbndYRzd0VWs2TlRlSTlZZEhUaHdremRKdXBkbkVN?=
 =?utf-8?B?YURTUTVLYUFNMm5yVkZxUDlaOW5vOVc0TlNkR2ZJUEpMZ3hLcEVTMVdIb3RF?=
 =?utf-8?B?ZFcvVjFzZ1d2eSszUlFScTRXUXBwNzFMZWlnMWhPZE1CcCt2MlROMjhyVlR5?=
 =?utf-8?B?TDNXaW1iK3ZVVTBUQWdzOFY4TnowMU1BWTVvQnBDaHJUREw2aUdTVHVhZmNv?=
 =?utf-8?B?RjZ5elZhR1QrYmJwZDlUWHYxcU5GT0oyK3c5ZExQQTdvd1o3NW5pN0VCclhJ?=
 =?utf-8?B?VmxYS1VRRm1kQnNVRnVQd1VYaGZ0d3doRXJlSm1kWXFjdjl4Qm5GYWZIemp1?=
 =?utf-8?B?L2JVc0FvT200akQ5VStScEdRb25UV3NjSjhWeHVOUnNCWHRVQ2JLTTBreWNT?=
 =?utf-8?B?b3FDV1lVVDVxRVVMTUxsUTZWdWJQb1QyVVJlSnVLbnMzQkZoTW5RaDZDU1Mv?=
 =?utf-8?B?V3U5VmVZeEd0aDRPVWduSmw3YTUrTFFBM1NlQk9NTFIwd2lESFBqWFArUVlj?=
 =?utf-8?B?dGN2VjJFVVBYZlhIZlliN3JCeVp1UlhpWkJySWZiT1Q4NnptUkUxV2U3WFU0?=
 =?utf-8?B?TnRkWHpKandMeFFVend0akF6RFRWZzg1dFVNSUVBbE9jL1ZmVldtVHBBamNp?=
 =?utf-8?B?QVpzaVJyU1UyQU1uVFY3ZFFXMk02NVZoU2VRblNNMVZaWGRFaGFQRzR2bCt3?=
 =?utf-8?B?QVlOdWR6aHBhSjNpL2doKzFYWmhsNjlvbm1paWN2U0MySkRpSlNORU1pVkRi?=
 =?utf-8?B?dWhCWmZZY0xvRVJCbzB6ZzdpdkFKVm5WT3FDeUhzMTM4SFQ5REN0OGVUcGR2?=
 =?utf-8?B?M2EwelpHS0loWWlYWTBaZTcrMVl1S0t1NjAxM0NEUEI3a3hyb0U0ZUR0Y0sx?=
 =?utf-8?B?RXdtSWZSZGd6MzVqbTc1ZkRiSG5SQW0zV0VmWHZLekdnejJ2RnU2blVGbEhS?=
 =?utf-8?B?TGIyQUluT0lNZkNndDNYT2VabitGM1dScVdhdEQvVUlES3lYbnRpekthVlht?=
 =?utf-8?B?aFArVVByVWN1WEdJMTBvZDcrRFdzVDBxYy8ydHJNalpGOWI0N213ZDFva2t6?=
 =?utf-8?B?YmdsZDNXY2o1ZU5aeCtIbERuckdYQjVnakFIdzMrSE1Xa0VTeGdXQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75260cd2-e0bc-4bae-f797-08df61adcbb4
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 11:05:18.5804
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iyBIkaHP6mV8sbRLq8utX4GpGaY8LYLJfBZirvWnkOHZDA+jKPN40Vb/eB8w09qhn+U7pBKI60e6eZPOOy6SMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7953
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AA71F2000E
X-Stat-Signature: 8ons3ihmkdhuf4mw96mishpcdiuddo44
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798110322-806054
X-HE-Meta: U2FsdGVkX19L/mjLr12Epbiby8BvbbM9Jys+t3TJtwj5Tkw0ElA8wkANlKoezTwZGCBtpBh2tx099LLlNWxWM0c2G0aQ+wMBwwfIlcSb/zd1Gw0R5xyqD70GBNhMUqhikV6e2EZIsJNC+JAGw4Hq/hcV5X/WYd9BLxE9sn6gJabZYWefJyHZLfEnbGcSODWjPFyqdpYE3CXUvzcdo2DT1vzF3xTLUqQM5aCIufp3pBYKrxPHB3Wh5AmA9ZPYJgylGUapZI9LB1I1tUZ6xWsA+wXr6/hWhILSczhZyp6z2XRXvf1vl/VDF6oM23bQEQLE/vtnqsY1q/8+suIJyjbOrP+UY4PLHXq8QDR+D7pGcx2GbNVkc504xc0BQGdeg7sH4TSaWnsSFSa9TvahKzkDEsdXbCOaiCLrenso9x4HMhqPJUXVMfUtUZIYkEIRLvCzM8jEZBS4IFOXpznk7WuiZDE9CwjBk1RzsJXXJBSwRw6+zU5e+0tAvOmk20/ZWhKPgCT7hLLFS7d9P5J4fptWfrAhxAO7Qn45Gb/p4QE1ykMqy8wTol4RV8UaR+eo8ZnsQSI9GVt0UV+zUnfXnlIsSSqbSkO7bK4dy2KuT73bBzjGGvT1htzoynJSnryahB2fIFIZxjHMvLee/U/Pm4WX0B2PEeZbyo2GypOaibUorGMmQBIxJA2ejx9ERBBAlwpsYKF8Bh64p+mKb6azljIql2qOrDVhxwYfbeA2ZTJrCXtb0MUo34LvSdpS7rVzsYPr3GD3nkHlaKjvALRzeFoftoANYQOdbKB6a7ewtcZWFT+Kw1hejCss/3pWTuxMD69PLv9FuRkrhQMZvvDfcRKE0Di/7UL9lhxN430isXrhtwIeqbPsBLysAL4oMdrtiK/orVGu5g9R3I9hUE8LPQ6ZrtR15fXb64g13nGenZ/EhQdlCZFo+HZ1YslXtcAihRZz5aLEa8F0W2Xd88wmsoR
 +7YvZTqW
 dYHh3Edh15cFFgN8M8kHk+1MHLJdZxJtCyLANKOu1BHBIT9BHcjCuzDvcdtTefuP+BKnyOsGCZCrdS+L4qpDcWLTwJoR3yA8IroGKCbyouEFltTJg1rzJZi9dMiaWbjdrWQmtzyEApiam/Tdod+RbzLWICliAdqkey0rY06djj8jmnJWADpGqp9ogM0iseOovoBVDup+DbyKE71fIjVgqi6uTAHul47WBpyvPjJPgiJjiJVkUXV68JMsnoI7QoSCSCXJ/n7Mou1LZksc5I0DSjbrS9cbTduULqn26pC1sBJ0nhcbz1+RJbrmKMuP7eQpj5iaIxbi0AO382C0pXS11kSAXA7541eB/lwDyKSAPU9MT2nKC/qGY0aKrbh+cjkd6cySbAP3M0e7Tiw80HAFX3I1qJZTgnyyLLraVhO9Djw5PlFpWm1+CooCOxaPQDfQBj8M4uxF7S7NDbXOqDlCBgr/U2XmxU22c0MrW6+lq2+TilaO8apAMZ2nfDUSD/AG44Nbtp728P5jGWwTzyu57fBurh3qfTHxyAYoTKPtDLoWOyLZyf0J5CKlBFj2BTEAvQXtK6MjJXuUdrA6txD7yk/g9yJjdw1/9qtvBKddzjZfIHxKu/2Q5hVCrMHTH/MO7O6qAFQeU9AOwj+UsL5h+b4p6uZxg9yU3ijLH1ghwvVhb7SrqeqxwQfqFu2tfb0rx7S0ysi1b+ckTr+HqZ2eiRoaDF8XRC2MsEbei44RikopDQORB7Xx3FtyKiBT1BEMvwi4XfnBO/WZHQvxV+Wrejl8+SVb1YXDN5Xufipz4jz0N4MuWc6/dv08yf4loL7Sadd6lZLC6BKh6JMoAYhuHdq38g8XnuCz2LaRSui9olMi6/kWQvK4VSQQGPU6IGRweJDix/WZGiVHxYWdXEZRoOq8MQ48rM74TNhtc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24/12/26 21:00, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 24/12/26 19:26, Aneesh Kumar K.V wrote:
>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>
>>>> On 17/12/26 18:07, Aneesh Kumar K.V wrote:
>>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>>
>>>>>> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>>>>>>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>>>>>>>
>>>>>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>>>>>
>>>>>>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>>>>>
>>>>>     [ ... 141 lines skipped ... ]
>>>>>
>>>>>>
>>>>>> Back to my patch, I thought since we say "SWIOTLB is always shared",
>>>>>> enforcing it right away would be easier to follow.
>>>>>>
>>>>>
>>>>> We currently use shared SWIOTLB memory in CoCo guests, but we track that
>>>>> explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
>>>>> follow that field rather than assume that every SWIOTLB allocation is
>>>>> shared.
>>>>
>>>> sure but returning modified attrs from an allocator is just weird imho
>>>> - the caller asked one thing and got something else. thanks,
>>>>
>>>
>>> Another option is to reject allocations from a decrypted swiotlb pool
>>> when the device's allocation request requires private memory, instead of
>>> changing the requested attributes to match the pool.
>>>
>>> The pool's cc_shared state would then have to match the allocation
>>> request; otherwise, the allocation would fail. We do this already.
>>>
>>> struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
>>> ...
>>> 	if (mem->cc_shared != !!(attrs & __DMA_ATTR_ALLOC_CC_SHARED))
>>> 		return NULL;
>>
>> That's worse. I am doing only semi-legit thing:
>>
>> ===
>> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
>> index 53119065ab630..fb1898cdd9c12 100644
>> --- a/kernel/dma/swiotlb.c
>> +++ b/kernel/dma/swiotlb.c
>> @@ -506,6 +506,7 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>>                   return;
>>
>>           io_tlb_default_mem.force_bounce = swiotlb_force_bounce;
>> +       io_tlb_default_mem.for_alloc = true;
>> ===
>>
>> it is not so unimaginable config...
> 
> I don't follow you here. If we want to allow an allocation request
> without __DMA_ATTR_ALLOC_CC_SHARED to use a shared SWIOTLB pool, we need
> to account for the returned memory being shared when constructing the
> DMA address and CPU mappings.
> 
> My patch updates the local allocation attributes to reflect that.
> Otherwise, we need to reject the allocation. I am not sure what other
> option you are suggesting.

The other option was here:
https://lore.kernel.org/all/20260916115159.1938195-10-aik@amd.com/

May be is_swiotlb_for_alloc() should modify the attrs if its cc_shared==true.


> 
> -aneesh

-- 
Alexey


