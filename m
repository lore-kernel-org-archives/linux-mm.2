Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2329606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kbTyrmqq
Received: by kanga.kvack.org (Postfix)
	id F39D06B05C3; Mon,  7 Dec 2026 16:49:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EEA9D6B05C6; Mon,  7 Dec 2026 16:49:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E00B46B05CA; Mon,  7 Dec 2026 16:49:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BAADB6B05C3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:49:51 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 542F2140A15
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:49:51 +0000 (UTC)
X-FDA: 85518529782.28.07DA739
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012068.outbound.protection.outlook.com [52.101.53.68])
	by imf28.hostedemail.com (Postfix) with ESMTP id 4F3F7C000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:49:48 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=kbTyrmqq;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf28.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.68 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796680188;
	b=4yLkOx5r/Gvp83Cm7L8cUGf52rmj6h0CiCUfs8DC8QecKjHUryzwr2LudEf7XSbqzZKuME
	dnUwvzy0zonjn7HDHbBhjj0aOhx+homrJSEGfVJD5ul2G2DOmSi3buDlk1YfRkbA10Lqa/
	3IDGvZaZnMZ7kt4d6Ptb2CZB3EXRb2E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796680188;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HlMFFT2Ak9I/TWcGVS1V//9OlnyBZn6eRf9eUSoeTR0=;
	b=xEHDyHukeY/ChMxBI8vy4d/yrh74LPUXieFbIhVo00Uf9L2EbGrIcTrgzEZuzZ7kAez6Ei
	q3uk+ZX9ltQoRTNnl0KJ5iPL/LiKeFk7y+fHJ2GhlBBanl6OZbULk0GqasIiJw6WOKGI3U
	PXn/OvRFRFchtLUJwyoxjNscuWmk18g=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=kbTyrmqq;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf28.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.68 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ln5c//h+1cM8KBz5ua00r2oFZFpMOZL2uYr1Zk9oicaPYRgBB0M/Iejcw91LGA/3ZhhXVyFP6BzCf90eFSkIitQUHlEcd0k/zNpYb/lDVmT8/MrUNucTi1IbLskz3IXIBR9nfUK33VPjNyhe1Hfp/gI1To8b7BSJk3EakWfzDMuZP6awstZMWGZ8JIaYA95/6I30zGiLMVHL9He5OR3y19i74Aaw3WqXyzNJ/qsgf32xZx8+xD9y5jmyYLhfMWNuiWG0MLcbFP16hwm60gZ8Ap7Ot2m6RvdeCLvIoqcQJBfurTtiuHEZAe5BtuMKEsj+Xn1hZYayWwXh6KmctY064A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HlMFFT2Ak9I/TWcGVS1V//9OlnyBZn6eRf9eUSoeTR0=;
 b=jwBlZ9pqKd344FabmDgVRLQaRjZpe8r57pH4C7cyx+vxAjXQxkIMiqVlYoltWIC8jl0i9v5Agrhdj1GdLACdYE+puGdE+06ee7R9rJo1Sbm1C930YwWhbzLV5cJ/xGM1EuG49/gK5GfMSRDAb0pEuA/9HkRoN0RnNW6an4cCWTuG1Sr6DRA9JCCM/6eNno8GT5Z4ZMp6MpJqjhp7tRCBuRYZKiR28VXwfaQgzonAiovHg4fNp3cU9Qtu53risaTSnDwo8jsOsrk/6NCdAIeqvc+6iNqrnFHBio1GpTI0og95ZD3MmMC7tb8y/dNHYV5ji0N832LtyLzkYIhLFfzUDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HlMFFT2Ak9I/TWcGVS1V//9OlnyBZn6eRf9eUSoeTR0=;
 b=kbTyrmqqFkmjS/jEjCV0v5DonFnXhwXs/0m/UJ1K0MhJGiwK8DbLaiCT1CRNYtLR/lkFufAISaJByVMFxe41fZin018c3dE5tAH4qInTV5PJEfLWQZ6dRSAmcxSr+ZV/anVXIep0vDtDseeuKXcfVRSewWAPEBynEzS00wWis4wpSdPJnW0FOIP6F+zMYtwjjC28mJ2ZozyJk6U3bEInCIq+Dbf3dowYNzxkOZtXloQHuYLYPf0qEd0GTxC2nTu3GqHW/ijM0DQbSuR7saPkwPInTBki+3q6k77elvD4pm5SpxOBRmenfCjTGIDO7WKtj/+I4l9to7eJ9AJplK1d5g==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA1PR12MB5657.namprd12.prod.outlook.com (2603:10b6:806:234::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:49:42 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:49:42 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Dev Jain <dev.jain@arm.com>, Rik van Riel <riel@surriel.com>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/4] mm: page_alloc: make compaction_capture() honour
 ALLOC_NOFRAGMENT
