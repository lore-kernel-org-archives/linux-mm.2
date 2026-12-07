Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B85FB60A2619
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oBw/8NSS
Received: by kanga.kvack.org (Postfix)
	id B525C6B05B2; Mon,  7 Dec 2026 16:38:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B298A6B05B3; Mon,  7 Dec 2026 16:38:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A18556B05B4; Mon,  7 Dec 2026 16:38:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4497F6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:38:48 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7D2D71C42BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:48 +0000 (UTC)
X-FDA: 85518501936.20.9A05BEC
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011038.outbound.protection.outlook.com [52.101.57.38])
	by imf20.hostedemail.com (Postfix) with ESMTP id A76F91C0007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:45 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="oBw/8NSS";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.38 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796679525;
	b=B40TjWjawUHc8EWmoJALWb/6af9oXKJjdDMflEAiHJlLC0Y2aeAkN/05TvFTb3acYvtQX2
	Ddw8MVlL9dhPVViLrgXBRCG+pzozBgXHkhKCQumvh8OhF2LkKAACNlLhuRrEAp/EPM9K1s
	egjiMbXQFhK9l8BQp8JJ0d+J/D86beI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679525;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LBPZq87ruEAY0SX4QU2XQns6G3hNU6o+JfNCL2AzzIg=;
	b=bWTqI7qUYqBMYJk2rK4lFDIPWnhdVLXfbUAf53jeCnq+zbxVrLont43HuIk5pX0FNczBDN
	w7bpbnc/CD2Q1NfPeC1bIVfSbP71KZMQd6fv9RUXv+FHDVXN90UChxSI4GjycxjRYD6XNg
	pkSe4763Dj1FIGaf7vCDnbBdsTLKCBQ=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="oBw/8NSS";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.38 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cJr8XKT/XNfq5dOylmqePCHX8uXHei7xTsAJoyz+71t0zrs64HnCi0hdmE6rScVqDBCyAv+c2/ULKxM14rE7vGvREVzR3BysTdPYvuyM/dItAUFW37AGosZg5ptkH9JTTOT3UYzdv56Zg1axGMZzxjgK/KjQG4SPjUpVn8N8ccTsBApAd7cJSKiH81yYwj0pClt2XWVeIXxSveMo6RJkS6btUTmeBU12Xe8JnA3BiYKBuGnoj7r81FA1j+5qFh8XWGtETwN9gJf6297mFzSXxGWOY4nMUbIsKQvAB9oNaE/i+97+Dk9W+/dqVSsHoVljm3SW4Nv/Dey0zDDlNzUQcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LBPZq87ruEAY0SX4QU2XQns6G3hNU6o+JfNCL2AzzIg=;
 b=HLpfZlSzQ5q1WmxS5mAnrbXdxosfvRtvzCzBqvwkyn1RSEYAnhZeE/E3DxH+wmD4Gbr7bSxGpL3MKrCmS7yAERS422saW8c+h+kkN6MCEfI52745lR1qNYhsXZ5bxFQSJCG013Hkpjjqaxz1nURHjG6DVVX4fKUh/Rk4XfCN8HXEVx5FCHqC6HAeqsTalOSCIuK+eBrciUOQKaElXFRgbwwLxIsJQRyMWSoQQWgCwhPJfovvJeWyLggGbW683wlMoxe3iYwiiawFo19Dvsq5MpS/u90PkGqcV3US+nM/Z0wSPu2N8haA5jmVCMSb6D8DESGJAOYxtp5KJDOHMvDU6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LBPZq87ruEAY0SX4QU2XQns6G3hNU6o+JfNCL2AzzIg=;
 b=oBw/8NSS81cuIKkeNwZjxhQr7bDxdcEK9rSxZ0dOxonVXT4FPDaD9wqkgG8rpNt+x8t5UZlA9FC/z8WS2POMmx5GJ/QYF20Re21h0+TMBUtANEZ0hDsUgChxwBywTfv8YCOaEwGr3gbEwVN99j8gyLnyUr0DvMxaCkyrVIAxNys5pF7NgycUTn2huA41/C8QnEKlMgmxCLCQXfhOwfSmy8nIfQu+IP8jjSYVkcjYuav4dTASOnsII0EHyvFX20bd31j8fJH2L+xhtSV6mPDemxt36qkCsu4Yo9Et7kM4Wi9ZhdVgrzhDXkviyW9hRtSqEm8mXGgOscY9fLILKl936g==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:35 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:35 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Mon, 07 Dec 2026 16:38:04 -0500
