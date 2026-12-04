Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56B4C606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gvm6HnXy
Received: by kanga.kvack.org (Postfix)
	id 503E06B05BB; Fri,  4 Dec 2026 09:49:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DB9C6B05BC; Fri,  4 Dec 2026 09:49:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CA0C6B05BD; Fri,  4 Dec 2026 09:49:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0B0046B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:49:53 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 18870C0422
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:49:53 +0000 (UTC)
X-FDA: 85506585066.04.E9CB3A1
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012051.outbound.protection.outlook.com [52.101.48.51])
	by imf13.hostedemail.com (Postfix) with ESMTP id 4B69D20010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:49:48 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Gvm6HnXy;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf13.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.48.51 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796395790;
	b=2sBqyYcgKPAvfasn/6WxHMBOwbwNGEtUPWvhnxlpoJes3HjqLKtEs7eYcjwUV2/0q6jVGD
	VGEi8yvwATDbmVDd9byUuhPO7X+LD0+TMonNa6W06Z1QP3eNYItGprjY9Ek433kRQmXY3t
	FqYYTFx2DTyyjmMaS578g8w3dUIQ+cM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796395790;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zf6iWqylHMvUZercmEi7JcNLe5Mf5ZR2fR9P2AErWL8=;
	b=R0XQkAwtEuK65pDoH2auLhik/b7ZTpYqFRe0Eo1Egq8NdYCuAYH31EBdqhiYiQn77YXBxz
	lz7EwPDgc5BQliyau+LIyLC4dOL4883YIOyICqy0SlOA1D4SLhTj/w0xp/HQm4+xdctxa0
	6YkMuvdWnll+mg4qcqBDtRm8CKcdVlk=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Gvm6HnXy;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf13.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.48.51 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XBHN9ZuW9FdJFZlK9st94MzbLnYFkS68C22sHW8Tu80i+rtdcINBCh/1mxTY5xVSlthJoJ5iSnqV8VPNlNfdm+gco3SZWMyxe2q6SHdITsrm6ppWt5UdcO4nwih2WkCgbcZ4kGRlj/YfYbCqlowQM1JulrA9Kr9HmcQhK02yUOlefzw8Dh5r6RAd2gtDpx2j8DB8D3Xl46aCRnyL/7GBkAitj3n00LeOuepElJuUUr9d+YGuXkM72fRUcRl6hz7E8nABK6nQVLX1myTiFNu5+HDggyNUzNm+oitz3KjjSKgN3synH7mlQf8z3rqEkLbkzHIpJ0fXC7yPmuY4ZKUnpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zf6iWqylHMvUZercmEi7JcNLe5Mf5ZR2fR9P2AErWL8=;
 b=uwLZubnUxfmeoLA5k0TeBkdNJcbu2L3Zt3Q6RzrBwwZO9HxjXQBst3VfN9ox7ZvvSjDgYsoUUFvN4oqDsmVY40dw6F2PM9YVtbCTnq1jRvmPcyMRvx111tKaeZzJ80j6pwdQjw0imsOJQ+AFxSirYR4qrcnMlh0G5OE/IEXEBzighqGvqy4SD/LiC8f/OC8PxZHw4XjQtqbM0NNBWsW+O6QqN7p/hh1qRLADvn6+Lwqa9jnU2VrctjqEH6Qx0WGaxoY3xAAOs1yMuRSuIDucwg+XSLNCk/7tG+sY667ga5rCUF3cPpbVHCIo/b/FkL2J/51ww0gy4NTa72bJIxaXCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zf6iWqylHMvUZercmEi7JcNLe5Mf5ZR2fR9P2AErWL8=;
 b=Gvm6HnXyG5GhNlpu63Lj78R7iw4H3ewxsFA1QIABYDUWB6amqOmWvBoNzt8cKXPPt5B4an4PJI92vaos3TOssZx8i5HVPNkThKZA5gKpi+s8WxvA24NDnkeT8G0XCKNUeicOU3tDjBz0wtlDXJbrnjEF9fLykwumVdVCJZ/ETgUGvuxu6/uIZQKh7q9ccN+r8qugwnQ7joOGdrjUbm4vG2EvfP7ZqIxDDsHh0xgfNecMiLL3QclJLjV1GdDNXY9XfZAZ5OtoKy6fvYEOpi7XKllLcXD0HmKf760ebqkTerWqFQi2HDhUHAxJu35aI1UrGSWcz8PvARn0J0nZlcLXFw==
