Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09754606A683
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 03:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ngkSHX1Q
Received: by kanga.kvack.org (Postfix)
	id 0CCAD6B05B0; Sat, 28 Nov 2026 22:02:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 07DD06B05B1; Sat, 28 Nov 2026 22:02:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E87486B05B2; Sat, 28 Nov 2026 22:01:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B2FDE6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:01:59 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3426BA07EF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:01:59 +0000 (UTC)
X-FDA: 85486657158.17.6935CDF
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012012.outbound.protection.outlook.com [40.107.209.12])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4CC20140003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:01:56 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ngkSHX1Q;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of ynorov@nvidia.com designates 40.107.209.12 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795921316;
	b=acFv/bYpC93ZDNofJYQ5w20CkzBQkogSSfjdmRXKzr4IXCXsegGhCiKDDTTCnSWeq0pfmM
	JdA5z3yrlMXqY5/RDNuci71DXgBaPmBvUNpKrm5s7IXqHD0qIJibmYrmj5jk2C9xmlppRL
	uBxjQ5ONiw+j/7gzqSTm8iCEwy/QO0k=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795921316;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A58DCb7pHmHyEhkTWh7U7hOsahDt6AV5p+E0Cwjs1A8=;
	b=Rnk1cSm8l7auY16F5YQAeskhlxLs905UKaQ+MEXuoNJny/m2xj9NnPhpGmLO1brWHdLzXY
	UltvahxMNCWOAuYYiBES0WCu+3RZur4pHvJWttrNvFMBdq9ZFkSWxINo07ebL8bBkBg+Vd
	cJxqu3cdxK04JV6sB48d+SF1/sKRYrU=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ngkSHX1Q;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of ynorov@nvidia.com designates 40.107.209.12 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FL9hbUIyl+Jbs3Owf4XWJuJqC6AKewMAL8nD0gwCDN7fQtNKQbGaHngfaMvOgnKuPECt2Pc+AwZcZLSeizLnYcozRr9Nr3ZGKZ00r1/D8b3blow7Tkujn7I0YHWZXLRX2sIL8pVkiKZkZ2aIUnCnmv6jL0G+LZdXAHGbgMNdji9dQo0vRqaJBlMGhr0Srovcc0yaMNPp9A8q1EpsJTsGqyhJ5jMmPfMTgfjs1m70v3h7hU1p+Z+qhqt7M645fW1QTaGVvjFf87g2MGQj5g5F/806i4npCzo1wLa4eOmb095xX1RWgrsF7awzfPKAZeT1abvd9FEQt32csLNx/uh6Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A58DCb7pHmHyEhkTWh7U7hOsahDt6AV5p+E0Cwjs1A8=;
 b=JQWGT6XhRKtMay/cK8frVQtONSJ0eJPaFg/aLWnEJ6LjpNG5ST1RiYiTnGOLQa09RWNtZkc0et8vN+xUyW5gpTFJQ1PB2k8QtwaKSGz0aoj1K3Mfh8M0iuImUpobpqsNcM52kt/PRWd9guLnT9tOfC9TqoPmxlIIM3adei4MOd4B9oD4+c1L41kfaEyStqB1KUP/Xg9VSJeJTGdXPu4h5tXnq/V6qPuvtKn6tnlXy1mmn2ZEY+mF3HhrqF2Q2W++J9IFcyEvE9UrQZV+rkf2wKZzqipwQdTXad8TsizD4/Nm1zaC6OkJd42qFkuOumxIKlTFD9qWDu+KYYkWYGNdzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A58DCb7pHmHyEhkTWh7U7hOsahDt6AV5p+E0Cwjs1A8=;
 b=ngkSHX1Q6K6Ywe5V6QOJ2XYhl0XNXDB145c/YjxlS02nVIjv0grGkhP1i6H4I5DkzUvRnAeaqK4XM/hqWR3h1dLysEYB9UUVIr5SabKFiiNq5BZ86qfEBSM6a2dPFkfeCax1j8jadBXzUXVLpbe28fcZXjeAJCpH5lTETx1mpgRV659LDM8mmHXWxw0FjxCcDERuLq4EvzyDdDx8sRw5xEU+vyI269+GqBhtM0tZo3BlAKE84INsWT5nZzZwJJti42wIQ075LMthDX7CiAamA+2421zXdA5s9ERRT1V0qBbwzME52Wef3AC/KRAfzjMuFSvWxjtJCPduQln8OBy/Ng==
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SA1PR12MB7197.namprd12.prod.outlook.com (2603:10b6:806:2bd::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Sun, 29 Nov
 2026 03:01:49 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 03:01:49 +0000
Date: Sat, 28 Nov 2026 22:01:46 -0500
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
Message-ID: <awuVms9ASXmn3Get@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
X-ClientProxiedBy: MN2PR16CA0064.namprd16.prod.outlook.com
 (2603:10b6:208:234::33) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|SA1PR12MB7197:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b5e3b19-c35b-4919-b03a-08df4dc51c1b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|10070799003|6133799003|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|4143699003|56012099006|11063799006|261022113327099003|261022105027099003|261021135927099003|261022075727099003|261026121527099003|261021123027099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	otJffj4kG4bkyIkt9+Pw/U/1RxaBgv1C9y+Q88YOYNzUDqhFvWhAfzWGjGmmdMvyH8fiS8ELBUT8xFxuo7SGghdpETfBmuTq/XKoGQiE/Eb5TCtoZNdYlCIlLqlASY5+zo2uRA1zhM/EVTFgWo+9NbX2G2md0OtxaIkltKzQSyYPpdk3No1bq1ddddIhLd01z9b0lOYMo2t1aq6zPC2E8zgeraW7iS3ddkNFeRJtchQejjFWtkOmXEF5iQIA31Hx3/AW/bC3Zz6hy0jzyD520/fZDo9tjlilWwW/cD9NDhuA93ZzZd4uApMSb0/C1v8KC3PWlk5u01tff7/FIzwC/AuaiIWRSgqRiT9WUcl15U5jX/oFDvoB5ozwM3t4a66kHuiG068tambT/lK1vK1p6YWS3XcKUdEdNhOPoVgqPcwHPlnCyfXmEAxPjmT3zk1fIGS1mj9ohmdhMu7keqe6YSaI4VCGV5jtidCthHho4dS5m4epLHJEmW/5FEAgviR8sKZukTQfYHKENuq317aiyFHeijvWQzR0eUbEg6CPiTHeqD6kvY5kQXDKnbo7nbOO3LaRI/FuftfZbTp/NA6O9zkm4qZG3sg5JhClNPI99tv6eZFZV54QanB/5dw5KAJv6GKH6GOvOSDmhvYbniirDSkQ2YEVAK6toVvpOvG5ZQQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(10070799003)(6133799003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(4143699003)(56012099006)(11063799006)(261022113327099003)(261022105027099003)(261021135927099003)(261022075727099003)(261026121527099003)(261021123027099003)(261026140227099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PJzWZXdxS8JUon/8V6AO5vrn/Zw/ublmNh9CPVue55RAkRTVfpbe6Ji4vj5k?=
 =?us-ascii?Q?ARUA4IQQF00tMNoYQkbfFi2Z7TFHRkP/Dc/jkIBWC8mdJPv7rno0BPW9eieY?=
 =?us-ascii?Q?4NtnLoFAYc0Il7SYivAJl/J5DRSPnKMHMEDfUGwX5x62CuOF8i5Foe4ZNfWE?=
 =?us-ascii?Q?ymlxnaLDgRpRuUuqB/ebQrIKMCN4+pt8aLDU9+24mPveR4ql+IuphGCiLA4+?=
 =?us-ascii?Q?vAqg6mdVEuyxPbsnVXGUHbKGI1wKBGFHNZwuAsXpX76e8myNE+U9Vx27NcDZ?=
 =?us-ascii?Q?3fXKYfUZGJYtBCFVeQh8bcjboZsEYIi6VCewvHqJYi4PlWUk21XSKGAdszTa?=
 =?us-ascii?Q?8ZE/JAhGe2aLuc9OtHyyndOkxuxjsop2A0RV+JM+TbLHhjZpytQp1qk6N/gR?=
 =?us-ascii?Q?3PclwMB5btCkIJY7yZFPS7gZ8Qf0rmbBlmpGscqRVsf2/6rD5wNEWVbD0j4j?=
 =?us-ascii?Q?+NxvEOFvezMB/bPHtI8I6/Te7jewmLWDv96vQZDlDtcag5SostgLU/Auzfm9?=
 =?us-ascii?Q?kzPZfr6g6aNxWwxwoX71rG3w3V1aJda8wL2UkGX6M3+cKTsY9zgj4WHdOFp/?=
 =?us-ascii?Q?9p6QGNAjTID/cMnXA0A5pmEOc87mPykgS3XYEc3KBmDH3/U9K6r4ZQE3Hjcx?=
 =?us-ascii?Q?L/nY+c9C7eW2ucRiesXPnZ4LBSQEE7ypdwFGGx33a1XfLd4pNBsToAyJqXH2?=
 =?us-ascii?Q?nh4e7Zle0CCMQ6U2Ew53sMDnhNK7aFNSl7YRnDhWrKgYpFRptDMr66KnN/eh?=
 =?us-ascii?Q?Gf/8tg2WrYGYL+Vk+6FJPQzMU+QvGCtBlglhLaL49hPh0tE9NYMxYvAkC1m3?=
 =?us-ascii?Q?a7xwxVei/OfytuN719fruUi3zWZ3hHrZj9mOwTv+71JVz4CQcDz8mri3nDXb?=
 =?us-ascii?Q?QanNc8WieAh+nA1uKPmQxGwuzBNaalfDnC9yK9cJKRd9pOjByQsWU4KNxK0W?=
 =?us-ascii?Q?TGAnMw2uzOnKJjHzwg3R59tCfLk4nVRTf0gKFFygTVC99pZhUXQLLUYDy0Ac?=
 =?us-ascii?Q?fIlNDGW31wCgoyOYn5GHAs4MiKKvGvBMLW52bmF5CDA3EeguPexWWjJjp0re?=
 =?us-ascii?Q?EYEq1ZxNScub//6HGB0LBhZH4KF1vAbuM6WVh31MDo4MzOKLnGb0U7f3VJQq?=
 =?us-ascii?Q?8yQmtKUEVDEQR/U+otbPqUqNPNXp62PFFhhDKZzLiSDz4cyIHW0zrOPWGPBr?=
 =?us-ascii?Q?voD5R5RQF37eHjRYRf2dxbrGmsMyYKBqetcQPDR8hqCzrxJAElv0hGKNC3pF?=
 =?us-ascii?Q?n4gWDhLsl6dk2wytsIIy5oDngo7PvA7+m0ZocpVrdzVgwPnCh6b0FRuNcDrN?=
 =?us-ascii?Q?P+rykcIZdMOYhuwcCDU/mvcKLxXbPuTN2siQkffTilZCzuLLw7p+aZGNs7Pv?=
 =?us-ascii?Q?d0aqjioTRUg+RG+CeZLKfwYITQVzBoqtI3/2Q3OdOQPXSDM3lJbpdRJSi/Lr?=
 =?us-ascii?Q?vx/2WvplH4kCQPuwrMrGXdHxtcQF3Vy0mDZ94VDRuNsUIDCtVZB0c+aFrbaQ?=
 =?us-ascii?Q?ScTGDzDNkUXvpwnsntUIQsSQ51cfc4qNHW4QwdsntQ2TlBrZbX1pwIV7u5d7?=
 =?us-ascii?Q?hCZ1ngHtYXkWOAJTngJowNrxk34L7LZKgjZ+ns4bvV/Di6MHNe2pga6rGJQ0?=
 =?us-ascii?Q?a9PIwp3xYTynbn2QMf39iuNbwg8540chITfeKzHGIbKgWWKU9G6rbhOjmiFA?=
 =?us-ascii?Q?kLmK4+eGvVqqXZJPjxPwZSaMZsRQk6V1KVhhwRecpZ+u2OfPaWyfCRiafnJI?=
 =?us-ascii?Q?LEizLU0qdeR8u6mTKVykhkI0OVvQKNZBK03FTkmhxV2o+Qu8/cKR?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b5e3b19-c35b-4919-b03a-08df4dc51c1b
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 03:01:48.9459
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0NOdPVxPPtH5nJZ66QcFIIgWWsw+ZEthICWgBFHxU2iws4xE3zLedqKd+WQH6+xzRWIZv9qPrPThy35GKLFSjg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7197
X-Rspamd-Queue-Id: 4CC20140003
X-Stat-Signature: ewkhp8wcexfecj4ycc1nxtt4r1z1ifcm
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795921316-396407
X-HE-Meta: U2FsdGVkX1+WK5KbxWl9sFkTn2hKDLGWRN4RGQAJJ31+8767EE2lN2GPk50bGObi3yaFElv7WGqEcZm2DMiyB3HSUJTwCNngOSrDPTfaee7zndHle63rGDI0Nw61MQa3LaewSO/CJDr8kTDt4d4JMIQMtM6CoDcXnCcitk84LDxKBRxMTOLTbU2OpLL/XKt4ZO34lLZZzj8BtnlXomayDJikfIEnpoB3OpMvq6RNtivEUkjqDs+EnNvqK5+dskvacP5pXNXffOQKTgSaSBY+f6Uk4yxwG+sKS8tltguFqFcpqjpapBqfVks5OA8qIC4J4tIF9W+BGSfBY8mldeNl1g/xxS1jCA7B/lmT09vXYV0N6UjAQ1Cirq7BN0RedAL50JQtf7cIakroC+XSJ9brHupcfa+2+/15UNZrJA1BFZqm4m+24WSpnjprRVV8qjmINjBZTJ1dJjgjTWqRDMcCDwLfWxkjX+pkSBRUeZjpW3+D9KQQOMa/Fk8r+RD8ONJM8dCpfMGPL7uMPvvNAp7JD/p6zDkkX9/WivM+hGjEr+/t4Na7Udoav88qO/JCwoJswBx5d37fh/KTt3+mkE+cGibj0HHbWaulLWeBSBjKenQnWDeTf2tAWaQOSZCDLk6za5k1OlfkaoLP3itIYjOIlli80m/fgm8X/Y+4b0WarsASjWQaPx3UHM+r6DRgx2/NmUhZ57gC6OwQhGZwI1C3B0t1yIHDu+IIrzN41XmeDDtAC6eXgh/JbogItioAwt3H1K64a49iL9tq1Z08wYShPyZQPaKph2IOmKG0ilovw9U5xDd+019dOArDBCYBaE1iRhz1++e2tIeHAdZ5VK2K2lQXFuRpEzopRJZL4crue7jNfks7+KCHNpKPXtWvyjpScqRhGTmLI3p2v58jkW6nE+ah4A61SRH+BN+UEAPsCgn/FddJQBC1S0hYs15BVld2WNJTGjOUunP2Yr20Azr
 vo/BY7rD
 uAI9995+FNlFKPMg8Zc3GHqhQIP4ij1yQMPHAQSUHRSQCTc1hpB10veJy9W+xi+RmbN86IIP1N62K5usCT16RrlzZZv55haFVmRSrAlbHiQ3rDoYJ4xMgRbYHCbWxUo6+zV1nEtavYrT/B7jbW8JobaaPh+UfBBI09rqsXI11kTgaQcTP+cGVjHWgmqV1XzT8TP6cp+B4QsaMH628WZ+hKPmLw1e3pBno5XyuawFYncyuxfhPkPpWUoxqKqNfZOwKj6T9D7gV3U+8/zM8M3BCO3uTWWicirxf1I8um9P1f2++kZicXa2qJ+CKjiBhRnqOQpdsmQ+Kq0mOOHgxE7XSzd8Y91T7R2XWPNybGiKCz3s4YYz76ObnAjhU4AuGEy22BQoKVoVREsC9cwXBL0v4hF3BB2LFWHWAJD5DZ9IOluxdDK6RdJ+uBq4EezKox9AuNgak7XisA0S2mHDw3Y0BZBuiculGmEt1kSh5CiC+IcuGv+4GAT9IsgSuPmAoVb+1bsvlGzU3SmhM0+yVByAFoH+c4WeebrH9j8+lgo1yvUmPZWhD10CjkiTrCKfHPBBglQKzGvKlQP+xWunMyOXAf2b/y2nijVb5dCMhdMF3OoMP/r/1G2xHic2FNEN8i5GRdoFeVQC6395YSNYeYLqo6vkw0CL3WaK9HxUBrNRNjReYFXWiwmZjB5u/Px1c7OWPlEHvJeI67k3ocuxS53r2dRdrwLNTKCStFaujrs5tCkjzGhRAIEuJW82LZPepDKBiAgx6H7OKECo/1c8jsbF89qx1AsHNmOGf4QXXIkzuty68WNRnHHQciNyptXqlsPGW11VddLRIznZ8R+bBnFx17vRWikEfCvvqK2eFLdLsKDuajX/IzPydqF0lLYtOct8Jyd27hp9NhJcaq960nlIy6nYjqufVSLOGxGQWn6iWx+kEjZHrLI3OgQA4kG8AZ9pDHXci8BU7/QNgmsHka1PwYdedltCc
 nKb66vhh
 AUl+WMr2FDHRjg06JWP57manm81GBCTs5VmzexA/VrxqvpbSQYqLkW+5mCPCoq0ITTb/G/iMG4V5l+EBqOiAGLcB+soK9gA5jSvTjwlSdXiDgWUqS2DB1DSzk6KNJdLNYkK9nhAE+9r1QEHU6uGhb7eQ8jP3fYpaJlng6kahqyalIlWcWdbMLHQ5aH3+FpW5FTQvEeUDWsbIZVPdCzpIJppGZsfHijAG96Rh1SBeB7bnLwolMc1uuk0kGrYr53Gdop3kxKnT5tnOUNcDklE4UGbqs0vahLvMmM/E583f0wGUH3NTE12/GEJ0Nfsmwu1bR+ydgjmAvgT7yk7PcHnbxjN0M1he2Rl5bgn1GmAGOdO4ORpM5jxO38QRb5axIheWOlGjvBb5wSRfACX6RwP67Vl6FOsa35kNPv5zV15ayf8l8sqVISWZDcJVGH4EMFSswm0tFIZrSOb0S5IX32VcEQO5DuUV+BmTFj1vX4NVyrYfeH7UrnwQ9018/oR8pFi6wcY9K5ODVKcna9Ye+1fNLFeHJqZJP+HNHve0MTVo4Sppa2g7515faEz8ahDx/hjvpGKBR5s+mPve5QkOLVyQjyVdCtstnWjE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 03:40:39PM -0800, Andrew Morton wrote:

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
Bcc: 
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <awuQdcugLFR1NK_5@yury>
Reply-To: 
In-Reply-To: <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>

On Sat, Nov 28, 2026 at 03:40:39PM -0800, Andrew Morton wrote:
> On Fri, 27 Nov 2026 18:01:17 -0500 Yury Norov <ynorov@nvidia.com> wrote:
> 
> > Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> > nr_node_ids describes the runtime node ID usage.
> > 
> > Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> > actual number of nodes is typically smaller. All nodemask functions
> > currently refer to the MAX_NUMNODES, which adds a substantial overhead
> > on every traversing operation.
> > 
> 
> Thanks Yury, this is a worthy effort!

Thanks Andrew, I'm glad you like this.

> First thought: mainline Linux defaults x86_64 MAX_NUMNODES to 64.  But
> 99.9% of our users say "well that's crap, let's use X instead".

I guess, 99% of our users don't even know that MAX_NUMNODES exists. I
think they don't care, and they shouldn't.

The real problem is that those major distros configure their kernels
without common sense check. Even consumer oriented Ubuntu tunes the
kernel knobs to full max where possible for no good reason.

That's how we end up with the NR_CPUS == 8K and MAX_NUMNODES == 1K. In
real life, if systems incorporating that many CPUS and memory nodes ever
exist, they will likely run highly customized version of Linux, not
something like stock Ubuntu or Fedora.

So, in my opinion the mainline Linux makes better choice for an average
setup than the distros do.
 
> The below is unreliable and very approximate, but my LLM's scouring
> turned up the following guesstimates:
> 
> Who                    MAX_NUMNODES
> RHEL                   1024
> SUSE                   1024
> Oracle                 1024
> Ubuntu                 1024
> Debian                 1024
> Fedora                 1024
> AWS                    ~1024
> Google                 ~64
> Microsoft              ~1024
> Meta                   ~64-1024
> Tencent                ~1024

Yeah...

It's another interesting topic to estimate the bloat in kernels
delivered to end users, comparing to what we've got in defconfig.

> I suggest that we change mainline's default so what-we're-testing
> better represents what-they're-using.  This somewhat offtopic, but
> wdyt?  Would such a change affect this patchset?

The patchset would not be affected. It switches to runtime number
of nodes, which, to some extent, helps to mitigate insanely high
MAX_NUMNODES bloat. The small/large nodemask sizes machinery borrowed
from cpumasks allows the users who configure their MAX_NUMNODES to
reasonably small values to have the API optimized at compile time.

I would suggest another experiment. Let's on the system boot print a
message like:

    The kernel is configured to support for up to 1024 NUMA nodes, while
    the actual number of nodes on this system is 2. This leaves 99.8% of
    the allocated resources unused. Please consider reconfiguring.

We can show it, say, at 90% rate or higher, and wait until this will start
showing up in the people's boot logs. :)

> > This series switches the kernel to runtime length of nodemasks, which
> > also saves up to 8K of .text for minimal config, and accelerates basic
> > nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.
> 
> I'm saddened by how many instances of MAX_NUMNODES remain in the tree! 
> I'd love to see that become zero.  But that would involve using
> alloca() or its equivalents.  I think alloc() is neat but I've always
> lost that fight (LT), never really understood why.
> 
> Series looks nice, applies cleanly for me.  Sashiko said a thing
> (https://sashiko.dev/#/patchset/20261127230128.111933-1-ynorov@nvidia.com).
> I'll continue to monitor, see what reviewers have to say (please).

Thanks for the feedback. Now waiting for more comments. Then will send v2
if needed or take it with bitmap-for-next (or with your -mm if you prefer).

Thanks,
Yury

