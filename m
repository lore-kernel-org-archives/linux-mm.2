Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60F95606A69F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 20:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A7NbTfI4
Received: by kanga.kvack.org (Postfix)
	id F02196B05B1; Tue, 29 Dec 2026 15:19:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB2716B05B2; Tue, 29 Dec 2026 15:19:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D533B6B05B3; Tue, 29 Dec 2026 15:19:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 706DC6B05B1
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:19:52 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 20AD5140A2E
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:19:50 +0000 (UTC)
X-FDA: 85598136540.19.20BE02A
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012047.outbound.protection.outlook.com [52.101.53.47])
	by imf20.hostedemail.com (Postfix) with ESMTP id 1B8931C000C
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:19:46 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=A7NbTfI4;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.47 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798575587;
	b=KsRobsD++1t2CfWe7Mtrlq1XzPfy/YmcylaOMp8GSdmWI0ClhZ1G9QUS/SIagyKdS0HyRM
	btwAyLpn8rSP8hMeQWOwBpDEGwAuSFWl93GUGIH731zEsAz4gVujZGCY5hSnnX4dX/IGAp
	gOenfLjdoccII1p+1mm3oRj8u64jcXQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798575587;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4MIuTd80/jTvta0Xuk8C1R1QTVbExweooTM881o+ktM=;
	b=cM17VFcyb9pL5Q6/Ld6kdAWaqJ6W5YB4wi74vBKEM3TnNxN9QnUlkCB+TXsBxMAOwHmfvI
	jLh5S2iydypGU285o1of+wdur3WU/5lTAAI44hcBhXIN8vCYEc1avy+BV2xcJlsJ+88iD9
	aXbh9DQLN5P1s0D2U3h63MPFDUN2wUI=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=A7NbTfI4;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.47 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=miR7gQqMiB8AtM4aXP8NWycxUwIiFPPuIpDtbcWtNKH2P9npzS5njb0r8j8BLwdAORRm3BAqqS2gByrOdeRt82sg8Q0Whj6QHKHcqAJgtOE11KG3QbfoG174wbMCb6eGQtXB1fWCqZZ/c3ifxOzedUsoceKBprChEM73aUAG71BgbLLT/F9b/LuP3GP1cbx94VzsVbnp3EeAVpq+0KSgoW6mR/trUotwFgYqaryp8ARhsY7OiqUDv/tlwkrbJba/wCBD1bjI/pGlzin7ggE/QcACVfU+zUn2O4AY4ONfcfPBx74Bs5+nL/x8h8GpP8sAHQlov2rIBmbrUWR8iwW3pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4MIuTd80/jTvta0Xuk8C1R1QTVbExweooTM881o+ktM=;
 b=VhZioXKCYcMI+1cd4dcbNeHMxjYCNUJU4Nu+THesypo7/WLQ5O/6WfKJuS6I/VxyriVMNwng1ZWAQcyy/GDDaa5OkWIIysISGWUqbOLmjV3IbyF1Dm0ZQpkBrH1UdHxY1r+bkQIat/iy6Q8wMSaMfzV6WWJRfzTkJ+qvvTXxWPAqIUL5ylf9QCveI/xw4tfl86tafBavBWaiYOOgDWEcTZ7kompUzdCI6ICp9XpHc021sjuK1yqxE5UGbUqy5tpbw/0WUiMERx/2hNu5Ym6xNuDhG1V+p9SZ10wvLLrdsWUNlH+XF+ehsg9WhFLxLm+g8AQAp4I0xvfVa11wCznPSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4MIuTd80/jTvta0Xuk8C1R1QTVbExweooTM881o+ktM=;
 b=A7NbTfI4HKA5SY7fe2448JGXHOqzSXu5YjFn7QLM/M7ThlTsoOMoql6sXXvb0Fj5JwmjmaxAi6zdUCP1BmTnA/Zwp/CeT/sJFQzJL+kweosbi7AkT58A1njb+MPse7SjwZZZ89Jfj2KJX8w+39pWEH7ELW34bJmdraKVRcX0f7yH3QNgd6OqXP4lMjhrOLvHTt2LDC7qkneZ/5I7VWazoSclAs1ObwXknkpubdL7TK36yW0h512oz67c6fOc3rIzIhwmV4bbWXOLrRwNz3dJMqvy97wmxW0L84ZPVS5L8JFNB8q3f2uc3Sqqh1XrHnYDEufqx0I24E3lIgezQu/y7Q==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 SN7PR12MB8060.namprd12.prod.outlook.com (2603:10b6:806:343::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 29 Dec
 2026 20:19:40 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 20:19:39 +0000
From: Zi Yan <ziy@nvidia.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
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
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH for 7.6 23/26] docs/mm: document procfs and pagemap
 behavior for non-rmappable pages