Subject: [PATCH v3 03/10] riscv: mm: don't let GUP-fast follow entries
 without _PAGE_READ
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-anon_vma_uaf_fix-v3-3-1f2bc85c5583@nvidia.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, Jisheng Zhang <jszhang@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Zong Li <zong.li@sifive.com>, Deepak Gupta <debug@rivosinc.com>, 
 Palmer Dabbelt <palmer@rivosinc.com>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-riscv@lists.infradead.org, 
 Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN0PR03CA0022.namprd03.prod.outlook.com
 (2603:10b6:208:52f::21) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: bea4c733-6601-4f00-c587-08df54aa6fba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|6133799003|261009223027099003|921020|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rWQBYG5m/llCfLsBAKpl8WRl52QdHtSigDnmU/iCAQtYvQTKv8pPB8hEgH65jcaLmuRBZk5/PqV5uBF/sRs0Grk5CYBg8COkxi54OVlp6uqtcptT8mooqwU415bZCBQ4wrcjU+yUtpYz1tgH8nuwskdnrCAElNEA1DfE+Di4HllD9uk0CmMSvmoAJgpDJLRRpB5xBHWpDNVBIsZX/Gts7r2g71AAEQXEGwvUgs2L4zMSyDcaBxPA3J3aGtE7L2KnLm8peQbsKiRsdNrKsxF4yRAjqhWpQjJvFTuuaBjZx6zjjOkbFQR7tT5IUFid5HIVnmkmwnWXrbDMEcMTlPDUnAluPZ7X8XiiuZ3EXpuX6HkcGORh8PF4QGp7dHE4Vzp/4W6QVU6WllGBobC91obtHcEWqZS0Su7UjlpNr2Zo+8Yn2Y+TrtSxH+J/pkDY+9pR3DClfYBK1tWnPreMXeIVVM7wdTv98TULX348ngJaOx55+zIjbqw3XUapurRmMiRyUBMkgg3yjk0EGly1F+NfdxWvFnIFbM4O2hMUXI7BQQVEHpSTxj5dQ6RE3/ecpgUqhzYsxzGVJBqoAr8vNnpDerFSInt36DDzEdJdvnd5Y+sTi4kzYQXFozjHm8R13bxzGWM1RkYH3OgzAUT7CrYDbxXhptp9wZ1cH6A1MJ7woyFSimJOfLxuMTZs+tmhKTv0
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(6133799003)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aXdwTkNxdjlGY1c1elZ4WWJZcEl0d1NpNzdjeUJEbjdxQ2hucldrcWVhdlNs?=
 =?utf-8?B?QUUwV3NOT1FSZlgrV2o0Y2dNRzJ1bjRrR2svd1V6THdrd0NEdGJmYWZrZTJ6?=
 =?utf-8?B?cXRUZFFTdGxPa1hYNllkei8rMDhxQXNZblRCTGZBeUxhNkVTUUdIWUUyS0hV?=
 =?utf-8?B?cUZqNjZ0R29PZmx2UUNFQnZrWVZYbFhaWFJ5VDhkakNOQ1Q5RW54U3QzemNk?=
 =?utf-8?B?WFBnZWFhRGhwdFMxQmhWUW1mU2QyWFkrbWd1NFhUUllqU21mbjRmVDQ0VU1y?=
 =?utf-8?B?R0FPTDR4ZWoyMDJZTllMMGFuTWp1Q2NnL2FnSmF6YkF1Z21HZWNacGJROGNK?=
 =?utf-8?B?UmJNVmY1L0hpTWs2TWdCMFZnck1UeUNzQ1gzMS81dHEyZG95SW1oZWhZd0Zi?=
 =?utf-8?B?VDRlZVcyRVJiQU9CWDZ2bFZadW9UUDlNeEJKbnN2V1B4QlRYUGVUVGhnV0po?=
 =?utf-8?B?THRkeWxhVEt1TjRsNS9HZ1RLR0V6ZmluSWRYa3VUTWlnYUdBRFNQODhkWWt3?=
 =?utf-8?B?SlYzMGNxaTZ6TEhjZDlMWlkycnoxRHVuYUxhV0VHUldRL09qNmM5eDY0NUdn?=
 =?utf-8?B?Q1ZYL0krZWg0T1VIV0R3Rkg4QXpYRFhjUW5UeE9oYlJmNER0R3JYMXlNTzFN?=
 =?utf-8?B?TS9jRWZwdjZua0Z1SFFXT2xHWDVKeVZ3d2Vwd1YxWG0yTXNYb2VkbHAxQWla?=
 =?utf-8?B?UUdmZE5jTmtIT1hwSExsc091bDFpQk1nUml2RXNPRWIzQWlmT0lQRVNWWHlK?=
 =?utf-8?B?ZUtnU0Y5RWRXQmhHNDkrTFlhRHcxM2hWM1htcUROWTRPUHczRUpQZjdYeXVL?=
 =?utf-8?B?WTBtdEVkRWdpazVVbWg4MnlZUXVxQmpmazVpZG5EMURVSmdZZThac2lUMWUr?=
 =?utf-8?B?UjdVYzFRYVd3QnZXblRPMmFBdDlNNUtQL241R3dpMVB2dUNWaVd6QmFRbmRB?=
 =?utf-8?B?N25CVGRsNmIxQ1g1TkhaaDZLU01XcWV0YlFYb1BzQ3hlS20zeUEvUTl0OW1S?=
 =?utf-8?B?QS82VXZsSFA4MDR1SnZCU2k2K2R0OE90REZpWXZqNG84NVlVUkNqRXc4YlM2?=
 =?utf-8?B?Q2llYW9aOHJOL0U3QVpmcERnNGg0OHZFSGkrWkxaY0ZzcnFTRlpyTWV3eFZ4?=
 =?utf-8?B?NDNvbi92NXFtcHNMbjJvREZqczhOVEZaSUJGc0FsYjJSa0VQdFJmaVhhQ2tH?=
 =?utf-8?B?aFdwa2haSW40bzdtVUlLT2UwdzJITXVBNFdwUWtJOTN0NkN1QXd0ZnJhcDBw?=
 =?utf-8?B?dVZwbGpVTzBhQm9nSEV3aDFTaTF5UHZxQ3IyT3J5Uk11Y2lGb29tbndQWWc0?=
 =?utf-8?B?TDZOejk4V0pqRlhYeVAwRXM2eVAvSU1rMUZ5dzl4Tmx4K0VTemFvc1E5dmdG?=
 =?utf-8?B?Y3lyVTc2T3J1S2UxZ2xmS3dQbTdGb2lURmtSZ3MwcGV5b1krQ3UycG9EQzRa?=
 =?utf-8?B?WW1VOFN4SHhaOFFLc0ZLSTVnclA2MFdXb1pFUGVac2xqN2RiTlQzRTh3MXE3?=
 =?utf-8?B?a2FRVjZGVFZSaC93dHY1OWdTcGpYRXlqbWxZUXdlZHZmNW0vRDZlWFZaajBC?=
 =?utf-8?B?azQ5UzcwY1Zzc1ZNblMyYXM4QnMzbnIzU1IxUzlYZWRBcTFOU1lNcjNLeWpD?=
 =?utf-8?B?YUM0Q2lhTzFxTnhjcnBFSjNVVUFHZzBvdGxXS2cweUMyeHA3cWxseE1kYy9n?=
 =?utf-8?B?UW5CMThHWExwczA3bTliaG5hRXp2TCtjc1NKYXRhS3RBeGt2T011WkhDVzRI?=
 =?utf-8?B?TjY3TTdrdjE2RFdqOFYrc0Z0TlZnSFRSdGNFb3hsLzdCa09tczgrRlZabWMz?=
 =?utf-8?B?VTh1VjlSSFBqM3lVOEZqK1BTNklJcGVuS2NjNmY3VW5XZHNxWk1UZ1hGclNw?=
 =?utf-8?B?dSt1bWJlZTdEak93S1YrT2Nzd01XYUlnS1FEUmtPT3VWdDZkZmpSY2tHQ0dX?=
 =?utf-8?B?aDgvZWZVcTJlSmNRWFIwVmZJNmRlRGFmTWd0dkRNOCtYSTJianAvN1l3Mzdw?=
 =?utf-8?B?NFphS3lBRGpzNUZxZHB3OHNiSEJHRXh4Y0piSzVHNzVjUC90TWZoV0xzZm5a?=
 =?utf-8?B?SC9KVEhIWURMWDA5bjJ5QUo4bHovbUpXNW1qWUM2SXlsb2FRWFpSUTVFaHhM?=
 =?utf-8?B?TFFnR2RVYlBMVXpuRll5ZjhKU2RXR1NJaWZGMjBVYS8wODNiK1JHS09ST2V6?=
 =?utf-8?B?YVMzMG5uRnZveHZYR2JzRlNmSTlFdGdlKzc5UzBwMkxraFE3aFlRWi9NU2ph?=
 =?utf-8?B?eDQ1cm1FTEtvWnRkQnpCTDg1U05MVTBiS3FPSjR2aEpaZWNDR2Vjb1ZtbVRT?=
 =?utf-8?Q?IaQwPOJPspfhwGLFAC?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bea4c733-6601-4f00-c587-08df54aa6fba
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:30.6697
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /p+CU7Ahklz4quqthZ0zFj81pM7Enjxl+4t0zbZ9ZDerWE8FAEzim7dRZZeBSXYq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844
X-Stat-Signature: t5mhgx5cf8fu66w8o5umrub8xu5jtm8u
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A76F91C0007
X-HE-Tag: 1796679525-502278
X-HE-Meta: U2FsdGVkX1/7lV7AguxlvAwbeR+uRqMQ+ClcNC753poeMG5D1DkvqAysQsnd2VaQN4wlQzCmdMtOwko3r5eu809JfKP35PNeyd1femBhcktPWq+QFIw1RfOYlVUzSXpOyjk41sAxgjwVCW8V9hQ6qd+nXIFz6KU8ZZ8/5RfQohxcwAVOC5BarCQfGkF8aEjbpbBIIVSTqOAVXKWStVjRYsautk/W/YaxOD9J/EW/J0M5yAp0LR25eYYOWH9CqzyGVFvhk49iBS+bQ4qc+4VHXfcfoqDRIlevuBCFoFVauu8J0Ri1CG3/ypwGVOYkHl0gWmTwZ+vBySc1i4SobNEBGQQIxxplZHzBnOenpmIIQ4ItBw0Fq729da2fb92/ATg5tAR7b9OoqErsprq94T/47A2CC6FJIfBJ0O92m7NTiliS508CEvedqze2u0ghHeZLYviB+2JCJF+h+EpR7qQ+TIMJyaKSLmUvZKXJ7pLnNAKjg7F9/OZQkyu6StrPoBTt4Y/OZ7QYr2ci0LqnSHlmBWUzbFLnrd2H5sDnRSMEmqo8r9UMtVUcYGnz66pBaKzlIkAf8pwn7eM6k+hr5tFbF+L9yWpzQX4rbH0uBklZ1WcO/IHpXGpFifeuTwwhicYtwGhi0AfwsK1H6bhtkVM8u/8XhkoSqSe5z99AgSpuxeLuLZKIPZ8CO9xCwP+9VUfZSVeewCaFBjFJFisr58+SebyEEPAbk4sbY2pmv/Ht2DJM0pmwLxpAvcYAVFoA32jWoMVety4bos7ldzkQ6t42kv0WlZx9sma1omSWMquTFAYtR4wELT3/Q7fKshFmreuI4blljUfRWwTu2CmGJAUKMt+9flRXM9OL9SLcZi7Zqw0mmj1vhKGG7YVmVXhu93lvXQR7OEtxXWyGB4sTmwvkJWyppbbjzcqz/sLT/KjjyGcUAtZuT9Hhxvayx6e713RGosz5W01l7TodQlcCx2n
 am1+shLK
 AHWTR6ji3OP97MUFdPrVQvU4krC9ahNXKcTSVerTqF03G4uslfGdZSbvDp86TS3WAwiAvxUiRuJH803hn5YGLSmNkdf0x6Cwu80ZZuC5oycetqJpe2RVMvutqqpVMa0Z/NB8K9AHP4YPNJ3ETKJKhvBVn8klVVxD4qWPWyZo3/vnzz9OsWog5HvzCNYTDGNxhvzpZkwhwiSSjolRRnI8u+1aCb/lDjHtRErVQSmNdyPNwWnuEBEQ7uZknM+mbLRv4QjhJfYyVYQIiooo8MQHk2/kWwosBVkvZwUbcQvURi+svfWBUeFCAanhrH8mzr5AaJ0io/FqgDqA6TrFFm9DhAvPGAOwLyiuVXrF7b1/St82skph7DpUxFeUBdN1ndWXueqc6HApyUhH0EKeAW1BaQK+E8TNkoTxdecpI8A/k+AZARrNRcRyUxONfsXhlNDPByHIDjgKQ/FPYU+s050lqNwzvlrpwtq2ya1rg3gkAwS4k3hz/SBnRXrEA3QDnes4lZwyPJ9MY6byRStqqHnCIwPG4hNL1jIbE1Qss65P8aoz8DUtUJUdiTMkqaHgNRvBWCcjFiAdIyjyv0t3dCoXgkpMnzhl4IK2wJcINa62XLVb/nKw+5jHsSk37b+R6kld0PM6q/b7pMTiKlgNqt7IJivUhRDZ+34VKEbBZMc9ic620rL5v0eGsV2iwD4PeSJcmH4CpNzIPpohh2XRZBoxc6xnhp6YJMRMrGyfCg5geRwdHuz8jEYVw5XwwiJtK9cghOrfYXZaW9SC4kfq6G3gV6nyONsYJTqN2f3hUvKWNtnTOFA85Dy855Ps1HGztEXg4zE+Db8gFtxj3xuEOXYNVmsuQe4ddtlQM77pbgIAulZbmEUe5jRxOhbkaEAumN6kiI5MzH5Fo0YzSbemx6OVSgKsZ6B+DbLaThR9u7L25itn46mDcjuVy5SyNibQupWorTM9At7xfVou88zjcjuPF8bNyC0oA
 HzYlLmOP
 GygC+PNOqJ5SPtDO0Lsiux9W+MommnkWaYtc86aYoYI8734ZdPE6oORXFHVdTdQPPO2PfBspw0V8TMai8rhMrJjoYoUMFs6xHxZ9vp1+7R5wqYRnvGpRgTdruD+sk+MIre6thdJBcF22hNrDirw6eJzxZVdD7aNK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

