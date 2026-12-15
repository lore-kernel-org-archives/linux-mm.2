Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F564606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 23:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=G9f74xRU
Received: by kanga.kvack.org (Postfix)
	id 1C4CF6B05B1; Tue, 15 Dec 2026 18:08:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 175346B05B3; Tue, 15 Dec 2026 18:08:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03C506B05B4; Tue, 15 Dec 2026 18:08:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C3FFE6B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:08:50 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9383214081A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:08:48 +0000 (UTC)
X-FDA: 85547759136.04.C47E17E
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013012.outbound.protection.outlook.com [40.107.201.12])
	by imf22.hostedemail.com (Postfix) with ESMTP id B9D7AC0008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:08:45 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=G9f74xRU;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf22.hostedemail.com: domain of apopple@nvidia.com designates 40.107.201.12 as permitted sender) smtp.mailfrom=apopple@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797376126;
	b=MVxeTMk7N/4L/4FHRZIGnOwd4tCw/3zs0Wnx9k99176ddjKwAH5w/gdbJALkwc3AX3otqv
	fxoADn9V4FnZdiMw8FOQEiGADF3gmrq1MNC//XysmRq6SQB4idt4VcyEM9CEWwh5+bejpx
	1jkN12XUlAeVnlcM+jnXZhx9rhKUYc8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797376126;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pV+xWuVCpRtBbvPlsCOuq3CW/cRolY4shrHPxvM0uKc=;
	b=C2ii9DBI8KXTG6Qz7nuq6vMG1JQ5Jb5sqk1X0X5I33zl6JMLMC13j4DoXeqOC+CyZfWiek
	zGTeHEz/6mG+4E6AbpYNwwcZWVlkDz6n7dDVErPpVCXgQzgsM/rg7VBeZQpX44yfeBe1+I
	ftB1j5Ll3SwaHsB9vjcBhY6wec/7y4E=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=G9f74xRU;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf22.hostedemail.com: domain of apopple@nvidia.com designates 40.107.201.12 as permitted sender) smtp.mailfrom=apopple@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SJ/yOdl0l32B+hwNRQ3UFKiM4dr0XnFUHG4ebPTWjhbtaLlMM+1V5MlXJKXF7Rj+BCUYMmJSVq2vUGaAdbXTbQqYlGIKgTJrs7gy7U29myF7uXKMaAP0gQ8C/wQH8v0mxi5HVZKCYnwtLdIprF+h8ysizXwJUeoD2eGVyaO0u7LxmHY9jzW4BHAdzu00RzET2TD6uFWS+3tV2n2K2eprxrbbOw55Y2Jq9JtOpKLnvi2HwIBR6lB0IfuQUOWEmbXU/09ATCmIIsr0ayCbvT4ClVj63uMx3oA5nEgZeXh7S/itWyoZYes/+Ouashh0bwHI8q9VRmN1gflZz/7LvFWDfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pV+xWuVCpRtBbvPlsCOuq3CW/cRolY4shrHPxvM0uKc=;
 b=ObSI3SvCVuCMBInOaJ3TePHqU0Jxafd/qZ+xaht8XepMwllP3dBdda24zNWVr87j5QQjAEe84keC/n9X9tyhvnChpKOIIoYFFJSZX8RMle66E8xtHxNKfe5+MvnOK95iwshTITvrg6l2dVwaGh3an16cbZknqHNtkktiwQMfmnDM5MyzA0yz38qKaDudqm9F7O0cDDxgytwrvLv5+M7WlxUh1hLQ32MaTmoKemL3ChSWYTrpndEmYg1rTrW0pKW4Oz3Ra+T9jtqYspneQ7v7hwgV2gdFwqiXEV3sMF+UAS0wPX3OSJYc+wDiF1KdpZ+EWUNlv5QcbjBIpW4q4gtqYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pV+xWuVCpRtBbvPlsCOuq3CW/cRolY4shrHPxvM0uKc=;
 b=G9f74xRUjFxibvsRof2iBryORdSEaAGP5XJG50MFi/Kcvvrgle8i9oPqqWZRBPy7MFhsSO8lbCOazEzwwTym9MyYqQ7+q85jBVT97tji3plpBhxAUDQG33VVeYdfOMc91BI+XLDgQBtjjG9K4FnLtQErI/uo3xqAVncPCuv8jCb+5Dn433Wc6Cnr1oJL0hVOm05cDfhkJOLKB7osMa1YokZeKDZUCc47+gDTnrKdSyoV2Uk0H+loG6XslndA856nlnMoqHr1oSfsYdxBANlomFajzlNX2zJnTVhWYumwdJYgt0jPq/3JoP8Pl9x/TNT5Wbvh9mLn2A1lBGsNr4sW/Q==
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by SA3PR12MB9160.namprd12.prod.outlook.com
 (2603:10b6:806:399::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 23:08:37 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 23:08:37 +0000
Date: Wed, 16 Dec 2026 10:08:32 +1100
From: Alistair Popple <apopple@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh Dickins <hughd@google.com>, 
	=?utf-8?B?SsOpcsO0bWU=?= Glisse <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
Message-ID: <ayHG_6L-wsbC3LEi@nvdebian.thelocal>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
 <179737044096.1830275.8311621630636361233.b4-reply@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179737044096.1830275.8311621630636361233.b4-reply@b4>
X-ClientProxiedBy: SY5P282CA0093.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:204::13) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|SA3PR12MB9160:EE_
X-MS-Office365-Filtering-Correlation-Id: 15d97664-6ab6-4e21-5e0d-08df5b0059b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|56012099006|11063799006|5023799004|4143699003|22082099003|18002099003|261022105027099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zu24j943G1M4EYbobWN0ts3TI6FPN+t1eZpYza/NvV5P2LTSUq0ePKJWBZOxxOC3nETr4xjsO4pt5vfZJfKEDukxQSDy1qz8mV92z6WpPUgMgtfuoT81fj3sbxi2frwp9YmpewiWmqKgZzuQyNsGtOPkf7IU8qLdQIVFFLxlAV3FlmZI1g4kMPB/wWDKLTAx5ntX2sfh4TiVltBQ6KhLggpa6MQr4JESh0NZIrvfMbHXy8ZmR77dxBrdJ9WBFk7c6nhMuHyT7WbuWTTiPgX0rn2l8qjm4mRYUDoM4no5rutK03nBX6p1S400V73fS+2onxNjfuHD8TOf5ScX8rzEergK7ti2BKVBD6DHxgJN7Fz9qwDq3RHDJyWeILaYvuA8KcHWqU+js0OS1w9zrW4O8+8wDd38s4k7vfUGKGAAzClH3/r+FgVMaps5QnroUIXBTie6IJO5KyQjaLZNANo9HqP95dZh/CGSoVxfNIVD8d6lLgen6gdMDGXiautLEr7lqAbGbFQCxOlO6v9wkhTE5yvrRmh75Xz7BO4AcGbYPmHFlHGqLRcTgWCISJi3Acvgez2BNQHhBc96A/3aw/FZLnnVcC4Jd6U4nH6Pv9anL0Dsuv+4mhalY2utif6noz93XMpWr6akJg8pYhdpIhrWOTELprYkPQ5NxjV4qbPcnCA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(56012099006)(11063799006)(5023799004)(4143699003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fY/0QXzOHFJfPRrUk7OlR03gG/djGqDpbeITYK7Do94UXT46Oin7nd7fa+VK?=
 =?us-ascii?Q?I0lsYDoNd28ITjxE+8pD9RVBjdMtIe8ispEGdOPxjbzCrsIYqA+FPtr3dBWw?=
 =?us-ascii?Q?npW9wLcW/wwHTqET+mdiarLKx2NMdb7CQ3EwbM5pOlMZsZE9EHdM1d6ZL9Az?=
 =?us-ascii?Q?PctvAxAKQwUZQbpMhUJ5hm1H+CtaD2FhUB0ClMCCVIRk7yJCr7Z4RPyR4Mpx?=
 =?us-ascii?Q?3nX8TrUjWyZ/YT3aEGGK1JVXbvLYWRu/Z/UCjSa2Y8UOFa9jD9VExSVuAdkL?=
 =?us-ascii?Q?jwutlmmBYuj7FqRCR9NA/zhECQuLTTtKMzYBVz1iT0rsxvihvxhvJpNo/Sh2?=
 =?us-ascii?Q?rTRB0egkjv39B3Lef/CjRq47d/LCyo7xKnxhA9HxcUsKrtJHv6cT5EhIoT7J?=
 =?us-ascii?Q?Wfp0xchj8Qu1tuVwrdRYE0cTKzyvxgeqfFwMPCJ9KpyOE42/bCLyMXQd15SS?=
 =?us-ascii?Q?SSdp9fxA8IwDDDndV/mhGMRnDQnrJeuc0eD0Pp9bdCjdsCDPzMFtd2bAx3kX?=
 =?us-ascii?Q?9VXsT0jUBf1ZCAAjt8yiXSjkTURmG/6cneUjW1d0SD6f+rkIuu8pD8eC2BQX?=
 =?us-ascii?Q?/GMIF1xB5f5S4vsaLg06I8AHp7f2Q9Ats3ovAz4/pl3g6s+zMmZn3qSqd8aD?=
 =?us-ascii?Q?uhHoBUo0PKoDKILAMOVwJFGx5cA79yc49no6Ylx9hSF6i9m5jDrQCGghB2Uf?=
 =?us-ascii?Q?ZHVqlFRKzdRMUV0unGXHPqKti+/5ELdUcY9BVltOOsex03DYjKWhABmpUpsJ?=
 =?us-ascii?Q?8u6XIdSMYDZ+W+GF8d5AUb7YocC00AWKvjjzjFm7Hir5/d88Kg3StBIRyPuw?=
 =?us-ascii?Q?M3j51951sTOR0NotvuvjChmz99Tli0NVmhRI46pHMTsAIueF6Ph7yF0OWSpM?=
 =?us-ascii?Q?3yrDyrcQ6htF62iZ8BBwBlrP13IO+LiTkP4Q7MURvCm6YJKo4NC5YP3HKCbE?=
 =?us-ascii?Q?bWXYiJiktirdDi3xb9nB5Sfl3GOB0u6pjDiD/Rbik1aaAWavbO8tCHS/CC6k?=
 =?us-ascii?Q?x+wA0gV/ZP7ZeZe6LXIZs4rPNeeF30U7pLQth8hwbq2iqWChedaYLIvvHyc/?=
 =?us-ascii?Q?qGyg4GOtdUkTazQbTQ/IeHsWNcvG+kvP3Eup+itWbPr/sdmCLzzPI6VGBzSA?=
 =?us-ascii?Q?dRkHR/zTvaLaIlcH7NRegNSHcPzbe3xIS4RfFe12BtlAlJ/F08UJ96uYK91C?=
 =?us-ascii?Q?sNKv73QInCecwv33bPJU46byxNf33x/LRmQ32Mo5cWXm5ZPKbBqpT89QqeFo?=
 =?us-ascii?Q?EdyeV/LICJSSEY5pRr+naEs2MITy+nt8QPKF8L/qa07MWSuXbcVDuLKiQAPJ?=
 =?us-ascii?Q?nd3cnqXCosITvL9wfn5FZaHbcJRRKtzy6n6ap/P9/UtaEwhoWZK31frX3Vc0?=
 =?us-ascii?Q?awg3ndZWNKNCrDro8arO+cb7tAZ8IDDN2b5Fc013cZL9fDjZCc9cZsQiTSAE?=
 =?us-ascii?Q?HIdCF3ao7pydYE+IiMyNXXxOHbzTdW0J6TMY8DCx7PQ/ylRpxY/4+z0Vg32t?=
 =?us-ascii?Q?JLmkxbGd12oL+bDmiJ5nCEnFM3w/fBNjKmptSiA4nZEEqNSVka7PymWR66k3?=
 =?us-ascii?Q?2xhhUSMQyYC7Xon/12OYPtmPUAjcl1z00SnFQXLMcJTCejlLbBXn7v6L+ty6?=
 =?us-ascii?Q?1Z88i4LIPpowCkQ3KtxDPpLzJ3jLsZPtXYT9ZYOWLGakjswpiRAr9UniFSuV?=
 =?us-ascii?Q?57ubnmONcxMEqsFx/TbkrGHpW9B9J4IVJbRFm1IJbWXrypq5m5J+exUq77e2?=
 =?us-ascii?Q?SmpGQlkuiQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15d97664-6ab6-4e21-5e0d-08df5b0059b0
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:08:37.5428
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gVQnb9pXJMsGR56sbGHna2W35geFOpfQju/egRl1EGX9qbLGxljlTvIqyJZyfBJoigmlCxkzjtfZ6PUX48qoYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9160
X-Stat-Signature: ws71f7uoxww33sjap41heixyeqbsafe7
X-Rspam-User:
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B9D7AC0008
X-Rspamd-Server: rspam01
X-HE-Tag: 1797376125-629748
X-HE-Meta: U2FsdGVkX1+VK6+klNMGynywCrG4+w09dRwPBonZidhfKTUuk4cK/bagNU4jlS32P7AKMcuav6vCnCyAuJuYarfxZLs2xi9RGFiOY4jRgphkeew1dPdalDNeBGEcIyZYOQdx0Fjzq7JuMhn2pJwF1+Tjevj7e3Qd5YkN4dlhsv8dgPbPEU2qR4tZclhDlbLlgNZ1j5XuOnb6iIlNpNwHbC/wWWs0vB+N73JuT4u3ydgdU2TbDww7bDkfNxZ12L108l7tXkWvOzj97RhaoboITs/fhzYMfA0O4dpaTym5RbS4R3+nSQGXD3J+8qbxGMWs60oabJdzlFnunjqpTXroOgtDALabaZs1eudHuom0J2wLvYbD/NixpPd3rOfusmFANiyaByNGnkemU7hn47O1v+S2mIgtxrU+M7d+ZMHJu9h3JouTQ70w+2i5Rw2yxCMNTdT7iY5qZUT7QoP6tOxU5ZHUwAUZ8BtfD5H6mL+1H6rcE0/BszQoZaJltSZhe7/LZb/KbfelQhj4LO8SHvvxSvekAZJciMsPXfgBuErCj89Gy+9L5CIVrHr1LJgtVKyjGzFcmv9mwHdM0zut9EdmR2I6CyGRP57xACbPi2ubbyJN/4xbRTk9+m2lR3+6chreNZNAi6g548rc/nCHIzw9bjsfak4eEBbAVAD6LTuPOYbzfEk6uD6QQHUWRKwjxKEeNchBvm1OOplAq0m1WZh3yibamRuQHjq4klmAEzhZZTc+UBOnFQGuMXklticBdyE6z7iJhsd8L197MEW8sOjma/I8MqfhsAQItWzqwQFfaC/zrvU8KsL3YkO6nLQUIBJ7oDcxI5W5WAoTE6eFFz+7Y6FXHPwupZH/KH1ltd1zol4aIDaNB4IqNraozxYp1YKmSQ8p2KyNlkZZst3EN6Du65d0v6IR9N/zSaa9DigXzd0mIGSjUfo1mhWQP5JfQR0tw7ex87Me7BB6beKBeB2
 MjH4po8x
 yY0dnN87Yjpl8L1K10w8d6SXNM0vWJfhC6ITw+zzeLpiWYDszjixh4vzL8nVf1C7atfQl+M/0doeia0KjmHya0U2KUYaPvIpxwRGIv+MnGz9O1yaaEDZzCh38WTOCOlgTNPh+TJY5O2NZI3zm/7Zo7AFkxrSxTnvUoNc3XnmITJhwXwUANbGNLi64QQMNBVwgHha7xzS2TFeA2QSFhabngQroZM/2inx57V4I38qIBBnSmXgE4flgNJxlKtNq49D5iv8TC+MDMZB/e4HEsuA7KGQQQ8dpOCf1+MBw3EeqnJmR9NIZSgzFiUd8qmS9YCtz0IKQO3IrihNUtddXPnZziF6j+lmwqV8IAA06/CA++C0bEiXIvUupJg1zWzOHmA2hLzk8G3dDVSJ6LHQFVcfxH4r3tRi7uGQ82DQmpfDnNPTZ/EL9PaUkQdLSRLRFIb6YwUyi9hS2hgnZvzNZyAxlPyizfIpVUpt3la/v0R+8jBVfaz6tZL9TABvu1ep+thNIAPGDBpPnHep4W4jrjctEpaA7jhf3Y1A7Ch82yezkh45WubFMq09X2pgGKfd60wV29OOQMmZeB1y1zyiGjkwZtYpqi7WwUkEdZRWKfgKkoNSjZS95Qkq7P/WbW2V5EYO7BcFWqrLZavSdGSED7tx2qcVws73KIBn4i/PzNC4HtqLFq7s7Nu6yiVjxwCt4+W2kNCTm6NBvfy10OvFGXB6eeYfEDi2MJLE+F3uhza+D7MjJyZ46be4kIFkAjy0/Glp6keRnanrNUyDZDC0w0/KGlZZmLHPPlBL1V08IU0ymrrLN5DwuQ9usQVNpm0ItDsqjalhFHET9r+4A7fQKwSqfT1Zvhg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 at 08:34 +1100, "Gregory Price (Meta)" <gourry@gourry.net> wrote...
> On 2026-12-15 15:47 +0000, Lorenzo Stoakes (ARM) wrote:
> > From: Chris Mason <mason@kernel.org>
> > 
> > mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
> > for both mlock() and munlock(), but mlock_vma_folio() only checks
> > VMA_LOCKED_BIT.
> > 
> > So when a folio in an mlocked VMA is migrated to device memory,
> > remove_migration_pte() mlocks the device folio via rmap and nothing ever
> > munlocks it, leaving NR_MLOCK too high.
> > 
> > Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.
> > 
> > Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> > Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
> > Signed-off-by: Chris Mason <mason@kernel.org>
> > [ ljs: drop documentation change, trim commit message ]
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  mm/internal.h | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> > 
> > diff --git a/mm/internal.h b/mm/internal.h
> > index 7f360bb2b6ab..823b35ab638c 100644
> > --- a/mm/internal.h
> > +++ b/mm/internal.h
> > @@ -1008,7 +1008,8 @@ void mlock_folio(struct folio *folio);
> >  static inline void mlock_vma_folio(struct folio *folio,
> >  				struct vm_area_struct *vma)
> >  {
> > -	if (vma_test(vma, VMA_LOCKED_BIT))
> > +	/* As with mlock_pte_range(), ZONE_DEVICE folios are never mlocked. */
> > +	if (vma_test(vma, VMA_LOCKED_BIT) && !folio_is_zone_device(folio))
> >  		mlock_folio(folio);

Makes sense to me:

Reviewed-by: Alistair Popple <apopple@nvidia.com>

> >  }
> >  
> 
> clanker test said we need a matching check in munlock_vma_folio because
> of this nonsnese:
> 
> When an order-0 MEMORY_DEVICE_PRIVATE or COHERENT folio is unmapped from
> a VLOCKED VMA:
>   zap_nonpresent_ptes()
>     folio_remove_rmap_pte()
>       munlock_vma_folio()
>         munlock_folio()
>           folio_get() -- +1
>           queues it into current CPUs per-CPU mlock_fbatch
> 
> Subsequent folio_put() in zap_nonpresent_ptes drops refcount to 1 rather
> than 0, and free_zone_device_folio() never runs. pgmap stays pinned.
> 
> seems like we just need matching check in munlock_vma_folio?

Agreed.

> it generate a reproducer for this so it's legit.

I read through this code and it looks legit to me although the impact is worse
than merely pinning the pgmap. It's a memory leak that means eventually all the
device memory could end up allocated and unfreeable.

 - Alistair

> -- 
> Gregory Price (Meta) <gourry@gourry.net>

