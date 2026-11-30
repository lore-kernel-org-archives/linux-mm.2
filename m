Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD459606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Uu0LaXLJ
Received: by kanga.kvack.org (Postfix)
	id DE1D16B05B1; Mon, 30 Nov 2026 13:17:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D926E6B05B6; Mon, 30 Nov 2026 13:17:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA7E26B05B7; Mon, 30 Nov 2026 13:17:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A233C6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:17:16 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2F7BCC0BC4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:17:16 +0000 (UTC)
X-FDA: 85492592472.22.ABC69A0
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011031.outbound.protection.outlook.com [52.101.62.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 45C22140004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:17:13 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Uu0LaXLJ;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of csoto@nvidia.com designates 52.101.62.31 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796062633;
	b=ZHKvlNMLCNYgNOVFpQaxsqdA6BMGdJxTE8KmkXKY9j6wAvGF9COOYMYo/HeuNxdPL2a91d
	kqtXmM1s0fuXOq4k8+TPyS544yx18HbDTidQkA9rm+SEHcvgFZc3LcRZ22TcR+7MkwMX0L
	deMj4YZWiiBkETjRwsFejwgRXZ/AaaY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796062633;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=CmlfLGFKPMoh7Uc/0gLrTW9PxLK+PYeOfTUlEGh6OEY=;
	b=H0bF7HxlzsWZQsJ77Kh2ol+A2tvgtDdkkP99lNs7C7b2/wuxXfWB3aHRKNHPTKnwoZM7MQ
	VJtCiiqS8HDhVI32LM7Ue1r6DB6b16OoZRmTAjsneBH/+gjsYOQLJGVOSCZA/y6g4scWmR
	x2uXQGdbQryjf8/vxXRjz16rlla0Q3s=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Uu0LaXLJ;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of csoto@nvidia.com designates 52.101.62.31 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pdStdhMlUDKw0Ghv/1ChVWyTP17zIR41COMs3IPXz/6OcGqQ3R/BkZVZ5eCEMlVxanUK35HSBhLb/nx0nOwJ5vTH2KMiY09C2gOZr90ezVo4KUpKODo+k1EDM0uPCcLSqXMbNeOSvDu71gpYXOvmapUdAjdYHdFtwP91X8HKKs07l0w7CSazD4an9b+A1QCTYUsH7wzpLbMZpmCmmSvK3H9V0PxzvVx4p4Lad73q+PKCSoN4AXX7EwAn/1jGjieA0ZacNt5j+OxmkaezGChgBPBMNIEnAIspMbE3qzfyMPFQ1hlDhXY7OqZD1l5ub3+j5oKeO5NLKQ5XA40kbKtOyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CmlfLGFKPMoh7Uc/0gLrTW9PxLK+PYeOfTUlEGh6OEY=;
 b=BmMUtmpRUdnI3703+eru5ex5HqyJdbLGTy2OBe+3ukU9niXPPRuFOalg+8Ln71bxkGpP9ckFwjnwdxGNsxEjBZElgOCzTSmZMDJ8Wmq563T7CngwkUgeoRz/43wzO44PZroNmb0iPTwbmIWQ7OieHOoDCuckn/qFXowsDYAEXMU3V8jRccjMF6rTrMnH8ZD6SY3e4KTWD2b4Im6vpSD9aYYkOuLYZMBE6n+NPm3CveKd+aW41p9IncfOO4F/CyzF1OcY2Km+9G2Q5o9g9SWYThVAT38S3JbxAfFZVvWCqK6bN0OeggVdhhx1ga7sBrKB+IsU+bHgnj0oJy46up2U9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CmlfLGFKPMoh7Uc/0gLrTW9PxLK+PYeOfTUlEGh6OEY=;
 b=Uu0LaXLJkqtcXmB+X62S7d4ob099GtZHho+EgCR+RmonxRJ3VZNEYBWUzedhwGAMbC1zR4IgBSvjdyLWYONenaP0/GjBk8jHcz/eVTVCAWtImQm1HlPJoAstRbaJe8YP66+U5jEhJEdOa+JbE3ISFZnv+9qDfFXdY5D0AYelD5a1ghA9nQaKCLl/kma6/DMY5vVcXwxQm6ERthdaFQVt/xEYGTsybcYX6CTQUn2RBoCHYfAFmJ7Yxa/Rv1jdqAfu6CAwI+wweURmbLE7sxsVkEj/AJzhGhfF1lI+ikirwRVDA5F6hY/COKQT6bZJwZGPc6sDyVH5Q3YZIKXaLI9OYQ==
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7) by SJ2PR12MB8848.namprd12.prod.outlook.com
 (2603:10b6:a03:537::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 18:17:05 +0000
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07]) by IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 18:17:05 +0000
From: Carol L Soto <csoto@nvidia.com>
To: willy@infradead.org,
	jack@suse.cz