riscv maps PROT_EXEC alone as PAGE_EXEC, which has
_PAGE_EXEC but not _PAGE_READ, and a writable shadow stack entry is
XWR = 010, which has _PAGE_WRITE but not _PAGE_READ. riscv uses the
generic pte_access_permitted(), pmd_access_permitted() and
pud_access_permitted(), which only check that the entry is present and,
for a write, writable. So GUP-fast follows both kinds of entries:

- a read, e.g. from vmsplice() or an O_DIRECT write, can read an
  execute-only page, which userspace cannot load from;
- a write, e.g. from an O_DIRECT read, can modify a shadow stack page,
  as pte_write() is true for it.

Slow GUP rejects both: check_vma_flags() fails a read from a VMA without
VM_READ and a write to a VM_SHADOW_STACK VMA, unless FOLL_FORCE is set.

Fix it by requiring both _PAGE_PRESENT and _PAGE_READ in
pte_access_permitted(), and using it for pmd_access_permitted() and
pud_access_permitted() too.

Requiring _PAGE_PRESENT also stops GUP-fast from following a THP PMD
invalidated by pmdp_invalidate(), whose pmd_present() is still true.
Code that invalidates a PMD and then decides, from the folio refcount,
whether it may drop the mapping relies on that. x86, arm64, and powerpc
do the same thing.

