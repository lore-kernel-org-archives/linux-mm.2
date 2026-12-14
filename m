Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 380D4606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i08udLPM
Received: by kanga.kvack.org (Postfix)
	id 48A926B00EF; Mon, 14 Dec 2026 12:32:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 435346B05B1; Mon, 14 Dec 2026 12:32:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2FD026B05B4; Mon, 14 Dec 2026 12:32:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C8C836B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:32:28 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D765E120470
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:32:27 +0000 (UTC)
X-FDA: 85543282734.01.7D78AC9
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011016.outbound.protection.outlook.com [40.107.208.16])
	by imf28.hostedemail.com (Postfix) with ESMTP id 0D33EC000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:32:24 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=i08udLPM;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf28.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.16 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797269545;
	b=PPNFjXH8TBAvGHwUqf27tz2A0+PKTvCo7xzZPT12zClRpl1VbbFp92QpcbqpVQGaU+v5V5
	E3yBtHm+poC+24a79RR3nChwsiw8a0MHVUYwb5+Kq2BEzr/4fwtUOwUqP0Pr/eWiwXbRQN
	lsXj4hPhT8wVfoAtWARbiXRh0pysvBE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797269545;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P2dTisH3cxETH5cXktEGIBDKfSjleIYA6m8jOcI8bdU=;
	b=XetEiU3QJ7dfn7dF0E1sUYsUIfrYGHuTXdiZNxwUHu5qpXYKZCrXQDz6uE3dgv0mS4kNgL
	U9g7Urb3cBmVIfVSKJE9wYQ9RJ7psXFwXW6tgtTg1P9DrpleCT5b4iLywpIfZNSlTi4grf
	geI8gJR8CK+pGwPEVFcukzrg1+L7su8=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=i08udLPM;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf28.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.16 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K4FmUqKHkMuW8z4MCtJy0rAB672/0QhmlHXCtJvl7ptGmtcyO+p+aWwOx9G3mj0+GAG1y8WG6ep7AfXsrwcsZxUZub3iBJdoGaAbTpWv5fMsATwsVRbc6q8//8uE4FWqC5gE/fEfxdn5lCKakARlM70WZEXh5GmjlyjyS3S1CGJifrRWxPAknA9U+kiZjZ3xb7Cmw4ragjC/y3oBj1sRFpXPPwwfF8gxiDLGgyUKZXHsmI0xTpa8FTnj1naUfXAL+bd2WEI5weoThP2LyHjuo38Y5af54L7JUiciH/MaNSVGHU7Z1tkPKiNC9Gb7Cw3IvrOMKfgQNT9d3KDRve77/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P2dTisH3cxETH5cXktEGIBDKfSjleIYA6m8jOcI8bdU=;
 b=KUVOheYBekEoaDkr4sLdRbKWl/wVLRQng36rSkgOtnpprgKDYG2U4aCWoU2A1fCN9PTcN9PRnJdCWJLkQm2RP/BN9W9V1zDrTPbbw2nk5tsqm7LwSiw01K/a/2+WGweGLuyT/yFMn21VYf0oSxRemN9IYXTTXW11u1Zkpp1LJeylNBMaBSusNThtyhv/iCO1p+Kve5KcSqDGkkU+wPDOc4heOMJ+QP2dGaOElrbl5jd19gF/uYlYfbpXk7X5POsB5pwB31p4h/DBU03Evr2Jf6onX8UAm5X0dPJvCWkRuuA4Fxf/yQaFt5iLoIoTn4pPEYLw2yUGxmwzie616VmtTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P2dTisH3cxETH5cXktEGIBDKfSjleIYA6m8jOcI8bdU=;
 b=i08udLPM9mtTIQ1388XyukFU/XfDRTSS+6mmkxklyI4RKDzMKJViXXpHl6oc17OOI080H4Yfg1GXuyID7/Fr07mXTAfYC8GE/yI3isoNNALRPeccBNJqHbZyn+SlXztPb9rgJSaAwALrxYwhmwQcWR32JEV2/rOZQlKBuxp4HbDUGHfcwVLEbCKWByalnpuZWp5V853rVSKpmZUkd4mHOxGg8yRVvSNlGMSSs58ZJK9XKHOFfJQbHus3me75XR75BfkgDKDzhFJCsg3xuR6G66AbOfVm2Jo/A3gQ4JWQBDKXaHBB8K92H9CX50E22p1aXHUaitKIjjHVJFrg6A0unA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH8PR12MB6770.namprd12.prod.outlook.com (2603:10b6:510:1c5::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 17:32:14 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 17:32:12 +0000
From: Zi Yan <ziy@nvidia.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, david@kernel.org,
 chrisl@kernel.org, kasong@tencent.com, ljs@kernel.org, linux-mm@kvack.org,
 chenhuacai@kernel.org, ying.huang@linux.alibaba.com,
 Baoquan He <baoquan.he@linux.dev>, willy@infradead.org,
 youngjun.park@lge.com, hannes@cmpxchg.org, riel@surriel.com,
 shakeel.butt@linux.dev, alex@ghiti.fr, kas@kernel.org, baohua@kernel.org,
 dev.jain@arm.com, baolin.wang@linux.alibaba.com,
 Nico Pache <nico.pache@linux.dev>, "Liam R . Howlett" <liam@infradead.org>,
 ryan.roberts@arm.com, Vlastimil Babka <vbabka@kernel.org>,
 lance.yang@linux.dev, linux-kernel@vger.kernel.org, nphamcs@gmail.com,
 shikemeng@huaweicloud.com, yosry@kernel.org, qi.zheng@linux.dev,
 luizcap@redhat.com, kernel-team@meta.com
Subject: Re: [PATCH v9 00/32] mm: PMD-level swap entries for anonymous THPs
Date: Mon, 14 Dec 2026 12:32:08 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <312F6FC9-E9D7-4093-9751-8B094FACEB34@nvidia.com>
In-Reply-To: <20261214172425.3716147-1-usama.arif@linux.dev>
References: <20261214172425.3716147-1-usama.arif@linux.dev>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR18CA0015.namprd18.prod.outlook.com
 (2603:10b6:208:23c::20) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH8PR12MB6770:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b507725-d841-42f6-6413-08df5a082fbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	FE9u5S+bUwgfj8u6jj5HEPbQM5Q9fHPVWwL42d+UNgXtiwBCDF6MyEf4Ls98+YF0T515Sd5qfXz4/XjbBBNHXMzbAJUximyJkhqKgQpVWjBdk+9ec2P+uEvblbOQ3Xnmd2s8ly7egkTEtTnw4gKTKMUNSIKjiYkItZgW07TVq+KkdKaHxBAl9hTEVoS6XmHBCKqubXZ4r9MlXqncDjS/m7Koe+D049fgV8OaCeRmK607fhJyHIzc63quODyOYq8XLMy6a8aH9Mr0jCBKfDH1PhG9nVFRNx8Iw0qtLntlkAR1Dg+53OeCIZnVvbIwzvMYf74s/9IKlnaPBwb1GPXkLYjkWF3tcNtUYAky0lTd8YuB/Go2tCcAl8WQ8iVbha45i9Ls/EYmsJestx6Mxl11sIDfn7+KFeWGD9mi5jSAMMqO2rIIP5zuWFqu4+rft5/1FM0w6L4Or09MK5npA3zp17yqRRqf5sQvOk6+Dkex/66jvHYC/dE3O7Hv+pgA8YcSrLY9Tez21tWGo2Bs8ry1R9o9pXeC8JT+MQzIBBjH5g/aoBWzgCIVbDbjHMZX+gT4EZz5wfZMmepFV4Bl6kGWZYRtpEqe6popiwdFSK1s/IvZmEnQjIoqGuGSxE6YYvva0e+1RVNK/kOUNAEGWPwYHVJzCzpbfUP0nVrlI2qqi10=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?L8+N0+PULAh/XDL638x1hik2Rs7E7Be1Slztxf1y/nfPjTP6IKC55fg3syJh?=
 =?us-ascii?Q?XcP5sq8iNNkBiPBA5p4ljq3UCk0ZP9nXaRflVX61MgtawwatmGSmUx5b340Q?=
 =?us-ascii?Q?DNYUKMTwkanJCezm8SVRegd3PzFtXhkRqynE7E6IJl4n1sbsN3o7/Cqqxsvu?=
 =?us-ascii?Q?BhiplSk/0ovenWvoJRxIn5YgLhZyqIVhVGER/utjGI2YLbg39WXMrVIhgyzK?=
 =?us-ascii?Q?ApeZTFV466l8KzpzE6exKxWA1QV9nWhoB9QDnBR7sroemQAxT0LiVKFE+b2I?=
 =?us-ascii?Q?Ob7UBHDg6DllDluRwT6s5yXsBvv130ZE8O+uHenez06c+ZYG5ZR8CxoDrQgJ?=
 =?us-ascii?Q?Ht8TLUlCIgUCrmD/J/P4PA2ffpCJ1VrJ+Sa3l1BUbvjuPATBWkOMcizeJzfm?=
 =?us-ascii?Q?ACM60TkAfsc5VTg/XiJ67nlYrZ5eiwGhitpCSTx8pESzt+nZ7Yw4GafNRkM9?=
 =?us-ascii?Q?rxpO70MiPHEMLrMMsXtsrMi2E53TQKICACR9Dq4KwNkfYpPIUqoJ4odGiKMb?=
 =?us-ascii?Q?64mERlK2T1CSzIgiWi3f6ph8j9JVuBzrodkGN7ZD+pt0XCBEIVJSH/2KE8GC?=
 =?us-ascii?Q?T5zYsInx33odTdoj9EzPVtPjMBoIcY6DftAKJEdwOUpyKlKCjLGeVdv2HNKb?=
 =?us-ascii?Q?UUkIr/gaDAe4UALi2YKR3TQVcUOJQT99POcqmscp57TwLrANI6JDBXwYP/IU?=
 =?us-ascii?Q?GURWWjGHJpYXSc8P3CswEYVg523U7c1Bhz3cb0M+Da5YL5ImQeTDSWz/1QU2?=
 =?us-ascii?Q?Hi2c+GDrnLFi/4SvBINTl6iXnbPcc2c9DppfDtXNetKOAzrissi/uo+eT1Wk?=
 =?us-ascii?Q?s2OWjbm/+59CqfErosAoVdNu0HuW7XPsAmUZDOjx035mHwHwCum3LIWFXb1i?=
 =?us-ascii?Q?FIJa2JCQi9bTjoxzDdByR+/qvOU2tGQW5YeDSgT78XOydqTOPFJXuEGtf9Vn?=
 =?us-ascii?Q?jXm4OiVrmQqB4GRq6XNw4ZaQLGq67W47yhTsD4rz1eHW9PDGc/4QQiX3HWX9?=
 =?us-ascii?Q?zTuj89KC0vNvoowBvbr1hv5tq9DII7JP8H7FvuhWUYwQDJ1B8Vy1/5vo70OO?=
 =?us-ascii?Q?fEbn9bRRz05ykz6zlvSkfWG8NCMJX8iaTyv5dE16obsPu186TTGhf41NlhX8?=
 =?us-ascii?Q?3+nFe2ynN0T1QpC/CWBGrIdFwAxE2zJk4ROsZNbW2j55DxjlCZoHJ2pufd/Q?=
 =?us-ascii?Q?l5TTkINpUxi0qkI9NrevA3+JHAWEOG3K0F00g9TWKfAdPcCj6Gn9LI6QCsg5?=
 =?us-ascii?Q?1vLobtlNNXr+23LVkOIBmyGWsPWLc/v5RIFfpqowkzaY2bHj99IkgKKCJMn+?=
 =?us-ascii?Q?wzBnyU3LeFFtvKXGfMXR2xqoMZv3ah+15PzyQ2avijJLXN75BqgIob8CxVV+?=
 =?us-ascii?Q?ecXDMrBqUzUUB64Wr9DvXEqHwkTPkmBTvdLkVbiK3JI+w8/z931cg3nChNp1?=
 =?us-ascii?Q?wKjtkrhbRDcUGTvzvDjzJImblne9MwL5hDU8fqiha7DTqsC02c+WA1uOBDjT?=
 =?us-ascii?Q?01Ln3h48cbNwWjU3V+Hp9HYnQobZnarHH5HRkCmB3CVSKNTgHPSQOttqQC/v?=
 =?us-ascii?Q?WBc3kL9dgyaFpMTkPxNXr9mdNWCXeo/u1WxSyYEbq7vJefTmv9tU07K/cz1o?=
 =?us-ascii?Q?QXOvbLz4jyVmer4tCLPEkL13C2vYgSgZ/uPLzo9YrnQl1F4gPWW6WTXSbvhP?=
 =?us-ascii?Q?qv/t9KJt4dfO3OLx60C7532atuqII6Ado7wa5uPb7JMP0tPj?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b507725-d841-42f6-6413-08df5a082fbe
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:32:11.9686
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LUC38aXF9oCi2ZB+0c6gXD9Xf9a4/elRC6WvzHTl/Z5rxTvn2Q9Ma6zApWXy/ljN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6770
X-Stat-Signature: csmom8du6yjaka858ebhbuoamzwbbnpm
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0D33EC000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797269544-680486
X-HE-Meta: U2FsdGVkX18FGo8fDVNY7Iedl8Ob3JJEtTyYoUm6Pcly37hl8JR77YLI1pwABewpJPC/As7NM07nXNOVjHRnYyC9A2ytw8WdJ7oK73zVY5qigDZ/4Acq+c/GzRnEbYNmiPfaY2S9yet6iJVbgqHxw7nuiNXttd6dEDXwphJ8pEprQ0gw8BUFxkP8viLIedEWZhqZvaGuWaIqsRQkhIhMjwGbbaDv/B7HY6Msq+vXEmpCfmsIYg+W9zQu3AllsFaqYp02tYD2H8asW+18zhBQwX0aRRmGTRDZxIsC99UqZEe1Ba5gZnmqw0CS99G/iadsmARUo5IUGcZ2xJ2z77J4TChaXEjaSdaQBajPETLzWQ+FUXFWVUty/ODHSAHbzTeEfVtGtzNu8zF3W5Fgn0azTUYyKZWTkF2USUHV2jg2k4e8CBPcnjrFI9COVQo5/5mNPxPyJJqCscnlpWNmGcjeADoolEHrO8GtdCHT/6lHcP4ekrT0V7l3z40GB23OazNvNCCJ/0CbpJ0Ab6sLQ5asffFOObYKuBriR5stk4tF/oQ7/mUo4saAn877rWIo4U1Uf0zeqgmYhBbygGB/w9SsqdV9y8ub8lYHKDygPcnWdAkaccOInR5eM2Gdd1Yia/R+BXpLxaFeJZtuHeJflwhn8N6UJj9yRu8Yl6XpAqlvGEXUho9N1MaYnKqb38q2TPD28v2i8of1NKeZdOzDEUdg4KCtHOcqTn5rIy9mX+KBwer6fV/WjqjUOXalxPo11dGbM8dtgeSRVuzHUf6Fy0ydoPhBrOjSRTz2NdO8SSXmeiAkNpId74THVKqLKmJYV949B8WIBs3x7wgYP71rc2iuYnPPAYlrFr8n8jK5WrsIpWaaCshe9AVQ00dmTZS784DJRBEtTJc7Mp/PVIPm+tFO1lkWhOV5jt1D0SoEpYY6JTT9fXx/vU4GurGpkcNHpN/pV2nHND8Ahofdr7j+epi
 7ySRuIga
 /CHdmGv5Orw9IY6+buzc2eDTta+8jKdbSFl7I7k8Br4JWIAZ7otsa+cckaAKCPVWye7nQ35Jvm20rnocdDw4zi8rfwoV3KOvwrNlRBIvYNEw/tQOIYFItRtL9L8Pb0p/oo68Vqaj26gvML3hu/4I5B4R3tYWkg0JroXeF0Val9RUVPmyjywxq6ow7pw50wtX4D9+dykmyKGY/JPPsKazt8vTI7c9LmaDFyUarIUf8VCXzGvxk2rQC0uN9u/Sbkxlra7Duv/AyehRexWQK347jgXIX5Ed4HIXUMS/BV3J5ZKqx7nbvdtuWJxyia2gSi4of0Sk1THoqaGFTzQAVs0NN2/wJzNvI9TeVxReGrusP0MV6Hn2tzexc69eZmGHu75OX0xBTvdkv5ls7oS+PLhT4k/08CfsLAqC8yVRFQYS+RNFwrHUfg0AFweikuoQ3iS4R4zVaz5Gtp+Uv1foPo8zAm3NXB+z9mzyFBJ/zk9KwEGFhNravf0kY7kDIjZOoeISGt0oncRZbRnhUfdfIM5ZONHj8UlRmqqHiejH7KXRxAZtQJrVkyRqlARjJrg8rsONaLw0m6hYMPCMHAjtm88n+4OpjDH6EnfnBWNVg9jmUQR6gYJE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14 Dec 2026, at 12:24, Usama Arif wrote:

> On Thu,  5 Nov 2026 10:38:44 -0800 Usama Arif <usama.arif@linux.dev> wrote:
>
>> When reclaim swaps out a PMD-mapped anonymous THP today, the PMD is
>> split into HPAGE_PMD_NR PTE-level swap entries via TTU_SPLIT_HUGE_PMD
>> before unmap. This series introduces a PMD-level swap entry so the
>> huge mapping can survive the swap round-trip and do_huge_pmd_swap_page()
>> can restore the PMD mapping directly on swap-in, without waiting for
>> khugepaged to collapse the range later.
>>
>
> Hello!
>
> The fixes from this series are now merged in the respective trees.
>
> Are there any objections to me rebasing and sending this series next week
> (with sashiko feedback addressed) when the merge window opens?
>
> I know we have been in firefighting mode with all the bug fixes but I do
> hope we can target this for next release.
>

Sounds good to me. Thank you for working on this.

I will be out from 18th until next year, so my response will be slow.

Best Regards,
Yan, Zi