Cc: akpm@linux-foundation.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Carol L Soto <csoto@nvidia.com>,
	John Hubbard <jhubbard@nvidia.com>
Subject: [PATCH] mm/filemap: bring a folio uptodate if all blocks below EOF are uptodate
Date: Mon, 30 Nov 2026 10:17:03 -0800
Message-Id: <20261130181703.836051-1-csoto@nvidia.com>
X-Mailer: git-send-email 2.25.1
X-NVConfidentiality: public
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR04CA0269.namprd04.prod.outlook.com
 (2603:10b6:303:88::34) To IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR12MB246477:EE_|SJ2PR12MB8848:EE_
X-MS-Office365-Filtering-Correlation-Id: dcf19d22-98bd-46e8-2113-08df4f0e2358
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|11063799006|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	NhV772cDoPmAVmxAslyVHYU8N5np3kYZ2Wku6SXB76oco3YVnTJJyOictVX1ewAWKlT5kKA/XbgSFTGTGkeMJOyPtF/NcNHkU4KBoIn5qZdR0WxUI/SruNFxgd7dMmRG4lZukCrCJLI7mHwZor8xH+Pq63ck5iu7GfKT2wxicdKWjr6vVssCObBJLBg3aM9D8ph8cxU8cewTCZkOMZQR/0PHDLbdC9E9bR/pDlk04xjkXhxjNWLKBiX9W2IzJlxJXRjZCqEsecb8aejtc3ZSRjjZR6eI7yHlZAn80YFVwZ9LHC/LXJ969+P+5W1KJw2ROWmpxFxyax3IAZKNTVb4FDF1bV56qIlHro9FOlkrw9bSkodlMGtc7jYw3Em5uWdQXydxtd9Zny393r5r1P2xc8t93HdC2o189GGJuz5R90gcTKVzEfU51dYd/Z+reSj7i3OJvr+X62/St2dJCuK1klgMYMG2rNuJ/Oy4IbjbXgbT/g04oOvx3JtkXyowFr5v6vKzA5jVk2M+WySDzp9lG3pHaC0aADdneP+aT0wNqtmGvuf68AkxPO1Lksh1O22F2IYeVA7TqCw/ygxQyb1ZD/J1yCB3XCK7bA+VwINxbNYhFK0/ELrkJ7y7PYVCQIAD1eSjjFbk+Bzd9s7ICTa/3GUuBohcn4vEfL7dI1XEIN0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR12MB246477.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/EVVHnJRpVtEHk/dHaiyDemPn1t9Fp1xh9qmKmDwRFK9taR2emquVxzwfd33?=
 =?us-ascii?Q?SM65ECtxqwEVzwduJM/LWj/p8CtmPrg0Cre2zrs7cgRLlYKAeEVDj/Ut8JgN?=
 =?us-ascii?Q?rctF1BINdy+uUQ5C2/jvi91sHs263qlpOL99GagwrPCSOPMkxyPefmzjEITt?=
 =?us-ascii?Q?17cp/mRdrOvg9h9eyWXCO2aRzzxXfCGJdcEzbcrGFL13oxYszrJktp0AJ2PA?=
 =?us-ascii?Q?Yh9od3pFLqGihLFzufrr8D4VZ2hKzHSTDlNJN2UeRdV9v0XX1qQP1NJnCMd1?=
 =?us-ascii?Q?x7TOcAINV+c7PMXl1a9pe+Nhj0czTgF/+iWwj29zeReATQNNW05b9GkML61s?=
 =?us-ascii?Q?WDYQnj9a8vgyrxjIyHq95zO+yfMWX6tc4icC4JjiXN4usV2sIXHUfwQNPaDb?=
 =?us-ascii?Q?de0dGMAPJx1dmL5nKp/ws1AsOxFARNbt+Z8h2YKSGByVZyPnF8eGpxHIkABE?=
 =?us-ascii?Q?quWnQxFC30Xh0ecmCHeWp5/lVDARj6PzfGq+uJvLnFwN4HPNx20a9Z3l8tMo?=
 =?us-ascii?Q?qk1W7KKRdFgVeqmSaOpHVaiF5JEM/qKNe+HNEEzP3R0+V2BL8562w+cS2/5B?=
 =?us-ascii?Q?4wV6L1BsXZQ0IxHIyVI00IFdIDc+s4jzz/WW2oIn/i3Owd8/vrAPuTgpTdax?=
 =?us-ascii?Q?IDUniZ7/byx6F60+elkMMLjqtBJFFLL5IU33kfp/rq/102AaMUFD2y+3TYpW?=
 =?us-ascii?Q?LmVCf7sOx4MIfycoAvNZf5hx8bHq9Ry+oZo3IN8ga6RmsIcFlhnBJ+R9B9bd?=
 =?us-ascii?Q?7Zw4KxIJWMVwPAG73bIVLWdoyzjHrr6y40g34WfOaRD4k67UAUofJxM7BI+e?=
 =?us-ascii?Q?/qWOqby6j3IiHv4qSZiwq+p+UyjGcVMujcCSRN5esVIBcM7HIqLwRyzpF/6/?=
 =?us-ascii?Q?Hs2NIJwzalRLIShPIht3U5nb4LdICkGiip3mOI7ekkgBLAGYs3G4rj77xVyd?=
 =?us-ascii?Q?bBPuaGvl1WiZgUIdqtleGawTRTG4GjLleSAlQBsjLDZbuOs6mDnDPyiMtgRO?=
 =?us-ascii?Q?8IBETO9iVBBXCEXP912+a68DxE+804r6CDiQj4lSgAA6Eq8kyASOv07FFKzG?=
 =?us-ascii?Q?oluTls4rPsPiPyINkC3trzPFBBFK02ztU4W3Xa1pMjcH3xb4pL8dFGdBgYxj?=
 =?us-ascii?Q?b3dX3c1BfA4crOBlT4SCrrbxq85+50X8swwtyofZGAk6B5sT0ogtCToLNPrB?=
 =?us-ascii?Q?qYDc2Bt8XxN992YLrO+3l9j2pvMItPUJVC+p092QvWma4TGeppqqivXV+bxC?=
 =?us-ascii?Q?S3O20HLNbePeGO5kwPzBl7sGNGtT2VjQN7hanH+/o4LZrRagwO4/UPlJ0ZPy?=
 =?us-ascii?Q?ZaX9K9uk2MYSD9yOINE2ED8xiBqne9INHSdLvrellJT5CS6tDLzEC1ewEJmO?=
 =?us-ascii?Q?czYAOMuhRVLmiHBG1D05P7uYTW46xdaGGahY+i0o/YzK/J/nQYpAscwNxiS4?=
 =?us-ascii?Q?qAV6G58tK/7jBwvUDBz/Sl6isf0hfG1UwjOkjJi13rAkCJe7TE8DaUoVDtpq?=
 =?us-ascii?Q?HwYeET5WFE+O0EmKuj912raX5+n1hHpdlA38AYW475mf0JV9UpCkNRo4wSm3?=
 =?us-ascii?Q?4lf3cr+fUlPXlC2hqDjvjD9TNswgqHKDD5qcXdXzXbxVthQG+1hL15uukLZO?=
 =?us-ascii?Q?ZG0H5byxNH5ek2cK0a3KhzsVjRXy9LyWRUWqFF8gi1GRQ9gwVMjxbTKqSY4r?=
 =?us-ascii?Q?9R7DDZ33a3SdI9M7yOeJgUUGXgV1x9I1dMP9rbRz90dNGn89?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dcf19d22-98bd-46e8-2113-08df4f0e2358
