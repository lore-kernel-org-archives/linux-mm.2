Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0144F60A3825
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WFKuWuWF
Received: by kanga.kvack.org (Postfix)
	id 73A926B05BA; Thu,  3 Dec 2026 23:18:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 712336B05BB; Thu,  3 Dec 2026 23:18:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B2D26B05BD; Thu,  3 Dec 2026 23:18:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C80136B05BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:18:38 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2FEC51C2867
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:38 +0000 (UTC)
X-FDA: 85504994316.02.58688A2
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012036.outbound.protection.outlook.com [40.93.195.36])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5655B20009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:35 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=WFKuWuWF;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf03.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796357915;
	b=s0dDAoLWZjJLmv8zhqtUQHXsaaqaksXGL+0b6yK7cw0Hio/bfUSgF1Rs0kw4HYUfdyVDST
	TCpDszxlUsbtT54hUC8u2lNbLcMlt539TnKyZ+BM5DH2jk9tYWKqZ+bGlHYFFw8Ow+vrY1
	RfHVZXGVoi9krGEvvrb4kJB2eR8+kfY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796357915;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q/Qq85f3TN0zB26Oo1W7VkRU+6JyPmIg/iDQ9MbrxDs=;
	b=uxzStklZgAvdPIkmonAQM/QqOJ8cti70UcJcmJmOBJ+q1veyxOLdnHUEcdCUEd1UcqRb5I
	gmKRnTqxvIflz5L0GojxvDWHQEcjQWnzPzY9AWyHXvNyZuSRPHveyvLLebeYJ+jKpteGmS
	ejZiGMCTuteATI8oPRkPuCu2iods3sk=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=WFKuWuWF;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf03.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gFonFwnAChRujxcduS3CIp9uA6mSx1pXDsn3uIUhySSLj+Y20LS1BSvX2j3Sq+VRY8VnZvTCfuHLx0izjwvlMwytX6kdhV0lULVBLKExFSvE2kyNdLY+vLF6AZY6MaL1nDV//yH+5bryZK7gsKU/lkdLOrb2+lf9gqtvVlLqirCzWqtgk9tnmC7GlJ2QM3nkEkcAkHqzwrK/Ocy4KzzldwJIDLt9pfTaO7eYJIXFDszwuoqy5R4z1F3PSFPB+/rHD8f8S1K4bN//r4bOiuhOSEpC2YPGjKA42U1P/a3j+eKUBFXnYeXP/thNNGCM16AFPBpDE/oBb0Bds8boSGfgSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q/Qq85f3TN0zB26Oo1W7VkRU+6JyPmIg/iDQ9MbrxDs=;
 b=t8fYr7YmdAuyjigt8TDdHrwTYsir1EaVaarNEbsc/BIj8IW1MB1kKTSE18crn0Hv+LxnoQLmPrpjSgfgxzHMsoaGJ9ZSeYjaVhx/oc8MNEGqzHH/HDOWm0t5s6A6jLL7KgetE1ZR/0ZcHKfrApnfKO1iOgU8bnggt28npGee9vOYBUPdfu8AaHwKRpFgmS00Ba8Z5Lbe/hEnXafkcvohy21XmDNugSE4McZg96SLH050/i+AXsUn08aUSTdG9YXFK8WWkNv0sdaBcbiVkV546epRWx7ypyiEHHwhJbIuLkVwehoVjCO6Budz7AjBG9uJTeEtDk3lbXc5nhs0TsgoAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q/Qq85f3TN0zB26Oo1W7VkRU+6JyPmIg/iDQ9MbrxDs=;
 b=WFKuWuWFQFOWwISDRgPfzMRt7l3tiVWtUhOhIWAUf0o609EOW7qsDAYAhdPuwYQs9O68V3mqcBAWFJMIeFFGGkx2FcZM9sbkzNccRUvqLUF4lt7sVBJfuFjOM4fOSqaiTq4VSRfnbqAx28Bn5YKGU3oNiLUM6siUUQQFydObG2gVCuId3nYOSzO2GDLkraXIRics33Uvotd1k9WEDhJTQ1cU1tOQiqPr14rTzt/brcxdagdXx7gH8ISOd/ylkGMKi1JCF0XmTkiTrvtsJ/cfDrW4+IgPKRrLFwRIxnY7oG/qcDqFg+wEZyOz0RdgONp+OEkPWQAW+bxXTYDQvUDicQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:24 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:24 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:56 -0500
