Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A880F606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ls9Ku86j
Received: by kanga.kvack.org (Postfix)
	id C3C326B00EF; Mon,  7 Dec 2026 15:07:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BEBF96B05B0; Mon,  7 Dec 2026 15:07:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB43D6B05B1; Mon,  7 Dec 2026 15:07:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E3E5A6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:07:36 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 801A71409EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:07:36 +0000 (UTC)
X-FDA: 85518272112.24.1D63EE0
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012026.outbound.protection.outlook.com [40.93.195.26])
	by imf19.hostedemail.com (Postfix) with ESMTP id 8A2271A000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:07:33 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Ls9Ku86j;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf19.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.26 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796674053;
	b=htjZr37o5d4Im3cZOmeClVnamC/6WICVKx+0s6pP5+mzfa50KL5yokkjdmpa4F48SlulsX
	R7rHn8O7G7X9LAB2zJuXLm1SjtLa1P17Xi8TN8d/DYbC5OMM6RIyWZt3iJjrNZ0IZVTTEc
	XR1WN2+zqd0Ju4G435igBR87zwaj338=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796674053;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JISHptizBg/atxYryYms+uoRFJ1ywUl+95r/d2YENp0=;
	b=eLpPPNVNepntV5hZo4GEYL/Dk99rC0QXY8cbAlL2mm2Dsw8Qhrv+6faGQWQ0OZzFdXbnHw
	/V9xhkvZHbTcMSmcvbBQAPTB9HAOAxJ8CO7Vhn1LRMms1pmp2mW2fCfXrhbPMDpTuFEaIq
	eXaAUYMv/cc0dL156pgdalIzCSJ+++E=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Ls9Ku86j;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf19.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.26 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sa2WbVv7QJL5EiylSGiJBrukujjfqfRrtIJ48dRn6K0SplwILPCmKwnK6aR6sdb4CCpLHQmUB9615XjbFt4Ww718hM4frJcBfI7CUsa43d6hHOL+Zj4IHrNhcCXtgMzWzi+qrGwy+2gBTBC4VUA3ILCJcZ2+FYDeAYyrLnPPcqmWq5rJfSK7MLfU/vYF8kca0QWkThP3YOwSyCJ28aLRc7SRHOxlBVEpw0RTbcn8Piaepb0EuGKFbMlJvsMRmaH1bP+LmgzBDD2InCvHWc9iiwu1S+YtfmBY4x4JEMc+eovpMC2rMSe5Uweu+OLPVIfmv/BtCo6YT6KK+FQg+A4LPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JISHptizBg/atxYryYms+uoRFJ1ywUl+95r/d2YENp0=;
 b=bC6SXAMvJiJfIA+DkqoXa4qn5HS2UFogCdV60sOzLZ54MvFXfemc+d6Fl8h1yDVLgBHW5xHqC2wh7n1Bdiits6/3tRVVw0AzjhkTt4AsYXj9fZrxv9ctmd8AV8wFS+SiqIaxrzrgtNXYI9Hez1Qr7HnJZJHoQEZbL6DGn6GqUrlzuC936KO9TBO360iFd98IpyEIHIq+PGaCzUCQx1rd/R6ZtSpW4WI9d0aYe2iQoyjOcpGmTDhciNCm58n3Pc8jEuv2CPNZTWLEUFLEpzXxXE5yi7lyH5m9+jpsoDARsRnNUG9m4Vaxia0unsxn8nWWzEB2lDcNUOyJ/hsYmweikw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JISHptizBg/atxYryYms+uoRFJ1ywUl+95r/d2YENp0=;
 b=Ls9Ku86jlCmqiNB5UGT6uio0n7ieX204ML3BP5lfuqreaPYRSfXX408RIcRXEmlvCrulPHXVSTbRJ3+4guQaSF7xg0kL/9AnKgoo91QwTajxD0Is+He9g/GDXiVcgecoIaDl61lZRyKlZhzi0JxdGnR4hrenHlihMW1PjnsK2mydd1NouJh1CdW2E94I4S2eCMeXGbsO5YLBrOBAKiTiUEywW/W3An5bstEKDPGoz+r+2ZyupafCSN1Y5gKWJpcZtIMm6FcN/e+c29RD8+za+hhxulAzmSAu67n77Eqcsszcw8k71OSPQ5bdtfB7poXT3/G63A2gqG2BxK8AmC2GGA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CYYPR12MB8937.namprd12.prod.outlook.com (2603:10b6:930:cb::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:07:27 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:07:27 +0000
From: Zi Yan <ziy@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v2 4/9] LoongArch: mm: don't let GUP-fast follow
 invalidated THP PMDs