X-MS-Exchange-CrossTenant-AuthSource: IA3PR12MB246477.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:17:05.1950
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UE2C2b8b1z3wytXLC8omkm2gPNHrKh8HQhJ5fJDfYmgQO5RoxUI7ml53G9vNvNlQnLOGOw+SSOtY1MJ+OKzaGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8848
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 45C22140004
X-Stat-Signature: 85k74d9txji3zkt8nodukfzo8j3xm3cn
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796062633-886563
X-HE-Meta: U2FsdGVkX188BEtAxKfez+9gEbzSepykG6Z9//afVsmcamq3TQVnO9Im4Ds3mmOkJEdXe1kxnWoTTntAMt9skgs4rl0em01DGUnxra/R/Mx0EYl1bvs+n1AJR+tVmjJ7RJP48lYc915sJovZa1Wi5Dng+CC26gVthdXTGvb3y+Oxvc896JzZ+iqokIfEV0J0ALwAWLBnEbtlbH6unezJsxX5tbcGTZx+phxLxfqoDR6YIaetmGbfccT/7lIDZv5XFFc8SQPCuLVpKErd/O8DEehuvV/d8nTj+R3p8oQfj5Hj1CJF1J81m8SCANkML7ZraPYQPG6CzlP+IaELITaZNVv5qlMg5kppFXSXmmwZJTwR/V1OLJuvBTQhVrJCr4Pu/M4+Ox/mfenyJ6acKZGEVOqM71qcDreU2m36sj17G5mZe6tron9uattd2YSxKg4m8t+6QBKeKKW2EJMSfghsRuzswLKhCzM+O7CuydXKIpgmenfXHeMwDOll0Dr2Lyy7K2bG+6FsosU4X1S6HXA47hiiTagZ/W8xJ1/WHSs1lkNeRnvm/PvQ2JfgXNKI9VHBpD5+L6kLwKjCgAGtV+B59H0LdE8rLy4Y+Nb99vh+aDvmc1GobY6plvN78Hx+DQWbUMLt6X3U1ktWV7UrzlhyhBcSmXDOqniWS7I9DZrdLRQpm72bL1xX5D+NH9AdAloud4NB+de/cNv+6nr8VTyQ6YmHgTaiIgD3xy16kL4BG2UW0D1it4gE7/o4bzI0k74sW6pEQ50BdTEvUgKfLTl1/TgZe5xopoPQIiX3HYJs/YH5lxSdMIBXARyyafZATP/ldysLbE3J5TdD2p+uFId4IVhd46mFTbwFIrf9LtE6Hp5yRQBVFL3o2aks4MRZSWSxzEeBcVKQ/ZjFd/XP+ljTcZ6PZCnJsvMS29qHXPoJlXM9useL8tg+KOeVYEMkJdsLB4+6HWJje+V2FDzoqGz
 jqnR2BFX
 F5FMhJS4CTAnYoy0vAQ6y55nDH93SrToxn+0ZITfFZkGbB9rSkInvjN7OGs3KysVK1zJ9XlmhiYuxCq0jza5uoGHr5n9dNoG3QEwxJxr9h+sSeea+bGdCOa+g8BqXnpuG7gxAb5zZS/UDVPrzBA59+fcHUrIzxfjr9vWwVxYyvNZonp04ZcGIb8Wb7MrVh7YE316V6Dmk/WGc6eGIz2rMlrvTsZG1liEqiPiJxLuOCYcoadtn2smMw5zOU4BSfEahjtT3UIxCcrQoYR6WtEjECnecxqkhNNsH+NLOUGcyvbEk4Hy2qx80URpE27XoHMskRS8Eq5v8LY6ocuKt2wXeDr94TIVkP8xW2DFuQIqVrO5kFJzLM1+I7D4C2pezTlfDZbanFk4NbFVJbJwVrsAgfHA8DXUsP7+rHJqPtwH/dg/tbJGQzOJqbtm+v1inIAweyleF45oDoVFUAQ+qjCyiKcHR4UmYD/TkvMHDtKSSI45c5cY67gev6XNyReMZkN88vZeJesR7V2CsrR0F0wvAGucAYxQSdFQbfU0WeTiAexFzF+VbMirJa/9hlnsuETZ8ttr4OQHuaTSTlvPmy70PTG5041VlKb1BhoFvvyjVPfO91Zw0Q0PC/g4VMPF3mN/S2xibdGsgfbJqqb7XgA9G30TolKOd1XnP2rj1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a filesystem block is smaller than a folio, a write that ends
