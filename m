Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6017F606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 17:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KOiAFC8i
Received: by kanga.kvack.org (Postfix)
	id 687EA6B05B4; Sat, 12 Dec 2026 12:50:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 611F26B05B5; Sat, 12 Dec 2026 12:50:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B1E36B05B6; Sat, 12 Dec 2026 12:50:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0B7476B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:50:01 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 22582A8B4F
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:50:00 +0000 (UTC)
X-FDA: 85536069360.28.A317196
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012011.outbound.protection.outlook.com [40.107.209.11])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2AC76C0007
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:49:57 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=KOiAFC8i;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf22.hostedemail.com: domain of ziy@nvidia.com designates 40.107.209.11 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797097797;
	b=0gsw4OJ5VcKTq5CN0UZq/PHdqs06i1ESEC85C7cka5+0WAlOUg3X7isSYc+hwV4HBPEl/5
	vLKxLxgQgY14HKCy4VY6ZhnGzk0wfle45FJKjdOJ0+lh2valk1Z8aKOmzmpax2Lo71k8Mz
	0R/r6LiyyIO7sXaKIs6AqKi5z7YDnGY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797097797;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oJKq2pr5L7FW8Yb8W1if9TYMURzd6tIcMNqnmXT0W34=;
	b=7P+C+RiF6CSnRsr5PA4ZOJUNHxrL8TdPTurheoA7r56R1H1v4lRVdbisaGskNFaH/sUCnD
	eRlWlAYSULa1QGPrXTNcILEk/rT77rdkgP0LP1BNGn1V9j6Ev+BMNGvJkqKmWCR6bez5zN
	DwdUVjZ6dAjGaYPeRrsd5nPpEvGm0Ag=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=KOiAFC8i;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf22.hostedemail.com: domain of ziy@nvidia.com designates 40.107.209.11 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nuYivrtyhbUXM/gWQCWWjB2fyTA3nkBpjjmxw7DmCMjZOJgc92vh0zBryPXK0PbJkD3gR9En1zRiXcRzaVmEoIKGkfnGOe52Wsy8hEc1NOvdg1OGKn+g1GaBFINHAmJ7RDy0FcGpyLR8GY9y4V5dIj9hEGbMNO2Sm3BcSVOuo3cP+FtnoS0bjVIJDIjAT+t/+5sF3c1GIN9rRO2Ywze+J7xXoS64maJ7ys9kqe+6dNtaftsfgDhjtwosjlJay3Q1SuTsQpA2Wln0b9Jj+vtGQ0UzCG4xQpuV/R9rYMcN6EUO5t9L8M0aZWLxHCD/pdEHPM4qH0BUGDh3KeuXgvAhRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oJKq2pr5L7FW8Yb8W1if9TYMURzd6tIcMNqnmXT0W34=;
 b=hEsvglM9Vv1na4AfLgS6uI3s+DwOBHgnjx9Ou1AyWfC8aCx3p/+vFX5ZUhLVoM2ue28efdSFTTFcl92yT7OwtMyzUSrx2/027LafwWiYk++tLQacMxVvfPfKW9Q2L/jIs14yxu7c8+wUzQ/qv+MiSudbUF55uUj3CynnpdAGpPJc0OilHMgfh8FNsc+I7ZxKbsb+1lfLdG/PkBdm5FAggJjTJhQz2vSlAO6PLBJSoLpqRaQxKzidL7ZY5ct5wpKl2Iej3LIGz/Y2aVlErtwF2bBhBN2nfZCz2rhUWuhnZNTOaDi7LeocvYSNYAhmH7sCjHyRpr9jn4Thb70PM/6pJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oJKq2pr5L7FW8Yb8W1if9TYMURzd6tIcMNqnmXT0W34=;
 b=KOiAFC8iPW2GK7OisNbo7MoVid8jnyTsMibwvUhYmYXWPOnNjAKm/kTu8t2N8gJTGQSAYPH17RyL2YYcdjt2X10dEYW+i/yPDoHTXjIG2io84eg3pu/mjux7CFipVAgW6ADgHTa2sQDf33LWzs8EIGFQlpU1CEm/nz5FenFyYkI7+7BEpGUyKK7cMHW9lD1m1UyIqKv1m1YPbwbwhoSTKSDhF/J2YyzKyQr9Vw55LMRMXjhFSJaB97jxxH9E5AteL2Mg0If4eIxnopW/MNf5OfknNKHBX1krOTv88URCj98OFooIM5AOORRk7htianWnsWiWkYOg1UizClGOX2rWzw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA5PPF530AE3851.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8c9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 17:49:51 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 17:49:51 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 12:49:48 -0500