Date: Mon, 07 Dec 2026 16:49:41 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <561A9649-888E-4DF9-956D-817010DD0FC8@nvidia.com>
In-Reply-To: <20261207182441.2810512-3-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-3-kas@kernel.org>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN0PR05CA0012.namprd05.prod.outlook.com
 (2603:10b6:208:52c::35) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA1PR12MB5657:EE_
X-MS-Office365-Filtering-Correlation-Id: 9addd81c-63b8-43da-a82a-08df54ac0037
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|10067099003|56012099006|261022105027099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	vtTwwDC65zA4I5Occ4DH+Sh5zV+fyEMIZY5FtRZcqMby54yACH2yeA9FdVpIJBbNZ4nxHnJPrJX3MlnlB8sIKgYfzsX1JGRKnfDHczOPGyPU+5AZox4N77Lo6fqB5Mh2QSr1pmXi1Fb8p9MnAVPTTEx3iFnHAN+JFjOYeMVav5ZdJukmerZOZjXSMYXzU8BhOPaq6Pxe76Ccn+r1qvpDWkGrldzDVBQNSu/ZwIPb1Cnf8Q9gu9TvIsXvMAlarWwBRWHcrmZ9gUrJey6bTlCqXy7QxCUU8FtJYhypwm6zHYoRSsagg8tv/iM7myLuLiH7ysVay1H5n5dcj55CAu54CqIymAB5RSot9oJALDeNWME7RhPltJjdK4LloHVrJ78FJhnVKWYks0Rqi5Qfb0XAzlRF/YlCGPsyesKTa3HCc0L18Twf1ZnCEuvMFkfJWt1ffeWrF9fu9UGkt0fhEUBGeAs8zetcCObzErnw5iiG2aDwcfAeoeSRImlTYsDNNXXWESPB1J7FXbkTZY29hCCNxPl4HJl9tbINh+iMILZirHJy8dTGNo2AG49gqvYt/geDNj0JPqflURqL/moNq4+NxA08g9W/jM+CNdWAWIULEVwk+0BJrhk88MAgsTN/BEE743JXVNQhzN7bCMoInvg/KMGnpnVNR5NkaiLcQ21OLx8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OVjMh7jAWrLaeII7ijfEh829QhfCcQ2+0F9asQb8ZnQ5rTHWmLDGR9pq6y3v?=
 =?us-ascii?Q?magCaMCTB058GEQ1e03Kp1IlPm8pGE3JWjykZBvGIQ2mCskOL9dr0TeIkHKU?=
 =?us-ascii?Q?MuXqLqcmhtg97HjZGXLNZjd1tUaWfiZAsbY1K2RLJhCuF6t/+76G3PCurgIu?=
 =?us-ascii?Q?aDzl+pxua2wduqn/tPcsWVg0wjgR7tEy0p1G4I8dZ9qzD4QeWoZMyyKz/fB+?=
 =?us-ascii?Q?3ckXxrLg5SCHNDXHdxq0HS6SIQuw3BHSncoXpo5+2I8tB3SFdNcGcPowvhn1?=
 =?us-ascii?Q?HVbGQ0IAYMUVtRvdxxgABjyNDm6ECJP3aJye6HRqjt6V/GJzeCQfVO8u+T5o?=
 =?us-ascii?Q?xSQMOzKvTB7QWgxFDa4jbT4ty7B1PrTLo5S4xeGzXe2SNs6z4Uhzmp4Oimc7?=
 =?us-ascii?Q?ImfJyRmV8L979ZWLI8fp71U2E9ICGuVEluZty/U3RzpjFnRqyPmRAYCsRJNg?=
 =?us-ascii?Q?Ohm9F7F1PWfv01yw9u8dmENKG+PiRLVbFU2Rm90W2/gUCYDoRaajndc1WXPN?=
 =?us-ascii?Q?Q9dvrlsmi2huePY7khVW/REpUYsHb4qR0itupyw530t03SfpEF+LX3HQMJ1h?=
 =?us-ascii?Q?lzgSZyCjM3zVmNYkbRxx4/1Iv5Nyaig9fdA6pTzxe49qLYLRkVXUaoUlfu2f?=
 =?us-ascii?Q?riQq1mymDel/VJlAShNlr5qUA19nQFqXYilESkjFeBhewuAJCTqWE9hcxDV6?=
 =?us-ascii?Q?/8tQxm4Ky6AeHYVGktQpQrhjo15nDWgMlBu522hmWGngTAksZvHOeI5fwEkY?=
 =?us-ascii?Q?MqJgm7M3XW2T+pEJ0gYWXNUob0ArOO56Hcq+XnAfELQ0C2bziQh8BTst00Ae?=
 =?us-ascii?Q?o5dZ0oa8qp2sUj24Z5THp5pNGMCW4iUyo9Z1dOqGWXde3q/m4HIYhDPl3QcA?=
 =?us-ascii?Q?pWKLU+rn2hDIzucf68qgAFsMS24JZZD5yK5STYBvi4imE1FZZO2X0fmAN0ig?=
 =?us-ascii?Q?5rAXyU3c7nqYz70wZX9s3cAFyHk7EsThPsp1QyYDxtdKihA9bh3W2fTErO/b?=
 =?us-ascii?Q?JN3hYGqPOsIL5odZP4yWRYlUbNeoP7dlcX9toi/KAOPye2rp5/taWXCEY0e2?=
 =?us-ascii?Q?z9fa1OG/5lPWFqVLGsqyx8oOpPtIdFP02P8CPQK/+JJNmg4Rt4GtkwigbuRX?=
 =?us-ascii?Q?mcWyZt/37nds8sEWbyMFpuDWYgGlX2WprY88oTctVUpkIqD2vA7vPxwARIm6?=
 =?us-ascii?Q?7ANJv85eG7Q27nz2nROTql8uMiG7yuDs++zeaVTjAjPC9X+Y2UD0a/7tv8t5?=
 =?us-ascii?Q?wOtonmS2OGaTF/YcfYQSewaburei2uQQhpMG4qse+WxtswOLuQTVGSD5mJBz?=
 =?us-ascii?Q?IDa/+Bae7pAk7jdQjMlDwnIStL10VcjWEYHIMluCGv81FeURSJmw3vws6SPt?=
 =?us-ascii?Q?t11h2IN7w1obQ/ZJ4S9amAHQrpjEiivy8ezeYhOjSf/FkDMEj0qaO+yqgZHP?=
 =?us-ascii?Q?4/ti42bfBzty9pf+HOEBDOWZsIdFnDdM33cxV+Q0xwJGGqKX02CdLr4wXkF1?=
 =?us-ascii?Q?xNzSNbR2pV/JMH32UZS8cClyzpwFcx1JCzKCz43cKGsSLIGPFNzKpxC/cAN9?=
 =?us-ascii?Q?tx52rut8bo8iRUS8eDEW1e8O2V+LlVJTVyKuLkgcvDL8p28V9IIz54kMn7jb?=
 =?us-ascii?Q?LKEAiXpIWatMZsUydQpMsNhDD3Tbhbr2A0/PtZ+AbmPos8Yy9AUtbkVAocnq?=
 =?us-ascii?Q?mp7LQb1QdAL31LhBuzguRTdK85l+QyzjQIi5jO5GhsGscegOlxbM5h0IXDQ2?=
 =?us-ascii?Q?b/LKxvWXnQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9addd81c-63b8-43da-a82a-08df54ac0037
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:49:42.6518
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cpDYK72RWUVktqYkeQXmyFXqioQ2JvdNOrTkpZvltSzIRN2JdbdjAY4iz0rvApBA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5657
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4F3F7C000D
X-Stat-Signature: dr6wtxfcoen8gtiadyyz6d8rm53yzo65
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796680188-697463
X-HE-Meta: U2FsdGVkX1/wQjA1oEidXIWfV+h2H1pyyqOMAD/DVKZygWFNGYAyvrsiyyvubEwm2nS0+o+VFAS2s4RLOetDQefli7AOIHV8mIeGi2a8PFLkz5FhVpe3AATLtlzCac6iQqZzFWKv8d0abT0xHoeYJWyJScjvSBMzZo5mAf+uVjg4WJ6TFGQ4GQ2ZsWAc0+fk7ronSQGE6oI1TNdh/tpq+6bIWoI53moMbQXerq3MSQuzXSjdCnJ0cKwnA1/ak6RT7q8Z9k37+unM8no2CIUkZ8JaS7lrV2LX5Y8us4TCQ8tUuM77gZcAEk/0L7pIjAHUSbQRmVCsOdTEAB0OWeAs3XB66PXWkHYHRMYXbU5g9K2j19b6c1TY7Ic1XGISQrXv4NLdEJgD7qS0SthxBQUxkn5s8SwL7l5Wwl4K97r/FY2TLxSFwI24CCGlyUWn7b8u7/pr6Re09HTv4W/LBgKq4CPnogEVKnKfJoo6PkO1F5RCRvdR0d5LuKl0gR5eYN1CdNBMBxMqvUI+ZIe34H8Rkhb7oGrRS3xbayz/WzxJaURu2vMGpy9U4mGI4/QZmpOvicmoAn6R7YtSvH3YwTd/bVWxu2b+VpUZxt99/IUlL5YVkdtfM461PoAsTDz2ZZyXlVGabFy+IeyguIj63bYy+TXTUPE+Q492MtGkTNhdStZIVIBxhBsHyppNjdBCGWMEmPJG/iTvm/Mu80J+mbhnepdYrGulPo0GLUrg2xTGdVDDGEuQbAFlRpmhzuixIsGPyHZpIHnhzzXMcWZBPhADPrSLOc7DbP91aMq+a3TvLh/HpqBl8xruetIF3Dh/E0vxCq7LMeAiah8WPPL317OETmmkNFir8c1gBzcoo/utT5BUcv3KMqumR5BVOvdbwQM5w2+wF4YsfCbVQyvK1CdqTK9aAOlR/+PVqOXUDdJ6dT3xtHFKxn0POhey/XvVxcmjFUnrg2wQ809Cgakr+ce
 FYvuhFyB
 jXM0cUoK7wZk0DSs7euB+Y1CEud0DfMmrZAYbLmS1r4VSDKGx+5dmtZdMOkPURoX+Y8nwGBeNZRJRPHsPEIeiovgiq+JbUdXa+FCI5nDkYE4uxqPMsW1I2GR2ixiFBy4hfUGernPMajyBi6G/0WxLddjFdR/Vo6ofCHetnPv+xQyZzIGFmH8WgcMlrjmBWliieWc7XSbZUjxJJYBi5JsnFZJ2mgvtWGhCDCo0CG3coRMlXRCEZlbPyS+F7jnJ+CA7D9R3o2P6CDmOayG1UIS60295iMzotFYLBAauEA6Kfv1aVEwfKxDPvGBt8ngwhyji1afsXPsTCzYw3k3Rz/5gECVKswxeud3NjJK0sljtzfOT8KZggLEsEAn9zD17OvROOBEYiZ7EQOvxmUFRW/Ajd/FhKjU00UGiAGBve2SHoG4MoqNdgl8XS+r4RTZ8EGtOb6fqrK1138/hONhLDLxBD+BS75Dsvt4sLgOWxNBdS141wc9pB57JhlBtx/3eal37J0ugCw7GNMJlvobjQAnYrxbEAzYyj+FafOdCwgkYzAXMkYYq1ZrJJszpvzlEkcdDguk6S3l9aA1S/e4NTrYHv7LFE3MVX7kGmoTBhaWzii3zs590/ChoeKQo1mK80kGGhjSzkTf7ecM9FsgMZgzb3xTE0EnZJ2JzLh+YgEwU+DEO3xlP2UySDB4U2v0x2bpFxzzX5BMFDI2P8A5QfU3sQumLQUDUMDTGXSWygCjZDdN+n1cHBh4N6xfvXXZQdix7woWEjpj1Ere1DoqHrP2TZ32s3519EPLofZzMX4jvGMserv3DkWeilcVz2hiDRDV7O2/DoBasYGkuKdwSsNRcJWmGmQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7 Dec 2026, at 13:24, Kiryl Shutsemau (Meta) wrote:

