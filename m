Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B344560A2605
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FDy1xtDI
Received: by kanga.kvack.org (Postfix)
	id F29896B05B8; Thu,  3 Dec 2026 23:18:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F01056B05B9; Thu,  3 Dec 2026 23:18:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E16E56B05BA; Thu,  3 Dec 2026 23:18:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 950316B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:18:33 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 459FA120246
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:32 +0000 (UTC)
X-FDA: 85504994064.29.94304C5
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012036.outbound.protection.outlook.com [40.93.195.36])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6E96D20011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:29 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=FDy1xtDI;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf03.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796357909;
	b=HvYw8cAAzxH1LpwCdMUOdZLKo61w2XlVWNgJ8mHecdeJ196B3isIJnjNrSiX5B45ESHeIA
	pbS8kYlwH8PvIaRbEPvPBvLQEG9rLh5yc+lpCBwusoSycU+a5iLTO73Nt923LZyv2ENItt
	R6e2IPhY8fu+7ZcxSI5QzlPuZqN6/uk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796357909;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FzpDX88miWT+4EA3ilJdv05T9gaBbBs3ud26/kUMrL8=;
	b=T7e1O1k4fDQpwsaks7Gw4X2Tt50o4QWUeOvrgezBsDzT+9kUHRjX4s6sXU0gg2frqCb+rA
	/gGjT6jf+X1iRqCSHq5GykrTC9GZA8WdS7DhslUJIPUTsW+8XUbwdqnWJRDaUUNY9H1ZLj
	fIsil5lC4JF3sczqQrWHr7t93ayjohw=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=FDy1xtDI;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf03.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oCyMtghCLijSo59LSSV9MHgJFCi3rMbzM9tS7FcCySY1vmSLpqWYViBPI77uHP0DTPBtRI2vzqRBU7YUyiQC6UC0sxFGia57uE4qlWbtBd3BS7qDFxXBCgHWVP2oiKO35zT2c5YvZ7HuOZbOC6kKtL0Ib6M1yMIcEv+4rFWVqQX9PGLEBEM7jFkSbdrWNaFp8frIyO/uUvQ26jSXN3SmfuKYQBuEZkncDL7FV5tAnrp67TlbHh/ClL5NmkJauenM7SJj5iUXvzoxxJXIPBP4QztY0+Yw6F110jb+E9GQiuyjd19C4FJVscpSPuCX8IPPseF/ZoP3JzJyOxnQJX7aig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FzpDX88miWT+4EA3ilJdv05T9gaBbBs3ud26/kUMrL8=;
 b=AxciSjcvuIPxmi9jJbY2hU6SSomqG0mCtQ8JYYoG3/wNXyYwcY8XiGwM3w6f8QzoGtwVOIg7dgRPNId6pVKn5iouXdFCZaxs/wvJI0jbPP+8TfJgo+yu+W7lUg+fP7qN6umkRQGOo1bSvIjMQkXXgEtvUl7lgf3valqNiAevOwrigoljznqQW47It1627jyJRLdgsOYQ+CIFv+fq1ygmbPg99FQF0FLEiPy+UuLXd1BCl3wGsLB7CLu1VSxDtLyjSQMAt1ovtg4Z4xXJ2AkPmF0spHZlnv2muF9JI5kWmCjdrOKt6JHrlqHNzPzpztV100y0sAk8acGGIN8cGI2XWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FzpDX88miWT+4EA3ilJdv05T9gaBbBs3ud26/kUMrL8=;
 b=FDy1xtDIrPc4yTnLexuL+aWShmTcmD3+p5G4rsfFRuFT2JWitkfzE+Ww0XTH1uxy5HvB6joUSQFxak7fTL3NFQn/8aJ8hLPt4ppMGJKKfjr9iPJo5Ic23PEmeIiBVUOwG0hsh9U4fv+dnSVZySe5spOLyXWawhUO4/AwXuiCOIH/ztOVQWspV0IXDl8LFTigBpgQ8CHJgdt+K7rdreKgBbbGBbWAfItyhOST3bzwi+Y20KofQ8hwSfjBgzaqplfVieVQF5gm03ud3hzcFOxQ0BdCmXrlnpTDevhllW7F9Y0z0ebKYpsaQO4+iUpB61GpGnCD/3N8Xa8wSnYwq43xBw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:20 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:20 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:53 -0500
