Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF8AE606A33C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tPI7aB+t
Received: by kanga.kvack.org (Postfix)
	id 940786B068B; Tue,  1 Dec 2026 15:46:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 917B46B068F; Tue,  1 Dec 2026 15:46:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8066C6B06A1; Tue,  1 Dec 2026 15:46:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 56AC86B068B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:46:12 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DA84F8103C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:46:11 +0000 (UTC)
X-FDA: 85496596542.30.F1570C4
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012008.outbound.protection.outlook.com [40.93.195.8])
	by imf07.hostedemail.com (Postfix) with ESMTP id E26844000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:46:08 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=tPI7aB+t;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf07.hostedemail.com: domain of ynorov@nvidia.com designates 40.93.195.8 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796157969;
	b=k+dVziFXDfnaDgachu88JbOMZzf0Tg9HCk84Tjg+h88W8sxJKfyAJK9w1xi0EjmbFkFKNw
	5ZUdddbqcg7bpN3H8s5rt3FT31W3/neaFoiYxEMHkadAvTFaiJzyOTbF+tXAmdfRwtCui7
	3pR547F/CTH8hdw7PhOxtv1X39O1Wwk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796157969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z7KP6kUNT3/A/XCDBHKnBwDfcVNIFgCwkPJTCW5UP/U=;
	b=VZDpO4ONuHBubm6zb3rDfHz6HrRFxhxMh730004XQ52MVoxfo5M5lPfEJZnEmOu/y7dPvk
	EhGgmyQGGMlsrnIreMX9DMvFdX+AyYj5k1ukkejma7m2yzICl+k5bGcapVXRIbE3yL93Y4
	hqL4W7XwHuAjbDZEj7fzC2qBR8YelRw=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=tPI7aB+t;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf07.hostedemail.com: domain of ynorov@nvidia.com designates 40.93.195.8 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LKQogkFuENGTbvboXrg6d/MUfT61GNA1tJY64L8hMGdhrifxLwL2k0Gh4fnhtRqwZVApt5aaql6sI4bOFM1lzq7VhPam9q1rOh3Oqd4KNAz2GRZw3KJmaoBuYEew/OTdvA267Qg4zGyixZ4n1b9YJDIc4H0CVFBiVErPv3tz9LQ2DxKPJGUNLXfaHrHidpgUGWUQE6nIWmPneFKybs8R1NR4GJv6e3lZ1C3iiZOwl3zg4an3oI7z9lfdjyWUI5ui+t0BgLMcxp+wYXlS4Dab+pLg867K2rQCZu4z2CJUHM/i7/v4MCdjYdIGvvSzkT3aDI6xc+egBrwIMFdF98YZpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z7KP6kUNT3/A/XCDBHKnBwDfcVNIFgCwkPJTCW5UP/U=;
 b=e523pGFirXv1apXzjXnPQeulYx6kFfLVVsn3DawC2JrJ2QUPt/FgyCxp/hbD8I+/Rz9EM6ZolxMd+e8m27lIaLWkIF8MpbYZeM+D2vxVIb0nz1dQSd6/FYqRgckRvfvVCs35QVqZNUHXDZF2cBZfzgY9LbsEtoK8zqt3DbzETx7dFPK5+KUGTEKNNpfqcQJqnxs/k/b71C7GfIu3Iqx8SMF20dcBaKdv3g5HPQh+/iwvvDsTvee4u2asPwvMqXNIGUpwLzi72/BKeVMfBi7HGdcI76hJWL2mNplr+p8cHQdQG6yzUaDe2+lXmoFnJR2jbInDVHNy5KX7JX7PlD33qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z7KP6kUNT3/A/XCDBHKnBwDfcVNIFgCwkPJTCW5UP/U=;
 b=tPI7aB+tNhokLewfBoko2WP7GM/h+AlvvP9lPAYq87xbrw+FVVOFLFKqqv0LAciP6sXiFQKnkbhznPQmB4oXXFz7AsHLNWWS6Ro5VVavua6r80xWn7NrMno1n1czw/NNEKiPym32+TjSVeJLDD9DhKqpbhak7Gdtg71RzXO6pfgU+uMC9Y/Jpa4kjI5yw+zLBW3BMXvBKv+a5w5nWxvxwl1tLhX29KzIXHwbFJSbFeZdHjN91RpeWAwB+Dw1Yf19IXh0Wq4US2kVKKVuqeGYxCc0JfgRhN7gjrRp2hru4c9/8FxUQvPXLXLgQEi1PlCcc3mqlIcz3XCefGznfTDwDw==
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SJ5PPF1394451C7.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::98b) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:46:01 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 20:46:00 +0000
Date: Tue, 1 Dec 2026 15:45:58 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>,
	linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rakie Kim <rakie.kim@sk.com>,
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
Subject: Re: [PATCH 03/11] mm/mempolicy: reject migrate_pages source IDs
 beyond nr_node_ids
