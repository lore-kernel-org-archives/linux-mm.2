Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9512B606A33B
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 05:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xg1fo7uC
Received: by kanga.kvack.org (Postfix)
	id 61C4B6B00EF; Wed, 23 Dec 2026 00:19:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F3826B05B0; Wed, 23 Dec 2026 00:19:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E0926B05B2; Wed, 23 Dec 2026 00:19:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EA81E6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:19:14 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4573F1405F8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:19:14 +0000 (UTC)
X-FDA: 85574094228.30.C37E4F3
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012044.outbound.protection.outlook.com [52.101.48.44])
	by imf11.hostedemail.com (Postfix) with ESMTP id D9EB44000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:19:10 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=xg1fo7uC;
	spf=pass (imf11.hostedemail.com: domain of KPrateek.Nayak@amd.com designates 52.101.48.44 as permitted sender) smtp.mailfrom=KPrateek.Nayak@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798003151;
	b=2pCNlTUzW9/1Bv+02ttvMkSk7MBjlHeOXCD29IS3SkNR1wnasnoARhOe312N3NIqG/y+OU
	+yf2Af/nFrp+AWPFDMzVa7hkwl4+tXXtWVunurWfVc+yKvuxs7svbqUq8SpVdQQsheRiai
	cTXUFE89h6flyKb5ahEEVxUt0AUAuqI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798003151;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rPs8aStODKKgqgPP521sn7jvhxnGphlI1bBszUDFgRw=;
	b=LPjW5WmBstSDr7VF8jvx8YScXYiHUSDimDz2un+LZKRrc7xAhpr7Pv5vpp5+yXRoBwRBCJ
	UeRCiC7Rb28uYo+SGNCUNvtwdeOEH1FVz+M1LpRijtSUIerC3ASTOp0ZAK8YU8QA/npomc
	sL8M6E8bLexkycnnUIZ1IRSa4vOFfiU=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=xg1fo7uC;
	spf=pass (imf11.hostedemail.com: domain of KPrateek.Nayak@amd.com designates 52.101.48.44 as permitted sender) smtp.mailfrom=KPrateek.Nayak@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eo8g63s7H4/1Px7sYYHCe/k6FfLPhNhc53ij3L+d/X/+ot65QF4V+02xJSAmanEqdHtGmTYg2NBxO6JDJtSTg/932pPQtWu4GAgHvhwC7uDF0Ca9ZQT/x5vZ/h4OgdclhTT3d4Jc57HtFGFlnhTqyqwxV+yillOnFz6S05PUdjn0CprS/f7Acxl0tKf8mag5Ae5K4VQqmb/B0z3xHObcCX7beIsx2m5tavFeP6+lJ3g2qe3m3U5ivty+gUtR6Z0tEnnQWYjpJm10854KnQBD7QijRmqRAFUk7kIBJ+ys/Xt0INw5+m93oYyQ94CbD+nRHVUo6nmt4rZVQ6XXW9pqMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rPs8aStODKKgqgPP521sn7jvhxnGphlI1bBszUDFgRw=;
 b=cOUT54jItxhVfhxPx1/TKkqmsh9ZbCpye7o4Uyv4Mm+LmIkNUWUGC7V6tNzrsQEXh0yVzS4Cyrb/Lm1fgaAceH+3FNZ1FTPDyS9zCQ/sxM4T1/BkxymtaDUBS24+VqlWqZ/EOP8JVeXvegj87QFO/dSSeL893hjGSE/NULgyl3ykE0M3q++ByzK/VdzY4H85Yk68ywxocQwe4HS3aLf+Gq0xEBcxhVll8rLG6/HaQqBEQbD5/1nMgqT4TSIiaEUZdKIQ3ZtoBeUjTXMXUoW9FeXQiU0+tbtpBfG8/HDNrV+xEiI7mMQeAtadr/cr7oCSnA4DyXTAe7MvBP7mipG6wA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rPs8aStODKKgqgPP521sn7jvhxnGphlI1bBszUDFgRw=;
 b=xg1fo7uCJDvH6WAp9RxdYVxbn84hfAtwUSGCBiqYcVo+7aJ2G7ZNE4fKdD3ThTu+vGiALWjYcRtueYCKmZOUyRgAiKpHpHdvcOPwnTr0TA31lJnA+Gmz4TcAMXJ7KI45I34cw0z9czFExZ/PxBJ45u5iiPF6DixhS5WzPQmoAQY=
