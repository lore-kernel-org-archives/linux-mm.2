Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFBC6606A6A7
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=T3MrT8JQ
Received: by kanga.kvack.org (Postfix)
	id A6F166B05BE; Thu,  3 Dec 2026 23:18:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A46F76B05BF; Thu,  3 Dec 2026 23:18:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 935426B05C0; Thu,  3 Dec 2026 23:18:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 286CB6B05BE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:18:41 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EDD041A0250
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:35 +0000 (UTC)
X-FDA: 85504994190.19.37EBCE6
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010006.outbound.protection.outlook.com [52.101.46.6])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1AE1880007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:31 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=T3MrT8JQ;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf02.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.6 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796357912;
	b=vSRd92DQmO/u0N6cD3UmZbEiQrWV8r0Nbsuqq28O0n6l6Gm3izxyfzBDXDtVN83bo87Px7
	Y66wA71dA3D7gavbvAkWz/cVqv4yE0JVLFPek1srF6R7x93PPuXJVsycw63TXkIJFcnhZM
	f9KMI2AkObwCG68umqBnJyEr3alc2sM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796357912;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Iq61hm10aOGNXnJbLfRICHMGd6E+CehDzP7K/3gmy8c=;
	b=xla01716SDyaHNouK/5AaxNTf/oxr4vgBXBHulaEaGtphDUimDrRD1OGlvC7VXz/eYcEV+
	v44a8WWjHMR0FAwOkgR5/YIeBm7dKpID+6Kg6E/3nOIYAlyPJ1SCoIq+1WW8j1/M+SQPGb
	gPp3huHoiaQZQ0ZF/LQqzM3C8+PxmT8=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=T3MrT8JQ;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf02.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.6 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y+/R7Xq68rb3RzSqOuFZvXYFWqXTusGzJVpIrmUiefbPRxsr+IqRqTFWjpa7jq8l0dOrQslAVNvJ8ZbSfiCeZS5cK+fbc6fKoa3AGQm3w0HJn7UT2ckCdSPrIW8RMlqukeRzCD3x3PMuLjTZcSRWvu0BF55eLSC74bjcWaGgBTIJjZANpYPIsSiYuqJQB0yHm9nhnjg/2Nq2np/tUqcsxHVy9BecctdzsFPx6LiLDTju5PYYF0+slSvAAFo2ljavv2d69S3ncMHqzoZlN/60l0Trl1uC5aKx22YpJLQg2XJbiKLFXJZSWp6klUdad2vVDN+RxwFhvgug48jUOJPqiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Iq61hm10aOGNXnJbLfRICHMGd6E+CehDzP7K/3gmy8c=;
 b=jMtRHX6ZVevSfCkiNSp6CNsHdKzZtI3yI7RiGo3nksRpgbvD5z/uwsgOpzcPzLsbRLlcEgPhZZJcaCtfLLpN1UEn1eyNev7fYOd/yFn96uO/BZMXT7Eg3qTkzLWbzVH2H3l+Qeag6kgDeNStZx8E3Gsi4HY8mztPxJ+0IOC5njk9QrYhVAQaI5GFfbgJuThqzLcsX9rPlFkwzVgjLlXNtfq6OCLkIyAmMT8imZHE98p5YhOUMe5GXXNef++YI7uhJQuUxrUbJwMk2P2h/JmQEpMoLPNwatXi+JCDHSXHHl7Nod/YJzTQXek7DPfS2/GC5tt3GYcR2tzY9d3bNab3Cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Iq61hm10aOGNXnJbLfRICHMGd6E+CehDzP7K/3gmy8c=;
 b=T3MrT8JQhRv575ADuJK2e3+RakYT1ofSGtX3us3u32Lhhp4RF7DHnSF6en0ZDiA75AmyP+DhFqdBz0iZcKRm/J438g26Ko0PejdPmnhrKKBMGP5Utcp5bYqJ4YnN6fmUN6Qvg/r5DSHxoXGIZ9cxBup1lwIXfMKFVTB4uRTPfN+rkrSHmsJvok54holwqR86cbNvA1TpRtohVvqRLmEa8cLb65TmSgPDHTER+Nu7YbjTII0bZm41mvIrGgKR4yo0l2pgALUTzP/IGBPlWWN+Nc7Xtjpskcf5qWymLN+eNW0ZI9S7ZGlR9/Iv89ctUeemIVYuZGA6XMsUIdYLYIOZag==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:19 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:19 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:52 -0500
