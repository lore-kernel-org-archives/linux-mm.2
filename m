Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99D40606AC50
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pRs0WXIO
Received: by kanga.kvack.org (Postfix)
	id E67FF6B0614; Wed, 16 Dec 2026 15:04:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3FDE6B0616; Wed, 16 Dec 2026 15:04:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D07686B0618; Wed, 16 Dec 2026 15:04:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A5B856B0614
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:04:07 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2F59A120898
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:02 +0000 (UTC)
X-FDA: 85550922324.24.60589CD
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012053.outbound.protection.outlook.com [40.93.195.53])
	by imf21.hostedemail.com (Postfix) with ESMTP id 302B31C0012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:59 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=pRs0WXIO;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf21.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.53 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451439;
	b=5nsJehtJX0cojPwoeeZ6dqFU6izf87uCHS7HJyD6hr2QpeOpob/pEF5WoODX+WxnqBgPNh
	Vsf1JlSgwMcgypUjbH+5RuG3BYzIVe2lfATy1XUROzot8DZtsaEJIoSzxbsygsfdQhBFRZ
	ZQZlLQ9RvenHDzq5LqLmFPesg6fgHw4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451439;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Yl61J1GEoMCKJz9wzdTuhPrnM4+KKzr7Gn+RtkrsX1U=;
	b=htj9V/+t6g/gAQK3TDjFSgI4FknBE/4pRdmT10YbQaHVI7wNvGfHF1dx3n/B+jobk/yvLf
	n+xEbKUjCHwDmmU+w8MY6SKZ+1hZXzJ/x4AFHfOw/LgOP49EJma+1i/xfIlqu9hUw/j2y4
	zrW3ftY/7WbxNYapeROYjkgPu0Ardd0=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=pRs0WXIO;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf21.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.53 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S0Bp3CFjSFSf9pqR1/hXMMjmTvejQhU5ll97NE2bKj3eGcN2yVuBrNRJTouG9tJOs1qUVCTCvvz9e0E4XT1QEXXFd45kJmJkUTe4UoSbbYac1Oh3KSHdEPRYHsqM10J4MEoRWcZO9IOOLplacUP0iNLwhjuckaGzSym/uU3isTyyla7htEdL12RpEHZ+P4z2FXHkj1pvL7IaRzQJCQZfj2m4Ja4W1Xct9b9ZPhJHAmDGshB5Lr4V9EzeTZMyUJJHVRKaq2dBVEFtKLYbjtxY/oqyiYA86AGJi67YdkFXGC376jUazMpwsnzvjtTQ4QgK1daJD5DAOZoV6xKdtw7pMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yl61J1GEoMCKJz9wzdTuhPrnM4+KKzr7Gn+RtkrsX1U=;
 b=ikXEkHXpCLN9YSg0W/2/sxg1+TvsPIpjoDXLmEdJLhdgqqXsBcfY9+eMEz0wMG6CZ+g6HSL9P+jU4/cEhQsGeI/a7LR7+GBVsxQnuGa/PSxSCLlvTomRF+jBkSmAE1FM9y5jtmfaouK1SiH92YHvG4A132ix6FRRB7L6UeYuBctDhgfjfs8mTTC8O3m5LeQoo0gXS15KgT4GpAJ0p4EAvjfGgMPz6xBVaM9GrPwWyp2I0LuJLnv6sj0i3tKNbWU7XHn+iXmNywv3rshaoKcDwK3Wqto1BCO6l7KIYGhh/a6uf13XkpxeCyERLUg60mhXfqsJ3fDXbjewvZuXMqClVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yl61J1GEoMCKJz9wzdTuhPrnM4+KKzr7Gn+RtkrsX1U=;
 b=pRs0WXIOOVQ/qtavchZoK6oBL/Cyc/ps33dT5HPZ9W8ttYxcmcMEoHy/00NKIdAi83qlkxRgoowdsLo99vS7V7aKjQEcYVg7DQB7g7ldLqZ2yUk999tgFQ9Cd5tuO1q4yMM0o1uWSIxn8U1fy+nMjv8836FLHgM48dkW14DDFDG/Bw/e8KE+SdwAicP+KTMT+lqx81rGHV9H/C4T14tNYS7ZeYIhZgY0A8Wh5aLNuwZN+m5rR4traFnXArZdqmtXo75sX2GOaqPTeLJ5L1b7Avwub/uDMYPWu0OaHZ61GJbfUJvT6wgIP3p5e6E0zUQTnEbNWRwnEnd5trRPeiuIeQ==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:41 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:41 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:10 -0500
