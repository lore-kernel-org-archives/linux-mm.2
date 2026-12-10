Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCC7B606A681
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h4dc4gKJ
Received: by kanga.kvack.org (Postfix)
	id D5BDF6B06C6; Wed,  9 Dec 2026 23:46:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0C116B06C7; Wed,  9 Dec 2026 23:46:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD3396B06C8; Wed,  9 Dec 2026 23:46:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 46C2B6B06C6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:46:12 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A37501C3F20
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:46:11 +0000 (UTC)
X-FDA: 85526836542.05.9A3A074
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010060.outbound.protection.outlook.com [52.101.56.60])
	by imf11.hostedemail.com (Postfix) with ESMTP id AFC2840002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:46:08 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=h4dc4gKJ;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.56.60 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796877969;
	b=pSFl0OGZtgxy1szyi9s+FYiGrcJ6es+3J3DVmksiESqUNkXJpRbmfM3Io88qin6HJ8a80h
	iBiEKlQeSTD78GeZsOSZYisfU5vrzdREV/aZP8G4KimSx4QPS2hBgtN+VLCMzzqXKFXs+/
	hYwRjH/s3dPire+R88GIFoQ0K6FoIJw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796877969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2/pBeHzJFAw4K8UumYAb3WwhXI+gM1J3j3F3RfWe4ss=;
	b=55A8w+f7Nqpg+GUjs/uKOFjchb0M6uQ4su3tp7SwZ/7Z4x6msa0gWZunM/UReTVP34Um3k
	FtaeWmKSTlhb/ZqwpabR+5DfvfTIXCGdw7RkCDQoWPxv2FY94OgzZ7+ZkH/BXEkywuU/pv
	k1UGn+U8rJGmg9Np5t0hBKbo+Cgwl3s=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=h4dc4gKJ;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.56.60 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ymaM6j0ar0OcdhHf5k90PBHAmjXsp0yy+QqfMgbOxmNU+ieys9U9i4vgUfFmipx/M90NmwIKyHkDEDvlfqho5SrJzblVkDes5nyuz66Ar05u1fZquN45eZ7z45ROH7Mo2ctxg2hLGjyRr0Ipk8esr2GvihxB3UYX/Z20O2HzQPxHevIFqOCL42uwBdqgteo+cEBIliyQJOUUASh44IXPswhxXZC4d2qFessOljQcIb70oDMl3Z0xCSd/LqxYYnElTD8D1WDLk1YkkBgxyMxBWYmBpdYwjA+k5eYV/j83oiCDHnOUFgAtqNiMSVNJRc/5gi4p1I+gxW/lA65iIcIpXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/pBeHzJFAw4K8UumYAb3WwhXI+gM1J3j3F3RfWe4ss=;
 b=NoCnuu64n1FqzKZhZ2I/YVSrt4nlB2YcV2XQMKz5WTqVBOxA/X2ZkYVaeARthqnE8fE9LWjJJ9epGv59ZrkE+psCcMEtihKQaZRk7ZdeKFlJ+lK28HK9IYZJxY48iayiUeuKXkemYxwSMu4rjIQhxzvdYWYYrnR+mYeWJ+Ejb7/uvaTdGJFwhpyVWOUBU9pDaYoYgK3XyofJvUvyZP4dxOPGWighLR4RjUM83A3ZQUGXFjUcab3Kmz+MNXF7glo9sl3wtbg7clgTFR46Tgr40es8UVWvhSn/LyfVFBbwXCe7XcwTduzK2/inyx2KFaEyEZVXr3mwDpU8+oJZ1ODpZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/pBeHzJFAw4K8UumYAb3WwhXI+gM1J3j3F3RfWe4ss=;
 b=h4dc4gKJjYiwCvr6eNdCpKw1mzVKrWhUkBHMLVclYwKqrQr4l7GDfCrTdaVJ9BjkaeelyRmCrXB6Ld5GXdAyCB3KJrJWK5bPSnpUBhaSB8HVQfKQzzyY4t3DDNploZYL7AKpyaVMN1PQBZ6NEnhqnXGvaFapf7LiFyPM10SS/greeqvVEp6w/Iqv9Bl+WNc7Ue771jp/SwEcwHbL/fcU2RBu/Hu3EKxqOJMGTU601klBC46raiNKtYc5ttjzL1+aG4dvCpCoZEUJBiVq97Fb3TcvavlpZyVQok19d4pm9nsIjDUbBnPD2bxlnPKiEtRTqHalOqMba8vsgIf1gpj96Q==