Subject: [PATCH v2 4/9] LoongArch: mm: don't let GUP-fast follow
 invalidated THP PMDs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-4-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, Huacai Chen <chenhuacai@kernel.org>, 
 WANG Xuerui <kernel@xen0n.name>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, loongarch@lists.linux.dev, 
 Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQ1P288CA0021.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::27) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: 6de7b8b3-07ee-4fd1-8874-08df51bd9ffd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261102123227099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	we2Y+5L+uJ9pZfwuNHdYVUVnuBaXUzPS53BCxvrCYayifhjo1jYfc4+s2Hhli+JyDLCZYvrvdns6ZWX37izXn6QbI+sESD3T/+zXU+IFPwnURrg5V3kSPUuWtysLWcQvnO/vJaQv7F2Gcy/CIGZXFUYvDqJ6CJmyftaDDcwQd24J/zHsFqleXuCEEjz934N6g8joMJyqUZXUn6anvaVq7Nlv669LBcOt9R22F9/GRljEgX4OEophx4Y8pnDozSNsWkJMqI1Cqs1xvIGLRR5pF0L5s4D55oD5jjhp3dDKz9VL+ETjGiDMtKARlN0PTGKclH/uGg75V7ZccYMCKgkFdfAR8oHLB4ZgMBmwYqR5QMCgt70KPDexAD9xjf7iuk/Cq37vIfRi7L4zGk8u6xQR68EkLu0QJ3GaeIXJpYqehv9gjzW+UmOodWbRjVZ+jNiCUZl0JeekRTuQwRudJNiAmavzbYIrzbYxsc1ay3h1XD4aqISpueNiBRhhr3DLnIV7BRzUYp3+Aw56OBAg0esSyF+T6fZr7ffeTOvflK/RtSLKJks914ZGNWuCl7SEmyQHMKL5TMAcVXH/PUoQAUYB3P0FxnptVHncsLFT7zzmyqLpstCsoZ3pRh6zbq/dQ5X0GTc38N/5kHTe+mVLLW6vDJfHj1Z2QPE53QMvOBZSiddFSrp0rhmiFnGiKwIV5YuMbSUmd2Xvte3giQGVD1Rs6A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261102123227099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RW1UV1NDcFFDVVEveDY4b3JFaGZHNnp0b3BHcFZJTjRSdjZycUhNNDRINS9l?=
 =?utf-8?B?WkgzbFhXK0ZPZkFDNDN2RGk1aGlJYzFIMGcweTVJZmhwZGR2SHQrQURjcmIx?=
 =?utf-8?B?aUVEend3Qk1ZcXlxcm5NRXlKOXlBTVVUTHhIM2QrejZ0cHpmdDY5WEZpeEQz?=
 =?utf-8?B?b0diei8ySlovbThBRENadEt6RThSNXZDUlJrMkxJZXFRZGpzYVJmaFNvdFRZ?=
 =?utf-8?B?cGNzNmJyMWZPOVY2dUluSEZaTU5vT3N1UzdVS0xubzZ2RE9MNEVSQkxHSFVD?=
 =?utf-8?B?UFUzMU9UaTFMdVVSQVlVUDRiMmZtQjk0c1ZZR056VzJYSnVCNkVXaUNSRmQ3?=
 =?utf-8?B?dE9NRkVFTUt4Z3ozdW01MCsxRFN4RUhvdlRET1Z4UEk1Uk9lWGZjSzR0eTg2?=
 =?utf-8?B?VW5Wb3RYek1oSWhRVjcvVlBDS3hKemdQcm9uZ1VQc0lIRW1FbE94Qk1Tc3Iz?=
 =?utf-8?B?VnJueXlBRGtCWlJwVXhwM1NkUjZhZW9KTWF1cjI5R21nVUR6TndoS05BbFZG?=
 =?utf-8?B?akZyVXZja0szV3BaV1pWQmlnOExNdSttLzhYbkVnQThRK01XR2hHZjhwakc4?=
 =?utf-8?B?MnVvd2JPclRLVGJBZm1oMElTQ0xPVXFYV0pUZEIxWEkydUg2eFRIYTFDWGdC?=
 =?utf-8?B?cTVOakgwdnRpTExoLzZQQk1xQ2VsTkhWUzBrSVNGcmlUN1pFaC9CbnRnM3RT?=
 =?utf-8?B?SUlqWEdZMFNleG1rRHJ4K3FPT3JLcjdjNm4wT3pwUWlFdEJvSjVYd3NoN1dX?=
 =?utf-8?B?ZCtOWW9jWno0a2REdlhid1J0b2wraDNlS0pkSlNCS1p5U1hxWHp5RjhVY2cx?=
 =?utf-8?B?L1ZGeUJtSTBISnVVNjJldi9KSElhMGg3aWNrdTUxWmtPaHJTMThQbWsyL3E4?=
 =?utf-8?B?QVNSMGpTdmRnT2ZlbGxUakplbnJwT0FrbGlsdUdBQ1pKeG1TcnlTa004LzZC?=
 =?utf-8?B?c3hYdnZ4dC9uRU81alB4blY1ejhQb3hJemlPZ3FQV1doeGJMK1pHK0FXTUFr?=
 =?utf-8?B?bkRXM21YLzFtczZvYkV4a1NvbkovbmNTQWwwa0xYSDFQSlZzdm5pcnBDVkVI?=
 =?utf-8?B?Mmd1UStQdzNOQS8rb3pybzdlMEhrMlBMVjdIVG1weUdxSkxjY3pKeTNoTzhK?=
 =?utf-8?B?RHNoRHNwUFNwMlhkeUJ3VG1vRG1VSEwzT3BlTC80Wkw3VVFGbWdjR1Z1TWxD?=
 =?utf-8?B?SnNwNmVJR0RUM1VUeWV4WFd3RHNWdmFGaHVvZitaVm82NkVURHBweU91NVhi?=
 =?utf-8?B?UkxLZTJIK0ZPUU9JU0FOejlmUkVpaWl1NXVNSGZYdU5QeWZ2QnU3Nmc5Y2Fy?=
 =?utf-8?B?cEE1Y2k5REI4MXdTYmF2Ni8rYUJCSnlJbWJSU1dUR2hud2hHbnNSS3E5dmJr?=
 =?utf-8?B?R2RsaUZIT25jUDRPdGwxT2FvajNyTXMxaWx4UU9ZNTlvUHR0a0wzYjE5S09k?=
 =?utf-8?B?Y1dwZ3NUOWFnRkdzS3VUdi9BUUlMZ0R4akpLazJQM1RNSlZIZWJCbkx4S2dM?=
 =?utf-8?B?bEhRd2lWQXYrTHpBeWlLcDJtc1piL0lsZkt5OW9pRHpXS3dzd2xmdC8rVUww?=
 =?utf-8?B?UWY3WURRYytOdldXT0g4RUZwS3Y4Q1FDUDd0YmNnYUwvbjhEc2R6YVVBZnFt?=
 =?utf-8?B?WndHZnhSNzFWNXVYWlJkTmVPTHdHVUg4V1U3ZW9GS1dCVXJpN3IrTzZ5bmhN?=
 =?utf-8?B?bWV1MFZzN1k2Y1llS0ZRQnZwOWRzM0hIVmxTZVBNSHV1eUZkSk1vRmtIUFNJ?=
 =?utf-8?B?N0R2aGwwRERScWtIbVFxMERiV2VRbTlrOTJRWDRaZml5U0xqcVlpZVlnSEdq?=
 =?utf-8?B?QnJ6aGZNWHdudkE3ZXdtWDdycVdwazBDby9HcngvQXoxaGN0aWs3dXo2cE5Y?=
 =?utf-8?B?YWtERDFqK0xwTzJEVTFBK1EyMVBxejNwVWlJaWJwcURITVFwa3VJSk1ReVNX?=
 =?utf-8?B?QnZya21DcVlhL252Y01sb25nczRjcTFqRWhzWUxmSVdOWmVzR3J2MHFmMWZ5?=
 =?utf-8?B?ZFk5ZHhCTG5Eak9aaTRXUWttRTBXZk5uMFBud2RIeStiM3V1VWtGOE1pNTli?=
 =?utf-8?B?U0xEeHpsNnBlVVI0TU1yN3dVRWFERHRpMXoxSWR0UHZla0NVUVRmazBJT1pU?=
 =?utf-8?B?bmtQM3BpUEtmRWxMMERMRVRYQUtQeVRFTHlWK0laQVpoeTFNZUQ5Q2tCb2VC?=
 =?utf-8?B?MEJ5YU1hNFQybkpuVGRjOUM2VkJSV3oveXBTM1IzK3JqUm9pYUJXbVl0WVFF?=
 =?utf-8?B?dDIzWk5Bcno3aU4zOHliMEpxY2xLdUoybFdHTlhKY0lYSFczalZBS2dQZllw?=
 =?utf-8?Q?Mx2ZVg96624lfxDuCF?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6de7b8b3-07ee-4fd1-8874-08df51bd9ffd
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:18.8491
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QOJuU1o+b/QbwoPzK8BdvJMIpP+y2qkZEciDBH5YkjvcV9eUaWUCXbL/WSkhhdE6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: a9k61htofb9wz97qfbfrpjxcbg8zp1da
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1AE1880007
X-HE-Tag: 1796357911-263420
X-HE-Meta: U2FsdGVkX19muROxlGKs6fszr5YrfL+6zfKGKWBt7WDwHtSSfhTDjnTq6NmnZydFz6d1AHdzXHjqOPQ04vLrYwf7VjWLGDChDBmEUJbt/m8hOe/KFq5FPsaUjG4mV7J4RXEa20gNPGF7d/Sikmsk11fc0r1izco63MqgYk7/yQ3U2C56pH0tuu+/bpqa7er80xNIdFG7dz74s/EZ/WcUct/TXYA8mojuo+dNJZX+VG34fFh9E4pTSnYeuIqbjGlLcnZotc7qxw7N0Emiy/HI/ZsmdYw/cIZMhSjqboHCaby9hqHwnbRg/XMaj45qwC4NFg/PGfl74Z0c34raypz7zp2UFbVkEemL8sH3Dtm27WvBAFDHjEF3UBNfHRbPjVBqLMO/ltAt1MFq7bataDxJEiz5RBL8NjflDq/b7AIeXLXVeTK7rmXOtDYCZxrjeiEgZc0AnijjCXq6u+OcIXGFNobMU2+3PAq2DClu1BNPh03IQKDhHLemLBF0ci0UV5eEr1R+toxg5xfsb+W6zSYn9eRr+tfmoLKnyUtStejIK/7tI7imTWTbb4iVupbRZoTZLDcSPIcdMINAbAnk13zXvOBHXohdRzI8Un1X5iPlZvczINioCkzo9xOfTUE3Kq4GR7py4QJhSaSHBOs+aJoPfqi+RbIQm3LY/gfCnm6yNUUVIws0ofODI2GRK+XShOkf0Zrno8knjJjGlIpcnvICN1SGS3R6+VIQzCNDsayikMzOaHwZfLaj0l9KBMClugGskHmUXXuhmEkNoC53mMzBygfvPWkzicrDE8mUfP0dTcokOfLhKx00XisnRj0QfAr2TXf48K4DnVKsAip9Uuid9a5QOZ/NuP42vNJqz1pmo1NOUjVH8NSEx+0FbLaD2/vFta9TSOInA2QrqR/X8qhYl3CbhU46R75obC40+Jd//03E8IEUnqPNZQie9TquUVNO3yoXdTTYaY4qZJakOpD
 D/GdL3uQ
 5I1Vo96UeZox80MGD4dsqN8ZKTfCTpUbwParIbUaH7zmHwPbo7T4YaaP/9MtOxgYJRso3AOyl3s8F6IC0n44a6oZnuUT9Ls7QNN9Xwapb0IY+Z9LditJEJUYyern5sBb/o5pHLpNm13gZ7OCok7xqn4VDVywRebnxK4MOWZ4iTm40y5l+wHDJJL0u2HoU4r696HWafDctOlArdgXEeuxfHXbEdrS4l/51vE8YOG/wxHEYzNXqoKSE9Zk4x9KaeSIuL7iut4k3dGSPiiB5ef10m2fkK9HYjZn+XDFjAiBQ/iHenRrvX55WaeExknz9ofsuxxn4NJFbZrD4DdXB4KyaPIQcn+H/qTIwM1Sg/Qdy6WBSf7wjvRgC7F7hBjGA++Y+iYaCf2h56FsaPg6xvE8crUvFrEqXX3v5/i9QdU2ks6sWqMSt7GUfZkdREEWRmfGoa5Yo+Fonq6MuONbvAJLX1e8SgApon1lye4wb2xJNz20FT2Nsb12AyzantwHqnqy+kfXC7SrSb5CEw4V45JgeVD97Fge+R+1HVn70NCp5MGBdA86cexfF5ya6ZCMI41Erw6QzEo6XDfo0x1LoQZCgRamIobmdzrH69CVh3x2IAe5AEvyNHYtXLr8MUPtBfwYSpuiL0QvoBWr5RejEEWK6bwjidL52b3KwxxPbeGzj/7ng1DPyCBcMCGj0Y47gNQ8xkeF63CkP3wG3StVfcu+B9C+Es2heiJFYRkZk82H2ROIQrnAmtnu3uaAadW+RUTq0G0XI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pmdp_invalidate() does not change a PMD to make pmd_present() returns