Received: from MN2PR05CA0056.namprd05.prod.outlook.com (2603:10b6:208:236::25)
 by IA0PR12MB8328.namprd12.prod.outlook.com (2603:10b6:208:3dd::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 14:49:35 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:208:236:cafe::88) by MN2PR05CA0056.outlook.office365.com
 (2603:10b6:208:236::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Fri, 4
 Dec 2026 14:49:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 14:49:35 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 06:49:17 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:49:15 -0800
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
Subject: [PATCH v5 2/2] vfio/nova-vgpu: add the Rust VFIO variant driver
Date: Fri, 4 Dec 2026 06:48:55 -0800
Message-ID: <20261204144900.286240-3-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261204144900.286240-1-xinmengs@nvidia.com>
References: <20261204144900.286240-1-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|IA0PR12MB8328:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ff0d7ff-92c6-4790-40ee-08df5215d072
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|1800799024|7416014|23010399003|82310400026|10067099003|56012099006|261021121427099003|261021130227099003|261022105027099003|261021123027099003|261022115727099003|261009223027099003|261022113327099003|261022075727099003|261021135927099003|261102130727099003|261026140227099003|261026130827099003|261028144727099003|261102123227099003|261026121527099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	MFS/ORi/IGpl8itxpP2nfLGGsi/mmfOdzCCpPu76eSLJyT43J6mmXQxuxyckOIEmWzyOIjHGCaRvQnUAbYr2JNQ7oqTY3SWX/snQlmi/0tsiYqtnyrhkpne8B5T/3rriQRTZXzHWe3oVRcUNH4P2zXjCGzhDsBqjvexQACZ1L8UgASrnvWdJXbzDvSiS3/eDIjQRKrmmG2YFb9TACScSLngYAQpGh2Ie602LzwFglsNCKBaj1BCWvmFYytO5N/l0Y9ulKMGKV5CHjmFyk5CaS4qtbcte2p4B+9eh5MBPbrUy0RqqJw79LkgOf9aB0Yvk5XgdE2aY02RDeUIEDB+bXjUHL7qJWzxWbssnX5jO9zCEPdItLdTZZdRBRpPtrpkunZLC7BwHpCcqCuqabYTSKHUK4xsj9guJAVdU4HhGqBeJYlYYrcYka65IRUO1PcIQxWiFqKbLi2s1f2FODSy6TO4WR4NN3NOhn/fXH9cc5yHysUwcrg0VrwWWMy7+NnlSXynuTIUVSM65doJXe1gHngDtWLKTOUyc138JDA7fl85Xz3+bB1SGqHEiA3aTzWW1H/sHu7NB7q+gMocw/2Fq9kIjP/E2ZeVz8XY/y78GGZRI6mHgMDzSCda0Hk5h3bkSbntQP4ZP4Qa1ypI/7B2PbfDoaNCBDKh4IOxG7a+d9goLBsPQR4S7h6DHNO4wjTUrd65P8abzskl6tbpnU543+g==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(36860700016)(1800799024)(7416014)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261021130227099003)(261022105027099003)(261021123027099003)(261022115727099003)(261009223027099003)(261022113327099003)(261022075727099003)(261021135927099003)(261102130727099003)(261026140227099003)(261026130827099003)(261028144727099003)(261102123227099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iHcvH0MJPtgpkEMfgay4XhTjeUBgawDNve36EEdMM5gwEBlfxcCgWj4mTN5z50UpDGg3GmRJEkyBCJFXZzdR4p8rmxNc7gCns9qO0WwyuiQj4QNg5m5PI4Zf//xWLSZ0VWwesOKl79wBxUukCTdEZyffUGI6AU4VAbVFS/ybeagffvyNqpEsz1Z44Q1yJ489J3l9F/c9GMSsxe209YtztYUB8Ew9maRf2PwgyCEQ67uFQEaEldzFhAzZqAYwo5u7DOq7ytuE99XUoh8UOVeGmub+yxHju827tHWlMhsdORPpy3EE/uT6bEc8elAPL2zceonH63Gq14PAt5RGXSpxe1uRXd2mNwIriyeotvZyZNVHQbeWFp36rFyxbN5rAe55cs4vyncjEmyAbW4rltM/2U/Ok4bhbHCVmJ3BbaNVkU7ztJndDy4jbqXrA88ryx9Y
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:49:35.3455
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ff0d7ff-92c6-4790-40ee-08df5215d072
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8328
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4B69D20010
X-Rspam-User:
X-Stat-Signature: gu9o9noicyq1irgzzoo8dqrttk7u645e
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796395788-434011
X-HE-Meta: U2FsdGVkX18UGhK5pB7UsJZciIPmxdCr1EHJI3BHlSWVhG7PjfxQIGpxBf9hi/1byGxL6/oV7bTe3OevqINAm1GTS39TWVLEtujdExOl4jTw5fqoTeSnCvI9NbyS6FKRiRJSOg/UJg7xxg+ZN7brOM1oXQtcVm81bPP05Fmxxauj1wrI9mMpUfwM/Bip149kNDrO9L24crVbjFr636kMNCoh9oo7YEPbRa/tT4bMGbAkOT2uZRvtBGJ/kFYFkkHoF6szym1L1ijicRuTQM+dGlmES6jGzP2/BvtxUjhBgiuwXvyZhZs1vnCMTgw/MHfVXfzID2uTwBagQwQB3NKTkgcyPGNux5PY/iHwA0w5fftOLm80pPKS/LzemSgHjJ3WRDqEl3D1qRFMJSIuvddne0g7a/Wr+dobFBoNG67wSqEMPDt41Pv5B6jsuTilm2pSg7xXvE1ifJN/bTchGhe0YCl8QSxvba98a/DpfnzdCVnxc00qg0MwVmt9la17FoZSowkmFdzz01QfCbb9NMT24sD3sJe7HL4YgNZBQQWUg4E1zBeH6ovlvu9FPY231nO3rHgkyLfHGzZb7dKorzuhBRRGIMvHv4c1Br8NMkIeAkolYnEQ+rtq3ef+vlEV0uC5Tzk4tr0zW5riE1fJJZfAcXbJl+mDD+dFIO1IXYRyOtRv4IKwwYO8gOK7aFRlseGXh0dfxtTh2eyhSN4R4jVP+ehoYN5TIXhXsz5pYHqhyxIxhpRmRzsNfZXOyct+PZrFxYB1T12L6sxjVYypagBWfnXubiX4mUd37exEbgU/uQCHb+n2fAga8WZnBG5kBQK8Lo+xY7ZHA9aM0uzhBB7YD6dkCe+X6xsyUaTEXJrYh0Ha2FFKpReKmRQUaWkAv+N/HaxxjxiEEGw/w4ScvFlFqQTGPJ6g1P+RgWd+PnB75GDTPosoYIrLOJk0rsjF6RsFJoabcGkXwXRlB4Y04L3
 UM174gcc
 SLShozDLyM/OXJrvH569E/aod/Frtrh+JythmSF/Ux6XAC27zYQ44WJeIKWu+GHBU6xfrNAWw5bgoO5tUOFiF73/JlXJHCl4xNgaotLOmRlfLkWiv1gfRK9naVrKLaVbdT8hQwKLjcMujm/6265+5pnAhSJwXqy4g0Afc+tIH30abmNt0oWGLQ+in+q90kVoeVJTJV5S17PTCe91HqAjtSHYb2T75PBmGzszP+PjD4s2aNSP/TssHc0KXFSU0RuPcELQXQ67Qc4iytQahxxM73Mh/QJmfxeoBB8owan0YXKR4i0YHJJKFE9mTlyjK/YJVjSADdnWBRL5BAMKIvQT2GV6HATjWBiVNef9anb83T83n/GJ+BFxFhRMu9zappA+ZigNoo01Uql7DhW6sPMtk5cdqhfPcIg8HVvm6qsSfRLwRzcBPk5wf1NbJdygeRgzs39BPvR61xwmVitC3q9UqRVeQ+AZmWPTU4AKu2pd+dA3rZdZWUVBlufAr/wzXHjhyGYZ8+6y3NYG3vgtI4TiipX3bcWja4NCA4K+V/xVXOiV2aSYZHwexkf+/3zuSkcf+4DW34hf2nMiw5o9GpTExlNn6EDvp12BA3z9sMSjlAbZUSIDxtVCTNuEVE/6WVUYHHJPt2iq5SIqt47jyulzMOwq+r7JSHWxAS+hq4+P5c6TbyvpPJbs173wcysdUshb7+xUJAYGaI2zo8Yg/QwlU/XVUZxqWLxuvnrNrgtvMqTBOFAsCko1GRRYG/GWN+EPGhNc5rjNUvnDmQQ7+6kaLuLqbV/Mp/ER+Uuqi32oVli+muPZas9ITc0cuzuL2B4bhwqPH9/YsFPX0K2iEoHfnWJB/jsymiH58ivE8EiWHgFgjzU5IWjMONQXFwpgrlzqKsUjFQSsQgVBJhYDLhXQBglLuM5vpNqjPih+309jP3BK2SCg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Danilo Krummrich <dakr@kernel.org>

NVIDIA vGPU VFs need nova-core to manage their instances when assigned
to userspace through VFIO.

Add a Rust VFIO PCI variant driver that uses the typed SR-IOV PF APIs
to create an instance on first open and close it on last close. Expose
the assigned device and subsystem IDs, enforce the assigned BAR1
aperture, and reset the active vGPU instance on PCI reset.

Refuse VFIO_DEVICE_IOEVENTFD for a vGPU, since the VFIO PCI core would
write to the BAR without the BAR1 limit, and add vfio::DEVICE_IOEVENTFD
for that.

Match the supported NVIDIA devices through VFIO override-only entries.
Devices without an available Nova vGPU interface use ordinary PCI
passthrough.

Register the VFIO device from probe and keep the Registration in the
PCI driver data, so that unbind unregisters it. Extend the GPU build
rules to make nova-core crate metadata available to the VFIO driver and
export the Rust symbols it references.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 drivers/gpu/Makefile                    |  15 +-
 drivers/vfio/pci/Kconfig                |   2 +
 drivers/vfio/pci/Makefile               |   2 +
 drivers/vfio/pci/nova-vgpu/Kconfig      |  20 +
 drivers/vfio/pci/nova-vgpu/Makefile     |   3 +
 drivers/vfio/pci/nova-vgpu/nova_vgpu.rs | 522 ++++++++++++++++++++++++
 rust/bindings/bindings_helper.h         |   1 +
 rust/kernel/vfio.rs                     |   3 +
 8 files changed, 565 insertions(+), 3 deletions(-)
 create mode 100644 drivers/vfio/pci/nova-vgpu/Kconfig
 create mode 100644 drivers/vfio/pci/nova-vgpu/Makefile
 create mode 100644 drivers/vfio/pci/nova-vgpu/nova_vgpu.rs

diff --git a/drivers/gpu/Makefile b/drivers/gpu/Makefile
index e372fc02139fe..5fd610a172ad1 100644
--- a/drivers/gpu/Makefile
+++ b/drivers/gpu/Makefile
@@ -19,8 +19,9 @@ nova-core-y := nova-core/nova_core.o nova-core/nova_core_exports.o
 obj-$(CONFIG_DRM_NOVA) += nova-drm.o
 nova-drm-y := drm/nova/nova.o
 
-# Export Rust symbols from nova-core only if nova-drm actually references them.
-nova-core-export-deps := $(if $(CONFIG_DRM_NOVA),$(obj)/drm/nova/nova.o)
+# Export Rust symbols from nova-core only if dependent modules reference them.
+nova-core-export-deps := $(if $(CONFIG_DRM_NOVA),$(obj)/drm/nova/nova.o) \
+	$(if $(CONFIG_NOVA_VGPU_VFIO_PCI),$(obj)/../vfio/pci/nova-vgpu/nova_vgpu.o)
 
 rust_needed_exports = \
 	{ $(if $(strip $(2)),$(NM) -u $(2);,) echo "__DEFINED_RUST_SYMBOLS__"; \
@@ -57,10 +58,18 @@ $(obj)/nova-core/nova_core_exports.o: private cmd_gensymtypes_c = \
 		$(obj)/nova-core/nova_core.o
 endif
 
-# Output nova-core's crate metadata for use by nova-drm at compile time.
+# Output nova-core's crate metadata for its Rust consumers at compile time.
 RUSTFLAGS_nova-core/nova_core.o += \
 	--emit=metadata=$(objtree)/$(obj)/nova-core/libnova_core.rmeta
 
 # Allow nova-drm to import nova-core's types.
 $(obj)/drm/nova/nova.o: $(obj)/nova-core/nova_core.o
 RUSTFLAGS_drm/nova/nova.o := -L $(objtree)/$(obj)/nova-core --extern nova_core
+
+# Build the NVIDIA VFIO driver here so metadata and generated exports share
+# the same dependency graph as nova-drm.
+obj-$(CONFIG_NOVA_VGPU_VFIO_PCI) += nova-vgpu-vfio-pci.o
+nova-vgpu-vfio-pci-y := ../vfio/pci/nova-vgpu/nova_vgpu.o
+
+$(obj)/../vfio/pci/nova-vgpu/nova_vgpu.o: $(obj)/nova-core/nova_core.o
+RUSTFLAGS_../vfio/pci/nova-vgpu/nova_vgpu.o := -L $(objtree)/$(obj)/nova-core --extern nova_core
diff --git a/drivers/vfio/pci/Kconfig b/drivers/vfio/pci/Kconfig
index 296bf01e185ec..dd9b755262a4c 100644
--- a/drivers/vfio/pci/Kconfig
+++ b/drivers/vfio/pci/Kconfig
@@ -74,4 +74,6 @@ source "drivers/vfio/pci/qat/Kconfig"
 
 source "drivers/vfio/pci/xe/Kconfig"
 
+source "drivers/vfio/pci/nova-vgpu/Kconfig"
+
 endmenu
diff --git a/drivers/vfio/pci/Makefile b/drivers/vfio/pci/Makefile
index 6138f1bf241df..1d9fb11eb3c21 100644
--- a/drivers/vfio/pci/Makefile
+++ b/drivers/vfio/pci/Makefile
@@ -24,3 +24,5 @@ obj-$(CONFIG_NVGRACE_GPU_VFIO_PCI) += nvgrace-gpu/
 obj-$(CONFIG_QAT_VFIO_PCI) += qat/
 
 obj-$(CONFIG_XE_VFIO_PCI) += xe/
+
+# nova-vgpu is built from drivers/gpu/Makefile for nova-core crate linkage.
diff --git a/drivers/vfio/pci/nova-vgpu/Kconfig b/drivers/vfio/pci/nova-vgpu/Kconfig
new file mode 100644
index 0000000000000..29fad96340ce6
--- /dev/null
+++ b/drivers/vfio/pci/nova-vgpu/Kconfig
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config NOVA_VGPU_VFIO_PCI
+	tristate "VFIO support for the NVIDIA vGPU"
+	depends on NOVA_CORE && PCI_IOV && RUST
+	depends on VFIO_PCI_CORE=y
+	help
+	  This option enables VFIO (Virtual Function I/O) support for
+	  NVIDIA virtual GPUs (vGPU). It allows the assignment of a virtual
+	  GPU instance to userspace applications via VFIO, typically used
+	  with hypervisors such as KVM and device emulators like QEMU.
+
+	  Devices without an available Nova vGPU interface use ordinary PCI
+	  passthrough. Both paths use the VFIO PCI core defaults; vfio-pci
+	  module options do not apply.
+
+	  The NVIDIA vGPU allows a physical GPU to be partitioned into
+	  multiple virtual GPUs, each of which can be passed to a virtual
+	  machine as a PCI device using the standard VFIO infrastructure.
+
+	  If you don't know what to do here, say N.
diff --git a/drivers/vfio/pci/nova-vgpu/Makefile b/drivers/vfio/pci/nova-vgpu/Makefile
new file mode 100644
index 0000000000000..0875c782602e4
--- /dev/null
+++ b/drivers/vfio/pci/nova-vgpu/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0
+# nova-vgpu is built from drivers/gpu/Makefile for nova-core crate linkage.
+# nova_vgpu.o (rust-analyzer marker - DO NOT REMOVE).
diff --git a/drivers/vfio/pci/nova-vgpu/nova_vgpu.rs b/drivers/vfio/pci/nova-vgpu/nova_vgpu.rs
new file mode 100644
index 0000000000000..21d3ad70c84ef
--- /dev/null
+++ b/drivers/vfio/pci/nova-vgpu/nova_vgpu.rs
@@ -0,0 +1,522 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! NVIDIA vGPU VFIO variant driver.
+//!
+//! Nova VFs own an instance between the first VFIO open and last close. Other
+//! matching devices use ordinary PCI passthrough.
+
+use core::ops::Range;
+use kernel::{
+    bindings,
+    device::{
+        Bound,
+        Core, //
+    },
+    io::resource::Flags,
+    pci,
+    prelude::*,
+    sync::{
+        CondVar,
+        Mutex,
+        MutexGuard, //
+    },
+    uaccess::{
+        UserSlice,
+        UserSliceReader,
+        UserSliceWriter, //
+    },
+    vfio::{
+        self,
+        pci::{
+            GetRegionInfo,
+            Ioctl,
+            Mapping,
+            Mmap,
+            Open,
+            Position,
+            Read,
+            RegionInfo,
+            Write, //
+        }, //
+    }, //
+};
+use nova_core::{
+    NovaCoreVfApi,
+    NovaCoreVfApiHandle,
+    VgpuInstance, //
+};
+
+struct NovaVgpuOps;
+
+struct VgpuRegistration<'a> {
+    api: NovaCoreVfApiHandle<'a>,
+    gfid: u32,
+}
+
+#[derive(Default)]
+struct InstanceState {
+    active: bool,
+    resetting: bool,
+    reset_error: Option<Error>,
+    fb_bar_reg: u64,
+}
+
+#[pin_data]
+struct NovaVgpuRegData<'a> {
+    pdev: &'a pci::Device<Bound>,
+    vgpu: Option<VgpuRegistration<'a>>,
+    fb_bar: Option<u32>,
+    #[pin]
+    state: Mutex<InstanceState>,
+    #[pin]
+    reset_done: CondVar,
+}
+
+impl NovaVgpuRegData<'_> {
+    fn lock_instance(&self) -> MutexGuard<'_, InstanceState> {
+        let mut state = self.state.lock();
+        while state.resetting {
+            self.reset_done.wait(&mut state);
+        }
+        state
+    }
+}
+
+struct NovaVgpuOpenData<'a, 'res> {
+    registration: &'a NovaVgpuRegData<'res>,
+    instance: Option<VgpuInstance<'res>>,
+}
+
+impl<'a, 'res> NovaVgpuOpenData<'a, 'res> {
+    fn new(
+        dev: &vfio::pci::Device<NovaVgpuOps, Open>,
+        rd: &'a NovaVgpuRegData<'res>,
+    ) -> Result<Self> {
+        let mut state = rd.lock_instance();
+        let instance = match &rd.vgpu {
+            Some(vgpu) => {
+                // The firmware DBDF format has a 16-bit PCI segment field.
+                let segment = u16::try_from(rd.pdev.domain_nr()).map_err(|_| EOVERFLOW)?;
+                let dbdf = (u32::from(segment) << 16) | u32::from(rd.pdev.dev_id().into_raw());
+                let vm_pid = kernel::current!().tgid().try_into()?;
+                let instance = vgpu.api.open(vgpu.gfid, dbdf, vm_pid)?;
+                let info = instance.type_info();
+                dev.set_device_id(info.pci_dev_id as u16);
+                state.active = true;
+                state.reset_error = None;
+                state.fb_bar_reg = 0;
+                Some(instance)
+            }
+            None => None,
+        };
+        Ok(Self {
+            registration: rd,
+            instance,
+        })
+    }
+
+    fn bar1_size(&self) -> Result<Option<u64>> {
+        let (Some(instance), Some(fb_bar)) = (&self.instance, self.registration.fb_bar) else {
+            return Ok(None);
+        };
+        let physical = self.registration.pdev.resource_len(fb_bar)?;
+        let size = instance
+            .type_info()
+            .bar1_length
+            .checked_mul(1 << 20)
+            .ok_or(EOVERFLOW)?;
+        if size != 0 && !size.is_power_of_two() {
+            return Err(EINVAL);
+        }
+        Ok(Some(size.min(physical)))
+    }
+
+    /// Returns the length to which a `len`-byte access at `position` has to be shortened to
+    /// stay within the vGPU's BAR1, or `None` if the access needs no limit.
+    fn bar1_limit(&self, len: usize, position: &Position<'_>) -> Result<Option<usize>> {
+        if len == 0 || Some(position.region_index()) != self.registration.fb_bar {
+            return Ok(None);
+        }
+        if let Some(size) = self.bar1_size()? {
+            let offset = position.region_offset();
+            if offset >= size {
+                return Err(EINVAL);
+            }
+            if size - offset < len as u64 {
+                return Ok(Some((size - offset) as usize));
+            }
+        }
+        Ok(None)
+    }
+}
+
+/// Overrides fields of a completed region read in the user buffer.
+///
+/// The fields must not overlap and have to be passed in ascending offset order, as the buffer
+/// is only walked forward.
+struct ReadOverride {
+    writer: UserSliceWriter,
+    /// Region offset of the writer's current position.
+    offset: u64,
+}
+
+impl ReadOverride {
+    /// `writer` starts at region offset `offset`, where a read returned `count` bytes.
+    fn new(mut writer: UserSliceWriter, offset: u64, count: usize) -> Self {
+        writer.truncate(count);
+        Self { writer, offset }
+    }
+
+    /// Replaces the bytes of the read that overlap `data`, located at `data_offset` in the
+    /// region.
+    fn apply(&mut self, data_offset: u64, data: &[u8]) -> Result {
+        let read_end = self
+            .offset
+            .checked_add(self.writer.len() as u64)
+            .ok_or(EOVERFLOW)?;
+        let data_end = data_offset
+            .checked_add(data.len() as u64)
+            .ok_or(EOVERFLOW)?;
+        let start = self.offset.max(data_offset);
+        let end = read_end.min(data_end);
+        if start >= end {
+            return Ok(());
+        }
+
+        // These differences are bounded by the writer's length and `data.len()`.
+        self.writer.skip((start - self.offset) as usize)?;
+        self.writer
+            .write_slice(&data[(start - data_offset) as usize..(end - data_offset) as usize])?;
+        self.offset = end;
+        Ok(())
+    }
+}
+
+/// Copies the bytes of a pending region write that overlap `data` into `data`.
+///
+/// `reader` holds the data of a write at region offset `write_offset`; it is not advanced.
+/// `data_offset` locates `data` within the same region. Returns the range of `data` that was
+/// filled.
+fn peek_write(
+    reader: &UserSliceReader,
+    write_offset: u64,
+    data_offset: u64,
+    data: &mut [u8],
+) -> Result<Range<usize>> {
+    let write_end = write_offset
+        .checked_add(reader.len() as u64)
+        .ok_or(EOVERFLOW)?;
+    let data_end = data_offset
+        .checked_add(data.len() as u64)
+        .ok_or(EOVERFLOW)?;
+    let start = write_offset.max(data_offset);
+    let end = write_end.min(data_end);
+    if start >= end {
+        return Ok(0..0);
+    }
+
+    // These differences are bounded by `reader.len()` and `data.len()`.
+    let range = (start - data_offset) as usize..(end - data_offset) as usize;
+    // The VFIO core fetches the write from user space again, so the copy made here may differ
+    // from what it stores. Use it for the driver's own bookkeeping only.
+    let mut peek = reader.clone_reader();
+    peek.skip((start - write_offset) as usize)?;
+    peek.read_slice(&mut data[range.clone()])?;
+    Ok(range)
+}
+
+impl Drop for NovaVgpuOpenData<'_, '_> {
+    fn drop(&mut self) {
+        let mut state = self.registration.lock_instance();
+        state.active = false;
+        drop(self.instance.take());
+    }
+}
+
+impl vfio::Operations for NovaVgpuOps {
+    type RegistrationData<'res> = NovaVgpuRegData<'res>;
+    type OpenData<'reg, 'res: 'reg> = NovaVgpuOpenData<'reg, 'res>;
+}
+
+#[vtable]
+impl vfio::pci::Operations for NovaVgpuOps {
+    const NAME: &'static CStr = c"nova-vgpu-vfio-pci";
+
+    fn open_device<'a, 'res: 'a>(
+        dev: &vfio::pci::Device<Self, Open>,
+        rd: &'a NovaVgpuRegData<'res>,
+    ) -> impl PinInit<Self::OpenData<'a, 'res>, Error> + 'a {
+        NovaVgpuOpenData::new(dev, rd)
+    }
+
+    fn ioctl<'res>(
+        dev: &vfio::pci::Device<Self, Ioctl>,
+        rd: &NovaVgpuRegData<'res>,
+        open_data: Pin<&Self::OpenData<'_, 'res>>,
+        cmd: u32,
+        arg: usize,
+    ) -> Result<isize> {
+        // The core checks ioeventfd bounds against the physical BAR and writes
+        // without calling write(), bypassing the vGPU's bar1_limit() check.
+        // Checking a copy here could race with the core's later copy from userspace.
+        // On rejection, QEMU falls back to its userspace eventfd handler, whose
+        // writes pass through write() and bar1_limit().
+        if cmd == vfio::DEVICE_IOEVENTFD && open_data.instance.is_some() {
+            return Err(ENOTTY);
+        }
+        let result = dev.core_ioctl(cmd, arg)?;
+        if cmd == vfio::DEVICE_RESET {
+            if let Some(error) = rd.state.lock().reset_error {
+                return Err(error);
+            }
+        }
+        Ok(result)
+    }
+
+    fn read<'res>(
+        dev: &vfio::pci::Device<Self, Read>,
+        rd: &NovaVgpuRegData<'res>,
+        open_data: Pin<&Self::OpenData<'_, 'res>>,
+        buf: UserSlice,
+        position: &mut Position<'_>,
+    ) -> Result<isize> {
+        let mut writer = buf.writer();
+        if let Some(instance) = &open_data.instance {
+            if position.region_index() == vfio::pci::CONFIG_REGION_INDEX {
+                let offset = position.region_offset();
+                return position.with_temporary(|next| {
+                    let count = dev.core_read(&writer, next)?;
+                    // The fields overridden below do not overlap and are in ascending config
+                    // space offset order.
+                    let mut overrides = ReadOverride::new(writer, offset, count.try_into()?);
+                    if let (Some(size), Some(fb_bar)) = (open_data.bar1_size()?, rd.fb_bar) {
+                        let reg = rd.state.lock().fb_bar_reg & !size.wrapping_sub(1);
+                        // Byte 0 holds only the flag bits, which the core has filled in.
+                        overrides.apply(
+                            u64::from(bindings::PCI_BASE_ADDRESS_0) + 4 * u64::from(fb_bar) + 1,
+                            &reg.to_le_bytes()[1..],
+                        )?;
+                    }
+                    // A VF has no device ID of its own, so the core keeps it in vconfig, where
+                    // it is set once at open. The core reads the subsystem ID from the hardware,
+                    // as a firmware update can change it there, so replace it on every read.
+                    overrides.apply(
+                        u64::from(bindings::PCI_SUBSYSTEM_ID),
+                        &(instance.type_info().pci_subsys_id as u16).to_le_bytes(),
+                    )?;
+                    Ok(count)
+                });
+            }
+        }
+        if let Some(limit) = open_data.bar1_limit(writer.len(), position)? {
+            writer.truncate(limit);
+        }
+        dev.core_read(&writer, position)
+    }
+
+    fn write<'res>(
+        dev: &vfio::pci::Device<Self, Write>,
+        rd: &NovaVgpuRegData<'res>,
+        open_data: Pin<&Self::OpenData<'_, 'res>>,
+        buf: UserSlice,
+        position: &mut Position<'_>,
+    ) -> Result<isize> {
+        let mut reader = buf.reader();
+        if let Some(fb_bar) = rd.fb_bar {
+            if position.region_index() == vfio::pci::CONFIG_REGION_INDEX {
+                let mut written = [0; 8];
+                let range = peek_write(
+                    &reader,
+                    position.region_offset(),
+                    u64::from(bindings::PCI_BASE_ADDRESS_0) + 4 * u64::from(fb_bar),
+                    &mut written,
+                )?;
+                if !range.is_empty() {
+                    let mut state = rd.state.lock();
+                    let mut reg = state.fb_bar_reg.to_le_bytes();
+                    reg[range.clone()].copy_from_slice(&written[range]);
+                    state.fb_bar_reg = u64::from_le_bytes(reg);
+                }
+            }
+        }
+        if let Some(limit) = open_data.bar1_limit(reader.len(), position)? {
+            reader.truncate(limit);
+        }
+        dev.core_write(&reader, position)
+    }
+
+    fn mmap<'res>(
+        dev: &vfio::pci::Device<Self, Mmap>,
+        rd: &NovaVgpuRegData<'res>,
+        open_data: Pin<&Self::OpenData<'_, 'res>>,
+        mapping: &mut Mapping<'_>,
+    ) -> Result {
+        if Some(mapping.region_index()) == rd.fb_bar {
+            if let Some(size) = open_data.bar1_size()? {
+                if mapping.region_end()? > size {
+                    return Err(EINVAL);
+                }
+            }
+        }
+        dev.core_mmap(mapping)
+    }
+
+    fn get_region_info<'res>(
+        dev: &vfio::pci::Device<Self, GetRegionInfo>,
+        rd: &NovaVgpuRegData<'res>,
+        open_data: Pin<&Self::OpenData<'_, 'res>>,
+        info: &mut RegionInfo,
+        caps: &mut vfio::InfoCap,
+    ) -> Result {
+        dev.core_get_region_info(info, caps)?;
+        if Some(info.index()) == rd.fb_bar && info.size() != 0 {
+            if let Some(size) = open_data.bar1_size()? {
+                info.set_size(info.size().min(size));
+            }
+        }
+        Ok(())
+    }
+
+    fn dmabuf_len<'res>(
+        rd: &NovaVgpuRegData<'res>,
+        open_data: Pin<&Self::OpenData<'_, 'res>>,
+        region_index: u32,
+    ) -> Result<Option<u64>> {
+        if Some(region_index) == rd.fb_bar {
+            return open_data.bar1_size();
+        }
+        Ok(None)
+    }
+
+    fn reset_prepare(rd: &NovaVgpuRegData<'_>) {
+        // PCI holds the device lock, and VFIO may hold its memory lock. Open and
+        // close release this mutex before entering the VFIO core.
+        let mut state = rd.state.lock();
+        state.resetting = true;
+        state.reset_error = None;
+        // A VF FLR is reported to the GSP firmware, but does not release all
+        // guest resources or scrub the framebuffer. That work can exceed the
+        // FLR time budget and delay other vGPUs if done in the FLR handler.
+        // Request it first through nova-core, which owns the PF's firmware
+        // interface, to quiesce the vGPU before its VF is reset.
+        //
+        // Using PCI's prepare callback also covers host sysfs function
+        // resets, in addition to VFIO ioctl and config-space resets.
+        // An error is recorded but cannot veto the PCI reset attempt.
+        if state.active {
+            if let Some(vgpu) = &rd.vgpu {
+                state.reset_error = vgpu.api.reset(vgpu.gfid).err();
+            }
+        }
+    }
+
+    fn reset_done(rd: &NovaVgpuRegData<'_>) -> Result {
+        let mut state = rd.state.lock();
+        let error = state.reset_error;
+        state.resetting = false;
+        rd.reset_done.notify_all();
+        error.map_or(Ok(()), Err)
+    }
+}
+
+struct NovaVgpuDriver;
+
+kernel::pci_device_table!(
+    PCI_TABLE,
+    <NovaVgpuDriver as pci::Driver>::IdInfo,
+    [
+        (
+            pci::DeviceId::from_id_vfio_override(pci::Vendor::NVIDIA, 0x2bb3),
+            (),
+        ),
+        (
+            pci::DeviceId::from_id_vfio_override(pci::Vendor::NVIDIA, 0x2bb5),
+            (),
+        ),
+    ]
+);
+
+#[pin_data]
+struct NovaVgpuData<'bound> {
+    reg: vfio::pci::Registration<'bound, NovaVgpuOps>,
+}
+
+#[vtable]
+impl pci::Driver for NovaVgpuDriver {
+    type IdInfo = ();
+    type Data<'bound> = NovaVgpuData<'bound>;
+    const ID_TABLE: pci::IdTable<Self::IdInfo> = &PCI_TABLE;
+    // SAFETY: VFIO hands the DMA ownership of the device to userspace. This driver never uses
+    // the kernel DMA API for its devices, directly or through helpers.
+    const DRIVER_MANAGED_DMA: Option<pci::DriverManagedDma<Self>> =
+        Some(unsafe { pci::DriverManagedDma::new() });
+
+    fn probe<'bound>(
+        pdev: &'bound pci::Device<Core<'_>>,
+        _info: Option<&'bound Self::IdInfo>,
+    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
+        try_pin_init!(NovaVgpuData {
+            reg: {
+                let vgpu = match NovaCoreVfApi::handle(pdev) {
+                    Ok(api) => Some(VgpuRegistration {
+                        api,
+                        gfid: u32::from(pdev.vf_id()?) + 1,
+                    }),
+                    Err(_) => None,
+                };
+                let fb_bar = if vgpu.is_none() {
+                    None
+                } else if pdev.resource_flags(0)?.contains(Flags::IORESOURCE_MEM_64) {
+                    Some(2)
+                } else {
+                    Some(1)
+                };
+                // SAFETY: The registration is stored in `NovaVgpuData`, this driver's bus
+                // device private data, which is never leaked.
+                unsafe {
+                    vfio::pci::Registration::new(
+                        pdev,
+                        try_pin_init!(NovaVgpuRegData {
+                            pdev,
+                            vgpu,
+                            fb_bar,
+                            state <- kernel::new_mutex!(InstanceState::default()),
+                            reset_done <- kernel::new_condvar!(),
+                        }),
+                    )?
+                }
+            },
+        })
+    }
+
+    fn reset_prepare<'bound>(_pdev: &pci::Device<Core<'_>>, data: Pin<&Self::Data<'bound>>) {
+        data.reg.reset_prepare();
+    }
+
+    fn reset_done<'bound>(pdev: &pci::Device<Core<'_>>, data: Pin<&Self::Data<'bound>>) {
+        if let Err(error) = data.reg.reset_done() {
+            dev_err!(pdev, "VFIO device reset failed: {:?}\n", error);
+        }
+    }
+
+    fn error_detected<'bound>(
+        _pdev: &pci::Device<Core<'_>>,
+        data: Pin<&Self::Data<'bound>>,
+        _state: pci::ChannelState,
+    ) -> pci::ErsResult {
+        data.reg.error_detected()
+    }
+}
+
+kernel::module_pci_driver! {
+    type: NovaVgpuDriver,
+    name: "nova-vgpu-vfio-pci",
+    authors: [
+        "Danilo Krummrich <dakr@kernel.org>",
+        "Zhi Wang <zhiw@nvidia.com>",
+        "Simon Song <xinmengs@nvidia.com>",
+    ],
+    description: "NVIDIA vGPU VFIO variant driver",
+    license: "GPL v2",
+}
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 06bc8508064d8..6f958cceeec03 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -118,6 +118,7 @@ const size_t RUST_CONST_HELPER_ARCH_SLAB_MINALIGN = ARCH_SLAB_MINALIGN;
 const size_t RUST_CONST_HELPER_ARCH_KMALLOC_MINALIGN = ARCH_KMALLOC_MINALIGN;
 const size_t RUST_CONST_HELPER_PAGE_SIZE = PAGE_SIZE;
 const unsigned int RUST_CONST_HELPER_VFIO_DEVICE_RESET = VFIO_DEVICE_RESET;
+const unsigned int RUST_CONST_HELPER_VFIO_DEVICE_IOEVENTFD = VFIO_DEVICE_IOEVENTFD;
 const size_t RUST_CONST_HELPER_GENLMSG_DEFAULT_SIZE = GENLMSG_DEFAULT_SIZE;
 const gfp_t RUST_CONST_HELPER_GFP_ATOMIC = GFP_ATOMIC;
 const gfp_t RUST_CONST_HELPER_GFP_KERNEL = GFP_KERNEL;
diff --git a/rust/kernel/vfio.rs b/rust/kernel/vfio.rs
index 2aad900e6d971..7aeadad206542 100644
--- a/rust/kernel/vfio.rs
+++ b/rust/kernel/vfio.rs
@@ -38,6 +38,9 @@
 /// Reset the VFIO device.
 pub const DEVICE_RESET: u32 = bindings::VFIO_DEVICE_RESET;
 
+/// Write a value to a device region whenever an eventfd is signaled.
+pub const DEVICE_IOEVENTFD: u32 = bindings::VFIO_DEVICE_IOEVENTFD;
+
 /// The context in which a VFIO device reference is valid.
 ///
 /// Callback views can only be borrowed from the corresponding VFIO trampoline.
-- 
2.43.7