Message-ID: <aw8yBsJSmYQwKLMp@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-4-ynorov@nvidia.com>
 <179606785774.412063.4544398580306436192.b4-reply@b4>
 <0721e004-da07-4553-9a15-ba6cffed34eb@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0721e004-da07-4553-9a15-ba6cffed34eb@kernel.org>
X-ClientProxiedBy: BYAPR07CA0086.namprd07.prod.outlook.com
 (2603:10b6:a03:60::17) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|SJ5PPF1394451C7:EE_
X-MS-Office365-Filtering-Correlation-Id: 76e6c154-7725-4652-7268-08df4fec1bba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|1800799024|366016|376014|7416014|23010399003|4143699003|22082099003|18002099003|56012099006|10067099003|11063799006|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	XdX7cxriJ/vXqVERJSb+6VecNHgWYR+YLDBHUtZYGLKc9vZWBTyhs7FIGGQJZTq4+Xd4R4p/pXTxIeYlaC3+xrWT0hcMbbXT2bHCVPNR1Wp8YsXkdwFiTlD16FARODo1Jns/17zh7jlIJfPCmns5XIoFYwo5ikle1u/7HGg/pTzbwWmB84TV6JcVaSRciNvjI4TCxt78bQWcypJ2qsgTKOOFuDhEd18NsPpTP7xQniEvLWcAvYAr2UA7Pp28rr8x47WGxiVh0upONZzMsU9csudi/q2Kbagj5S/V+RGa4tjIXPuQh+ABa3QKE2mvNgfPMRKemMLj3Rs2FFoX58/j32p/mmaUo1I/Lr/5oqMV70oQByEA+cYQlxkcwU3B8khPOr2JYgZ+ekwEQ5jrSV/ke9dTdxW8mPpNSMBFVzfEB7ctFrdhowH3v1Riob3B1rwXVt6Pzf6hAKwFtlKG8GD36kFWks3O3NTby3jvgaOoosIUbmaUWXbs8ku6y1TSaY6Xov7qriooShkgbzO36fHynycSt1TuooNtyVUx1zNV/hdszH9uK72rcJ8Ic7nP9laZnzs7jH2FwJ8jAan3h94E33SiEDkdGwd0e7E2nCMw46TjsLnRLPQ7yM1m9somGzuIDEEZ7biKXLSgl43+e8vkT8CULCuej8Uv2YB/7GlzPVk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(366016)(376014)(7416014)(23010399003)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(11063799006)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?n4b9CLl9aKwaW3Kf0bKsgGLO6OzsSVf4EfYEK9SszOHUbk2CbsV7uCxAoFKm?=
 =?us-ascii?Q?cD01JpJ/17eBo9Jk2DqYcc+xou2RoDtDM2di+QAAYmwvLo7Y0OA90WooNQRh?=
 =?us-ascii?Q?FQo7ya9ycTjjAHGXSNkvY/1p9R9XkVHnF4FK0oec6Mch5IiUkx76axVemUw5?=
 =?us-ascii?Q?VKVDAltZeaA/6plFBUcEGS28JVPiBgvqHhIzg4v/anHwfU7SkLcjSk7ZRpXE?=
 =?us-ascii?Q?H/3yjRZqDudAskY/kzG6AwUblThhtHGYmOzdGd9KYG35g2fmUaaRnQnfur0h?=
 =?us-ascii?Q?qdmB2hpAaJ0mzXqEET24zN9oAOCDpHUpUywiet5i8t/poA5sdjMgkqZY26Dc?=
 =?us-ascii?Q?K3MRMIG/CRG86hOMUKMbcnygsNBjolPjXcUF09LEAjiB1h4ZZBKHc5zCWsrH?=
 =?us-ascii?Q?L5R4I/isnP/efMYvyt+UGnUXClthPVFeHiP0in9sBNGam3r2BbmaopVj2Qhs?=
 =?us-ascii?Q?oiPKIZIWvn322GUu0IKZfqiL1k/OUf9nE9Ba8bwsRftMNiJYsGKLVbUNvQAI?=
 =?us-ascii?Q?BofvCZb6oy1WewnBpktfG8hibbUln/6o1O+09XISs4h9KQEIdOJraC8XRhx6?=
 =?us-ascii?Q?SVyL1J1BItJqHS28yePowmtNpt4AHki0vJg8hXfQ1K2I/qW4I4C081AYP9go?=
 =?us-ascii?Q?vdajqn2ojtBVrK3pFY3R7azHi6m0/Ef4t3efpoHR4svh+9qlkIlcbmcrg/t4?=
 =?us-ascii?Q?8U0g0faY4Ns2PaUj8QngNVjMvl10RhOg9TuO0ZbwP7/jjBFU3sAV8JJo9APe?=
 =?us-ascii?Q?1Z+gBc8TVNUPItjDMVffqVkBMwu8A6tBrqi7CaNqnGYqCvBVh+qOu7vfWwIh?=
 =?us-ascii?Q?npT3Vl2Ax5LD7FDGP/vOYdexfqqIuL9TkRejYzKw9r4CDQSnZBFZCH1hcOnn?=
 =?us-ascii?Q?BUtkJHShnrZ2fyAq13JWqcVF4I/CpknKVubU/TnXNCs/PVQuGp+Z7hGDAX4m?=
 =?us-ascii?Q?x2zNbHD231HaJpIaSPGqxJT6HSAM/F0pW6HLpmBLZQD+5eWKhnzlevTC5kcN?=
 =?us-ascii?Q?sN6/FbVmjVnz9+4vhDq6ztJeNxM2GZOux0yBfYXcMh5UtFCBFHUOVEK7F+4Z?=
 =?us-ascii?Q?zY/vHSLveEq/SsgUv56KBbUvdFultVOIvGqHDVMsYRqsnKffPq2XJcXSOUvv?=
 =?us-ascii?Q?0c6dvx1R6iUDUuZcdcbZI1TQfCqfVTvDoXkeupfI0c+eDupdE+QRgcYXo+oo?=
 =?us-ascii?Q?TRZZP1/unTMBuCDrPKA+wLGXJ//2AC5POMrOga0Yn2FkHIcgz76RWeRbDS7F?=
 =?us-ascii?Q?q8/gtSzHo+p1Q/3Z5RV8oiNTjwTooDAaQAsl9PG4z/DlM1g/6yTVrjAd+92M?=
 =?us-ascii?Q?L/qCmhmrFh4cxXO8LR6y0tvaK95Fiq8qWLKF50U881w6L4wr87q4K/AlKCAR?=
 =?us-ascii?Q?KWsa1R/UKBCoiSZ9ipwSJV7bCKqElziQHvIRE7+8RcE+D+9ViazwlATYZd8O?=
 =?us-ascii?Q?iTfVWzC2ThCBlh5qf9kP6tS93580EAlEnGnVcqPhqKno4nZKdg0bNsAEguuN?=
 =?us-ascii?Q?jedRQmaetwDd28g3umdV9YwFafEou7zx1Y1hMW8D27zU3b/l6+U3ULfQ7r11?=
 =?us-ascii?Q?yxJ8sMPch45nHZ+P1C+xkwuWO08Taxzo1pMrYdtOo/e8Pdi3+jwmOAmEvbHP?=
 =?us-ascii?Q?4qCz5kktQeynkSSg6Sdd3WxaQ8OB3DwQdbKuGOb+CL9x9+MdbCdEfqmM0T4z?=
 =?us-ascii?Q?uGTNkfX/gnW7N0B0Qv+K6174IEzwGTzr/ryVwbmqxjpYTEzRKSGu+mGFU8HP?=
 =?us-ascii?Q?aHkvXN+c37F5xF4uawtUzBRsy3WkZm7Z+J+BBP9UxxzMEaw2uNCJ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76e6c154-7725-4652-7268-08df4fec1bba
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:46:00.8449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xPjs8mOBpBLQKSsV5EbkBQMxCpW4ARAWcy4hATB2yrC/6gy0vBDxUVSlowbBYBUpJdRoPsHStX2fYGTFNjd/Uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF1394451C7
X-Stat-Signature: 4gzsg18m5rdajqa5gahogoc8a8mdsutp
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E26844000C
X-HE-Tag: 1796157968-136037
X-HE-Meta: U2FsdGVkX1/fsl4a89KdrlN/UgXiSbTNtYd8lGRdPoRtkHh5pw60Wm23SfpXFbwNbIASu8xeNjJpuG7oCIVYPpVwyLF2x8DXSvwtpuPjdQ7aTlrv3TTZovxXfAkRWqG6lkmzQToMulITaGjJpNWKtqZMW+bCfcSa+gyvZxIFSFFItW2jbvKfKyWe1Yf+QNgYxoi7lSwtKdjjNgEFSMab9LFTXLSwnMdbi5hpsMVMv+eLweytUoxZWKmD+OU5QwcI9E1g7ezoQrwWrlgiIcjhSbahK2x1X3MXhre7immTe5fKjpqK0TxSWgoMrG1y9CxScO6E+lrO8LAeSVc6ThmYZIqrkONaVIxQa0Hi5/KcgLhn4n8POI6ssMazWq11dHnH4Ha1uZwoIQK6DDXiFH3ncGOBh9Mqs7yogc56TKSr4SgIZBGu/UOyL4NqZJIkLmPpePiBi++dG70KXaVXrZEIqKbCt6Bub5LZGO48WncvMzqn6V3zEQQq7OQxu0rOOqHxTbFVxVdji767LFWGAmuNzmqKt49znJPHikXdaMm1v8Z9kmF0kisdlt6AxkkbeW6N317F4jjOtIJJMdo8NFTUdZlMYldf+u2JhvEepfishgpRg1bPsbRwDdW/0IM1xrPcij+lVqBBDWTemMCfvW+hXajlFCFdHBsaJjl0+JNg8aRC2N2cc/gXjx+Of4LLXvOBhdAx2kG8+CkOkAH4iIJPs8ovoXIFSQ6MEMGmkiwo3RuLN45gRE2LWDxNojcSjjOqaXSE60hQe/ZiCtOy1TYAk9vJzBODIktOydXbOHJGvh+8KtOyFKyBQyXVw2Ov3lzkfYreb58UBWsWvr0NbQV9acyfYi/x2XznnyDVIyuoiSY0OjgydIOhbcZgZXNV2V4XJ33vwP3/BuBTn1W+fYYcrkdtiGqAJfb/mdxkxJyunJSgKAERFr01AUw1M5L6nn5BGDwZtpI2fYQcCyqnxZ9
 7bq1bR5x
 z6UM2KVCiWezCOfEHKb7dvmf48ZUhIYQGWGiEekfGHuYp1U5j5r0NNa4fP6I7arruzVCfaHrVPZTq8epC2j1gkqw4AMMMXrqFaaoL6agW6OodC6Y/oHPw8IXBRF2qKYvl2UhVJ/3ycSr4mNBhutrmshOLNxZUH0v+eRLSA0/QRJ9j1jDiHIjrxt6vgeWuTohtJTOPvFfc9qQdnkSqXoiAPnjottuBdeVYKCf3OM5OumEK+wd32+AtgDCfIhqmA9FGwlY5NmWQFpt51VJjWpqyDwV8kOzgnkZ7eJbzlcL2BJjS0CiXIBCd4RdNhjMECdQzro9wyfOZNuBUbN6cGRvTK5YYdpEsBRbgqV0Vd8CGzKylF7hZUmFpa8QCQID/hS02Rp2E16RQQgxOqHBrNSAj9s665ropfgUuJM1lJIQFBLdRLM3hxKJ5gMqnO360mAZ/yHO4h3oJsJpsl/x+Wgx7lzMpzwI/1xcv/neExJLSpBBpx8DO/Cd4rSt+f12F1T/giAiubxhJqSVIRwna3Q5K4LPTR0Pvz+DxrZIYZo8a/8eyJZouVoEs7q7O7dvhxk1g0MAtdy2CE/jVM3u4lCDTbTkjNpckySv7Tt4vjuaKmjlWz6j1gE5Dr1TfT+sWIFtIQr8vFPkztkzhOBDqL8cvGmo8RAh/+JTIobfDekfMG0ORsSOAJe8hIRvCVGAusgtYaSmQHXK++clr9/63ofB5RkVzIrvFOtAUznltOIkz1IdZlz1d234U5jTPnBVe7zINh/dCIgtS3vPQMDQzRvZu4yw5pRTGXx9tByq2Sp7W70cNtYLghejoPzDtNgU+p7sXvDBOKyqkkzXlto7p6nMPKY3oFQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:02:36AM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 20:44, Gregory Price (Meta) wrote:
