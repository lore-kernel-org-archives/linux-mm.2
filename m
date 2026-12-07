Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6A08606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dOtSYgPE
Received: by kanga.kvack.org (Postfix)
	id 9CBD06B05B9; Mon,  7 Dec 2026 16:38:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9832E6B05B0; Mon,  7 Dec 2026 16:38:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 759696B05BC; Mon,  7 Dec 2026 16:38:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 32C366B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:38:58 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A7A451A0996
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:57 +0000 (UTC)
X-FDA: 85518502314.05.57C940F
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011038.outbound.protection.outlook.com [52.101.57.38])
	by imf20.hostedemail.com (Postfix) with ESMTP id D81051C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:54 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=dOtSYgPE;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.38 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796679535;
	b=aItq+Cn3/bRm4fQwcpx+yL/ssYYqi9y2Y1HqG+7XcnMv/ILlA16uarnaBGGatTSP4RZoph
	N58KGoczyOgbW9uDrG+bsYJneCkCNhWIXifU6nTiFdme9BK7q6IGfwhEhkFltKiemHHAmF
	c0H/TjnZFVNk3UW/aWzZdKfVmf8HmEM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xJhoWDh6rh+Hpqj0f/Js+WbHMmtxklPOR3VRQBqBXmc=;
	b=PfyM2daBs3RLEXZrrJFz97k8o+MkS+oIiS/axl6t6IUE+R4lgQGTl5FacdeRiIlzgjqjS/
	roJJHrO0nFPkf2+NXWYuFy/jekKvjqqhs05QtsR9XOlXyupNOuz0f9gGfv8+c8lILcYuxE
	WuvvqOOyjlBFU2Of/lwAgdOThYiAwfU=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=dOtSYgPE;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.38 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZgshNlgsHZXUpnqd6y1eakLn+sY9jTd/l9aEuolyluC+q2WuMCWH3uCiSO/R/IOKl56N9fZ2+TMj3pb/o8lil5obwQhFheEU6QT4nrTbR5ms0AZdYA8um7SA4KPlOHx/jae4a5C1DQ1jL/InYyFcJmgP0d/eqtDmS/JhWS7z5hcgs5FA4M2wHbR8EPZ92+fgVGL4c61XC0KtWgJ0wY6lwQyxIwYZWV9JM76QL3rkR1PGQDCYk02VtnrsDzYkBSCKOs0y3MAlt1SEf7l3KutXvfyAo5MxEEijMNR/MbW31EYdGQzIGtFhCdMArqZN6hsb1jnShVaTGTOsobQUJh9S0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xJhoWDh6rh+Hpqj0f/Js+WbHMmtxklPOR3VRQBqBXmc=;
 b=eKGRLLMNI51wi2qBkZEEyLX7jma/bU+qEJ3ERwRU4nuVumF4l8HUDV8vNL699peuA1msEflRUyXIPvBnRaR4Xe1xp87uMqPi6hCbUUaSEbR1xDXEd4hAkDbTzvDR/G2WF6xZzj1V7QwBQSPCpLyDND+e808EfkpYIbYFijMgt8LFdd7D5AnWxESDzD+IRhdpRi2PY30v+75TH1VTR+C1mOtRt/A26qWwo6KtLK2oF2f0M09b1cWXBoXxhCyOaLiBR2clpc7z3uQ2ENStgFBnIatCTrNIc3LJrRGrMFKZ6Vk50pj8qQ/WZoIzIvD7bQDIeu+YAfwPgXrOSmrZbV9eHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xJhoWDh6rh+Hpqj0f/Js+WbHMmtxklPOR3VRQBqBXmc=;
 b=dOtSYgPET51lmh4x4OGQ4Um7URUBZv4xT1uYx/QAIZGuGj6TRq348G3bDXQn0V045GXNoqmhvHIf2S10COA533M9dQWmSFpApRTurqP9hFLHzuRwZsSY8odhSoAb4qUBp76ZOytsFHOg/iLCLoFbzlQ25kcM0iJhg4c9LGnhekf9/mAkrBjhV2YqD9acj0q85jtdFeavcBV0UIm2YmF77hAA9WqkmwCLv8UgN8Y0AZ3FDHoXW5EyJBmYrk+SC+yzFbXDJytUE+6CdwEP8Ei+qEg4LVppPKvKlOw7BAET41JWHszk9sUVjQ8jM/vqQYST4VWu6A+2eFSt0+P5uogTRA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:37 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:37 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Mon, 07 Dec 2026 16:38:07 -0500