Date: Tue, 29 Dec 2026 15:19:35 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <ABA1C00D-405B-4225-BC12-8470001A219A@nvidia.com>
In-Reply-To: <20261229183546.2500940-1-usama.arif@linux.dev>
References: <20261229183546.2500940-1-usama.arif@linux.dev>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BL8PEPF00000085.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::6cb) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|SN7PR12MB8060:EE_
X-MS-Office365-Filtering-Correlation-Id: 06934a70-37ca-452d-2d65-08df65e910cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|1800799024|7416014|376014|366016|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261102123227099003|11063799006|56012099006|10067099003|22082099003|6133799003|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	1kb/sVr9fIAIx3PzZJHoexxz+Ed/jVfxZffRSawFc5IKAPEx5XDCG4yglm1CQ9J4xQJz69e6ewZsn703+N5FCPYLqSvbPx0hIg37QpgAnmWG2sLsbF2wuDmgppjXGu7tHxhzPIWXbMhiWLIqXjzViithjmykWM19/dO5GWMSpQrYR1GT4l05L+3HJCxwvQfhfbExAmZYfyIbIPRppTVQyFiJ5JiT/SFY2ghT0AH8c0ifaGZuaLU2ERi5cFJbCi9+TB9ZnNuslhg3nIKGHzsCAjUcaM+ZGz4503NPfYbdXfe2zyHDOkhhzoEpbva0iocAQyRDiYeWveFIomHa4EJ0qVQWDMeDWOIW8U7Cl8fpJXlK7D9HTtK3t0H/9HjKmDXqZPVC4hvx95xhA2DCORzbtf3A1MEZok9Mpz+u5IGP64mPlFEdmSDeNkZyVXIfuaqjO5//YyCSwjGTIVed8COU40TOBwSoMBp2L8uz9CGxn26E2VX1A5Ebx3sf+4+mBHW3x4YKi/4IquRoA3p2nd5r8MGA4TocOLmGosHoX25MXiYD3+no1la4tkd4JqFNP9KsZK/dGYXd/ArcRDdVgTx9ebzfojPBJjTOl5XlfhzGad1/Mu6vNBtvFXUebrG8v3d5ATdqpnrFWfRxU2B/OzRpbmWCFGFvt0gePiHRjZJvVoY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(7416014)(376014)(366016)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006)(10067099003)(22082099003)(6133799003)(18002099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?537dG9elOjjRRoD4AWjF/U+AZrn9km7VSuOzfQZUNTlqEeOaeDU8bzXabbJ7?=
 =?us-ascii?Q?tfseyatEKKOw0Mq3FBNMWfd5wfWpMgW9CMvJ6pssJzp7K6TPCvPVwz7aYC0W?=
 =?us-ascii?Q?xRl+OMU3+yPu24W0J446XzVkq0Rhxp8bJS0HTHEV7VJiZI8ttCOBhL6U8vO1?=
 =?us-ascii?Q?DDB3TiPEgIv20GSDQ+9sR3kL7Kl6mcTE7qiZIghvYwPFYZ+lMxJu3QVC1HaQ?=
 =?us-ascii?Q?1IsbO67qW8H/2MhF4Qx+Tj3IJxriMK4GrXWSLDAcUcXgjBjsPWsB0QbOHrot?=
 =?us-ascii?Q?cYE3xTf88RB/f553fOlORYfX4FjwJfXRDsB6m1qHakHJ/LnPKtFGJSmnQaQW?=
 =?us-ascii?Q?MGXaKU31hH3jS+Q2VIo+jt3gPlcIUEhU6QVQEqnIbEkOeWlX3n7iF8CKiieO?=
 =?us-ascii?Q?f8pG30Cciux9FdOps+NxYf4I+zRcQuukaU8Knty+t6Gisn1FAEUeyZ+aG8xn?=
 =?us-ascii?Q?Zy7qCsmq8G/O5VN5pRfRAgiKs/9k26x6/Oud1/TjjYPuKI3Vkbyyd6yYl7j1?=
 =?us-ascii?Q?sg1MXZxlZtFV1eOJhl6oPo8dsSJhI0c/tE6g79pN3/j5KbDpBKsAe3Nhm5cP?=
 =?us-ascii?Q?kbHeHiQNnG0CohTVBFgcY0wDepHn/Pq/Xco1tat/v//5oM7i1N85EUp9zx4w?=
 =?us-ascii?Q?+qez5iEKpwgxu/x6W9kLy1khbXIHLkX97jmvndciR2lUJRKG0osisYHT26j+?=
 =?us-ascii?Q?gfTmmF+H1BgQ/hOSzCOH/qkOlyqTYbeoSLUc/KNAakqi9VehSdgVCceEpD0T?=
 =?us-ascii?Q?QP21HCuTbY+AJB363h6d720hN6qzl3I7oQ6s37z+pYuZkK9n1G/v1vKdajbK?=
 =?us-ascii?Q?sC8d/mJHxs+i58ZsXhhciabUtJeHFTZsYFTvGvQIE88XOuCHiJvW7FTVDlFa?=
 =?us-ascii?Q?ubok3fbhYU8PAP/3UcLaqjBkUpz8IvWlyrlbvqhB/eRMk9eChcetIfJLgNMJ?=
 =?us-ascii?Q?gvXOb0IjbliPYL20730Mg8nzJx7+Msp0keVE0r21Xst2ymyehFyYba1O20kF?=
 =?us-ascii?Q?yqscwrcVyqRgDF5xj1QqfadGec0jG8AUQ+H/vE+VL6aoZw6S9/aFoypLuz1K?=
 =?us-ascii?Q?InP8u/7KTb8Jllbi2ngzCmMdTUMod0NQqTVDP0X4ZntmNqZ1DQF/37cyubkb?=
 =?us-ascii?Q?oiR1d/nqaV52kigGtPmo6xts/mz4itH8S1ZIgHqs57u2HK8AXXuJHVTZk9MO?=
 =?us-ascii?Q?AccQNcUPzfQNqIQQCMeIAQ0JomdwP7dgGnOX96qfGgsPMSLv2CKkYS85oyff?=
 =?us-ascii?Q?8Jf/DAenVtN1t+45EPj8fkSPAlv9hkIi7PPyCon2/kzru4RTVkvTZh+vafH3?=
 =?us-ascii?Q?X9tnMr8PCGTzO7MapmDGPNECuJ/bc1Qn++5Szq54SWW2rBINeBgi0+4N9U7Z?=
 =?us-ascii?Q?BD9wxYoa3/GGF/42YCNErZabJimk5OVulg5WUyqvusSnJuQzmJdNZOYbRZZT?=
 =?us-ascii?Q?0jsJiwCYUhZrqoGDHwm8V1K+XaSxTWSYLdMFe8PuhmJXKhmn8KLzLyIHO6Yk?=
 =?us-ascii?Q?v4o8/VNr4TXlqPZP5gfkLJ2icXdx9G+N35XIJ8+c02nJDOIbTgb8hknNQ2/1?=
 =?us-ascii?Q?bH+f/1FWVP+AvPL3+5ZA3THbkaIGCOYwPzC+GEG0+O3WKq6BVINM0XcyV269?=
 =?us-ascii?Q?qYhd0nHiFGU2pXCTRoSkrNr3kXcJUCGLJfLqLkk3KN1zwJJWsQngJ3yGTNd2?=
 =?us-ascii?Q?m1snxWdL8dEp/mXfaGo7lgdBpgO1a6wFgJycm5faB2BSQu1J?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06934a70-37ca-452d-2d65-08df65e910cd
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 20:19:39.8902
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6liHLxjx78DlzMpzG4c5YrBmKL1WtoptYR2V4X3Ky4VJLSuW62khGL/K5VBWUNSA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8060
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1B8931C000C
X-Rspam-User:
X-Stat-Signature: 33g1jx5mbpakackpbqoxisd1ngmmr4s6
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1798575586-535907
X-HE-Meta: U2FsdGVkX18lmwpikgPnngIL9aqjuW3ijXOxUYjPs1E14PB9wqmZRRM2frqlEGiUoXT6rehkMS1iF46c3cY5+hu3t5wcefHrmCFsPbct/JKaHOXDF9HhyWgUZRDuaI5GfNaMjUTPwlltR2LbKELn6fIxnU7abUR1K+cOApp60B3Mkgni6dnCehHinltBhuv0k0NNUkdfA4ycG7q6j+qXN0UULMpSYNGN5FCITHS0oeErd6rdAjMIvQcehcpvMuNp4ZSTGMnld5S1yJtsscS9YAOUKiaKa1BUuPXrgRPK7n7x/L3H2sSxwt0hFAzb+g3LIKOTNzRGdyTg9Ny67xuxRzzxuzU1iNmj4c/l7S9XMsIKPxWuvkVEe3PUKWxTN2onbNKkQE9kxUa8Ue1ozfL5OSLdUv+oMWDZ2uUwK3FPAsmGtAVlyVU8VMw+ugnyO9f/Wbw0E45IPY4Iv9NvN+avKOFUvjqsSScpNsgsUms/2S6kb7ZOjhhDw43FtH+wnGULl1FYr5aa9VhA+yjGbOz8TObo8davDnBSOa22xq7NAAqnFJq6MxHIlfHjuw6dO6RWQQkry/k6JSXDD7M/KInnRn3jkOM5xpQ11RZs1wQAXP57BeVOdur0Xu9Z7oaX4iNZtOYNx1gnmau22mL6f9D/j61GeftKQ5m1NVFKY98Y6RUYip4ZNO/qMu9JBySZkDe1e6u6CHpC2/SGUa0fTbexe+kC3nR9NV0qsUezbrD5XRYwYdMA0zqOzUb+p4D9bLj8Sf7v3oI7UYzNv0SH/PvVB+tCha4VOJNOsXg+6ecsk4INEzPw4WHQQ0YvcrRdpqDpH0IUeagpqLgQ5flN88t8E0m5cJ9EahYzBFZHK52nP5j7aTioD/58HS4ykz4yTVD60TcgU4W5+/rxlz7I+KeIghxuaCR5u8osEPeE/0pxM57EzdG80wFNgwQZEYqGJT/kM3iViBqrhzO0D1IWzko
 KGkdvQP9
 fPPtIpm82JJpMJ+sJTBwo31efeNblDoxVQg3lBGidsqrEChzIR89qHUc/uoZiBAasbzIDyXeRSgOydo1x92tT6OZI6gMU2FYLaA+az3lvwVz1ks0FWT0sebenBKsPVWqaPLMGp6Q6UviaspEKVWC4vNfvYSn7vOkltYQo85/xv+C/BbPJHN8xIGkFk0RPA/8itt/c5zSIYdQvu1Xwkk01ZfaznaWfcIM8nVpkaNWTs4ijsaw8gjTfn2Gre66T25CJKPhyHQX0g77ZVylka8bAfT/X5OWnEsPH/VJBNxi2ibU30fr3QQORMK4whuQTtFBm05a+aV5zwbvgR4EUQluSXeKlsgA/0mI0pVeTdw+g6AZkyWkiFCsohUsiCGehjNSirqeMnTQi2kjwCAd7ECrI85nSXTR8/QbK03CNbz2K4znqH5WzWaLh4zxrz1Ux/iMinmcy96w1Oo1gTX9r8to2njkZ4pckUKRJl6907TECxmYFQ43fPLlyXdrgjD5OyfYbWkR/TAUFnMQ5VK/yvNcvdMjNo5LyuuKXRB9MrdgTq5F79XIEG5Ct7W1/UOsfVDni+k44EiODQKAS6+7hmHzWsAmXr55gSFwRrCAcRFuXeV+mOArYTcVeYAiTWj8FGpK2Uv0CnGrDss3jakXcSHvmz753sWI7Ch/fRJd0hiYBDn54iM5su1HQfpd0U1FzOs3kjVBfQZ59zohW98zY6QYvkIcHnLuTY9+lcgFbIj4POZJf2TqdydhctIx/L/6Mvh4XfwOiLuMo8WFzyuWBukmvn0LrpgTmqSRr7vlx/8zI0+cSwzFBTEFs5yOlcjR/D3l4cXuLK1h3waO53XvNx3r1ViuXxyEXDVvkLY4JjAU6YDypfMAUuKwPkBMSnT7fSeucj3kIGj60ddwBZ5vZTQN7wU7jyJYX7tYCQpga2Tg48YIV7wlZ4i6BKDDEJiCybE3MORsS7RJHzaWyNGU58sqkhJRKsPST
 gNfI0Xi7
 PzUtbEJt104XWvDZ5kYwHrGgOs3ovtiqGECvzcKSa2bOc2/cU9MVN8rpnDAa8QbrxC36t4SoROA4WnTRUs1fcvGu+EsWRYtj1zE8jD91iuJykE4fAbmzgbEYSj3t9tTGRw2sp6KIvTw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29 Dec 2026, at 13:35, Usama Arif wrote:

