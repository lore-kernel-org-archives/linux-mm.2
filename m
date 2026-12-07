Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9D25606A336
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e6/V6lZO
Received: by kanga.kvack.org (Postfix)
	id 8B9B76B05B1; Mon,  7 Dec 2026 16:38:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86AB36B05B2; Mon,  7 Dec 2026 16:38:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7331A6B05B3; Mon,  7 Dec 2026 16:38:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3F3156B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:38:46 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 98CD3120AE9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:45 +0000 (UTC)
X-FDA: 85518501810.02.B2D3769
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011038.outbound.protection.outlook.com [52.101.57.38])
	by imf20.hostedemail.com (Postfix) with ESMTP id B96FF1C0008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:42 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="e6/V6lZO";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.38 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796679523;
	b=y7EZClkyBhbx8i1MZaRp00lNboUIz+KZLBchD+lKPfsn5eaIZywAOELb+bis+mS+L/fIiU
	8MYlrfNw2OGkBg8dMqUB9ruNXkIm/vLLzRezxVjHfr/+/VvF+ETUrdo2XtsDEuTBlDpuev
	VA3nAGJg98WGG2qajkPdh+x3367tQNg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679523;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0IwAeclPGtJLgt6/h8Ou8CaHSyZ5RQVlEY1MNAyn7js=;
	b=owMGjXMqrgWdXnG+Is42QBhUUq/gENWpuDujrUbU0mNOrSsiofpwLy8eiAvEuit1oVjeJn
	dHzCDauM4d9EOiwsNwz7Llug4atV6c3mrEV+n2y32drvRT1Q+LJfNJheoRJjYwEsTGSs8u
	F3fXxbEefXh5Mm02nKoEE+S3HltE8g0=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="e6/V6lZO";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.38 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EDgZ6Jdx3XEHx2pskBPg+ALqK56tIQgsp8XN9tvBr3PpgA3dVLDyurCtbROTvXS+9uphqZWomYParHpBYJxWekTvq2Hx03TNvUHRImiV0mK1DAVosWw8WFKiEkz1gzXbUZQ1IPADXQfYqaudeY2UUVaFA7zP55eTYIsVNoGqd8basAls+x3Dys0PSUs5RyWi/HWH31oPTnAC5GyemWKSOdFn7cKYAi9O+AAFlDgDwmSKDFjqHrBysXFfy7bye5ypsatww6Dkd7pLGPM2REJJSWyMJQUIPPo43nqayjauls8YCrI1/fzUyW+Ej6zvq+dHD3/I3nkoX7muZH4HNk6FEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0IwAeclPGtJLgt6/h8Ou8CaHSyZ5RQVlEY1MNAyn7js=;
 b=GyMw1e1EN2jCNrJkSwDEc3XsJsc9S+dHcT3yKhv6o5MfiBZHSEkizlqBApDY9ljyW+lvFiYDitXzjitkHrF/75/WNKR6walInfCJ4lbctZG0m05/SAcJ5doFijQbVoLwsqV86qsgNRhamf1JFoZ9mCm5N1F1nFtgGlMycEJ+soxljfvlEQd797mI6Z/7BAyEYy9kZq97K5w5hjgBV2nQH8L6oQEUq02qdH619SgUyZPL5dFFCED0mLYZ97oG0yWl+diVCbYy85U5ZVVSvGZljKbIpDaEW63NZAfi1kdoLFRJNDw4wlJU2ZUIbmWt53sGkzWh0ywn/afRUJkygBl8Tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0IwAeclPGtJLgt6/h8Ou8CaHSyZ5RQVlEY1MNAyn7js=;
 b=e6/V6lZOzixH1oSdMMbLHrrbtXCXHyTD3B94bXGM8b5/PwkjqVm4KHjTRUG0anPLJWs5//3x5Yjxfe2VvmJkE7POSghUR3sfEaOBHp4Rzr2CunhczKbWY3CLXiY6JwTH3K7CU2P+4tm0cX1STro1oJ7d1ftq1FP8xLTeSg4veSYD6TevPfLyGpfYnVJxM9l7nfaLYNzZ3CoE3O2YAVwstf457GtcA61Xzgi6kWhBYsZRAgGTT1ow6KrP3vzW3EbXFgyiumKAUBjN6oxcl0XHov2aQ/wOQYB4Wcu3HwKJXahxhzeZUS7CsBkjs+xjXg+56gKG6YYnf2sLH4M4hdlyhA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:29 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:29 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Mon, 07 Dec 2026 16:38:02 -0500
