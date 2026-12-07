Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7536606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sqL6c04P
Received: by kanga.kvack.org (Postfix)
	id D75FB6B05B7; Mon,  7 Dec 2026 16:38:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D25FB6B05B9; Mon,  7 Dec 2026 16:38:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C14BB6B05BA; Mon,  7 Dec 2026 16:38:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2B5E56B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:38:54 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2D21AA02D7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:53 +0000 (UTC)
X-FDA: 85518502146.06.1E9A283
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013004.outbound.protection.outlook.com [40.107.201.4])
	by imf15.hostedemail.com (Postfix) with ESMTP id 58502A0007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:50 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=sqL6c04P;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.4 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796679530;
	b=X5ShAgZ6ANI/JdOEhxC8aEXGU6x67S5J/Rm0fYrTFpFGXmMus1vgonjqFKC66lYCtfaVxZ
	sPJv3sFFPeXhbuMgxvevKxqI0cu2RjW8E9iDgKcTdbKCcIgHLWQJ4QbU56c0Q6NuuXdSJD
	GZPhh6/w4ySjXDIbIm0VQBoORre991g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679530;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yiPIw27B1svJ5+4mBbHvKjd6TAqpzgAInzDOuGa1luA=;
	b=3jUSiQ3jLPIvbvXPQRnk/DTrUEjWgxYaSLJbX1qm7TL4BVRbvYKwK4SyfROqZ+IIQh6vUt
	0TPIV3GR2e2bDNpGrEogqSHWgVUbGQSbYFsjULGbSNWLLQ7FLEj2fj88iZTA78ehXq2chP
	H/XLqfPYec6eIVEb7j9z44vwBC8XKVo=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=sqL6c04P;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.4 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vojaa9YVRmDZx2FQcO9kTGgSySuNUbV9X+Efkp47ZYu6n/KpnQt1RFBJuBAHAAFpF92KcaVgaBcVtyClKT5bTWm6S6MsOuGeQtSVkxawNGKdUgU7xWhUVzFQxTqE3KZCKLZeKQ+S9qFeFPgrQwypEgSkzF3FCQgkDmAbe7rp7b6F0TJN9o4NRI/auCkjaTZSoxWrzqnleqk4OeN5F5zlAxOMd0gTWrypgRxcvNN6KEpev70wZtLBG2CLIPLV55HWQ8wWzIaVO0+1PVQVPHda6hbYYgbW60HBXR3fFtcn8cod6iD8Bd9pZ8qpLUYP9606/CoTxKO0za8OseqYvNRuDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yiPIw27B1svJ5+4mBbHvKjd6TAqpzgAInzDOuGa1luA=;
 b=ay7twreOBfIrxrqp/EVtboID2KlkcySS3TBNbhuAs+DBrAMhFbMrlGNUzM5M6X+0+KhENS+nWJtKh+tCU+w05CkGA7Mrm+78sSt4vBE2gOXuaZALVT+0DzM9J88o7gsHY3LsIG8qrv4pVgRrBQOcaNeasTzViHpZOCq11zWM7L0nrcwWGFy5yQ5HNluSs/VSJgOZiZjHJL3LR2xxEAelkXid/be+pIi2aB460uvG5iZDOQxdntDWFmdtVUR3V9DlZafHVvnW6PPIkhHYRBPJzCBpl9XsUNKfOZ22QSVu6lM+kr4BXa+0mwxnHJNX8ViAkN/c6SzSABmEVmhnfMAKNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yiPIw27B1svJ5+4mBbHvKjd6TAqpzgAInzDOuGa1luA=;
 b=sqL6c04PFYAEZgd0A/a70bN5bRKhmxdYh+GpflEgfpYIpgvHo+QWOZ6mJGrgt3mMc6YBbnL0zzsvfNtofVxVjzLUO/aXIxpNP11/c7YcRYz7aBPgQhPyeJVv4UfqoO61SLHS+szV4B/VTQ2RodCVzdtmhHIxnswh7QA5gJ1j65XeDULy9EHg0PWNX93Fcp5B3CpW0TPJLNFXPrb9IUGukAHy63hQFVXHgpdyP+T7UQItbtJwpic0cqe5MzXAS7uwdbx2Z2qYOAiNgapaynTCpRDCghhFpy9U2AeUkde+JjS5MOGQd80rhNHkOO/DTTZxamUjW5f7demCoSVT/jhNdg==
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
Date: Mon, 07 Dec 2026 16:38:05 -0500
Subject: [PATCH v3 04/10] LoongArch: mm: don't let GUP-fast follow
 invalidated THP PMDs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-anon_vma_uaf_fix-v3-4-1f2bc85c5583@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Huacai Chen <chenhuacai@kernel.org>, 
 WANG Xuerui <kernel@xen0n.name>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, loongarch@lists.linux.dev, 
 Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN0PR03CA0017.namprd03.prod.outlook.com
 (2603:10b6:208:52f::11) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: fa86c69b-06d6-4d91-cf25-08df54aa706a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	w6lGKKw2/r9xSAvN6XX5sVAgXUwjzothYxq6sjH06sEeWPiv1vjDU1seZRPWrTjitrrtfXmQZDVFoWoP4WVwIJ5s3sw+IeTXYij4uoXKHTb8AVUJhl3OJGN2+rcthxUuruvfrTb6K9WjMkKAMZY10mfTPTJwcEhOBUkmaV0xrsJ7Br8v4PjSwRYz1UQ0hkeoyqK6qHetzj3AgrUrdWHMljTggCQaVrYOydSLet0XfN+BUqOY6Hf8MSw27H/DFM37GdmFnNEacJJuIIFNJSnzsWQVksSAaCax8ZK4KQaL5DBN6cN5rU0gm2UYYNw1jP5TvkTcUSL3jXDvdlY3dZl63by3tUmzOM4P3YVjGKIR3Uo8oAjDjYdD6T3ghZItGNWYrHL7gamkNm222qBfHR7pzu1WYu0+vKKb6c55WqLnyvrehuTZoiIXlbMvv1f+VfXlyMePvry4f7K/276OIZ2JC7w/zdQt1s1vacFrslEiHEnA2c5txbKLksPKoesx9GTYVSWzJZalI15WFA7vtUdrKsnzqV0Xj8RsahmguJSSMC3qjI7Pw9/urQGQbp1NOmOQoZYmzsp+5+tdT5nId4rmJ/k4zbevBLDlsRsIgp47L6K4X5/pMjpH2c1AQLYE+swBSsEOrprCBUOCA0K1UrYHuUQup2g0AyNxGVcRcThELy2H/9Vvgb4DJDAlHsqMc84stO64i0uoLYG8b40dNbrkYw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VTU0S2ZmT0FhL2dhWS9VTFllSW1hbDZtak5NM3luT1pWc2VPM0VFR0luRjVr?=
 =?utf-8?B?aEM3dUNxTHFPcHh2QVA1b1pvOURPWmptVURPZWl3VVN4WmlZMU10UEcwQmxl?=
 =?utf-8?B?UUxJWDhqcTFtZEEyR0pmMWlXbCtrR0doMWRjRnNhOUhsS0hjWTRFNnFiQVlw?=
 =?utf-8?B?NzRNWWwzWUQzVXdFVjN4RjRMcHR3eHQyRElXVkhSSjRwL0lLS28vZU8yQ0pV?=
 =?utf-8?B?OGNjZ3lHRmpmMm9CMi9KL3ZidEdaSEsrVGFTZ29taEg3bzg3NjNXYmx1VVRx?=
 =?utf-8?B?a3ZBZ2pGWmVQdlkrc0lOeDEvZjAzdFNzU0paWFlPZ3pnVjVUTURyM2ZmaUh1?=
 =?utf-8?B?YUR4cnpkb2xzY1IyWlR6SFdFTTQvTDhEZ3N5Y1NpbEplRkdydk5Vc2g4U1I0?=
 =?utf-8?B?b0RQcjJha1hWSnVTM3c4OE0zdjVGT3ZDSlgyU0pTamh6OWp0cHZGWGsxUHV4?=
 =?utf-8?B?Nkh5eHJwdktSMGt1N1NOVWZJZ0VHQUw2N014YUI5WmlKVS8zc2czNDhlS0w4?=
 =?utf-8?B?dTBNdExRMTVMeTVReXg4T25kdlNiN01qUGx2d2JLL0xReEFEcHZpeWFWcmlw?=
 =?utf-8?B?Qkt4LytZQmhoTEhCZWlpdnF5RTZWZ2Z1czFaUjZUeTNqc01hTDJNclJ4eWo2?=
 =?utf-8?B?UDRjbWtxL081dEhkcWtjd2FlUmhaL2N5UVRibnJLdGFIajY1R3pqQkd5WnpQ?=
 =?utf-8?B?TGNIWldYVXdlSlc3ejNKUko3RkFwOHl4V2FWazZOYm9hNmpEbVdESHMrNldO?=
 =?utf-8?B?STdMT3VyRWJDWkFoUGt2K095bVZ3ek84cjV4bTlVdnZtRi9PcXZCQmoxZ2Zw?=
 =?utf-8?B?V3MxSmZGZXBKOExXMzNTcmxlQkNZaXA2Q2xWU1VzVjhTMWsycU5QTUpGMzZK?=
 =?utf-8?B?MzRiRFJyU2laQTIwSWhKMXphbjdlbWVQTC85czNoRGVvV1Q4UCtlNjdiTnVB?=
 =?utf-8?B?TVhseklQLzdJUUIxMTV2Q3ZzU2hvTmxIRWtLSVlJYTIwL05tTHJUWmdRTkRW?=
 =?utf-8?B?SDhjYUtmRVdMOXNWUDhFY3pGUmFaVENLd21ka2xRd0tMaDhzcFpNaE1HUDBh?=
 =?utf-8?B?Z0w2eWpGTWZla2JWU203Q1FQeHNPOU52SEt3cnNuZXk2b0o4eXFLWWYzRVpt?=
 =?utf-8?B?RFpDemdmbWxjNWRkQjl3T0o2dll0SU5ESGl3V0R4NGNqaTRSRnM1c1hBQlVy?=
 =?utf-8?B?YmlpQ2JuMXJoQmpXRFRyQ2I4bjF6VnphU2N3OHg5cFBwaHMvVFFHelRLSlJK?=
 =?utf-8?B?YzNsVW1XZDdGOUJMUDJSeVRFd1Bscm4vc3ZwMWt3VzNTYy96bktxZkI0TVZp?=
 =?utf-8?B?RGw1b0FDN0ptajRYcjY1cEpCcVlDaW02VWRHZDhrL0hZYmd3U2JZZUtSdnRw?=
 =?utf-8?B?dGNaMkprSEl5bWFFb012RzBCaWZKQlNvcFZIZTV3RTVQUnA1R1ZGNCtFNHBs?=
 =?utf-8?B?SHFiZmhzczI4L1JUVnBtL2NmWUtmVmFXdENmQ213ZHUzSkl3MmZxV3ZDYnUw?=
 =?utf-8?B?d3BjdmgwaGlRa21zcURQeG1aZlFFKzlXNGlUVitidTE2REJCbE9lMFFaaXBR?=
 =?utf-8?B?d3JJVlBreTByMVNCTTAwV0pVOXVxeXhlWTdLa0d1QkFWM3Bmcno5OVhjeldV?=
 =?utf-8?B?N0NJQVY3UnkrUUJ2aGtmeC9tRzV2clJVcjJjTkNxVXNQcERkTXNZemViazZP?=
 =?utf-8?B?dXVZQ0RPZ3BPenNWYU02bGFUUGtRM3dDV0ZpY3BMbThjWEJjSlpXYUhMUDhB?=
 =?utf-8?B?UWhOQ01jOWdCYUsxNVk0bXk4ODJiNll0dDl0OEFyVEpSbTYyTFNNejIzZDhq?=
 =?utf-8?B?bXdJVkpkV0o1Y1F0VzVteGc0czZkcy9tTFp5R3FERlFsZElNZnNVVCtVUUg2?=
 =?utf-8?B?d1QzUVQ5cFpnaHR4RDQwYkY0TEh6WUFJeHBIQm9iUzEvTXQvdU1qM3NsYVJa?=
 =?utf-8?B?Y2xob0QvR3V4RGM3anRPcWhyd0F5TkxjN0NuMUlSNHlJUlFRNmRSdllaQklp?=
 =?utf-8?B?Tlo3NXZIYUJKcGtqSS9sSE5HMlcrTDNqaDNPT3J5Tm9la29FM3BiRDJUNFEz?=
 =?utf-8?B?SmFxeFRVRitsZGxCTUJjVjRhRjJEWlpvd1Z4SVBWYzNURmkrelBPaTdXOHQv?=
 =?utf-8?B?bWV6ci9nOEV6NDdHanV2aVhRVW9CK1FGWmM2UEEzNFI4cElTcytWQ09IMGti?=
 =?utf-8?B?ejdEbmRiaWoyQVFyUklra1pCWURvUXM3Y25KeS9WNTczcVFab09TNWVGYy90?=
 =?utf-8?B?WmcwZ3UwTGwrK1MwTHRnTW9FYStRMmNoeExXZzVINC9IeVh2REcrcnRrb2FJ?=
 =?utf-8?Q?4VFchtaH1hPpMq2cZc?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa86c69b-06d6-4d91-cf25-08df54aa706a
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:31.8243
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6xnoEv41iMnwTPJ9ZGfGlLNhEAx8p2QmLb8L0woFUF0uRSKOU5zRTGZqMnc9RGvT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 58502A0007
X-Rspam-User:
X-Stat-Signature: cjhhegiofbqo8h46acs1kjhqaa7fxspj
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796679530-818821
X-HE-Meta: U2FsdGVkX1/eGXyiTcnpDuQE/f22JGYrYkAMtSU34gUgWZ/7IFqEGVxDJP2CsFC7T09yHDOjO9YKnXTCCLSpzurZ+t0jYhkWE1+lF//fxYDC1vIDwIwoyQ5fj063/pr11c2Qt/eEpEmf2VUmrkI7KJpj56gWu6plMayG/h+8tpj/bPjcLDDZ5ankG4B8Y6q7u5IkrJ4DmSabVJ1O67e3JG9jpx21uTNGsxASAT/isalhRH4tQ4uHXwGBwZY8DfU+gmcJlOQCzjPaPOEb08wz4Ex3wFnZ3NyNivPdcnlmf4wMY9wS/MkgUmZN8j03k0fWphgklc8jwPOIlLyjnH7I+KetH14EWofdP8/RV4Ny84jO+NwD1rw7fR1s4ynVoVhJwhcMIfK8/YMLzU0TwPp/22DBWFYaGo+aB6fnfbF12NLxwPwC5M/NJEaDr4NtgrcHvTKSY3PTooUW5dw7ZKMMYsmZ9MSuBGZ/GocmAsCsL5VXJLBJKA9P4HcI/xtR58raF+Dtq1QjOZRq7jSEpC9+y0m6UZI2WO7Truz0fkS6NdlVxBbKOFVu/rFPS15WMO59woHiuwq6gPzLQV7D33poTBLLksn7ztHRRckFx2Xw7nK/nsVLI4THLs3288PscCw8fiJ2cp6ndn2yYWTxLXXqcBzTYJLXPUF0JMzHunzyGImVTmIXu750djzktWCDOOh4X4QON2yr7UxXohVcOtPT278ubJssYHAhNxODNO4V8V6GhDfskblwBSskmEi6I6wUHDBu9aHxTml7KSd9eVA7xSakBCl6DxdaLOKdN1mDvF0qUYy4pjv9iLbzemwtbqJhCo8/JBnNqES2jF/wyTO4w/L8DoaKfXwhd3ca5yhvr8kIA2MZmTo1+d3hoGFV4u1Ds490XZQVFt5NEHyMUD33JbSeNQpVwljB4RwBe2GtgwK26cW/le7VZtQ/RP8LZHHq4SEYX7Kxc3yb+48JXZB
 9hgdIBxj
 jOSXAj5kNAim+OHrmFtoIqaOZMp9VDIqfD5Nty2CuLdWN6glrUgwPYvNFPdjuU3+8FFihavF+jiHZKWcq9Gz4PG6OfuVUHAmSUhyzepty9+agHMnbJOz9VRgSMsStltbmoc0oamYvHtFE9nSkMtxeWkSyNZG+B+ucEDzHnWGVEMPOhPAeTzsqv3dMSVWvI1Oo/f6v9vQzEqo9rdbAXSP+KNA1kHcb1QEHlDE5z2h13AJkixbuaQP3RUkEcaOh2tN9/2VZw+pH7aFKOcJtm/gq0Df7VRlJlY9Zh+h7m6bwfXgoOelCoZahUJgugcQQ0GjEBBLbzRjtMWqzkTPpHLNsiV6Xrbk6vHsLgLKc9tWbVHehsh2zaO0pLT2pRlAWdD7YY2isj0KFbcYVW4pEOWK/EfAUnsPr3gLWQ7iRl7Zw8AtQ1QGer/NY2uR+qjF0k2yjHBAkbyi2gnCSUyy4S7TsW/uIUQVUcqIo5+PLTcrsjoS/7MGjs6o//vP65SRb0Wg76T1xn66nk7dqzIBUMv78XWlK49fp+XS6gvoc8DC8vKP8gtXVMirBpQDmkwuvubNw2yufP39es1z8M+0jXTiexksyYNGNBJiE8UEFCZbXGKObhUcqhXwKNFAQZG6i5vlaD6LRM9M3ygmpQjBI8ta8om/2lPWL6fUD6dxYX38BGwSTjaxAEK2Wifqb8ZuSVX3PgVJceYabfPtIsFrT7eZNz2Hfg6klsj9GkDC90AioMtLYC7CtN6HlAb1BMtJpiBDsHd1A12epHwe0rUM=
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

To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: loongarch@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Fixes: ddc1729b07cc ("LoongArch: Let pmd_present() return true when splitting pmd")
Signed-off-by: Zi Yan <ziy@nvidia.com>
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


