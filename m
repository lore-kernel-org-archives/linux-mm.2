Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9554560A263A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ae1Aboji
Received: by kanga.kvack.org (Postfix)
	id 465996B089B; Thu, 10 Dec 2026 10:47:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3EF0E6B089C; Thu, 10 Dec 2026 10:47:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B6C66B089E; Thu, 10 Dec 2026 10:47:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6D7696B089B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:47:08 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D48278077E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:47:07 +0000 (UTC)
X-FDA: 85528502094.12.63A3014
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012037.outbound.protection.outlook.com [40.93.195.37])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6E71020003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:47:04 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ae1Aboji;
	spf=pass (imf03.hostedemail.com: domain of xinmengs@nvidia.com designates 40.93.195.37 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796917624;
	b=Qa/giu4acXsTTlwQ22eaPUEYkphnOeeLRISV4TkI9UW+QynVk5A6+Qx8Dl5jffF+BH4FtK
	paC3RzQE8olrvcArXIU1y8D16JpmoJLdZLdqd1Go1qOxNW0EGp26aoT5/+/5vNKma3nMgO
	inlpr+GiyDC3uXBtGABYCt0Hzot9dho=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796917624;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zGYwnVHfGltn3npC+nkME/Y4Gm/CexzehyJbJ1GCNO0=;
	b=NULW22E4ziQpavn0RCGaE/LCU/lcaESbJ5gNRlvVVlHwDIzl43YcjhgNYEeHPIymjjST3g
	+MeVzQs5q8q1+KocXcFP6ZZJU2CBhcwxHLiHVHMMWgScRSGC6viarSaVFi2MryNs/KvzP6
	IUkVm68oNf6Z55G/ovG2FUC5HbtoUcs=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ae1Aboji;
	spf=pass (imf03.hostedemail.com: domain of xinmengs@nvidia.com designates 40.93.195.37 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W+4+YAYGu2KegkUjfI7PU+l4OjBzJYM5TPh85/JHeIs8utPvOrCaa4Ku7wIrZGYaBqpu79LV6062Ut8EktRj2tAQiE1PKRQn/KQ7hN/Hadqwnv29GIbhi7ih5/Sbyt7LQzzsf8Y/eKBLkAStIDik2z2Wt5wrDGx1HIvDAHvrMQ/qegZfMSBccd9fZnEAHS0j5i9UGvpDStNQv6GMq1jXwj0/xaJGBjb19n8QTDEdmF2QgA2iKqjM/Lmyzne10os5Aaaf6/xcOrWNFTNf+fmXRoHsuKK0sEQ9ucgYgsQKjkEKglw9jP85xH59gMb6+caExAGssB7bwYjG9eEzckLOBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zGYwnVHfGltn3npC+nkME/Y4Gm/CexzehyJbJ1GCNO0=;
 b=eaqE6zydFfc6ah0LNmu1pkAfQAYXpim4QduAlwe6gvjzgq3BVpKPpmT2zDO1P1cYfGkeh7hoii4/NvPDpNJDqqnzo1A0QjOu+SbwynFcVd7Sm3I20PE8BGEHfYZYlJ8dzW8bpKflnnnjfnOawF9FXiCchAVCnv+ZPpZQL5ifjB34Ag54D18UoyXCbSDvPIbvv/hT8L+C8VQIz0zjAYcD4wPcDV3lUOcGdC7ud4yOGYy93UXOAsNQZP8yH5UJ6h6XiBT5MRuG3EeuevJPDbh4RRvCYB9DWl2QyJgN2PWxoAV3PUN6a61r8X3kUkdE4DBXoIRXbSS0R1bmr9JYPY7S/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zGYwnVHfGltn3npC+nkME/Y4Gm/CexzehyJbJ1GCNO0=;
 b=ae1Abojiwrr3hmUWtw1aw6aTqqWd1EKMdV8R6GL65jDdAIj9Hd/lCBOujnukwBOYxuIP//GFea5BpQq8cTPjluDufucepCoLD/J19tanTQzfGGkqMEk3K6lVBzSdS5b1rdC/Vl/YLkFNl3fvGBQdsOLXnRMA72QVauGmfkPJ5LWurF5FaNMyUtcH1jTF1bexpk2SPAqvVgRQOnqRPKod4fwrptwAoIW/8cLAtNOq8XSHfmXY3w8pHnc5e3uwsm7fahO6udhi4CNtFOMzJQe+/saD/02EPD0uEk155vyxd+Qn+mcBncaqmk1AvAjWWcfTPCQCV+13OSYkIqDHfSh0PA==
Received: from PH0PR13CA0016.namprd13.prod.outlook.com (2603:10b6:510:343::28)
 by LV0PR12MB980390.namprd12.prod.outlook.com (2603:10b6:408:3ef::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:46:59 +0000
Received: from SJ5PEPF000001E9.namprd05.prod.outlook.com
 (2603:10b6:510:343:cafe::5e) by PH0PR13CA0016.outlook.office365.com
 (2603:10b6:510:343::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Thu, 10
 Dec 2026 15:46:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001E9.mail.protection.outlook.com (10.167.242.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:46:59 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 07:46:35 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 07:46:33 -0800
From: Simon Song <xinmengs@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
	<rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
	<linux-pci@vger.kernel.org>
CC: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
	<skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
	<boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
	<lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
	<tmgross@umich.edu>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
	<cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
	<alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
	<kwankhede@nvidia.com>, <targupta@nvidia.com>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
	<boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
	<work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
	<kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
	<peter@colberg.org>, <xinmengs@nvidia.com>, "Liam R. Howlett"
	<liam@infradead.org>, <linux-mm@kvack.org>, Lorenzo Stoakes <ljs@kernel.org>
Subject: [PATCH v6 6/7] rust: vfio: add PCI variant driver abstractions
Date: Thu, 10 Dec 2026 07:46:07 -0800
Message-ID: <20261210154611.2648364-7-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261210154611.2648364-1-xinmengs@nvidia.com>
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E9:EE_|LV0PR12MB980390:EE_
X-MS-Office365-Filtering-Correlation-Id: bfd6bc87-50d0-4f6f-6743-08df56d4d373
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|18002099003|22082099003|261028144727099003|261102125427099003|10067099003|56012099006|261102130727099003|261026140227099003|261021121427099003|261022075727099003|261021123027099003|261022113327099003|261026121527099003|261022105027099003|261102123227099003|261009223027099003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Xdlsfl6/aMq/gjN6qfs6ta3VYzSn1MFyX/lXoBBnc5jaa78r4ocGGmlqTthGtfoDhIXwTdLgo1hf8juuufhfFPUfA/VztGIUYRwWFydiR7L2wXKWtGnvKb/GJvaVoh2zSBVxfLcS4MFiIPv2ht7CdHhubRfAW+uGjaDsndqRfobaAQcehVOEbB1ye27ytIKyDI0eOIhzvWa7BCuh5MUr0M7eO8/s1ja37VWTIDvexqN0C57HdNxKNNbDkTefuKGcwyn0F9kl3z2ekzbZgrJFYW4b/1+vyjbXsBy4dyP+CQ+sxrPD3BtvAl//1QSqZ+wj8Gvdhj8VWcScxdZSBVcTnFACKhPF2jqolafVzGle+AuvqZMftQvzOih1idArC/57IusQpdjpAthbVg+4c0SN0gJNNQ1CxCRvNWhkuh/Iv7Eet7Mqk3ezM5VfcbifcJrUhx0Qce9rnFy5zzUI2O2FN8h3h59EAgT7Wqt92h3l1cnI9HQ6IXfYXYLCXLFUVN+vyZHdRTsFIyXmR5BY1HvU50tb12kXJx0pk/Lx1mdo4Y2DyPsFU0vFdRDsLv/lJAQ8D2Lp4T+/QLFQcZr4feUVPQ9NZAUp2kZ3s+J3cOLQ+dnr+fhKqXhiRs086RpHUqi5R4o4pOvplwjJf8k7HDTW8fEYmoNhfAg1d6XpE/Kr8FBLf+tcn1lBXMtJqpTk+t8lJGWVzix+SKP3ZRkmO0qW9A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(18002099003)(22082099003)(261028144727099003)(261102125427099003)(10067099003)(56012099006)(261102130727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022113327099003)(261026121527099003)(261022105027099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IiiGJcY4AloCi1GBo2r27FLJxQakxdUP+FMmF5Ix3YYSlX5DJon02LMvsIrDLFufhm5jiOfP/zq+zjgcVX4zSxy/JgwhsTxSwowKWh4X6K0HgBQcf28+xVVCpTuL8NzkNIkFO0fa3PZFZzIKs5EtQ78gY/d9KSg+tOLEKL4Ldi+BtYRa98PsuOnKQJRywM+oRIL7DNwwr1JPXKzVEr3IFPmx49NK1SxKuXqRfGGpporx0QAnMIv+Pmx6zAjPaO+rcWpKf0NkSqkWvdnENxRMOtImkqWDDGih+idVNed7R/H4Y4Ig3/h0I5damD6viyWFlrfuot9wN42o6Ov3adCPm6Uz9LV6qEgLbljxfUl2brVBdgQD95ryczyh1TrUh9agu+oGyDycrMLL7X9zUqlGZMerFfRds6IqeWjjPPCYTjSNeMeocJm3AHZu0G+tOOeb
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:46:59.0247
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bfd6bc87-50d0-4f6f-6743-08df56d4d373
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001E9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB980390
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6E71020003
X-Rspam-User:
X-Stat-Signature: 7kxj8km481nx4uosew5se9pofubhxyu9
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796917624-226155
X-HE-Meta: U2FsdGVkX1+bKnGrDO9v00BNACSTkqZdqu5Fap+yJ7g//U8JJWzm8YrRjNCq5YhkzIMmw7UDhAe7r4AB7ACajAMTzIAK2fU/0bGbSBfyIaCPJOLk3LmaBkffQ1gLlNsYbDQYPtUWkG4zU6T0QZDJqSAW1V0wMfK0n/Ilp+EIs5xlNOOVpIvxh35rAhpFg+rRUkW/9HoMFtEm97i9i3PkYG8nf74HYBixNUaGp6HR+tAkcz9nBF7RAZkaWjp+ZMhD8C+Vw+vhpkaYRIN9BLc61nqiaLxpzyNpjI4TYs60JCCmykr8uWXrMEGRfLyCwdxkMrQVpWKCGP23bb7tG1KsbJyfRANS/RFTrj0JJZdIB5cnkfTKvcwyiLfudOPT0o7bYQ/WFt3/XSVpGOYU4lEn60bQ8IAA3uvtDwW/ajHDunOAEMW51QraMpIu+SmOSVi2S3C9pd3Ph6BzMAleZbgVSitlO1Xo4Xm5F7ppupUnKWbr4jvMaNRGb9q/oHprM8lLIlC4Xa6qv7P3YCtbVfNDOiAnVOlP68W9AlATdsPMPN+DtVG+MoipIPojytdW/gIqDzrOjz7YtXDJTGdHYSEYaTA97pKqESctJ8V77wMw9mocaJ5UK5viJK6Xggwe3+FtpAUHrEKHO+//VpzEHHGSIDAhcqqUseWtNvFC+jwdSUNzpRhXh1V0VNMgKSSlp4tSNANICsI2GjFbyzZGw5m/PxY58i/ED68nTrUCSIdfZvabzfL8hgaVG3BM5B0DDCLPnyGl8Iru6aW/PUjohGLitihyiOhpcXxm4PqEjumrx+T0BlnWNYHMy7kFgOkncqg00ecUkWY4Clpgb8OT1l7uUr9VARjHWINsyt/EwsR/yZ1UreNSvwo8ztPM1BhgzhcC7wLwqWmTXtmKfz7DtBhVTApG7T3OGCACwGO5QjXhFL0pGucXskHYBpQNO39qXyLiie7CJtB/LRR0wTF1k1M
 A/30c2cZ
 4s0Gyb0mx8mzDpKUUZfU61ZMdhiM1ui7AdCu59r7tb+o/k3KNILUBzasSDzhR+Fo4yddkscpsE/F7PsCs/Zd1WAapig0vLNqH1vJvLxMLzNF5L8w9raTolvisl3YoxCRH0gqExRWu0mP2k+Bi2eCcveu7RNDerSSTPgmmlpxZtzUYc6hIWo75K1LKDgV5cZ+RuXYxUdKFvAMptDxu6mvpTbM3Ck/nftbRwPYjd0o6G+HXAulpsLXHBEqhEjas/dr9t8tt07rW6/1ASpNHhfKCKfL4tnqX7OAIIdUPxZ5AmvUPrBRphnyBpx2hqTOQS6lk6WhBdTewHpRwH3+1A5Fga9H4v+Zaq1wAeN0GvsuglHonfYODT/Ja/sYOfofM88xjTuAf+zjOm7WaKxtRGmWNZ+/RMHC2GWKFGkqzUPnzb0jqgso6PubC/hgHRnV3kMax6OddGruGRsASGFPKoTQ0av21IqrkJKtDo7dlyrKzmUpJBS0yfsAQ88/OgzDqK7k6f4Uvfj/Pm9EmISiLP8NK1UQOpqwLXtxB/UE8xAfLAJ6DbSPpR4MnTbD9M2Jg5FV/DMoKpR89aEoX5O1yKbpL3TlA0qAgDDOZHwDnomEo/e2CRUusJOlWD/H8tG8hjytVaKpV1X1IfVjOKXNEhcfKtfRzok77ghB43Uk7LF5r3ijV59Uj0xazlGBplEeHT5ttMnczQdnWlzSgC5nPvnQ3S2C7iThxmh3H4PitUBU8Wq5rVmJQcZf9zth9wN1AmX0poNVbARiA9n/5uUStYDQdNkbWGsUgxsgwI13ivsl6A7DonzbKayqUhO7engxvK5Qdx9laTaoKVqdpTzLQeKwX9/t4GgEtpBPTTv+7DRIInGON9IT0jZWwuzFFBX0y6T+ESo9ctMIk9RUc104PYWOY1vYSJA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Danilo Krummrich <dakr@kernel.org>

Add Rust abstractions for PCI drivers that extend vfio-pci-core with
device-specific operations.

Provide Operations, Device and Registration with separate registration
and first-open/last-close data. Allow open data to borrow registration
data, undo PCI enablement if open fails, and drop open data before
closing the core device.

Let a driver register its VFIO device with Registration::new(), for
example from its PCI probe callback, and unregister it by dropping the
Registration. Let drivers forward PCI reset and error callbacks through
the Registration. Let vfio-pci-core select its VGA arbitration
callbacks. Because runtime PM support follows in a separate patch
series, keep the device active while it is registered.

Restrict core I/O helpers to their corresponding callback contexts. Add
region mapping helpers, and wire up VFIO core support for device
features, matching, IOMMUFD and PASID. Allow drivers to export physical
BARs as DMA buffers with per-region length limits.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 MAINTAINERS                     |   1 +
 drivers/vfio/pci/Kconfig        |   7 +
 rust/bindings/bindings_helper.h |   1 +
 rust/bindings/lib.rs            |  78 +++
 rust/helpers/helpers.c          |   1 +
 rust/helpers/pm_runtime.c       |  17 +
 rust/kernel/vfio.rs             |  17 +-
 rust/kernel/vfio/pci.rs         | 895 ++++++++++++++++++++++++++++++++
 8 files changed, 1013 insertions(+), 4 deletions(-)
 create mode 100644 rust/helpers/pm_runtime.c
 create mode 100644 rust/kernel/vfio/pci.rs

diff --git a/MAINTAINERS b/MAINTAINERS
index 6d3953e8d905..f524d6583997 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29374,6 +29374,7 @@ F:	include/linux/vfio_pci_core.h
 F:	include/uapi/linux/vfio.h
 F:	rust/helpers/vfio.c
 F:	rust/kernel/vfio.rs
+F:	rust/kernel/vfio/
 F:	tools/testing/selftests/vfio/
 
 VFIO FSL-MC DRIVER
diff --git a/drivers/vfio/pci/Kconfig b/drivers/vfio/pci/Kconfig
index 296bf01e185e..a4c8736a990a 100644
--- a/drivers/vfio/pci/Kconfig
+++ b/drivers/vfio/pci/Kconfig
@@ -7,6 +7,13 @@ config VFIO_PCI_CORE
 	select VFIO_VIRQFD
 	select IRQ_BYPASS_MANAGER
 
+config RUST_VFIO_PCI_ABSTRACTIONS
+	bool "Rust VFIO PCI abstractions"
+	depends on RUST_VFIO_ABSTRACTIONS && VFIO_PCI_CORE=y
+	help
+	  This enables the Rust abstractions for writing VFIO PCI variant
+	  drivers using the VFIO PCI core API.
+
 config VFIO_PCI_INTX
 	def_bool y if !S390
 	depends on VFIO_PCI_CORE
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index a5781bc1ea85..06bc8508064d 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -94,6 +94,7 @@
 #include <linux/tracepoint.h>
 #include <linux/usb.h>
 #include <linux/vfio.h>
+#include <linux/vfio_pci_core.h>
 #include <linux/wait.h>
 #include <linux/workqueue.h>
 #include <linux/xarray.h>
diff --git a/rust/bindings/lib.rs b/rust/bindings/lib.rs
index f95295f1b4ab..d4a8d27f7bed 100644
--- a/rust/bindings/lib.rs
+++ b/rust/bindings/lib.rs
@@ -84,6 +84,84 @@ mod bindings_helper {
     }
 };
 
+// Without `CONFIG_IOMMUFD`, `include/linux/vfio.h` defines the `vfio_iommufd_physical_*()`
+// callbacks as `NULL` function pointers, which `bindgen` does not translate. Like
+// `compat_ptr_ioctl`, redefine them as nullable function pointers that can be used regardless
+// of the configuration.
+pub const vfio_iommufd_physical_bind: Option<
+    unsafe extern "C" fn(*mut vfio_device, *mut iommufd_ctx, *mut u32) -> ffi::c_int,
+> = {
+    #[cfg(CONFIG_IOMMUFD)]
+    {
+        Some(bindings_raw::vfio_iommufd_physical_bind)
+    }
+    #[cfg(not(CONFIG_IOMMUFD))]
+    {
+        None
+    }
+};
+
+pub const vfio_iommufd_physical_unbind: Option<unsafe extern "C" fn(*mut vfio_device)> = {
+    #[cfg(CONFIG_IOMMUFD)]
+    {
+        Some(bindings_raw::vfio_iommufd_physical_unbind)
+    }
+    #[cfg(not(CONFIG_IOMMUFD))]
+    {
+        None
+    }
+};
+
+pub const vfio_iommufd_physical_attach_ioas: Option<
+    unsafe extern "C" fn(*mut vfio_device, *mut u32) -> ffi::c_int,
+> = {
+    #[cfg(CONFIG_IOMMUFD)]
+    {
+        Some(bindings_raw::vfio_iommufd_physical_attach_ioas)
+    }
+    #[cfg(not(CONFIG_IOMMUFD))]
+    {
+        None
+    }
+};
+
+pub const vfio_iommufd_physical_detach_ioas: Option<unsafe extern "C" fn(*mut vfio_device)> = {
+    #[cfg(CONFIG_IOMMUFD)]
+    {
+        Some(bindings_raw::vfio_iommufd_physical_detach_ioas)
+    }
+    #[cfg(not(CONFIG_IOMMUFD))]
+    {
+        None
+    }
+};
+
+pub const vfio_iommufd_physical_pasid_attach_ioas: Option<
+    unsafe extern "C" fn(*mut vfio_device, u32, *mut u32) -> ffi::c_int,
+> = {
+    #[cfg(CONFIG_IOMMUFD)]
+    {
+        Some(bindings_raw::vfio_iommufd_physical_pasid_attach_ioas)
+    }
+    #[cfg(not(CONFIG_IOMMUFD))]
+    {
+        None
+    }
+};
+
+pub const vfio_iommufd_physical_pasid_detach_ioas: Option<
+    unsafe extern "C" fn(*mut vfio_device, u32),
+> = {
+    #[cfg(CONFIG_IOMMUFD)]
+    {
+        Some(bindings_raw::vfio_iommufd_physical_pasid_detach_ioas)
+    }
+    #[cfg(not(CONFIG_IOMMUFD))]
+    {
+        None
+    }
+};
+
 // `bindgen` keeps the first definition of a macro and ignores a later `#undef`.
 // The generated `HZ` is therefore `__USER_HZ` from
 // `include/uapi/asm-generic/param.h`, not `CONFIG_HZ`.
diff --git a/rust/helpers/helpers.c b/rust/helpers/helpers.c
index 520df156283c..04436befb5af 100644
--- a/rust/helpers/helpers.c
+++ b/rust/helpers/helpers.c
@@ -83,6 +83,7 @@
 #include "pci.c"
 #include "pid_namespace.c"
 #include "platform.c"
+#include "pm_runtime.c"
 #include "poll.c"
 #include "processor.c"
 #include "property.c"
diff --git a/rust/helpers/pm_runtime.c b/rust/helpers/pm_runtime.c
new file mode 100644
index 000000000000..35edb5e00691
--- /dev/null
+++ b/rust/helpers/pm_runtime.c
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/pm_runtime.h>
+
+#ifndef CONFIG_PM
+__rust_helper
+int rust_helper___pm_runtime_resume(struct device *dev, int rpmflags)
+{
+	return __pm_runtime_resume(dev, rpmflags);
+}
+
+__rust_helper
+int rust_helper___pm_runtime_idle(struct device *dev, int rpmflags)
+{
+	return __pm_runtime_idle(dev, rpmflags);
+}
+#endif /* CONFIG_PM */
diff --git a/rust/kernel/vfio.rs b/rust/kernel/vfio.rs
index 1744bca3f70c..ca83a6a56cd3 100644
--- a/rust/kernel/vfio.rs
+++ b/rust/kernel/vfio.rs
@@ -3,12 +3,18 @@
 //! Virtual Function I/O (VFIO) devices and callback data.
 //!
 //! A [`Device`] wraps a C `struct vfio_device` together with the data its driver's callbacks
-//! use.
+//! use. Bus-specific devices, such as
+#![cfg_attr(
+    CONFIG_RUST_VFIO_PCI_ABSTRACTIONS,
+    doc = "[`vfio::pci::Device`](kernel::vfio::pci::Device),"
+)]
+#![cfg_attr(not(CONFIG_RUST_VFIO_PCI_ABSTRACTIONS), doc = "`vfio::pci::Device`,")]
+//! wrap their bus's C device structure in the same way.
 //!
 //! C header: [`include/linux/vfio.h`](srctree/include/linux/vfio.h)
 
 // The PCI abstraction is currently the only user of these helpers.
-#![expect(dead_code)]
+#![cfg_attr(not(CONFIG_RUST_VFIO_PCI_ABSTRACTIONS), expect(dead_code))]
 
 use crate::{
     bindings,
@@ -26,6 +32,9 @@
     ptr::NonNull, //
 };
 
+#[cfg(CONFIG_RUST_VFIO_PCI_ABSTRACTIONS)]
+pub mod pci;
+
 /// Reset the VFIO device.
 pub const DEVICE_RESET: u32 = bindings::VFIO_DEVICE_RESET;
 
@@ -89,7 +98,7 @@ impl IoContext for GetRegionInfo {}
 
 /// The data the driver of a [`Device`] shares with its callbacks.
 ///
-/// Bus-specific operations traits extend this trait.
+/// Bus-specific operations traits, such as `vfio::pci::Operations`, extend this trait.
 pub trait Operations: Sized + Send + Sync + 'static {
     /// Data owned by the registration and passed to VFIO callbacks.
     ///
@@ -125,7 +134,7 @@ struct CallbackData<T: Operations> {
 /// `raw` is the first field, so the `vfio_device` at the beginning of `Raw` is also at the
 /// beginning of `Self`, as `vfio_alloc_device()` requires.
 ///
-/// Use the alias [`Device`].
+/// Use the aliases [`Device`] and `vfio::pci::Device`.
 ///
 /// # Invariants
 ///
diff --git a/rust/kernel/vfio/pci.rs b/rust/kernel/vfio/pci.rs
new file mode 100644
index 000000000000..460ac2937bd9
--- /dev/null
+++ b/rust/kernel/vfio/pci.rs
@@ -0,0 +1,895 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! VFIO PCI variant driver abstractions.
+//!
+//! Provides Rust abstractions for writing VFIO PCI variant drivers (also known
+//! as "VFIO PCI core" drivers). A [`Registration`] struct allocates and registers
+//! the VFIO device and owns its registration data, tying resource lifetimes to the
+//! PCI driver's binding scope.
+//!
+//! C header: [`include/linux/vfio_pci_core.h`](srctree/include/linux/vfio_pci_core.h)
+
+use super::{
+    DeviceBase,
+    InfoCap, //
+};
+pub use super::{
+    DeviceContext,
+    GetRegionInfo,
+    IoContext,
+    Ioctl,
+    Mmap,
+    Normal,
+    Open,
+    Read,
+    Write, //
+};
+
+use crate::{
+    alloc::allocator::Kmalloc,
+    bindings,
+    device,
+    error::{
+        from_err_ptr,
+        from_result,
+        to_result, //
+    },
+    mm::virt::VmaNew,
+    pci,
+    prelude::*,
+    sync::aref::ARef,
+    types::{
+        NotThreadSafe,
+        Opaque,
+        ScopeGuard, //
+    },
+    uaccess::{
+        UserPtr,
+        UserSlice,
+        UserSliceReader,
+        UserSliceWriter, //
+    }, //
+};
+use core::{
+    alloc::Layout,
+    marker::PhantomPinned,
+    ptr::NonNull, //
+};
+
+/// Index of the PCI configuration-space region.
+pub const CONFIG_REGION_INDEX: u32 = bindings::VFIO_PCI_CONFIG_REGION_INDEX;
+
+/// Information about a region of a VFIO PCI device, for a region-info callback.
+///
+/// # Invariants
+///
+/// The wrapped `struct vfio_region_info` is initialized.
+#[repr(transparent)]
+pub struct RegionInfo(Opaque<bindings::vfio_region_info>);
+
+impl RegionInfo {
+    /// Creates a reference to a [`RegionInfo`] from a raw pointer.
+    ///
+    /// # Safety
+    ///
+    /// `ptr` must point to an initialized `struct vfio_region_info` that remains valid for
+    /// `'a` and is not accessed in any other way for the duration of `'a`.
+    #[inline]
+    unsafe fn from_raw<'a>(ptr: *mut bindings::vfio_region_info) -> &'a mut Self {
+        // SAFETY: `Self` is a transparent wrapper around `struct vfio_region_info`. The caller
+        // guarantees that `ptr` is valid and exclusively accessible for `'a`.
+        // INVARIANT: The caller guarantees that the structure is initialized.
+        unsafe { &mut *ptr.cast() }
+    }
+
+    #[inline]
+    fn as_raw(&self) -> *mut bindings::vfio_region_info {
+        self.0.get()
+    }
+
+    /// Returns the index of the region.
+    #[inline]
+    pub fn index(&self) -> u32 {
+        // SAFETY: By the type invariants, the structure is initialized, and `self` is the only
+        // way to access it.
+        unsafe { (*self.as_raw()).index }
+    }
+
+    /// Returns the size of the region in bytes.
+    #[inline]
+    pub fn size(&self) -> u64 {
+        // SAFETY: By the type invariants, the structure is initialized, and `self` is the only
+        // way to access it.
+        unsafe { (*self.as_raw()).size }
+    }
+
+    /// Sets the size of the region in bytes.
+    #[inline]
+    pub fn set_size(&mut self, size: u64) {
+        // SAFETY: By the type invariants, the structure is initialized, and `self` is the only
+        // way to access it.
+        unsafe { (*self.as_raw()).size = size };
+    }
+}
+
+/// The trait for VFIO PCI variant driver implementations.
+///
+/// Unimplemented I/O callbacks leave their corresponding VFIO hooks unset. To get the
+/// behavior of the PCI core, implement the callback and call the corresponding core helper of
+/// [`Device`].
+///
+/// # Lifetime of the callback data
+///
+/// [`Registration`] owns the [`RegistrationData`](super::Operations::RegistrationData), which
+/// borrows from the PCI binding scope, and each callback borrows it. Callbacks are generic over
+/// the resource lifetime encoded in the registration data, so they cannot store callback-local
+/// references in it.
+#[vtable]
+pub trait Operations: super::Operations {
+    /// The name of the VFIO driver.
+    const NAME: &'static CStr;
+
+    /// Called when the first file descriptor is opened for this device.
+    ///
+    /// `vfio_pci_core_enable()` has already succeeded; if this returns an
+    /// error, `vfio_pci_core_disable()` is called automatically. The returned
+    /// open data is dropped before PCI core close on the last close.
+    ///
+    /// The [`Open`] context is valid only during the first-open callback;
+    /// the open data must not retain `dev`.
+    ///
+    /// Exported DMA buffers do not keep the open data alive; PCI core close
+    /// revokes them after the open data is dropped.
+    fn open_device<'a, 'res: 'a>(
+        dev: &Device<Self, Open>,
+        reg_data: &'a Self::RegistrationData<'res>,
+    ) -> impl PinInit<Self::OpenData<'a, 'res>, Error> + 'a;
+
+    /// Handle a VFIO ioctl.
+    ///
+    /// The default `vfio_pci_core_ioctl()` is available via
+    /// [`Device::core_ioctl()`] for delegation.
+    ///
+    /// [`Device::core_ioctl()`]: Device#method.core_ioctl
+    #[optional]
+    fn ioctl<'res>(
+        _dev: &Device<Self, Ioctl>,
+        _reg_data: &Self::RegistrationData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        _cmd: u32,
+        _arg: usize,
+    ) -> Result<isize>;
+
+    /// Read from the device.
+    ///
+    /// `buf` is the user-space buffer of the read. Use [`Device::core_read()`] to
+    /// delegate the default read; the bytes it has read can be overridden afterwards
+    /// through the same [`UserSliceWriter`].
+    ///
+    /// [`Device::core_read()`]: Device#method.core_read
+    #[optional]
+    fn read<'res>(
+        _dev: &Device<Self, Read>,
+        _reg_data: &Self::RegistrationData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        _buf: UserSlice,
+        _ppos: &mut Position<'_>,
+    ) -> Result<isize>;
+
+    /// Write to the device, delegating to [`Device::core_write()`] if appropriate.
+    ///
+    /// `buf` is the user-space buffer of the write.
+    ///
+    /// [`Device::core_write()`]: Device#method.core_write
+    #[optional]
+    fn write<'res>(
+        _dev: &Device<Self, Write>,
+        _reg_data: &Self::RegistrationData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        _buf: UserSlice,
+        _ppos: &mut Position<'_>,
+    ) -> Result<isize>;
+
+    /// Map a device region, delegating to [`Device::core_mmap()`] if appropriate.
+    ///
+    /// [`Device::core_mmap()`]: Device#method.core_mmap
+    #[optional]
+    fn mmap<'res>(
+        _dev: &Device<Self, Mmap>,
+        _reg_data: &Self::RegistrationData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        _mapping: &mut Mapping<'_>,
+    ) -> Result;
+
+    /// Prepare for PCI reset, including resets initiated during enable or close.
+    fn reset_prepare(_reg_data: &Self::RegistrationData<'_>) {}
+
+    /// Finish PCI reset.
+    fn reset_done(_reg_data: &Self::RegistrationData<'_>) -> Result {
+        Ok(())
+    }
+
+    /// Fill in region info capabilities.
+    ///
+    /// The default `vfio_pci_ioctl_get_region_info()` is available via
+    /// [`Device::core_get_region_info()`] for delegation.
+    ///
+    /// [`Device::core_get_region_info()`]: Device#method.core_get_region_info
+    #[optional]
+    fn get_region_info<'res>(
+        _dev: &Device<Self, GetRegionInfo>,
+        _reg_data: &Self::RegistrationData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        _info: &mut RegionInfo,
+        _caps: &mut InfoCap,
+    ) -> Result;
+
+    /// Returns a limit on the length of a region that may be exported as a DMA buffer.
+    ///
+    /// `None` selects the length of the PCI resource, which also caps a returned limit. A
+    /// device without this callback does not support DMA buffer export.
+    #[optional]
+    fn dmabuf_len<'res>(
+        _reg_data: &Self::RegistrationData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        _region_index: u32,
+    ) -> Result<Option<u64>>;
+}
+
+/// A VFIO PCI file position, encoding a region index and an offset within that region.
+pub struct Position<'a> {
+    raw: &'a mut i64,
+}
+
+impl Position<'_> {
+    /// Commit a temporary position only after the operation succeeds.
+    ///
+    /// This preserves the original position if a read succeeds but a subsequent
+    /// user copy fails.
+    #[inline]
+    pub fn with_temporary<R>(
+        &mut self,
+        operation: impl FnOnce(&mut Position<'_>) -> Result<R>,
+    ) -> Result<R> {
+        let mut next = *self.raw;
+        let result = operation(&mut Position { raw: &mut next })?;
+        *self.raw = next;
+        Ok(result)
+    }
+
+    /// Returns the PCI region index.
+    #[inline]
+    pub fn region_index(&self) -> u32 {
+        ((*self.raw as u64) >> bindings::VFIO_PCI_OFFSET_SHIFT) as u32
+    }
+
+    /// Returns the byte offset within the current region.
+    #[inline]
+    pub fn region_offset(&self) -> u64 {
+        (*self.raw as u64) & ((1u64 << bindings::VFIO_PCI_OFFSET_SHIFT) - 1)
+    }
+}
+
+/// Mapping metadata supplied by VFIO while the current thread holds the mmap lock.
+///
+/// The underlying VMA can only be passed back to the core mmap operation.
+pub struct Mapping<'a> {
+    vma: &'a VmaNew,
+    _not_thread_safe: NotThreadSafe,
+}
+
+impl Mapping<'_> {
+    #[inline]
+    fn page_offset(&self) -> u64 {
+        self.vma.pgoff() as u64
+    }
+
+    /// Returns the PCI region index encoded in the mapping offset.
+    #[inline]
+    pub fn region_index(&self) -> u32 {
+        (self.page_offset() >> (bindings::VFIO_PCI_OFFSET_SHIFT as usize - crate::page::PAGE_SHIFT))
+            as u32
+    }
+
+    /// Returns the byte offset within the PCI region.
+    #[inline]
+    fn region_offset(&self) -> u64 {
+        let mask = ((1u64 << bindings::VFIO_PCI_OFFSET_SHIFT) - 1) >> crate::page::PAGE_SHIFT;
+        (self.page_offset() & mask) << crate::page::PAGE_SHIFT
+    }
+
+    /// Returns the exclusive end of the requested mapping within the PCI region.
+    #[inline]
+    pub fn region_end(&self) -> Result<u64> {
+        self.region_offset()
+            .checked_add(self.vma.size() as u64)
+            .ok_or(EOVERFLOW)
+    }
+}
+
+/// A VFIO PCI variant device, wrapping `struct vfio_pci_core_device`.
+///
+/// Callback contexts expose only their matching core helper and cannot be
+/// refcounted or shared across threads.
+///
+/// # Invariants
+///
+/// In addition to the invariants common to all VFIO devices:
+///
+/// - The wrapped `vfio_pci_core_device` was initialized by `vfio_pci_core_init_dev()`.
+/// - The callback data follows the VFIO registration and first-open/last-close lifetimes.
+///   Open data is destroyed before PCI core close, and registration data is
+///   released after PCI core unregistration has drained callbacks.
+pub type Device<T, Ctx = Normal> = DeviceBase<bindings::vfio_pci_core_device, T, Ctx>;
+
+static_assert!(core::mem::offset_of!(bindings::vfio_pci_core_device, vdev) == 0);
+
+impl<T: Operations> Device<T> {
+    /// Allocate a VFIO PCI device for [`Registration::new()`] to register.
+    fn new(pdev: &pci::Device<device::Bound>) -> Result<ARef<Self>> {
+        // `_vfio_alloc_device()` allocates with `kvzalloc()`, which may fall back to vmalloc
+        // memory, and that is only guaranteed to be page aligned.
+        const { assert!(core::mem::align_of::<Self>() <= crate::page::PAGE_SIZE) };
+        let size = Kmalloc::aligned_layout(Layout::new::<Self>()).size();
+
+        // SAFETY: The bound PCI device and static ops are valid. `size` covers the full Rust
+        // wrapper and is a multiple of its alignment, so kmalloc memory of that size is
+        // suitably aligned; vmalloc memory is page aligned, which suffices as asserted above.
+        let raw = from_err_ptr(unsafe {
+            bindings::_vfio_alloc_device(size, pdev.as_ref().as_raw(), &Self::OPS)
+        })?;
+        let this = NonNull::new(raw.cast::<Self>()).ok_or(ENOMEM)?;
+
+        // SAFETY: `vfio_pci_core_init_dev()` initialized the C device in this new allocation,
+        // which nothing else can access yet. `vfio_pci_core_device` begins with its
+        // `vfio_device`, as asserted above.
+        // INVARIANT: The layout and the initialized `raw` are as just described.
+        unsafe { Self::init(this.as_ptr()) };
+
+        // SAFETY: No registration or callbacks can observe this allocation yet.
+        unsafe { (*this.as_ref().as_raw()).pci_ops = &Self::PCI_OPS };
+
+        // SAFETY: `this` owns the initial VFIO device reference.
+        Ok(unsafe { ARef::from_raw(this) })
+    }
+}
+
+impl<T: Operations, Ctx: IoContext> Device<T, Ctx> {
+    /// Accesses the registration data and the open data from an I/O callback.
+    ///
+    /// The data lifetimes stay independent of the callback borrow, so that borrowed data
+    /// cannot be stored back into the registration data or the open data.
+    #[inline]
+    fn callback_data_with<V, F>(&self, f: F) -> V
+    where
+        F: for<'a, 'res> FnOnce(&T::RegistrationData<'res>, Pin<&T::OpenData<'a, 'res>>) -> V,
+    {
+        // SAFETY: `f` is generic over the lifetimes of the data, so it uses the data
+        // parametrically.
+        let (reg_data, open_data) = unsafe { self.callback_data() };
+        f(reg_data, open_data)
+    }
+}
+
+impl<T: Operations> Device<T, Open> {
+    /// Set the device ID exposed through VFIO's virtual PCI configuration space.
+    #[inline]
+    pub fn set_device_id(&self, device_id: u16) {
+        // SAFETY: core_enable allocated vconfig; the exclusive first-open callback
+        // runs before finish_enable publishes the configuration to userspace.
+        unsafe {
+            (*self.as_raw())
+                .vconfig
+                .add(bindings::PCI_DEVICE_ID as usize)
+                .cast::<u16>()
+                .write_unaligned(device_id.to_le());
+        }
+    }
+}
+
+impl<T: Operations> Device<T, Ioctl> {
+    /// Delegate to `vfio_pci_core_ioctl()`.
+    #[inline]
+    pub fn core_ioctl(&self, cmd: u32, arg: usize) -> Result<isize> {
+        // SAFETY: The Ioctl context keeps this device open on the callback thread.
+        let ret = unsafe { bindings::vfio_pci_core_ioctl(self.as_raw_vfio(), cmd, arg) };
+        if ret < 0 {
+            Err(Error::from_errno(ret as i32))
+        } else {
+            Ok(ret)
+        }
+    }
+}
+
+impl<T: Operations> Device<T, Read> {
+    /// Delegate to `vfio_pci_core_read()`.
+    ///
+    /// The VFIO core fills the remaining space of `buf` with the default PCI data
+    /// for the region identified by `ppos` and advances the position by the bytes read.
+    ///
+    /// `buf` itself is not advanced: it still starts at the first byte that was read, so
+    /// that the caller can override bytes of the result.
+    #[inline]
+    pub fn core_read(&self, buf: &UserSliceWriter, ppos: &mut Position<'_>) -> Result<isize> {
+        // SAFETY: The Read context keeps this device open on the callback thread;
+        // `buf` describes user-space memory, which the VFIO core accesses as such.
+        let ret = unsafe {
+            bindings::vfio_pci_core_read(
+                self.as_raw_vfio(),
+                buf.as_ptr().as_mut_ptr().cast(),
+                buf.len(),
+                ppos.raw,
+            )
+        };
+        if ret < 0 {
+            Err(Error::from_errno(ret as i32))
+        } else {
+            Ok(ret)
+        }
+    }
+}
+
+impl<T: Operations> Device<T, Write> {
+    /// Delegate to `vfio_pci_core_write()`.
+    ///
+    /// The VFIO core consumes the remaining data of `buf` for the region identified by
+    /// `ppos` and advances the position by the bytes written. `buf` itself is not advanced.
+    ///
+    /// The VFIO core fetches the data from user space itself. Data that the caller has read
+    /// through a clone of `buf` beforehand is fetched again and may have changed.
+    #[inline]
+    pub fn core_write(&self, buf: &UserSliceReader, ppos: &mut Position<'_>) -> Result<isize> {
+        // SAFETY: The Write context keeps the device open on the callback thread;
+        // `buf` describes user-space memory, which the VFIO core accesses as such.
+        let ret = unsafe {
+            bindings::vfio_pci_core_write(
+                self.as_raw_vfio(),
+                buf.as_ptr().as_const_ptr().cast(),
+                buf.len(),
+                ppos.raw,
+            )
+        };
+        if ret < 0 {
+            Err(Error::from_errno(ret as i32))
+        } else {
+            Ok(ret)
+        }
+    }
+}
+
+impl<T: Operations> Device<T, Mmap> {
+    /// Delegate to `vfio_pci_core_mmap()` for the current callback's VMA.
+    #[inline]
+    pub fn core_mmap(&self, mapping: &mut Mapping<'_>) -> Result {
+        // SAFETY: The Mmap context and Mapping keep the open device and locked VMA
+        // on the callback thread. The VMA cannot be replaced by driver code.
+        to_result(unsafe { bindings::vfio_pci_core_mmap(self.as_raw_vfio(), mapping.vma.as_ptr()) })
+    }
+}
+
+impl<T: Operations> Device<T, GetRegionInfo> {
+    /// Delegate to `vfio_pci_ioctl_get_region_info()`.
+    #[inline]
+    pub fn core_get_region_info(&self, info: &mut RegionInfo, caps: &mut InfoCap) -> Result {
+        // SAFETY: GetRegionInfo keeps the device open on the callback thread;
+        // `RegionInfo` and `InfoCap` preserve the validity of VFIO's region information and
+        // capability buffer.
+        to_result(unsafe {
+            bindings::vfio_pci_ioctl_get_region_info(
+                self.as_raw_vfio(),
+                info.as_raw(),
+                caps.as_raw(),
+            )
+        })
+    }
+}
+
+/// # Safety
+///
+/// `vdev` must belong to a registered `Device<T>` in VFIO's first-open context.
+/// VFIO must exclude other opens, closes and I/O callbacks for this call.
+unsafe extern "C" fn open_device_cb<T: Operations>(vdev: *mut bindings::vfio_device) -> c_int {
+    from_result(|| {
+        // SAFETY: `vdev` belongs to a live `Device<T>`; VFIO provides the first-open context.
+        let dev = unsafe { Device::<T, Open>::from_raw_vfio(vdev) };
+
+        // SAFETY: Enable the PCI-core side first.
+        to_result(unsafe { bindings::vfio_pci_core_enable(dev.as_raw()) })?;
+
+        // SAFETY: The previous last close destroyed any earlier open data. `T::open_device()`
+        // is generic over the data lifetimes and takes an independent `dev` borrow, so it
+        // cannot store that borrow in the open data. `close_device_cb()` destroys the open
+        // data at the last close.
+        unsafe { dev.open(|reg_data| T::open_device(dev, reg_data)) }.inspect_err(|_| {
+            // SAFETY: Undo the enable on failure.
+            unsafe { bindings::vfio_pci_core_disable(dev.as_raw()) };
+        })?;
+
+        // SAFETY: open succeeded.
+        unsafe { bindings::vfio_pci_core_finish_enable(dev.as_raw()) };
+        Ok(0)
+    })
+}
+
+/// # Safety
+///
+/// `vdev` must belong to a registered `Device<T>` whose first open succeeded.
+/// Call exactly once for the last close, after draining I/O callbacks and while
+/// excluding the next first open.
+unsafe extern "C" fn close_device_cb<T: Operations>(vdev: *mut bindings::vfio_device) {
+    // SAFETY: `vdev` belongs to a live `Device<T>`.
+    let dev = unsafe { Device::<T>::from_raw_vfio(vdev) };
+    // SAFETY: Last close drains I/O callbacks and excludes the next first open.
+    // Registration data and PCI resources remain valid while open data is destroyed.
+    unsafe { dev.close() };
+    // SAFETY: Matches the enable in open_device_cb.
+    unsafe { bindings::vfio_pci_core_close_device(vdev) };
+}
+
+/// # Safety
+///
+/// `vdev` must belong to a registered, open `Device<T>` in VFIO's ioctl callback
+/// context. Registration and open data must remain alive until the call returns.
+unsafe extern "C" fn ioctl_cb<T: Operations>(
+    vdev: *mut bindings::vfio_device,
+    cmd: c_uint,
+    arg: usize,
+) -> isize {
+    // SAFETY: `vdev` belongs to a live `Device<T>`; VFIO provides the ioctl context.
+    let dev = unsafe { Device::<T, Ioctl>::from_raw_vfio(vdev) };
+    from_result(|| dev.callback_data_with(|rd, od| T::ioctl(dev, rd, od, cmd, arg)))
+}
+
+/// # Safety
+///
+/// `vdev` must belong to a registered, open `Device<T>` in VFIO's read context.
+/// `buf` must be a userspace address and `ppos` must be exclusively accessible
+/// for this call. Registration and open data must remain alive until it returns.
+unsafe extern "C" fn read_cb<T: Operations>(
+    vdev: *mut bindings::vfio_device,
+    buf: *mut u8,
+    count: usize,
+    ppos: *mut i64,
+) -> isize {
+    // SAFETY: `vdev` belongs to a live `Device<T>`; VFIO provides the read context.
+    let dev = unsafe { Device::<T, Read>::from_raw_vfio(vdev) };
+    let ubuf = UserSlice::new(UserPtr::from_ptr(buf.cast()), count);
+    let mut pos = Position {
+        // SAFETY: `ppos` is a valid kernel pointer provided by the VFIO core.
+        raw: unsafe { &mut *ppos },
+    };
+    from_result(|| dev.callback_data_with(|rd, od| T::read(dev, rd, od, ubuf, &mut pos)))
+}
+
+/// # Safety
+///
+/// `vdev` must belong to a registered, open `Device<T>` in VFIO's region-info
+/// context. `info` and `caps` must be valid, disjoint, exclusively accessible
+/// objects; the capability buffer must satisfy the VFIO core's invariants.
+/// Registration and open data must remain alive until the call returns.
+unsafe extern "C" fn get_region_info_cb<T: Operations>(
+    vdev: *mut bindings::vfio_device,
+    info: *mut bindings::vfio_region_info,
+    caps: *mut bindings::vfio_info_cap,
+) -> c_int {
+    // SAFETY: `vdev` belongs to a live `Device<T>`; VFIO provides the region-info context.
+    let dev = unsafe { Device::<T, GetRegionInfo>::from_raw_vfio(vdev) };
+    // SAFETY: The VFIO caller lends its initialized `info` exclusively to this callback. All
+    // access until it returns goes through this borrowed view.
+    let info = unsafe { RegionInfo::from_raw(info) };
+    // SAFETY: The VFIO caller lends `caps` exclusively to this callback. All access until it
+    // returns goes through this borrowed view.
+    let caps = unsafe { InfoCap::from_raw(caps) };
+    from_result(|| {
+        dev.callback_data_with(|rd, od| T::get_region_info(dev, rd, od, info, caps))
+            .map(|()| 0)
+    })
+}
+
+/// # Safety
+///
+/// `vdev` must belong to a registered, open `Device<T>` in VFIO's write context.
+/// `buf` must be a userspace address and `ppos` must be exclusively accessible
+/// for this call. Registration and open data must remain alive until it returns.
+unsafe extern "C" fn write_cb<T: Operations>(
+    vdev: *mut bindings::vfio_device,
+    buf: *const u8,
+    count: usize,
+    ppos: *mut i64,
+) -> isize {
+    // SAFETY: `vdev` belongs to a live `Device<T>`; VFIO provides the write context.
+    let dev = unsafe { Device::<T, Write>::from_raw_vfio(vdev) };
+    let ubuf = UserSlice::new(UserPtr::from_ptr(buf.cast_mut().cast()), count);
+    let mut pos = Position {
+        // SAFETY: VFIO holds the file-position lock when required.
+        raw: unsafe { &mut *ppos },
+    };
+    from_result(|| dev.callback_data_with(|rd, od| T::write(dev, rd, od, ubuf, &mut pos)))
+}
+
+/// # Safety
+///
+/// `vdev` must belong to a registered, open `Device<T>` in VFIO's mmap context.
+/// `vma` must be the valid VMA being mapped, with the mmap write lock held on
+/// this thread. Registration and open data must remain alive until return.
+unsafe extern "C" fn mmap_cb<T: Operations>(
+    vdev: *mut bindings::vfio_device,
+    vma: *mut bindings::vm_area_struct,
+) -> c_int {
+    // SAFETY: `vdev` belongs to a live `Device<T>`; VFIO provides the mmap context.
+    let dev = unsafe { Device::<T, Mmap>::from_raw_vfio(vdev) };
+    let mut mapping = Mapping {
+        // SAFETY: VFIO calls this from its `f_ops->mmap()` hook, where the VMA is being set up.
+        vma: unsafe { VmaNew::from_raw(vma) },
+        _not_thread_safe: NotThreadSafe,
+    };
+    from_result(|| {
+        dev.callback_data_with(|rd, od| T::mmap(dev, rd, od, &mut mapping))
+            .map(|()| 0)
+    })
+}
+
+/// # Safety
+///
+/// `vdev` must belong to a registered, open `Device<T>` in VFIO's ioctl context, and the other
+/// pointers must be those `vfio_pci_core_feature_dma_buf()` passes to this callback.
+/// Registration and open data must remain alive until return.
+#[cfg(CONFIG_VFIO_PCI_DMABUF)]
+unsafe extern "C" fn get_dmabuf_phys_cb<T: Operations>(
+    vdev: *mut bindings::vfio_pci_core_device,
+    provider: *mut *mut bindings::p2pdma_provider,
+    region_index: c_uint,
+    phys_vec: *mut bindings::phys_vec,
+    dma_ranges: *mut bindings::vfio_region_dma_range,
+    nr_ranges: usize,
+) -> c_int {
+    // SAFETY: `vdev` begins with the `vfio_device` of a live `Device<T>`; the device feature
+    // ioctl provides the ioctl context.
+    let dev = unsafe { Device::<T, Ioctl>::from_raw_vfio(vdev.cast()) };
+    from_result(|| {
+        let len = dev.callback_data_with(|rd, od| T::dmabuf_len(rd, od, region_index))?;
+        let Some(len) = len else {
+            // SAFETY: The arguments are passed on unchanged from the PCI core.
+            let ret = unsafe {
+                bindings::vfio_pci_core_get_dmabuf_phys(
+                    vdev,
+                    provider,
+                    region_index,
+                    phys_vec,
+                    dma_ranges,
+                    nr_ranges,
+                )
+            };
+            return to_result(ret).map(|()| 0);
+        };
+        // SAFETY: `vdev` is a live `vfio_pci_core_device`.
+        let pdev = unsafe { (*vdev).pdev };
+        // SAFETY: `pdev` is the device bound to this driver, and the PCI core validated
+        // `region_index` as one of its BARs.
+        let p2pdma = unsafe { bindings::pcim_p2pdma_provider(pdev, region_index as c_int) };
+        if p2pdma.is_null() {
+            return Err(EINVAL);
+        }
+        // SAFETY: `provider` is the valid output pointer of the PCI core.
+        unsafe { provider.write(p2pdma) };
+        // SAFETY: By the same reasoning above, `pdev` and its BAR `region_index` are valid.
+        let start = unsafe { bindings::pci_resource_start(pdev, region_index as c_int) };
+        // SAFETY: By the same reasoning above, `pdev` and its BAR `region_index` are valid.
+        let bar_len = unsafe { bindings::pci_resource_len(pdev, region_index as c_int) };
+        let len = len.min(bar_len);
+        // SAFETY: `phys_vec` and `dma_ranges` hold `nr_ranges` entries, as passed by the PCI
+        // core, and `len` is within the BAR.
+        let ret = unsafe {
+            bindings::vfio_pci_core_fill_phys_vec(phys_vec, dma_ranges, nr_ranges, start, len)
+        };
+        to_result(ret).map(|()| 0)
+    })
+}
+
+/// Build the `vfio_device_ops` vtable for a variant driver `T`.
+///
+/// The open callback and the implemented I/O callbacks dispatch to `T`; unimplemented I/O
+/// callbacks are not installed. Other installed callbacks use VFIO core functions or wrappers.
+macro_rules! build_ops {
+    ($T:ty) => {
+        bindings::vfio_device_ops {
+            name: crate::str::as_char_ptr_in_const_context(<$T>::NAME).cast_mut(),
+            init: Some(bindings::vfio_pci_core_init_dev),
+            release: Some(bindings::vfio_pci_core_release_dev),
+            open_device: Some(open_device_cb::<$T>),
+            close_device: Some(close_device_cb::<$T>),
+            ioctl: if <$T>::HAS_IOCTL {
+                Some(ioctl_cb::<$T>)
+            } else {
+                None
+            },
+            read: if <$T>::HAS_READ {
+                Some(read_cb::<$T>)
+            } else {
+                None
+            },
+            write: if <$T>::HAS_WRITE {
+                Some(write_cb::<$T>)
+            } else {
+                None
+            },
+            mmap: if <$T>::HAS_MMAP {
+                Some(mmap_cb::<$T>)
+            } else {
+                None
+            },
+            request: Some(bindings::vfio_pci_core_request),
+            get_region_info_caps: if <$T>::HAS_GET_REGION_INFO {
+                Some(get_region_info_cb::<$T>)
+            } else {
+                None
+            },
+            match_: Some(bindings::vfio_pci_core_match),
+            match_token_uuid: Some(bindings::vfio_pci_core_match_token_uuid),
+            device_feature: Some(bindings::vfio_pci_core_ioctl_feature),
+            bind_iommufd: bindings::vfio_iommufd_physical_bind,
+            unbind_iommufd: bindings::vfio_iommufd_physical_unbind,
+            attach_ioas: bindings::vfio_iommufd_physical_attach_ioas,
+            detach_ioas: bindings::vfio_iommufd_physical_detach_ioas,
+            pasid_attach_ioas: bindings::vfio_iommufd_physical_pasid_attach_ioas,
+            pasid_detach_ioas: bindings::vfio_iommufd_physical_pasid_detach_ioas,
+            dma_unmap: None,
+        }
+    };
+}
+
+/// The registration of a VFIO PCI variant device.
+///
+/// Owns both the VFIO device reference and the registration data, tying
+/// resource lifetimes to the PCI binding scope `'a`. The device is registered
+/// on construction and unregistered when the `Registration` is dropped.
+#[pin_data(PinnedDrop)]
+pub struct Registration<'a, T: Operations> {
+    dev: ARef<Device<T>>,
+    #[pin]
+    reg_data: T::RegistrationData<'a>,
+    /// Even if `T::RegistrationData` is `Unpin`, the registration must not be moved because a
+    /// pointer to `reg_data` is stored in the VFIO device.
+    #[pin]
+    _pin: PhantomPinned,
+}
+
+impl<T: Operations> Device<T> {
+    const OPS: bindings::vfio_device_ops = build_ops!(T);
+
+    // The callbacks that are not set here stay unset, also those that C adds later.
+    #[allow(clippy::needless_update)]
+    const PCI_OPS: bindings::vfio_pci_device_ops = bindings::vfio_pci_device_ops {
+        #[cfg(CONFIG_VFIO_PCI_DMABUF)]
+        get_dmabuf_phys: if T::HAS_DMABUF_LEN {
+            Some(get_dmabuf_phys_cb::<T>)
+        } else {
+            None
+        },
+        ..pin_init::zeroed()
+    };
+}
+
+impl<'a, T: Operations> Registration<'a, T> {
+    /// Allocate a VFIO PCI device for `pdev` and register it with its callback data.
+    ///
+    /// Initialization fails with [`EINVAL`] if the PCI driver bound to `pdev` does not manage
+    /// DMA ownership, or if it provides an SR-IOV configuration callback, which this abstraction
+    /// does not support.
+    ///
+    /// # Safety
+    ///
+    /// The returned initializer must be run with `pdev`'s device lock held on the current
+    /// thread. If initialization succeeds, the `Registration` must remain in the bus device
+    /// private data of the driver bound to `pdev` and be dropped with that lock held, during
+    /// unbind or probe failure. It must not be leaked. Discarding the initializer without
+    /// running it is permitted.
+    pub unsafe fn new<E>(
+        pdev: &'a pci::Device<device::Core<'_>>,
+        reg_data: impl PinInit<T::RegistrationData<'a>, E>,
+    ) -> impl PinInit<Self, Error>
+    where
+        Error: From<E>,
+    {
+        // Capture the bound reference without retaining `Core`'s callback brand. Running the
+        // initializer still requires the lock stated in the safety contract.
+        let pdev: &'a pci::Device<device::Bound> = pdev;
+
+        try_pin_init!(Self {
+            dev: {
+                if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov_configure() {
+                    return Err(EINVAL);
+                }
+
+                Device::<T>::new(pdev)?
+            },
+            reg_data <- reg_data,
+            _pin: PhantomPinned,
+            _: {
+                let ptr = NonNull::from(reg_data.as_ref().get_ref());
+
+                // SAFETY: `dev` was allocated above and has not been registered, so nothing else
+                // can access it and no data has been published for it. `reg_data` is pinned in
+                // this `Registration`, which keeps it alive until it has unregistered `dev`; if
+                // registration fails below, `dev` is released unregistered and never accesses
+                // the data.
+                unsafe { dev.publish_registration_data(ptr) };
+
+                // Registering `dev` allows runtime suspend of `pdev`. The VFIO PCI core expects
+                // the PCI driver's runtime PM callbacks to call into it, which these
+                // abstractions do not provide yet, so keep `pdev` runtime active while `dev` is
+                // registered.
+                // TODO: Replace this with the runtime PM handling of the PCI bus once it is
+                // available.
+                //
+                // SAFETY: `pdev` is a valid device. This is `pm_runtime_get_sync()`, which takes
+                // a usage reference even if it fails.
+                let ret = unsafe {
+                    bindings::__pm_runtime_resume(
+                        pdev.as_ref().as_raw(),
+                        bindings::RPM_GET_PUT as c_int,
+                    )
+                };
+                let pm_guard = ScopeGuard::new(|| {
+                    // SAFETY: `pdev` is a valid device, and the usage reference taken above is
+                    // dropped here. This is `pm_runtime_put()`.
+                    unsafe {
+                        bindings::__pm_runtime_idle(
+                            pdev.as_ref().as_raw(),
+                            (bindings::RPM_GET_PUT | bindings::RPM_ASYNC) as c_int,
+                        )
+                    };
+                });
+                to_result(ret)?;
+
+                // SAFETY: `dev` is initialized, has published its registration data and has not
+                // been registered before. The caller holds the PCI device lock of its parent.
+                to_result(unsafe { bindings::vfio_pci_core_register_device(dev.as_raw()) })?;
+
+                pm_guard.dismiss();
+            },
+        })
+    }
+
+    /// Prepare the variant driver's state for a PCI reset.
+    #[inline]
+    pub fn reset_prepare(&self) {
+        T::reset_prepare(&self.reg_data);
+    }
+
+    /// Complete the variant driver's state update after a PCI reset.
+    #[inline]
+    pub fn reset_done(&self) -> Result {
+        T::reset_done(&self.reg_data)
+    }
+
+    /// Signal the VFIO error interrupt and return the PCI recovery result.
+    #[inline]
+    pub fn error_detected(&self) -> pci::ErsResult {
+        // SAFETY: This owner keeps the initialized VFIO core device alive.
+        let result = unsafe { bindings::vfio_pci_core_aer_err_detected(self.dev.as_raw()) };
+        // The VFIO PCI core only returns results `pci::ErsResult` represents.
+        pci::ErsResult::from_raw(result).unwrap_or(pci::ErsResult::None)
+    }
+}
+
+#[pinned_drop]
+impl<T: Operations> PinnedDrop for Registration<'_, T> {
+    fn drop(self: Pin<&mut Self>) {
+        // SAFETY: `new()` registered the device. By its safety requirements, this runs with the
+        // PCI device lock held, either from the PCI remove callback or while probe fails.
+        // Unregistration drains the VFIO callbacks, the only users of the registration data
+        // besides this owner, before the data is released.
+        unsafe { bindings::vfio_pci_core_unregister_device(self.dev.as_raw()) };
+
+        // SAFETY: `new()` took the usage reference dropped here on the parent device of `dev`.
+        // By the safety requirements of `new()`, that device is still bound, so the pointer is
+        // valid. This is `pm_runtime_put()`.
+        unsafe {
+            bindings::__pm_runtime_idle(
+                (*self.dev.as_raw_vfio()).dev,
+                (bindings::RPM_GET_PUT | bindings::RPM_ASYNC) as c_int,
+            )
+        };
+    }
+}
-- 
2.43.7


