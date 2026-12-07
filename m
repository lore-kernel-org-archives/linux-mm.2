Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D39A606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=InrehZt6
Received: by kanga.kvack.org (Postfix)
	id 6EC696B05B8; Mon,  7 Dec 2026 16:38:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66EB06B05B9; Mon,  7 Dec 2026 16:38:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 536D46B05BA; Mon,  7 Dec 2026 16:38:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B481C6B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:38:54 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 24B5A140A0D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:54 +0000 (UTC)
X-FDA: 85518502188.29.17190D7
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011038.outbound.protection.outlook.com [52.101.57.38])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5B0821C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:51 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=InrehZt6;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.38 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796679531;
	b=BZ4JNFxcZhM+6bS3WH/7jLObIdBpDd7pYHGz5AVkPckVY7YGB4aTCdYqQoZjA+Z8Ew84DA
	XIH8MV9ln+S2R2pEwS+U8GfsJKSLHSo3XbrFA80T/IvKlA3zPvQmS2boQmRcp1t2Iv0mqb
	lg5eW2urglg66jLY8HlULIZ1aRadHJs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679531;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YxQsnDXLKSjW0ZdxhmdZnupD+EHkg2orWI/pOCWxTLs=;
	b=rR+b8UTkwnw6Eu2XnpfhPWPp2xFUsPO3fmbpWBHM7SR5LYuC9N/kZMFBvN6WdoNL1dyjZ7
	5UY+x9wWy5fYym92Yxm1/sRGTixykgkwg4buPHN/pghUb06XEIAimR174Fl7lyUuJ5JXLs
	PY7Vx7hkW4Z+VzecVA2OSvx6QO1QI2g=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=InrehZt6;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.38 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mbS03xeltRDIdH2lk3k6yhXZBB9QgNpCIAb7JQLsccqiasOQB5rShg4d3e9jMvVOIQ8wTHzHcwM4AAK/rBbct/9jZxunV3UmjM890QvyZmeawj7zWhKtqHsiABauBVpRPLAGWYZxOK0ZKfsgjFkTbJEj1JU59iAGi0OSOW6VZ9LeWIJTRJC7r4A13EXqKtJXM65SLem0xUugUMd4AhIeORVpaIK/rNIZTv0V8x6J2ZzXTiAxSVeYjGif2ldONYsNDDI/h9uvFRhWq6NC2AlMKX/3zsH4AF+ZA8N+iOuD8X68cm+KDfhlR3B1LRvo0lPQN8vQi3bqsH2SBqceoydEsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YxQsnDXLKSjW0ZdxhmdZnupD+EHkg2orWI/pOCWxTLs=;
 b=OSUIKyJo13DgSNMNQlpNr4VFxBx7XeU71hKmtoH18gQKiAH9LCPcQ9tNNAULmqf9YQscNt1dzqC9GE9sE1HRl6/rkQ2MNMC2ZvFv1/tGGRqUgg6iWLB8yX15D9DYUEUR7cSvzakToTmwQQb0RDaUMbnWd6knD7Vl8fYmKTKBp91qOiUL6TIoy2IJvHqdE6U+AFQ2vxaD/0uA0+ChdYr96kWxSmGq/18DCcZVCft2uyUAWozuqHuZfQqpd61dnAhwgWA8AOzGIDnWdftVd/y19yljOeWXaE0dkJWm0JINCRKG6wUdHD+ua7XWDinBhNeULw0m9R7soHBW3ldQH5jEYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YxQsnDXLKSjW0ZdxhmdZnupD+EHkg2orWI/pOCWxTLs=;
 b=InrehZt6WALxMc2dMOkw9rjrZ8fJIOXaeaM6lKqXZHgG8oUhc02mv4T7RPRq4KiNlVKW9sWV/1OQOgoQK0nP4Ohh0Vjz0XG3r5+1VxpMwB8fwKQkB2ITzqq8Om6edgB29MfxGc9FXuXvwjCq9nDkXyQKXeNcN4G+HwcieWJ9bXnkQqKqAJ5JYJgvwBavv/8dpxgdDxDX2SA8BRq8EexTG7FPF1erOAMRwWxFPpyB0XsMrqAj3ruAqKQI1E022vkl+3bbNl56hekCvJBU0V5l5QnLKBaAhWeNvvCFoua8g0jH7eerpLh5HhoIJYQfy6xGNdGxYQkAj+YC7kcrFRgsbg==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:36 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:36 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Mon, 07 Dec 2026 16:38:06 -0500