Subject: [PATCH v3 06/10] sparc64: mm: fix thp_pte_count accounting around
 pmdp_invalidate()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-anon_vma_uaf_fix-v3-6-1f2bc85c5583@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, sparclinux@vger.kernel.org
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN2PR20CA0047.namprd20.prod.outlook.com
 (2603:10b6:208:235::16) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: 42f43f41-7bf6-4836-90b7-08df54aa7199
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|10063799003|261009223027099003|921020|22082099003|18002099003|56012099006|261026121527099003|261021123027099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6E2F4GW8oP9EoENEsAubeQxjJrRZJr7SlO9jttH3UT9r7cUclDbSY8jxVYv+0p97kLHAGRW3eHBsCyjShS8bOx73FIRirImGTQDtS5WFL8/or+dkUQPDnFQQrfzwLcWgNcVCx6nskvuJU/MWOQ6L/l5C4z30oOoSVex8rxmBlqc2yTLDeZ5OaIY1VmTEPkIrkCiooI4BopKhRTihv1OOh8ujMqYb3RKiOmeEFoEap33ebhly8gH1upr+Wn3ltFxBmdhU7xEKM8SGAoWW/PRBA/SNdfRy+fx4OqiiT+TLxN1lfF0nZug/JpYlOAymYRMICnZanxLpI4Ni9hQ7hFnBFpaeAWk8GiUW0KjZZWu3Ipsmdu0/FkYOHoIUA/jjtBOBkG2xhvcMWR7ceJKMeuwDv8UBgynRoYEY3v6TRm8l2o752CMc5q8OWTD/ijx1dC9z3rSQ+j56/Xv6N+4uuSw31eWFcUlcm3OMnUyBC6UIP4pbwWO5bGiPePyH48MIyyPpiU7Vz7WgunLw50h5smj4bPtpp0N6Tjd7vc6heO5C/mNe2Qxi1/M1djGmzHKtDJAsIzLSsfp5bfS1ne5OPxgjHZT/Dmdw8tRGIX4zaJNeFNTlExN8KQjiYtFR713sibayCGKCR2pt/ncBE9S0cK6c7dQvqQHe4QQEknudYjNPmEi7ZfGJdTjKFtmOgexVYF18c/tM3N6oIw03hLnmFYVTEQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(10063799003)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026121527099003)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S0k3bnQzclBNaHRJcFJxdlVmeVNYZGd3SS9XWTF5ZmFsSUF3ZU5QL2g0UHB2?=
 =?utf-8?B?SytnSWdMaVFMZG1QeDU4NXQ0WVRySytOT0NoUTMvZ3gwR3F0WmR3Wm9TdmFC?=
 =?utf-8?B?bUxOSVFXdXhQRCtkVXpkU0lUWkRNUDlLald3cWpyOVBIQThhTHZjalY2RFp5?=
 =?utf-8?B?N3pVQmt6dW5YdlJKbnl2ZDJ0ekgzNzRqZTRyTlFLRm45RktNajJ6TlZ5c3Iv?=
 =?utf-8?B?UElqVWxaZ3MxY1Izc0M2R2xyM2JxeGlhOTBBMTN1MlVNdkZEZkVDZUlqbXZE?=
 =?utf-8?B?YmRPdTRuOGJJcjZHNFNkdjgxc1pFV0x4ZlJMSzljR0cyNlZmL3ZMZmNPT0Za?=
 =?utf-8?B?R3plT0VvVlJrNnBtTTNya1N2YUszaUJrWDVpZUM4U3RLd0h5bmgxOTFxSCt0?=
 =?utf-8?B?NlVpMGhNbXliRzhrU0dXSU1maEpmT0ZSbW9wQkg4YXVjL1pKWm9VbWxubHBD?=
 =?utf-8?B?T0plMmFFQ1dETzU3L2xJdDgwS1ZDajRKOEJ1dWFJU0hibW42RDdYNE5wQk8y?=
 =?utf-8?B?eURHdUw5WGtsdmIzTXpZZFhnUUFPT2NtbU9XUHhNUEdoaVdwNUlsTklhUlJS?=
 =?utf-8?B?eExKc0JJQXdsZithSHVDRGpoMlVtNlMrMU5zK3RmTUVSY0JaeVBIbnFSUkhJ?=
 =?utf-8?B?OVRsVHNZRitpdG9tYVNqMFBWbjJ3QndUdWZYRXhjRzdzUmlJQytHQ2hhdlU2?=
 =?utf-8?B?a3JjdmpwVC9KZEFTZHdaUUhsaFdEdmo1NnBoa24xQ085aWE5NE1YYkMzdHBu?=
 =?utf-8?B?N3RpZTZCQXdKKzF5OVNNZTc4YTArTDF5b1ZUTHczTmd1VTV0YitsN2hJR1Bp?=
 =?utf-8?B?czhuRTRrMHliZG1tc0lRaUs5YTRIREJJV0M5ZHZGdkZSbjh6N3hTYTBNd1pR?=
 =?utf-8?B?QURSbUlCZGFFMW9LaXNxZklLKzJpVGhwek55MWdPRm5jNzBPQzhEQkxFbUpC?=
 =?utf-8?B?ZTRTYXBDbThta0cxckx1cTJNZ1pFVnVVcitqV29Pa21zSkIvWWNTeEcwNi9i?=
 =?utf-8?B?b0E5czR5T2hITTYxT3lpMmRsSUthWmMvZXVMM21ESEJBZ3VOUDhoRlFhOWN3?=
 =?utf-8?B?eTBjdzVmeE40czU0L25VdlJIUHBSQXNYR3JWSjQrbitRTVhtaXlHaGpEa3ZE?=
 =?utf-8?B?LzRlVWpJdzlmYzJOTVllbjhxaVFBQ1VaSFZFbVJqRHN3amZhclF5TXhsYkxK?=
 =?utf-8?B?VHhtVHNrelI3SitlRnBNbDk1dDNTZHlvWGJqMllGMHhZYTlGV1ZNaTJ0NGpI?=
 =?utf-8?B?MW5TSjRMRW5WbVJXeGtOeW0yS3VhMWZHQlBjM0xTN3hia29UQ3dKQnhPUm44?=
 =?utf-8?B?ajg2OEtHNnR5MnMxSVdxRW51WVlzV2ZOSTZzNFZiK3BBZ2xmRm5TdmROQTZV?=
 =?utf-8?B?VzBBd0NTdFJSVjV5VVdsRGNpV014ZFc5THlQbFA3ak8ram9VaXdNaW1VNXIy?=
 =?utf-8?B?dDlaYlhSVnk1V0pNSzhXQXVqVHd5aTZ5TUN3WExyb1R6SkE1K0dlOVQ2bUFw?=
 =?utf-8?B?S2pvbjAzMHFtWTA1aVdNcEMreU1yMm02LzBtNEFCeEpSSGlSU2pLMEZ0WEdz?=
 =?utf-8?B?Z2s3YlZDM3Bsc085UHVZR2RXc2MvTWpoYy9xci9OTkZkLzlQMjBkdTdaUEFB?=
 =?utf-8?B?M2VoOXhpWlF2MmQrdFIyMk1ML2FJSXFFeWtVWFNiYUx0RGMrZGZ5Y1BOZ3V1?=
 =?utf-8?B?cjlTMnFOYk1HT254QVBjNDloZzdkVVB4dGE1anpkTmdWdGFJaDNNOW8yMFJ3?=
 =?utf-8?B?Nko4QU1JK1FESWtrNzBneUcxaW9PT0NpKzdYbHdYTFVYZHBhQWtUZnl1VHhz?=
 =?utf-8?B?a2Z3S3dJbGo5UzRMYU9BVTh2bkNzbEZCanR0MHNmTlQzS24vZjFDME01cnpt?=
 =?utf-8?B?Qnl2OHA2T2w4Ujk1OXFpQ2VmWDZ4c3lzZ2JaWkxLVjl6YnlZMW0yNnFIQzA3?=
 =?utf-8?B?cHlqVkxnOHZwdFRLbDNiSjB1ZnoyWUxYSG1Bc1lWcUo4WW1NaHJjcnZFZ3dt?=
 =?utf-8?B?bUN1VHU1ZDRLZHdGbmVyTCtTbHE2RytoZm8wWW82RUlJUWVjTVp2YVNUVzZB?=
 =?utf-8?B?SDMxR2J1Vk9QUFlkS0lkUWZPa0FMSEdxMU9XTmtKRWlvc2FyOGFQdEV6bmUx?=
 =?utf-8?B?RG1Nc0M0ZkhMWGVFMTBSRVFJc2dOQ2FickxYTGVtUDJLQ3daWDVnbElGczFw?=
 =?utf-8?B?RjQwNnkzNVFHbkNVQTZpcytwMmhvM0JxS2dYaVRyaHh2Y1FJMjRwcE41cnRE?=
 =?utf-8?B?NWJZSDEyUCtnTStMUjFCQ3htVEVRTFBNWU8wSEY1Wk1mY3VYRDlRR1ptUk9T?=
 =?utf-8?Q?tshOi8AdFT/DedpE70?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42f43f41-7bf6-4836-90b7-08df54aa7199
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:33.7932
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T0yEekZXUqE+bbwObM8mXw665n5DT8iDZ2nt/NZpfE7fevt7osvsO+0vjCYI1bd+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844
X-Stat-Signature: ig1i33397cqogderqemq39xdobpkta6b
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D81051C0004
X-HE-Tag: 1796679534-760672
X-HE-Meta: U2FsdGVkX19nKGceuK5rVFBn5SrQ7hD67FAvsH25INKd3L4zESTlWn3eiBHgc/Y5rfOrLt0AntXDJtZmlAzSgfhL9erhHtL2lUGNigTJsXz9CyMxOoPdnvxDmzQF6immGHmXZo9u7HS6RZgHuR3Wt8JuvRURZPXIlMT4HR5trkRiBVfg1sWqNQ6COIi77XGyuHGvVvG3m4KZGceDNnmauPNyrFcMsI9hcRX6/HYvchjkMsOuqkEP0nav2QrTcEC77RgrzduL2QIqHq7T/Pr15kp16LlRQ1OFaIewhA2HqzTMTIcEIGpvtgGcoTv6jiMHlyxL40VADpbVBxqw/LVkmoFIJ0ChB6jTgDYoHIsbzOMGdCVxk+sJGIz8rF2AkwoQVxFGjqcmRIdd305frqssbTPuvJWnMTnXpzDW0GGswX62QJ9UYr04U7IybaERP+SQh+Iulqc1kLaMFJp3rfjeQgCQYYip0hVbIrCbxbsCHVRIuXRjekMwNZhhnhjo251Y1Ofv3x0/iuolFVz7I0j+QOUxH0KlGPQ3ib4AO88O0QrIp5BuVHA9qINranPAi8N4qN8SgAYqkJdkHEgWl5PJICUf4vXeu/v8Pc9kSGJElQay9dtWx8Ew12Uslxb/eABwrwvNd8VoJk75IqR62lRefiKFohgXb4xEP8GYKTyl0VKbJmN0JiGnlbpfsIogy8S7v+atl7tM+5KinEfZUyMNQzy5RIkOF+ffV3dftD1gOqDoA2h7OFAxpIOdSpoaXUOwvyIvUEv/wFFNBF7s8xDjY6D1N9i6pSP7z9AKmItS9FRCSMPJZDNc7cgZI4dp2O26vY1NQzkY9Q15qFe7ak0GeMl0/sivnZHssEpIy6BCOo3wMGCB3EIoq3WsLNBzU9fWr3lICI+LtszzWDFwwX3YpekPYK6vM1/EMydZptjqzfFxd33A54BlobCul1S8BxzlMIfPK6qnO4TbQ+ltO/Y
 S+bQR897
 3bi8DE412H4poNv61Y204gd1jZcdMVyaJajo6ORL4ZArLZUegWosFFWFkrz1YWCJYmJCaeJsREbTtujFIza0KB8Cp+MZPpqhtGx+Eo6fb69kTOx/8G8srvnbVGogx62p/fCYmAudwpx7MofgM76Yh7ELMWIHyruhdJB1vRjowps0X8hN2yb4HHnCK1/Eo3drPNSiIoFClouLX+zLhxC3rW8haZ2VWe7G0k+SBkPoKmYECtRxV9uFw7WZa0Fd9+bVRlS04tl7towweN5H/RgT59cBnkpwat4KH2ohwnQlNxL0PaIaaznOyyDrWq8dOqG0ooHUCb2tAzaUjoccIKIQiE/9+GPGu2VN1euj0ykAG9HI07lzERmBHYPQEGJPdjUHJpF68BdT8w6YgZ5DRKdPtxtj+JbwqQX+EeSjNF7WqYCAQ4hLIVsEdUsKg7uqrA1F6QEJQ/v1+Mpbb4WTlGiEi8cDoG4BG6eJP1YJcXEG/GxakWMwBDPZ9dfYEXIqek8H/ThoAwLrwfKmYwMhL6wCxXf5J1rPRcj86yffYvIsqSXWZjj31eY2ALqd8OS5fK/Bny438HwUSMxi8WeIWm0Log4iRBxWF8+5quuSjKzij7iMU3USqSFmKz6XRnJ5/Pzw0+BHiU1lDQgpRYZA1dWZTM5MOooUJ+bm7vP4SY7FQsjOeXoSzao6cQS7Xr2IRbs51UID0pnvkuRg59k9X2VHHXeoUFvEWPy3HzzIG6yU32Pv590HGZEyItQ0BUPTyXSihs5wQmdD2lfbi5sVLp9ajy5DsJBCyBb9wtsf+xITxT7zw6X/N7gUsT6hg7uT8Yo1ZTV8HhK9VksTN3jURK3Wrd+nnz/lrgMtMrohRwYgQqxpY8lxxHtb5UpLULkAPbrQvmiMYc98Q00KE/lCYat7sBFdexg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