Subject: [PATCH v2 5/9] s390/mm: always clear _SEGMENT_ENTRY_READ in
 pmdp_invalidate()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-5-3d4c746e8839@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-s390@vger.kernel.org, 
 Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: CH0PR03CA0422.namprd03.prod.outlook.com
 (2603:10b6:610:10e::19) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: cfde9982-0a7e-4ebb-7678-08df51bda11c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261021123027099003|261102123227099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	Pfs+YhLMMRjcWkaL9OYIqSr6U+cPyOLhlpYxUZpqfb/ekk78u/9/JzBOCU48naEdav5W6Sa7fnLUzHgK2rxpDmcRZ91IY987MrBGGXOlIDMvnFbebqTwWhVLIq22ZF5TW/q7FcjoxJ2GFZOj9Hr+54n7DU0TyzLQftETAnn3WOjgOp43RVMY5jPT9ULdE+dri2/BZC5s2ZPPxv5I49A7G7SpMbYVcJQfcito/lWqu4mTanmiQFZuxufeCVseVKbO5rGBgnIZ1rbst91WXjy25LM40WALOnuWUPUs8vK59vKtkFXRRa+7zqruCL2PojXdSMio4NwMjAimIoLUW7+m46VhKCw5LPcR30JmWiMD+CmjBx0Ez3KNrEXKU8XBtiUbPBitPFJec5Pz9ZreRmQpbtdf9WDnq0xRm1I2x7+zS6U+icZCmo3T0Bol3NlUMzvU5xU7gHhdQpyiCCHyCslyor/4U24TFIKyLoPxF+DUt/NYql4cKabqQTIAuYGTRYgq+PBNEhy390ZpI7csdAuUKuesajA8ipJ/wUgNm1eE/u1kjj2jnVPjbqMKZr1QBPlfiGnZWeBrFvMVNzkd872DMC52NoOuwWzAA6oKIG9iX/h8E2u+g1bybxqX18Y1oxRoZI34/EL2i7Nv2ztOm8Z3zmHYVNgw5DPTIaOxEDKi3Kj31aVwqXdNo3aOhCuxYIVP7NXPI6hj98o6LhysgcvmpQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a3hJU0drMktDU2ZkRHAvMUJMRWxnTXZtQnVwd2dybkdLSCtYYXBQZkRuTVRs?=
 =?utf-8?B?WDNLVjNadlN3dzd1SkdlYm9oWVhHTTMrRzd6T3lDNjV6Tm5EMGFlRzlDaW9y?=
 =?utf-8?B?NkNBU0lpcmMvZ215T2pnd2crKzNxdDBvR0FSdDhLeDErSUlnTVBOWHRiSlBM?=
 =?utf-8?B?OUhUcnhla3I2Q0ZSSW1HVThjZHNnUlU3UWJ5VmE5NlhlaHpDMmluWmpMNkZp?=
 =?utf-8?B?NE9ZVE44RWcvQTdjQ0lOQ0xESG0xL1A1akNHanI0OFV4QmRJckZFcU42Z3Mr?=
 =?utf-8?B?SllEeXNlbyswYkR0OFdrbXZ5TTdYSTJ1ZFg0ckx2a3JEZCs4cGF1N0ZNeDhj?=
 =?utf-8?B?dFNhbHIrdTVWeTk5WGpmd2t5KzR4Uy9vYjA4eW11Q1ZQSWpXb2dPN1pRSTZ4?=
 =?utf-8?B?d2JOeVlSRVhjdVc0Q0hxOHJuVm1RSEdHZHVQcURPTGRwY1RXbHFWRWlRUi9t?=
 =?utf-8?B?cldsOTdaZk1kM2pXQ0VJeEd0RzBmRE9ob3RuQ24vY1QzdXFGUUNuM2xNV0RI?=
 =?utf-8?B?MGphcnNxbmQ5YkNPdDRsbGRoSndwQUw0N2JzV1NrOVhJb2ZjTFc4dTFVUkpI?=
 =?utf-8?B?anNwcXlCUkVTWVdEeVlQQ1NCbXQzSTZrTnBIcGErM3dOMXpuM3Z0cXhoTnor?=
 =?utf-8?B?bUh0aUtRTmRwTC9LRkdGYStmOUk5OGgwTFRwK0U4dWNwVysrU0t1L3pIQjdJ?=
 =?utf-8?B?Y003Y2hPWVdTMU1aOWJqNG1GaENUeWR6RGNHaDY1cnEyNXZRL01EODZTdTBG?=
 =?utf-8?B?S3Vqb3kxbEZOdEtRV2lHL3BJSnFaR1ByUFNSSzMzaG9FU0tpUXB3UjJZYlA0?=
 =?utf-8?B?d2hiaGxadmhwMmpoR2d2MnRYRTlKdHhRTkRLSUZRY0lCdFY5UDU3TitYdWhT?=
 =?utf-8?B?cTBPZ2VvUkxNN2RhZmwwRERZMHQyMHB4cUVZOGROdHdDb2RJVm9NSEJTTlA3?=
 =?utf-8?B?NTQ0K0E2Y1BrV2VtdmVkcHZuYnU4ZHBodVIxcVM3cVJXWGtNZXJNOEtkTjFO?=
 =?utf-8?B?L2xCMTh3QUltaXUreE9zem9aa2JqSkhSZUt5YVZwYjRYNi9UVjZZOVc4RDBz?=
 =?utf-8?B?NE5IQ1kxSjkrZ0QybzcwVmFxRUJIZnMyczBKdjlHVWx5Q2RYc0FKOXQ0Y2Ny?=
 =?utf-8?B?R0R4MUdiTTk1dmhySSt5eFkwSnZZVzRqQ1l1eVVZM1pxcGNoRFlUMDFWYzFW?=
 =?utf-8?B?WGM2T2g4NGI1dkpuRFU5c3R1Vnh4WHBDaUVpcEtBQmN0VjJkYytjSDQwOE4z?=
 =?utf-8?B?Vy9DOTBEenVMdVFVdC9GTllVNEc2czNZSGlYWXcvemhGYlVaNC9zblZZVEsr?=
 =?utf-8?B?U25NbzFHeDdKN3o4Q1R4WmZlNFhmOWhYYTV3WG03THk5bW1EWUw4YUd5ajNI?=
 =?utf-8?B?WDZLZ3NKTnVKaXRkQVNMcEU3RHNXWFZ5ZThYN1J0bWRPNFRBSUJubFFERFJS?=
 =?utf-8?B?OXROMzU0empIaXZTOWcyL1NjcHJPVDZGNTlUM1lQMXZOZ1h0aURXWWdOMWZs?=
 =?utf-8?B?WE1GZ053ZzkzakFyRFRZZUp0ZU1FTTkzL1gxMEdTVE5NLzV6S2dFczJRV3Rx?=
 =?utf-8?B?QmUvMUxXbXA1NkZwRC9QOWMrQlBsakp3NjNwbHVpb291bmVBVExGUUhTUkFZ?=
 =?utf-8?B?VzBhbmJkZURrZmhVcHYxK203Vyt2WU9FN1QxT2I2cHJybUFIK1plY0E4RlJW?=
 =?utf-8?B?TjFNSjdvYWJIMHpvamNhM2l6YnlXRHZwdFExaFZadHMvN1BYZ3FjTGdKSHho?=
 =?utf-8?B?bjZVNzVzWUtqdWtXbGJKdnhLbXlnQ3FqZkM3T29XM0lvNXJtdW9JRklXVVQy?=
 =?utf-8?B?bVFOZjhmMElnM1dhSytGN1FKWCtHOFZQeGd2cGwrNlZwZUt6R0lJakpDUzVS?=
 =?utf-8?B?WmVNeCt1cllwZStGd0tpL253ZE1EODRqK3dTckVZMDVQS0NoRCtza2wvanZS?=
 =?utf-8?B?ZFRtVVdrMVRqOURDV2w0Qk5pUGdYcnk3RGZJMW5vWnJ5OUJQV2lhdHEzUENK?=
 =?utf-8?B?Q1FPL2J5UVcwTEFHdU9OWkJMUmM3YVNpb29pSDY4SXRnOW1qdkE1MHpYMDRW?=
 =?utf-8?B?SDhEM0VOMHFtME9rbnBQVHlvSTY1NnZ6Qzkra3M4Y2ppbkpnVDJvWDJPTXJt?=
 =?utf-8?B?cnFaQVR5djkxZ1V6Ym5LeHgxb3hBZHVyQkRvYkNvZ3Y4U05NVlhIK2UvbmlM?=
 =?utf-8?B?K012b0lmT29GdDVraTJwV1dLeDhFOHlSTTdZdm1jc014dUo0UzRJVHRRb0ty?=
 =?utf-8?B?SGNSWHdBbDNCclZtM3BlQTlrSWpBZlB2SElXOUd3TGZuTGpUQUtURXEyZHRB?=
 =?utf-8?Q?cVbrpoqeXKkJA2b0w9?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cfde9982-0a7e-4ebb-7678-08df51bda11c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:20.6030
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WGPYvza03SNDBnx8DPHXptNbeOGh5z81p4RZFyiTGDy8CQ4KyW56yLrkCmMxi22T
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6E96D20011
X-Stat-Signature: e8xega1fugu18xkhsif138oxk99jjrag
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796357909-409309
X-HE-Meta: U2FsdGVkX1/66dW/8u9a6hkTaAyW9dO/CdWS/1/GxKR9mudv0x9X06DTWPz/necnUe91qCt0g7Rxtx99D6W5CaQ9F+Ephzdt3SYOaPE6DdLZNOyYSu+xPAd1YBo+B8pFKi6118m3r32JI0PIZFVFWu7+NzBTXUQ7ja/aEZkOu7lDtBg6U6NCeqBGuVXwFhduXZqJihqUavsfn1Vj8yzG2n+6GHmkKgtGLkmhijWBeS0vRU6UsJ89hshmTLqYcuLjsBDWdgAlSaYDFzd7avZSIUE3s0UmXKBptXMHlPtBESdRfaL4udhlk7f/E7MGI5OzbUSkGMBnz2+l+WhxLxN+GHgbY0ibdzdj/SnQ2XLCFTOXNUgcYijOGj0NS/bO0ubMWVmHtCtsJoSBnmciOYzo6LTy4/wWHlZ2ZAT6c2d/2/YINSwLnlb/77W81NJ7BC4sLPUTMZBjWvl1daMHW8lQtqcfEfbESQXmQERYXpFQTUSTOPKt29vM2iwzLG54nD74yrX7H13vbHdJ0/5nFNtIt3rKgcrF1ydX+OTk3QXw9qQgaLODMTDDm0H17PSyak5xgkSa/htb/g/TLDj8HyIHyIcOVjS9U/Q9j+ATCeR0w13Hr58WUc6aiYOzkVC9P9l6/AWNOqhGyHplJNAnso2CgxO6R6vljR+85QLsBLA1N3IOM3N+HWMvdZ9rSIvcd2OKQ4IHRv1wK8QO/KUM7EA2JeMWLdCpHdSzXcFwXpKDNPYcXZI9KbBo4dJK8O3Xh0B0T4PbcdCrLDZTuZF7fnVBg2tXBJsDh7/M99QLqVwA4u7xJwKZsXuXfPcl7rGEW11zstb+j/orw8ZXwHASoktYjMMusMqeH/w1sm+PIAMO53nf3cllUIGt+5sCZqyV7WWW3LDtZV+2VLozqOnNg0vF2rxFPymwV+/2jzHY/0D6LhqAHbc0cqUNM1O2s2b7oVeMHvjbPVf2xsDJtIdQ3e9
 jSt7RmdJ
 bOt5B5zsyVu6zaMFyhpHxLVjHmJ3Q5yd5iGCvX238mxSIj0syTyAok4fFSXFbYegRT0xNUlM4X/55o5y1dvS8ZLE6tRMUcup5Zp8Hrt2MpcS8OC6QLSn9KeCFUlB+Xn5mwezNFUk4qw1s90Z+OAkgzY8dH+UAi7CN0a66oi7FeBlBHF5DNqi7xI1Szr+3q9n+tU0hUTUrmO/Oj3MKsH55z7eMfY0YkgakZP/XhP2rMJwar/GAVrzfE7gypB7/Nb9mWSj7c8+4G6Xr1ut0fGJqxyXf2/zECA4uF7vlLQKb94JCpk94T4nQ5pbe8IrUbsHR3VLkMfm++YJWcuTbKg7Yitk1D7XujGmeUjc8r9yqpx7hLglx21iwcYpdk29QkHcpMgAYA6to4+9r9SwFkd65epgoGnWQgcAez2s+fwgfwpCxVCivf9khMN1//m+McYm4DCi+iC8Vi6ZIiz8g01ijtqwrz5aRtWHA5cciwoHGoWaE6M1GpwVhebdCN0O9jVD3F48iqU3XYSfOZH7Qpz1kdbsgeFOhna81eYYIKNpgg1vCRBO0VGHsHjKFhD5qOqQywm9d9YycoGDQOPqK4Tlg7Eu2nGT48ySJ4v8xtJ0y/iE7riM9iVbqyZubzR8CXPWAfHfRPcM7RL12smRijb+ZuTA8vGmJFctmJn90h1GZ1PGbuayOovl8KokKXi1qTZgq2frqrLHIJ8FRorWmOG7Tfn920J9BzlzYd68ToTQMP/O/3w8DGYGP9jsM23qJi6BU+vN/LoNQpHs0fm9wUO83wMv1T6q7y1tt5RveaXEP566cj3JA3uudvHbtl2a7r8FAmSE1y82NNwkSlHE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but that bit alone does
