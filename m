Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE4F960A2626
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZriOny94
Received: by kanga.kvack.org (Postfix)
	id 855EC6B05BB; Thu,  3 Dec 2026 23:18:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 823846B05BE; Thu,  3 Dec 2026 23:18:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6275C6B05BC; Thu,  3 Dec 2026 23:18:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 225F36B05BB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:18:39 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 14984A77BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:38 +0000 (UTC)
X-FDA: 85504994316.27.C51EAD2
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010006.outbound.protection.outlook.com [52.101.46.6])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0DCA68000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:34 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ZriOny94;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf02.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.6 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796357915;
	b=VN/YeDfDC/oMGAMNZ0ZFgbwEfkWB7gWwMQ5UyRcNI6RR67LKt8CZmKJI20z2gGV0U/isEg
	X/MJQtP6mHvfkCLye/E9Sa9Xo4f8tcZfWdFToZ2QtsXJ2eMLJe7nk82eqptlO3vwbTBn4p
	QANWnkVmV+mJ4k76TqQef0MBtkq7bZ4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796357915;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yW/f18zHncxHN2GrdFwe6Brakr/LC8G1MRlFTdmDwp8=;
	b=OK6FDq/cjWEBbBEIq0KxfRi7nQLyQvRX+o/Ghs3bQDsu6hHTm77c2ZiliX4exGF6/v1VOC
	uyfxVVqoVxzIvhGsyaIHZFZ6U1OjYFOkOA7AZEpANLE7TTJ3CiJHmJRp6VK3A9cgqhswOX
	UIYKDEndGFgcPu9qV0ijnrqK0TEUK1o=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ZriOny94;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf02.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.6 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zSBdGo3eEzy32PriqxiQIwo/mlD6mh8SOY1zuHMh8BB5ztxBxwZTRWKE5mX5rJHekhHRC5T2MCVuFLSUX5p+mXICDRymyr/5vWGwIB+4Fz+aJWpQFpJDSebapsi3nHn2ugYZdYQI/sfN64ct8tJYPAiMEIcTlkS845lQzmFxbfczFIp7VfaNUKV41JMFo2ycLmkE6LRr03d17+giLs7JpbCWmSZC2m88rpmT3pE0ODZE2AFcB3UaFsJ8Lxvy7XgupN85Wn4+fM6bGqEbdzRo1VCMoLiQObEgx9Zslf8l3eASyaG+I9fSOXuUp4RWb20tH6gavEta5KlJIwofrdoRiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yW/f18zHncxHN2GrdFwe6Brakr/LC8G1MRlFTdmDwp8=;
 b=CrD8yZdfyWwEpCSDdhUz64X40M8iIOZwPIREtxOw+d2elkc966smco5wJ58vXlSjNRefcLd8lWTgPk0NO5oecZZhAeVBAI3DmFNAqwwjildvmZ7CC/O0Fin2bXz9qs7M7+xsFuXbaSdQt0xqEqGfpne2pkeLKmEDzuypUXyeS26pemcEHsa/+RjOcPRl9XTx2H9QnEtinjtIey1HbUQzHTAbY+6AAN7vbyujIEvqw3UnEMyVRxR3Z1nWfjQfLmWiGguxWS7eal69VL1AlHPDvfjQEFSQ07iuO5Jwnh0D1nbxLhlXUsQC8CN90JQhJ9XPZrmeisRc90NhF5CKiDOD4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yW/f18zHncxHN2GrdFwe6Brakr/LC8G1MRlFTdmDwp8=;
 b=ZriOny94hkMWKzDP8VeD56xBXjDwn1hahWt6mCP16/oz6apjZqguRVl5O2oSaHhaSrwL/irO+fqb5+v7crjEXlwfeddGCIYR8ggm3plcIes9csAW9LK1zWqDT9Lq3uaff+YRXDrC4b0KkPro7QfgOJaCyjbjtnjlgoY0t1yRHSANIEddM2QyAKF1m4SFmf1Mu1M47VMkDIi++TlEhK0wu3hQcKgaWi6G86QqGJSZ4Kgp8EAnA0IwUNKj+snf4GIZeayVfhQiUPEDP9MXIzu9IdTufjXMEG7G0UeWC4RBFOEkWvo1YniGn6w/DYbEy4Ez1jRtzC3GzaVzq+rqvNkhuw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:23 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:23 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:55 -0500