Message-Id: <DNIXZYYOEYI6.22YF4E0D77T2P@nvidia.com>
Subject: Re: [PATCH] mailmap: map old mail addresses of active MM
 contributors
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, "Dave Hansen"
 <daveh@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Alistair Popple"
 <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrey
 Ryabinin" <ryabinin.a.a@gmail.com>, "Anshuman Khandual"
 <anshuman.khandual@arm.com>, "Balbir Singh" <balbirs@nvidia.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Breno Leitao" <leitao@debian.org>,
 "Chengming Zhou" <chengming.zhou@linux.dev>, "Chris Mason"
 <mason@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Christoph Lameter"
 <cl@gentwo.org>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Dennis Zhou" <dennis@kernel.org>, "Gregory
 Price" <gourry@gourry.net>, "Harry Yoo" <harry@kernel.org>, "Hugh Dickins"
 <hughd@google.com>, "Hui Zhu" <zhuhui@kylinos.cn>, "Ingo Molnar"
 <mingo@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Josef Bacik"
 <josef@toxicpanda.com>, "Kairui Song" <kasong@tencent.com>, "Luiz
 Capitulino" <luiz.capitulino@linux.dev>, "Michal Hocko" <mhocko@suse.com>,
 "Mike Rapoport" <rppt@kernel.org>, "Muhammad Usama Anjum"
 <usama.anjum@arm.com>, "Oscar Salvador" <osalvador@suse.de>, "Pedro
 Falcato" <pfalcato@suse.de>, "Peter Zijlstra" <peterz@infradead.org>, "Rik
 van Riel" <riel@surriel.com>, "Ritesh Harjani" <ritesh.list@gmail.com>,
 "Usama Arif" <usama.arif@linux.dev>, "Wei Yang"
 <richard.weiyang@gmail.com>, "Pasha Tatashin" <tatashin@kernel.org>