Received: from CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6)
 by BY5PR12MB4322.namprd12.prod.outlook.com (2603:10b6:a03:20a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 04:46:03 +0000
Received: from CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b]) by CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 04:46:03 +0000
Message-ID: <6225dbd3-433d-4cab-97cd-68d7b40d0fd8@nvidia.com>
Date: Wed, 9 Dec 2026 23:45:55 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
To: Danilo Krummrich <dakr@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: acourbot@nvidia.com, kvm@vger.kernel.org, rust-for-linux@vger.kernel.org,
 nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org, alex@shazbot.org,
 jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com,
 kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org,
 alex.gaynor@gmail.com, boqun.feng@gmail.com, bjorn3_gh@protonmail.com,
 lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com,
 tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com,
 cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com,
 ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com,
 targupta@nvidia.com, linux-kernel@vger.kernel.org, zhiwang@kernel.org,
 zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com,
 kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org,
 "Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
 <DNEJSKBMT41Y.3VPGE58EAZW8L@garyguo.net>
 <DNELYPQW9PSO.R54RDG8332UH@kernel.org>
Content-Language: en-US
From: Simon Song <xinmengs@nvidia.com>
In-Reply-To: <DNELYPQW9PSO.R54RDG8332UH@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0167.namprd03.prod.outlook.com
 (2603:10b6:a03:338::22) To CY5PR12MB6549.namprd12.prod.outlook.com
 (2603:10b6:930:43::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR12MB6549:EE_|BY5PR12MB4322:EE_
X-MS-Office365-Filtering-Correlation-Id: 1aabaa33-57d9-4424-58d4-08df56787ea3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|4143699003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	TbEpA1iUulfwRnECGEa/VOUnQZ4iJx40GzAbtWGamuNzRD2xZW0Hvtq/YpfXIxHh+CUdQk8xVzKjHeLFal7M9gy9zyP5Fm7LffP/au1R1VjYMzwIsPu2I6xbTOuIkcmu1hlbuyIhT0ufliDVy6ru6djJaqmFFm1hULaxLXpLkOv9+mhnB6uptjzXcrdxUjM6SQUhPEwynyLdhwOI4/fckH35HaWcTH98oKyBGDmly04qyuzHU0dUh8G4vPvtSwmJKtGHSQZl43tKpxbxWxR9agoPWdYlW/50UZEWPGTkuatKbYrKWB1a+19eClEFbdl0EGYOTU7QukxuNlEf0DKJvZmWMjgFibc1ImT3+6HKrm7cM5OHKoQ0fDvBSmp9tCLJAXl4jiCCEUFSVewezivA1e9WUHcI6s5r+IIGijXk1Ex/XbF9S0RXPKkotB9CaiWbgZVTGop0M8rtBIhNCCw4FD5lepnKAopylLCSuTDHoU7QfJpUl62wovdhPp8Lw4kOI9xILG7iGPCH0TgfY6+Sy5C9ZkeUOnVXD8VDYS+3LfwBoNFOoCk9hOLs6//IA4booh+9e8FPgmlnGGSxirDKlwebUmm0g+WDZSkwx+zbfctRkSKZfxswK98puT6SEbZcwC59WRAiK15nUY7B9iQ/l1opkoiQm956nE8HiiRRfm4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6549.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(4143699003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SVFjK3c0SmJhbDdnM1U2NGVvNzJ4ejFWQ0ppZXlJWFpYczk3a252VWFSMnY1?=
 =?utf-8?B?RWFkb0NBVFJmOEpyMEJKU21DVFA1dllSemVacjJTU3Z3UStnd1o0TlJhemxh?=
 =?utf-8?B?ZXZTMisxU1hSZDhhTCsraEtxa0I2MzJVV3V3MVRvQVNzY3k4dVBtYVh5MzFp?=
 =?utf-8?B?VjNSbGpuWFNjZStSTW9GM0lLUDduVjlDNW9pN3BxU1ZNNmMvVW1DUTVkQUdo?=
 =?utf-8?B?NFpQNCtpYUZpVXAvZWdJNEQ1TEcxRHYxejIzTHkvL045QllYMFdBeUJPRzA2?=
 =?utf-8?B?SGgrcVA1YmRkRjVmQkp3MDNjSmpHU2dpTkpzOHM2UURpR3NtNjdLcTlDUHFG?=
 =?utf-8?B?VVBYeGo4SDVjYkh3S3Z1ZGRKR0JSaUxnZHpVN1pJUEt0L25vNUo0Wk9jWXB1?=
 =?utf-8?B?NWdubXcwdzFoOUxvSmF0emxUcEFXc0xtYXQyVDNoNGJIKzNtcUl4RGVXSUQr?=
 =?utf-8?B?UWszOUgwVjk2K3NRMWN5QmVJajFIbFJPRUZVZ2xPNVc5N29QS0N3aytjWHZN?=
 =?utf-8?B?WUdLUWRyNXZzRVFFd0VWNTFtUm5wdFpYcGhJY3RiUy9PbzRWeTdleHJ0VFB3?=
 =?utf-8?B?ZnN2WUxMZ1NER1BxNTJhY2w2MnZlUi9zcUVWYXVIQmZEU3MyZ3BqVlBBMGRR?=
 =?utf-8?B?NFgrTW5EUUp0Z0NHRjE3T0ttcmU3cWVKR0FFbjVlOTZ6SCtWMlhQMU5uNzRJ?=
 =?utf-8?B?MTRHQ2pvNFBldWpoMkZML1JIckJUNm55TEZYYS9tRlZaY09LeW14YlJXRHlk?=
 =?utf-8?B?R24xQ2pWL0xuRzJhQzBubTFTcmlPaENJOGtkTmRzdkdzd3A0Nm1pMjErekZJ?=
 =?utf-8?B?dkxNMXR1c0VabU52b3NxYjhmNk9Lai96LzM2cDRWZ21ld3V1bXJWRmlyNHNu?=
 =?utf-8?B?aDM2YnJrOGxMRGwvY1FIOWRVY05wTno4ajFFTEJtNXpKVmlSZXRGSlR6SThE?=
 =?utf-8?B?VHZLUGJ6STJqNkJiaUx5TnRXTExDb2QxRmorL3N4N0ROTm9OcTA1TUV0MzZG?=
 =?utf-8?B?dVdUUEVGZG1hR01vRkFQLzUrT0dreVJWVXVZVDBydHBOY1RKdG1mR3NJd2hi?=
 =?utf-8?B?eTBHeUlaU1ZUQXFQTHVKaFg4NWdyb2RVdjZseS8rdWhDT1RxK01YdzVPaGdY?=
 =?utf-8?B?RFpISldBY3lrNHI2V21ySEs0a3lqdUpKRFJtaWNPNVVTalVWZ2FYTUNrV2pu?=
 =?utf-8?B?YTdkZm40QzE0bU44d1VIdHFHVzZUS0xldEZENXhiZis0U2JjVXdpK2taRnQw?=
 =?utf-8?B?QzlhajB5ZmlvbkJ5U25kbmt4ZUIvMllqalYrZjV3TTNuSkxxSUduMFFVUFp2?=
 =?utf-8?B?NEtxQmFCMUU1NjJmODJGWXdzMDFzYjJnWUJiV0tMVmtqNG9YbXg1Uy93L25i?=
 =?utf-8?B?M2NIOGI3c1FIZHJocXR3dFpFaktLVjhkdnVNRlB6Skluc3V6bkliTHJoUDhv?=
 =?utf-8?B?aG5rb21TeXdIbkM0ZTFQSzJOZlhwUitBc0RkWXVyZTRZUVVLRTRNWkEydDVl?=
 =?utf-8?B?ODMrV2RCemhMV25ScWIxNzBaaE9iWTZsUFV5OVE4Ly9yQ0xEdkFPSm5ONDlF?=
 =?utf-8?B?QnNNTzVENGFpSUlmWTNDenJGTDZncWczVXRaVUZrUGVGN3JRdGF3NFdkSExk?=
 =?utf-8?B?M2Q3QnpDZmM5cms3SHdmOUNaMHIzSTI1M0ZrL056dXh0V0tNaW5WT291dzg2?=
 =?utf-8?B?dnV1NktVUndseFhlSjdYemphVHdpNlNqVUd0SkdmL2ZpQ28vQi85MEJ2ZjRE?=
 =?utf-8?B?Y2JVTUpYSUNQZis3Qm83SUdkMHB2T0N2SWhVcTVLcVJBVTlWUDdwMEpXNFNu?=
 =?utf-8?B?MEk1dXRaK2FXZzVDUTdtVmViT3RMUkJHWXdpNVlUeTRPYmVDemMxUS9jUTZQ?=
 =?utf-8?B?bmNoalhVZVB1M0hsMGwvankyamNGZklXbWpsbXRwenFvWm1lM3ordWFZV0xy?=
 =?utf-8?B?b25IRUZ0c2JPTkJkaTdHQlcwTGk5TTVLcjBIZVFJaXlzOUM2UVQwNlpUSCtH?=
 =?utf-8?B?ZUljMmpmaUxWa0svbmMzM0dDV3BOZXFSd1pHWVpqcTJuYXF4OTJoUElEdWdE?=
 =?utf-8?B?Q2FtQW8wMEt4MjgvYW94RFFwOVZLcXhydGw1R0ViVEN1VS9pN1RMYUpqZGhS?=
 =?utf-8?B?R2JJZEJoRytQeWNrSy9zdHlTeXozY2F2YTQrQkR6K2s2SW5wYTdiSitMN3R5?=
 =?utf-8?B?VWJRa0lXcTJ4UkdsdlJWODBvYmhaaHl5aVB0Q1A2cU05Ry9SOGdZVXlDUkI3?=
 =?utf-8?B?eG9jU2s3ZWtlbTlIWXRMZFNGNVlOb25scmxCdS8zRldJUnZLd2R6am1LeDZV?=
 =?utf-8?B?d3hLS3ZrSGpaV1JJc1NUVU14NlJQM0x4bkR1eXFudG5CR2VFVjV6QT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1aabaa33-57d9-4424-58d4-08df56787ea3
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:46:03.4293
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P1LkNyKSdrjBq6vz/ohRvHwn5C0xxjDSA+IxDqKKMCNuDOAPFIPqcInyvGLw7zBslDaiYFBxmqBuXzT5ukgi9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4322
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AFC2840002
X-Rspam-User:
X-Stat-Signature: 36kszoed7igbm78bojp4u6uef93y8c1f
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796877968-90413
X-HE-Meta: U2FsdGVkX18QKuUxGHcrtt7dfwtihCr5HHLaLHERq+yhgLr5bcMGh7RiddoGPRZVyfb1Vrde03ftGnQCxLjlv5zHwPJ68qASIXjJT+MoNV61SM95zbaI8YTjW7L8fQjwyA4zU8vc4Gx0F0YFo0SdrFaACL8fXzxS2DXL/9u0KCLBEs5Ksr7qzfy7osr6W/DXAjRvBMN8ybJ68jI2mp39B3H/Qex2bw4RmZJ7Ov63PyYmYmS9ScPfo/ER8YXzUcZalvTP0XXGyFc8fnlaWBHkPPE9uwd8ywN3ebmqIv+nTJe0O6QLDCwq0PchrHwwZgrD26oLwYF+gq2vf8s2NcaUc/SbkmmQsA3qAYj40KE6Mwxxi/PsaGiqpIueiEk8KP5CALxleGmJCkfaJHpZy8caecbMuhkh5mSJZ1ZqDSIHaRgwlxP4tV7AlKr+Y31AUtxA+8jLdWBffWbf1vmPTLXSzeDRg/lehYmECgsW+MG9L6veRL8yEgg7UDU1Kk8eHmsOtGhmKVWPku9S/MGNJ9VHvKfOnE7e90hW11rM24O1miJ4O/ilOvxXMZK1BE7+RhouDk0biGlqK4lpL37aZayAz4Q3XsBqJDBhs/PdECdo2WIwDbq0mM2dqk7E13f5KbRfcj63Aa/mPbkmVRqSaoxlqzWhmMde9eNtR363DcIwb0IiCyEtBWqDk7HQ6xvtGeSs2ttCFRGolHXjv46k5wjWwdk/M73DENp4yrWJjPO9un+05f/Do2t+NUaoijE9EfeZ/S1ycTx4AOBJQJqT4Kz3W4slDUUHKZ0RMT9lyKMvZniETBMNrPTzFwZ9dgouVkTc7tDQuGjcVoC6yAoimS7i6mDQluaCir5gGUWAC+Gq7F2L4n6cmLRGUBRuvtbgJDS7U9EKffsSz8L/wQdl0iCjdwj82jMSg9ATqrvXIXkrY4AAMcnAPyEtFuvwJGJu+rXr4oPjie5uh6TdBX0TfbX
 5SfZaqWD
 VtcBWFPHQrjJ3Yk1UtzGq20Rl46f9lUryT7w7alaGXj8uDDf7NPLbgFe3Hv1pgEDWiIDk03/mpQs1Vyj2G1JsiqGZrBjfcJZzxZsHniR+DB0krEYKud1frVdvtMrxIFfkgwQj4dS2lSN2GC/6Zv5YBlIRo9rXpu5jKRV6s49d+rUGKOlVb4rGKLuFrOKlAKnR6U/aPylsKVqkySDj77Pt/6UcQPuRGmTIfYK7fFNKbtSI1sX5VfuYh49FDEIE+cjomEBVpFODLPJ6FCNQfsZ5u1qeLjfXTzr1HE+St8Jn/EEmUYvm+6gD6KZ9WLyEP2L0bmrOzZeE6t85/7r1BC0gUtFyuHqhpkAmDAsyVwz4OuurkTVOKtZ3JaiKHlLd5zK2T+BXCJp+H5KnmFG0GJQQWDgO8u1MqILlqaRFWVaCGMnbsPuhYNbLLbC0g3Y/wsEFYEXwp2ehE9whCTuO+u2L0DoFPgAXEglUtQvjF5UypG5w+Pddevv/zFATOBS6KeQYURjcTSis23Bqzllujm5vDgglhPa+K+O6aPRlT1tFoFBnK3boE4Yu97h5PmqZ2jKvqGx6HTOYZ6HCI/Gat8WuEX9a/DyU8odxHSqoTiEx4z03uU5XmbgvYcZUOfn0bu2m6iWWk+RFtPMkgTxafKmqEy8JPmgV+fCRD+mHO2Vz368jckX9K+U2nrDjMkUXA2RoLhXrjL5rIUf3PPnsQoIzssYFy+4bTBJMRsuKULgjkjNC6bgcbR2Gpv/EMwKkw95LGVkVXYSlolFlSVsuGS0gjVvwcryAsyEnsDn8u0WMIhKDxh9rs2g19b9Odw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/2026 10:33 AM, Danilo Krummrich wrote:
> On Mon Dec 7, 2026 at 2:51 PM CET, Gary Guo wrote:
>> On Fri Dec 4, 2026 at 4:17 AM GMT, Simon Song wrote:
>>> +/// The registration of a VFIO PCI variant device.
>>> +///
>>> +/// Owns both the VFIO device reference and the registration data, tying
>>> +/// resource lifetimes to the PCI binding scope `'a`. The device is registered
>>> +/// on construction and unregistered when the `Registration` is dropped.
>>> +pub struct Registration<'a, T: Operations> {
>>> +    dev: ARef<Device<T>>,
>>> +    reg_data: Pin<KBox<T::RegistrationData<'a>>>,
> 
> This should just be T::RegistrationData<'a> and Registration should be
> #[pin_data].
> 
will do, Registration becomes #[pin_data(PinnedDrop)] with the data.
I also add a PhantomPinned field, similar to drm::driver::Registration

as a #[pin] field.
>>> +impl<'a, T: Operations> Registration<'a, T> {
>>> +    /// Allocate a VFIO PCI device for `pdev` and register it with its callback data.
>>> +    ///
>>> +    /// Returns [`EINVAL`] if the PCI driver bound to `pdev` does not manage DMA ownership, or if
>>> +    /// it provides an SR-IOV configuration callback, which this abstraction does not support.
>>> +    ///
>>> +    /// # Safety
>>> +    ///
>>> +    /// The returned `Registration` must be stored in the bus device private data of the driver
>>> +    /// bound to `pdev`, and must not be leaked: it has to be dropped while that driver is being
>>> +    /// unbound from `pdev`, or when its probe fails.
>>> +    pub unsafe fn new(
>>> +        pdev: &'a pci::Device<device::Core<'_>>,
>>> +        reg_data: impl PinInit<T::RegistrationData<'a>, Error>,
> 
> This could also be a generic error E.
> 
will do.

>>> +    ) -> Result<Self> {
> 
> This should return impl PinInit<Self, Error> where Error: From<E>.
> 
will do.

>>> +        if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov_configure() {
>>> +            return Err(EINVAL);
>>> +        }
>>> +
>>> +        let dev = Device::<T>::new(pdev)?;
>>> +
>>> +        let reg_data: Pin<KBox<T::RegistrationData<'a>>> = KBox::pin_init(reg_data, GFP_KERNEL)?;
>>
>> Eh, why does this need to be boxed? Actually, why do we need to allocate
>> separately at all? Couldn't `Device` just hold the registration data by itself
>> instead of having to hold a pointer?
> 
> Yeah, it shouldn't be boxed, but it also shouldn't live in Device. We do access
> T::RegistrationData via Registration (see below), plus the registration data's
> lifetime is better represented by Registration having explicit ownership.
> 
Agreed. In v6 the box is gone and the data is a pinned field of
Registration.