thp_pte_count is maintained in __set_pmd_acct() whenever _PAGE_PMD_HUGE
flips. pmdp_invalidate() only clears _PAGE_VALID, so it does not flip
that bit. But it decrements thp_pte_count on its own, because THP
split replaces the invalidated PMD with a page table via pmd_populate(),
which does not change thp_pte_count.

This only accounts for the PMD split case, where a PMD is invalidated and
then replaced by a page table, but other cases exist:

1. Several callers invalidate a huge PMD and then install a valid one again
   with set_pmd_at(): MADV_FREE, page_mkclean_one(), and change_huge_pmd().
   The valid PMD is not counted, as _PAGE_PMD_HUGE did not flip, so each
   such call loses one count.

2. When an invalidated PMD is cleared, _PAGE_PMD_HUGE flips and the count
   is decreased again.

Eventually, thp_pte_count can wrap around and cause wrong TSB sizing.

Fix it by moving the decrement from pmdp_invalidate() to pmd_set(), which
backs pmd_populate(): THP split replaces the invalidated huge PMD with a
page table through it, so pmd_set() decrements the count when the entry
it overwrites is a huge PMD. Other pmd_populate() callers overwrite a none
PMD.

THP split also calls pmd_populate() on a local pmd_t to fill in the PTEs
before installing the page table. Initialize it to none, so pmd_set() does
not read an uninitialized value.