Date: Mon, 07 Dec 2026 15:07:25 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <EE459456-3765-4E2A-9BCF-4A2CDA50B531@nvidia.com>
In-Reply-To: <sashiko-outbox-251072@kernel.org>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-4-3d4c746e8839@nvidia.com>
 <sashiko-outbox-251072@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BL0PR01CA0105.prod.exchangelabs.com (2603:10b6:208:25::27)
 To IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CYYPR12MB8937:EE_
X-MS-Office365-Filtering-Correlation-Id: b7e1eb84-9f47-45c2-ab32-08df549db748
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	W6BbzAelF8kJDcusDFa1VpfqDD5LxDoM8SOI7fGK0q9saaAxrlezwjHH5+SCPZfhRmGBZ/ITWA7zZi8B9iRho4N5POzXbOJxJHXnvObxXMDoP8bMXEhn7HK26YBYgrr6QCu4+qdHh1vmfeeXiLfqkcsDmME8vLLgezpNnCtitdBNr/TgdXc6b6/4Lx/Za5rBfxEPsj2oC5NwoDW65R8fTMnS98AyToZWNWZamTkJp5CawfuOo6qowaJI0JFJ5skT2WL6lIQsxsogtprFGhkgLEBD7pGOTKpys+dIDGEQGpvfYwnFQVKERhggwq/r+cL7LsJ8M1XrkufaOhp7aTJSrYkJxt3ImVmZz8z96ytxCX5UdHvvDKmstl/h7ENbNFErR4iFcEfJ3TutLgt2lIpZ0WrwTRLWtG0kwU9G1GuVWdEstvB0bUWs0Rb+TV/Nec57OJ617g2a+FNXBFBWahqrYZ6dhrKPDsKrcf8MhE1YEVMu7WO60U0XinfrTEHVUKThnthE6dxlhx4he8oAWeEKpgUPPTsB2x5Z/MRLwKY4LGstimVBowTPYuFKX5LlIBHRphk3uklo1txv5jT/TPtihtRcmiP2fQammCk27NWM/iq2T7hLiLbHZAWT4Cc7SZeo770YLowp8wH69EjEUJ0v2JwLxHB+h+YrQwMsPIuqjDw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L0N4bFVIN1F5T2F5SGhvWTJ4V0lJUUs1RFJkZ292bm5KV2prZGdYem5DV2tL?=
 =?utf-8?B?L0ZCRUVjSStFRG83S1I0Uzc5UW02TXVqYUcvcm56N2lVSUtSN1MrZDRXTElY?=
 =?utf-8?B?R281dTF1WU5HYXdOdnpuUnpsdUxvMmZhcFRvWHZIZ0hpcnp1bkYyVkNvcStQ?=
 =?utf-8?B?Z25UWk1vZmZnVEZwOGNSVS9EaWdUZ0FmYm1jeVE2d2F4amd6VitKVk9sRWsr?=
 =?utf-8?B?TXZtcEdjZnBqNjBKanJWS240Nmg5Z2VXa0NaeUdyZVVOSXVSd0Yybm5OMm43?=
 =?utf-8?B?WDREd0QwRzc4bXV4dGgrQndkbXBZYlBOM1VHK1FDQ2FwODNKV3FkZWJZcVU1?=
 =?utf-8?B?MmRHMmlWbzVXQjlBVEN6aEwreUlhdlJvZ2IyRUsrMjRXMlBHOGloSDhrbnZh?=
 =?utf-8?B?RG4wT1ljaUZGd0kwM2R3dkxwNDNjNjd6cVhYb0JwZW5maWUzR01hTThmSFJv?=
 =?utf-8?B?VVNsTnpDQWU0dVhNeXJrblhPNzRneEt5VW5ZeWMyOGc4TVEvQ2x1OEowOC9p?=
 =?utf-8?B?SnQya3cvNnNFNGlvdk1GUlR5MFZOcnJMdzFTbmcvM1FzN1BvNGhMRTdHbTM3?=
 =?utf-8?B?cjVFUnJOT09zeFBSWWVtOE4xQXNkMFB6MnVjNys2c0NwNXJ5enE4WkdScnU5?=
 =?utf-8?B?OGFaRUwwOUYxZkJXSkNsZEFZQno2eDVXNEJVRDE5c2VXeGt1NldMT0dqd0sy?=
 =?utf-8?B?V21OUkFkTDZQOXpiUjNiUUxqaDUyY2t3MWVOSEt1eEpiRDhsaklVSmpTZzdu?=
 =?utf-8?B?M0FuZHlkMm1BbUZRSG02ZGFKcFEyYmhlNDJXVnlIdkVsc09xbjNvTFFkeXhP?=
 =?utf-8?B?Uk9Ic05vN0E4aWYwZzVrWXJsT3FTTWhXWTlXVENRWEFYbStoWWhja0lJUDYw?=
 =?utf-8?B?VUppaTR2eXo2anNFcm1jYkwyWTMvNThuK0VobGE0MHpJV01hSUM5Si95eGNR?=
 =?utf-8?B?V3lNL0UyQmFLMXQyY1NVVXA1dDBXRWNsTnd3MVlGNXZCY1NNUWRGQ2p6aXJy?=
 =?utf-8?B?QlBNcFN3UTF1L2hOMWRrNW5xbE44SDdsVnF5ZVUydXN1M0ZUYUlzQ1FPNzFS?=
 =?utf-8?B?bWROSlJCYWg4TktPUmcwYlFPSU1XMkFVMXZTVWozOHlmdm9LSUd2WXhLcHNS?=
 =?utf-8?B?d0xFc2NhMlRzZnFGYXpyR1FMZXZXa0JYeVEwNmRkdkE3a2c0dUUrTVFVbTB3?=
 =?utf-8?B?NnkzS0g2NzFic1BBZWlsdXBpSVYzWERQUGFmUVJmaFd0MDdsK2ZYQlFIZEIr?=
 =?utf-8?B?Z3d1VS9tbFRBYjhHeFZmSytjc08veW9UZjZXVEJ1UDBBbnM1VkJQbGlzRTRh?=
 =?utf-8?B?eW55SVJvYWE3Zi90Z2tNQUFjU1o0ZWpwYnVZbmV5ZEppaXNoOHFtTUovTDNx?=
 =?utf-8?B?RGswc1dncWc2dlpOdGNIdHZUcldzOW9Ic1dzSjZNbHVia1czZkFsd3FFaVFV?=
 =?utf-8?B?RDk0ZmgzTDRlcitrcnNieEcvWG5uY3pUcWRuT0xVMWxBVDlzOW8yeGtSTkVa?=
 =?utf-8?B?aGJVcU1ISzFnNkY5ZkF5eEYyKzN4VkJpWWV5NTJPMTJVRDRRM0JTekU0SUg2?=
 =?utf-8?B?REJrYnN4RXdIREwwSzdHdEp3Qk5MQS9RaGtKYWVoc0VNaU5jMUtJNDZEQkxM?=
 =?utf-8?B?NmRaKzZ0OUw4ZFlNRTNCSVpGWUJuZWtDdUVSSWdMSzNMamFMWEVGNVBxZkQ1?=
 =?utf-8?B?Ulo4SnNtYllNZm9GUmhWeXlLVzFNWnlvMFVVcHpsK3FXMVNVbStpRFBFbVZm?=
 =?utf-8?B?VkFmMjJUMFZXb0FmSnBnTnVQV1VXZFZiVHdYV3NWVGd3ekZNdDk5OWl4Rk5o?=
 =?utf-8?B?RHdYOWF6WFAvNzVjdlNFS1o5UXAwMEt5NGMvYTJtSVJ4L2RBVEVzeEcxNDJp?=
 =?utf-8?B?NVlrVGZ5UUZ5Q1lrcmd2aThXelBHMEE2aU54RDRZTno0OXVZMTRFc0xCaXVm?=
 =?utf-8?B?RVBISVE4L2FaVlZVSlRaZDMwMk9ReUxyNU5zNXoyaFU4bDBzbUVRdjdxMlhJ?=
 =?utf-8?B?WlVHUzJ0eVpva1Z5NEhmODlsRGdidG1SbW8yWGV1TnY0RWlsOFY4UUYrMmVI?=
 =?utf-8?B?TnUwNDRhUWZ0LzhXZUp0Q2h0ZnNybWxES0gyc2JpZFZRai9YL3Q3YTZkMWVF?=
 =?utf-8?B?MERlUGFzR2p1Z2NhNWN3SjgyUVNjL0lHcGhFMXRGYWpzdW1xYTA4Vzk4QzhB?=
 =?utf-8?B?MnFSVVpNTVFqS0QwRmFoVi9sMDNiY3pRWXV3RFRYUG42azNRMk1BaUVXMVp3?=
 =?utf-8?B?aU5QZnhqUms3NHNneVFBMXV4cWUya3h6SHdMZUM3R0szN1hybnVFRVZXZTAz?=
 =?utf-8?Q?9WiB2mQubqNXoJ08vl?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7e1eb84-9f47-45c2-ab32-08df549db748
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:07:27.3382
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PYtsMyIR9LkIHcXbaOjDEo9+2TldzwqLHGGd13LFJuAWf24DKcixIybRp5WRiYfJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8937
X-Stat-Signature: 46qp8znta9b9ohtaqh8j8y3ki8jtpq94
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8A2271A000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796674053-638462
X-HE-Meta: U2FsdGVkX19A0Ygn0HdtD/bi7aD6973P/VJyTYnsT/z1JR+m79kuMZJmsR3n7/N7x7f+pyzfftgZiU3LFdHeWw9M/Axg3oVdQFha0nw59b3Uh2aF20GuDM6FTJnBTIB4Usqfh+w49yn18UrG8bq7GdhcysFl77pUC8RMZvmLMxgn2f1ZxXLAheZtM5E55FvuKLH6UMKqPGTWZAL4RjASXpKeG69G2d7NM8oD/pfRb60JGLEWCYcJPYxKb7hQqJIC9PLmRlGCDNvpefso/Y6zcbAZFa3akWIBQLJPy0aoS9ToZv17vV4SdrIycDmyEVGt5gv982ITY32Omaw7Nman1aRjB5B7IwkSAryGfwCD3uxbveH23Ic3Dc1ao29cnPdVyF/jCbriZSeCz2STHwGH/qm3HizgabRvZBTbiQ7qz/IqKPXBpcOmHEbkSPJVpl+5s+RY3nzVuSgWnHNHXCwuRRm3OyrMUt74zDQDiLGGwri5246HusXTjEx4rYOaZRd2m4nzX1Sxg8oNersUNySCX/SCIpFNloRGk3Z8/aaLDkNiNAiwiUd3OmThflVnlKnz+ao6jLo30csNhQoyTiUI6Ez8K3avR5am82sWeYD3SCT8seFyoxnopx3WigAAwVSXPerrG9N/28/WqmgYauIqyw9KtcRIRn2SOprmuTDl0otuB+2zD7YG7CYndsRVU7dlpE75ELgDOYmCeC9QscJg6pLgx+PHKQ7LuF6+f8xu4yQBhGa4iLqEUS5UT1Y+cQ8yz9B0idpmCUglbg3UG835DgVBJNdg2eJWbKROVDftU/E5ZyWXPiNwtAMMdLiNboLahR4odj7KgrEbqsTstaRjgkPjLx5rMEjJ78MuqlszkgnalyRAvVE8C/Sw+AcKr41HEEYB6e+BvRRTeq5gAb39udsTCnTr3JamcAwpkyzPliv/2g+79gtBbyQRnzQjOf5Gv8vdNMOUyHj8urUKBY7
 DT88OJ8j
 mpLyhorqqdJ6YdJJG/Y35qKSJO3+y3HjBPg42u8fF8/6IXfevonrculUM5SoHMelQ38tUB/4n4CFg7Ksczj82fPKbI6EwOC4X9AZ3awZfTbZZzSVOXtNYMfO+fJtiIvPmpvU3nF24kAT8qwL4YqLse49n7zfoXB4dXLTI3NANzCSeu6BgtkNyOs+RKUEcm45pTKw7/XrOnrLPGlns+AQ0ZgFp+1O4qGVDJshckBfA0V9VLXEmgDu7nhdhM1/o3IiZ4U5irwjx+Hl5kMBL/erZbCSAs6dLKTg1S6nrMI8lc+7D1tNnIxIUYyd5BcxrNc5l8L3B2DaN8mT2G3nXNMj+/ZccCLDdpC+7dJzafY1Du+TN0o9LLm5BWdMh1nc8mIB7VR3vRf9ZHYvTDHRlzFvRVdwVhZvSbmed/r0SYGlrF7qQ85kWE4lLz63v6uyEGhhefVISr+dp710qu9Z2swrhti3fS7WG6rvnjlIgaoT2DFU8Zehpgoo9FeqXkr0C7yVvcGc2busj2o6Z3rfsqadX0UH9TC4OLJ5BDoTKd9xRsoHnwXVVp3wza20O40O983lgNVTijQnfExVld2D5dkLBhqsC4wjJKV1WaZTT4gYajEsWEJOccWrSb60v44ovJkNiZS2YB1M58rJAu3V6Nvqf5P7l1Eb4KbfmTYKkk2radmM4+SR1vJfe3r05lRjMJMusBBXtqMbMmLrkp/oZKnkGd5hGG82OVFs3sIQh4rSNySS5Ij+XHcChHxTebqwMFYw9uDlu523CPWnM7Sgx86Xo9+PA5mFtAlendUrMGmgLASYb1SPo3cJyI7YFAkHRqHHei3+Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 4 Dec 2026, at 23:19, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] LoongArch: mm: missing Fixes trailer for commit ddc1729b07cc