> With defrag_mode, slowpath allocations carry ALLOC_NOFRAGMENT until
> reclaim and compaction have failed.  A request below pageblock_order ma=
y
> take a page of its own migratetype or claim a whole free block, but not=

> steal from another migratetype's block.
>
> compaction_capture() ignores the flag.  Below pageblock_order it refuse=
s
> only movable blocks to non-movable requests, so an unmovable request ca=
n
> capture a page from a reclaimable block and the other way around.
>
> Under defrag_mode, order-0 unmovable and reclaimable requests compact a=
t
> pageblock_order but capture at order 0.  They take the first page of th=
e
> other type that compaction frees, mostly pages it flushes from the
> per-cpu lists.
>
> This is the mixing defrag_mode is meant to prevent.  An unmovable page
> in a reclaimable block keeps the block from ever being freed whole.
> With slab churn on a full 16G VM, 9 to 58 pages a minute are captured
> from a block of the other non-movable type.
>
> Pass alloc_flags in capture_control and apply the rule of the freelists=
:
> under ALLOC_NOFRAGMENT, refuse a page below pageblock_order from a bloc=
k
> of another migratetype.  A whole block is still captured, since the
> freelists would claim it too.
>
> With the check, no such page is captured in the same test.
> compact_stall, compaction failures and throughput stay within run-to-ru=
n
> noise.
>
> Fixes: e3aa7df331bc ("mm: page_alloc: defrag_mode")
> Reported-by: Dev Jain <dev.jain@arm.com>
> Closes: https://lore.kernel.org/all/2ec15e68-5993-4186-bf0a-198a5630cfe=
9@arm.com/
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---
>  mm/internal.h   |  1 +
>  mm/page_alloc.c | 10 ++++++++++
>  2 files changed, 11 insertions(+)

