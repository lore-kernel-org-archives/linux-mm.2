Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73F6B606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qqmv+vY7
Received: by kanga.kvack.org (Postfix)
	id 889316B05B2; Mon,  7 Dec 2026 16:52:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83A076B05BA; Mon,  7 Dec 2026 16:52:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7019E6B05BE; Mon,  7 Dec 2026 16:52:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E0E7C6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:52:04 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 73A0C160AC4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:52:04 +0000 (UTC)
X-FDA: 85518535368.27.5F6E3A8
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012036.outbound.protection.outlook.com [40.107.200.36])
	by imf15.hostedemail.com (Postfix) with ESMTP id 894DCA000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:52:01 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=qqmv+vY7;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796680321;
	b=IUiACeCcneyGiiscZsD9MaetZ2PF/Lh81rsHkEjfOoB91xSMDPAbDW0BI0nHyP6E8Z6MlH
	PThn9hgYKimXqySyS234kj31RH5yswWlQJBrLT1NWywG5jWjRfs3fCYNqzPW0xYC26xZfA
	8zGn8p8Qr1gbNK6Vk5ZQrnEa2G7qHVg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796680321;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yqfYXysOfCEXBS8aWWQJFiW2/lwhAm5vyK15tobuVhM=;
	b=sknXFkQP+Qjv+xmUBblc1bw98znrdd6VT6CoHGQGwC57dVLrlte3Kty4TAlGC3DwI4fPnY
	xWf+PubnZp+DhIgqaxaNMVCoyzyBLmn+k7gJjR0VnA2l6ZggIrH/i6rAQPummu4/yUGry/
	rDU6j0+jYMYtG6giYUCI1s9M1Mpg6Jk=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=qqmv+vY7;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zQuaNsvP5EuJBkmvDO7qlTncCyC6meKbm4l+dOIDb8G/bnGtCelzkq7wvD78EY+uiY4pUUFhVm8CmpZjFM7BcYNPqijVkGfNybUCDTLbX/YY+KsppJPD3U1/Kxwug8cspIhmol21mrdP8MDF2ER8p62mjdO+E3ggZ/z6/qoaz7DKXf3e4XMosiUR6YuU/HlK1Pp974zN1zh0mgeYFuiNOcZlWLqUlwf5Zci1lqoWz2FpFFtDWh9WcgeYhVIOg4rxBppL2cGsf0vI0vb+1t+IzOX93lWGVZgvT1ZE4+dVKDlXfztJZUw+RfFhCcu5/zJsoIAZOmXf9YCS8BLCauh8qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yqfYXysOfCEXBS8aWWQJFiW2/lwhAm5vyK15tobuVhM=;
 b=NsuACZtxfSTTe+KKlgLvDiiSewA7+xfeclV7lr1AyZpbWdDY3DJsKO9e6UMBAWHrcfuKIuxZuZcxs4xMXIvGepa/wFkkbcvNQa7ewor6j/jzB+uwoE6MPtSo/+3oOyrmhOpF5+pZ+loHeW86JJi7rOMnssCqFpqkmC8cACLiHwrKagTL4N8giDcbkgVIsueblIopQF7TqUaLdO0EKmJb0FMkeXUX9Atn8xdpNBh3g1ZP9efjYfDv0FkeleYMm1aHzpoCnwBn/z4zW7zIolXlCTd10U8kqUZDECm+pA3hpTDEsp7yxxHitpbOuXXb/IT3NdSWZD00bnT7Jo4Qw3qqag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yqfYXysOfCEXBS8aWWQJFiW2/lwhAm5vyK15tobuVhM=;
 b=qqmv+vY7pxet4U82OjR1PWeHzXjhs0ekV7d1saxMU6Of67iswTtHv7C0Kw6+WTYoNNkezjh4vrz+F87eFKLAGUPdLMnllebfGwb6Ft8I2AIDiHvsOCtFk5ENCKU9dUBZ+V6EBvFOZH2kAifjX5orgiKfGe4Qx3Oi1/WA8XJKLSMuodh9cbfQrDNiy898F/u74H+4bdtU4ZDA5wsD/ke/P7Efm3sZu5OSydb9YuB2wr0Lc6JUta3vASl2M2Iyrvh3bEO/y2v0ohLAP1yNlXWJC+pxfbDUVDGzzffpVE1hJhv55B9Q9IVsvSlpDNN8Xb5e/C95op5yUyZnk2raPhsp2A==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA1PR12MB5657.namprd12.prod.outlook.com (2603:10b6:806:234::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:50:31 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:50:31 +0000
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
Subject: Re: [PATCH 3/4] mm: page_alloc: move change_pageblock_range() up
Date: Mon, 07 Dec 2026 16:50:29 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <538D4F6C-F31E-4D2E-B85C-091C6E0E4F22@nvidia.com>
In-Reply-To: <20261207182441.2810512-4-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-4-kas@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR15CA0085.namprd15.prod.outlook.com
 (2603:10b6:208:1b4::38) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA1PR12MB5657:EE_
X-MS-Office365-Filtering-Correlation-Id: 73b2e807-ce5d-4664-f2bf-08df54ac1d50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|10067099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	qdlpohtYCU/6pLfhAxwjv8cE/Z7tn/gci8qxewSgpw2zL7Qp8HCFZiADb6/+AGbjGfBDUAI/jvp6o49AK5XZHwhiCsNMB7BJQIaNmy8c1M9nqQfzU5wKZXY2qICLqaVsX/+mDQeruRt1vTVUvS8ettm5cNHFWkuwKvkiVRo+vhSCFsebQv3HcuJyTZQUarTKzoA5rD9T3M1JwXPgGpwz3Ib3j1gkFeSk+eJjpYEELaIo6ACsmR1bIKU7HlxGQbKw9kZVHZ6HACWnDl9gpE6nzp9vyv48uvZoL1UZa8jRsIh8QtKGx+auPldOgNGSLAEMAwaiHn5NnTOoHBWDHBXU0sTalNzkQQ3UWtPCNNfhpeVCzliLAa1OGeqaoYrAQRA4MGOW5tOK35xeHs2o7N0OpShAxnA4fvlEaQTe9o9JH8r8FdHLuH3NjGY/VyfNISrfFqmaqFjjtIavGujAq0jvx1RDGPw8wC5TpHenQBftdVxXYYzq/JSzwQ6QUNFhhrbmk3HMyOMZd6q5B3GdzqrGDCXc4aPrY83+JgZ3zykOKD9hzCbqz0HQNqyFRiUOEBXRdYJ+PsMb/9UEs2O1n4CmQ0LIJI/ZE83mBlCVkpZZA6H1mHvUJ6pdTXSymvTI6Z2vQI521UfNnWplWwnglb2wQ4FSxKkaaIwAvWqoeJH1zkk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1Ekp0NKX8mwrXVhCOQT7E458S6EqYbHp895SAGrtUUG9CDpYGUweSBRXMU3V?=
 =?us-ascii?Q?6XEHNHH/EiuzYV9UaSRMcupQoKQBAsCo0CsJjObY0gB5OMw9l3jtyN2AMJD/?=
 =?us-ascii?Q?7Ll6HigyMGo5aMIq/UhJ8/lGpXFZ/8E2J5/qwKlRrl89NQHTl6ksfVTN8vUF?=
 =?us-ascii?Q?DlaI4pjNyylzJYlUt7oWniIYLpgfE2Uc24IH1ckWoQRrtI8BjMtJ7Mc9e/VM?=
 =?us-ascii?Q?gFLBKFDzTTNtGp+QZoGp/LGqm1I+WbNhpfpEzqbsM6p7p/bJtIcbDIJk8aTn?=
 =?us-ascii?Q?lzb8mnPpW5bdSpjVv+ZcX5LS8hqSaVtNYeM1DfiyiN1sozrkyJlWhsk85qwu?=
 =?us-ascii?Q?Wawt1uMZ5jzSzGoz/G95WALeG1ZDOJ22k/to7yLW/q+XbLM/2dwlFrlh06Yt?=
 =?us-ascii?Q?fmPaEdLOrMUQMuZj+xSm/mXLzCfPa1z1wy7763FvngFfNXRMozWVLsdMXxv4?=
 =?us-ascii?Q?EPwBIl5uIK6r+Q2Ew8Beoz2Wl+Db77q7B1DZMKxWJHNAzzsjPJ5CJKey/JGX?=
 =?us-ascii?Q?gdD+tVmvtbsCcdSmrasIzMZ1i31+2aisWQ9ANJAJSQ/gUhUCtM9pd4/CFOLa?=
 =?us-ascii?Q?tSLpny44ma2BOag2XaaiJUI/cIHHg8X0wFCMc6/e4Fyb9Uy6mtqJEJQoz6cd?=
 =?us-ascii?Q?3i9AbUfpz8vi6TTpzk4qyFnJRyTjgkxU+wxDq/2Rnkj8EvUxujeQBRe0b6VB?=
 =?us-ascii?Q?yD1UsmTZGxo+vDeFbmaPMMjuuHgQtiEokQztXUfPsP7Xrqs9aahjn4VdQaqn?=
 =?us-ascii?Q?uwqI1kxNh4IULSUAHOmXXs0cIam61wBXKmZ9LjLZHAgFI6EXARPQ3mV5vu2V?=
 =?us-ascii?Q?RspsF+cltFjSdj/7f4xVbqdDS6y3LW9dc1YQroINJ9iEHXzxRD7BaotombIy?=
 =?us-ascii?Q?FChOeakgL7uP3QInjK9BtWGtPF/Yg005o2kjpoAWoiTpN8Btn4fgoT4vAvuC?=
 =?us-ascii?Q?1GHQqc8O1Bcqayo6xzIZW9JhTpyX/IQHL2cmxzsXMhZXShDqHOu9tJuBGDjP?=
 =?us-ascii?Q?iGR8UrCocC9PnX/WvSnTf/z7Yy5+4Ng/0V0tD1SNsj59jx1JO+WSskhlydjc?=
 =?us-ascii?Q?ZtENa+qst4aY4naic2UlnVZE2e6fYOwTkkpGBNrEV4AwixkAVStQ2wOdNtQq?=
 =?us-ascii?Q?AoQdKDwc5v0HG93lh+5pcLIT0OVKGA/lkmlvVNrKRVghSCHjgo3iePbJmEx1?=
 =?us-ascii?Q?Rw4EAeGYziJdunSnishsq/kvZKYFdRp2a9lUH/EqpvpPsnAE8DDfgrKHbyIB?=
 =?us-ascii?Q?SXUywtEL2wSzR+x7sM+qpJm3r840sJvsQxLZ5Lwg5YR+Ew53e2Ipav2OwKVU?=
 =?us-ascii?Q?0fARR/lq5gNg3dtPbTeNInU03VW01fwfMuFnP23556aMabspNHBMHtjYSLaM?=
 =?us-ascii?Q?OoHhmHCAP81ZffWgSsg/TOcJPwdyfhzMATF9goPtGPnLi5Pw0tGi3Dpwh2c+?=
 =?us-ascii?Q?ZbMeVqpOtfQMoPu2qshPnufpRmsku7T+CPObvOT9JnCjrZ4QRGlrODnBwEa3?=
 =?us-ascii?Q?YVIufVTWC0SJDPurJy072f8jU2V1Y6iwUf2KQUMxfB8mW4YV/z5vNkdyy3i0?=
 =?us-ascii?Q?LTpRCj9GDFRzXKSREZ3lnhOR4WCzeu7HhW0dC2iRRPXgLmOYDt28eR1c+P/c?=
 =?us-ascii?Q?W0SrOFgvd52OjzU84B2raO2OaMvfkx16OIuvsDrW6/e9vJoHkEcplUHSmqGc?=
 =?us-ascii?Q?nXe1/ssRzrbUy4fTP6euzbe61mYlOr///uRbNdb1/ALYX+iZMpdln4+/5gmm?=
 =?us-ascii?Q?rUpvO5pEbg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73b2e807-ce5d-4664-f2bf-08df54ac1d50
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:50:31.4089
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xlVm+9ud1G5HKzNRpbQtRyPh0SeCZ/ofgM6/ib4U0lQbjxCzzDxcGJZDiD/ACTcH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5657
X-Rspam-User:
X-Rspamd-Queue-Id: 894DCA000C
X-Rspamd-Server: rspam03
X-Stat-Signature: 6khh6szbqfe7h7je917omucdb66uurpk
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796680321-820758
X-HE-Meta: U2FsdGVkX18xnM0RVPMB63y6a7nbKkXpHeeRvRlcf4Bag/xxm4db3K9axaM3FmSiPGS2Vf165otdtRQ+xWCuR7cQ9LCoEfAcUdnuGRjBR2AcxFhVC9Ur8MgD3AkoX/tdSTlQrWFZOQSS2rF2hTs+hT7AGLGs/QDPW3a885a9tr86njI8BfSxdpIjD8LhYAPPqJhEGQJxrWy8l2sYUkjMGClsR9L8pR2tmBf8V0OOgyAlhDaI01ClKzxfDE0zA0cdOcL3sy6ZXp9xD1UblIibbKb7u0IgLrX7AnlCsOddG+kRC057Z/PP8lcrn++dcVUSR7dnK6cfaR3Q390yOcKiSeE2IyxCGxMAT7pogBHtS0PpIkpM3Y8/vSF3ilVVvj3mvMkbv3+lxNqk8YeDqaWZZq7t5pmlB58b9XzJrJDIwwwWQrNHRZY5sYRjSOww3PRDwe9hENlKP7ORxHZBCOmV8NegnJGaTRtrNPZpA1+MRMUIOLGWLIHf/+xpnS7RoKuyuXPFwEXn6Sp/PrPV7LM3pxVFZxepAbbG4IlnY9TXKB0ovBuSrA//JK7BmkyKpP2zH4PaMpMird2XYlMQmvVcWHaZRq4fn2CRn6iL1Nj8yrgg8ljkG0AYiSJEIrnmSYEmak6gaIYQIiwWvv385X7nPWwrdJOX3T63nkpl/A0aqYkdJuJC8Pna0E3n3hmz+MdRx3daEs+TjVnP+c27jlGCCDq2h+giRITsjRdUJjmwoFbsnx+yLfc1GuU+WLZXxhKQ2WpF6VoLZ13HaOZ8B+whM5bKVWtxNpOzKfyKoMCYG9hIMteBNnGbq690rLsJsNwuFnTltXxdA1RvBVDKJIUI+NAFABn0EHch6iLEv0HygRFbrBCLcJUC+2CRgvHl3kHeuDE63cCf79uuaM5pofAZcvyhhugKmgyKOZKJvyXvXoZshPALnDk7AzOuGAwDZzUQ80zLfDGofCge5VmTiU9
 cEngUK/s
 qKb6nrOTUIUmGLjrdIl5a5sL/GqFvGN37aiWVGq2NVf5G3nrNnGtV5XErAK1/7IbsN6qONZ3YwRWa+M3+mfHaWo0DwFeGv/O9flhSeHPNO1V9MlJOBv0v7O7vipc4USON78P2xcIy9+neJHOiTP+zNvNouHqWhtrL9ZrHM4ADb25nM7kYD04ZSt3qN6Y9iaSaSS0BubzzhQ1uLP1qhFna+BL8rGeQE68vE9nVVqvgYfRp2Idfed/Bhl+9eCyY7EYthMyFpjyJ51wYLkX+oVywe2eCWAnZ7QE4l+5fvbYY/2tuLDTv926qsZjaKTRHooSDAjcYzPXFod2gLtJrk0xiOIR5CPf6ffMitRxnMsVFjrd98dwiP74VugS2mQUn3DHquUhivfHm22q7vGn06aNkaqW6D9QecMrCCn4RAxYkbNsUhiliRgSD2LhAaEUhzCA2XrENy/JwyjypyS/McZQq/u8JQ/ne8dV0X4Cs/v7ux4d+F4dCE3VdNi8YopTlCcCmkAcvVi3IEE3cWp5I09B8DiWYDCAavH+QRA5IaC0frQLJtGqan4DwbOu+cOYZJDc0juBi42NsZz+MxAXf77GkfNzcAtqzPWHYyX74teDH081Uc47nHXaKxTf1gINH2SKm9FnMWyMbUH2JSBzEMTJl7w6B+PtAlWpuWsrZpBfJEJZQzOHdToKuWxSu8dr2rwb3vNZI0LKaL1uyXMnYAppJ0+PzPdSuNNzNz9ICc8i80BPjD6g3fZorsGDFoxIbemiBUkcqHkXJfWXjuCDHvWN3jKq02g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7 Dec 2026, at 13:24, Kiryl Shutsemau (Meta) wrote:

> Move change_pageblock_range() next to set_pageblock_migratetype(), above
> compaction_capture().  No functional change.
>
> Preparation for converting a whole block taken by compaction_capture().
>
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---
>  mm/page_alloc.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
>

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi

