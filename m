Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9355606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DVuddF6W
Received: by kanga.kvack.org (Postfix)
	id D680D6B05B7; Mon, 30 Nov 2026 11:33:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3F4E6B05B9; Mon, 30 Nov 2026 11:33:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2E116B05BA; Mon, 30 Nov 2026 11:33:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 904BF6B05B7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:33:03 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 23B4D40B2E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:33:03 +0000 (UTC)
X-FDA: 85492329846.19.5B5A757
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013012.outbound.protection.outlook.com [40.107.201.12])
	by imf31.hostedemail.com (Postfix) with ESMTP id BC06C20002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:32:57 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=DVuddF6W;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf31.hostedemail.com: domain of ynorov@nvidia.com designates 40.107.201.12 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796056380;
	b=N2WR6BRIi/6HN3FhvxsMbW7EShapv1ilRVGIQduyWVyh0+4AJdE12WADkh3qvtKr4POQPx
	yAXrMGRToJq9U406AqFXtPXF8mku3b8AI+tLH6jc3sP7kRLA2BDpKJjBOcrK0WQmV34XFq
	kJyf/cPJ7uqIfzrDKcZ5pYGjKIbMo28=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796056380;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vwiJ8qqo8DOhee19TgU6DY9j0/J+wnkMOgPltuTHsRQ=;
	b=8rJLn4jLU0fc++6i4lSO5WkhYeU6Rc0lDXSvNYDK0gPoxZeqWSlDKyUDVSYr+IVhXP3Hp1
	dou1yfjNbuSScAV+6YtvwVCRuMQ7Q8gmOwhytZ2SszLh3/sNUqVjcuO8kVIEHbPtNFkYD2
	62++wA5U0AnkH87soliLCcjdV88Ox9w=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=DVuddF6W;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf31.hostedemail.com: domain of ynorov@nvidia.com designates 40.107.201.12 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xyHx7iQM5fUAE16gxoi9e/H2grCGIBr0qkJdFzQxJ5M7oEbS6GWdEY1uMX37WlIGtWII+ndgnCk3hG9UBNxzctyamWaVixnAI7DyubsuOkTIbH8aOqpdnO3ABGaico/57Y0VBMbZK0ot9yU/AFV5LpM1bi/Uo/+K7hLRiamSDsBDiJD1p63KlhXsy8nvRk4izYlCjcslnIB5my9h0s3XVzoUw1kY+rJaUHsLbx8G95W5Ta/IfkvAybTbm/XzMvtGfLIYWKfT84vCVThHjYv/UrCo2G6qVyL3d7UCc5IKKMs0kcdnoJOsT1GBv5g4ISW4aCbFgZMtAcZJ5Bk6EXpNqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vwiJ8qqo8DOhee19TgU6DY9j0/J+wnkMOgPltuTHsRQ=;
 b=QvlRJY8CK29Mez3JO1V+oiRr6eX0o+xyNEXcqAS1BZBWf/h8POEl77BrQ/+prcMA8LqYU380WIlbSympEfjq74NOX6F3SRJyjnty4gKPu6GqlDq+2YA6A72kBYGctHKWd8uNfYBBcZ8q//J+u+yJyy/Z3e+/uVMGkiK0Xhgyyk9MN1TJU1xOD3pMABiXVR2NKEdkmJwxYQiGuqwNQugfrWI6tL2kRG4CeDAhF3l/EmW6nSdhE3p5iIdOjheH4S0vRSf2NEQ1Pyja1kwQvrlqDDOCjCfLjfVT+cGFVcZ/iVWfaK03PBjAIi84RYBT5KNbudjPOBicW8hW/mu1TgaGEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vwiJ8qqo8DOhee19TgU6DY9j0/J+wnkMOgPltuTHsRQ=;
 b=DVuddF6WXugh9xtam9TMtrOXb0UP6NJj37q1VhFLtF8HlSw2F4bH1HSyLkiIhC0+FVjfVSkTZW9BMshUnktCTaSkwmuBVcpu0fZwqrKrkqWar85mYFr3WkqFcIXhMyHQcyueTCrsNivRZOeamWaLp5qQGnXaD6kAz3//BgLq+pqs7iA9JoNdnIrgF3ezS4a/liRqmaodTWD7/6950P0GYPuc4pKJKHG4SkVTIt35MgT/vXoF3n7IQ1pDNccI3UK/sUtBNATK/Q5Ry6v9B7w50pCNwuvKLKopP8zAQdzsll077HG8aWh/EfMclf+f3P3GhrSMUQ7ATwv6F8xOQgk65A==
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by IA0PR12MB8227.namprd12.prod.outlook.com (2603:10b6:208:406::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:32:51 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:32:51 +0000
Date: Mon, 30 Nov 2026 11:32:48 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	"Liam R. Howlett" <liam@infradead.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <aw2lMLz-q4M9kMKU@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw1i4o4RrVpUg3L4@gremlin>
 <8e3cd089-308d-426b-a40b-6f5ec545ec7a@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8e3cd089-308d-426b-a40b-6f5ec545ec7a@kernel.org>
X-ClientProxiedBy: SJ0PR03CA0112.namprd03.prod.outlook.com
 (2603:10b6:a03:333::27) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|IA0PR12MB8227:EE_
X-MS-Office365-Filtering-Correlation-Id: 449fe207-b211-4183-64bb-08df4eff9337
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|1800799024|366016|7416014|376014|4143699003|6133799003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	AmAO6VLlf8HPx8AGVzuCg8yDhUy44p80eMusG3bIiNWL8+EXz1by2Hzm0WWHyCWynhXKOqSfRJ0hdpnXecKRt2rg9Btpa5fl7S7g+R1U6kOdJPYbRIYcjJUssb74sY6N1Ntwg0bSfkiNJIkDAhmgTyEE7fvYLeSLbVIAny8RP9sRLWU2XEq/iNqczJZ4Y8oBQkZIX9cThjdqLnGm+junZlYOW+eMISVukkgh0R0g+WQ1pY1HzM9WC5obPtf2lR8LoptVCWIoLExWqUIGahGqKTPJO4Xh8Dg1nIpyISUavhvjyZl5xA0DbjFsRRKiK+tO/DVUJbA1AxPSgszetiwS/bTG6SuNbMs873uICC7r8g/yGCF0Y5DiLarPkjGiEJb8ziHRPcp+yyZbh5bfHO5JH+6NMg8Od+e4TAciPB8E3ozUG6FFUmi+pLplvO/DkWQ6dqvaZ/xLF89GdcpqLrWfEUd/2ajVQ67Eo0s98j6j2BLF/pkbCdLJOlZxwnIDZRPHTI+kojreF7cwyf8fMer3Lh9pCH/KmU0JmH36+VdlFW7CqL1SReRR98218IVUYesPt3FDQSp6rWnRM+8ZxRAoHeNZt/l3incePhIyTPq+L1k5wVa295YLMCSCwCNUaMjfmLxEdLl70ManoyamuYLshQbK1gQknMJ0RD2nB7Ano+k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(1800799024)(366016)(7416014)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SraJNHMvjF7qklaKJ4pcXwhk/6/FX0lXgjhjMlG9tEF3TOe9ybc7Si3IT7HZ?=
 =?us-ascii?Q?OALKQ5nUL2qSOaE5FtMSAzeswuBofBI8ENq6X5ngkWGw1yEp5EhdSpWoNAvz?=
 =?us-ascii?Q?J1WzHC2cxQPjjmpunDgcOJ2QwSo+kFsDaeD+5PXaynr7qeCUdF7xNRGdsPF8?=
 =?us-ascii?Q?7SUELwI7tHQfavR0GYWDAT7Ht16j8Qai/nWwKRc4EPduSPBYdqfI7EwrTTQ/?=
 =?us-ascii?Q?HoFYEtiN8hQ+vE1U+No5N+dP0pQffwRB1RYtYoOk2TTboRCzgBV2lQb+Jsmj?=
 =?us-ascii?Q?gTzWua9PbOCb2gy+gZ+gV+nbvuuB+9xqaPMb36i5PkxqsnZ3OqJN2LzxxiiI?=
 =?us-ascii?Q?3TFEA3bFKOmCrUMhwAQnKfZnsx8xBM6+MJgCVoLr29/KlGLUvDRzXjOAHfiR?=
 =?us-ascii?Q?mypmlbgdQ5lJ9AtKH+dtIoBMYJnp5xoo4aWifchAH5ahJ8x/F+Kklnt0/D2l?=
 =?us-ascii?Q?Z4tNwhO7mPst7DIaov6KCQuoI5yYrb30IlmeCQVM1zf2hbFNEbuimXR3GP3F?=
 =?us-ascii?Q?wVIAegX25FJFQFTsG0SjrQ1eEhWBEF0YAwYnAZRWLqxI75wB4u+CxnLSCv2P?=
 =?us-ascii?Q?ZUn8lkFfeTlfdkQDMXK0p079D+Y67/h3vjRABQkcVyZQuz/wOGtnKwEmYoa9?=
 =?us-ascii?Q?21P8dlGUiDSzpOFmryAx9u0MDZVif0gxy3+Cpb2JGDIJXMBFEex0u9Z3Z4bg?=
 =?us-ascii?Q?nReEUGgHxfokXWpGscccWq/oHDY3La2+SwpVbCvYFVQm4Cxm2pEjWkScNgy/?=
 =?us-ascii?Q?tdGLZnQdPL27GTSV/X4QfSxJhej/UgeoL5+F8Np+C8S5e+r8RDuY2VG5zqpV?=
 =?us-ascii?Q?rqLOTBIPgIT8F2TladXSYO31DQeZNtByfSenbkG4itTN3CX44c7Wz/74zGvQ?=
 =?us-ascii?Q?7yjwHiL5Ady/C5TzzZT1pRrz05VIHMZCmgvMULnxhZClQhiuA6yIZR3ywoSv?=
 =?us-ascii?Q?fhuYDEzqias9gIn3RWCvskUxAjFIWP7ZZAdPY5nGxEVN8v3DB4woYQdo763f?=
 =?us-ascii?Q?nDjsQoK4fuKDsskQ4yY8yZ8M0S0aSDE69C1lPc45QnmqjykprVWGyCTdTI7d?=
 =?us-ascii?Q?e4cIjnK+2ne9j2z08CTXFJnvuqxtlcQOKbC0RULI9q4KeSKQzWspHWB8X0hL?=
 =?us-ascii?Q?+Bmg0qmrUV6zzjrHesF0Hh/z8NcAutorkBWC08hwZ2F6PTC/XnTgXViyPQij?=
 =?us-ascii?Q?AsxFJYzAoFZhtu2X9xGCEn5zL39arpXebBirgiPVnW+CXeGfdt8SNfubBru2?=
 =?us-ascii?Q?UEhqySQ3QnooHwVi4DImixphc0qnhH8VQg1ztHv8yGFIfPw4AAM7Sg/GxdEJ?=
 =?us-ascii?Q?r7DGp0N2tZVWRUPcEdtNPOgvaIAutVsojzEVj3vIXAnV4GUGCNNEFxHgeriK?=
 =?us-ascii?Q?uK3ehnVKFAXhkMqcN1I9d9oLo9R13nps72GNWMdjCy26b1vZTwRCOS4BHq7Y?=
 =?us-ascii?Q?XKIv3HXWXpZBLL59X+XojGBaG1Jc4x6VkNnY9bPqETvYrmv33YMmfkiDEfLH?=
 =?us-ascii?Q?Ysd0P2W2wRoPHmxOPYlcSaWL27vByMm3ud/Lsdr3TxwNgMiwy4gpmxtjPbi4?=
 =?us-ascii?Q?uUngq8NYWkbp94FWdwvXMAeENjKFmOAQGZdnNu5L9EZk3OTfU0Xbn+Fs0SAZ?=
 =?us-ascii?Q?WcD5TUz1SOTRJTursDHVq0t32+bLqKeWidIrDaP2tFNVo7GQlI7XTwtE6cBp?=
 =?us-ascii?Q?/TK9N3fy/iQa51f1c40L+XHpFKPrXliOSiDaPqvA4O5ZMtBbADbmmz1hEA+L?=
 =?us-ascii?Q?w2woPPh4vCa+tQybsJsPkWfTaxvSJzndtWkx4Q9uTKU9/TctshKb?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 449fe207-b211-4183-64bb-08df4eff9337
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:32:51.2354
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rT1Gq2XnhFS9BInc5Ts+WBFgG/sR6fpGPVm52PdtJp9Q/sKDuxVNH7tezcwMKeyKCtVe6GQpSySav26VddkpIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8227
X-Stat-Signature: 6pnco6c7qp9aaczszxnphn5cfyffjwru
X-Rspamd-Queue-Id: BC06C20002
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796056377-434469
X-HE-Meta: U2FsdGVkX19oOb/FeNUO58tqU6JCV5oQBLmOfkAbqS5yO3FM8o+V1eN47oF6XPjpS24F2F/6S6tW6GVee2JakSggmbAvrvn+4UIoHZMKAB2DT/094D11oJfqYgaGrNE6AlzQhej4Q3Dgb1BohdzhF8YyJD8voAaAYSMwxOMeQy5f8Is5RLrRFyac5Csof1f4KCaOSJAgaW/VmVSZ9laoBI7KUcNKcxsXTvnPXJs1dRemVQXTnFSN269g8JHc4bgrzXztYZkhf2i1PCoFpdGLlPn4RIgbFeSeCVic+xCLoBEleBdQmCMaQYzcPQ4LKEqjb2qXqxZfSBcgp8yS1fb49EZRIAmy/z0XCZ7fIfmurshVlD/WcIeDW3Ne133bzmF7tUWIN8i0FFNBeHNc+uCTroiOF1VSzfyxT3BnZHP0h3ja5J/b52Yhk2vs89xs414szadDUV0az5MrevyjBsEMKNZK/QvIWu3ZyAKgfriVJIOJ9sBnD5gwfiQO9NaQBcsCMDO9s611OoFJbbzqKv5g0vbisKGGtiJDSSb6U1XF0eyXT+imrsIRg9tvdpod1zXiZsEUh7hTazosHZBKjm4j5cdWMrxf94SkN8S8uMh1R35ly12khDbaIs1wBVtEY9kdVJtpUCzylQPRnyS9/7vHwgBxyMJ38ciBhF784RjqZ8n8pQGlz6nvEUTZ5GyY11CVuthMbWfLZrcrBCUwbxqFSTJ3LBMnPoJOsGADBuI5/MlXI37I4t1O6ZMXxAfw9dxaKf6RLgrAE4IqdITKYj/DETCRFmTb4FKkj0qp+teqP9zqM8GMIm08r3ue9vLxSYTyxvDuyKYHFyIHFyuZ0a5aNAG3rvadPyw827jAu/Ta/HyrB90Y8J0Neyf7wO667JFWs8yPUwc9OBk05VFPS2O+CKEBNsC4gQTBeF9KwolKcChbRqRkpiEJxZfALPNPn7NE6klN9+ziCFJS8L03JhF
 gzWryG5K
 lRiTG27RJ54W4UYAAls5JAEcHkZRumS2WocPwoPmxuP533bvBnUQkBoc0QR7J7Qb9E3EENkgU+hiQHYBCmB4CZ4Ssy6V8CjaMPuJ2T+OnC50FkrfANbYzG5xjOwR7tFOKQQLwsAPRCRymmBSS1ePgvseGkuoYKV0MKE1mGw033uN3vlhEdTTpGLBpibYjdGJBD5U16DtT5VZDqPSAd/0ntrJrY3X67CkfIrm4yXk+K7wotlk35gCyUm8BV8jFKb4HRStcO0a+/u9ETVASI9jelmwJxm7SuNIdBxndqyWOr+1+sYCKP4YYML0bJHF3iPl3PnFSaiHQf9NZxUen63i3bCxKu4hCvWscIoOvwLN24nHtMrqMlB4zTGrYXhz+rImXfmCQM6mDh6vcxRPy+y0Na+5QOsTn5CvmL9vEzMOHWybDQxQyOrBDfoVUMLzzVwrTSgzVeuIJeFlShIhs9XaLozu8olxI52HkXIpfTmlEGqqjbA87QPta1v6oNjrEitpwTVsOkHejxBur91tYJUvAqamcIezHtPnuBcydv4eH9+J/6gyfLJqsP6YWQiW/03uQgwCEgjVScqbhHQ+peOlNeNn860EoGxEVOEvJttoATLvLsKjGK2UbhO6rNnbyehHk7xiK59kchhuaiPFe0jaG/c6ksxEqxC5iFjakAuoWTToRCaXZJb3ZBYdjOglJ37ZzT29+t4msFLsrSGc912MsL01pbk4ktblX+uOEKrONIzpgems+SdHYVg/NYPSU22tRS3pBc2d/ol2WHRDAqyMYySx2nggWvbCqSLyj+5JHqQASWdWTUjdSnSP9uEyqhUEcut3aUFbE+LaPR/brRg2kUVb91Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:17:53PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 12:51, Lorenzo Stoakes (ARM) wrote:
> > On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> >> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> >> nr_node_ids describes the runtime node ID usage.
> >>
> >> Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> >> actual number of nodes is typically smaller. All nodemask functions
> >> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> >> on every traversing operation.
> >>
> >> This series switches the kernel to runtime length of nodemasks, which
> >> also saves up to 8K of .text for minimal config, and accelerates basic
> >> nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.
> >>
> >> Yury Norov (11):
> >>   nodemask: add 'small' and 'large' compile-time sizes
> >>   nodemask: pass nodemask length to node search functions
> >>   mm/mempolicy: reject migrate_pages source IDs beyond nr_node_ids
> >>   mm/mempolicy: preserve full-width userspace nodemasks
> >>   mm: switch to runtime nodemask length
> >>   MIPS: IP27: switch nmi_dump to runtime nodemask length
> >>   ACPI: NUMA: switch acpi_map_pxm_to_node to runtime nodemask length
> >>   mtip32xx: switch next_online_node() to runtime nodemask length
> >>   nodemask: add nodes_copy_and_extend()
> >>   sched/numa: bound cpuset trace masks by nr_node_ids
> >>   nodemask: add cpumask-style operation size bounds
> >>
> >>  arch/mips/sgi-ip27/ip27-nmi.c     |   2 +-
> >>  drivers/acpi/numa/srat.c          |   2 +-
> >>  drivers/block/mtip32xx/mtip32xx.c |   2 +-
> >>  include/linux/nodemask.h          | 122 +++++++++++++++++++-----------
> >>  include/trace/events/sched.h      |   7 +-
> >>  mm/hugetlb_internal.h             |   2 +-
> >>  mm/mempolicy.c                    |  55 +++++++++-----
> >>  mm/mmzone.c                       |   2 +-
> >>  mm/vmscan.c                       |   2 +-
> >>  9 files changed, 123 insertions(+), 73 deletions(-)
> > 
> > Thanks, given the current AI-generated fix onslaught I'm not quite sure if we're
> > looking to take anything non-fixy further this cycle ([0]).
> > 
> > David, what do you reckon?
> 
> It's not a lot of churn, so we might just be able to squeeze it in. No guarantees :)

It's not a fix, no need to squeeze it in late RCs. I plan to move it
myself, and submit PR when the merge window opens.

Thanks,
Yury