before the last block of a new folio leaves the folio partially
uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
file is such a write.

A read of that folio takes the folio lock and checks the blocks in the
range that the caller asked for. If one of those blocks is not uptodate,
the read calls ->read_folio(), which brings the whole folio uptodate.
If, on the other hand, all of those blocks are uptodate, then the read
copies its data and leaves PG_uptodate clear. For the 1280-byte file, an
8 KiB request is the first case and a 1280-byte request is the second.

A reader whose requests are all in the second case never brings the
folio uptodate, so every one of its reads takes the folio lock.
Concurrent readers of a small, newly written file therefore end up being
serialized on the folio lock.

Fix this by making a blocking read bring the folio uptodate in the
second case as well. If every block of the folio below EOF is uptodate,
the read calls ->read_folio(), as in the first case. The call does not
issue any I/O for the blocks below EOF, because they are already
uptodate. The filesystem zeroes each block beyond EOF, or reads a block
that holds fsverity metadata, and sets PG_uptodate. Every later read
then finds PG_uptodate set, so it does not take the folio lock.

The read path calls ->read_folio() and does not zero the folio itself,
because only the filesystem knows whether a block beyond EOF is zero.
The filesystem also keeps an uptodate state for each block, and iomap
requires that state to agree with PG_uptodate.