Subject: [PATCH v2 7/9] mm/huge_memory: avoid transient none PMDs during
 lazyfree reclaim
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN2PR03CA0030.namprd03.prod.outlook.com
 (2603:10b6:208:23a::35) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: c84292c8-0d9c-4b51-1e3a-08df51bda2ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|261021135927099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261021123027099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	BfDEeBKy3aOZNExbm/qSWo3Z8eiA8sIzaV5x7HMT1xYNAuEm92u34KF2hexVZx+ZIOmhtPNoWkjxzCpeVfi5FBVh3sSi4onRV2PJNstSNXr/8tXkW9AslYwe94Qzjo1OZnROXZD76RkcGHG2Bj2Bi9+sL8vc/vicgQdNhgJCN6Oh4z9VGS46Wx3SvwCLgvveSL97+j2itnRanylKu/L2RFHm7icLdPcIflp+kSSvKqW+4/AyOIA5vBu2bZbIJY+SCq2cvSfwPRtAIUukIz2uGaEobrcghzUfwnOdPWwCPzBy9kVi5zhSexESgw38ASgnkRNEpHKvd+N9rkaxZ3vkrLRKuivE5wKXvc2zNATtTMktsMKKpI1BsjIQseSE60+d+HyP4f0V9ih4259K0V5avODemAD8dTzBh5BBlT6SP6cueu8QZ2OwgpVvvAaqlvuAs6mZxAKXMy2FDcQ/tpFXz9j7/AW7WYK5/TL9tz0irlMTgb1Hbf7vm/hwiSgq/s7yDLbfWEgWqLaqHmPZLvyqELE3lHkVDWsAvmvWuodnx7yaI0QOX2rYmgzOgqrLkNltIZdBR9DUW6oLTE1xrWpqV7Cai9Vm9sMXTkLvVFpfGgA9rEfriGXom2HQw4xxRvIlVhF6YrEIQtBpyql3TcKjgnDJldLoatmL9lnGxh+i6K5GhpzrEQ6o/gih1LR2/M2H3mPZ5ijLPgaC20L30oCTNw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(261021135927099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261021123027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c2RCTjdrdFN2U1BjV1NqUEloSzZsam5OMmJ2RHRTazRKRWFzU3d3QzJpSlFF?=
 =?utf-8?B?bzZzWm5YVG5aZTdZb0wwNC9mNnhKRm96N3BWOW04U2x4MHpqWXdLQ0szTTRq?=
 =?utf-8?B?Vis0M2NGclAzRGx4bGo0eXJhdnBwcjhxL2VDQjRsam1DcjZnUFZWSzNGY3NT?=
 =?utf-8?B?N2d6eUU3TzVJcXhFMXEvOGJ4MmRUN1RYQTFVUDBkNGdEWVhNYjZaMkozME92?=
 =?utf-8?B?SlI2RWJQK0poNm51VFlTbVJoNkI5b1M0NGd1aE92YjIvbnhUNHFpOHV2VjVh?=
 =?utf-8?B?MGplUUQxMkhCalV6UzBXVUIzb1RLSXI1OERnYWlFd1NXQ0c2WFJDYVBkVjJn?=
 =?utf-8?B?OEg3NUpUZzNVM0NaczNkZ0hUc0xWYzdaTi8ydXlNQ1U0WmhSbUMwalRzSlNV?=
 =?utf-8?B?a0hrQkFkVXZJbnJFWk1FZStjV01YRFR2YUR4RjBGN1p4QlM2MzJPcmtVaXMx?=
 =?utf-8?B?a09lT1FJQmhSd1RlNVlyeDBZZmt1VkFnV2hweXFZZkEzUjZDZE92N1VrMHRX?=
 =?utf-8?B?anBkMFNmTDZFbldFZHFIMitId0hlbkswNG1JNE5DUXpUQzh0RitoQkUzYUJY?=
 =?utf-8?B?cnVyQ0h5S0J4MmxyU0EzL05NRGp2b1p2b1R2U3ZaUUYxSWhjTHoyZGUzMHBo?=
 =?utf-8?B?WVh1eUVSTkxYaWEyTXVQMVlJZmtLVnZYeU5QcHJRY09aOWpTbzRUakIrSWtK?=
 =?utf-8?B?c2lYT1VYYm0wRWsyaktIQitsV29UWjRYOHAvc1hmaWk2TmVHZEo4S1o2MCti?=
 =?utf-8?B?Qzhqbzc0TFBuSTIybExyZlJibU5Ub2ZmK1BIWVd3M21jZ0w2RXZtOWlQenFo?=
 =?utf-8?B?ZTJyTXpVRkVXeXRsNEJBcSswNW5HdDczYUVVS2pnLzZvSnJXbHdDc0s2Y2VY?=
 =?utf-8?B?T2FSRjNZVVQrc1V3RkNnVVpaclYwazU3WE16bXFMdC9ISlExUGFPSlM2blRZ?=
 =?utf-8?B?UWxzSzJYaDZjU0RDejFDRTRqUjZFc0w1amVNaDVvRmFFSlVmZXNpZVBaYlBm?=
 =?utf-8?B?YllUQ3pnRStDaGxYcVRmZktWS1VkbThmT2FvM2ZCT2hZVnJOTmJINVlIWm83?=
 =?utf-8?B?SW9OSHBWdjZYdndWYURBSHJkZzNnYVUybWRRVzM1Rm45a0lsa2NaWWx4eGlv?=
 =?utf-8?B?Nk5hTlpVT0pBT3c5TjU4QVBIN3ZpWW1VNlpSZWNjTys2UGlobCtzYk53a2lq?=
 =?utf-8?B?U0dUZlFMTlo0SXhsbHd6VWlucUR0bU4vWGV1bm9wNm4xNXZ0aS93d04wcUg0?=
 =?utf-8?B?S1dTeTFYY09LMGE2UHZFZTRlckJTdEFCcndNL3EwY2dJWEZKQmtuRFY2TzFT?=
 =?utf-8?B?WTFlNndYRjIxcWNlbUZDc1VBV0hyeG1SRGRxbm5hVkovelNvNzVtUDBxN242?=
 =?utf-8?B?VFBMYWc1UnNSUTl0dE1jbUNWKzN5NVFEOE44c29Ha3Q0c2JVV3RuandtTy9l?=
 =?utf-8?B?MWVyYkhaMHNVT3ZBbnVXVWhXeVBRTG8rLzlhTC9nUTZmYUM0OVFXL2xPVk8x?=
 =?utf-8?B?S0FYYXowTTd0VFJlWld0WEpYbFQvSy9KZ0U3TmdhcE5Ld3NIK1plTS9sWTA3?=
 =?utf-8?B?dFgvQUdIL2lobzRBdFIwN3I3YTRUV1NzMnU0NGFqUXVQakVES0RKOStrdEt5?=
 =?utf-8?B?Ylc5YnFwL3pwUE8rYnFjbEt6ZlJNbUJQdWxzM2FSMTNqWk13OGpRaDNtUXZX?=
 =?utf-8?B?b1dCblYrSzVjT2xZK2RTWlNDQk1yNE13SVNLM05NelRtUXpmU2FGYm84MHQ0?=
 =?utf-8?B?ay9jclNXYkQvbWVmQVpGbGI4ZEswRWN1SXhab3pCa2huWVNvb0prb25KaEs2?=
 =?utf-8?B?d3llUzI3SzEwaWNCUk1DQ3Q3UFJDWlhCcThEM2dZUlZuRjd2N2NOL0xrYldx?=
 =?utf-8?B?SzBvWFBVTmUxVzViUkRhRE1rRkNncnQ1SEdhNWpBY1NUSlJyYytZclBoRmVu?=
 =?utf-8?B?TlJSbmxPbG1kTENVNlhleC9sZXIxZGt4a01Mc25SYkgrK1lUelpQUDN4bmho?=
 =?utf-8?B?emN0VG05L3dPMy8reHBaa0YvdkYybGRsSXd3YTErOTFrbXVEVzB5QkVSV3dM?=
 =?utf-8?B?TDMvT2RvUC96dlJ4VWpUb0E4QUlLcWVnMk5jSWFWZDhZSU1tcVFuRHpINVV4?=
 =?utf-8?B?dVlaeUhicXRuR2pNb25wMXpoQ3BQM2lHTG1uNFlJWEFtdnhXbGFBZUQ5RytD?=
 =?utf-8?B?eCszWFNTdGhFTnNkdVRDaVlXQ3ZwVlVEUGtUUC9wMXBCQkZEZGEzcENPc0NU?=
 =?utf-8?B?ZUc0VXVpVmxLdHkxNlk5bkQzMmtVMlpyUWZNelZwZFNBZHdTYXQ2YjhpcGVs?=
 =?utf-8?Q?rvceVhGp6Y2yz/Pcue?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c84292c8-0d9c-4b51-1e3a-08df51bda2ed
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:23.6078
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qq7l994aygPPpxivIXjp6k4o0EA5tmLlu1uLI9N5b0npxTJVjJ02ONShV8rmKlMC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: octrp47um57zssy686uqhwi8ukbn95sz
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0DCA68000C
X-HE-Tag: 1796357914-917600
X-HE-Meta: U2FsdGVkX187jGK08ZdjwilsYPnjlJ3OA8PuVfwaeJjv/v4cjPlRgsF4yqSx4sgSJzE3u6ZNiwuzj1Fvf+xi3emsFm6aHudwXtlBkTPKzl5vOAmUw8V7Mp47LUE2qumoE6uAvdEbX3j5ex1SQ5rUET8f5ljBizDcO/6mSgvjVATIJimoh81LSnKDB30EDkxZ0JzD6wcxbK05djQ0MaW8BjnUze5wpf16dDZTfYlsddun7ihcmgAxnT7lXaPErFeTjMDaXZdL5uvr3GlKsJu3RrNZ+a34glLsWN4hej9+PdKV3MDJ30lzxFv350jWLavnUjmGlRGjlpfqdFasjKajNKzLhUyGnpVda/sZY4dMRTGrIcNsJ5ywKG6IY6LRvHs7nPaQLHbZud0IPGiJky82V1bUWyV3T8o4ET8rgf7wLXLpx9aaSJfzHGYsZk3ptK6WpkMivhxFes1LKkcnlqVHuuK5aX42MQjr3dOOqQSIbksmNBSdfWEVkI3rUeniUpL0AxFxjGrKyni/WUJH2lRrBhIh/WykF+IHtWWXb6dtz3SrhP7MYRzpKZuDToqjvxtBhut8Z9Ahf/zmdLGwp+KczvU7UtnHAd85HLZbkfFh7Kt70wq3CCjeSmjoxxEIA3oKG8E6Y2K7/ZUrDf146aSUj948hbC3p5eYEjL8Ikg6kaOQEIjAAKN9fB364YBbE+sbcbr+os3cOaB3hE2gZlc1z9HCG7eZN+INv5RjZ4O+Gl7DIPA2M3nuf04A38NqTWbgEBkHxtuaj0nwScQI2dDHYmKDbimLz+Tw85JEZj4y64he8HwUrIe5oaxyK6BSB9kA3JIUmLvHT1LsMSnm3m8/wA+mCHqO3JvzAOiUXeNZ9C+onvmnY5g011Hu7oMTmwSBcoJoUJkb1xTX56QsEQHSsAb6Lz6BnQ0KCKbd5x0i78nJk2KEpdKtXQZ3nZERpi6hHJ1ukKySbaTML208XSu
 2913Qp2/
 SivOCDUBfTW5+c40yGECliPpy2K1yo9a4Gpkn5tovbdcYIsJNrhRy1xt/eAynqLAsx4SrbdbieBrVpY6Skd2HbPioqi3ekGmASbunY1A1JR92HAlC50th+mzfMWMoQkILt4T6D5BJ8ILo6emL4ergDRvxVzHNwJyM2rHAkasYXw7+2Hi7Be/jVMgk41qWaaCfLefJWTLNae7gje/5YMj/vgKK5BrRhyC8gXYQscLwQ7LALShqK78dp9LD3eIm9xegD3hkQsJvFmlWlsGO6TxRPjXSZqXSbcOgLhse7Eh7Mp7+mYvgFI1LKsh8YDIvmADu+/WQaVNH9jKOI086J7vdrORiSyZ+HMrmqA0JmcRcXHDCdVyAh/gv5zpI0R9CNLv+L22vvwr/QTw7E0nhyvSJTsLA7gU+zWo+9UtWoHM4O8E/7Qyi4GtVMrnQbT26wwxbmapZDypCHOmAMuVkXi2Sjz/2UV3pkJKmTXtGYAx7FKht5i2SfEEiAQL0wvMYh2kq+sD+Q4+7LBeVcg+xqQ97NcC2lRLlAVYu+yFhekeEGgiabHPnPmK/xynVq+DeYLuHbnNFTnd1qg8WDAiT2se4lQQUBrjceQsw649WobYKamkKEQPKAnWRtzLVotaR5ERplWpGV2MgPuvZG+Rr8W0EAZFvXYwRw0M3nniIToPEofky+3l3/0Q0E0bEgi0/glq7J1SvctnLIAmTqyIetcIjQcKQ8ip2vkNfnIVCdmgfUTOGD/9jpt21HstZw38Obhu13y08FAio+NJDl4oKzOm8SFQ43/8QjkIaBH6IJx3XoS8HgfE2pNukVCPPEz2lo6Acxc3DO5eSPqyjVjb0nrdLk63Vumn6O7lLm5aPATiSKXNVrQAeXRF4c/HCAwd8J4dfWc6KApqBI+tZZeyl/R4a99zJTVrUWxPjAwYUCHYxfu5lEEOUAuJv4zdz8EkC6vbYwBzTiPWZ5fcWuet1EBQbHPAEh5w1
 USXt88NZ
 Ae16evQxEH85xsILbxdF1rl1rxF9hVopoNMxA4f/mf8KFtrw4ybR1S876xtC1addJI0z4JsvcZYo58IA1rPqcfABAZJyF4W8MR0XLssWY63/YB80JK5KGA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kyle Zeng <kylebot@openai.com>

__discard_anon_folio_pmd_locked() clears and flushes a huge PMD before
checking whether the folio can be discarded. If the folio was redirtied
or has unexpected references, it restores the original PMD. Reclaim holds
the PMD lock and the anon_vma read lock, but not the owning mmap_lock.

Both zap_pmd_range() and mremap's get_old_pmd() can skip a none PMD
without taking its lock. A concurrent munmap() or whole-VMA
MREMAP_DONTUNMAP can therefore miss the PMD and later unlink the source
VMA from its anon_vma, leaving a restored mapping behind. The anon_vma
write lock taken by unlink_anon_vmas() waits for reclaim to finish, but
does not repeat the skipped page-table walk. Once the remaining VMA
links are removed, the folio's positive mapcount no longer guarantees a
live anon_vma. Racing lazyfree reclaim against MREMAP_DONTUNMAP as an
unprivileged user reproduces a KASAN use-after-free in
folio_lock_anon_vma_read().

Use pmdp_invalidate() to keep a recognizable, non-none huge PMD while
the discard can still fail. Concurrent unmap and move operations then
have to synchronize on the PMD lock instead of skipping the mapping.
Clear the invalidated PMD only after the dirty and reference checks have
succeeded, before removing the rmap and withdrawing the deposited page
table. The full invalidation retains the TLB flush required for the
dirty and GUP-fast checks.

Signed-off-by: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
To: Lance Yang <lance.yang@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/huge_memory.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 716bcf6873656..72322bb86ff4f 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3660,11 +3660,11 @@ static bool __discard_anon_folio_pmd_locked(struct vm_area_struct *vma,
 		return false;
 	}
 
-	orig_pmd = pmdp_huge_clear_flush(vma, addr, pmdp);
+	orig_pmd = pmdp_invalidate(vma, addr, pmdp);
 
 	/*
 	 * Syncing against concurrent GUP-fast:
-	 * - clear PMD; barrier; read refcount
+	 * - invalidate PMD; barrier; read refcount
 	 * - inc refcount; barrier; read PMD
 	 */
 	smp_mb();
@@ -3699,6 +3699,7 @@ static bool __discard_anon_folio_pmd_locked(struct vm_area_struct *vma,
 		return false;
 	}
 
+	pmdp_huge_get_and_clear(mm, addr, pmdp);
 	folio_remove_rmap_pmd(folio, pmd_page(orig_pmd), vma);
 	zap_deposited_table(mm, pmdp);
 	add_mm_counter(mm, MM_ANONPAGES, -HPAGE_PMD_NR);

-- 
2.53.0


