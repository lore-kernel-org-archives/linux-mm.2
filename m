Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF553606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Vn8Bfb4l
Received: by kanga.kvack.org (Postfix)
	id 0B94D6B05B0; Wed,  9 Dec 2026 16:17:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06AB26B05B1; Wed,  9 Dec 2026 16:17:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9B966B05B4; Wed,  9 Dec 2026 16:17:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 89E1E6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:17:06 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 146FFC059F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:17:06 +0000 (UTC)
X-FDA: 85525704852.24.DDD5818
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011021.outbound.protection.outlook.com [52.101.57.21])
	by imf07.hostedemail.com (Postfix) with ESMTP id 211B74000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:17:02 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Vn8Bfb4l;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf07.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.21 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796851023;
	b=W511b3n5cY2tzUVjo8b1FiqF5/uEYHUGoV7RibSrpPQQqGSaZyPwWyVxuWk5OHivxy5qfu
	48PANrwWfIkbL40HbZtIwqobjP6FtIMvj3pEYNsVHk8otjxPYpyfi94t5fCGtRrBakhBIB
	rP7BImUf0QgxTM81DfWDbgPzWXUehrs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796851023;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LtQraPd+YZZIuksrSs+7zR41Q/uno0ykYDVijb8jbOo=;
	b=1tmPQcz8hkII12pzPyyPKZe1UQG/cJFIgHpKC/oil6HMuRPdmVPRIS/Efy/w4dX+cC6cmR
	6GAypqphXw7Z+xy0Kua5eOQJ7CiJdkWqfPL+EQkT0DjNGajJvxO5//tvwOKZe6F08FbCS0
	JyYCTZWyU3r4tM3WDYbXxTGjdbnFjGc=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Vn8Bfb4l;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf07.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.21 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HKRkkicEvuVPgSMTfP2IEvRbIRnBeaHBa04wqEGDCdkr20x2K7WN83MTN2Yeu29zigQ43FAOiNSMbiYU8E2j1lgKgk0oeoCxNJ6pE4L002qYysoief6MQMjX8ziCHdpic6Z8b7T783rrkyD2+wDYjf/rqBInCVlP/RNv1XOs5qFUzw73L0shVuxZHql5GV3ozrDMlCY5Kvvp0v2wsSDeX0urvZ/w4bb+BarHfo92G5jJ7EMDqrdx5523UM1Uy3xQVNEfBwnSXEVFRgm/Rtd2gv/Z1tYTFsamhFyH9xlUQ6w3uj9cadlk9cd8rGstdqg1ZdYSuOyf7Esbe6h7sm5znw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LtQraPd+YZZIuksrSs+7zR41Q/uno0ykYDVijb8jbOo=;
 b=kGV+qfsdwp9A1lIFyopQkEF81shyXcOjvzVKzhhrTaPqGQdF3Z2AIVjcjRrUlux+MvGpsqGHDfc7i8WWA7b59PQXrMGk4FUWwLg9p5ivfGTjt8hPvwLIbAB4+OYTjSBsc750HXYVq2P98RVcM01qJdUb7Mi/bac9wEOqAEeXe8uH/J1oWEdEaxLVsE7Xgb/evYLkNxbCUH31E2Ek6ENvahRUlEBYIKkX2+9pQQoRHF+HQXyFEDBrHUXWfoBR0cvaxovZXiH6g9b7aaaAY2ReBClgLTIzXsT7dvXQNTDzB0GRHgoOQ/NUF+trk9qMsK4rjrDpm1oAFBGGtncE+qIHKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LtQraPd+YZZIuksrSs+7zR41Q/uno0ykYDVijb8jbOo=;
 b=Vn8Bfb4lqvmy1l7uadkG4gVhBE3yIF8nFON9yeAguTtHoOOEk8UnBXExQgojPzjTDrcp+RmdrupvQFVjVcp1qkqgD++MhI5dSo1DMgaTvleUX/6ddB65HKjjns0Xj/SjpGP00ZaPeH6lqGi+yqEu2xHq4GrSDoBupTxBxpJ6jNuaLeSyyWP/1fm6/LBO5Qb4an6PYQ6oVVxFJ/D4jMMG0WsxHjLuqDGX0cYTgZTYPVq8DgnIgfSI2DDB5uBoQFKwTHGeiI0NkEZRRtDTngySbBrCA9pKbDmuwrhSHPkopj6eE+b/qcgIKvuaILhLLX1C1u7ZIOMyt0JEO+j9iTAmAw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS7PR12MB6214.namprd12.prod.outlook.com (2603:10b6:8:96::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:16:54 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 21:16:54 +0000
From: Zi Yan <ziy@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
Date: Wed, 09 Dec 2026 16:16:52 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <B7B70271-A517-4096-BDCD-285D8FA79989@nvidia.com>
In-Reply-To: <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR05CA0061.namprd05.prod.outlook.com
 (2603:10b6:208:236::30) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS7PR12MB6214:EE_
X-MS-Office365-Filtering-Correlation-Id: e75a19e2-25d3-4abf-f031-08df5639c029
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|56012099006|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|10067099003|261028144727099003|261102123227099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	uE6Nm4WXL2Rj/YjCbRuWF3ApmOdyPrwnDXnwLsgpNJI/D9AUpjCCdsjnlVs4SvWYWPSCGnjqMP++95pB2zkHLI2ptOmYCPCyqwVZXR8P2BgPx5ytkv2JT45WtWHMgHx51Skjqx1xL64unPn15MBuyE3L1AzeYwf3r74WRy3FeJPLaiFa32YbEgeWjxeAWzUtrK0VJgdfTw16DE2S31GpL/ZOAj7tRo92HPj0qSbJWyuCR1bD/52t1DC9Ut/xPji+tLZmS+YdJzhveurJKfFXHeyZv/cb0AfK7p86K76V1jVmSMJcBIxwt3K1TXbjJZUri1pU3RrlUy25MYyrdx5ugZxPnlpHI2P0wO4LbS/ixB2F5KV/fsslCT53lmOvzJ+Y6QN7m7xUJLBzlDsxApCBs8fGnc/b8u7vi1hsmVkqHwZOumrNt0yjatUOtVZ0K0VJFGXQO3rLuCRb2u8qeJrQiVOR+x+DiGvqNXYYBLEMw3At0Myp25ZFKSZ6NI8uEO7M8m9zCIJVp577R03UJwwapl/3iiDXefc6DJxBLj0A9p6FI4J8Z5fWc1hw15Ydp74QMTSswz6mijiss0rE7EuOnFVZPIdsBhhPwrlPeD3mDSPzBcjVH79TEB/OgH9RSy/NQZ4NKAFJlhLeca4X69aBCIGzL/kCAKYxse1lAeqFbGI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(56012099006)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003)(261028144727099003)(261102123227099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ETSXQCKuYwusUojkZqS5/UQE1dIhX1mWNFM98iayBLEuHPTy0GPd0cBK7jlL?=
 =?us-ascii?Q?/616l333irfL5kcRrhZCP9BW70n1O348mm9Po2gDR/BIFU1VkUhdVjHCs7rH?=
 =?us-ascii?Q?cyiJR0zPjErisJWkwF4Z6j5nFdQilgSAQ4aEEUykiB/V2MfQ+wvm5/ENpa7/?=
 =?us-ascii?Q?BQIxwgae9xhc2M+BiAaPXlQTHU8TVByRRcsgQOekQN6rspRhFRiB3zY39ALe?=
 =?us-ascii?Q?XdQGlk7H++hoPJGnuSnmNnvKa4GX78ONpId/cOCrsYWoqkZwKSlGRJ/ucdQM?=
 =?us-ascii?Q?Idel7GDjEK0STIAE7nP2Xf5Wylkq2hDOH/d08vyCq9sEPXvfWnY7POGIoQ9L?=
 =?us-ascii?Q?YBRyBl1dI28KMEibWqIT0nLF9J3ywqqCsjtZBsHoDp5kAcBc5UnjSNTOPX5J?=
 =?us-ascii?Q?oph6CHKyNPjEHzasArXBOIHeSBNuXRxj163lsft3gZrLtanLf2XviOkBip0Q?=
 =?us-ascii?Q?//gLbdJSU5ls7XVo5C1yCZqlEhq1XpsjsRzfdCLnFKE1sigENIG/YJfVwo95?=
 =?us-ascii?Q?aSoV9o/ZvoP1/5j1SkUtPC3eJX0T4zwODGqS0S6zyE52TxTwXEtXQFaB8SGL?=
 =?us-ascii?Q?5jiLoEigLkReEANYFBwnWtsImMZRvnrg61GJtggQuodf6XEYm/ax0uJHDrcF?=
 =?us-ascii?Q?X5tVkSb/upp+Vnnxv0pjLkzLzjbe9P+aEly3BHsi2D32QufBe3bNaW0vEedt?=
 =?us-ascii?Q?E27i3VckaOJwD2PjjtxGAhU2aqZPkF5Ik9MiWwPE5IMnmf8CYWO8FA6CEO4g?=
 =?us-ascii?Q?XXo9qfWB09jfk1SSMUZ1E9byxxNgAo3ahM0A9rQoewPC29S2Ats8/zCUyWmy?=
 =?us-ascii?Q?gWERsJpx7Q3V7KW4yRVTXAu84VaALGv2G1ooiYvDKWMZu2WD6ho3ojSRTy27?=
 =?us-ascii?Q?M8jeMim2HQ36ZquSo8aRyFI8FvIQIssoSSwnRq9j9mVP3QyNsRBpg3iDwBru?=
 =?us-ascii?Q?uwzf994XJ4+AWjgmTOf3ttcIbJlCpDJex4QvwDvqadKSWH+U2lxDexx8n24i?=
 =?us-ascii?Q?8drQOaIDk1+7fVxoNWAQe7hWQOwo4JXz8ijSVh9OKuout+I+FmACqUtIIv2X?=
 =?us-ascii?Q?pFxmPeutHcTXIKSEl6cVnPidcqcIWGBtdUbgTe2k97XXNlYi7UNFnlmwNkdJ?=
 =?us-ascii?Q?y+XfJushV+AwuThpwwclVA2Uy3wqN3c2mGOPx9BRoKRtpmyJJ2q+8uhj2u/7?=
 =?us-ascii?Q?6mHL6TlSheETP6p5dUip9nhp2fGPsQof1AoOonC/9pCj9VeakDYuwmOXqRFy?=
 =?us-ascii?Q?TDb8vyRy3nH/78KjvTU8LwqQojhmkcBqZf+9qSrgEdPk6bOAP2y+2Zwukv+e?=
 =?us-ascii?Q?XitXc9XS0dq0L5pQnLcWXF9mXHnsevtHSc99lCXG1G6WqX1SZZwMV2feqFQN?=
 =?us-ascii?Q?lVwwnBQDVmQtoRv0qs3yJi/+v9zQjqAt6mx3s9/ze5TTvjgEgcG6qx1OOh9S?=
 =?us-ascii?Q?jS8cTM8xcPjv8wEy3ul/e12ojkZvSWHZj6adZtcTRePppLFvi2J1fGDGc43y?=
 =?us-ascii?Q?z47HrXXUvHubGrcniK9yam6aBcEWbs6SPDTsFCT+trO+ytVk/a0A9DRG61wV?=
 =?us-ascii?Q?Cb2SKJlf3ddPvtj+VjeSfNCB1UcmBM5kATazkwYYrvwI4wrFIlzmoT37CjhD?=
 =?us-ascii?Q?udIT9lbu35HTTR/OH6HXsnzffW5c34l0xNDvjLxHIMJTzHHl9acLU5DysX2g?=
 =?us-ascii?Q?5PrmhclWs256GwB7S2/UR690TPt2VFsPZjbN66+YP3jwBK7V?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e75a19e2-25d3-4abf-f031-08df5639c029
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:16:54.7925
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tnmsPgyrHdqtUQxZfKrOSyPFoFMRJ9OoNkwkH5ryI6kQBqcOVsdFnHTMsWSDPYps
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6214
X-Rspamd-Queue-Id: 211B74000E
X-Stat-Signature: k3ysam7q8czyhjyb5zazpm7y1fqisu55
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796851022-234948
X-HE-Meta: U2FsdGVkX186rEI8Apr+6LX9ROwXcLcOrRY1h5zr2vSrGEDR/qHuNuaM91+atos41ndFWDQyOeqhhibWWaGRLJmMbcdRpWv+4jCUAS0LmH0H+Lf1coKEDnW4E6ZXp+b6w7H0lc4GmHRHZFq9bE91c7T4Je3TxU89p9Oh7JH+b5lb2wyrf80me1XE9cxWYKOeCJC5RuYVwh8W4DfcLvsNxWt9EE/6a7HH+Q0r+kFyjbrkyQlf+WCN4LWgew6lyCKCxHjiQSSJDjKyh+j9HKgib+/CwNXk1bFVCarN2FOI65Qwhk4hkeKrwFwfSiVzhirmYtl88dMVdwTGM15nZQALR8x0HEGMBwr+vOYuX5Z6wDanAchM8g2EKdSjfJViPoB4YURnaD+f0rWWUA4Y3tMpTv+Q0saSAX6VC6+6YqpR8DSUrbcZtQq0hV42N8f0Y2K2AzHLDhmjpTZ6C+sk7p6FCTob36gYOdbFV9XZATySr6rne9El1SyjstvqeMLSx1t2In5EOLE8j+NLtFNMSnYo5fvhg4DkAowKCzm85AILzVIJ9VfVa+BcV7lFVbF92g9zczFjmE5Antt9wHM+VL1uA9BNFvmdlR10A2hJ4NPgj7LINe02LYb6n+cONfsjakyN+vVurIfqQ9QnZoMOtyYVM1J8cZaKBpsWKaEO8x4jvt1GMKP+KNYYWdVo9go0gvZZ4kKYoaRyAzUvQju6kgiTPsBhDsS8mEGbmnQPX6wS/T5FLKA9ILtBfuEj8QqUum4Jl1JgTyMBTd57mpEo6wYjraG/yTL3zfjSNTPG0gU4rDqg0ifztUhZFvTek20hbo9sbg1ywXhXC9b3Z9q6lDQTZDvc5HSYgWbyxCLWxsLV9Aw9QtiL/UtYuRhs6aAc/8LVjbFk+5mp7vmgTAY2qqVj9R5Hf7jRvbFiMbtjx7yReLTTr4oaY6OY49AdAbCyDxGQ9fDs7V/i0dLE5mxP+k4
 odh8cW73
 oeP7LzOAw3WW0y/aX0gVEV73DQyFmbNyyYI6iWs0Ad2jkuP0uWOPVa7kz2GKFETiKob8PaEsjE0sk7aaL2/KXtzm382pYq0lYSABua4DWAXn8hj2plTIeXsgbkmgRlO3kgakkjrJae+eSGByywTkY4UxMj4GHjqJs6oNCFVyz/wRxtrykAGklU/hfCEXKlHj9d5/YwMh/kaNr9Vmv4FFXiS8vcyzZFgGkriq55y3IP46WN8+QmCH7QgmsIyc/qulv0QuZXXHcmLXzdbppTboO2MGt2egAuuGEwrGg2U9HwZ9WN+JsMSVfHopWDz0Bv1AID0oy5sOdAR76RQ/C+bBdWIsu3H/+mzh7gmPAp87V7qsHpKwu3dqO4WZGZFttdBbTUig+lwIgMxTGvb77ql37dXBmi4b7IF6vs3yd33Gv2VaDehSzsF50NaSr2pXv/HH0j4o0m1WTH9NjGJpqT9mtpQ0XlhmwTo57kAPIqLYXXGCL8CIznIirS4h13vUX7TeWi2bVSrGHrAL/roWa1LBwJKM6tvYxxWanYhqwZJ1JXJNvgXv7KetMyIVoTP5ey4kP4l2FRCN+LdNCss4rdazRcgRDU11y5gxOzQf+HWGoANpiOSnH2fmSJkLZhfhThw9+lsYGkQRKeTFsxAB/AF8hOx5X/ricGRhXIFAzqs9jmTcbVnMzx0azP2HqYfzQdqloDSDQdQIgK9HK7FAyEtuDA3pDe1lUGat1fqNVwuwuy9u2rjZ1Pm+XFTUGqtauAeezmhktSU8VYQWi8a/3no627RIbew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9 Dec 2026, at 15:20, David Hildenbrand (Arm) wrote:

> When we hand out a refcounted page from the page allocator, we can get
> speculative references as soon as we set the refcount to 1
> ("unfrozen").
>
> Users like GUP-fast expect the page to be fully initialized at that
> point. For example, they assume that a compound page is fully
> set up (especially _pincount initialized and can be modified).
>
> However, set_page_refcounted() uses a plain atomic_set(). Consequently,=

> on weakly-ordered architectures, we can get a speculative reference on
> a page before initialization finished; for example, GUP-fast can then
> corrupt the _pincount, or leak references on large folios.

Good to know this. After discussing with LLMs, I will add one more
preparation patch to my PG_folio series to change folio allocation code
to allocate a frozen page, page_rmappable_folio(), then unfreeze the
folio to make the folio public. Otherwise, PG_folio, set in
page_rmappable_folio(), will change a refcounted page to a refcounted fol=
io.
That is probably also good for moving folio field initialization from
prep_compound_page() to page_rmappable_folio() in the future.

>
> Let's fix it by using page_ref_unfreeze(), which uses atomic_set_releas=
e(),
> just like we do when unfreezing frozen folios.
>
> We'll now trigger the page_ref_unfreeze tracepoint instead of the
> page_ref_set tracepoint.
>
> The release is free on x86 and costs a store-release instead of a plain=

> store on arm64. Even when setting the refcount of many pages, for examp=
le,
> in alloc_contig_range(), this should not be relevant. If it ever is, we=

> can optimize in set_pages_refcounted().
>
> This has low urgency, as the race window is tiny. CC stable, as hitting=

> it is rather unpleasant.
>
> Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()=

> to callers of prep_new_page()"), the page allocator set the refcount ev=
en
> before prep_compound_page(), so kernels without that commit require a
> different fix.
>
> Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin co=
unts for huge pages")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/internal.h | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)

LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

>
> diff --git a/mm/internal.h b/mm/internal.h
> index b8b16ec8fa0a7..db4c7aff2e365 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -691,13 +691,16 @@ static inline bool folio_evictable(struct folio *=
folio)
>
>  /*
>   * Turn a non-refcounted page (->_refcount =3D=3D 0) into refcounted w=
ith
> - * a count of one.
> + * a count of one. Fully initialize the page before this call.
>   */
>  static inline void set_page_refcounted(struct page *page)
>  {
>  	VM_BUG_ON_PAGE(PageTail(page), page);
> -	VM_BUG_ON_PAGE(page_ref_count(page), page);
> -	set_page_count(page, 1);
> +	/*
> +	 * Speculative references (e.g., GUP-fast) must observe a fully
> +	 * initialized page once they observe the refcount.
> +	 */
> +	page_ref_unfreeze(page, 1);
>  }
>
>  static inline void set_pages_refcounted(struct page *page, unsigned lo=
ng nr_pages)
>
> -- =

> 2.56.1


Best Regards,
Yan, Zi