Subject: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at PMD
 level
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BL1P221CA0037.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:208:5b5::12) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: 2aab80fb-1720-4365-42ee-08df51bda395
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	3ehl/BbmWH0p3+GtILrZtsFah5yD4WdPAweQIwxjLChUCdqDmvApaa9rMn71uEzpBqWrjUPS6C1hmsdDWByxZxsAEQpsSPcvWbEH8yO8mVSFi6RAQqaP5M2ZmwxPOIFaQbnzGKgpG/eSLMldF+pBeWJX0K/M6gdt7BrQi82efomJPrQ7K5XlvvlqBGbUMtHPyseKlpmR/X0phzOWQTz/TvHPXBQhqXx72NqpqIPOkeJWjmJ4Mv5dMuqYPOd3r7DiyhpsEZW2xQ/ZKAqsd5cS6yrVdb+x6BBRnDewFyrpPeGkuDwECwaC/4A1CUb/x3OWZnzsxZy1O3k/veft9xUDSDK27YDm0wuJ1cceQMb/OvsJA75PG1XKiHR3D1urPQR+2iti2B3x/Tmb39ReeFpMUZx0esMoZWkrApwJpbILYHPCnuSZAIbzfg4GdCDha/v8yr/AHMIsjSlWn6zExKlnlghbi5bfN6zYQjpcWgm9NWDFyKTHY7RGqQar0Pt61mKHBicoyt61iuAqlS+F39NGcyGKfnaKPj1yZkNKSZ01vVArZNWungLm+v06R+30MJpgbR0eESmYmFLLzMg02p81Sk3rp/UnmVrbXQzcaJMjghsGBCNLoJgkj52JfKHX83OQTcFspURupXXzAVhPV6W63DFmxkXHDpihGTPrqxCeQBAPB48wHhtWfZPztvcgO20gAyS0YoELFx3G76bQTeprgA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OGpqVktadms5SXEyVGRNMnJUVTcvaXdVem0wdENCREtMVkZ3UituS2F1ZnQ1?=
 =?utf-8?B?bzdQZVJsTStkSUhEY3Z3L01UUVdzTVZPbVFQM0dSK1NJTDdtOW9wK2FwM1JT?=
 =?utf-8?B?NWZkaHUvWG92RjVUNlZDMU81Mm8wU1NBQithVXorUHFmN2RDSHpPa3lQbHFv?=
 =?utf-8?B?SmlyN1oxMGRZS3NaOWF3VWFpdVA5eWYwZmpWSGZUODRoOWZPVGV2eC91MFB2?=
 =?utf-8?B?dGNuRm5HMkhOUUVmZ3Y1aTlxTmtxdGQvOXkwSmN5U2x3TCtaeHYyTmhEWHkz?=
 =?utf-8?B?REd1TVhOclVtaWZycm5Wek41bnV2b0xDbTN5eU8rRmc2R0sxaUhwRTZ0NDFh?=
 =?utf-8?B?TUlCTm82ZWRGNG1TVkxPc1BzcGhreDlwZUoxamZtOWVpQWRwSmxvUE9FK1dr?=
 =?utf-8?B?UHR4ZXQxVWJ4dGZqVlM1KzlkY2RXRFhIT2paV3dvc3MwNGN2R2VrdDlGOHR4?=
 =?utf-8?B?aCtpSDczcnJJZml4c2ZHcVhoR3dNcnFza1MvTlZzUmUwTHkxdSsvQXdsOTZn?=
 =?utf-8?B?YllMWmF1em5rWElNeENGdGs0ejNhS1hZMHRzQkpTOWx4ZEVucTRCeWlVV0dy?=
 =?utf-8?B?VjJ0enFaMTFHU0V5N2t0RWkyT2haTDlCR0hDRCtlYjhUVjBXeFNrTzBCNHJL?=
 =?utf-8?B?UW1ad0ZFOENXbm5BU0owLzV6bjlFa3BnYUF0cjRoSUl3TTdlalVhaE5HVGJ2?=
 =?utf-8?B?bXlqelJlczlDZEZBeVJrdjBMaEtkaTBVWkwzOUU0N3dHVFFWdkFGTzZ3NHVZ?=
 =?utf-8?B?WEJiNVkxVXhFUmZ0ay8xbks5MDNMOU9BZFNtT0xyQjlaVXVNSjhoczNwUmV1?=
 =?utf-8?B?aWZDWEc3QWJSK3JadU4yQVBBa3IveHFScE9sZEhlbVR3dzBpL1Jlb0JTb1FB?=
 =?utf-8?B?M05MMHU2SkIxUDZpTHNoZ2twYkNQZGFRTCt3Y1FpdzFobnR3cWVZNHAxeDcz?=
 =?utf-8?B?OFg2V0VsNXZjL0FTQXcrRko4dlcxaUdLQnJCVnIyTURQaDAyb2NpODNiSFFP?=
 =?utf-8?B?ZHpRTHdFdEJLMHdUQ3lUMjV6TVN6U0NlVXVyTFBNdWtrZnVpMGxVUXFoWHZa?=
 =?utf-8?B?NGRwSFZqSTg5Y1VIWmNyS3lJellqanI3akJBZXFpbTIvMXhLRmJGcmFaUi9O?=
 =?utf-8?B?UFAzeGg1WkcvZU5GcndqWkZZc0JJWWp5Z2lmVzNsVWx1Z1llNzdrcklrZ29N?=
 =?utf-8?B?OEVLRzhYVVV2aG1CUmt2WjRmM3ozbmpONmM1dklxMUt4WTcrNTcwZ3M5amdW?=
 =?utf-8?B?U2tLK0tDOEFqdUdZWm01d2t6ajVKQlB2MEFMbStLT3NNS1BjUlNCM2I5RlNk?=
 =?utf-8?B?MCtNaVRQczBwY2sxWThXOHFiTHpabmxBTlk0WUFpc3NxYjNrU2xoNlU4eFdu?=
 =?utf-8?B?dUZGVFNhMXdTa3hZRTF2ajMyNWpiTlozRHBlUzRJNXhibjhoQzQ5Q2N1RThH?=
 =?utf-8?B?NmtySmRCS29hREF5V3BmRmRDeEVyMVY3YVhRRVpBT3E2UkVBNGt6MktGajE2?=
 =?utf-8?B?WmdNcUtlMGpQckF3bDZ1NTBNS2YvY25ZVWlwbTk3NEh3K3JVMFdvMWxpcTlW?=
 =?utf-8?B?d3F5dzJOVUFKREdtOG9EbmpSQi8yTE9sSU83MlZqRS9pMUhIaGJjd1Rsblhm?=
 =?utf-8?B?VVFXSlQwUVNJTVNoWXFyYjRvcnFsQzVBeFd0SndtSnBYcFBUcnBoUVdqS21k?=
 =?utf-8?B?cWcyY3dqczlCMG5hRktNQ1hNbEdHMnNLV1JsdEpoRWdIR0tzMkJPZnk1ck5R?=
 =?utf-8?B?eVJDVkJxV1Z5VStNZE03TENPTXRlQ0NmeHJMY3V6M0FWQzRoc2ZiZzB4MW5y?=
 =?utf-8?B?c2ovZk5kMVN5NGdQNmFFYVRXMEsxcWEwNnNaVUVjUU80VnJ5WHIyTDUrUmxD?=
 =?utf-8?B?cFNtbVdJdk1zb2ErdU5UQmVXNWhhdTFrT1g1R1AyNjdIK3FEY09CYzNkd0FP?=
 =?utf-8?B?NFFSMnRqSlBmd3R1NjMxeC8vY0V2K3RCMjltM0ZoOFN3ZEFURU56NkZXZG81?=
 =?utf-8?B?eUVzMCthNjcxZmVhTlJtenE4ZGI3UjNnYmVlNTB6TEtVRHdsMzZnRWd0eHFx?=
 =?utf-8?B?b3k1SDcyd0ZqSVJVSDVoSHZ4QkVpN2FMS1paOEc3RzAwNmVWM3RvNTdPc0Nm?=
 =?utf-8?B?TTcvaEc4WWE0K1NxNDNMZ3dabmhsZFdhT1JWV2dXVFZDOHdSenE3aUdBNUtu?=
 =?utf-8?B?SG9FdTVKdzNHd0JydkJhVFVDc2tOanRmQ1FKSVc3SXJ3NndYZVhxaFozaE9Q?=
 =?utf-8?B?aHM3cm9ZVFdFdzQ3SENwTTN2b3FQSHVDY012TVlORFg0UXRJdzg2TlJpcHBK?=
 =?utf-8?Q?k6w6k/UmpVBJ94DM9y?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2aab80fb-1720-4365-42ee-08df51bda395
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:24.6081
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ENWFbX4YNo35/hB+/wAcccOJUZVYz9JSVZgBio8e6Kh2QxDaZS6N05DbTYcjg8wM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5655B20009
X-Stat-Signature: j1hgpe937omgy38zrxirfig53q4688m1
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796357915-883582
X-HE-Meta: U2FsdGVkX19vWmXgTbM5Dp6T2OckIdo2fqMZOg8TBAO6QPsGPbWeySetWXIsSEr/5gNuhy58cZ5oEaI9IqZBS9RgAJ9tw6eApfsUHfA4da4DpKfr4Imyd/Qn3hOTWarFzztm2D31uVrfrc1uATzq0jeh/rKgjeNZ36PpanP7ntpIl03f/PzIEwjTTmi4qxrqbfMdNxINp+qavwoOVF5KHvfRguTp+c1M0ulp+ex+xiw8rOlH6qbUCvleNZeo7Ak0kpcZRsXY7O9NS1tEivtJ9pqE3ZQP6XEJzOsyW85wFz22jv5iV29L+BWrqrqAiTil/jWBYEZZGwxzVnWeZ/5UJHpYbTPSh9C9+q5g0cv71r1Ldx7qH84Qq48r42CTOXNvKK0MvU+T2wllbVZ6RqNktKPsXhe/8S7Zq7iVruKuWrSLIkHBRCM5iQz5c6+zZk4XoKjT3hBsgLYyIUITsBh0/07kwzlMT6HTy8H8DUb57LqFUfovJBHR0N2Y6qfhIx5VL4jlpQvszzQvpu7doBqIlRYhzYjavwuxbHDHjzrgVI5vjmcXYyBqTtbwjRkMEQeOmUytPwzJNpX1EJgcpTT+vf2OaLZQUGjdXtWjOwdNwfM8NqmS9e2XdvPJ9JOtYrQT4BaVR9SXftmBEPqaIhekbNLSnwaZiCATXRTgIqU774A2CR0jicwGG3VBCbK8NOYWait/gUkpe/eI1ORrXzSIwj0v//khN9tFuMiqyJPIBJsJzaFj2tZglPl6efS4JuYTjUehehW7eYvb/sriOKuQljsZ0d4V8D8Pt1KaunVTSXb3iVyFYKsl5sqM/fMssn3NR2HqLWMLTUkiylWe8EDOOe7pR7XBibWwcohYSo8/gN5uEXiooUXB6sftf3HFWdorbs4aUqssUJh3vort/VRDfyGR//5X/oM98BfBRO7EeXjGJLzrKSmv+mCVthXtLnln0LTlDHH/od/Q4JzZCHh
 DJV0W17F
 ypCFicoYbX3cemSX+QD14xwZu9uRzZlO8J0mGrI5RDpJvpsqvkqR+Mtye/YjA15yM3doV+i66gwEPp2v0IzaRRNRpI6+UUHxdToeouS1t6kk7VU2x8w3XuCV3qkku/ocrw1CW7A/xw3AyLW9dcEae3eFfVdJnLLPPXmP6JDPGjnGiE3zEE/Qix1qoiuwBRb6uNh16sVZgKngNpKIzmQAKfHiAmqoBBxK8/ETqsH7x+gKpzs55ymcBfKcNiCZeSn+bHPZHLAMlZbaqTs3YY/BhOvCs9F8ERa0VMwvLqf3XNk0mfdlZpIsZq5HlZCRHbpCc4hfa9k5TCCw7QSG8/l/2ISxoTjMDmgSyfrK4m5obCs4bKGOvct+Z+70NYw1Zs4DRguEPmUrgUNpXydMuZDdNUOfYtoLHEjWwKtOAxYaZd37gn2E30FwV2Ebo4tV0+rHMZL9c7Zipopj3SQAL+unyv7YPdTEwFbf9x7ioINgvGu0Nc5btxvEa9pv+8WzQw0cWgga66O5jFAP3BSjLeujRN6LGw597G1ibkHukSZ7hZLuFcZWz7I0qdsk1SNuQRN7fCtS0a5xonFWmuVDLf8LkvQg4/MRgBjdZj4OAS2FymOv3+S5MrjBDZRbXYBdlAcBOPwQ1h31fz2GHfXUqgvn9flNjC9NkpwRWFQ8mRoYDdHlQnZfdcp2r494nbHJeNVoD9kBeZyMtKKyWBIGvlxUJKUPe34YzVvpAu3AHHY7q6bRYNxPt5bzIOQ6T7IDBFHnFX+h2diZzczhsfv9qUEaMUIDpZuEwyt/AAQE4JYtJIo3st1/vt8BgVqtz9xqoBOiXv5+Zu3xF3EHUiD8lzIE0ioU13QaJTJIuCZDWKleaBVpTv7Z78S0sC+LtQCGvffSE0/bfjrrgliAaUBHEs0yGkHwfNp+Vl4bLOvQtmS3nDQiR2nxRXwAEW6XA350WiZv8Y1tH7kXAjSETR81fri8JVHFASiNN
 FJRHKqEN
 YNO7iUPgWIs+C7BhZCmu8J/NcK3lCD3sMtJOJKyGcYfxly9xksx0PbD0jiLYqq0Dn3zKJXkzrhxihOluT/FeXv3iHaboIS5fZ0qmk372TpY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The patch "mm/rmap: don't discard lazyfree THPs at PMD level" disabled