Subject: [PATCH for 7.6 19/26] mm: add folio_maybe_mapped() helper
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-19-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>, 
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>, 
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>, 
 Usama Arif <usama.arif@linux.dev>, 
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQBPR0101CA0189.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:f::32) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: a7245a1a-0189-42f7-ab1a-08df5bafae4e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|22082099003|18002099003|261021121427099003|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Bss1V+7OzahMxWeJHbC0YFt48KOYI1xoFYmpVVvqVK0NhTMCgbMt70pSbA2hjd47Gmt5jLJOhPNPB28+vvu3Ltr+Pauxlsa5SVAl4YPKxPvFYebJos9wGFO4BY8xTZQ4ve7pElAQ7PigEbkyF7CKVzJQxse6Gqh2mtiseiF2Fo0gqJbb+ZJHmOHNbxcz6g5JQ8GtO7y7oS573040gb/98Bo9b6FmpYJN7JauxAjavVKXeUPKHuqWJ4zzN+RzRFS7xrLy7Ij5YkSlVyN5QbOw2oPogi12oB7l2lYSRUkrMIrfeTKza6Bc1kYQPBMHwYeuD52Kg5ugQMc+ff9/tMtWMOsuNdmkbRMs08Ez4fio+3guwasTO19kJqByzMXsoTb3xzaHCKMYunEToqnthgpz/4LKoS8FESvEji2JMTeAFC3hlq9Zq/6yUp4Kg3rbQbA3V6/WzcrPs6+gn8cu61nKoV8lN85030WmAvZqs2aXVizhlrcKCqjFhZbj1J9PS9cZHdYsQSrbnJxqFJ9dRgK65Akdiqu2Qq/FX1pB2+wUD+aoG+u0BscIPhRT4X/GftEz8MaAjLUIvmtq6hrR5/wG0hpwzw2sInEjpfFpe2ryQ+ll9/MqyXc09ri/zjrRA+1Po989Pg2AIgup8STFV/+BRd4WBqYMGXBNLW0Bh5eBAhI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bXd3RERMUUJLWGxwMmZUMWlnazN2TDFIUlFiN0l2c1llVCtZcURSYTh0QlRN?=
 =?utf-8?B?eVpkajVwL0ZJQ3dwWWxFRG52M0loMW93R3hNYXI0WEM4ZEtZVDFpdGFEdnZo?=
 =?utf-8?B?QUNCTGJSZmFwRmhnUGRZUUU1d0hMcjRvc3VObmZUYlQ0aGg4QkdTWkxvc2N4?=
 =?utf-8?B?TDRsTkxsYktRb25LUG1FOU9YQ1pCQ2Rkb1Z1ZXRQRCsveE9oMzhHN0g5YmZv?=
 =?utf-8?B?ZUl6YSsrR3J2UWhxemZuWG91LzJ0R05zeWhuNjAvUHlWNFRwZGJBeFZKNHd6?=
 =?utf-8?B?L1ZPcHRzZzJtRUorUHV6VU5qQnFxYWFScUVqNGRDbEtuRlo2dkVYbnZkazZQ?=
 =?utf-8?B?cGdKRUFjbmVNQTlrbkdEdm5oQkpzZVpsRllmK0lNa2Y3dFZhdlhKdktEQjRL?=
 =?utf-8?B?Y2F1elJ6NjRvTXZSNXg5dHRLck4reXJyVGw0UjZVZkprNSt3R3dJSEF6Y3ZB?=
 =?utf-8?B?VklOV3d0WXlNZjRRN1ppUERidW41TjJxM0syWmtzczE5USt4ejAwSkJvTUVS?=
 =?utf-8?B?MzZhK2NmNGdXYXdpUCtmWFFTWUdSYjFDakpCcXNWUWxjbVE1YWRBNDlJbzRR?=
 =?utf-8?B?RUMrZmdWYWt5NzlieUpHRUFleWlFUXVzbEFUeUVyZm1lcUp6bThWYjBLdE5I?=
 =?utf-8?B?OVA1WXBtTHlLTUkyeS9oZjB6alVkT3Q3bUEvVE5aTTNDbUx3OThTTG9KUm1v?=
 =?utf-8?B?SDgwaGtMeTAzOGxpQnFoSHZ6eEZlTndabzJucTFkMTV2WWM3RDlya2k3S21N?=
 =?utf-8?B?NkttbU5WalErTldkNWYxd2JtR1N6OEdVdmRZbjlISlVXcloweEFtRWltTlRk?=
 =?utf-8?B?S25lbm5ycFNVVUdiMzRscjhKY3JMbC9GdjlkOHQxWkxKTzRjd0ZwNE02NW5m?=
 =?utf-8?B?ay9HaUdhNmQ0VzI2OElDcnNoZzdXSFIvTlhseExIZ0h5THFnREZvd0JMUkdE?=
 =?utf-8?B?VDV0ZkU3V0NSUENHVmVDdzBOS3M3b1hiaWo0Ky9ORTNvb1Urc1VOZmZCMGIy?=
 =?utf-8?B?NExaZ3RIMWF6OUtZcjBIbnJ3YVdVTkxoVHBVam9JWEtWUThNZlpHUk95a0s2?=
 =?utf-8?B?RDNkc1dYcituNnVaTXRxckNuRWVlL1NEOTNGYnFwQ3RWRXFTeFpPbHB6WWMw?=
 =?utf-8?B?V2plL3laVjNNTi9LN0dJdlV1a2dxUUNPR1JLdXE3bW4wNzEwd09NdE1uMmFT?=
 =?utf-8?B?dFB1bkRIdnU3OFc5V1ppR2JXSzFHbkJBR1ZJSFgyZkdKM0xKL3JFZFhiRFRD?=
 =?utf-8?B?VWtvWStldnFGY0IrdVA0RG5pU1BNZ21rbzVmZHMzQkhseFVyTi9Zd3RuVTQv?=
 =?utf-8?B?bGV1ZDlpR1ZKRWhWVWRjV0NJUVNWakFQdytwdDZva21WUFFCVkxhVEF4cG1h?=
 =?utf-8?B?Nno4SVZhYzFxQlhBWWo5SFJxNVozRTl4VHQ2Y1ZRZGg5TjBnUngxanpWRnQ5?=
 =?utf-8?B?Z3QybWgyQWZtbkF0ekZiT0kxRHNFNWpFLzdzZ0xqb0tseTduYVp3ejBjVmJI?=
 =?utf-8?B?WEdXd3Y1RVhrbHNId255bk9LKy9MbE0rQmU1RytzNHdQYWpoMWhWdnlGeFND?=
 =?utf-8?B?bnVSaFdaK2xkUGxqQXdidUpERGE1N0VzQmI0VVNsNFA2MVkybXY1TjhjVGNT?=
 =?utf-8?B?S1Y0ZFdFTWlMOEk2ZnFVMUpXMjhsOTZUUDVHUlIxMWtSVEd4eHMyMzJ5d1Z0?=
 =?utf-8?B?Vk5jeCtUcFNuTkhiZC9VQ2NQaHVQSFRjUVJybWM0NW5UTEt2VXkxaFp6NXVq?=
 =?utf-8?B?NGdDcy8wbDM5THh6THRLNEQ0d1AxUU5WRjdpdUpuTTRaeXNsMHdsOGpNa2Fj?=
 =?utf-8?B?SEc0dms4aEhsMi9ldzZqQlhoVmxpdThWelR3UTdiNGkzUGdoT203V3l3WkZt?=
 =?utf-8?B?cFNtT3ROSXhwMEdzS0hFMC9VQlhzbHJCZVlrMGJLN2dWdEdDSkVyeGhKL1Na?=
 =?utf-8?B?RUhBQ0pyU2hxTU9jYnZRR1U1TTF4Z01GOC9KT01ybWlzZWI0MVQ2dGEwMXNN?=
 =?utf-8?B?QnprN01oM2FtQlNtYmNUWFg0WmdwQ3l5MGsxbHhWcVpRa2dlQ3ZYUzhkTVpj?=
 =?utf-8?B?R3VZYjd6RzlhRmY5N0FuSlB2ODFVRjJIQm9VS3h2SnpieWRDUFAxVWNBTkZ2?=
 =?utf-8?B?Y2dGYmRHM2VDT09zdjUxU1EvOXZOZDFuaDkyN2ZLTCtPaFQ0RFZzd0FUQ0dl?=
 =?utf-8?B?TU10ZEh1MHhFZjl4YUhhQk9kdjNuVmk1Znl2UmZSWVJEVjZqdlkySUFwNUZ1?=
 =?utf-8?B?d0k0YW10U0w2ZWhDcmVzV1FOUFdNSGpCaFc5eXlNSG1vT0p4RWVMMXhDWGlP?=
 =?utf-8?Q?AKmt2IyqxKtpZHs3kZ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7245a1a-0189-42f7-ab1a-08df5bafae4e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:41.4271
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 67x8D7dJ3yozluyynVoseUSf9M+miAUOBnF4BL38n8JhSTRz9ciFH0nvmpUZEvz5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859
X-Stat-Signature: 7d5c8ogqhute9mk7dsaej9dqeq3fh8ws
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 302B31C0012
X-Rspamd-Server: rspam07
X-HE-Tag: 1797451439-857543
X-HE-Meta: U2FsdGVkX19gwU/orgiPACGZg19ZNgG2z8qvfWaUnZn+GA3FCeLdnaIs77QVMyKrmMLkAcvNJPaLMJMR3T2HbWPRJXgdWB3vBLqMY8qFLJZIEJHRBl2GdxiXnuXMjMQclpNvoarFt6t4NACz/xvhycS1vd91ApW9uMUttVPXvDVGgZp11Ul7CsyDKYRWWDE9gZw85U0esgBHcf2SFGAPHlS+8O4pT8NmN8Go7BgrcCObfavqro2ujeA22ZWcyNilO6o6YGHHjTF3coMVv29LMQLO4l2VPtPwdEM5pGp1TySjAi1k0K/HgzSW0pMpcOmVClgJMscM3sXSSjk7dUyDk8PSz1SK1AK+0HdScWFTEwdzSHqHmka3NL4rc4M8JEeAgiZivSlDMCY/J0udr+yRPB7Rb/sz8RlHVG0qfnESCN5Mn0/lpGbPP7Ek1M/yOB7ak5x5SyN5T+QWjbj9+thlh0k9y5N6YNebEqGnVZyo02aOttbQafSLxaqiZRkChXx//t0w8DoNYqPj2U7anW0XggJLT9EdhCnaWDZXrot4S7vrJlMrxAxEnKMLpCOLY2i+ha6y+uJqlwhgQcmS7nC5/6ipWa3Uk6WacBQf42wd+u1So5aeMNjK5i1g39PyNydWqP+IhnF5fOzTAgsjb8vWoO0IsmjJgvSmzdnwUi0h6kFjryP/x/3fSpBlEy7F8cVxQpSdNWpnBvDQJRc/af0nCHfJ0nvDZtcjksBfWrzaS4hYnis2TW6NRX06amFbQ30BsYZlgWNtVFvBKPr0q429WzVAaHQXZovkmFJwrpehNqVxDCSV0olsnkSD9BKaO5tUYJCXHXkLaieTgDKpf8nwTT6waMS8nlv+WyG6IJ1myMsSnyHNCXkAN14t+Svc2AOl5kgmllznj54avjq+Cmt8Q254nCECyEvosyysULQ1YhUHiwOKkQvkmPQ4inxR3/MyvnieQvXEjAgSqoZOV+2
 I963/dPZ
 D2Pd2V1rBfuUiZITXFGsLqINdviK9L98nK1EqkKGU8dB60RXLhvMlP/XawHgFmFBcGqTmspVTmaLw0k9Yv9NoWUm5+AzqiPSH5H3Uky4FObuPmsezZM4H7WLtwrQOG+7LiTCuqWTzWp765JYtIMoToIOZFUIxhegvtI7HBfjropTQzTanHtIJy/yeb18QfJQQR6k/9erB8kHryq38tK0JvT91d+/lwZ6j65jLFpKwOsO4VghsmhWz1KjA2C/VpmkqgCmCaWgMVzXN1htYk/8kIxt44JXiDFwNnoKyCfS49msJnrjt/kwaeApPJwxn4O9XDuNwK5swT/wgbP4hCkGdZxEb/v8MoRtbfDBl/qPumPFy7rydNQ6n9iZqZ2ur24gvlJfyEXUmZ/nfxhNZ7wf6UHg5wLu0VwaQVErxJsu0NKQpVjbkGYqaql09hPnrtqs0ho4PCo4NW8yUB6HbMCjrt8xEAaMDj9xr7iGKzmU+kvLp+rKtE4UgMyl+E7n26rG3qPY9qGKL/YSYRXqX9eCXnjbkshhm81JeVErx4JIKoSEZvJBalaKDCa0tyG47wOceikIiletf3mYh/K8eDpSq6kazrblm7474jTyzNpMJol0rBuYOcZ+AyKEOkDPo+B+Qej+wlA5Kbxay6gbTIUVQHfizMdHyX22jqY4F+DaNSar7HwWQIecw87Ego+gn5PiQ2MbsrWs4nuBTcfigZq0tl01T9d+UYbfVxjSHLTxCsxXTDPIyR2NH5yNdKmbvc5pqgR3+ifAhCKXtzMy+DlRq+kSfxJvklMD+0rzyVrGOm6xKipxs86wgrbim6EFAQ2/xOVCU2PSTUDnkjnI0wT3XLztypJ8MnlAqAoqEsDHEA18nejFTzH9aPObIw66XparrJEtaRXG6L5PqXSdHh4eXxksumBpk92s2dxws9wwy+vxgbKhEbx/U6DUzLx1A/bUqm5SJQEMImKjFL5Y38tby9S76zLf2
 nFdra+f1
 dCp0++G2E4krDU+roEcAj/ElnEIJthpA+3nmubbC0+RcnHhXLuoRrYS10jAYCEj9yzCHzOdChiKj4D/5/2+OAA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upcoming changes will skip rmap operations for user-mapped pages that