Subject: [PATCH v3 01/10] mm/migrate: do not clear device private entry in
 set_pmd_migration_entry()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-anon_vma_uaf_fix-v3-1-1f2bc85c5583@nvidia.com>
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
 Balbir Singh <balbirs@nvidia.com>, Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BL1PR13CA0246.namprd13.prod.outlook.com
 (2603:10b6:208:2ba::11) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d4925a6-df94-42d2-c09a-08df54aa6ebd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261021123027099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EUbZn/FbHKK9DsaXcz/+vskKLxoSSkI1uoBY5HU1IFqNe9z3RCEZ0+YhoyPeLPKQNhIrDMM/+xFJ5UzkldF6SZrtHjGRVcb194N0JlrxZkI7Za7yR4c/Y/Id3lETcmSaylcZ836WSH3Zf6ym66zvnEYzhfAcwJ1F9LZuu0vLFRvfptX8nU2PjobRjSg1vdNXE4nEeLOHm0DYcpDOdPQch/U9sMHY/2LD+aotp5vk3qy4yqIQo74VYI8NJfmWLHPGDRBFk+yUoi6GI7V8KbPUMtplPz7ePg9ZpJqnvE9p9eAepIqV2f5xMHYDPT+3bR1PBasA7cSMf9boNQ6wnRdFfNU7ROaPWmyDqkYK3zAkZvJcb2SlmXDLujMaYA+csR69UnNf3MF6NIt5RSHZqGuG1lwP/HAcOzK50EabdD6Gwyns5bpAcpqU3xvXCeiMctBcDXIxWAuo6Ug2IxJQDIwrbBg9coOjDOIuZhQtL/pSNMZbGebeEinUQ5B/b59zvh3Bj+biM1kFgwv60Jw8QqcWfumm8sXaF/T2c2Ug555FtV71MJx9ebmDdJ2Z8fBPN9tiNTAjtQTwH2vmZh9f4fnflXGJLDNM2bY9ZdjSyZBN366oIaZtifX2yaklfL/d3GKlWz1YKq6Z1Jy73AYanrbF3Ktbnkn276Pom5Pi+UKjQ7jM/ZNE74moJJVjln3ToG4fhpBNvQ3GNm0J3GAEAgWJFA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U3RzWVNrRXJXZ1BrVDNmTnFYbnROM1RPdHF2bGh5TElqb3k1TXUrWk0wMzFL?=
 =?utf-8?B?MGxuU3NrdU1ZZk5GZ1lIYlBhQzJwY3FQNmJUa0RRZ1VqcWdTaExkaVVOb2Y0?=
 =?utf-8?B?N3ZsZlRFSFFHVEUvU0s2YlBNTTA5SVVYa1F1ZkJqRGRCbER4TnlMSkRrWFJ2?=
 =?utf-8?B?ZHF3eEZWZGlhNXBVbUV3WVhQUGJwa0t5dmdyeGxSS21SRG9rTHlJSU41ZHM3?=
 =?utf-8?B?UEs0TWhFUEJFQWpiNVpTMlhGSk1IekJIcGcrUkVGeHlIdUtKN01LeGhXTEhy?=
 =?utf-8?B?c0p0NkdsaVF2YjJZeXp4MWQ0ZklDMnRQQWl1eEZHclhhT0lTd0lEZytjeFBN?=
 =?utf-8?B?SjlUM282YUkwckZ4T1dTUjJ4Q1hCeFZqMFYvd1NBWlpkWnhERDhkU2ZscGxr?=
 =?utf-8?B?L1hjcHp3U05IL2xpRzRmYlJEUUFWdHZ1Sk94d3BlQTVMdDBTQ2ZCOGl3SWFM?=
 =?utf-8?B?d1FHVTVoVW5Udmtvb0UzYVh5UjVUU0s2T284NjY0QWwxTEc2Q0kwdVJKZENJ?=
 =?utf-8?B?engwMnNaQWRJaG9MYUFqODlzMDU2OS9qUGZLR3ZRdi84VnQzTy9aYVYyZy9w?=
 =?utf-8?B?VDR0UDJtbWpqUEpBQmp5aVBNMjRSZHVPMTFrMnRKVVh2eGZDanJNVUQ4Skow?=
 =?utf-8?B?NTFOMFhKRXE2WnRhaG55YjBDOUV4aitHcDFJRW9sVlg5RWkvaXlOOUlwdUtD?=
 =?utf-8?B?YnVYMzczaDZaWG9UMXY2Q1Y1NHNCdlduRDg2YkJFdkhZZXVFd0Yvd3g5Y212?=
 =?utf-8?B?UEZrajZKMkZWd2dzWmFVcGJ0ZVZtWFlQNzNvOVdxNmF4dVhZWmVjZURUOXZC?=
 =?utf-8?B?WTFjdkpVZ1RVeUpPN05MOS9ZSzZnaDQrQlpwSlUzZFNuanBnNzN4ak5EMmlP?=
 =?utf-8?B?RnhBUjV4MHhGNTY0bStPcng0Ym1nbTVDa0RrZkVBUW1KTlFKVTlEVEdoc3ZQ?=
 =?utf-8?B?dlIvMlQ2ajR6ZjVLSU1DSHZ6Z1Jjb1ZOUS93dDlIbHNBV2FyM1VEd3FhaGl5?=
 =?utf-8?B?U1hkUVBpRjFZM3dNQS80a0FOYXVnWHBJK21wR3htNUxEYi9HZmo4U3gzOGpR?=
 =?utf-8?B?b1dTdWpWbmtQNExPM3VTRVptb3JHbEdtRW9rQzBqNy9VTlEzUG5lVHhYS1NC?=
 =?utf-8?B?QmovZURSaVdqVk5aSHpRekUwT3gxWFpuWEVlVHpRSXQvRjF4azNmUk9RTTBE?=
 =?utf-8?B?Z1lIN1Z2TUxmZWdpWXlFQlp4bnZQanFUNVdmbzJ1d1lSZnFDeGJRM05UbUho?=
 =?utf-8?B?bkFZaTFNL2tQMjdOTW9UTWFSWmVXNUZ6TzMvbElxSDVTT0pkUjV3YTdaamNo?=
 =?utf-8?B?L3ZaT3ZvQmI3VDFZZmZYQmpoQk9OaDFYUG9NUmhsbk9tcExKOUdRcUhoRlBZ?=
 =?utf-8?B?M0V1MjdNRkVlZmpOaGZaemY4dEROdGNVTkxydWFla1JYaVczVnFHcXhPTjdq?=
 =?utf-8?B?Um9HbVptQU8xbXBwZVNaaGRROGRDcTg0dk1HdGRIaTlOaE9ZS2lVTklOeEgz?=
 =?utf-8?B?am0xRkthSlpRK3dvcGszd3drWldZYlRZZlo4WWNSdzMvd0p5dGFRUWFYM1RB?=
 =?utf-8?B?SDB4NHIzMHNFaFQ3dlRRelRQZWpzTXRZZHowRnh6YXh0L3F5WGkxM2NvRkJP?=
 =?utf-8?B?ckxkNnI5dkRQLzYvV2NpUE1qNnhsd0pzd0pPWERYaWF2UjFTdUN1bUV0cU1k?=
 =?utf-8?B?cFJMY0pRbXFzOVVNRCtJQ3NnVlFaWXcwbk8zdnZ3T3VncDdIK29sMjRlUE5T?=
 =?utf-8?B?cG5jK3Q0SGNDWXJodERpUHVSMEpHSUdLNUdFRlN2Z3VBRmJqSzd3WUZxdU0w?=
 =?utf-8?B?MEp2VjQ4aUNKWDlmNWcrbFlVeTUzaGFmc2toendkcHVndFpJenZORWtidEM4?=
 =?utf-8?B?ejRxbWVqUllnSzRzL3BOWFcvZkV6Nm1OQytPZXE4d25vb1ArMUpCemJoRmxl?=
 =?utf-8?B?OUVrWm9HenBjWUVCcmlha2c1MFdTVmFQZFR4R1NrVTIzVXQ5RGtnRWpvZGpX?=
 =?utf-8?B?Tnc2c05XN0MvTWtGZDlZblg4eFhwWVM0RDQ5ckxIc004cVQwbjFmS2t2alM3?=
 =?utf-8?B?WVpwSTk4ZVkreEVBUndCdExlMHVYMDBJY3ZhcGN4czY5bncxaWo0NXAzS1Jy?=
 =?utf-8?B?YUZmYThrbzMxNTN3eU5qTmhTUG04c2hOZUtBTzF1WTNrYXF2d3BpQkE3RVly?=
 =?utf-8?B?MmlGcUhmSjliUUpod3pCVDcyQ1BmTXVNYTIzbDlXTUpRdkNjeGswcXZKY0lH?=
 =?utf-8?B?NmpqbHZBc2hBNTJOKysrU2kwVzl2d0NJZ1J5QkY2ZGVvUW10VmtUZm9ybStL?=
 =?utf-8?Q?SicRZ9f/L7amD69hJQ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d4925a6-df94-42d2-c09a-08df54aa6ebd
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:28.9867
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S+JRF7CdCd6RhDIhTFSyoLPRgYCKF8BPr2UqTnyEp7g3y0nPlnjPrERBQ7P/03mM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844
X-Stat-Signature: ioiuwbgitze6iufhmhus57qqgjm313tc
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B96FF1C0008
X-HE-Tag: 1796679522-483212
X-HE-Meta: U2FsdGVkX181NDaRLVf9jD3OWVFCw/4GMT3/TOVefYczHyxwqLBlxAn2jmSnN3dWl7onT+7/K7dftQHiPBHhYXukwW+q1XyH/F+2OpBlhgzu+Hd65FwK1FZG1Hd62KzpORTHgrKBD/w+14qfIFkIQ3SjdytBWTwVqElPv//bMjL3YQBqPqAKwA1+b9fv2JcwKA7UGwjcDa3feI8Uh5W0YxSXygHNm75/WwQwfzCe8OAp98/9cNISYXeDNI7taSNY0L+xupe4/Us7nahgdtSmgcbEeWjlOIdF252FzxZTfdeup95uY0LnXixI6/OMiERsi/5dU5LMDxNAu8dXzbkfa4FcpIWiSXoF8op2qgm9NNfYeNLNFqBhbCBm3xnusTBZPqBdIPwoO36pEtpQ4WOaK1YsL/0+CpKeMgHDiqkLqsIoph2Q/b4uLZ8UBSln4IVrOUVDf1i7cM5A9JIsP6MJJGWn8HZJ3Ee6UztAIWapKiaiIo3n6Snr+XA/2xmIHKg955cTPyug+OzgBqSVKD7UGmQxEyIPzUhx9ZRvEZN4RjzenQ0lgQrFevfB960IsBAA2QLkisCkGQTzQNXLuzy5YYuq0dTsuBrZGNbegyPoQvgHZiWKdIb6YO0HKD8/ZKiqrNWGcgGnAWRCHiLhwLGExsBAvey3aLOIfqmG4hjgBM52Y1F3Y2jLF5vktTCWKVgh15Xt7rhnAOYgfrY94E5Xg0p5SKWtqbYspQUhMsWwVCyeec91BtRZ+MDAlsUU/am+lN+gLyfKEcD6mqAgfSsGtiynffb1oSME349aqHZe3O15TZiypougHxcvsRSetmRg1azjMtyX7oNVTgpKyC3YiV/rhYil2TYLbi1Zb1Ca7XTvyKpR1OdAQWVA8Lcu2/baM3jV3CWBVyz10E12JsjniYj6M0UPCb2WDZm+6yPdkFyALDZ8RVPG3oR9vRQhGQj6vhud1IgLXy79c3XWgzM
 K5Jiq0Wv
 vs7e5gXSxTSazLDcF7JpAmRUxUgx/iZ+hfGpgLYLgfZeUEVtJiDrJ/dwJrsuYx72CGGuiP0yANcmSi65uxucx06TYvziZZGwhjrFUYLkUcMntQ9fwpuhNmdWLAXHMt8SF0ek/UjOPR1c1BjE4kmk/w+W5RvINwGps5ZnvW/x75L5CJJsCLtWLrj58nk8rI+8quWEnYuGpyw63pAwqUgicjJWzBDR0A3RZWNYm0Z6pgniibluIATrdfK9YTzxabhQdDH9DFkKDfJmA7rTONWNg9UzsYyBHHqw24AyfiqNyITWr3st2WVoilAY2ENzUWkenP7Zc+Wx78o6aXY5LFZkRCAO5GiJjL7BHq4tfiS3fkV1/7W0T/imjgDFGep39pLAGvKCMe6WW9IAe1DMFV6b5h1ODKcuSjy4pn2aSCSX6B2NMAziAhaW2Xe3iZrp5+Sby4CRcRxJwX46j2mcJ7snJY1DNER1Ue44PZ4uMtW+0wU3MZHcQzC8XrM0WSTJdghY45MrBKfWLl1ySv5VzSlhvYzH4BR3iKNprv3RloZ+A3xYpknaNsfLcKOOFGOCGUkvIKI16k1/YWBeu5095TZHmtItei41HhrRQTuS/Wetur4hVp3J76qqJ+n4YhdiA8884XAUMRfInkdS2qsI8jKFQmmxlguAO6BPu7teIYfEouku1svSUNWJ9/mP37GCBGGNTjdQzRYoPtROVh+l/yNCkt0JU7VVPXDPCs40aHUu9UFFIbMAhjh+KZZyetM7fCunxe9LYUe2eU5LCheaORo+1ruUi29Z2PGzHoHkJrvGFeDyhzww4gWR6MqSqtP2MWKD96cxuUYqZu5pKZKJXt4XTzSoV+1GAVVlr1b7OQJuf2ubk3QoszYisp6dSJ/rVethhE2eC0NCG01MomnMQh4qsKdX5lpjgKYYrJxKnoKSpJ3hT+UduFvMTSXL2Z/T/LuQH2gT9MszouR6iPPHHdHDkz/kHw7zs
 U6LP2mIC
 RFSpN09fSlY/4g0BdYh1AoChkb4TJr4SbHvvMfffOJKoD7qVjoulJMpfcUYVEAcasm9sMtHloV8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A device private entry is never followed by GUP-fast, so there is no need