LGTM. One nit below. Thanks.

Reviewed-by: Zi Yan <ziy@nvidia.com>

>
> diff --git a/mm/internal.h b/mm/internal.h
> index 887412565150..b8b16ec8fa0a 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -903,6 +903,7 @@ struct capture_control {
>  	 * original allocation order so prep_new_page() is consistent.
>  	 */
>  	int order;
> +	unsigned int alloc_flags;
>  	struct page *page;
>  };
>
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 0d637b993df0..0bc2c81fe8f8 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -739,6 +739,15 @@ compaction_capture(struct capture_control *capc, s=
truct page *page,
>  	if (migratetype =3D=3D MIGRATE_HIGHATOMIC)
>  		return false;
>
> +	/*
> +	 * Under ALLOC_NOFRAGMENT the freelists give a request below
> +	 * pageblock_order only its own migratetype, or a whole block to
> +	 * claim. Do not hand out what they would refuse.
> +	 */
> +	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
> +	    order < pageblock_order && migratetype !=3D capc->migratetype)
> +		return false;

(alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order is used
in multiple places across page_alloc.c and compaction.c. Does it make
sense to add a helper? No strong opinion about it.

> +
>  	/*
>  	 * Do not let lower order allocations pollute a movable pageblock
>  	 * unless compaction is also requesting movable pages.
> @@ -4224,6 +4233,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsi=
gned int order,
>  		.zone =3D NULL,
>  		.migratetype =3D ac->migratetype,
>  		.order =3D order,
> +		.alloc_flags =3D alloc_flags,
>  		.page =3D NULL,
>  	};
>  	int compact_order =3D ac->reclaim_compact_order;
> -- =

> 2.54.0


Best Regards,
Yan, Zi