false. So the generic pmd_access_permitted() returns true for an
invalidated PMD. This allows GUP-fast to grab a reference on the folio.

Code that invalidates a PMD and then decides whether it may drop the
mapping relies on GUP-fast backing off from an invalidated PMD. x86, arm64
and powerpc already reject invalidated PMDs in pmd_access_permitted().

Provide a LoongArch pmd_access_permitted() that requires _PAGE_PRESENT,
so invalidated (and PROT_NONE) PMDs are not followed by GUP-fast.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: loongarch@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
---
 arch/loongarch/include/asm/pgtable.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/loongarch/include/asm/pgtable.h b/arch/loongarch/include/asm/pgtable.h
index 9a62b87c246de..ac2178fad0952 100644
--- a/arch/loongarch/include/asm/pgtable.h
+++ b/arch/loongarch/include/asm/pgtable.h
@@ -522,6 +522,12 @@ static inline int pmd_write(pmd_t pmd)
 	return !!(pmd_val(pmd) & _PAGE_WRITE);
 }
 
+#define pmd_access_permitted pmd_access_permitted
+static inline bool pmd_access_permitted(pmd_t pmd, bool write)
+{
+	return (pmd_val(pmd) & _PAGE_PRESENT) && (!write || pmd_write(pmd));
+}
+
 static inline pmd_t pmd_mkwrite_novma(pmd_t pmd)
 {
 	pmd_val(pmd) |= _PAGE_WRITE;

-- 
2.53.0