the PMD-level discard, because it cleared the PMD before checking whether
the folio could be discarded, and munmap() or mremap() could skip that
transiently none PMD.

__discard_anon_folio_pmd_locked() now keeps the PMD invalidated, not
cleared, until the discard is committed, GUP-fast no longer follows an
invalidated PMD on any architecture, powerpc page table check no longer
counts an invalidated PMD as mapped, and sparc64 keeps thp_pte_count
balanced when an invalidated PMD is set again or cleared. Discard lazyfree
THPs at PMD level again.

Also call update_hiwater_rss() before unmap_huge_pmd_locked(), as the
PTE path does before lowering RSS. The PMD path has skipped it since the
PMD-level discard was added in commit 735ecdfaf4e8 ("mm/vmscan: avoid
split lazyfree THP during shrink_folio_list()"), so a discard could lower
RSS without recording the high watermark first, and VmHWM could be
under-reported.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261015-anon_vma_uaf_fix-v1-0-7b977303b42b%40nvidia.com?part=7
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: Rik van Riel <riel@surriel.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Kyle Zeng <kylebot@openai.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/rmap.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/mm/rmap.c b/mm/rmap.c
index f0c17d2e04847..32acae9efc313 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2285,6 +2285,19 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
 		}
 
 		if (!pvmw.pte) {
+			if (folio_test_lazyfree(folio)) {
+				/* Update high watermark before we lower rss */
+				update_hiwater_rss(mm);
+				if (unmap_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, folio))
+					goto walk_done;
+				/*
+				 * unmap_huge_pmd_locked has either already marked
+				 * the folio as swap-backed or decided to retain it
+				 * due to GUP or speculative references.
+				 */
+				goto walk_abort;
+			}
+
 			if (flags & TTU_SPLIT_HUGE_PMD) {
 				/*
 				 * We temporarily have to drop the PTL and

-- 
2.53.0


