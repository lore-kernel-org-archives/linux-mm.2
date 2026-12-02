Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CF40606A333
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YwmGjOsp
Received: by kanga.kvack.org (Postfix)
	id 4660A6B05B4; Wed,  2 Dec 2026 17:02:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43D406B05B5; Wed,  2 Dec 2026 17:02:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DF2E6B05B7; Wed,  2 Dec 2026 17:02:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DC7816B05B4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:02:37 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5F444C0527
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:02:37 +0000 (UTC)
X-FDA: 85500417954.07.055ACE5
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012063.outbound.protection.outlook.com [40.107.200.63])
	by imf12.hostedemail.com (Postfix) with ESMTP id 70F7240009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:02:34 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=YwmGjOsp;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ynorov@nvidia.com designates 40.107.200.63 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796248954;
	b=F/HvSu+fKpqNSFFEvhZ9EA2LhsmehM6YfwyHYcECUHkOmNK0otWsWtbwO7jiCaz1Qc7QMG
	soraCQVn0IMxe4vssuYuFE9gulrhqH7GNioUShDco82O9PwJ41FSxR8HKNrfTkr2EBZyy0
	2vTElS6VhXcSIXcnX6xyprNltJIHFnM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248954;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7R+tdk4HmJn3zqPpMElIj43f7AFXvsVITbfiFtFq+UI=;
	b=hyuOgEpICPse3DYqDdsPCu9dImv68MnyEm6lNEhGo+img5O/2Jh1iTQv2mcs+V7nm7l2pk
	8rhABChtpBp6XRX+YPBk9VuDAZYP7RLAXTCnmnZgYvNT/yWgq9KRypsxoQ69mf/upuUX7N
	0mGDT/cUA1UONYU8gcqT8H2eEpZeBHU=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=YwmGjOsp;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ynorov@nvidia.com designates 40.107.200.63 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HFPJlQlbt49sv4OaQmGWwWp+Y9jUrlNTlwCj7s7RvyP6UQ2KojxCWkkFd4q2tcJhKtROpjBuOXUrr9wjdNJwX6Nj6QzZmTj5SbUUhIXzYXBrVf/PIGY8Z4OIQ0a5mAs0JM0XZrXFIwL2NWDI5Xv7NNPX5m8x7IU8Aal+66r152QBUfqUTUFHKIubhb6HBndhdSbCVSZU7YvvRhGkuyUpgp+3+upUAYx3bFaGJ8QeY7ufx5wvAKcjOGmkWazXo62I2DnaYw9U4zlfSm580x4yS4mRdwlc51Woqgu0G9d2gK5QDGtPsLGSaLLZZPHF5p3/+pCRZCA7GTDCqToEnHp6lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7R+tdk4HmJn3zqPpMElIj43f7AFXvsVITbfiFtFq+UI=;
 b=l2Z7EJXo1ovYDKgETCcoYS8fXAatzhZ4+5Bwr540y5Nm1ar9KCIDRAqGl7ozBYMsD9E25T9AtxSgPSkzc3AbNtK4JLiHb3U8dh0xdaTLOLq4iUiB01UVCAH1Zp8QUNDGjy8baxELxhYAVE7h4hnzolAkOpcRuFog11R4AxUIeu2abU7rPIwIKySJvwmeKlXKbH6VhoevMUgT049tnjAHFwPTzsYXL+w/5Yk578abTPpw8xSWU3RHGD6V4JjVqay7Om/l8NgRA0OaZNIa8lFGaHfEpq2cYcOtZn6sPOXYnWB7+68i/BDZDGWel5f8abQ2ll+5w0O06XWiCkWL0vmYfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7R+tdk4HmJn3zqPpMElIj43f7AFXvsVITbfiFtFq+UI=;
 b=YwmGjOspK6XSG/x7xjilzic43/UgjiNSCcsRlfs2+4RqM56QTUTaR2dnQL5liKTfI3IdkvvaNUiC5U0mHNNB5CGSY7lmLwq5IuJxrvz/iGH8MABRdLz8mxtwEHr5MsK2R3MB4cKzIbZzMsQzZ5lJGOQAVghnAw48aBPza1Or/jmZW/CcNe6cOIgDvQ81q+HBIgIn/DEovjA8KUovtHgk4Z/x3xk1b9/BpzrswkHqS0+VHSyCg5K9Jtv1dDRXnBajuz43nWHUm0IITA44ytZ1mG79Sg6oFcWgrpf0SPpOux0JuXBNkKNSlhlflwSeF4icgCdonQvrbP2zH2XIul9Jgg==
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by CY3PR12MB9554.namprd12.prod.outlook.com (2603:10b6:930:109::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 22:02:28 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 22:02:28 +0000
Date: Wed, 2 Dec 2026 17:02:25 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>,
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
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <axCVcR5O9JY8cQUi@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw1i4o4RrVpUg3L4@gremlin>
 <aw1lKtNfLdFQpm9b@gremlin>
 <axCEQ6dTrixtVh14@gremlin>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axCEQ6dTrixtVh14@gremlin>
X-ClientProxiedBy: BL1PR10CA0002.namprd10.prod.outlook.com
 (2603:10b6:208:362::27) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|CY3PR12MB9554:EE_
X-MS-Office365-Filtering-Correlation-Id: ed3008cd-3750-498b-e3db-08df50bff46b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|10070799003|1800799024|23010399003|7416014|261028144727099003|10067099003|56012099006|261022115727099003|261022075727099003|261026140227099003|261021135927099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261009223027099003|261102123227099003|22082099003|18002099003|4143699003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	hWw2hF0z3zMU+iA2vYV0IWzdWmkbnzdG9cBNUFb8AZ1lHJtVFnpDdsVx4Kw2MyhYPfGre7yKcW0kRN5MberJN0hz/uo0s/B35NlCNI97bNUauBVlf60XB/INPGMf0RXUPwG9w64QRArWJYvz0JqcV6wd8rlu34Pg3YRlyr9GTw/pIvOVg02FUjc17X5K2v05pm/wc+5QnXtakUKMxpMxSFKMU70JAjTcbRUrchh0ZKhHaeFTSTYSpUo7qrpzFmKM5fMA+kX/DldZ1w3ZLb0dUj855KszC0sOtvGOhypCouU0CmgplGuJ3mURD973SYJqW/1iQaFsuVtHss3cGcKSYbdTziJlfSruJjsQx8xKXGaPeUcG87WSlqMzbPhYf50nIEHBp9n01tLz9YuwB8/T5FbBjPrQY7OYmUz53itSFOjP5yBiXfnMBMMrxe/ZCXZwvOmEyBcaj4y6/u1sZQ6N1XHKgUCzWm/SO2aiNepN46HP/iY2tcJcJkj+f+/NjE1c/hDo32iER/gmM7tTlx09B2anR3wdomRG2Fqh5YLL6cmatWYDLGIPtzIuZHvzGe+1NLSNrPK8gnMbX0ggm0PKHvGR1X8WnTQeaf3kJKcr4MCPw2/YsOQ+Z/2w9GsGbbn43XwHW4WDLAK/fK4WNn/tNln3Ok0Taagu1/sIUZkh+x4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(10070799003)(1800799024)(23010399003)(7416014)(261028144727099003)(10067099003)(56012099006)(261022115727099003)(261022075727099003)(261026140227099003)(261021135927099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TrLc/0CTRx3zx0xHYiu2dy/IW7k8l9Rp6AcgV5V3j0DHjmmFi0WgQ70CLNu6?=
 =?us-ascii?Q?w1636LjvgSW5LEoTKd4Rw01HIycWYmDcKyOyOp7qlsXDqG6GW0EIkOUBJaZ8?=
 =?us-ascii?Q?pWMYRxNOtiJmrursUJhUP1C7VF4CQz/l2hZDqGsv4bZFZzyW9q8ikz5xJTNp?=
 =?us-ascii?Q?17CJtfLOS6AFGShERZeg32wd8RtdG+PC0WYaMpGl0UERPAnl9OaN/kJ4r0nU?=
 =?us-ascii?Q?bpDGeyS4Yn0Z8OL3to2tFg2LNxTvXdiMnS501G8ZHiJ5Y0qdh+qrw0irBi18?=
 =?us-ascii?Q?YLW1fISVnnpPonJoeCcJGO2+Bqo3FK682I0JQuMcldHLarwu48tSXst8DVed?=
 =?us-ascii?Q?8T2FtZu4ALjndIw1ytzo6Smhdwo77HXSlnQKHC9kjz6eyXy+gX/yNKPKDkk5?=
 =?us-ascii?Q?JvR6Z3nJeNAZmk2Y0zjkp6cqL0MMbiH3tmELAE7pZ/5MDAzP7ddS8+vwgqSA?=
 =?us-ascii?Q?aEH612jnj2BQ73OFtebUc1LJPyqxqvkrWjuJyy29dO06WkqufMsU0lpbjS6+?=
 =?us-ascii?Q?RCxtYjv2Qo/axMCsPbgbQOVusiathG1a5cxc73l2DgvEhzzdMtbBZqFyyg+6?=
 =?us-ascii?Q?BSgtxCGkmikRI/pLR9Q1hoWKElYGsDNFkRojTa0QKjhOvemLXPZnuCUztDI9?=
 =?us-ascii?Q?jrGhHQTP0NP3NQ42Gq2cLN/eyFe/JlDlD5C9ZS21PshLEu3z9qE5rXSv1/tQ?=
 =?us-ascii?Q?H2Fb24CE6tdkTb/P3RyLJ6Gk5hR1duMd1mfUEy3t+4adieCG/Y7hXN/0urj9?=
 =?us-ascii?Q?JiOvkSBVXrMVpw7QOtkqja/8KKoLzckgNxoVU0iKp7i4idZVtg0XBzOEM6jc?=
 =?us-ascii?Q?Si10zcweWmLZpJ+9de4GW6d0r7/rfE8Z3N+WyGnvHsmp/HKpeiV7Or8E/jQW?=
 =?us-ascii?Q?UEyZJMBkQoF4WiG7BFSnATC/sTni9pQCt/pNZR+HG+L/1KPuL5+Kf+y/soy0?=
 =?us-ascii?Q?htNEvOxCB74+hWXjSxd1P4h0EkyV1rKfFMTmNmyMSEqLrOdTcwT3i0Bbvzc8?=
 =?us-ascii?Q?foDa9S/0TujtO7NJG1/6R+S8+hJWJOOLMdEzMJwqQJpACsiq/kLm+tDJ7hoV?=
 =?us-ascii?Q?PFtAu2QM19FJKUzjyLkMXZSPk1n1E6BpDkorJfiDXnPJx5a2+WpSRssf6bo1?=
 =?us-ascii?Q?ZFxMkIRutC46Yw9ajG8en1wAZcC9ltc3NpmnkhWDRS5VnSJsiVsJOFFWjWnh?=
 =?us-ascii?Q?6mVuP7+MXLd7NWr9mnbgeJ7dzbRfaPZNKbNroCnwVv41UZo00qvnPSBal1V5?=
 =?us-ascii?Q?cI2O9Az/CshlszluKOXICQ67dY85F3bkK4MsDRNCUnjLBncg56bYJVSrnnK7?=
 =?us-ascii?Q?6K1okj4m2ivcgtKtT5JakSl2n8F7br/AqFCyMDnruL4jBTkQ0bU6EWj322C5?=
 =?us-ascii?Q?9LTo0pJKfqj9oe0148QJRwXasinHnZ5AywAIUS2wcuQBaJSx58gPZ7/10HYN?=
 =?us-ascii?Q?cAWX/FneyeDLEJMi0X5sWk51vrB3fSY/lK55wGG4Fb4BoT1cq1iAu1KU9gEG?=
 =?us-ascii?Q?AUelE2tbkAVRnQqGcGCJ4eZfyjtFRQMF/SIQcK59qCMsQAVoJSuqBk5l3qWC?=
 =?us-ascii?Q?3n73PqxBhuXVJW3QwExKNyDZvvvsW4dL+jG2u0utE7axbGmbTydKs1UxHdIf?=
 =?us-ascii?Q?M20Z7LMEEL7qPh/adtjbxWMrt0pQu6+Wh2FI3S6g47jKJB+okmM66u/me4RF?=
 =?us-ascii?Q?MmB6lFxRpqepLxUsdroqAlK0ihv2Zm3yqmbiNInR23ZaBKvptWrV04XxQFkc?=
 =?us-ascii?Q?QVuyUXFctB0zLYb8unbxEY3EQYRE1DvP3aWL9cHgaXMBlpgqlqie?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed3008cd-3750-498b-e3db-08df50bff46b
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:02:28.1131
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /N3lmdT82xKuSYUD5CYM89lcffwTV0HGXc0f292z7SIIn74qKsjhynyy5nsCwc0LKhFq3CHiC4zEB6wUFrxj/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9554
X-Rspam-User:
X-Rspamd-Queue-Id: 70F7240009
X-Rspamd-Server: rspam12
X-Stat-Signature: cmwo8gha1ugrtjiibp886fyzj136jfaw
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796248954-955816
X-HE-Meta: U2FsdGVkX1+kuGp0Ku7KgZTINlQjVMcTG/YXfnfsa+O6qADc7QKxZiLJ8jr486Q20/Agb758lXtGX50ZboUNi/+rbHwlaRWxRojkpT/ZP5gVpFfNgtq8F54HDvFWI167CKXI3hwYyOrNd6GQLHyg5F6rA3NwjHQPKSrsPKb1e9Z4Q7tY3kHwKI+0NSgj5KsO8lz4qYI1ipAm7ytKHsW7DcbsIRI0/sgt2Dg5HNwN8MXtssvJuUo0vJZMgJOfWwdCg4m1ZWoRkBH26c33+nZyvKb1gK23g2fFgk/WqcWsohvtzRsPVEd3QqiXacICVhPfDCMNrZsuJt20G5IGVudzn3bK/8iCdt0bV9mS4Ou3wNYN7qCd70x5mF0fq/bhxEIEJprBWQ/WbRKuHj2TenO9XkklJdfUC2suJdJpnpck4SasPSldbpzXeU1fXF6bM9jOIEbZczcPfgnvko2b9je4kCyXG9UeYlrgitrjWEP+hwQ9JvwoJKVFJjv4Q/Vzyy+irz75/4JHsVUYKthdrxO+T/PPG1Jmr25TnuDKaIGXl2M5CGKOwqLRgV6eeN+PZb9jXjSi3m4jwZOxNIrEKFqJVqPO/08ZvXAqrLqv91GkniTSZwQ4X0PoQy2etRphohCmj/tECY6RS/yQjeLmrJeGGTxdjB8tWiDHDFtlVAhxh+vcwujOENk/DZUIJaf2HLVfRfT9HSq1kqtOE1ygWInxaVjHbmTJjNaJY1AVJvtu4xTyOhJwUng57r6pGziKLFIoTXxOEIuy7cf2w8ePLDn72r4ymSi6N9BejJsy1M83pVg2TLJItPTWwI9d8IPKfQWd59n21R7k5lB3AgPImuJda2bbd7j8k5/viI0AtITw7fLEsDyOrk3NHMgIhU+LHmTSPg1ooJTx6Upbu6OZOmlstNZouZ82i60Hpr6Ldl9yQBaJV+FwL/Sl4psBUe+278G4ASlz0fpwlRrcB5X9moA
 GAl9LBzf
 zw38G1B0aF2UFWXQBGVNQVAUZb7Wh6QItd8Cmq0wAbEUge3FXMzqXjTOz+JD4TiPZ+RQdmXzlC4HnRqE/K+pOgJYWPOvjJYW54/JdYKh3qpMnlybxuqHe++xQ3FdHayRAj89CU3NYsv2xsdQFk3eWuynirhw8zBbc4CoQEilAv7wYNBktGQtGanWzPTunBaYDwEijGFQck7sMj+oeeeFFoPHpt/V3AtzO/JTJUGYvO9+zr77Zje5AvtP8h6JbPDtSiOJZqnY1k1s6x9leGgc9JZQ78OA/7iP9Mxi1ZlTdMqsLY1Z0aqUftz3qITXk0CV+UKz7CgRWQIr88k6z9icL/mdodpBnquy7Fn/2Ur2++OppvWUt0jU1dzH1suRJ50NFLG4GmgIgbiEZfLV0L62WOv2aMb2Oenf4HR0yWpIBUqHriXPOQFqqBMpaHf1leWmaH9+gMuKJEjnigTU3ElzLb4yBLVTtHjaIr2rx1SasBB076jFfyLHbLulskovxTe9NpFMV59kPFNoOGdXvfwcQB4mfbKymRxP5S4wEgg5mQqA2DG2wH1Y1qFlEz0NQVisJk7KMwcvMep79q2F/PhCQ6VzHs8T9PY8qsFfv4jQgqnQlKufmT5JYQuK5+6ZiLbMnRlfxyuyI4+xgmNe2znX+PlzMWxXwQhIdt+UdznSptlH3DdIkAV9XoRXoyq8jooST7mnuN7eO/n+711f/xX6eL0z2ccIq2uYpKk/+kG3N1D0ZVUYU31H24GLbzFy8WqbahWzocQylof/oa0Hrbgr5BTMkaxoO7NjUj/fO1MQ6rHzbc5im8NMa31VgCMnahiDZ0/Qt1lLDAF0tlrCwj0kiBqeOTCEox8hisRDtzuUQY3WsEFZ45sPaz45hwMpxJvKie9KSBf7bqcnkF+hhFQSpWaL8KA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 08:50:25PM +0000, Lorenzo Stoakes (ARM) wrote:
> Yuri - you may have missed the below because it was sent as a follow up to
> original feedback, thanks.

I tried to answer this and some other questions, and summarized it in the
html here:

https://lore.kernel.org/all/aw8XThqaTZg_yJWR@yury/

I'll walk through your questions inplace.

Thanks,
Yury
 
> On Mon, Nov 30, 2026 at 12:20:00PM +0000, Lorenzo Stoakes (ARM) wrote:
> > On Mon, Nov 30, 2026 at 11:51:02AM +0000, Lorenzo Stoakes (ARM) wrote:
> > > On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> > > > Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> > > > nr_node_ids describes the runtime node ID usage.
> > > >
> > > > Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> > > > actual number of nodes is typically smaller. All nodemask functions
> > > > currently refer to the MAX_NUMNODES, which adds a substantial overhead
> > > > on every traversing operation.
> > > >
> > > > This series switches the kernel to runtime length of nodemasks, which
> > > > also saves up to 8K of .text for minimal config, and accelerates basic
> > > > nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.
> >
> > Also, in general, this cover letter is pretty incomplete.
> >
> > What is the motivation here? Is it purely cleanup?

Cleanup, performance and consistency considerations - all are on the
table.

> I mean I don't think
> > anybody's hitting perf hot paths because of this? Or did you encounter something
> > in a real workload that was impacted somehow?

It's 4x faster in microbenchmark, and 5% faster in set_mempolicy(MPOL_BIND)
test.

> > 8K of .text being saved is also surely neither here nor there also?

It's 8K of kernel image, which means L1 cache memory almost
automatically. To me it's definitely 'here'.

> > I think if
> > it's a cleanup it should say so because 'saves 8K and speeds up operations
> > nobody cares about' isn't hugely motivating.

I'm OK if you consider it as a cleanup because it's a nice cleanup
after all. Some other people, including me, find the performance and
memory improvements significant.

'Nobody cares' is not a strong argument, can't address it.

> > What are the user-visible changes?

I tested the performance of the obvious target: set_mempolicy(MPOL_BIND),
and it's 5% faster. LMK if you have other tests in mind

The other user-visible change is on the ABI side. It was discussed in
the other subthread, here's the summary:

Consider a machine with MAX_NUMNODES == 1K and NR_CPUS == 8K. The
actual number of CPUs and nodes is 2.

Then when you pass cpulist "0-3:1/4" to the kernel, it will correctly
reject it because it refers non-possible CPUs. When you pass the same
as nodelist, the kernel would accept the request because it checks user
input against (quite random) MAX_NUMNODES, not nr_node_ids.

The worst part is that if you decide to trim MAX_NUMNODES to the
actual number of possible nodes on your machine, you'll have the same
nodelist rejected after reboot.

> > Is MAX_NUMNODES retained and used for something else? How do the configs change?

In kernel it's only used for nodemasks. Kernel config is unchanged.

It's not exposed to user via kernel headers, only with NODES_SHIFT
config. User can also check Mems_allowed in /proc/<pid>/status to
calculate the possible nodes.

Before c4f392a35c4f39ebb2c ("nodemask: reduce bitmap width to nr_node_ids
in __nodemask_pr_numnodes()") it printed the nodemask based on
MAX_NUMNODES. Now it's switched to nr_node_ids.

> > What testing did you do? I do worry about somebody somewhere making assumptions
> > about MAX_NR_NODES that this potentially breaks.

Check this for testing:

https://lore.kernel.org/all/aw8XThqaTZg_yJWR@yury/

I ran my AI against all popular distros and apps to check if they
refer MAX_NUMNODES, CONFIG_NODES_SHIFT or check /proc for
Mems_allowed.

Some container (Kubernetes IIRC) refers Mems_allowed, but it's already
switched, and nobody complained. Some apps have wrappers around cpuset
interface etc., but nobody explicitly makes requests based on
MAX_NUMNODES.

> > Also can hot-onlining CPUs or weird CXL stuff break anything here? Do the locks
> > suffice etc.?

nr_node_ids is set at system boot. Neither hotplug nor CXL can't
change it.

> > Asking claude to dig in it seems like it doesn't touch anything like that, also
> > probably worth saying that in the cover letter too.

Codex agreed.