> --
>
> commit 58bf1239853f23352ee5f954933f2c215b85b155
> Author: Zi Yan <ziy@nvidia.com>
>
>> LoongArch: mm: don't let GUP-fast follow invalidated THP PMDs
>>
>> pmdp_invalidate() does not change a PMD to make pmd_present() returns
>> false. So the generic pmd_access_permitted() returns true for an
>> invalidated PMD. This allows GUP-fast to grab a reference on the folio.
>>
>> Code that invalidates a PMD and then decides whether it may drop the
>> mapping relies on GUP-fast backing off from an invalidated PMD. x86, arm=
64
>> and powerpc already reject invalidated PMDs in pmd_access_permitted().
>>
>> Provide a LoongArch pmd_access_permitted() that requires _PAGE_PRESENT,
>> so invalidated (and PROT_NONE) PMDs are not followed by GUP-fast.
>>
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>> To: Huacai Chen <chenhuacai@kernel.org>
>> Cc: WANG Xuerui <kernel@xen0n.name>
>> Cc: Jason Gunthorpe <jgg@nvidia.com>
>> Cc: John Hubbard <jhubbard@nvidia.com>
>> Cc: Peter Xu <peterx@redhat.com>
>> Cc: loongarch@lists.linux.dev
>> Cc: linux-kernel@vger.kernel.org
>
> [Severity: Low]
> This fixes a bug introduced when pmd_mkinvalid() and pmd_present() starte=
d
> using _PAGE_PRESENT_INVALID without an arch-specific pmd_access_permitted=
().
> Should this include:
>
>   Fixes: ddc1729b07cc ("LoongArch: Let pmd_present() return true when spl=
itting pmd")

Will add this in the next version. I am not going to Cc: stable as
LLM cannot find any related report. Otherwise, let me know.

>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma=
_uaf_fix-v2-0-3d4c746e8839@nvidia.com?part=3D4


Best Regards,
Yan, Zi