> > On 2026-11-27 18:01 -0500, Yury Norov wrote:
> >> The runtime nodemask conversion limits source iteration and weight
> >> calculations in do_migrate_pages() to the runtime node range. Reject
> >> userspace source masks containing node IDs at or above nr_node_ids
> >> instead of silently ignoring those bits during migration selection.
> >>
> > 
> > So previously a migrate_pages() call with:
> >    nr_node_ids = 2
> >    possible_nodes = {0,1}
> >    source_nodes = {0,65}
> >    dest_nodes = {1}
> > 
> > Would have successfully migrated memory from node0 to node1, and
> > this change now returns -EINVAL.
> > 
> >> Check the full MAX_NUMNODES-wide mask after copying old_nodes and return
> >> -EINVAL if any source bit lies outside the runtime range. Keep the
> >> existing destination permission checks and the do_migrate_pages() API.
> > 
> > Can we just strip those nodes from 'old' instead?  That would keep
> > userspace behavior the same.
> 
> I'd prefer that as well.

The nodes here are the actual nodes, not relative indexes like in the
following patch, so when user passes a non-existent node, that sounds
like an error to me.

The real question is: is there any userspace app relying on the
current behavior? If yes - we don't break userspace. If no, I'd
consider tightening the interface.

But anyways, interface changes are not the purpose of this series. So
if there are no objections, I'll simply drop the patch.