A read with IOCB_NOWAIT, IOCB_NOIO or IOCB_WAITQ set is not allowed to
start I/O and wait for it to complete. A ->read_folio() call may do
both, so the read path never makes that call for such a read. The fix
keeps that rule, so such a read still takes the folio lock, as before.

The fix provides a 4.32x speed-up for the test case, which runs 48 nginx
workers on one 1280-byte file. The test ran on v7.4-rc1, on arm64 with
64 KiB pages and ext4 with 4 KiB blocks: three nginx instances of 16
workers each served the file over HTTPS to 16 wrk threads per instance.
Each figure is the median of three 90-second runs, in million requests
per second:

    How the file was created                Before    After
    1280-byte write                          1.255    5.417
    1280-byte write, fsync, FADV_DONTNEED    5.041    5.169
    64 KiB write, truncate to 1280 bytes     5.369    4.949

In the last two rows, the reads never find a partially uptodate folio,
so the fix does not apply.

Co-developed-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Carol L Soto <csoto@nvidia.com>
---
 mm/filemap.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 00fd89cf6f55..ffee128fb2dd 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2535,8 +2535,10 @@ static int filemap_read_folio(struct file *file, filler_t filler,
 
 static bool filemap_range_uptodate(struct address_space *mapping,
 		loff_t pos, size_t count, struct folio *folio,
-		bool need_uptodate)
+		bool need_uptodate, bool can_read)
 {
+	loff_t isize;
+
 	if (folio_test_uptodate(folio))
 		return true;
 	/* pipes can't handle partially uptodate pages */
@@ -2557,6 +2559,18 @@ static bool filemap_range_uptodate(struct address_space *mapping,
 	if (pos == 0 && count >= folio_size(folio))
 		return false;
 
+	/*
+	 * If only blocks beyond i_size are not uptodate, have a caller that can
+	 * read the folio bring it uptodate, so that later reads do not have to
+	 * take the lock.
+	 */
+	isize = i_size_read(mapping->host);
+	if (can_read && isize > folio_pos(folio) &&
+	    isize < folio_next_pos(folio) &&
+	    mapping->a_ops->is_partially_uptodate(folio, 0,
+						  isize - folio_pos(folio)))
+		return false;
+
 	return mapping->a_ops->is_partially_uptodate(folio, pos, count);
 }
 
@@ -2564,6 +2578,8 @@ static int filemap_update_page(struct kiocb *iocb,
 		struct address_space *mapping, size_t count,
 		struct folio *folio, bool need_uptodate)
 {
+	bool can_read = !(iocb->ki_flags &
+			  (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ));
 	int error;
 
 	if (iocb->ki_flags & IOCB_NOWAIT) {
@@ -2597,11 +2613,11 @@ static int filemap_update_page(struct kiocb *iocb,
 
 	error = 0;
 	if (filemap_range_uptodate(mapping, iocb->ki_pos, count, folio,
-				   need_uptodate))
+				   need_uptodate, can_read))
 		goto unlock;
 
 	error = -EAGAIN;
-	if (iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ))
+	if (!can_read)
 		goto unlock;
 
 	error = filemap_read_folio(iocb->ki_filp, mapping->a_ops->read_folio,
-- 
2.56.1