to clear the entry to avoid it. Furthermore, clearing the entry creates a
none PMD and a concurrent zap or mremap skips it. set_pmd_migration_entry()
might not hold a VMA lock nor a mmap lock. As a result:

1. When racing with munmap(), a "bad pmd" can appear, deposited page table
   can be lost, and RSS stats can be off.
2. When racing with mremap(), the PMD is not moved, so the new address
   faults and sees zeros instead of the original data.

Fix it by not clearing device private entry.

Fixes: 65edfda6f3f2e ("mm/rmap: extend rmap and migration support device-private entries")
Cc: stable@vger.kernel.org
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Signed-off-by: Zi Yan <ziy@nvidia.com>
---
 mm/huge_memory.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 6305b4e2a6b68..91f3c7e7a044a 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -5223,7 +5223,12 @@ int set_pmd_migration_entry(struct page_vma_mapped_walk *pvmw,
 	} else {
 		softleaf_t old_entry;
 
-		pmdval = pmdp_huge_get_and_clear(vma->vm_mm, address, pvmw->pmd);
+		/*
+		 * The device private entry stays as is since GUP-fast
+		 * never follows it and folio_try_share_anon_rmap_pmd()
+		 * below never fails for it.
+		 */
+		pmdval = pmdp_get(pvmw->pmd);
 		old_entry = softleaf_from_pmd(pmdval);
 
 		writable = softleaf_is_device_private_write(old_entry);

-- 
2.53.0


