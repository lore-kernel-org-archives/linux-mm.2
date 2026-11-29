Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02BA4606A682
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 22:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VqTqZj6c
Received: by kanga.kvack.org (Postfix)
	id ADE206B05B0; Sun, 29 Nov 2026 17:05:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A67D16B05B1; Sun, 29 Nov 2026 17:05:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E2066B05B2; Sun, 29 Nov 2026 17:05:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4F19D6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:05:13 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9F66180918
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:05:12 +0000 (UTC)
X-FDA: 85489538064.19.904B1B6
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013067.outbound.protection.outlook.com [40.93.196.67])
	by imf05.hostedemail.com (Postfix) with ESMTP id B48D7100007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:05:09 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=VqTqZj6c;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf05.hostedemail.com: domain of ynorov@nvidia.com designates 40.93.196.67 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795989910;
	b=eaj3TgRO/uT85Zo9uvWTt0MtqQQEvmIs5eISmsp9pay1I0BVwLIJrtSdhPkLNpZWost+F2
	zocC7rK6FxaY8YZSwdTuilw794DLZEMF3EtcVDKxngDGDoBvrZ2fZYvQjIaAMQACC8382X
	d/QhxkPIdc1R6tI3uR/nVv1n0ErJUIM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795989910;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IzwngvWf9wzwD4ZWfeXVELVLQmm60Hh0gzLlcDOT1mg=;
	b=o0Pn5bTagns8NYSzpDE+pVCEPj4bK/LCjo4KdBLzr7uTwR4VdzeetZEuUMAi5iv6mfTHQc
	MENaqtDEgNYKSDbHweMW+4KWGRXzmLp4rNtPemaz5VMOFSe+iVOYoXykfnc5e5Wxjk8U+K
	yeIL4axhgQFguLJxPUe8Hr/zBYXc0Zo=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=VqTqZj6c;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf05.hostedemail.com: domain of ynorov@nvidia.com designates 40.93.196.67 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wGn0kf7S6Vzj6mHxMx462cl5oLcpEgSQoH+JNR0A7r+gCVy5kF+ImIeao9mPESa5fhCI65MkcB8lcxLNKfgRzdL1VqrIIUQ7/HLqKQapKF+aq4vQWWHhGWsVcJPcOja6482UUgMuREwwH5/7U2S5ltK4FFLw//JLNtueT0PuJeg9FqCS9E2X2wXCHtHaXuoF+AIKCXmaC4UcpQLtXAAj5UCdqvgJWeEEuWILnzKpmCZEU8/nMl47h96PaXDjSdUXLSwDcc2nm2jkQZiKGnQyZMmim8P0CvfqQy+fBXJxYe6+Bfve/6haitJaIno9uPQ7U42Xnt6+ZQ2COM0D23Y86g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IzwngvWf9wzwD4ZWfeXVELVLQmm60Hh0gzLlcDOT1mg=;
 b=nl4dviGo6eYvamxIwUKsN26Yup22WDGhJvUdHZo1Qm2BRMrW1y+Kc/wEdSFVa/QRRkL7PNNKnhMYwYXjuRTPUvSZ9TKg4f90eQ3MfnRjssA49U/kG4i3o4RjzblBq2nAf7d4kR7SRWHac+x3oQyUxvOHdp1g57i2BzGbc2sSnzQNHiKk0GBMA1uyZcO9qAM6jtD1vqlPW6ptW6IHz/YtSeSBOoHQhfV9cK3dgvFtyBqYbw9uLneMWeRPbA7IOeabytSDF74LwmC9cWhdqCilu6AiXU2a2zfMjIbZz5mls5g6A6a2zWUO/X/zmhkXPg3v6huZyJqyuLPTKrIkCzNJUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IzwngvWf9wzwD4ZWfeXVELVLQmm60Hh0gzLlcDOT1mg=;
 b=VqTqZj6cpHZy2h8z+2+4MraZXK1fgp+RW2oVe2oYjhM8vumtaWUlnddNPpLjvbkuK99+n1l5IPeGufM/orE3HpQ4qyBwcg/RxjBlAvLFc14NfzsYTggpF9DzQIhvcXvdHVhLK3lwwyLNFOIhpK6M58pFNUim+eiG1K1KpY3Pckq3t4c3BAnONjINJqEto1XV8LgOTSZgZ+1RvNGYNjVb5uhOL2p4AEyibJIFnS46qZpqg3m6kXL61jL5PqNBh08PXT5G7p9KMQUu8pC/NuL37ClYgw1DUGRe8c3zBA6hnpwCGh2iuYqXWG81x0/tFYBjbfs3Z9w9AqYTz6lhbJuM5w==
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by IA4PR12MB9762.namprd12.prod.outlook.com (2603:10b6:208:5d3::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 22:05:04 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 22:05:04 +0000
Date: Sun, 29 Nov 2026 17:05:02 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	David Hildenbrand <david@kernel.org>,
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
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <awyhjqBjtnHdsNby@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
X-ClientProxiedBy: BN9PR03CA0704.namprd03.prod.outlook.com
 (2603:10b6:408:ef::19) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|IA4PR12MB9762:EE_
X-MS-Office365-Filtering-Correlation-Id: 72a6f761-982c-48a5-ef3f-08df4e64d244
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022113327099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	+bOUlBI34sL+gfb04gHWdKa5V23ZINU14pLWWFn004yCkFHedpxfCl/JhquocE/JplfQGV512c1fNrti9OiPf9kefEA8bCy71B7+FBgJmTInwuU9Eb9CMdmLIDhSRCVn143UbtOZRaLCsDrU1gQE+LcpJw1IsySwTfTnkCAJMwEZ4KU15YEfncKuGb1hJgtTdtC9iHmjjnhdpAPRE4Az1mqPnRVd4JKjvivzysSroNxzrj4sshn6hPnbIrFd+rSbnK0kyWaU1clfHgpCdRNPVyK/HWiMJ1cXs1pyPcwBqAFmii22rHQgQLVNn8S0gQmusxK+xbXDLiU7u9A2fQD/hAolD+TEbxF8EpQecW6XGC0zlbcGuWFyEvavDG9EqySLNXGzmCp5AZc/lMU68Xle55GN7HdeEuabyg2h16buU1tkVa6+NGADeZENNac/gkJgRB/dXuvS0b74pndET3mhTXBYBTRo3pFBKgXdvLf40YywpCIsRrveEBjXRyG2caNMz5k8UdYaPHk4xfnd7yGC6Jb8mLtyYCABZaU+NOiEvN4D3UozkTRSOxNqE0BjhqpEC8QR34C5i+i7skY60aSbNTR/0gDywb+GgnWR6dhFrsTrmOCgqQlZUWxkjclZxCZXR8csfooET+JoeXnT7DYem/Rxs4U7hDNjcayDWRQa4HA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xiGwWY/MBoFPZaRGEjiAtZlKRmMMCo52emY/T4YCKcm5lpn42AJNRnnKptUa?=
 =?us-ascii?Q?IToVHhk66/K6twGnvoqZJ/MuRSI29NXePPrUY8VHX0oH/B5J/rfCZX0YPQRO?=
 =?us-ascii?Q?adcoFYHOI0DcNh0n+pLpzT6c+PglEHr8PhRCmKoNk7nNZ0ppkLBOCfy9OV9r?=
 =?us-ascii?Q?Pwe30oWQDNYMEmw+uf6nE1Irq5ksBbPis2LUl8lMTQFJdtiWwdY/Yicuc3yh?=
 =?us-ascii?Q?cv1m/ykkQefuqrwsrjdz/QJ7stgdeuUOsKqpYyu6w5bQfHpI5dfw5wO9E4yO?=
 =?us-ascii?Q?6cFpAxUwPVi0pkcZlFVSzqoaAYWcgZYIySg5NhxXtJ1s8QlQWk9wkhdM12Ln?=
 =?us-ascii?Q?8V+gWoRxgWKgu7xdFVTlVtb1p5Npj/sluW8iOdXDoy9bfo/Gl7vuiiHSPPik?=
 =?us-ascii?Q?wg2bj2nMAVcP/OPiyUzvhpHSWRmA/IahXUyPttVtAPSWbP9Z7LEUGRXm1VaG?=
 =?us-ascii?Q?299cwjUMlnIxLWn+4uq4JgEQP8qpE69JW1yLOLEd61ZbB/BhAbtxCkmw565f?=
 =?us-ascii?Q?/Fo0H9xWsdjTxjJVStZSbqJLqar3HAfWokk7Cm5jMXQuK3kys5ewbhFuAHow?=
 =?us-ascii?Q?iUNHHiCksQLlehh803wo7g7C3jPq7bCKAXHAghfU+UVYDz9kZaH3pL/S6S19?=
 =?us-ascii?Q?sYZqFsvZH+tds1DVEm5mGTfOn6PsQm0fLQzTpOFugwTyMFoFfS8VDy5rSNET?=
 =?us-ascii?Q?VDyBy1pWp4XjrbzTWC6LqtqAjTgq63ImU+srLJ2HCjX8DN7ujMQUHjFY+/3w?=
 =?us-ascii?Q?IFTwy7yu+5iW+ZXpj5vWZXDkEl1dfN17DkmDSevYccDUi/mRdYe3EO3pnvok?=
 =?us-ascii?Q?FhfsPBumRK/Ij4X16PSn+d7jR7YsawwVB9NZX88t/8dg1x3xBI7gJJU+XFRl?=
 =?us-ascii?Q?+1pkK2SHjrv1J5ZawXysJinyUz3wboSgKoytH6QPSCcgQ0dhuvdd6aPFnN/u?=
 =?us-ascii?Q?XnvYmiDUBQAuwqc2arS5vXUCrJgSmctrSww7jrP893UfUmdcP45LPuj2fqjv?=
 =?us-ascii?Q?zkEidQ6Kky6HJZOdr1U0A/4pGcLhH7+sP3VjEqBsZ4s1Et83+F1V6uAik5qe?=
 =?us-ascii?Q?uhUl8ZNVFPF+K6nQMPZlC0vKVNCoNEy9DRz/PE5hbPxwCZl22ySai8CGMtUC?=
 =?us-ascii?Q?8NKD/xPMELJuOLTvSsEKlQsRjx1m97d9Du9Ye7GTM6qupUyJarU5YhTheMTQ?=
 =?us-ascii?Q?JbecwNLpCREr3ujJXKQTAtAfin5ybLXCSz7wJ+8fXnkc4Y9spF5+9m7OW72d?=
 =?us-ascii?Q?4QKUjKqqgLKmvOv4ULW83RbjsGAWJJkOVdV6QhV1Qw0hW1ki0wjGAP0sKDZ6?=
 =?us-ascii?Q?nV4gdvXkGS2KngXt3ExLNDKGi+CYpH35oqsmdF37y2nokDe+YAvfl2RzqD+J?=
 =?us-ascii?Q?2r9pHelmDX5C/QSNf+458tWfDh2gPX4evSSfKHrVMy0se+tIhYg/gl/Cxcqb?=
 =?us-ascii?Q?Dalu71t5XyU7y1cn2P3bJzgUwApD/cgKPsPkBig0UXiQZY+sbDg/xcdS5tL7?=
 =?us-ascii?Q?F7gAzf7DgZDM7KxUSmCcAOdulKhLAC9IE/QUrdCV9hzp/EAaTuC0oq55O7FF?=
 =?us-ascii?Q?JBU+YpPkc9UppqEu98o+GdLbVBxp/2SxYKiYryLXVG+6f4B4WWyCkkzFlDVF?=
 =?us-ascii?Q?iEttAWfZBzDIlF0PxNushYMa14Bpgs9JzKtxfaiE+vvtpMGbA7WhXGvZ8OOo?=
 =?us-ascii?Q?vs9vDyaI4xEqiUfM4Y19xUddVgmxNktw05wwMwhlEPE5jbrGHAXNgNIvegLq?=
 =?us-ascii?Q?FI+sUnwWzTjV7kOYHpyNOb4h60GsoB2gK77Pa0iQQ3r+u/ytxsfU?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72a6f761-982c-48a5-ef3f-08df4e64d244
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:05:04.4870
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jPxY+aa4FlrAftITlmbRPd1dnr7Iy+ZXN83Lh7ggMoEHMixJ+qB3KlSF2xr98OGIAPHmBEtbJDzVKWhXNOwGfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9762
X-Rspam-User:
X-Stat-Signature: 4cwimgs4izg99dtqnu3er3y3x3zrha7f
X-Rspamd-Queue-Id: B48D7100007
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795989909-360785
X-HE-Meta: U2FsdGVkX1+SasuQfVy4YZQdFHAmfDcbE02XTS63oNGboTThd0xGfUj2kGtrYTKr3wah6b5opwgbzmX28/F/6x4pnSYJCQnilpyGuOdUFh6wooLgY0f+VlB9pcekcojBrPHnMx5vfkGI2NHV3TuCrZezHmkeoyLecu+vcMjsRCe42y4Wo9G61G47T0KbRdwC0ADy6QedEf3np5xfzjfm3qlKRDq85cozHTrnsgftW7qnY9J8XuOkZ1FRXoWeEU4hxuJ6aR9Ziny4zq0mrTEYiCoJip3eTQsnwcGYSxzlD5WGcNvJ66Atl8PtYwbiMn60cDfF/V7ET5jQVL2Q3x4NIcAv6HmmI7Wa4Ed82K/B0CL6DSllbxRaBAZpbvfxbSJvDadNwoyLjKATDJhk41VF8zp0JfMjTQxdvEnpeajGEHhszM1jPeBsVE11ImtMtInGGkDFOjxtC10R1zUmHGmEya66wEWkRDh2WgNnMhQwXMpgiIOGgnyVlbWWkHR8X4xCD8MHMPKXMqA+97SlDQYD2rk229UBPrpuyEwl5lgtnH88YlV//zSA18bit/2pMehapfJkc4TCfDXV1lhcsEyAxSM4g7oNpEhIaFb518kLTDsLYA6NGOOgSNQB4V+m/cM2g0dMkvt1ufNSXKviFXc63XVVT91JqdTTgE95k+A/CMZ09CTkVQqIlHYw2GbFKkednJCWZJ+0b9S9BtXknrwybeQU+Gg3PdXC2Vkg8y+nfHkSrdI1vqrfX3hjXOlij4vRZkBXcHOWeNaB875QXki4oFNA83l8ahfvKNTTj9M3xgyAvxllt6aJunMwmoNKpapjsHUKM9mZbSvbJRGFoe9crWF+U1MnQMFX2KjcKViWOGKnLgaq9efrdPE2457G5HX8ookBXm+++YcScHHuI2gBQ94R5BPKp6AlehLNNYihUx60Upqu4chC1vwWSUcNgKrmgUkers2byuQV8MYRQnR
 al4TkieF
 OuQGcKg6AnK+mGxHIveFFJUgsjEoYfcR5ahhtu/aNMovvXxCcJVZuqew30ArZMpPmn/vmfpbfjm53i5I1mXpN2qSRm7zFl+K9r5z745weQTPybPC0+aTw8PwrrHCnir/qCuX5LwclLA5ojPWK2YoFnYzt3VF0c/p/YkesF7ZkQkezvonN59vELjzgN8oL3FnZ6BHzQ15UlAioqWfsysiERfbvlHWH7IudZYVSq3s+x0zpJie7WAJpfcrUWkv8JJ0kaA4RRYALNvHogTp+1X1zPcB/Frx6/OLNky3VlC5Hn4EvJnoROYLDRDeshUh7nyGqrhuX83nyAjDjnb06+hWvnzJTUpDnHjcUIeeYkCC6LYYMU7s5emO1zo5igAoTvZ0Lo/OZKLax54OZCA+VRzI9PZ4cyIohPz6M3x2vKIrX4XtF0UWtzL1wRrQbpfOP75qTFJ1/auUYMuw7C+8FFhsiLSnC9frplFmf5RmWBqkzMccDLjK/iJuyK//Rjx/pxFt0iFBPV7STSu0Ls49tG7rB1tV8+PHLm3CUCYL2DmZXquGBFUtF33XsLdgT1l7N6Lv2FA9BuW1SjcIsFm1Fve9stzXASqTo2H+d+XMFlH299G2hUBfEq9bmksrm1eb8ZwbUHQqy5DFv5NSlglgpiNko+to803JRFwMo8vYZhn3u/BQ4K52EA2x8dJ5vXWvGS618ccbwhZpn2OEw8aIGVK3axMtUjJojCqEpUnpdgvJbpDh2H8Mkg7PqfBTSmE+HkVCA5VGcgB8CIR2mCfrvmGV4KKiNRw9V+HZlmhYDvcJfk6e8clqvn40WrHgMcqpTbQupb2v4phUN/9RX30qySgfN+UyXpbcQVn4Z/U3xSAphKS7tXD9ek/1V0UaMBA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 08:20:10PM -0800, Andrew Morton wrote:
> On Sat, 28 Nov 2026 22:01:46 -0500 Yury Norov <ynorov@nvidia.com> wrote:
> 
> > I would suggest another experiment. Let's on the system boot print a
> > message like:
> > 
> >     The kernel is configured to support for up to 1024 NUMA nodes, while
> >     the actual number of nodes on this system is 2. This leaves 99.8% of
> >     the allocated resources unused. Please consider reconfiguring.
> > 
> > We can show it, say, at 90% rate or higher, and wait until this will start
> > showing up in the people's boot logs. :)
> 
> I love it - you're a troll after my own heart.
> 
> I guess we could try it as a standalone thing with lots of convincing
> justifications.  Are you able to estimate the cost of these wasted
> resources?

Yes, let me think about it for a few days, and I'll figure something
out.
 
> otoh, I'm sure our downstream have considered all this and have good
> reasons for these configurations so we should find out what those
> reasons are before adding shouty things to dmesg,
 
I agree with Linus' comment on this.

> ditto NR_CPUS?
> 
> Who                         NR_CPUS
> Mainline default                  64
> RHEL                           8192
> SUSE                           8192
> Oracle UEK                     8192
> Ubuntu                         8192
> Debian                         8192
> Fedora                         8192
> AWS (Amazon Linux)             8192
> Google (COS)                    512
> Microsoft (Azure Linux)        8192
> Meta                        unknown
> Tencent (CubeSandbox)           128
> 
> Seems that as long as the machine gets nr_cpu_ids reasonably correct,
> the main cost here is one bit/cpu in the task_struct: 1k.  Which is not
> insignificant.

In aec6487e994d2, Ingo says each supported CPU eats ~8KB. It's 10 years
old measurements, though. I'll recalculate it myself.

I think, the best solution for distros would be providing whatever
kernel they want (but please better than now), then once loaded build
it against localmodconfig, or similar. 

I would like at least to have such an option.

Our local{yes,mod}config doesn't trim NR_CPUS and MAX_NUMNODES to the
actual values, though. The attached patch teaches it to do that.

Thanks,
Yury

From 44c8589f38d5eb73b0eec64fff7f3602e3ff50cd Mon Sep 17 00:00:00 2001
From: Yury Norov <ynorov@nvidia.com>
Date: Sun, 29 Nov 2026 16:13:32 -0500
Subject: [PATCH] kconfig: trim CPU and NUMA limits in local configuration
 targets

localmodconfig and localyesconfig trim module selections but retain the
CPU and NUMA limits inherited from their base configuration. Distribution
configurations can reserve much more capacity than the local machine needs.

Add a conf --localconfig option and use it from both targets.

Skip topology adjustments when LSMOD is supplied, since the module list
may describe another machine.

Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 Documentation/admin-guide/README.rst |   7 +-
 scripts/kconfig/Makefile             |   8 +-
 scripts/kconfig/conf.c               | 144 +++++++++++++++++++++++++++
 3 files changed, 153 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/README.rst b/Documentation/admin-guide/README.rst
index 77fec1de6dc8..973facd8197c 100644
--- a/Documentation/admin-guide/README.rst
+++ b/Documentation/admin-guide/README.rst
@@ -201,9 +201,10 @@ Configuring the kernel
      "make randconfig"  Create a ./.config file by setting symbol
                         values to random values.
 
-     "make localmodconfig" Create a config based on current config and
-                           loaded modules (lsmod). Disables any module
-                           option that is not needed for the loaded modules.
+     "make localmodconfig" Create a config based on current config, possible
+                           number of CPUs and NUMA nodes, and loaded modules
+                           (lsmod). Disables any module option that is not
+                           needed for the loaded modules.
 
                            To create a localmodconfig for another machine,
                            store the lsmod of that machine into a file
diff --git a/scripts/kconfig/Makefile b/scripts/kconfig/Makefile
index 5baf1c44ffa2..1f79c5bf988f 100644
--- a/scripts/kconfig/Makefile
+++ b/scripts/kconfig/Makefile
@@ -55,18 +55,20 @@ endef
 
 $(foreach c, config menuconfig nconfig gconfig xconfig, $(eval $(call config_rule,$(c))))
 
+# A supplied module list may describe another machine's topology.
+localconfig-flag := $(if $(filter undefined,$(origin LSMOD)),--localconfig)
+
 PHONY += localmodconfig localyesconfig
 localyesconfig localmodconfig: $(obj)/conf
 	$(Q)$(PERL) $(src)/streamline_config.pl --$@ $(srctree) $(Kconfig) > .tmp.config
 	$(Q)if [ -f .config ]; then 				\
-		cmp -s .tmp.config .config ||			\
 		(mv -f .config .config.old.1;			\
 		 mv -f .tmp.config .config;			\
-		 $< $(silent) --oldconfig $(Kconfig);		\
+		 $< $(silent) $(localconfig-flag) --oldconfig $(Kconfig); \
 		 mv -f .config.old.1 .config.old)		\
 	else							\
 		mv -f .tmp.config .config;			\
-		$< $(silent) --oldconfig $(Kconfig);		\
+		$< $(silent) $(localconfig-flag) --oldconfig $(Kconfig); \
 	fi
 	$(Q)rm -f .tmp.config
 
diff --git a/scripts/kconfig/conf.c b/scripts/kconfig/conf.c
index 31c6fd25e6ec..000e6014af58 100644
--- a/scripts/kconfig/conf.c
+++ b/scripts/kconfig/conf.c
@@ -636,9 +636,132 @@ static void check_conf(struct menu *menu)
 		check_conf(child);
 }
 