Received: from BN9PR03CA0440.namprd03.prod.outlook.com (2603:10b6:408:113::25)
 by CHBPR12MB377964.namprd12.prod.outlook.com (2603:10b6:610:403::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 05:19:06 +0000
Received: from BN3PEPF00022BC6.namprd05.prod.outlook.com
 (2603:10b6:408:113:cafe::17) by BN9PR03CA0440.outlook.office365.com
 (2603:10b6:408:113::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 05:19:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BC6.mail.protection.outlook.com (10.167.248.219) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 05:19:05 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 23:19:05 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 21:19:05 -0800
Received: from [10.85.37.185] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 23:19:00 -0600
Message-ID: <7ca918e4-e0ae-4410-98eb-982a9c43a3bd@amd.com>
Date: Wed, 23 Dec 2026 10:48:54 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v3 4/6] sched: Apply rwsem holder boost to the fair
 load weight
To: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng
	<boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>
CC: Waiman Long <longman@redhat.com>, Dietmar Eggemann
	<dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall
	<bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider
	<vschneid@redhat.com>, John Stultz <jstultz@google.com>, Suren Baghdasaryan
	<surenb@google.com>, Christoph Hellwig <hch@infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
	<linux-btrfs@vger.kernel.org>
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-5-penghuang@google.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20261217170850.3003141-5-penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC6:EE_|CHBPR12MB377964:EE_
X-MS-Office365-Filtering-Correlation-Id: 986cf23c-eb6f-4d97-d36b-08df60b443e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|22082099003|18002099003|261021135927099003|10067099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	pT4s1zeFxUB50OM5D11Y4BVqrHxWl/Amn6/8GBdqwYSinVrF+IBPQQyCueuATy4RdPBrzNCKDdPCK8Qlo8S4UgoDOkzIvhSWQ688AncUew6c5VeSaOq5gsne7rBguG+vSW6u41Fc2d4JHvSZaTpXAS54LBvUkl8YfNkejYaDxX6f7VhCgMPSovzLdlJ2BRWF/Z1QkFr1vBaVgbjp19duzp0kkgQyZQIBFhMNtI1H6w3bbewaK0DN7f0Ro4EYE1qcvlMzCXtS1Ri2/VN1eCtePBT3m9uxd6aMAOvnW4tFytuzWaYuFCQc3kmMmYxCuRs26UyYu0mtyJcWhXN0t4zuv2fSlwtHynKUT8eHNLhyp1MG39v/5wFPIosZ0rzNb/Cds28r6a7HXIOfloD7MvkkaTm+tWaeUZmXxTEPXJxA/xf1ukoxbbqWdwIIrTvFFgnVAXqBaira+hA890ytR8roqYLGIA1oGDBLfnyZiYgKMssYaSfM0Cn9lSBVw18FwTzR2Y6W6m2Y3fJ1ISQ8gBdrFNvJjry1fXoIEDXJCBA5dRwrUhkvcZ0tXuaRLngbRITasfYAfyLwyqWivL9d6t/KXtu3PUeUttBTI/gI4OpANGvJoOt+lfhyZPOLbvJBqDAUfYJ1GD76kahLo9p7rj/MgOh8jaO4QIG61KM5RKVZrDfDE8iZmRegwDOk7+J2DylBvZSupqDYpuPnu570aYvC7A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(22082099003)(18002099003)(261021135927099003)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZYXtVqEe091J93WoXe65Mi4ITX9i7BkirucFXXk5/sB5G1mWmoQBRX4W2Wl+LzPCvCumHJbBV8kfNUVrqFZobIp/7VLkEQG4gjA98Irnpz/Smwg7TnCT3gD/VkLBMLQaHih1mbu0HhlOsGSiDbIOKVD/dX/Y9Xx38YX1I1P89VTZ3X3JDDwypIv+mmklFqF82IzqFt9zYkN50gWSTq23n/PtVEj3ybEeD7lMuR0oJtdDFyWFTmWv3W1CPLdQ/20PsCNX6RJleGuh9+zmy8GSILu8bIJwvGwOfC5W+P0xBuqtSkEYUw75klVWiW0yXSDJBfg+pNw6KKvviuYxxjrshZ2fhgO0PrO556YpkwbTS88mWYjkEqhLGyplTZ0Z43lsa8IVQ8QFbZTCX/atqsJMvp+spZvvAB1x0kPZEZFTVXAA0Qfk5td444YAE12ZZtwG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 05:19:05.8655
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 986cf23c-eb6f-4d97-d36b-08df60b443e0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB377964
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D9EB44000F
X-Rspam-User:
X-Stat-Signature: wdqd7ggdb87owr854z3acsriozpmfiez
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798003150-749254
X-HE-Meta: U2FsdGVkX194eKzYdKQWzFrIN1F8R0O1Vv8FmyOk19fq+R/BaGNuvlDP169KJlMsy90+Y75lDMx2idg/0wM+4SzBen9zF72gvSGABox6s0sL5SjDPKJHaN4pWA6pMIEKaRXfhgCpHZXFH8UtaNqL1vQX1qbyYic2s6noW18JuabmKyapYqUtFr00BuUGttX1/Wne9rEkhsXtw9nhxTzoYEa7XTHUMGRcibyg5/S7cpVgpZsFwZDwlBhVRzpLnBJFN9f3StNv94j2UzMA/Y4JmuwgiYY6+p3+SRsanoXKpiQzGciLi8pm0CybCcJpGKKfnflfMHZmxye2tPrvY6WSFhp/XmPRpaliqwf1WKlvW9uYthE3Y5KsF9syswcakj4RL/HsKmZujPUxIOVbJViYRF70+VYRSXVHKxN6pZ0I6Bfz8OseslXqI8KWsJec02jLHIXKh49B7XTbRbz0+Uuup4ZPOI0sdo44CgfQ5hZw8qczOAbVY3UDdJhqteD9Ek+PxiUHPs36yC03pCVqdayAAaeA0xVUzDb/F3723t6ZZG0inGeGxPOQt3+LSqQG21HVcxndkJbP/NrviEdNSZAKZgfSwqTQqE9XgG2dy4EZaHj+EE+rMD+u0xyut4QP+37eFF2ac9z7Oww0VudzJNKO6hhYwwQtieTUXBEVazIBREP9iT0fTgMhOAr/IsxLxHqRSiod3+70J4OAxFULhKjhd96n8GeBM/+dMEr/Z29Ug98Wb4Sekqk08bKEWUc4Y+GBqY65XoSnJYgzJnbc1BAeX2vbTldB9c2zJprLh/nUWSzgyWTdUjQpj6Is7N66HIigy8Q4avgK2Mx3Dnzf2lEkuDAA1LsWjUouhT6XawlAWYgxvq5oJLT5BtqHzfyXKnLxG4tyNxIhyiaDvT1NZfQHjKNJz4Ln4T/G8nj0ttox9RuEoLEfqz1pCu9uBEArr81K4wHxb5749R0kpbLRXMR
 txVU+cRe
 2WFoxanH7PXrq8MWCKr+SlKBlXUCHYxsn+vI+r/isXx2iuh4gzQ4yThTh7nYLnpXYnx4nGdVOLaYPRyAnsBrCjyrYWTpZGyIr3ZGbzZcmFh61iYm2NWtujDK8YXyqfeCHx//h2UomuEDkZ90fkgThwurSDyyu2yQlzeukJ5rxXquKRA/OpL94siiRpvo+uaTdpotx47+uTI+iJ/s/ItlNIflAAqPqjyt/om17BB6Xy3yldMg/9h/zqoj4cLQCfkGDbl+4yvpBQuDLjV3ey+5CTnKVlzD/n87is0DEhkJH5cI61+aDNBbNpJF/6sXLrGMLLqcm3fN4VeSQ9EgiZrMZLGMAd2zubYSjik0ZxB+c+c5hvQ698DyKaqp7i+P9tvhkLX//lhmEFZufk2qSn8S2bCx7QCM0PoF90jKT5bM9/hs+weoWCwu/YvJq1aumZzNh65H/QMWgwlo/8SsoRbkmSeL8y0zhAqWNfRS9B6gaxTeiJjcy2VK7Ft2GX52ytRekLk4YY48p8xNUyjJ5LfFI8tVMldyxOyjMpCJenyW0EOwMjaqIkddz3Yn7nwAom1dWP6heYzegwM4FtfTFjz8R+HX/0Mj02C3UjeFg/mwM3+xpds9m3S2a0ynhJPxquFBoBZUdSpIV2YXtQCi4+hb9UGyJGWEuzC5u6Wkm22nnjUq/dyWiMyuOc7zmMURrgE+5VDw0p87PXw+jueAGcQraVHlcuCSIpZjPB7Gxl7O1r2kFXCw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Peng,

On 12/17/2026 10:38 PM, Peng Huang wrote:
> +#ifdef CONFIG_RWSEM_SCHED_BOOST
> +/*
> + * Recompute fair task @p's load weight from its held rwsems without
> + * touching p->prio, so rt_mutex PI and syscall priorities stay
> + * orthogonal.  Callers hold @rq->lock with @p attached to cfs_rq->avg
> + * and not running elsewhere (see struct rwsem_sched_boost).
> + */
> +static bool rwsem_boost_reweight_fair(struct rq *rq, struct task_struct *p)
> +{
> +	struct sched_entity *se = &p->se;
> +	struct cfs_rq *cfs_rq = cfs_rq_of(se);
> +	struct load_weight lw;
> +	u8 best_slot;
> +	int new_boost;
> +
> +	lockdep_assert_rq_held(rq);
> +
> +	new_boost = rwsem_boost_calc_prio(p, &best_slot);
> +	if (new_boost == p->rwsem_boost.prio) {
> +		if (best_slot != p->rwsem_boost.boost_slot)
> +			WRITE_ONCE(p->rwsem_boost.boost_slot, best_slot);
> +		return false;
> +	}
> +
> +	/* Sync @se and its cfs_rq PELT before reweight_entity(). */
> +	update_load_avg(cfs_rq, se, UPDATE_TG);
> +	WRITE_ONCE(p->rwsem_boost.prio, new_boost);
> +	WRITE_ONCE(p->rwsem_boost.boost_slot, best_slot);
> +	calc_load_weight(p, &lw);
> +
> +	if (se->on_rq)
> +		update_curr_fair(rq);
> +	reweight_entity(cfs_rq, se, lw.weight);
> +	se->load.inv_weight = lw.inv_weight;

This boosts the task weight here but ...

> +
> +	if (se->on_rq) {
> +		struct sched_entity *gse = se;
> +		struct cfs_rq *gcfs_rq;
> +		unsigned long weight = NICE_0_LOAD;
> +		bool has_parent = IS_ENABLED(CONFIG_FAIR_GROUP_SCHED) &&
> +				  parent_entity(se);
> +
> +		for_each_sched_entity(gse, gcfs_rq) {
> +			if (has_parent) {
> +				update_load_avg(gcfs_rq, gse, UPDATE_TG);
> +				update_cfs_group(gse);
> +			}
> +			weight = __calc_prop_weight(gcfs_rq, gse, weight);

... if that task is queued on a hierarchy with very low shares, the
proportional shares will be pretty much the same and ...

> +		}
> +		reweight_eevdf(&rq->cfs, se, weight, true);

... this reweight will still keep it very far back in the EEVDF pick.

Consider this hierarchy:

     root
    /    \
   A      B
   |      |
  T0*     T1

  A, B are two cgroups and T0, T1 are two tasks.
  *Preempted reader

Now, boosting T0 on A will have no useful effect unless the whole
hierarchy gets a larger proportion of CPU time. In this case, the
total cgroup shares of A and B decide how much time T0 and T1 get
on CPU proportional to each other.

If the total shares (tg->shares) between A and B itself is skewed,
making T0 more loaded will have no effect right?

This is why proxy execution migrates the task which brings with
it the full hierarchical proportion and only then does the
blocked donor boosts the preempted owner.

Your scheme works well if all cgroups have equal weights and
making the task more loaded will allow cgroups to grab larger
proportions on local CPU but if you have skewed cgroup shares,
you are still in a pickle right?

Am I missing something?

> +	}
> +	return true;
> +}

-- 
Thanks and Regards,
Prateek


