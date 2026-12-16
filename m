Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 920BB606A327
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 12:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Kl+NU4z/
Received: by kanga.kvack.org (Postfix)
	id A4C1F6B00EF; Wed, 16 Dec 2026 07:02:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A23956B05B1; Wed, 16 Dec 2026 07:02:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EA546B05B4; Wed, 16 Dec 2026 07:02:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5B6A26B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:02:34 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DC211A82ED
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:02:33 +0000 (UTC)
X-FDA: 85549708986.05.A6DB451
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012018.outbound.protection.outlook.com [52.101.53.18])
	by imf21.hostedemail.com (Postfix) with ESMTP id D1C361C001B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:02:30 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b="Kl+NU4z/";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf21.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 52.101.53.18 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797422551;
	b=uPdLfIvoF4UA5lfHw6vgrCmrozAsjO5ZpZ6Fc4wFvA8T3f6T8+qWpqcdhb9VlICm4qRJvb
	beB8Tbi+q1F50uGZ5ZYKgUTBGdurVSOCQfRqn0JLquyPDxVaun7D3z5GovyE+o1UvmwbKt
	ltDcc09KgwM6AETF4YT1kP7gZY/oEnE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797422551;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nF3wy6JcRjdAJLBRuumfjt56vHgRdkEoHWUrdK4o1Zo=;
	b=nltskEVtZ7q0QlWNBSjV5z6n2Obww4Kp3hCLknVSGxc+ioDncd5KDhkr57F0qgpGesdsLM
	9CukYCeIEHGY9A9OIpyR8MXmHNFeJCNy+Q4HKoXZtIJvbALrjVKcHCDoWgWUnlnK2Ecmz3
	TkQZ+qmqMmcwxa6uDYvYtZlYIK443VU=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b="Kl+NU4z/";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf21.hostedemail.com: domain of Alexey.Kardashevskiy@amd.com designates 52.101.53.18 as permitted sender) smtp.mailfrom=Alexey.Kardashevskiy@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xlqw+MQ0g03DnwuU1PuvzrZNKuBN/IvVgkQvuLiY+mpyuLOrYvq4yLPpg0Qt0Cj9kJbCsOTa7RdT+z6YHCU8ImHZKot7NRxGBzzO0RRmWhtVwTgYywav2Kq0djVdb2XoGY7NtaiXYl3jg+dJgGVu47hzTmQ04a1vNK4r1RWVlr0Bc4/Mi5EV6/dLA2pWVNBisvdGPIpeUsS5XP699Ebeqp3Zl8nEDy2ImiAz7qeNrQE5n43H7HGrzUBS0YuzvKYVik2/OZdggZPBlKqXSLQM4nRfe1GbDMGMmnRV5uzgguGDWVKlco+tq+zwtRM0yIxsze1Qo+jUSliq2gwjMWECng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nF3wy6JcRjdAJLBRuumfjt56vHgRdkEoHWUrdK4o1Zo=;
 b=CJZCcYb3fdixV6d3VV17s4sycFgErr2X0Rcj6Cz185lfKRfEyI8dLELC3PvWE/6YnDoK1/9r+U1rQZ848kdzUlgSPxIg+nPUZH89AcoEVoOv8mXqFrFjK1lw7qR4FJaOUvHeM7CHUTAHZ8eVJUdjMrFuNzrWUUv8nghXVVOtL43ZWAhn38MxAQLhxhVzG2yI/3046ZP1/1LTgXIPE10AO2Ks6alHqgwmkEtiH77OGzVZicsYe8GwcEYH/aTjk0gKqCZPVf9Yed5X369mbj1FmPXNzpRVCYSaj6YswqG+ZlX6fmV+SInu9RfxopDW9hV8XXK7HZNm5CCXZ+C+kAD0MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nF3wy6JcRjdAJLBRuumfjt56vHgRdkEoHWUrdK4o1Zo=;
 b=Kl+NU4z/XUKiG+svwG29HdzAHmJzK/iCvo7uL72OC5IUVjH5oSG5uRBkmZ9aTT0v19J42GYsbT6PFE4mSLSHjG9C9LQczaLTAZSxybNR0z9z91kst3xG/40AakCSTm55eLshoNBC+TWyGFxo80HnQWOZ24gMd7/vzLyygz62XkQ=
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by MN6PR12MB8513.namprd12.prod.outlook.com
 (2603:10b6:208:472::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 12:02:18 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 12:02:18 +0000
Message-ID: <78891a0b-3738-44b5-b0e5-56c101bf5319@amd.com>
Date: Wed, 16 Dec 2026 23:02:01 +1100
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
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5ao6alkazv.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0003.ausprd01.prod.outlook.com
 (2603:10c6:10:e8::8) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|MN6PR12MB8513:EE_
X-MS-Office365-Filtering-Correlation-Id: d8841b6f-283d-42c2-cfdb-08df5b6c6ea4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|56012099006|4143699003|11063799006|5023799004|22082099003|18002099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Cf+ZusV/ClwXmmbPVJAY7hx6dlNjAoQ8lh+XbhnQb03hYbgJKlRzGFhElgu/TuEHI8Fmauf4zcZclpWLuPeV2GPJNn9+oVXrfZQ+Q5N5+DhOXb6hAftpqW0V6AXtl4X3QbUYqKwwkaCRBEEDzp6L5Xvj5WITVmE0h9HEuciDQr/KzlgxZiHRsvzyB3mfvVaEXf/T1DEkTy45BVmxiLxWzflHO/0SZxC9VyQVrLlsLVeDgAppZUB4TP9zWD5yaq2+bZl9R99iR3DzvlMwPiVVeff8kLG49sK57dVBmUGo6sVyTNN1qy/9JypvKfCJzhwLYvG/N4C+X6LGdWIt2KAvwktzBO8WGlLJ6atJQkN23VmL72qPhIagBMBBjmYCiu3aK3KuAwlfz+g3I0ZFR7pVunJRAI43/VaXybWK2VM/PGSYqUonKOcrA/gvw5gkpNA6fFRMF1YNLXZtJxvyFjZZEdAIhZ3X3UX+S3N5aNbdn5Nxcw5lCoQnFu/hRSo43tIrrH7iZpBwu0V3zV/QzLrQ3yahARC90wrCHOD7SvZFbG30XVoAU4V689YDIniPqstQ6x3/TxlbL7ByGQ9Sd16zkytIg9W/1r8emVxBJ0IZFCZE4OCnrA8d6xgCvM7tUddj
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(56012099006)(4143699003)(11063799006)(5023799004)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WjVqL1F1cXp6YlI0dFg2SEdvWGpIUEx0VTdmMTVmUy9ubnVuWXo1MkFwVi96?=
 =?utf-8?B?SVF6ei9jdEsxQ2ZHZTV1K0NsOEd4eEQveFNMU2E1R3RSbVhkT1VIUmo4dzZ0?=
 =?utf-8?B?ZjJnd25QcDFZUDM2TXVhVGg5ajA5d09zcGhwcVcxN2YyQlFQNVpZcCtVUWND?=
 =?utf-8?B?WUNOZm5ta3BkQjBSUW1lcFY4bFcrYXk1TUJkd1FCRURhNThmcGdaa2FBVHY2?=
 =?utf-8?B?Q3U3VU5xd2F5SDAvNmFKK0pIWmd5VE5NTmNxaTFDZGc4Yks2UU9KQjNyQ2hw?=
 =?utf-8?B?eW9uUHROd2kzMTZzaWIrYzZDY2xNMHRBQmZJbHJoSGw5b241SE5CcDB3TmZx?=
 =?utf-8?B?dWw3TjU3QnhIR3VVaXFONE9jeWxiUzBFV2VVeUx4anlhdnhZdy9tamZ6SnNo?=
 =?utf-8?B?UlZhNFdGRE1WbTVYbW0xV0pBaEp0RXU3Wjl1cGg5NVA3dXpQUFVpaFJEbU82?=
 =?utf-8?B?VXlPOEZUL1c1WEZhT01KK3RFWkpUUDg5SWFoS3BQYUZvNlRZNVd4QzZoNGFi?=
 =?utf-8?B?TGMxVmM1ZEpFSmdaU1U0ODFnbDdBdGpMN2lDWkU1QVE0MHF4b3lLakJDcGhH?=
 =?utf-8?B?cmJZSjBnQXErZlBBdGx2ZDE4cG9nclloRzE3QkdGMDVMUEoyTlhaSytrTDRN?=
 =?utf-8?B?UGtFQnBhcjBJS2pZUkhrcXBDSHJQQjEyd3doa0VlUWowdEo3eFIybmUwTnJw?=
 =?utf-8?B?eldnZzI1V2lBdDFDd1F4cjY3SDVsdGpFNS9wdmxPdTl0QlRzOG92UkNnblVy?=
 =?utf-8?B?TTlJbXpOSStlNW1DQ2RNOEpsbTdYMGxlV29NQldvSXlmTFU1S0Jya0xndElK?=
 =?utf-8?B?emZRbUlkYlp1LzVCbmpEZGdsYlBNeENYTHBtUWNsc3NFRk9wNktsVFp1dmx2?=
 =?utf-8?B?ejBmYzRZNlFZOUtkK1R0Tk0wY0xtT2doVCtDclNMenpFYVNwMzN5dmt6MHl4?=
 =?utf-8?B?Y1pBK2JUR3RYS2xJa0NnTFdhL0FybzZTaWxTeUtmYnJ5VG9ocmQzUEFhTmYw?=
 =?utf-8?B?dDZHSmpPZXR0cUV3ZDZTVml3SUljdmtsdExFbDJtc2ttcmZWdTlicjZwQVVP?=
 =?utf-8?B?d2Y0b1psYlEvYlE3ZTlpVXRYazlrTU9rTFNhWWVTTGZaTFpxbk9XdFVLQm9G?=
 =?utf-8?B?SzFYT05ITDFaZVBXYTBjZ2NQbXAwTkhWUC9SV0VBdnNNdWNwTkNEUDg3MHlQ?=
 =?utf-8?B?ZzNJUjVTTzBoV2dxdXd2ZStYNjRnakt1NmxEZytKOXZacTV3VStSMkdxOUFS?=
 =?utf-8?B?TlcxVS9PdzlwWmo4SGVlQTJOS1E3RjJwWm8zdkVQYWZ6NWhCT0FSdGhrem9q?=
 =?utf-8?B?dUdUTVBXTVZGVzdEcHloSzNKdzlWQ21qdENFaHJNdlB6UCtPSkJlbG8wWTRO?=
 =?utf-8?B?ODZxS1NKMSs2N1pFSHJzS3JYYmM1T2xNMExRUGoxUXJnV00yVSttNGJTTFJM?=
 =?utf-8?B?SzVPZEQ3bGZ3RlhZUnpmNTIzTjBHbXBzYVhQNXFxYUtBeHhtRGtWQzVNRkZ2?=
 =?utf-8?B?Zzhra0RNckV6am5haHR6dy8xaytNaDlyYTNSSGNwSW82SjBITC9NejJVREk0?=
 =?utf-8?B?UDJycWVmNWFaUnRlamNQTzA2bWdyb09DdjBkQW9FMVRPaFI2VnYrMTFXTkNn?=
 =?utf-8?B?a0xhTFIwYkRoYVZ4Rjk1Qlo2V285blBxUVlmbjVIMzhKN3VnYlJZQUowdmN6?=
 =?utf-8?B?blR4MmJId1FNUllmK0hqVXlwbU1GZENDcWJXRjIzN3Jka0cxSVZoUlZVNEJn?=
 =?utf-8?B?ZUpvaDZVUnBYV2YxTGZQR0g0WFpudDFrb2wwZlI3NU1RNXlsZWUwVUU4c3Jx?=
 =?utf-8?B?RUJQdys1dFVJQ1NQZzZFZ2YyRUlSaVlwbHBMT1d5eGFhdWZqU25NcWZ2N1h0?=
 =?utf-8?B?R2VEYThQdDNVZC9VeWRsR2ZXMXI0THYwRGVIUDBFYlpyNGpRazBFYk5SUzJJ?=
 =?utf-8?B?elpuNW5URVNvbWtwWlpvRjdidSs0TlNJQ3FsR1NDTThCQjloRzlaYTNGUXg2?=
 =?utf-8?B?aWNDMnh0dzg0LzNUZFZ5TnZpeE1Vd1c2aTlOV1RHWjZZeWR6dVNCUmVoZmxK?=
 =?utf-8?B?aVp3SnUyUUxTNEZzU0dpcUdCU01VdytXSk5lOXpYb0pjcXhEVkhMY2NRL2NW?=
 =?utf-8?B?Qkp2REJIRWZERGVjNmVyOEFKVVlGT3gwcWZBQ1cwSk52RlljNytCdzRDN3p3?=
 =?utf-8?B?aWdyS05yTG9MdjNDRE1TT0V5Q25wTGJKczRjUlk0UXBqWk9yTHh0OHE4eDZo?=
 =?utf-8?B?enFSSGpOaEx1c21PY2gyYzlWekUwMFJ2dHErYld2eDMyNGtVUXlBdVlMQ013?=
 =?utf-8?B?Um15QmFJWDVLOWtDMGpucHlQUXVRZTRnN0Y0aVMyR1FHYzVVaFZ0Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8841b6f-283d-42c2-cfdb-08df5b6c6ea4
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:18.1900
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jLK6BCYuCTvirpfcQ2uO6yly3badGqwePwnKJYhS2MNy6qt2Ajs7HC9nWrFjKbS/un0QcN4ge8DLxzk/jQepPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8513
X-Stat-Signature: 8i8fwxcg3razndaztqjc6ctqos9xkopk
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D1C361C001B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797422550-596488
X-HE-Meta: U2FsdGVkX18qZTWQGWCqVki0iCj4QTVRRD2nI9Qq+hOl6097xcT3Ydz/vk3IJqifFQz/mwMCIFFJXoh0Nl3kXetFH0DLUxkIJXciE6tLYAKjMrx94RUx36xzEBmOSqFN2SySTd6pT5Z72eLH/6GTNJDgdHTUyajObWauonwghXZ7hTaEDi1/dVWDF2MhkSO+4lSSTlnED7y8fkHcAaS8aD7VAIIYEKWhAfa8CLGcSQr8SW4J80dWOLnIz+QkRpt6dFUIiYP4Hq2v4UXdE6DXGgTr6fQGgNGRIFwi6UjH2SaGNXKmSuI88FeOmxZPA5/FmCOMMFBKHZSKHB7KTiMihi06vGlc/jaJr13IDx01qj3eYqcyOTghPUnGKHKYnOT4olj5gK2AWCRoUCeHwL3qTcP6qUs7VUgivRht+xLaLbLUr/I2cbPB6xYonp80CSV8XTXs6n9UpuAPwWXAgE/Ui5DNgglGpYEtR0SKCuXFlB8YkypJj3YYJRefyOiZAyQ/4gPUEV69aKjvhrNuRJ7dOFVv6xW5QtzkFebldnCgicBu9SNfNafKleGtT66gaUg3oa+H1f5XkXVltImbSwVaqmptzdvXhbkkPNaa+4ZwDzATUMcaKjFIFzWC9h1N96UmRIkwMD9f9cmUoHDkIZA0aXdalH/HvGy1pWbolAysY0XkgApwoTml+/VF7w0Y3eP/nM4T+3rIJ2BR+GNBGyWk+pXlWmC5Qokt7CP14+1E99uTgwgJXiuSJu9fuf4dMCM/m0g19VyGTRA/4CX6SE2AKQrNzYTcxPtma215WYooYBatbYSdf5jGfsvL017xIqiNOnjv23uAlBh5Gzc0TjDjY7oLy2Y9F9WwFXOtGtKSx1EV0qHJn52KOArJesj30LZ20nbBO9/3Bd1m+6bKzLHbgNqDOkj7ZrGoNzD5nd50b8IuLtOY7QkL0P1GslkG0FuqITcY14GSU2oAgdczBKT
 zm0BcQJc
 p8VcSOXGrgNp9aYFfq/ErviJgQOTGndgV+4IRWti+yNeKiXMai53Z5VW4sOwjNlT6WKsrRjG6PhioX/CIde4T+weJD6FfowxFWNl38aMS9/6XS1y/THfFA8Bz0n6RQYfV6W0lXYjRwOm3eu8xRrxcG/Xftn0wkNLNS+iH7r+s13ZXDARhD4en1Zqst92nQPmLc/iJcKXOhR2LvneBhBhXYg5f4AN8ukyWT5zfkDyuy+KfvAL7MaeouweZ4ZmvkP5tugkYURWU21KrMQQznL3Ki8TW0Sm/PscJjjpM4thw5VojqbSEeRX3ldYDQc5NAGDohHVU3Z1EHjSZg29GjglxIHIOIUrHXuNwLn2MWcpKmooaUP4GAD2Xj4mrT1yofBtDKqcsm7mI5w/7QeP3DoIEr7l0Pka2nau+Usbcai5sa9Em0mz3adH51cy9mo92F0ga1A4UzFkc6Sla4vCtL0PzohFBrrjGFhSZ+3cafNQxh2B/uPukroVw5xbRoAeCaEpk5Die4ImqGW95ItOFjkkR69jmdH/V5lyWiC8HedvX6FizMJiRl7QQ07vr9NIEc0fV+nFVjY8cAg8K18Cmev8KAJ8RGtgVqtAzzaBAa0YEehiHNxablMuBhp2HGQhYYCafdqjUbfYp85ZR65hrVqSguNWI94l84yrZuEYO8ztSm4LW8c3qH6pR6/CtJmXnSXPOwMGZNyptP6t5ipXdxAelPgWn6sknvOXkG/DI9t7ItS7vujNfVftnLlNu2VXE1+/nB03g/4dsbVnC4eKwcvhXE8Hpedf7z2NXw0yYsaFLg/TqN8s05lWI7ScegTd0xtijwFzP/gAm4Rn3uqYric4BHJNpkiUniJP63XA2sf+pBWiut3cHYyu7ilPt99ZC14gOVUMXmB0rM0DvJR0k2OvowRhNTvh1VaQZSgn9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/12/26 17:14, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
> 
>   [ ... 59 lines skipped ... ]
> 
>>> @@ -92,6 +95,21 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>>    	int ret = -ENOMEM;
>>>    	pgprot_t prot __maybe_unused;
>>>    
>>> +	if (dma_pool->cc_shared) {
>>> +		int err;
>>> +
>>> +		err = cc_shared_round_size(pool_size, &shared_size);
>>> +		if (err)
>>> +			return err;
>>> +
>>> +		pool_size = shared_size;
>>> +		min_order = get_order(cc_shared_granule_size());
>>> +		if (min_order > MAX_PAGE_ORDER)
>>> +			return -E2BIG;
>>> +
>>> +		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
>>
>>
>> am I correct to assume I can ditch https://lore.kernel.org/r/20260916115159.1938195-10-aik@amd.com now?
>>
> 
> 
> It is not clear to me why that change was needed before. We should
> already be marking things correctly. This patch passes attrs to
> dma_alloc_from_contiguous().

afaict first we decide we want shared, add CC_SHARED to the attrs and because of that we go to swiotlb.

But in my test/debug tree, I force swiotlb for everything (in order to test my vTOM feature where T=1 trafic with offset DMA can go to/from shared memory) so when it gets to swiotlb - nothing bothered to set CC_SHARED (as it is CVM and accepted TDI) so DMA handles did not have the shared_offset added.

I do realize such use of swiotlb is not really production thing though. I'll try retesting.

>>
>>> +	}
>>> +
>>>    	/* Cannot allocate larger than MAX_PAGE_ORDER */
>>>    	order = min(get_order(pool_size), MAX_PAGE_ORDER);
>>>    
>>> @@ -99,10 +117,10 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>>    		pool_size = 1 << (PAGE_SHIFT + order);
>>>    		if (cma_in_zone(gfp))
>>>    			page = dma_alloc_from_contiguous(NULL, 1 << order,
>>> -							 order, 0, false);
>>> +							 order, attrs, false);
>>>    		if (!page)
>>>    			page = alloc_pages(gfp | __GFP_NOWARN, order);
>>> -	} while (!page && order-- > 0);
>>> +	} while (!page && order-- > min_order);
>>>    	if (!page)
>>>    		goto out;
>>>    
>>> @@ -111,8 +129,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>>    	 * shrink so no re-encryption occurs in dma_direct_free().
>>>    	 */
>>>    	if (dma_pool->cc_shared) {
>>> -		ret = set_memory_decrypted((unsigned long)page_to_virt(page),
>>> -					   1 << order);
>>> +		ret = cc_make_shared(page_to_virt(page), pool_size);
>>
>>
>> cc_make_shared() is "if (!cc_validate_transition()
>> set_memory_decrypted()" and all the checks in cc_validate_transition()
>> seem useless as just above cc_shared_round_size/cc_shared_granule_size
>> were called, and then memory allocated (so page is valid) and so on...
>>
> 
> The sequence here is
> __dma_alloc_shared_contiguous()
> 	cc_shared_round_size(size, &size)
> 	page = __dma_alloc_contiguous(dev, size, gfp, attrs);
> 	cc_make_shared(addr, size)
> 
> 
> I wanted to avoid using set_memory_decrypted() directly here and keep
> the calls within the cc_shared namespace. If the additional validation
> is a concern, I can add __cc_make_shared() that skips it. I guess the
> overhead is small enough to continue using cc_make_shared() for consistency
> and simplicity?

Such __cc_make_shared() is set_memory_decrypted() which is not going away anyway (or is it?) so no point in even more names.

But initially I noticed it as it belongs more to [PATCH v11 19/23] than here.

Which now seems even less useful as I suspect not every callsite needs all the cc_validate_transition() checks. Distinct use of cc_make_private (instead of set_memory_encrypted) would tell that the check is allowed to fail potentially.

Now the reviewer must suspect that unaligned size or incorrect address could survive the entire, say, alloc_dma_pages() and then have cc_validate_transition() failed anyway? (Un)likely? Thanks,

> 
> -aneesh

-- 
Alexey