> On Wed, 16 Dec 2026 15:03:14 -0500 Zi Yan <ziy@nvidia.com> wrote:
>
>> Pages that are not tracked by reverse mapping (PG_folio clear, e.g., v=
DSO
>> or driver-allocated pages mapped into userspace) no longer maintain a
>> mapcount or contribute to NR_FILE_MAPPED.
>>
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>> To: Andrew Morton <akpm@linux-foundation.org>
>> To: David Hildenbrand <david@kernel.org>
>> To: Jonathan Corbet <corbet@lwn.net>
>> Cc: "Liam R. Howlett" <liam@infradead.org>
>> Cc: Vlastimil Babka <vbabka@kernel.org>
>> Cc: Mike Rapoport <rppt@kernel.org>
>> Cc: Suren Baghdasaryan <surenb@google.com>
>> Cc: Michal Hocko <mhocko@suse.com>
>> Cc: Shuah Khan <skhan@linuxfoundation.org>
>> Cc: Randy Dunlap <rdunlap@infradead.org>
>> Cc: linux-mm@kvack.org
>> Cc: linux-doc@vger.kernel.org
>> Cc: linux-kernel@vger.kernel.org
>> Cc: linux-fsdevel@vger.kernel.org
>> ---
>>  Documentation/admin-guide/mm/pagemap.rst | 12 +++++++++---
>>  Documentation/filesystems/proc.rst       | 13 +++++++++++--
>>  2 files changed, 20 insertions(+), 5 deletions(-)
>>
>> diff --git a/Documentation/admin-guide/mm/pagemap.rst b/Documentation/=
admin-guide/mm/pagemap.rst
>> index f000296e5ab37..b48960de5d272 100644
>> --- a/Documentation/admin-guide/mm/pagemap.rst
>> +++ b/Documentation/admin-guide/mm/pagemap.rst
>> @@ -50,7 +50,9 @@ There are four components to pagemap:
>>     process. Bit 56 is clear when any page page of the larger allocati=
on
>>     is *maybe* mapped in a different process. In some cases, a large a=
llocation
>>     might be treated as "maybe mapped by multiple processes" even thou=
gh this
>> -   is no longer the case.
>> +   is no longer the case. For pages that are not tracked by reverse m=
apping
>> +   (e.g., vDSO or certain driver-allocated pages mapped into userspac=
e), bit 56
>> +   is always clear.
>>
>>     Efficient users of this interface will use ``/proc/pid/maps`` to
>>     determine which areas of memory are actually mapped and llseek to
>> @@ -62,7 +64,9 @@ There are four components to pagemap:
>>     (e.g., THP) is mapped. In these configurations, the average number=
 of