not make the entry pmd_protnone(). Also clear the _SEGMENT_ENTRY_READ
bit to achieve it, so that GUP-fast can no longer grab a reference on the
folio mapped by the invalidated pmd.

Code can invalidate a PMD and then based on folio refcount decides
whether it may drop the mapping. That relies on GUP-fast backing off
from an invalidated PMD, as it does on x86, arm64, and powerpc.
For example, lazyfree THP discard is about to use pmdp_invalidate() to
prevent GUP-fast before dropping a lazyfree folio.

With CONFIG_PAGE_TABLE_CHECK, pmdp_invalidate() already clears
_SEGMENT_ENTRY_READ, which makes the entry pmd_protnone(), so GUP-fast
does not follow it. Do that unconditionally. As noted in commit
7b4dde5e40ad6 ("s390/pgtable: Add s390 support for page table check"),
an invalidated PMD that is pmd_protnone() is fine for the remaining
pmd_protnone() users, which run under the page table lock or are
lockless walkers that should not follow it anyway.

To: Alexander Gordeev <agordeev@linux.ibm.com>
To: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
To: Vasily Gorbik <gor@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Reviewed-by: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Signed-off-by: Zi Yan <ziy@nvidia.com>
---
 arch/s390/include/asm/pgtable.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 2d5c2ab06de98..fe1ba746203ab 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -1781,10 +1781,14 @@ static inline pmd_t pmdp_invalidate(struct vm_area_struct *vma,
 	pmd_t pmd = *pmdp;
 
 	VM_WARN_ON_ONCE(!pmd_present(pmd));
+	/*
+	 * _SEGMENT_ENTRY_INVALID alone also marks an old (not young) entry,
+	 * which lockless walkers like GUP-fast may follow. Clear
+	 * _SEGMENT_ENTRY_READ too, so the invalidated entry is pmd_protnone()
+	 * and is not followed, and page table check does not count it.
+	 */
 	pmd = set_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_INVALID));
-#ifdef CONFIG_PAGE_TABLE_CHECK
 	pmd = clear_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_READ));
-#endif
 	page_table_check_pmd_set(vma->vm_mm, addr, pmdp, pmd);
 	pmd = pmdp_xchg_direct(vma->vm_mm, addr, pmdp, pmd);
 	return pmd;

-- 
2.53.0


