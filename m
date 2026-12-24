Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52378606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 09:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QFdgt5kS
Received: by kanga.kvack.org (Postfix)
	id 3ABD66B05B2; Thu, 24 Dec 2026 04:08:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3844C6B05B3; Thu, 24 Dec 2026 04:08:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 272C26B05B4; Thu, 24 Dec 2026 04:08:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A26C66B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 04:08:34 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EF308C0B44
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 09:08:33 +0000 (UTC)
X-FDA: 85578300906.04.D594520
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010029.outbound.protection.outlook.com [52.101.56.29])
	by imf21.hostedemail.com (Postfix) with ESMTP id ECE2A1C0005
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 09:08:30 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=QFdgt5kS;
	spf=pass (imf21.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 52.101.56.29 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798103311;
	b=SJSk0cL1WDkfvpY7VKEGQQNaoNREIClyBGBxOQak6+rgHczOctISb/oSRwA9XsSbqlvVXl
	1J0Avqp3gKBq96TLUZppshKZ9ss70AyIyHkUw96FmwQlvgHeM0clMyMzwwtW/xqrDlSwFf
	up06eOG0rRtfctNZp99FDS+YKzqiV+M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798103311;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O8JqVj5f9o7tzFaOmP02Ue8BUWtMO09vStZQG9Gg+k0=;
	b=p2JU3uQTh1qUKCSUzZHI/TdI9YwFueIJUkvUW7PSirMZ5m0NGZ3t1ZPB07zENrVL1kLUfA
	8Gf+Q/HPax+IqFL4ZwBpfPnR4YsixTKW5QLpIuUUAdR6ixwW5B7rqvSfHPcSFIl+91HKtj
	lrnnxev6tIMIE21hEh0cZLFO5GouKLc=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=QFdgt5kS;
	spf=pass (imf21.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 52.101.56.29 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ijQ0Tf0C8koRzoZDulV7rouP/jc0BXzCtbCh7QZ6Cu8q2RmmVVlw+R1oxFqKh6mWYAlqR7NjxrSRbWDTHQCQ1d0SRgShOgRaqXrHOQ7nMTXMH/G1kcKm55/ZS0hKwmAGY5aG0mtStu4oUZ7xSXkyd5FKSH4+vSB0Mor4C8MSiBaZ3AyRcQvamD9YqJgoGIJL829BE1wUD52pE1QlsiaMkX2ZZTjMODVnnt+C10Yj2WDxBllUBkiWSl6pPE441NVEEjZZa1OG6pLtwpTwitYww4GXU0Kx0/t504ztvbR6h/TcUTO3W5Jlw/bFE/FHkoB70oru8hmkpxIHd1pnT8Fb/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O8JqVj5f9o7tzFaOmP02Ue8BUWtMO09vStZQG9Gg+k0=;
 b=HNNk0GBKAba73xmy/dJUULQoK9zoMltjSUID/NJ8oanwJiDWCPWpjQPzkzh/ZjVkNn8h1jFAlDZtmfUnkh9fqI9BbcGlh1oYyhLFS1XI17cSHkOKM09T4lJaUF+wKKxYKuWtPySogSv9LQqYLbd8+/meJFNyls5pDWE72A3QL95aXrINDe5m1uK7U0BDywA7PSdixt1KUQhao2AzQ/E0mJN9xQhwLGlrPWeDwGLjXlDNJQVQi3/cT7bMSqL8OHVrIXfJUTOxGSJ8q3aR9XY2iAg6J6AvDa2g1PkAQ72I9klZoDRJprjc8MdTx13L0gJKlFGQG70fEybulr6vju6q7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O8JqVj5f9o7tzFaOmP02Ue8BUWtMO09vStZQG9Gg+k0=;
 b=QFdgt5kSXAv4TD0nVT18sCdgFZ6wwidtYncMVE0qDO1Q0hE0mgwOaNt5XewtkY1SzcXNXGw1BUQ/fhK9WuNbXV/GRXqet+fq2zRIVIZhODbe0DZkJgTYyz2CWWsRNLZe4y0SKniKz90kbMp2ydiF/4OR5l/tBe0utkxGUDbZxp8=
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by DS0PR12MB7876.namprd12.prod.outlook.com
 (2603:10b6:8:148::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 09:08:26 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 09:08:26 +0000
Message-ID: <db20ac7d-a1f1-4031-b5b2-ff592128d274@amd.com>
Date: Thu, 24 Dec 2026 20:08:11 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Borislav Petkov <bp@alien8.de>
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
 <yq5a4iccjt8z.fsf@kernel.org>
 <20261218184545.GGayV_WW4WhTcAQoC6@fat_crate.local>
 <yq5asdztiytb.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5asdztiytb.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SY0PR01CA0012.ausprd01.prod.outlook.com
 (2603:10c6:10:1bb::20) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|DS0PR12MB7876:EE_
X-MS-Office365-Filtering-Correlation-Id: 89619661-8bad-4c87-5adc-08df619d77e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|261223233116899003|23010399003|376014|366016|1800799024|4143699003|56012099006|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jOpqLdce6d6+Gk7pLbGVnblrHrDCN2rWF/zfHLieY4IKwF2wqT9LFjHB6DRKmWNWyvaArdHNPaFEfpYkoFM0Oz9qJyH8Aj2zGGYvLIcpRCn+PJUdU7Az5UaCeMtqnOnkIOyJLycMbyepVXswnLkEki11oW+vYIcG1+otMKw7EFPIWeUUshKqhzoc/NfNAERLE0Q3euOWwyBEp6/FF/URKJ1hz4cZIc99virREVTlC9uFkOgmMUkC7pBcgknZB4CV3b4AJgbLj4i5fVP2Dy4cfVAp3yzh5/XgyfkwIgYRmZ+9fRkv+5yTv+wvup4bT4umGQmZBXODy7AtSSnpuQHFcUJaJeAs1Xnafjmj4LafAoFjvtGfj4Bnfp24zB05LqTJ+TRypzgZmHj/LVb5NIWR+jUhc9FHpYRpr7mgEKRCgLnnR0jynVqfClBoMXxlr3HYvXZ/7XiYFVVtbe08tydCG1/oOTti8O3yicYp4GsPnFa9Am7nNn1g2vbgf7YiBm2sDrvKmT6ruRqjdt4m9Fb1zQoOCoNbRClBn2qhx1dZZSN1FiXAAsUWOUls9Stglcb4ZWW1UWN+ONWvo/K2etXvjMQ4BV7hA0xe9UdnjyPp80wVWGBpO181ymJJJtN2sLdpTHe9lbXsh+zyccFS3mzx2DRB/Lmb9isqYCWMfzbyoEM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(261223233116899003)(23010399003)(376014)(366016)(1800799024)(4143699003)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QVV0dzk2QnA3Q1BnNG90TVZROEJZWXFDdnFSMkdmQ28xenhQdFZlMWZBQk1B?=
 =?utf-8?B?Zy90V29QR0IzMmZwNUF2UzBzR2VGMnN4dlF0dVVzR2dUSU9uSmMyb1pyaTZy?=
 =?utf-8?B?YU9LVTdUVHdGMVloL1dDSnkxYllHSVZwOVlCU00xdWVvb2J0QVdNMDNmREdZ?=
 =?utf-8?B?RHdDbW50eU5BSGRjNUtIL2ZNQkJWQkh3cHlNTlFJdlRraUpDYjBpZEt6eG1h?=
 =?utf-8?B?MWFlV2FlWWlNMVZlZ0MxQkVrVVp6dzNoc3BPQ0FEQTM4MENybFlKQ2J2bGYv?=
 =?utf-8?B?b0VUQURrejVTcEMwUVdWTHROSEtzUWtwWENtN05UYkNtS1NzZU1QZkEvUWJL?=
 =?utf-8?B?ZUFKLzVPaFEvTm8xYWZLdnp6NXBFeUtFaFA4dkxHNkgrV2JEcWdyY1JWalJN?=
 =?utf-8?B?YjhRWnJLMzdMUzUvcFZaUFJGV29FWGxibjN2RTdVSmE4MGVWd3RKSnFKVDZX?=
 =?utf-8?B?SkkzTXVTUlFpMk5OanNQZm5hMlpadUUwZTh0dEc0U0tvNGVELzgyWHVybzBv?=
 =?utf-8?B?bUFlYWxFeFc5T0FGTEprMitqellsaHgvWHEwZUpQMjlsU0ZySk4rdEpNYWlm?=
 =?utf-8?B?NkdPL1dacGFqUklVZTkxUDJUOGlmUkNQN3ZuN1I5S1dBTVA2ZFJBWnZLSnhF?=
 =?utf-8?B?ZHQyR3Joc21kN0xXcWN5dzhhU0t3QlAwWkNINjVEQXZxeHFEM0daZEsvYytC?=
 =?utf-8?B?Yjl2YnZLTG5HUW5YSHNCT1ZCNVlyN0pXK0JJUm41TmNjREhvQkdZdmdmUCs2?=
 =?utf-8?B?QlZmR2VVNi9YMEJ6cm5tem1iSHBuY3dTeTBPb2tmWWNYelZybkswZk1wK3hy?=
 =?utf-8?B?aEZ3b21VdFJuT0lqQkJaN25uYW5lNGRnUGFGRE5Ya1pwSXpvbTI5ZllGNWdt?=
 =?utf-8?B?bGs1Q3E3ai9DOExvR1JPdUYrZmVEdndTN2FNUHptVUpYeUdGWHlKMUVZVGZI?=
 =?utf-8?B?cWd1M3hNSkFJd0YyemlCaEFIY0M4MHZiSGlRZFdQVU52SUlNRWMveFloQmUr?=
 =?utf-8?B?bTZnZ0FtOWs0V1NBbno4VXFxR0wwbUhML3JVc0tYcm9WMVIzUTZLWkR2RUVr?=
 =?utf-8?B?MmV6dS8xYXJPWVFJd0JyUnlDL2RBUHozdHY1OEtINnA2Y3pKYzZIMUVzeVA4?=
 =?utf-8?B?YXYrVFVHQ1JiQ3JwSWtzQTQ5NzFHK2M2TDBRZXlvTGJWelhrMmd1K0VIcGNN?=
 =?utf-8?B?N0NTRmVKNDRORm81YWVzTHI4b0hhdGhUZS9SN1BoZHdncTJzVExrcnZiOC84?=
 =?utf-8?B?d1V6TzkvcmNKQ1pXQXBIWkVVTXk3anYvZXpyRHViMys0cTRSR3loeGNkcjlq?=
 =?utf-8?B?M0hJZm9ZNDVSa0Zybk1SMGZiMkR0UTYwVE44VmREUldrNlk1TzhZbXQzTEYv?=
 =?utf-8?B?UWQ2ZHpGOS9sdTg3V2FPcGh6VndoR3ZKdmtUVzdvL1JiWEpzSVBRcHAzTEY3?=
 =?utf-8?B?MnRUZmZzL3ZtODlNSS9BcTVnaUUxR1NqTmJXT21xTzk1SStrdzlzQ3FXL2Rj?=
 =?utf-8?B?ZWJkc3dMSWxuYUtZcEp6bFNneUFuaVpyajZLNStDNFR1RGtpV280TWV1U3J0?=
 =?utf-8?B?ZDQ2Tk5RWklPYy9lMnAyRTZYeWdIR1drVVBFcnV3bXB2TjJBNlIvQ3doWlVZ?=
 =?utf-8?B?TG55WFlKUVdXdk5ZRVB2MkFOTlcxeW1sRDhEWXpvMVdYMzFnZHdtZ2VsamJs?=
 =?utf-8?B?cGdvQ2lrUjRKWGFNNnh0VUlka3hza1VBb3B0N3AxRzB1TG1hUUl5M1Y5bzg5?=
 =?utf-8?B?VjBMbG80MWUzU2srL0s2K2JxWGNjVVlXVmhGUTFPVXhrQUFCZVBYTWFXOUFM?=
 =?utf-8?B?U3NDWStJMGVKazlJZnlkemFKeEpkaUNlSGdRTlJIdEFhN2NrQml3WmlEZHRu?=
 =?utf-8?B?VURIeUlrVXVEcTJEMDU1RDhucG9YSDl3RVd3UzJ6NjJYdTRhQ2UyQXVEQWFM?=
 =?utf-8?B?WmxRMlVVZ2swTEhDYjhEUW1KQ21oMEJFdVlRNlBlZmo2R0hHaE9uUzcvUi93?=
 =?utf-8?B?eTQySTl3SklaS1RLR2hWRk54Sjd0RUhVSzFvQW90TGNJODJuWG4yaS9tR09k?=
 =?utf-8?B?Yk1Oc0ZpUkl5WVpRRktXbmlyTTIzSXAreitwVjBxOFpNSEN0YXNPVTFMcHZj?=
 =?utf-8?B?MzNlZUE2Y2UxNE91M0FHQ0x3VkNDNGZKUGV5UTQ4MGszZC83N0FmR3IyaVRy?=
 =?utf-8?B?VEVLY0NBZjBlOUtMcVhUZ0RhbDZGTHErTlhZeTgwZHBsRHQ4MVFlSzl5MmN4?=
 =?utf-8?B?cDgzVjJlbnNjQkoxVnlNRGFPRVc2K3pyRmN0bEREKzhIdDVHQzdPYXJqU1dv?=
 =?utf-8?Q?0QLP6CBHetHnxOqTLH?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89619661-8bad-4c87-5adc-08df619d77e6
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 09:08:26.0314
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bmmf8jhoOmj21BEKjFEbQLXvtC5ZXxW4xxERv8jWVwknVJdRCWUK/Mo1OYJCxMfOGdZ85shkLolDuX9RQ/nF0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7876
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: ECE2A1C0005
X-Rspam-User:
X-Stat-Signature: kr5qrhrkrrm1eq91mnse5ejah4bfuhuc
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798103310-299832
X-HE-Meta: U2FsdGVkX19oGxslXsb5mXgCMq8pCl6s1AssGOfPL0JLEvieKBibRYdrZqlHlzZkfETH8tX38Ukdp70IpCOyexjfiPrq6H6dw8W/ubHyDWTj5XY+iWKWsGfPGmD5EzVgpxM4HSSg56ZQOO6R2NxoRxd2FjILNKGxfhOsbEAu1sP2SZ85Y5F2b5NDqs3l59sONUogSHyxetkft4yr7lHoU8xDZz6/JHGFjTaVVOKKLLg412Lo/XYC5ryWMim22XeDXd4ehMSAiZkGF47QlNNDaIkBporo80oghuLu/HOfa2mxmKgOaMCS2OMs1lzMnymswT96xgiga8ich6ZOzW+4bhiKwNt6lTYdQGKG1nbgEyab9/b9ECCSfJNtcRdTKf9b8xuG7ZDiWPC/xRTXyalrPjpaaish2gHdJmRF9gobR9eYANIYLO4OUt1VyGE0kCX7XOhKNDL+7lZksV8H3iA4zqkxAmVQ9gcOzwvFZyU3UKxUCo9n3ywBw783VqLK8YPxywfJ6QIc+LU0u9wfAxhN4IugMGke6Hr9qloEkOxKrUoMNwwJSYw7HrmY9wAcEmxG6AeQH0nXT3apeQKEJZhJbcf97yb37vUysX34o4VUYyqbcgTFnlEBlDyTVEZ0rbz6UtkT1nqX157ZN+NboOW5d4fUtRh7KVE3dFs/RgCytyrpPwtHfVjwrHPjIq3YbeAjRP+fBPVM649UmdUJWrIVDCJ8t2tIlQsPXGuONhV5z7/HNjTr/Zs2DFgfDcmy5P1CyrFrYCw/KzLZjznKoMjlJHTq/hd3uZfO2ZYNCR5/mm3u38dfasDK36Hxsxc/JKOiGPRK/RtxMZjRvPh17/MMOqMxAfDSAKmfnRHIVlZsBJzG8yP5TUbHohfkgMHkaT3y7vo22+cibsAyxDV1fVGNMG463ShfSGqYv7S1pNDwSCCpx0hh3j2/Z+iPYduVoVX6elpeF8dshIo9nI/Vsh8
 McVvFF5Q
 0LPINb23BhwxwgvCI4GkLivIoSmp04GTXHO1jjvj4BDOtL9td/TWFUfUEOTsjokqbjeQInKxqBznXyCC3/iVpo8nZ99hEOhUOWJYSZW/x/A/QRnCsCnecthdTn3pc1R+nxqARxG5EcAa6Yq5CHRdHPAmStRDEE1lXAIJD5qTGYvn3YuL2xMb3o2BnZw1LtrMrZZSa37o6DqYcYSwLYdifPy5USGSJxtE2t800lNnXa95hyT01M7MX7UKzrVncZFaY8VpHGpW5XTbBo2lb1gsrLu+oW3TPwKHWnqLy1P9RxJXiS+mqMqFVM2rkh+BR/8gUX3rgohjXZ869B3ieKjv1NtspMCFgqDiucURcIyMxX6V/cXieFKC51RLvbSxU5DIjU8hxn/frWrkf4KOTE2ZaxdXoXYKFpYBXV3AvTohqqd5DY1S9UGNvayuYlYa4XgdXojRy6axu+J/ereLYk4VAzhJORI2ka84358PgxSFm4GOIFkSTpcpUi2PLqho2vZJ4mH2Lv3B93VURoICNmjfTYOCHJdTNgRaBm1L1On3FkJ0w0rD/0Zyyv+Ez9ip6cdRiskwjRsMFsM793R6/5KLDAFCrB2cLFNva2U2pg0oVCoXNozA9e9eJlzTj9RK4HErg1rFpPhSsvbm+lWS3nzgzSVMvP12UnkJNzVX8htNDxXdTqAQv+IgWccOCEg1M0KgfTAYBhXlc0TZHgMeYqQyfIrC0RZlGTAqByPbaFS3S0laCd/pSHU0PDI01BdQJihUPzRO0FXrs6ZPLc1JRdi5O3Osa5VoVY9b+BqCJYaOyyjfnNCUuk404UiMVTWBMMDX5Eawc+N9A29EubNSBnenG09dJLqCg+K2xLDTwSXtiJdWwqsvKsA9ESOc/f3FXyvuB1+z+dsRU3m6N/Ac=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 19/12/26 17:12, Aneesh Kumar K.V wrote:
> Borislav Petkov <bp@alien8.de> writes:
> 
>> On Thu, Dec 17, 2026 at 12:20:20PM +0530, Aneesh Kumar K.V wrote:
>>> By “CoCo firmware stack”, I meant the entity that assists with the
>>> private-to-shared conversion.
>>
>> No entity like that on SEV. Only for some special handling.
>>
>>> The connection to zeroing is that the contents seen through the shared
>>> mapping need not match what the guest wrote through the private mapping.
>>
>> I get the feeling you're making assumptions without looking at everyone else
>> and imposing some of your rules on them. Stop it already.
>>
> 
> It is not clear to me whether you are questioning the description of a
> “firmware entity”, or saying that a zero-filled private page remains
> zero-filled after conversion to shared on SEV.
> 
> If your feedback is about the comment being too abstract, I agree it can
> be more precise. I didn't want to capture all the architecture-specific
> conversion details in that code comment. As Dave suggested, I can
> capture my understanding of those details in the cover letter.
> 
> For SME, IIUC, setting the C-bit selects encrypted access, and clearing
> it selects unencrypted access. Reads through the encrypted mapping
> decrypt the stored data. Reads through the unencrypted mapping bypass
> that decryption.
> 
> set_memory_decrypted() clears the C-bit through
> __set_memory_enc_pgtable():
> 
> cpa.mask_set = enc ? pgprot_encrypted(empty) : pgprot_decrypted(empty);
> cpa.mask_clr = enc ? pgprot_decrypted(empty) : pgprot_encrypted(empty);
> 
> I agree changing that attribute does not itself decrypt the existing
> contents in place. So if we write zeros through the encrypted mapping, I
> don't see how we can expect to read zeros through the unencrypted
> mapping afterwards. A caller requiring zero-filled memory needs to
> initialize the resulting mapping.
> 
> For SEV, my understanding is that the guest C-bit similarly selects
> private or shared access(similarly vTOM also select shared or private).
> set_memory_decrypted() here first calls amd_enc_status_change_prepare().
> That calls snp_set_memory_shared(), which issues the GHCB Page State
> Change request. After that completes, __change_page_attr_set_clr()
> clears the C-bit in the guest mapping.
> 
> I don't see anything in that sequence that guarantees zeros written
> through the private mapping remain zeros through the shared mapping.
> That is the reason for clearing the memory after conversion when the
> allocator is asked to return zero-filled memory.
> 
> I am sure you already know all the above details. Hence it is not clear
> to me how to interpret your feedback. Are you objecting to the wording
> of the comment, or saying that SEV guarantees that zeros written before
> conversion remain zeros afterwards?

Nah, SEV guarantees that the content before and after flipping the Cbit (or switching ASID) will differ (because of a different encryption key or no key at all).

It is as simple as: if there is no GFP_ZERO anywhere in the memory allocation path, then, on AMD, there should be no memset(0).

But your set_memory_decrypted() enforces memset(0) on AMD, always.

I noticed that so far when the guest needs shared memory - it most likely wants it zeroed (hence GFP_ZERO) but not always.

For example, when the guest allocates shared memory for SPDM/TDISP evidence which comes from the host - the guest does not need to zero that shared memory as the guest should be ready for any garbage the (malicious) host puts in there.

Makes sense? Thanks,


> If SEV provides such a guarantee, can you point me to the specification
> or code for it? Is it conditional on a particular mode or conversion
> path? That would help me understand what I am missing and how it differs
> from the sequence above.
> 
> 
> -aneesh

-- 
Alexey