>>     mappings per page in this larger allocation is returned instead. H=
owever,
>>     if any page of the large allocation is mapped, the returned value =
will
>> -   be at least 1.
>> +   be at least 1. Pages that are not tracked by reverse mapping (e.g.=
, vDSO or
>> +   certain driver-allocated pages mapped into userspace) report 0 eve=
n when
>> +   mapped.
>>
>>  The page-types tool in the tools/mm directory can be used to query th=
e
>>  number of times a page is mapped.
>> @@ -183,7 +187,9 @@ LRU related page flags
>>  9 - RECLAIM
>>     The page will be reclaimed soon after its pageout IO completed.
>>  11 - MMAP
>> -   A memory mapped page.
>> +   A memory mapped page. Not set for pages that are not tracked by re=
verse
>> +   mapping (e.g., vDSO or certain driver-allocated pages mapped into
>> +   userspace).
>>  12 - ANON
>>     A memory mapped page that is not part of a file.
>>  13 - SWAPCACHE
>> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesy=
stems/proc.rst
>> index 8696359b06498..5c7c4c3337fd0 100644
>> --- a/Documentation/filesystems/proc.rst
>> +++ b/Documentation/filesystems/proc.rst
>> @@ -525,6 +525,11 @@ average number of mappings per page in this large=
r allocation might be used
>>  as an approximation for the number of mappings of a page. The PSS cal=
culation
>>  will be imprecise in this case.
>>
>> +Pages that are not tracked by reverse mapping (e.g., vDSO or certain
>> +driver-allocated pages mapped into userspace) do not maintain a mapco=
unt.
>> +Such pages are accounted as "private" and contribute their full size =
to PSS
>> +even when mapped multiple times.
>> +
>
> This makes the vDSO show up as Private_Clean in every process, so it lo=
oks
> like memory that only that process uses. Could we account these pages a=
s
> shared instead, like smaps_account() already does for non-present entri=
es
> ("maybe shared, but not sure how often")? That would also match pagemap=
,
> which never reports them as exclusively mapped.