are not rmappable folios (no PG_folio), leaving their mapcount at 0.
Callers that use folio_mapped() for cache-aliasing correctness need to
conservatively treat untracked pages as possibly mapped.

Add folio_maybe_mapped() in include/linux/mm.h, which returns true for
pages that do not track mapcount (!folio_test_rmappable() &&
!folio_test_hugetlb()) and falls back to folio_mapped() otherwise.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 include/linux/mm.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 43086a6d4400c..33712dfffd373 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -2162,6 +2162,23 @@ static inline bool folio_mapped(const struct folio *folio)
 	return folio_mapcount(folio) >= 1;
 }
 
+/**
+ * folio_maybe_mapped - Might this folio be mapped into userspace?
+ * @folio: The folio.
+ *
+ * Non-rmappable pages do not track mapcount, so return true conservatively
+ * for them (excluding hugetlb folios, which still track mapcount).
+ *
+ * Return: True if any page in this folio is or might be mapped by user
+ * page tables.
+ */
+static inline bool folio_maybe_mapped(const struct folio *folio)
+{
+	if (!folio_test_rmappable(folio) && !folio_test_hugetlb(folio))
+		return true;
+	return folio_mapped(folio);
+}
+
 static inline struct page *virt_to_head_page(const void *x)
 {
 	struct page *page = virt_to_page(x);

-- 
2.53.0