+static int lastnum(const unsigned char *str, size_t len)
+{
+	const unsigned char *start, *end = str + len;
+	unsigned int ret = 0, pos = 1, d;
+
+	if (end > str && end[-1] == '\n')
+		end--;
+
+	for (start = end; start > str && isdigit(start[-1]); start--, pos *= 10) {
+		d = start[-1] - '0';
+		ret += d * pos;
+	}
+
+	if (start == end || (start > str && start[-1] != ',' && start[-1] != '-'))
+		return -1;
+
+	return ret;
+}
+
+static int local_capacity(const char *path)
+{
+	FILE *fp;
+	unsigned char *buf = NULL;
+	size_t size = 0;
+	ssize_t len;
+	int highest = -1;
+
+	fp = fopen(path, "r");
+	if (!fp)
+		return 0;
+
+	len = getline((char **)&buf, &size, fp);
+	if (len >= 0)
+		highest = lastnum(buf, len);
+
+	free(buf);
+	fclose(fp);
+	return highest + 1;
+}
+
+static unsigned int ceil_log2(unsigned int value)
+{
+	if (value <= 1)
+		return 0;
+
+	return sizeof(value) * CHAR_BIT - __builtin_clz(value - 1);
+}
+
+static void conf_local_maxnumnodes(void)
+{
+	struct symbol *numa, *nodes_shift;
+	struct property *range;
+	unsigned int nodes, shift;
+	unsigned long min;
+	char buf[32];
+
+	numa = sym_find("NUMA");
+	if (!numa)
+		return;
+
+	nodes = local_capacity("/sys/devices/system/node/possible");
+	if (!nodes) {
+		fprintf(stderr, "Cannot get number of NUMA nodes\n");
+		return;
+	}
+
+	sym_calc_value(numa);
+	if (nodes == 1) {
+		sym_set_tristate_value(numa, no);
+		return;
+	}
+
+	nodes_shift = sym_find("NODES_SHIFT");
+	if (!nodes_shift || sym_get_tristate_value(numa) != yes)
+		return;
+
+	sym_calc_value(nodes_shift);
+	shift = ceil_log2(nodes);
+	range = sym_get_range_prop(nodes_shift);
+	if (range) {
+		min = strtoul(sym_get_string_value(range->expr->left.sym),
+			      NULL, 10);
+		if (shift < min)
+			shift = min;
+	}
+	snprintf(buf, sizeof(buf), "%u", shift);
+	if (!sym_set_string_value(nodes_shift, buf))
+		fprintf(stderr, "Cannot set NODES_SHIFT to local capacity %u\n", shift);
+}
+
+static void conf_local_nr_cpus(void)
+{
+	struct symbol *smp, *nr_cpus;
+	unsigned int cpus;
+	char buf[32];
+
+	smp = sym_find("SMP");
+	if (!smp)
+		return;
+
+	cpus = local_capacity("/sys/devices/system/cpu/possible");
+	if (!cpus) {
+		fprintf(stderr, "Cannot get number of CPUs\n");
+		return;
+	}
+
+	sym_calc_value(smp);
+	if (cpus == 1) {
+		sym_set_tristate_value(smp, no);
+		return;
+	}
+
+	nr_cpus = sym_find("NR_CPUS");
+
+	if (nr_cpus && sym_get_tristate_value(smp) == yes) {
+		sym_calc_value(nr_cpus);
+		snprintf(buf, sizeof(buf), "%u", cpus);
+		if (!sym_set_string_value(nr_cpus, buf))
+			fprintf(stderr, "Cannot set NR_CPUS to local capacity %u\n", cpus);
+	}
+}
+
 static const struct option long_opts[] = {
 	{"help",          no_argument,       NULL,            'h'},
 	{"silent",        no_argument,       NULL,            's'},
+	{"localconfig",   no_argument,       NULL,            'l'},
 	{"oldaskconfig",  no_argument,       &input_mode_opt, oldaskconfig},
 	{"oldconfig",     no_argument,       &input_mode_opt, oldconfig},
 	{"syncconfig",    no_argument,       &input_mode_opt, syncconfig},
@@ -665,6 +788,7 @@ static void conf_usage(const char *progname)
 	printf("Generic options:\n");
 	printf("  -h, --help              Print this message and exit.\n");
 	printf("  -s, --silent            Do not print log.\n");
+	printf("      --localconfig       Limit CPUs and NUMA nodes to local hardware.\n");
 	printf("\n");
 	printf("Mode options:\n");
 	printf("  --listnewconfig         List new options\n");
@@ -696,6 +820,7 @@ int main(int ac, char **av)
 	int opt;
 	const char *name, *defconfig_file = NULL /* gcc uninit */;
 	int no_conf_write = 0;
+	bool localconfig = false;
 
 	tty_stdio = isatty(0) && isatty(1);
 
@@ -708,6 +833,9 @@ int main(int ac, char **av)
 		case 's':
 			conf_set_message_callback(NULL);
 			break;
+		case 'l':
+			localconfig = true;
+			break;
 		case 0:
 			input_mode = input_mode_opt;
 			switch (input_mode) {
@@ -805,6 +933,22 @@ int main(int ac, char **av)
 	if (conf_errors())
 		exit(1);
 
+	if (localconfig) {
+		struct symbol *maxsmp;
+
+		/* MAXSMP hides the CPU and node limits and forces their maxima. */
+		maxsmp = sym_find("MAXSMP");
+		if (maxsmp)
+			sym_set_tristate_value(maxsmp, no);
+
+		/*
+		 * Preserve the order to make sure that Kconfig doesn't reject
+		 * disabling SMP if NUMA is still enabled.
+		 */
+		conf_local_maxnumnodes();
+		conf_local_nr_cpus();
+	}
+
 	if (sync_kconfig) {
 		name = getenv("KCONFIG_NOSILENTUPDATE");
 		if (name && *name) {
-- 
2.53.0