Fixes: 1e953d846ac0 ("sparc64 mm: Fix more TSB sizing issues")
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>
To: Andreas Larsson <andreas@gaisler.com>
Cc: sparclinux@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 arch/sparc/include/asm/pgtable_64.h |  7 +++++++
 arch/sparc/mm/tlb.c                 | 27 +++++++++++++++------------
 mm/huge_memory.c                    |  4 ++--
 3 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/arch/sparc/include/asm/pgtable_64.h b/arch/sparc/include/asm/pgtable_64.h
index 44d1333065a6a..141c204975219 100644
--- a/arch/sparc/include/asm/pgtable_64.h
+++ b/arch/sparc/include/asm/pgtable_64.h
@@ -803,19 +803,26 @@ static inline int pmd_present(pmd_t pmd)
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 void set_pmd_at(struct mm_struct *mm, unsigned long addr,
 		pmd_t *pmdp, pmd_t pmd);
+void pmd_set_acct(struct mm_struct *mm, pmd_t old);
 #else
 static inline void set_pmd_at(struct mm_struct *mm, unsigned long addr,
 			      pmd_t *pmdp, pmd_t pmd)
 {
 	*pmdp = pmd;
 }
+
+static inline void pmd_set_acct(struct mm_struct *mm, pmd_t old)
+{
+}
 #endif
 
 static inline void pmd_set(struct mm_struct *mm, pmd_t *pmdp, pte_t *ptep)
 {
 	unsigned long val = __pa((unsigned long) (ptep));
+	pmd_t old = *pmdp;
 
 	pmd_val(*pmdp) = val;
+	pmd_set_acct(mm, old);
 }
 
 #define pud_set(pudp, pmdp)	\