Subject: [PATCH v3 05/10] s390/mm: always clear _SEGMENT_ENTRY_READ in
 pmdp_invalidate()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-anon_vma_uaf_fix-v3-5-1f2bc85c5583@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-s390@vger.kernel.org, 
 Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN0PR04CA0024.namprd04.prod.outlook.com
 (2603:10b6:208:52d::14) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: b98f1e6c-ba22-41cc-e65a-08df54aa7100
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026121527099003|261021123027099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+PuempkIjmG+fP/Y3lFHtMwSQMjza4Pdils/HvqGx242cGUHkR3jjX6qN5pFM32HusaHr3HBPFQ8mjtrfchPyA2i8euBGwWs0ZNyFqf3S/rKlTfC5vA3kiihMZWEGOGqEid/hAemBrTLv/iVMmdIKceg7Uea5GNtxS0im3GWIwIQSfHieb76NmNNtgRpovYkJDe3ofTBVehLX8lEF80vls9ee/ZtIDeGAncHWJSAAhdJv66V1Sb5fAx+GWTIfVfVvJ/ZB5jwjH9E4S9zjeckuD5CLlVRxtuvpQoG+gugLEQJQ5m8XCpUKxwFv2dR17QyolrYqKtN6DkxPMqBu2BRlg0NvTvpTgYw6NTLAv2870qDebW06JiNYI/jfoj771AiHCkpGc3U/F71qeBNk7vWK0u2SvdwGMNldN/tevlacRSBkhtXHddjdiqf4/v05o9GybFrCKY3sV7VMIn9TJ0tFMP4ILrqB791fUsmnjoKCBHTDAk33Zvt7H+kebvGUggG1pteLyfIaAWd17cM34ZDQrulJQXtL0MIeMvrOWAOqKJGhYD2FvhYB++vRWj93bywn5Qqn/I67Fd70UmvUWgbK7pzmGaBkJzZ4dRsdtF09+nvHvF+I28H7JA+TqPARA+0P1hE6Jj1IYVjscPejTBYax7JgUTjhcT0TKEnDEn0dapSPRfMR511Aoj5+KWFB1FZMfW1Nd1H9ID5uPJ9X5poiQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026121527099003)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UnhvdHM3aktWR3pZSW9jRmw3RFVlazBQdktjelFZVmloSkEzUzlCSUp0RktD?=
 =?utf-8?B?b0Q4bTRUcVRoMW5yd2FzM1gyUUV3NFI5R29IQTJ0bEtpVU45dDg1Yk9tcG1O?=
 =?utf-8?B?eExNNTF6OGRqaWxRUS9jUllYVEpqN1RHSVhhRG1DOFZpVTZXNXhCb0poK2lm?=
 =?utf-8?B?b2Z2N1hPMGgvVTgwaFNvMVUzbmdKaU9TOThsQnZDbk9NWSs5WVpLa0cxVkVN?=
 =?utf-8?B?cXEvZWtkNlpGNWNjZUo3OTJUQmFXWjF4bXRyWHFJOVErR3FsU3VDMEphNUdF?=
 =?utf-8?B?Z1NaZSsrdUt1QTRMdDI2dWh1cTV4TDI0OGt3bG9RWmh0b0NqYTlUL05GQlhx?=
 =?utf-8?B?dzVyaUkvbnlPL2d3UTNsalJJK05nYnltdnRONE0xYm10L3ZVY3dyNzJpeExV?=
 =?utf-8?B?dzJuYWJnK3VRckNvbG4rVG5JNXlEZEc1cFJGUmJFbXh3T09ZNUVCdHFOZE1V?=
 =?utf-8?B?bytYVHRrRk5zbHpyK2pPNlFGL2lRaXdtYjZUbWpEVFRqNGlKODZXNmJRcHJo?=
 =?utf-8?B?anczMHJ5Ly9WQ285R0FWbjY2ZGFSMEhqand0NGExdDVWTkVVcktzU1VzYi8x?=
 =?utf-8?B?S3JNOGNuWnExcTRqNXNKUjhNNXZOY0hhVk1lUUc1MlUxOVNqRlluNkFDd3Jv?=
 =?utf-8?B?blAxQVBvODFxSmZJalVSVFcyNVpTdWVTRGMrM2FZOUo2dWdIYVlROURKU2hX?=
 =?utf-8?B?eTNQbzZvZzVjZDcwWWoraTVocTltdUQyQm12N2dHUTVIeG1jSWVWNmtTYTdN?=
 =?utf-8?B?L09iV1BGRnJDVFp2Rkh1STRMZ1FkVndhUUFYYldNZFkvR0dDdXFqMzdJREFp?=
 =?utf-8?B?VkJBdG56MHZsckxrTXYwN0pzeUdySGhjckpzRk1BbTRUaDhiTVF0RzB1M3Qz?=
 =?utf-8?B?NDA0Y0VPRGM4TWVVYXBRS0U5WS96b2hQNDdLYWpBTi9lVDF4Rlg2bC9WUVJr?=
 =?utf-8?B?d2dKdjNkWkg0NWlRVmlsSkZVcTcrOGVRRHBlV0JIQVkzRGxndUNhMUtLaHFp?=
 =?utf-8?B?NDhFbGN2cE80aVVKQ3d3WWdXam9HNkxwSk50aW5LVERaMDhHQU1lc3k3RnVl?=
 =?utf-8?B?ZEhSdUEzdmlVV1daazluaTJENHI3RE90WWY2UThLMjZ5empwLy96M2sxSnBW?=
 =?utf-8?B?V2gzR0o2UlN4SDJoR3Y5dmtkNVJkcVJOUU9ZUkVQNERpajVKVnBsTGZFK2Fs?=
 =?utf-8?B?QmhJQlhkdW4ySjlrSC96b1dlUjRldHhFTStUSVlCTWQ4QVJDYnVTRGVaLzBn?=
 =?utf-8?B?ZExtcFJSOXVIdVdlYThaUXdNOElNVlhZS3U2bTk4YXhJSnZWbXN5SWFCaVpr?=
 =?utf-8?B?TGk2Z2FOUFVXMHZyc0ZNT3ZPb1VabUdZaXpsSVhodFdyZmh0UkJhMGZXbWdM?=
 =?utf-8?B?alFENkhzOGIreGRTdWtzT3U2RDEwVENTd3p2cUpBVHc5M1dxL1dPaHhubFhu?=
 =?utf-8?B?M0ZWM2tPc2hZRU56bHZPbkljeUpxOHRnZW5jWjlCQUExRCtlckRKQUxMV00r?=
 =?utf-8?B?WkdIWEdiV1F5MjMwQytkUTR5bEVhN0NxbGxiQjFUcStZUGxiUXFNZVVwOWFE?=
 =?utf-8?B?TldEV1FhcFJ0aFhiem50U1JMTEpFbytJUFBOL2tkZzl1R3IyRU1EbDlRenAy?=
 =?utf-8?B?Wi9tcEQxRUt0ZVo0WUZkU2YwRUhteFkrMVZBbkNmUUc4bmIxd0RueFZJWGdy?=
 =?utf-8?B?NVMvYkZkT29GbnJOZWFWZW1ZNkZXSlNEWUZralJCaE16ZG9FUTVNYThRcHlx?=
 =?utf-8?B?bUJZdHBmNlNSYnlXbTU0RWJLQUxBZ0UyeDRLdFkxU2tVeHppcGo4amdhdzJ1?=
 =?utf-8?B?R2JzWTAyRkhsV3VJMVR5NzdYM1pXaDNMUlc3Uyt4S1VybDFhMytrT29RU0NF?=
 =?utf-8?B?M21KcE9mWVUySEExMnIwNkZqY0dEZFFISU96cDVvUG5iamdmSnhCSE9UWmZB?=
 =?utf-8?B?cFlrSlFQK29IZU13YlJIdjNaT1NvYWF1WGY3d05wamVTZnlSQVhXYkpQNWhH?=
 =?utf-8?B?QnpUSFlNWm9SaDluQTMzZFl4WVo4Q3A1ZG1qQnpBbDkvSHF0N0w0ZmhnRXdm?=
 =?utf-8?B?Zm9acUpOMDI5ckFRRU04WC9FK3pScjZBU1hKQkM3eERJMVIycE8wRi9xYXJ6?=
 =?utf-8?B?MlV3aWNKalloenVpbGZ0NjUwZ2NOZXlyWVVhZmQ3c0NTcXhBNi9sWGxlNHgv?=
 =?utf-8?B?RTIwTVFZOXhqaGFTV3RxS2FBOU9SbmV4aEdPT2t5SmlrMFI4b2Z5Y1BMLzhF?=
 =?utf-8?B?WlVNN2JDZk4yZEdRa0FLenlqdGtTTGJvT1hHeXBDaW9wVGZLTHc0cUxYb04x?=
 =?utf-8?Q?n/kassuosVP2KWh9CH?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b98f1e6c-ba22-41cc-e65a-08df54aa7100
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:32.8017
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eyc6jofi3KQU+NATC1poVKIdXnhJbIIJZ4UhhhLF0sT2cLiegj008Noq3PNRCCgp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844
X-Stat-Signature: yokae7atn3sskrjy5ky5f5fsob16anm7
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5B0821C0004
X-HE-Tag: 1796679531-255447
X-HE-Meta: U2FsdGVkX19fgeTk0ekt/e4WMFlB2aO5eMl0M94wSFcZqd5tmbAD+SJqJrxCCh2ED1Q5w4fqIZatdVMF1CnAibzz9LKy3sgi9eKio4RLZGUdywWPJLY+F2mnBp4O+vsOMnheM1xwrQ8kjb8XL8snpG6ZpiTm3zziqH2H1hfg1jDkNXnjSIjmcATgl2Opw4Px2dZZByEycJL4EeDTH9kVYnTlW7O+oz3HJX6N7FZb9o2mTLuNs71ObKA4F+Yp4EIEMPizdKDq26PetJgQnDsTSuaQIqfKfSnNqPHliEBRa4dlgxy49EEmk5Vm5Zek8cp8cveDMUCd9AsewoPHteVVVpiukmU+PBmv4n+14F/oQG7qW57XGiOOgF0FYbcelB8Jqh6V1oMqhFUmO0MNgt/u+RkMlVBDihT6o3Kjmdardz5opmluTRgWp6BGBEPEF9nNByriJ1IcZBVU5UHxsfkLG3eTUMaJuxrdLlfjnyMNLFqVMa/4rwqNgdbFL+qDVaLg4V2ey+L9HBJpynE+iRlW8qgDuDV0znHpn9s+e2t8ghPzMQkijhZfehLXmhAax+4aNSiKrdr0Xr7evRTv5rPG7Vgc/+ESMb/MgCzLlsgvD5qHqkcQGm8n9oVAO3zonMleQWtKNQhjvPqPB7BUPkt/kTo0a1Tu6kcEYIJij/Oqlzk02emE61fJ8gJHhuAyPFSGXuVG0noVpb13jSokS9NXc6RlB0KxnVDFUs8Owe/3g6rqL1JYJs6MOHr0i6u3VFfX/0/LzcK/iqnkskUcuKKmI0meOhMXNHOiWK/Lo1e6s7LOzbru9aMzOElP9pL+ayrVqb/UuSTPZe3qqtPXMV9L26YYakQJQrFSJA+25ADGsKbmrRGlgWTVqavHaifnPIyIm9qePCgeUh6buTZt6TNmL2h+Tc6Wu1GUuwTf744Yf1/HaHgt7vf8JvA1ELfquWuakVgfYTMkpX6nx4N9tY4
 uhPZ4TH1
 kb6+aaQ3CLHB1p/qK9Lsi5fI7QO6OpbEEPM9xKv0Z6a7dy8xge34HlHruYrUsWf+g41lQRnQS0HdEzhEAAlZQseAqTAj8WojtxtxGc13ca+bwLPwkmJANUXeZvyUdtqmdgK4ATPyEVymgklc6wKnYam7qYuz8WU7EX9tgBTatlMtC2wbI3nBgBsXVz3fS3o94j0NaI24gUc+xWu38SuJORAiSvUV3j5iiXVQUang0cwYkfpwDrDKr9KXOw7JhmmvRd6rNkBxw2dqF6rMSgJpo/+mDMdAk2UHU0FfUyfMkhXwBI2Jj1+Duvf/sXi6faE2q6Q4DqgcxGYE9UvvsBqgR9g6PNTBdSCU4Zsr+DbK9DrL7Bg+ST6XztGfCh3G2k4cF0sOiHJqilCqOURYIQdeHIDHJ3lRP51dVdDvcBY+2XiB+7MswgQ0E5F/u031+10X43sHWwoZ8CAzsf9OyMe7BJRyHWHF8IxLQui7/3f1rjqLm2puB3A1B8JgAuXzMnkNk66zwSblEA193X7gAo3f+mMZdlfAIWGyMkTSUUokPaopYJs+CvQq2xIrTt8NkJmyBPJXVWim6qV++rM+hGZYSqG/45ckj0CdfZ6KXlQIxzRbXS518P4KtGgc0yk7aO8dwyAKQ7aDQI1KRV1iDAvAiVX6cXkHVaNJjiSg+3ghTzbm2xiZr6/U8BB8inFEi1GAxevFB1VPhWFbcQLZ8tqFTODi30JiwOgJTl2bK6kZ2FNg+qdCECS28iltGWlL1luJLQtpA1/VMAXCaFnEwymS7fF6ZfoNCjoOQ0Hyj/9lDFlCM5XLhwg0/Lj4VdawlLpVb+S7YzftWXKUGecg=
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
Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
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