Fixes: 3f910b7a522e ("riscv: enable HAVE_FAST_GUP if MMU")
Fixes: c68c2ef9d641 ("riscv/mm: teach pte_mkwrite to manufacture shadow stack PTEs")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261015-anon_vma_uaf_fix-v1-0-7b977303b42b%40nvidia.com?part=2
Reviewed-by: Jisheng Zhang <jszhang@kernel.org>
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Jisheng Zhang <jszhang@kernel.org>
Cc: Zong Li <zong.li@sifive.com>
Cc: Deepak Gupta <debug@rivosinc.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: linux-riscv@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
---
 arch/riscv/include/asm/pgtable.h | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/riscv/include/asm/pgtable.h b/arch/riscv/include/asm/pgtable.h
index 07ccacd51ab54..dcbcfa38a27c2 100644
--- a/arch/riscv/include/asm/pgtable.h
+++ b/arch/riscv/include/asm/pgtable.h
@@ -373,6 +373,21 @@ static inline int pte_write(pte_t pte)
 	return pte_val(pte) & _PAGE_WRITE;
 }
 
+/*
+ * GUP-fast only follows entries that are present and have _PAGE_READ,
+ * and leaves the rest to slow GUP, which checks the VMA: an execute-only
+ * entry and a writable shadow stack entry (XWR = 010) lack _PAGE_READ, a
+ * PROT_NONE or invalidated entry lacks _PAGE_PRESENT. Any other writable
+ * entry is readable too.
+ */
+#define pte_access_permitted pte_access_permitted
+static inline bool pte_access_permitted(pte_t pte, bool write)
+{
+	const unsigned long need = _PAGE_PRESENT | _PAGE_READ;
+
+	return (pte_val(pte) & need) == need && (!write || pte_write(pte));
+}
+
 static inline int pte_exec(pte_t pte)
 {
 	return pte_val(pte) & _PAGE_EXEC;
@@ -817,12 +832,24 @@ static inline int pmd_write(pmd_t pmd)
 	return pte_write(pmd_pte(pmd));
 }
 
+#define pmd_access_permitted pmd_access_permitted
+static inline bool pmd_access_permitted(pmd_t pmd, bool write)
+{
+	return pte_access_permitted(pmd_pte(pmd), write);
+}
+
 #define pud_write pud_write
 static inline int pud_write(pud_t pud)
 {
 	return pte_write(pud_pte(pud));
 }
 
+#define pud_access_permitted pud_access_permitted
+static inline bool pud_access_permitted(pud_t pud, bool write)
+{
+	return pte_access_permitted(pud_pte(pud), write);
+}
+
 #define pmd_dirty pmd_dirty
 static inline int pmd_dirty(pmd_t pmd)
 {

-- 
2.53.0