diff --git a/arch/sparc/mm/tlb.c b/arch/sparc/mm/tlb.c
index 6d9dd5eb13287..909db4f7b6389 100644
--- a/arch/sparc/mm/tlb.c
+++ b/arch/sparc/mm/tlb.c
@@ -228,6 +228,21 @@ static void __set_pmd_acct(struct mm_struct *mm, unsigned long addr,
 	}
 }
 
+/*
+ * Called by pmd_set() and thus pmd_populate(). THP split uses pmd_populate()
+ * on an invalidated huge PMD and needs the accounting.
+ */
+void pmd_set_acct(struct mm_struct *mm, pmd_t old)
+{
+	if (mm == &init_mm || !(pmd_val(old) & _PAGE_PMD_HUGE))
+		return;
+
+	if (is_huge_zero_pmd(old))
+		mm->context.hugetlb_pte_count--;
+	else
+		mm->context.thp_pte_count--;
+}
+
 void set_pmd_at(struct mm_struct *mm, unsigned long addr,
 		pmd_t *pmdp, pmd_t pmd)
 {
@@ -250,9 +265,6 @@ static inline pmd_t pmdp_establish(struct vm_area_struct *vma,
 	return old;
 }
 
-/*
- * This routine is only called when splitting a THP
- */
 pmd_t pmdp_invalidate(struct vm_area_struct *vma, unsigned long address,
 		     pmd_t *pmdp)
 {
@@ -263,15 +275,6 @@ pmd_t pmdp_invalidate(struct vm_area_struct *vma, unsigned long address,
 	old = pmdp_establish(vma, address, pmdp, entry);
 	flush_tlb_range(vma, address, address + HPAGE_PMD_SIZE);
 
-	/*
-	 * set_pmd_at() will not be called in a way to decrement
-	 * thp_pte_count when splitting a THP, so do it now.
-	 * Sanity check pmd before doing the actual decrement.
-	 */
-	if ((pmd_val(entry) & _PAGE_PMD_HUGE) &&
-	    !is_huge_zero_pmd(entry))
-		(vma->vm_mm)->context.thp_pte_count--;
-
 	return old;
 }
 
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 91f3c7e7a044a..716bcf6873656 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3170,7 +3170,7 @@ static void __split_huge_zero_page_pmd(struct vm_area_struct *vma,
 {
 	struct mm_struct *mm = vma->vm_mm;
 	pgtable_t pgtable;
-	pmd_t _pmd, old_pmd;
+	pmd_t _pmd = __pmd(0), old_pmd;
 	unsigned long addr;
 	pte_t *pte;
 	int i;
@@ -3218,7 +3218,7 @@ static void __split_huge_pmd_locked(struct vm_area_struct *vma, pmd_t *pmd,
 	struct folio *folio;
 	struct page *page;
 	pgtable_t pgtable;
-	pmd_t old_pmd, _pmd;
+	pmd_t old_pmd, _pmd = __pmd(0);
 	bool soft_dirty, uffd_wp = false, young = false, write = false;
 	bool anon_exclusive = false, dirty = false;
 	unsigned long addr;

-- 
2.53.0


