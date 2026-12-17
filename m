Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 978A9606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ie34DGkd
Received: by kanga.kvack.org (Postfix)
	id 6B1D96B0614; Thu, 17 Dec 2026 15:14:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6899A6B0616; Thu, 17 Dec 2026 15:14:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 578756B0618; Thu, 17 Dec 2026 15:14:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CDEF56B0614
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:14:38 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5920440439
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:14:38 +0000 (UTC)
X-FDA: 85554577836.18.CC54967
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012069.outbound.protection.outlook.com [40.107.200.69])
	by imf12.hostedemail.com (Postfix) with ESMTP id 625FC4000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:14:35 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Ie34DGkd;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.69 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797538475;
	b=H8rG7gElnEztz0Ax5I8+xqF16XFsPsGdbO13qAm4kMDl/adWcHGhKUxkbE5gHZenba+kpq
	RoYafQddWcK0xe4nruUKrEC7A94cLk+qy0S835uNXKLSGhzbAo1xxwbbu6bTuQsm4KauDV
	Zn/vMNj+h2Ir65tm5lvH1CVwTSR+giY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797538475;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GwfKugci0tRBJ7mjCb4d96kUZ9K1ok591lbFxdAkHG8=;
	b=o/7bII+thCk5SS+E66/DXkRppqXCJ5qhNpY5L/IKQ7ARuUmSXvldmvS7yeAFF3t36X+crg
	jWoXFVSRU5p7xDW3OWQc+ebTRVfT0JfJfXonopO0HWmfyrb+D06v1G2KlFNeokg3TmH4Ff
	VrEr9HwoAPzaRYfXP1J7e9Ek773OZE4=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Ie34DGkd;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.69 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g9fRRSyoZscbCrEXD7GVrCtU/Z/gDHAc3Bv2VJhBUHcP0WFd+vd2GRbsilmWE4MfrFAZnRmdteJORfeGmtAqdHdoAGy8ILTub+KIXgItNmDvYOiPuZo6OMW63nfGuc6zpo0NJP0zXGhupOb1CnX3nYxaG7ivfTQ4jwgGtD5aKZ4Ng2H9lSgsmzo37E1y4/+0Ks469RNe5Ba1W/do3UuYlQNlwordhi17nku/Ug3OxkDDKeYojHO5ulzMhGj8OU7iNPo1WbDdCkNJHKz4NTIEb2Iablff5LDe6SN/j80sSCELSL/QSXrKXKvY7g61VpLBKoenacWE/jMCE767cMkMKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GwfKugci0tRBJ7mjCb4d96kUZ9K1ok591lbFxdAkHG8=;
 b=mLP6qAGXydj0zZ5K+3Ccj1tBRiZy+dXPRnmc9f7fOf0YebEFwEQr6zIBLl22+xAn/TCVuf9mJC3MdfWvoiBx7R6t87ahTWpUcIIcRJoTJKJ07EleqbV2Hx0X2j1+pIuWlwv4T14mqxQnusBu89OkYgOvJopfixVoFxuZWugBtAtU08nsZtS9yU55CNmMTEeGZe7ADHAVJ16uN8sUgSgFOgt137rit2vIW1+Ilkmm4tKiZmYpL3y+AblJzi9lCWIkwh/SpXAjR5yGC4eE4iRH7hj8ch0HjfF3wHlSmIsgjsfbiL2VvyiSqJTx3H7K9R3FEf1BlwF1uVJkREvRDkN+xQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GwfKugci0tRBJ7mjCb4d96kUZ9K1ok591lbFxdAkHG8=;
 b=Ie34DGkdGGM2j7PPdvZ6YtdG4I/+tInKVo/F1khctq6OY7a2+yl1MaTgc21aeRl2Dvbn+FOjKGOz/jJ5QO8uvhunBJVaJUTgWe0fFpESQY1rAzMntx7uh1vC+Ya2aQ82LO7xM47tx3k2ElDdGLyRA+FDOZ6NBzmCXrrRQIVEqlDMJR21wD0jJ3SCNLZDNjImbYO7Hu3/GpdQhDqOpdf2tZLF1GAiatuJ70eM1wYbuYMi8UXCsbBMzjd4bpEdgzyIaVDkE1YCNMRfF5BYN1EZHk6hRGufwvPx3DlGdeQLfElnvMrWHnbhdBevWvAir+cbM0Znrfyu2/riKfWxPFHlRg==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by LY0PR12MB016253.namprd12.prod.outlook.com (2603:10b6:404:222::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 20:14:31 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:14:31 +0000
From: Zi Yan <ziy@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Matthew Wilcox <willy@infradead.org>, Hugh Dickins <hughd@google.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, kvm@vger.kernel.org,
 amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org,
 nvdimm@lists.linux.dev, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <tatashin@kernel.org>, dsterba@suse.cz
Subject: Re: [PATCH for 7.6 05/26] mm/memfd_luo: mark restored memfd folio
 rmappable
Date: Thu, 17 Dec 2026 15:14:29 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <2E294170-DA6B-485E-B35D-035B42AC4980@nvidia.com>
In-Reply-To: <sashiko-outbox-276117@kernel.org>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-5-ee31b3b253a3@nvidia.com>
 <sashiko-outbox-276117@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1PR13CA0304.namprd13.prod.outlook.com
 (2603:10b6:208:2c1::9) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|LY0PR12MB016253:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c5f173e-4fbc-496b-4d5d-08df5c7a5c20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|7416014|1800799024|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	fAEh7lJkNvllpSUUVzq/X0zO0ef/KbK0jJx39OD0889GsOZ6gv3TS04amjmf2tK8UMEWJy+HUX4NdeQQT/6kq3v39Lh2Dy91B2t8cipEneps7hWQw+jDtfZNhxzm3gliwobkGhkNx0OUJjZzEGaWcF1/IU3Sw21OUXaycxPzxQsg8FHFXe2SKEHfd8keykMrsb1SBJAOgG4WTj9wAyxQVOXIRvNPjLGT4yllXexlS8N42DJJdch6PnWSBQEceCkRoroulpOwFioMtfpCSMrsfBgca9gaMMVGMvcPaTMGTSnvXU+DKg90ndEsgrFmum7olojc4FSW6Y7LsLC+ZoDzPOf3sbH8cRxFe+SqWid0vrNst245ZId+08Ag05AKADaaIQJVKI5neIamwpUITSCJkDaTcrQYL0U8b0kgr4WYlOpCIEIBKeKHYPiF5/0pG+ChTcR5/sMoOIT8MF+h/fJJ7VLzJNCr+PhWvCAjN6NQGU1zo8aDlZdJ+09cvsmYqsyioPINPGFlQWsE1BhBOO8lQKkMjFYBNjcpe7QrUU5s8eZUdQhJEWLGGjykDqwvaRMHRGc4v5lkLAIHyf8zCUT0YJolYySjjK/cVZn7D4zVX7pQ/hSRD10LTS2bjwExAE88rujnhRdXJSsWoRNzeIt0gvf9Obxx5b78i58WwwbzUZM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(7416014)(1800799024)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TGZRUjFxRXVEOXBoTHJNQjdqRFUvZmllUWhpZmZNL1crOC9xSWdIL0dJME9X?=
 =?utf-8?B?ZDhtS1J3Q3NFeldaZlpPMUVpYnJoWGZWQ0lBNnI4cGVwc0hiMmxSeGNPSDhm?=
 =?utf-8?B?THFlVXIyTW1lUVk1UlFFcGJBdC91bER3ZXhGSnU1UllsUkRkQjJUWHJZdmRp?=
 =?utf-8?B?SEtZdThYWFdUMkhQckwwRWRPZ002aDRvSzVSMkJUNUNTZGJFZnBPWmRRRDRt?=
 =?utf-8?B?K05DYkZuZnpSMFkrcHdZdmNjS3pwTXhVWFdQWXlsNjZzWis2K1JtVm1aYkhS?=
 =?utf-8?B?TG9xakRXRXBIbFlYT29LbjZHZFdlamd0SjhNWjlMamQ0MVh1Mm9kZDhRaHdU?=
 =?utf-8?B?RmFzMkhhNG0ycjMyM0VnUi9PN3I3SXRuYjdCcFN1ejk3dDhBNFVleWpIVUtI?=
 =?utf-8?B?cFltUkxDOU91VkpzcTFKOWR0MUZNNWJWVGQwWVlpYnR6U0F5UHpra3FDVDFr?=
 =?utf-8?B?ekVqSkN6UW9BakcxTlE2OVR1MEQ4dytSUXMwd0QvelZMWEhpWkdJU0hmS2tz?=
 =?utf-8?B?NlNSbFNuc0dsOHJHZld4YitST2k3ZGlMWjd5K0Eybm9NSlhoVDlDNDhwQWZS?=
 =?utf-8?B?MDNqRFhVb3BCTVdpTXJPUFh2YkZCVEtvMnZjdGNYbzFBQWs5TzlWYnR3dXNP?=
 =?utf-8?B?NnBETytGMFI2ZTkrcTVTRkFvTnhSZnlhb1V3NU1JY3BFZS9iRmFmREttVC9T?=
 =?utf-8?B?bDREU0ZuNEN6RUt0dHpCb1lZYjBNNWNJQzNLY25ZVFR2NmlFTzYwSlp3Z0Yv?=
 =?utf-8?B?Z054VnFka0N1aFQ4UmNHOWRmWGQ4Y1BMWXU1QjlRSjhlT25oVkZ2a3NMWm1W?=
 =?utf-8?B?Y2tGdDZBTXpkNFRLNmk2Q2V1UFpia2dFUmdoYXd1TzBXbVF3M1VQNTV0L1Jx?=
 =?utf-8?B?Wk9FRC9GNlE4dGptQTNKTnRpMVVqVjB3eUdZS0dRc3ZJR1BDZXF2R0hsY0Uv?=
 =?utf-8?B?Njl5Q3RKRXBpYXVqZmcvY3pLUVBMZE5TVGNkSHdQNTZ0b3p0and6V1lpUXAz?=
 =?utf-8?B?ckxoMHpJN1FWblhuYkJwdDlWbFpjNGk4eVVjamtJQnJOb1A1cHVyS1I5SmhN?=
 =?utf-8?B?SzRSeGtiVERGN2o3bXdYd1Fib254ZXJGYzQxQ24ybnpSYUVkVGJzdzljaDBm?=
 =?utf-8?B?KzkvVGFIYjUvVEhhU0FaeDdPR0FhdElJMTVuNnZlbzU5VGFiLzhDMkZBNytP?=
 =?utf-8?B?OElmS28xblNhMWpETkwvNi8xTmVnTTFRUjFpRWVwS2lnYkVqb2U1MXVORzVm?=
 =?utf-8?B?N1kwaHBRT3RpMGlwUmJ4TEZaUzhGSVVzcEFKN01lUnl3ZU9uOG9laHpHMXU4?=
 =?utf-8?B?bERhOUVqZGtvTlRQdWhhZnRHa2YvVUFUakhTMXZkcmVGb0hUK2V4Qzl1dXNT?=
 =?utf-8?B?eXVEVzBOSzZZeCtyd214Tnk0NllrQXNQazJIMmptU0V4VlpKVlN3TDhSQ3JB?=
 =?utf-8?B?WnVHdG95Q25lck5jOUFQV3NEaUdHWlJoWm1QM3gxQlluZmdvWFhzOHpzd1NN?=
 =?utf-8?B?aVl4OEJkb2xHT3pqOWt5aCsrV1dMd1VlWm1RVVFmaGFteTRrWXV0VmpGZ2xq?=
 =?utf-8?B?aFg0U1F3Q0JXTjZlK3Vtc0FYTVFWL1hheWpDc2dPTlN0eXAwWjBsQ3NYMmFi?=
 =?utf-8?B?dEVyOWd5VWdhQ1dpTWJQZUpqS2V3Ri9NcWdCaVBnaW9WMnR5d1FjSjJKVjhZ?=
 =?utf-8?B?anJ1N1NZc2hGNU8zRTNvMFdnc0U0aDlCS0NtZGo2SXVkaVJTdVZNNTNka0Nh?=
 =?utf-8?B?SlQ5NlhVOVg1d0x3Mlo4ZlV1ZGR5U3hoK1gxVGhBSVhzQ2Q5V3h4RWc4VE5L?=
 =?utf-8?B?aTc2TnRCOElHYzVKemN4NkhDeHk0WU45ZXN1N1JKZ2czR3hDTjRuQ2JUOTRM?=
 =?utf-8?B?RTM4UCtqMUZDRUdKQS9DNmRDMTQ3ZXJ4Vm9FVXhHbzI3UHhJYnhVazE3cGRH?=
 =?utf-8?B?Q0dnUTJhM0RHMVM2dThnQzg0RHV1Y0xCMUVGd3hvanpjSWZleE41OThTTThE?=
 =?utf-8?B?bkhBYjZBWThmWUJRRWJrRStTTjhYMU16MjgvQTVCeG52bGlsQzBWZmpxeXNC?=
 =?utf-8?B?dTZrYkd4bVZhM3RoMTRMR3kxb29BVG9Pc2xhOVJ1UDg2bjNqOUZ3TXlpL0pp?=
 =?utf-8?B?TWFHOUdRdUxVNHlNSjhEVmJhbWVQeXQ4Z0pRdE9DeDBic3k0VTlVSTAxdG5p?=
 =?utf-8?B?eTc5b1VJVlRVTitwbHF4YVlyWnBmcEpQVW80R2pUNkZmV2ZQR2lYdHJvMDl0?=
 =?utf-8?B?L25zamtJTjRIdEVSZlJOSTZJdFBSWm0xUFVwYy9vT2lCN1FGRm1pOGRNRk9R?=
 =?utf-8?Q?j35fTEzqcDnFNcWkFM?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c5f173e-4fbc-496b-4d5d-08df5c7a5c20
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:14:31.3006
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UNsTllLsErmqSXiom0JHe6X0x1ZHuedKibC8HIT161RoNTkslaL/MjEISsI8tM4g
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB016253
X-Rspamd-Queue-Id: 625FC4000A
X-Stat-Signature: upggq6qxdq3grmtgjwgo5imyu8sknmb4
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797538475-490713
X-HE-Meta: U2FsdGVkX19p+PzFIW9EOB1ixFaO6nRBnIoMr9bvQQITbc91rr+LqqEKUbUFaO56qdSCS5mjeHUBvzAM8IGn1Toe5Lfo+DIX/gP1HIVUk7RHkWkPC7Q2/U6srrKlaD7yXdqSJl0ob1szktyOCZGJIQdhBYQfciwjcVhB/dSAi6z98cE4IQMbrKnnqYZCatBaHXNa7xsGSxi3rETguMBK59fIutHnqtY9Md1KaaAmwHm4lVjnLQmU5Rhw5e/k/966wC6wRheHOfo+4aAUbY2t4bHoMWKBnl8GwkDy5CIDc8/B/NY3yDZn9pBzMguamqeExu7tVXEc90QT9/wDk9zDqgH0zcer3dqpPIYTeOya1V02kLVgotlk1tJHrjmj8GlovulXWgJrVfwO5CeLHNXjGnJq3uFyKRw2o63v59g2I48SiaV40hobWV3wq3GSAN2Cg+6fadjw+54bIBnkHstbV11A063tOPPYKEcjR16LLTXndYTQMTJdzvj/eYmaPjtHqyzrnzfvx9nbmIOOsOqiP77TRnNJ8qyYjqiA1mrNTdUfYDdlPH2khVi/bL1Pus1rdUhjLuVa0jdqgSCaBdYufddtNg+FZzhernfn6QOxbyeE/gUZI2kgb+pCBg4bCzptQGTpJh2k1ahLLNyou4ByEOARfE+09tcEaSjBvFsEKUykQoyRBg6jijlU3sFQvoYz7cNtRFfN85f9HK9PRm7haur/zbRyR9UtisFYJ0hn7AK6ATmWzs9muqGtaBlxhhzdjo0qDxKWR18+9nx/NrVikWBG0ES0m2MaH88vts/2OXjvlCYkysJ/RB1oi/Pv2RpUcY/81xbvhBw8vG6HhVQu5tobhYLEWVaGq5Ks+WLhghtfTAoRtn558F1N5tw19SLRQRbn0QZ41WB5sGBy6Knj89dZNM0FxTe5v1+HBJtF9gEAc7jA/FROgWTTFvNQDKUNX62VFEiX4j+08mlA49N
 t3LAcdsi
 KhgAIV++E/0OQZzLeIwK7Ygz/RCtBVjydC+qd7EUpj04RGFRQN7iK/ZLD+7LtX0/5c+NUBp6wRa/8k3xN6U2FukPhVAPTIXzO+bzaAAQsUFVTYcggmT2CPJHEeUu0jyqOCOKZVuPkKoT/eeB+ec5xa3Yy4vMwfYDcdgeST5M0L8VnFr67lEvJHMn3Mjacyipevqo/YEw1oKuXwWpWU2TjOb35j7D+YhKMDQJ+ue9Xunk0el43IdZFm2wm1RFDwl8Jz6Ls+Hf8S55ip0TSaakfJbfNSjb1Vg/5XaMmyu2J862hG2IOXl9be4oFi4V06ltHb5MizcAhRsAxRX6wwrP/Z3sgvY3vgnT+W4eF/qOlW1r6XAJjTKagK5pYBnUsIUJwFKlynDnM3anK4Op4MsVHa3Cbg41O/hcps+XY0B6BzORlqVpaoogQrVqO783ZsEAnV7qoDKpf1m1e8/rTK2hhG6bm6J72VFfyvqiT3afyGwzYqlZP3bI9z0sPhkaurGme74lBHQdKtYv3kDublZWoMVO0H0EAt6cM8KEf/1vZZvhkQ3mjaR8HGwn9C4CfrShzxkTi2c/UXYTKqw7ZSx3k8MViBeNH//zXzdQNGdrQVvO2Uv4n0UBCkqdyJ3Q+ScW0K9rv009PKc5eR3Ifklq7TqA7cnGsdfZmY6OuIuaCFJzDNB3AqQFjgP4q50HfowwnSTBHMv/DP9cGD6rIt/bS/FasfvFLKZ/2HK5gYoJrsK4ZkiCUliU7H31TtaR/dV/5cLceSSdzPEPDf6lcgxeY1siefbFXR7VxHe3xh1czKVudPRlrhtT88puSIF37/LSF8lKnwTj8/e14l6cwv6oHHs5CVZX8YV+6yZpgBA+YDyYzXXSgJ+Qx3WbO/eP7mLnxUxSLgEjh7lyQHRXXxBIOWezHtC4+1xdgkTd7VcSkuh8YehQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17 Dec 2026, at 15:07, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/memfd_luo: call page_rmappable_folio() on unfrozen folio
> --
>
> commit cd077d435727e4964839ee786fded0cbf4cc16f6
> Author: Zi Yan <ziy@nvidia.com>
>
> mm/memfd_luo: mark restored memfd folio rmappable
>
> This commit calls page_rmappable_folio() on folios restored by
> kho_restore_folio() in memfd_luo_retrieve_folios() before inserting them =
into
> the shmem page cache.
>
>> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
>> index 6b68220275ebe..52051dfb5d53e 100644
>> --- a/mm/memfd_luo.c
>> +++ b/mm/memfd_luo.c
>> @@ -441,6 +441,7 @@ static int memfd_luo_retrieve_folios(struct file *fi=
le,
>>  			err =3D -EIO;
>>  			goto put_folios;
>>  		}
>> +		folio =3D page_rmappable_folio(&folio->page);
>
> [Severity: Medium]
> Can a concurrent PFN walker observe this folio before page_rmappable_foli=
o()
> finishes setting it up?
>
> kho_restore_folio() calls kho_init_folio(), which sets the head page refc=
ount
> to 1 with relaxed set_page_count(page, 1).  Calling page_rmappable_folio(=
)
> afterwards leaves the folio unfrozen without a release barrier, breaking =
the
> contract from commit "mm: mark folios rmappable before unfreezing them":
>
> CPU0                                 CPU1
> memfd_luo_retrieve_folios()
>   kho_restore_folio()
>     kho_init_folio()
>       set_page_count(page, 1)
>                                      __damon_get_folio()
>                                        folio_try_get()  <-- missing flags
>   page_rmappable_folio(&folio->page)
>
> A speculative PFN walker such as __damon_get_folio() can acquire a refere=
nce
> before PG_large_rmappable (and later PG_folio across subpages) is publish=
ed.
> Keeping the folio frozen until page_rmappable_folio_unfreeze() runs would
> close this window.

Yes, exactly. I mentioned this issue in the cover letter. This
requires introducing a new function like kho_restore_frozen_folio()
first. Maybe I should add that as a new preparation patch.

>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_f=
olio-v1-0-ee31b3b253a3@nvidia.com?part=3D5


Best Regards,
Yan, Zi