OK.

The code after the change is:

        if (!present || !folio_test_rmappable(folio)) {
                smaps_page_accumulate(mss, folio, size, size << PSS_SHIFT=
,
                                      dirty, locked, /*private=3D*/ false=
);
                return;
        }
        if (folio_ref_count(folio) =3D=3D 1) {
                smaps_page_accumulate(mss, folio, size, size << PSS_SHIFT=
,
                                      dirty, locked, /*private=3D*/ true)=
;
                return;
        }

It should match pagemap.

>
>>  "Referenced" indicates the amount of memory currently marked as refer=
enced or
>>  accessed.
>>
>> @@ -722,7 +727,9 @@ size, in KB, that is backing the mapping up.
>>  Note that some kernel configurations do not track the precise number =
of times
>>  a page part of a larger allocation (e.g., THP) is mapped. In these
>>  configurations, "mapmax" might correspond to the average number of ma=
ppings
>> -per page in such a larger allocation instead.
>> +per page in such a larger allocation instead. Pages that are not trac=
ked by
>> +reverse mapping (e.g., vDSO or certain driver-allocated pages mapped =
into
>> +userspace) do not maintain a mapcount and are not reflected in "mapma=
x".
>>
>>  1.2 Kernel data
>>  ---------------
>> @@ -1191,7 +1198,9 @@ Mapped
>>                files which have been mmapped, such as libraries. Note =
that some
>>                kernel configurations might consider all pages part of =
a larger
>>                allocation (e.g., THP) as "mapped", as soon as a single=
 page is
>> -              mapped.
>> +              mapped. Pages that are not tracked by reverse mapping (=
e.g.,
>> +              vDSO or certain driver-allocated pages mapped into user=
space)
>> +              are not included.
>
> Does Mlocked need the same note? mlock_pte_range() now skips these page=
s,
> so an mlocked KVM vCPU mapping, for example, still counts in VmLck but =
no
> longer in Mlocked.
>

Yes. Will add the text below:

    Mlocked
                  Memory locked with mlock(). Pages that are not tracked =
by
                  reverse mapping (e.g., certain driver-allocated pages m=
apped
                  into userspace) are not included.

Thank you for the review.

Best Regards,
Yan, Zi