From: "Zi Yan" <ziy@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
In-Reply-To: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
X-ClientProxiedBy: YQZPR01CA0151.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8c::12) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA5PPF530AE3851:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e883387-f0ce-4fb3-ab83-08df58785250
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|18002099003|22082099003|921020|10067099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261009223027099003|261022075727099003|261102123227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	PF6O3SJDaHAL4oGwW5lYgeSmwJ0nYsrFsQJfMsxOEIGVZt9uc4e17uDmZ3shzuLXQ2V87ObmF/pvSw6cAiN7UPe+r59mQdq9AHBTr9k1FlvzOcPwnAwbn3Wsvc3bdpZkLQcaCg1tqdYro62kPCHRmnkWdM3He9o8rsC+yd4TIjEnEojDdgF7PE1ZvfUM+1/CdolUuYWIgOZYqTW9OJ6m9bkSPBwjLoh+FzHWiYOt242IZ62aRIcYUo2Vi4A64z8i0Lo2lmJ537qNOF4XrjCJem+X+ZpFEKw25xzK/8sT9DFCIpBd78NY2Jp5p8NTsXj3G5GUK+uxYP1bReRnXiXB1jHtYoWhNB02bxLnLSTQGQ1m/8MpE1aOeceAyGaAqAGKZCyvNbrU8ZDfeGsjiKxTq5Rdyx1Ofa1IMF7quvEZ7GfRXypj3j34uDnDsM1st+ITY2uyDf2bRHUSF8OsYxCzrUCB6jvZzgVWoV2LcMvsM0BxIg2aeOOFzI8NHMtSOG8jPF5n8Kg5KGZFVulwbKbLjvaEb0gRkzxVVUgYxULINCyBcDi/ekEQ1u+nsmfwxC6AdGrB3uKauSPzkCTacU52myAldIIcBvQQ/IYZ85fpk5SJmSM3+Kslj6kcxcs8ifY2K6ksHPOVJPrYGM6BTKCiuG5pRi/VvQN/o9Nv9m0sNrOOS48q27yPp1jJ3WKg32RRjSXm5o0YWCYZvtIPyM2rRA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(18002099003)(22082099003)(921020)(10067099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261022075727099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZmJBeHhqdmJUS2pxMG9RM1FZV1FOMWJsNEI2azB5ZlpzdUl1enU0TDRjS1RL?=
 =?utf-8?B?S09kazVVR2dFUXlITStGR0ExR2U2dzd4ZlFHWHN3Z0h5RHIvY3BoUTFpcHlD?=
 =?utf-8?B?MFZBbnFTV0tMa0hObjVRNTFINERiNGpsdHhGdDZTVzB1TjFDN2pvc3VwTHlX?=
 =?utf-8?B?QUh5bzFUcFZubzhLUWt6eGZjbXYxcVljWU0yaGViSWxpYUlIYlAzN1o4QmVk?=
 =?utf-8?B?Z21zTUFvUVpGTW0ySkR1MHpXaU9oV084MjNodlhpSFArYkhNNTgzc3lXVk9K?=
 =?utf-8?B?aGdqK00rN29PS2N5dHVFeFYzQis1Ty9CQVFISWloeCtVWDJ3NFNYcldjOXg0?=
 =?utf-8?B?ZmJSbks1SFdOYmV4QVhoVlladStHcHdRM0tTTmhQZnNFb3lxK2pFZDF6TU9t?=
 =?utf-8?B?eDdUODRtSElhU2UxelBJbDg5eFBEZCszTmxCQ0U4UGsydzAraFJ0Z2ROU1Iy?=
 =?utf-8?B?TURYc1NZNVRlRUExSTczUll5eElFUk5WVEluN2hLak8venM3MTExRUdIMWI4?=
 =?utf-8?B?R3FnSlRndUordlBMbVZoLzMxQWY3TUtCM3NVMkVuNXBpMmRxcDZYd0lmMDNR?=
 =?utf-8?B?NFpoQ1RjWmdrakhiMXc5enFoRHIwT0w2QlYxV3RvalJ1VjRjNW9rdHpwV1dS?=
 =?utf-8?B?VWZPbGVHZEpYTEd2K1hJaitUQUVhN3lEZlY3cDRWTVNCOTlwN2dTbWdsdkph?=
 =?utf-8?B?ZzB5dDcra3JEN0ljbzd1ZzhlT0kvaFpVQ0JZUTVIOVlLTXY4dC9rKzZVVU1z?=
 =?utf-8?B?MDBvektTTUJUTXBEUjNDZ2UwcEhhRlYwRGszcWZIeHJJYng4QnZ0RmJKK0NG?=
 =?utf-8?B?Ry9tdFNoTWtoNTRRSi9valVwNkdidDBMd3k2RWE4dkxZV0VXTkhNTzdRblZo?=
 =?utf-8?B?djV6c0JsaExlUHY1TWFtRzJ3YXNJYTNwL2IyTTR6ZTZzQTZHRFNhS21MS0lC?=
 =?utf-8?B?dVJGYTJQZWRKaklERUpXMmdmMlMrQjExUldLTmd6NVl0bi9EZEdJT1l1TnY3?=
 =?utf-8?B?eG1pWEp0WTkrNXNVOEltZTkvWjB6Q3JLRkNMR044ZG1VNld5Qmx6TDVEcDFH?=
 =?utf-8?B?aEpmd2JWeU9EQzdaRGxOOE1DaHFEUXBkUndIR045UlB4QWdwSmtMMGtwUEdJ?=
 =?utf-8?B?bFBQemZzNDkyTnVlZlZzajI4bWM2Vk9wS1BkUEVvRisxM3dMNkgrK2Y3QnhW?=
 =?utf-8?B?VE9EQVN2SG1Rak1SQW5tT0w1dmM4c1I5S2o2U1JaV3Q2QWNOK21UK3ptbkF2?=
 =?utf-8?B?TzVDV1E3S2ZselY1djNmL0NCZEVKZ2ZFeHFDOGF1ZXY1Snh1cy9tWDdDZklG?=
 =?utf-8?B?V0Z3UUE1YkQ5R3FZTmZKRk1QVjFPbndBZkZHRy91K21xR083T3pqa1BMeXJN?=
 =?utf-8?B?dEhRZUp1bUNqTkV5WmlpeU1IRUdmQytlVi9aK1JVYy91RGtGVW5UNU1uSW1y?=
 =?utf-8?B?Y0hZTE5oNTBYNi93Vkd5aGg4bXZUQ0dkd2JreFRIWG9QQS93Mk83OE00QXE4?=
 =?utf-8?B?ZXM5UE92eE9IMlIwVVVpSlRTdUlXOXZkMjVFckowQlVQRlJaL1V6QURUSDNt?=
 =?utf-8?B?YXRuT0VnNE1JS2JVeWdxemxtQjhLOEc3bU5XOG1MVlM4dVlhdjJhUHcyenhL?=
 =?utf-8?B?Tjc1WUVnM3BqdHBuY2l5VzZiVGxlNVhmL21MdUROYUY0Nkd1amdYeWlhZ3FX?=
 =?utf-8?B?bWh4RHRYd2ZRbm9WbS9DSGh3djNKUTJ2cnJhMTVxOWhPbjFjS2FyZ2wrREtz?=
 =?utf-8?B?VmFDZTBhV0JaazBXblM4S0p4ODhOU0dJbG83Y0dzazJ0VEhicWRqd0IrQmNj?=
 =?utf-8?B?WjJEQ00zRXh5YTJ6cWg1TG5DTTBzQUtLaHRRTzFnc2FkNHFrRjZYWFU3eXdq?=
 =?utf-8?B?cGJpeUkza2Y5QTlyNzIwRFVnY0VRb1JISFo5dHQ3MjlTZUJTL0ZBZ0ErOStW?=
 =?utf-8?B?K2F3eXg0MkhFOUtyY01RNXYvVjRQSDlCUjZhTlVqZ3ZhMVZnQU45Rm85OGR6?=
 =?utf-8?B?QnFrYm1HNUhQT1BCUHp4dmx4anlCc3U0TFpXVmZLUUxzTEJOSGhqZWFvUm5v?=
 =?utf-8?B?NlVnUmRQZHI0VUJKbndTRHJLRExoR3RQTzYvWGw5NFJ6bzFEM05mRGM0V3Zt?=
 =?utf-8?B?dDZ1TVQ4RGd3ZlRDOEg4ZEVwMTdsZ3h6MU94QXlaVklhcERKU0trWlErT0xM?=
 =?utf-8?B?VmFnS2Y1Ni8wdnd5YzJGbDNjR3FkSmVyNEQ1KzExbEQ2VDNtNlBEZDlvcWRR?=
 =?utf-8?B?Z0pWTHNWdTIwSlhGYmtKVjN0NkZRWFVFVXNDaFNBSWd4Nk5SQ3ZBUVp2ODF3?=
 =?utf-8?Q?+hkxQm8muWv6mAuz3o?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e883387-f0ce-4fb3-ab83-08df58785250
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 17:49:51.1692
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3w9Yu5pp7/Y/7qaBFpAcrBqMrRejah719emaMtp8LfcJb9OiUrI0CJZ/bHm2kRiX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF530AE3851
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2AC76C0007
X-Stat-Signature: ngjqm4uesopnin9gc6ssexx9mopuh79u
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797097797-271576
X-HE-Meta: U2FsdGVkX1+tTxabLvD60RtP2N/RX0WkOFQckgkuXxlRrFUpHME0eTmOZPWOgfnZXqnVuZWBHjaFDdjnNdZCxGWNgQQx3iAu2Tl6LZwJ8fmVlq64O3IVkDy/OXi33sa6XPikaaOsu+0SFArWe5Kua6iVtl2OU45wjAjOMuW8/6AUh+mTqtr/m5YVfo16QIVNitmo1XNQhObuTVrMXNBotAP44XYMYT4yOQkALE+47/s1ed7hbNdiMb9j6qe+7IzySiXFQ1ETm/FAcdUtvN2TP+fvYVgpCVBY6ghmkYcHQn+LdeSWrX3J1TOaX8wo45WAO8g+2jpFTT8R2K8yNCYtIvxHsGriUn3A3VriSPxUanjQskNJuyJkhgv+8CQjW4KCZ1RpSpEn5CjMP3K6QTn+mNjnHZADLmGH8zmYHO4poZpFpJUI/v4DvzuttcIg/QXJuMomrQoM0REW+gLWwrEcuMZ0ilxIUk8tPtayzOaMHetaB+KD3EMh4Jovf4peudVR0zcaMddHKT3c2zeRj7OOzqiaDQ6vJrrpzcyZYhDmgLbfW/f01qEoitYBUnZQar/MmE8wpf2AMBNbRtaobbSk+xQ85ZxaUtQaV53fz4M56N1t8qaT7MrysCeoSB/j1pkGUpQfOKpA9I7PuSfK1ljReZxuusBZh+Ha5FSeZkdHFGHzD3/7F13x8TulGXYy+70Yt/1OUrvqP/iff8CqwBXR8zwTccYCteyGurXdMxJMB9mdVwUKdCaTwLhswkMkoGtqXYu2i8GB5dpRy6WNy4qsQOKJvr96dNZk8oJzscl4+GVVDPxM5Qznq2OB2rBoEKoajNHgoaY8gBruMfVWRF2zdy9jjr/tQu4tX+r64yRYg9emGwPzCfCGJj7AKEGicwRw48KxpyEMjCL+Z/WP4CKbieK8Ward49LhZrVOT841eEt+yEc6SvFqrR+VdBH2p1ky0IOyPPvddQUaOKbJf8J
 pl0iOOB5
 V6tNUIDIXUUxEBTln4OQbZNUh+u47ZDo1rEluQSCjQ/k7aiLcyo2geCZEbBXeMKNf/IeE59YqXGXDFNaxq9+3MPqd2XiAbHqIs4eKgaZ695Emh7KASGf+vUxdMZSpValXWQq1GAjPLrJQY8gMVgbfjrIhJ8O6MQ8EFpuSxkFTIbazo2QQWIGenR2i9dyCy4iAvzCSjhMDolRLLqE0375JWZeulb5sTlZpP+2ekzt4OlVVWmbck8f7ZXWMT7fnXuA92+Yr2hHAq4oWZok0kQX5OSz5s3ZZrZpUcbRc9qHfXBUjEvBApVU1LxZLwdWYn8EIKR6zLbgehutZErY9NjURVDgktxMy61EspwFFX1NnuNdypT7hbfQJoBsOBxUxlbk/czUH+usiV70suesJFJEugaAcwCuLfBv8xHMgZ6AvWB83yCMBFkvCHQOlSn0W9toP9CTPKhPffAggdWFOMtFRvkpoty4ysPKvdGz5a5XQ9BvVqXEZIfZG7pMgPrK/bZnL7C8vk+nVWv85+uRrXGYGFaWXi4bPychva1yPJ2Vy9SHAeLlgLOsT4tHXAq750B3Fi7rMh8dHdYzODLxLspp8izdgnzVquTTSq+LENo9wnWpgrIh4UFQKiJu5z3+pK9PUjuadfdoziFUhGUEdlYaaqcNAaBq7eZU0Nf2CAEjAqI8i4OPZcEfMlXGbX3AFFnqd7o+b+Dax0KVrjDH6xu7QTYmIltzkf5fcrzJp+V73UbegNAJQ2AdOw14N81M/ioF36XIvRwqjA2AppJvISr8rBaHMTKym1Js8juyZ1sN2xT4Yjb4DXzDTSFuMtI8B74+Aqmqw+2iBxPc9l5zdMVGqhXdggr/xOKk3P0MjXIXfrxBAVO10v6q/aQcu43Pdvp3qCLTk+mIMNyp/AcjhRYHe/bYMIZxzrF/d0TwHHQjk5rA6qjThZg+K4OLySxg+3XiJN5i80wRwsRuhX4LNZhxYmqULl65p
 ooD6elL5
 8Cl5xLvwFEobDfV4/ybSitbSrJn0Sqi0aJNKwysFGat6saL0/Xs1GmYr1sfUyDuyIRfPQ4qdd95qyT06M49SxTXbaf5VRYNVJkhlbl5uYVyY3HAlQomavXVbwJTuFjtJZ+LOqSArgyD5SWL2bBLfvIJ8uBEOrnBraGi/XD56bf9O2sDDxdjoNdP2W8znIIe7XWu+uZjAv9OyKFU0R/yUOdpNVv38rA7fZnVZS0SJNevJE1zexo2oS0qtTD82WMEP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 12, 2026 at 12:47 PM EST, David Hildenbrand (Arm) wrote:
> We are missing a bunch of old mail addresses from active MM
> contributors. So people get "surprises" when just using "b4 prep
> --auto-to-cc"/get_maintainer.pl to get the initial set of people to CC.
>
> This seems to be especially relevant when fixing decade old bugs ;)
>
> So let's try to improve things and add some more translations.
>
> While at it, fix up one of Harry's entries, which still maps to the old
> Oracle address.
>
> Acked-by: Dave Hansen <daveh@kernel.org>
> Acked-by: Balbir Singh <balbirs@nvidia.com>
> Acked-by: Alistair Popple <apopple@nvidia.com>
> Acked-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Acked-by: Harry Yoo (Meta) <harry@kernel.org>
> Reviewed-by: Hui Zhu <zhuhui@kylinos.cn>
> Reviewed-by: Pedro Falcato <pfalcato@suse.de>
> Reviewed-by: Ritesh Harjani <ritesh.list@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> Hi,
>
> I sent this beforehand in private to most (not all) affected people. If
> anybody affected disagrees or wants to handle this independently,
> please shout :)
> ---
>  .mailmap | 78 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++=
+++++-
>  1 file changed, 77 insertions(+), 1 deletion(-)
>

> @@ -1063,6 +1138,7 @@ Yu-Chun Lin <eleanor.lin@realtek.com> <eleanor15x@g=
mail.com>
>  Yusuke Goda <goda.yusuke@renesas.com>
>  Zack Rusin <zack.rusin@broadcom.com> <zackr@vmware.com>
>  Zhu Yanjun <zyjzyj2000@gmail.com> <yanjunz@nvidia.com>
> +Zi Yan <ziy@nvidia.com> <zi.yan@cs.rutgers.edu>
>  Zijun Hu <zijun.hu@oss.qualcomm.com> <quic_zijuhu@quicinc.com>
>  Zijun Hu <zijun.hu@oss.qualcomm.com> <zijuhu@codeaurora.org>
>  Zijun Hu <zijun_hu@htc.com>

Acked-by: Zi Yan <ziy@nvidia.com>



--=20
Best Regards,
Yan, Zi


