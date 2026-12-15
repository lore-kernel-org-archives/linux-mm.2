Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90CED606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=s2RwVUfO
Received: by kanga.kvack.org (Postfix)
	id BC52E6B05B5; Tue, 15 Dec 2026 14:12:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B76726B05B6; Tue, 15 Dec 2026 14:12:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A65316B05B7; Tue, 15 Dec 2026 14:12:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7FD776B05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:12:18 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 16B27A09A9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:12:18 +0000 (UTC)
X-FDA: 85547163156.27.BB3FF3B
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010062.outbound.protection.outlook.com [52.101.61.62])
	by imf30.hostedemail.com (Postfix) with ESMTP id 285458000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:12:14 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=s2RwVUfO;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf30.hostedemail.com: domain of ziy@nvidia.com designates 52.101.61.62 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797361935;
	b=2uw/QV8HwmlFzZQ5jN6+Stlpfpurrfk7BKtw1K0k5zR/ijAvjVhMMri3IznD/vp/t2a2PT
	ibrM0ZQ0fii8nKNZRE/4Chen+wq+dCQJDfcLK2V2PwxDiWXlZodmcP67LcqhVbeCWc2EmY
	3yyGgnrtdIGr5gr2TVVA7tuFVHoDZbo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797361935;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7WBAlAskyFTEiKtZiP1gHEFwOFzPr7dRd9Tn6dVkZeU=;
	b=MZIVsrwDvaaViQ5fueDQXWR8BRMR8qKCoppQStjDEopgqE+06r7bmF0mGwUYIul+kSBjpx
	pIaRFdLvVu/S0TZ1+ulsDGCAYCDKVsNPWmXIcHPoqvPi0eUUdbVViHWhIQOQVPPqAEZjyS
	Wx3RfL2PkgKds4pQ/JUhPnWaOIeMwVI=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=s2RwVUfO;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf30.hostedemail.com: domain of ziy@nvidia.com designates 52.101.61.62 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l0kMsTBk3IxXYk2ipYVLZkONU4DofkPLm2s+Pz8VtMn4uaHy3TM5QDcfbA2QTqyepc4HEJq2fj1G+QOidm4kM1iSKjb1Fv/n+u0QSw8PDeUK2+awajteCOVU21OyojUGLnY1KKMuFFLrn9B0ifkgtvsv9Y0MrUftNLiHgJijQfy26OEqFe7DnUyEjhiuUxNZ4SlN1oUocv45OYVTAx4dkQLh1TKYWlwh2lW/bk8z5ODgWtaUEDZ0eOby8Ggdt3mQ4ecV+NnvxBUnwWoGn3oW9KA4KzAm9npA1LcW+JMaffjivKRY6Ue+5PhC5Wa8FlehsN0/e41hbbpT5XlAOwmQxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7WBAlAskyFTEiKtZiP1gHEFwOFzPr7dRd9Tn6dVkZeU=;
 b=Glt0z8QPvmDT/mPkaJYij7XwmskPYJ/kP5d31uPndSllNH7aFcTwh/lVmV2nn7nOSr9s8EyO/L7ejWrAW2ClmMupIbZ53LmsWIOeTnPR5eJjqxFqBIHr1FOFFKS/34XCQMl2l0f26SUWU6kP4xScLunHiICCFl1Rg4XGsP4aHl/bDwfiTDsAUVR0rcZeaGQOtea1TQKruAeg6/RxFyDOZM9fD6rsn93KSUzditE5V8UZIJQH0NF5SbowfG5xHMmojqtrrOpk6HWcBaPO4mRd9nAbAUkQT5Ld21zALYiySU3KRHLgKHI8EypmZerXobvOzcI7LxXoEVkuYTl3G4VQSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7WBAlAskyFTEiKtZiP1gHEFwOFzPr7dRd9Tn6dVkZeU=;
 b=s2RwVUfOvQ5krJYBEXDT905n9UUMadK9s7QbmqwLI0WQbLxYSznQZfCxT0DfdxzJYCKFOJUw0l/SBH5uJLm0kuNCQ6ccoXJZS+4WkptUgipx3urivebNN24tIc7IyW/BF8MNR5Wlg6FEK04aZzSB1vssrE8DGp6idHvovs7MPBdRNZSkPryyyuH/tosCvchd5ZunfYkJjVoUtDbuBgAywe6yhNWL7l0O4dcNxvneZuLjHjUy1AFHSJq/EbLKhT/YoC2wXfmbed6B1l9q7BgdtMNQe6AM0TLth0h8dyBLdjZCoH/ucIy6vSExvebtO4jug8Krhx8yc78HGvW9AVt0xg==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB6088.namprd12.prod.outlook.com (2603:10b6:8:af::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 19:12:10 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 19:12:09 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 14:12:08 -0500
Message-Id: <DNLJMN2IQUJY.YZ0WJGJ504VY@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Chris Mason"
 <mason@kernel.org>
From: "Zi Yan" <ziy@nvidia.com>
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Cc: "Andrew Morton" <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
 "Kairui Song" <kasong@tencent.com>, "Yeoreum Yun" <yeoreum.yun@arm.com>,
 "Matthew Brost" <matthew.brost@intel.com>, "Joshua Hahn"
 <joshua.hahnjy@gmail.com>, "Byungchul Park" <byungchul@sk.com>, "Gregory
 Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>,
 "Alistair Popple" <apopple@nvidia.com>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215141331.35341-1-mason@kernel.org>
 <C1EEB0AA-4A31-45E2-87AE-8819DD5C0A3B@nvidia.com>
 <fbad0e1e-3e9f-40a2-b5ce-0fd8eb253984@kernel.org>
In-Reply-To: <fbad0e1e-3e9f-40a2-b5ce-0fd8eb253984@kernel.org>
X-ClientProxiedBy: BL8PEPF000000AC.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::6e4) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB6088:EE_
X-MS-Office365-Filtering-Correlation-Id: d0e43d1d-b9bd-4c95-4e4f-08df5adf50f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261102123227099003|261009223027099003|261009221227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|56012099006|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	reBu1wPZp8is0L485JE/5n+x+uYXgIzd+IJDqMBQ7GOYbM8/dJxOHTbX/c59xVaPLFG/6mPtyl11sh95pfM8V1/c42ZvOpuiYJQFukqCDp/4fskYt8McYvbsJdqnqiM/X2QMUVZlJVWS69loe6j2vIlqd60EXGTKV6pImI00gwS7xTeHWZAstRmbXHmHn02wKmPgGAqKe0QEdLQyP+ZIIUcilmQZUGx1D5hc+yDa0Cd5SzITSfZu26pVzslGdL2pimqGtqUPceztwnbIrX8LJNSWPgCjQAH84Uj6JfjrRjh7NDPZfLkXv+KVxc+gVB4TW6yJoxkkL9SHXY91P6fSW3TqPqtF017zg04TbFnuITm+eOgFaCl+NpmTDT2JXyCTrhkJ/JgpBS4YuGHNZsGFVhKmVbzcZ4Sxw/wTZ6ZsWE50yO1RYdVbA9isLE+pEakgskzFRvxUC5f6KBKaFMm2JvznV7DRFpksxclOka4n1yb9hTPg8Ry5bbflNwrfDjX9iRpqGrOz4Nh29QDXlqfOWikfU392+eyfSwIkEKIRSkgF09sPiuaK8tTZhr28zEy+31M5BPTaJrQ6B2Gr4eTHvbKyiChvqU6j8wM/IdrKmxS88oq4+hNVYVhtbuOSZYjsLLVr+axgb9UePbwniRTVnEEgNM5SI3IP6KOOJd7/oX0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261009223027099003)(261009221227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(56012099006)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Nm9XNTJlOW5FUTd3RHppUkluRGpSMFQ1Rmk1UkJtaXZrSStNSkgwbzlQTTIv?=
 =?utf-8?B?ektod2NTU0JIdVpVcjU2cVB6NFU4SHVrVWpxajdzYndFaEtVbm1DYU54NFIw?=
 =?utf-8?B?QW5hdVBvTW16aXBUcUxTVVU2VkFSUHp1ekVxbHVtUU1WcmdLdlY1cEt3dmlR?=
 =?utf-8?B?T0lXWlZ4S290ZytIRGlZOUZwWlZGYTYvTHlTR3lMS3N0ZkRxLzdEWjZ0aDlO?=
 =?utf-8?B?eHZRZzBWUWJ2NUdkVThJZUo0ZUR3dy9admpvejJWVUNHSDNMREtnNGpwK2R0?=
 =?utf-8?B?VGxPRUNFSnNLWE9peFNORDQxZ2pUWUpZS2tFTmNleGRQYmIwdVk5MnR5WHBD?=
 =?utf-8?B?cEZqYTU2UEdZT2NWNDN5UmJjMEdBYjg4S05Wc3hNV0FsdG9lVHNHRWdBc29r?=
 =?utf-8?B?dE5WS2hacGNxc3RvOWNtbDMyNlloODNod1EydkVHSXp1VHhKRHV0OW84YXZF?=
 =?utf-8?B?RmtiVENUb3lTMFVRMUZWSC9PZS9BSUxUdzhkTXVsbVBzZGkwS2RjZ0xnT242?=
 =?utf-8?B?aGorZGV2bFJmeFpkM2NWVkhDT2h5bjdWVUxWeU5tU3c4ckJWOU52Z2dPQzZq?=
 =?utf-8?B?QmdaT2s0dmNpek1VTEZPekNjMHFEalR0VDdvWHBJTGZuK1Izc2RHK21GMGlJ?=
 =?utf-8?B?UVllUjV5cHhqVlZWelcyT21UdGVnR2M2STkrMUVEMHN4SllyK1VOSjRUdHQw?=
 =?utf-8?B?aFkzaGp3elI3R2Q3YVVCbXNNM1BYZkpFSjd4LzBtUXl6djBnZ1U4NDJHMk9o?=
 =?utf-8?B?MmlPQk9UMDlsNWh1dms0RDdrYWZGR0RUVmxTYkhIVjFMbFRjWmMwVllFTWpF?=
 =?utf-8?B?enhMMitFWmMvS1owenkzcWFldjlGYlNXWGZoKzRlMituVmdqM3NVSDdOYW1T?=
 =?utf-8?B?Slh2bHdFbk42SVBORDBoT3VvQTVQSWJFODh5UVB1RjNydy9MNHNpU1pWMW5j?=
 =?utf-8?B?MWlyMWJrd1dNV0YxK3dxYVg0YlFqajlzWnp2OVRzUVZVZXZZbzk1V0k5d3oz?=
 =?utf-8?B?ZjhmcjNnUlVwdWQ5MlVXMDQ1K1ZOa2U2VlYwS0w5d1UvTXhKdE9RWjBWTGda?=
 =?utf-8?B?ZjRvbEJPTEZFNUZJN3IzQkhkakdrclFUVnJXalJJcVJNR0l2SE95WnZDREZD?=
 =?utf-8?B?a3pKOVB4N3hMdUtMV1BlZnZsTXpJcSt0Vnh2TkkrS0czbkF3YTd0SW12MmxJ?=
 =?utf-8?B?WUJQd09NQnhjUy9HYW13aGZzQWVKTXhYSjZLSjNqVmxiY1BsdVhQN2dxV1RO?=
 =?utf-8?B?U1pEcjVlcCtDcnZGakJXVHhkOWVjeCtVSzZWeVVORnNBeHNvTVd5NjR1cmlS?=
 =?utf-8?B?MzZZMGVhVll6VEwzejR6MWlKVEU4L0l1Zk0vR2tpSytjdzl6Q3d4dWpXMTN1?=
 =?utf-8?B?UzhmcnNCVGdEaVFITGxEM2F6SmFMMmo4clhaU2VjMlRSMlpZTFFQZHVNYjZk?=
 =?utf-8?B?ejJ0TGRxQWZnaVMwVlRpdDBTcFYyNlJyWk96SVRXNVRtWHg5SWcrRlBvalhn?=
 =?utf-8?B?WDVucWdsWWNVNElpK2c3N3JsZDl4TU5VRTlWS3dsTTgxaVJvZkxIZ2dkVHZM?=
 =?utf-8?B?anVQT0hpSGZwSS9PL1paQVFXVFVtZTY3SlRiU1lhUXBmUEVra0pSVkE4cUMr?=
 =?utf-8?B?QTF0TXBTUVhzclM4VkViVjc4cVhGOGppbVluQjJIOWpPaXlzdEJxQituQWg2?=
 =?utf-8?B?VnRlYmJPL2srMi9IT0dsdERtZW1qd0dreTIxbWFuRnFMTURjOTZZanpNTHVX?=
 =?utf-8?B?VTI3Q1dtRXZvek44ZWhTL1RXUDVzY1ZwQnF0T05RMUQ4Z04vbis4QlpJUDJI?=
 =?utf-8?B?TmdxWEM0OGJPZ2kyMTlTVGVLVkM1WlpFM21zZ2RPQkswOFJtR3VqVUhOUy9l?=
 =?utf-8?B?Sm1rakJYZEFvdGNnc2doYmFDSzdHaUJxMmNEamxROTdXNWFBOCtzdG8zL0tT?=
 =?utf-8?B?ZDJSV29NZWZyNDZnNUsveWxaN0VMMXFlQUUzbHM5R0t5Q093RGtMTThYZ3FF?=
 =?utf-8?B?SytJOFhUMitacm81SnlqTEhjWVhJTGVac0tmNVJLRHl6blE1bk9RRDdrNTFl?=
 =?utf-8?B?ZzdJcFhQZzhkdWJHRTc2SHUraTVMQ3hjcklhSUVIb2dVOTlIUTBBUDlJNm9m?=
 =?utf-8?B?MlI2U1NuRm9wWjFXUFZnSEFCNkIwaHVLMll5clpLSCs4OGJZL1hUaG42ekdF?=
 =?utf-8?B?Snozbkc2YzBRZEthalZ5M2pNbzBlL0xMV25sdjEwcFZpajh0MDZEbFlXYURT?=
 =?utf-8?B?YzhjY0RrcW5zVmd4ZW1ZZHRFNVRIUnVYWlVMRURFZGhOaFBOVStCMzlOWWdW?=
 =?utf-8?Q?cgt0ksZGVyQK3nDD+T?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0e43d1d-b9bd-4c95-4e4f-08df5adf50f7
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:12:09.6275
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BT7k35vyWEJaBfTdRnippcVGasulCEM2CoWbGSnfC/ZzZAsb+kKUqOoebK8iqOs8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6088
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: f8mqax9fehdnpz1cj9qbgs9yi31b3eso
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 285458000C
X-HE-Tag: 1797361934-852861
X-HE-Meta: U2FsdGVkX183tgn71+uwtnJ8U3Sti0D6SQWv99HfUVG+OxPAJWFQqXDrz6EqMUpveS/EBxfK/NTSb4tVnPfRNxgSUsdqYsnn8dQOqOLoLG6PdIXc4d8EgWafnuqzQmW4pED/WfnEUu6y/Nnfr86mVJFK7A0kMjFbhksUt8b6g91KwsnTmjkvX6ddZRZJuua1webLgBVetOg2WUrlx8FanBCACV2rd90wdGcWyLC2bmsfi2hrHCs5/zIoX72h3JR6vlGm7vmx6xzb+MN6ZurjLsdGPPLddYM7L0mb5cS04Qe1WtulA9axZsMh6yfXWDjH5zfs9tUY8x9ZD9hXsHcqxtpAWUYFi2PT1gYNxUkipr6BFa6LOGN1mmImtlmspOFcC83KXNakd0+6PNEEheFKxBu7YjBkqjBhzj5vbj4CQImJ5NW+sNdx79GryKy88hzoE2cSb/wexaZl7BtPowUUcYuDU2qbAE1EsOc+/KfSiQ+VSvJU1iQVSFSSzUZ/LcIc6RHz1UCXe3elONi6o9tbx6Nd1wb0cXguvjYQqCzLOuUUUynf1Lj6e3HPMMIQEsX/CwGKsnGjf26Rs2YWofOD5lmS+Psibopj4OEFr7wmfeeWutJBAKPv92fyb3Y+nbFvn+a/TWKu5vGGXgdfaO71jnCv93ozGrT5SxInOtXPELXaYb969OzdDQGnETgCXiVGBbAbdLIP8/nsG1ebfC6eL2pUG6arHagL+VPBI16eyzzG5pR8fSLdGXrGE9zYPCKtxge+pwWZMtxof5qeXTGz1Pi6tszLscMX2kVXRJNR1xB0/0A4hY2EMTybo/myk4XpDUMzNZni6W0RyBrz+uzM7k0xZcTSdW7X2ftd1igRUDNjY6Av78dCRpOOZSJEa6NPXwnjLKTA0kwjCrwj8shnkUvcUWPPkYqwhlb+/Hoqf4TJKoHcSqubEhbjPVG9uQhIS1OHbVBm6FoM8ISAbIW
 SPLcqZnr
 I45VYLbfiGb0uYqZRzsJFb/KTW3LojhcocksI7lAHt2B4NtIM0Iu5gOOQ5NTqAb/K3yYYBuiygq14umO62C7F8DKaR4K5sLFRVA2qQPSERxCXeA1qX/JIWCOlm3qN0LZtr3iUqJOQRlJOzn0dTgy0d3oal+UOpsWqjr8svpimKcvKIgz3euPDpLAvPxVbcNGLzwfnPYo622AxeW1XeEQBjARAwOKwDU55u1cf7INMHRVhy5fqssr7Ll0+rBM1Y+Usb15Vt51LCrM/APiius/AkSNqgq7QXGbqnqS+SmXGj84556EMIgvbhvAo+Uzd3vRQhD0uzxAeEj9ZNV5Yf/khjzpm1jh3wswbf1Rb658LP3/ueEoIwCqHXmvhPA2stI5RdkXvp9WJ29c2IHLu6Z4eMKAM7Joi+3+vHeo9bltzwr1RPF4SsQ2oSkK5QxpBnqk4ETBRWooMOQxMv0VvjlJKxi4Zo6ymAG+GajEa42K5PbS2FAWidAKD70VmuwelJ/9pfsHyEa4KteSFnnv4hZQtcjKvqa92duj+8sRGtpElkaD6UTHya+VlIff3JDJXFqSGHTtdOdKqvwyiX/VzRKYS4Vt9Lu1Rs9NN0p3B36w29k90CnJr3hrhLYCK1XGampRIsVmJ5huzryM5Dxbay1x6XGPwDKePSzos2f4d27do5MD+tSecQNgtQF5MPMpBxHZiXJ/Vz66loefItzA/D75X/WnRfinEkY0atoMLUxD9XcaDSNk+kqPjdUMklBZUij4eEAWs9c3sH9+djO64kWKK9D1ReTfhwgVP190+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 15, 2026 at 2:00 PM EST, David Hildenbrand (Arm) wrote:
> On 12/15/26 19:58, Zi Yan wrote:
>> On 15 Dec 2026, at 9:50, Chris Mason wrote:
>>=20
>>> The deferred split shrinker oopses if it races with the migration of an
>>> unmapped anonymous THP.
>>>
>>> A THP stays on the deferred split queue when it's isolated, unless
>>> migration manages to split it. If the process races in with an unmap,
>>> migration sees a refcount of 1, and drops the THP without putting it
>>> back on the LRU. A shrinker that grabs the THP in between is left
>>> with the last reference, and splits the THP as if it were on the LRU:
>>>
>>>   migrate_pages_batch()         deferred_split_scan()
>>>     folio_ref_count() =3D=3D 1
>>>                                   folio_try_get()
>>>     list_del(&folio->lru)
>>>     migrate_folio_done()
>>>       folio_put() // 2 -> 1
>>>                                   split_folio()
>>>                                     folio_ref_freeze() // succeeds
>>>                                     lru_add_split_folio()
>>>                                       // oops on poisoned folio->lru
>>>
>>> This race was harmless until commit fea0f0ed65e8 ("mm/huge_memory: move
>>> anon_vma handling into the anon split helper") allowed splitting an
>>> unmapped anonymous THP.
>>>
>>> The fix used here is to test a large folio's refcount by freezing it,
>>> and to take the folio off the deferred split queue while it is frozen.
>>>
>>> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the a=
non split helper")
>>> Signed-off-by: Chris Mason <mason@kernel.org>
>>> ---
>>> This is an AI generated fix for a regression in v7.4-rc1.
>>>
>>> I do have a repro for this one, happy to send if needed.
>>>
>>>  mm/migrate.c | 22 +++++++++++++++++++++-
>>>  1 file changed, 21 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/mm/migrate.c b/mm/migrate.c
>>> index 7841968dd1f52..7a6d2115b1c53 100644
>>> --- a/mm/migrate.c
>>> +++ b/mm/migrate.c
>>> @@ -1829,6 +1829,26 @@ static void migrate_folios_undo_unused(struct li=
st_head *pending_folios,
>>>  	list_splice(pending_folios, from);
>>>  }
>>>
>>> +/*
>>> + * Returns true if we hold the last reference to an isolated folio, an=
d may
>>> + * drop it without putting the folio back on the LRU.
>>> + *
>>> + * A large folio has to leave the deferred split queue for that. Other=
wise
>>> + * deferred_split_scan() could still take a reference, and split the f=
olio as
>>> + * if it were on the LRU.
>>> + */
>>> +static bool folio_unqueue_if_last_ref(struct folio *folio)
>>> +{
>>> +	if (!folio_test_large(folio))
>>> +		return folio_ref_count(folio) =3D=3D 1;
>>> +
>>> +	if (!folio_ref_freeze(folio, 1))
>>> +		return false;
>>> +	folio_unqueue_deferred_split(folio);
>>> +	folio_ref_unfreeze(folio, 1);
>>=20
>> This freeze -> unfreeze -> folio_put() sequence still allows
>> speculative-gets after unfreeze, right?
>>=20
>>> +	return true;
>>> +}
>>> +
>>>  /*
>>>   * migrate_pages_batch() first unmaps folios in the from list as many =
as
>>>   * possible, then move the unmapped folios.
>>> @@ -1943,7 +1963,7 @@ static int migrate_pages_batch(struct list_head *=
from,
>>>  			 * was freed from under us, so just drop our reference.
>>>  			 */
>>>  			if (likely(!page_has_movable_ops(&folio->page)) &&
>>> -			    folio_ref_count(folio) =3D=3D 1) {
>>> +			    folio_unqueue_if_last_ref(folio)) {
>>=20
>> Is it better to freeze here and use __folio_put() on the frozen folio
>> directly? And we will need to handle MR_MEMORY_FAILURE differently.
>
> I was about to comment the same, the freeze -> unfreeze -> put is quite n=
asty.

This is what I come up with after several rounds of disucssion with
LLMs. It keeps MR_MEMORY_FAILURE handling within migrate_folio_done().

diff --git a/mm/migrate.c b/mm/migrate.c
index da41c092b19ae..14a888d2c96b3 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1252,15 +1252,22 @@ static void migrate_folio_undo_dst(struct folio *ds=
t, bool locked,
=20
 /* Cleanup src folio upon migration success */
 static void migrate_folio_done(struct folio *src,
-			       enum migrate_reason reason)
+			       enum migrate_reason reason, bool frozen)
 {
 	if (likely(!page_has_movable_ops(&src->page)) && reason !=3D MR_DEMOTION)
 		mod_node_page_state(folio_pgdat(src), NR_ISOLATED_ANON +
 				    folio_is_file_lru(src), -folio_nr_pages(src));
=20
-	if (reason !=3D MR_MEMORY_FAILURE)
+	if (reason !=3D MR_MEMORY_FAILURE) {
 		/* We release the page in page_handle_poison. */
-		folio_put(src);
+		if (frozen)
+			__folio_put(src);
+		else
+			folio_put(src);
+	} else if (frozen) {
+		folio_unqueue_deferred_split(src);
+		folio_ref_unfreeze(src, 1);
+	}
 }
=20
 static bool migrate_try_lock_folio(struct folio *folio, enum migrate_mode =
mode)
@@ -1485,7 +1492,7 @@ static int migrate_folio_move(free_folio_t put_new_fo=
lio, unsigned long private,
 	if (anon_vma)
 		put_anon_vma(anon_vma);
 	folio_unlock(src);
-	migrate_folio_done(src, reason);
+	migrate_folio_done(src, reason, false);
=20
 	return rc;
 out:
@@ -1973,14 +1980,20 @@ static int migrate_pages_batch(struct list_head *fr=
om,
=20
 			/*
 			 * If we are holding the last folio reference, the folio
-			 * was freed from under us, so just drop our reference.
+			 * was freed from under us, so freeze it and free it
+			 * directly instead of putting it back on the LRU.
+			 * Freezing prevents a concurrent speculative getter
+			 * (such as deferred_split_scan()) from being left with
+			 * the last reference to an off-LRU folio with a
+			 * poisoned ->lru list.
 			 */
 			if (likely(!page_has_movable_ops(&folio->page)) &&
-			    folio_ref_count(folio) =3D=3D 1) {
+			    folio_ref_count(folio) =3D=3D 1 &&
+			    folio_ref_freeze(folio, 1)) {
 				folio_clear_active(folio);
 				folio_clear_unevictable(folio);
 				list_del(&folio->lru);
-				migrate_folio_done(folio, reason);
+				migrate_folio_done(folio, reason, true);
 				stats->nr_succeeded +=3D nr_pages;
 				stats->nr_thp_succeeded +=3D is_thp;
 				continue;
--=20
2.53.0



--=20
Best Regards,
Yan, Zi


