Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45AA5606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UG6Etsvt
Received: by kanga.kvack.org (Postfix)
	id 76F156B05C2; Mon, 14 Dec 2026 20:25:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F52D6B05C3; Mon, 14 Dec 2026 20:25:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 571AF6B05C4; Mon, 14 Dec 2026 20:25:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A2C6E6B05C2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:25:48 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 154C71A0D4F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:48 +0000 (UTC)
X-FDA: 85544475576.21.FBDC3B8
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010067.outbound.protection.outlook.com [52.101.46.67])
	by imf11.hostedemail.com (Postfix) with ESMTP id DA06040002
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:44 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=UG6Etsvt;
	spf=pass (imf11.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.46.67 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797297945;
	b=05j1Zl7qRH61NQSR7sgJxLCRqKK9y/vztqzAW0LqNotmeR5NeRCPrR/AMqhurGqgMGAXdJ
	E2wIjUrGB+q7pN8wQr6EjO3g0CTzIvfWCy3KcX5hr2vAwZU0ye8wCGeNN9bb/FzuGginFE
	cr7m1avHc+ljEXkGwxvJW79y8cvXAlg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297945;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wgorj6WrRaxb2ZBg2YmQi2o0sXtrf6qkC9gLDiaX3P4=;
	b=ZarOWo97AwZwz11MUftBCFmEHfnzmzCrvLcJxzL0Rt/4pB4F0/Obpi4bzhwf1RGm2iPvyW
	OMkl+P0HtraudoTN672RglDCeRWc9pDV9MK/HEyWr2MU4HYRv6WZm3OmFxB4YzrSAR2mvV
	T+haUBA4S5lDaaFXdE4ATezpevLOE/E=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=UG6Etsvt;
	spf=pass (imf11.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.46.67 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vD5+vk/+ZKVFRYxnpdJaGary1ekxNySPS/EnYNpSWpNfm6BWvk3/EuoWb+HoHqkd31zDwqgUGsIcz1be49u8QvvjhMgCHV47GXdCYjrJ2ERykGfmm8GsFy0M0/AcapCVc2lrzyMJYUCg3W6D7tKXpbeRYROIl99NA5MTLyB5AY0FmNtO8ZtkYJZx05I79L7RRzi+JOZkjzuIXp4Hhwfl4Uv7oWhRdcgSepDl7Ydwt19iblk7pe669J4I7Vb0KnAFHQV/gPyGoE/l1USiAEHh4FVHUSlO1FnNDx4/W0SoaSf0pjF44qU/kiZcYqFENFpct/O/0xjjwnARcaFFZaHDag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wgorj6WrRaxb2ZBg2YmQi2o0sXtrf6qkC9gLDiaX3P4=;
 b=cPjHO8LJgk1ET7/CljlsUy8EMHLKemwb26TrUpC9fXfdMAgf4LSNTHnrTtKK928/p/R+1si/KcC2aEgOju+CcCySTDmCBKtoUAti4Zc1bFjHiZlzhOHj0HTeLnu5OJzYbJZYdZ1tuBKqS3mBV9B5Ql2lImXP26D1E0vSCPLY1sJRjZ7OL8Pygd4MRnpgk+CL1vy0/hXP2K/QcQ1bdMuK+nRdYfK7WfDWnov0o2ZPaM4KN8GaPzKI097dbi3ku9Mp/uOMFmREOOvac156BWNx7oU6QqYtwHec6pwB4rOymLxzbi4hbGDiJnfAs4MP6XI/qxypnCJ3J/5UH/SBVeCgqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wgorj6WrRaxb2ZBg2YmQi2o0sXtrf6qkC9gLDiaX3P4=;
 b=UG6EtsvtCGLdbR8hdI4vTErEmPzGOQTKEdrrqPMkENN9xDWcj9c8PnIq/oJyxbvW5/9YkDS9vfrOrjquUbd/OqcNou2CUHYQKe3mdbP29xlaRk6GJ8FJU30MfGMn85p8llQ3z6y/lAFuTP3qlrOBGT9n5b7a4qIxtPBnCNBOj2eq1lYdSo9u6CCGSVP2B//pdk7oXmWWxrcSlTsetkkiSv9DmS2o7zoAykAjOcNS9uuNw5KCktuxm7E54ahC7sEyU2pWJLw8AIIpSgQheobLkZQnFylsVuXLjs4qxXKlIATB9zV+Txzqd8pX80mQtB1jMBR6qvp3RdxqncNSMGxglw==
Received: from CH0PR03CA0186.namprd03.prod.outlook.com (2603:10b6:610:e4::11)
 by PH7PR12MB7164.namprd12.prod.outlook.com (2603:10b6:510:203::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 01:25:30 +0000
Received: from CH3PEPF0002457E.namprd04.prod.outlook.com
 (2603:10b6:610:e4:cafe::78) by CH0PR03CA0186.outlook.office365.com
 (2603:10b6:610:e4::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 01:25:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH3PEPF0002457E.mail.protection.outlook.com (10.167.252.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:25:30 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 17:25:14 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:25:12 -0800
From: Simon Song <xinmengs@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
	<rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
	<linux-pci@vger.kernel.org>
CC: Simon Song <xinmengs@nvidia.com>, <alex@shazbot.org>, <jgg@nvidia.com>,
	<yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
	<airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
	<kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
	<aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
	<boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
	<work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
	<kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
	<peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
	<linux-mm@kvack.org>, Lorenzo Stoakes <ljs@kernel.org>
Subject: [PATCH v7 8/8] rust: vfio: pci: add Operations::bar_len()
Date: Mon, 14 Dec 2026 17:24:43 -0800
Message-ID: <20261215012447.2730289-9-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261215012447.2730289-1-xinmengs@nvidia.com>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457E:EE_|PH7PR12MB7164:EE_
X-MS-Office365-Filtering-Correlation-Id: f0bb58a7-fff4-4d67-2561-08df5a4a4e91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|7416014|376014|56012099006|5023799004|11063799006|6133799003|18002099003|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261102130727099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/QHGeO309Xzqxzc2T4KmRnpqEdrU98g+/9IjcV8Px+wv+dAF2/TfKoUYWyiyszA9LcltNmNaSJazv+4iUayIEiDIPJ9zvDZIuEPTZAhvkb5abBTG3yVpSa6GFmSnsKWyiNSBPLaM3gIgDwVxhaAr7Er/THF2c+GwQfShoCY37zKBvtlOVutBLndpRcK9Z772o4vy6iq9Dl2A5ZyIlmtVQDfwSUNlZjWA2+huf9Ip3YUshmgLX04BY5WoHNhGM7gQ3IlmZVGgwd/KkcyGJGUES44YF2ZCt7GEMP8SBI1eS+rHbCA46ScGTYr0SqWhcU9zZCvbFyPdw00lmhFnjoxarzrpfkS8abN9A5fkuPwfHZoImOoKcwCaQmSU/hl4b6mQA/T6OCOk2b3ptgIsAL5e42SsbXGcEEwBJt38ysgj19j+EEfnhgtfiex25aWBsvtIIFTPFR7+kpbQyT1JNe8tif+H7aZE8KQIRSbswlRrdjzM2EpQF1L4F2Yq/XUD4iF/cFDa+5T7vuEdsZ6l+scacKTaZ/26joKcQVeSoIwFIMr/e9DjvcPmfIsO6Y09lYH+sYngnkyYXVwZJKVreWpkm7mHFmMyyDUzSlMDLw/mkzNwJ9VOt2z2IGpZ5rB3fd5JgrPkfySACLTfjb3ulW9oXEx6ZpUI275QCH3AuktaMcbW/Rh0zX4AELrHmSu6bYpPMDQxf4IWm6UOMaeVERexBA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(5023799004)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261102130727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sXBvVY1kZG9UY4LPRPnysKUP4UMcEtMr9tMzOcAv7rr6bj3jyO6737vzJ9uXhjGcvSCHDY/uWVqcUCkv2SwhnvqWOkDcJIRhthoB+GtedSWej7TR0dfD7VywwFo9j/LUFhPFhbw4UVW+UKn4dOWoY/K6z0jrj5JF89WIZvP2mpiNGOW1kssKBs81fm2jJ3uWv0v9nCNuoZYORzze2C4+fWizdb1ApFef5OgsHVMgw/Pkl6jt0CCGcyKZvprpxIWl6aqVjzn6MLFX6gWMd4Z3XiQAQnqCrS1/6V4+JI9As8W8eon/Xq5Nqof0i7uzCCmySdxMcA75CvAhTWryhDNtJMwv71d5BBDj2wq3jaJZnLoDtiraA9nmOuoa19aOL7QtjRgiRBTUV4QP7o8yOG8XD8oPQYmpNFAUS6VACtQugavvYjT9EeoO3ZDc0rS6JBUl
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:25:30.1041
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f0bb58a7-fff4-4d67-2561-08df5a4a4e91
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF0002457E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7164
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: DA06040002
X-Rspam-User:
X-Stat-Signature: 8w393s8qrkg88a1x49yrttfn91rc93pp
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797297944-314685
X-HE-Meta: U2FsdGVkX1/+8K53boedfqAAOUIfKuX2QFZ7u/IVTOpWRaJVnBWOJGnB4AdRUXXKmEIaZWO9amf+EyPgVJfg/++UckSIjMnYnIVytYqAbdE9+Hs8QE8JG3UnmsdaVTXF1CW1k9s9++f+KDKvYdyDfW4XE8BNv/FBNtzAyIGkpEtPzODgdL+iHtjxVugVqYr5Bv9c4XgYxJHhk3vPuUEUpgNin8wq0U4KgX1N1dT4NWUo6yJerPSnyImhFBqvQOT2VmrAUotWLqQr4GHUymAi8eP1n7h1HQuitg2qXncgEq41ZEYcsOhHY6aaAmRnZh64g/3JMdkcofJFt+Zgjw1Y/+u+BidRN8JN3R3C3iwkJQvUpAGMHcchqmB1bs6s6rN8eQ15JB83TU5+aBnz39LCrD+NNhPT7dU0Ydcd9I7FTXjhNaQYooWlXHeh+ZMQ5ZquNT7CXM2CZHjt6Qsgbe9SJpVtFN+l69+9848zaNuj6jiiIoSPYWm4lWP+I2BPXXtSTsh+ms+3+KGSgpfXa8r8E2HWyiESgrzmb3TTStHBgpWgKGAUVX7trV2i/2155f3pKRHE0NEoh25Sk8DbYVsSMwhR2FkyVx18F0uoN4IV7lxLwtDgpYS5U9LRgVAderd3UQvlRLsITquVFEKJALWDFw8h6HbTONPFX+q0RRWyi8LlK+PtNFi4fPCTRCI4U9IVa8F+QlgkpyxvHFMu1/CiTxngszTIl9Q5EVwmSiHB2Vr9SPbTx4iwZeRa/8QxfwR0t3YbB+lmosyb6ByU9UEAEw2PaAl74xuK+0E82ZZDe0y7eBe2qtDxBzf0l2988yCquFLI/TYg4RWu6dz5HyOlVf08o9qgoJCemSwLSj2iJia+DBRYymzURkhevYULEsjsXwRwBw7oUCc46I2nOH5WhQfUkTr112zc7o9T5cb8G0mO2wo4gVPckG6J/0gQZhO8i7bfN9z/O5xvN6zu11C
 igBK4DVv
 R//pekSoGvxLvr/7/BjfPidmaXkU4xI5OsDuDeE4JHRSa6zS/Shp0A89+BCtl2krd7I7feL322Ihj9+2cRtKDG6pm7ZWbfGCItwl0r4h3L63tjVLdxWsauWisZuxCZ96G8k9IXAuLlDmsC/WPvDRrsGLoQj3ycnezOZaxfSPEWvkd6lQ89gN6ZH4FeUnPqSUAG6SLC08ULUuEPxkyAl4jbA0cgw11Z6kvkRTD2aMtcP8X+QdLxlQEtlm/VcfuH0SauHH+Vle0JtKXVHhIagLey8I6H8y6ZiTTfiaV7lRCbGcz6O3FVxbHHw32VOkz5/v+oapQ+OirRhQIMFw+5agSv1iOlCHzJ3Hm52dofCYv6v/1CbKNdJ/Fh6BP05DyEnxfi6fJVFsyUOKZy04PS78F3b9Gqt34IqWR5ahfMzmDvdzjx4YftHRqTNMkS4cahLfqjYQi361UZOlgUJUSuK9KhbMD7CunXl4bm+/IxUb1zNrIAVTC0HYNxK/rALcBCmkOa9aqbLmx2MQhljqSLEwBvoCMCYwi/ev2Fl13l6WC3nrbe1ZcrsJS0p3py8yVB5Oe9f52vNVX/Cp6y1dSaA9hOzVaZu7k7cE8en0xSo/RDaNtgvyxUt5nwJUhuiCorEgB+KOaOvo2cyR/oFNZ6nEXioyUKs8NWn3oFdOZE1qlrbEHIFB1OPoBcqAPgWsHDUXDi/oAOwYjpZSbNUS/m4alNvQa9Kw8jpA2iPu02FLfZz3T/XQqePRHkjNlrDoyla0N0tPuZE035GmEzJeoDahn1BJLmP4Yhv8rlLkk6AHAKaEO1k6gG1CSakxtN0UFPsrsXPjVsjDo+i+yYJsMsvpzARYcL4RPlNRvQpSEvhInlK+me3vq+f5j7SLntw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A variant driver can present a BAR to userspace that is smaller than the
BAR of the hardware. The VFIO PCI core provides the get_bar_len()
callback for that and uses the returned size wherever it presents the
BAR or checks an access to it.

Add Operations::bar_len() to report a BAR's size through get_bar_len(),
capped at the size of the PCI resource, and apply the same cap in the
DMA buffer export path.

The core first calls get_bar_len() from vfio_pci_core_finish_enable(),
after open_device() has created the open data, and again from later BAR
operations. Add a private DataQuery context to access the callback data
from both, because none of the per-operation callback contexts covers
the first-open call.

Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/vfio.rs     | 19 ++++++---
 rust/kernel/vfio/pci.rs | 92 ++++++++++++++++++++++++++++++++++++++---
 2 files changed, 100 insertions(+), 11 deletions(-)

diff --git a/rust/kernel/vfio.rs b/rust/kernel/vfio.rs
index ca83a6a56cd38..b62709c3e24de 100644
--- a/rust/kernel/vfio.rs
+++ b/rust/kernel/vfio.rs
@@ -44,9 +44,9 @@
 /// They cannot be refcounted or shared across threads.
 pub trait DeviceContext: private::Sealed {}
 
-/// A callback context in which VFIO keeps the device open.
-///
-/// Registration data and open data are available throughout such a callback.
+/// A context in which registration data and open data remain valid throughout the borrow.
+/// This covers I/O callbacks on an open device and the part of the first open after the open
+/// data is created.
 pub trait IoContext: DeviceContext {}
 
 /// An ordinary device reference, without callback-specific operations.
@@ -70,6 +70,9 @@ pub trait IoContext: DeviceContext {}
 /// The device is borrowed for a VFIO region-info callback on the current thread.
 pub struct GetRegionInfo;
 
+/// Internal context for bus-layer queries of callback data while the open data exists.
+struct DataQuery;
+
 mod private {
     pub trait Sealed {}
 
@@ -80,6 +83,7 @@ impl Sealed for super::Mmap {}
     impl Sealed for super::Ioctl {}
     impl Sealed for super::Read {}
     impl Sealed for super::GetRegionInfo {}
+    impl Sealed for super::DataQuery {}
 }
 
 impl DeviceContext for Normal {}
@@ -89,12 +93,14 @@ impl DeviceContext for Mmap {}
 impl DeviceContext for Ioctl {}
 impl DeviceContext for Read {}
 impl DeviceContext for GetRegionInfo {}
+impl DeviceContext for DataQuery {}
 
 impl IoContext for Write {}
 impl IoContext for Mmap {}
 impl IoContext for Ioctl {}
 impl IoContext for Read {}
 impl IoContext for GetRegionInfo {}
+impl IoContext for DataQuery {}
 
 /// The data the driver of a [`Device`] shares with its callbacks.
 ///
@@ -298,9 +304,10 @@ unsafe fn callback_data(
         &T::RegistrationData<'static>,
         Pin<&T::OpenData<'static, 'static>>,
     ) {
-        // SAFETY: By the type invariants, an `IoContext` reference only exists during an I/O
-        // callback on an open, registered device. VFIO excludes the last close and
-        // unregistration for its duration, so by the type invariants of `CallbackData` both
+        // SAFETY: By the type invariants, an `IoContext` reference only exists on a registered
+        // device whose open data exists: during an I/O callback, or in the first open after
+        // the open data was created. VFIO prevents the last close and the completion of
+        // unregistration during the borrow, so by the type invariants of `CallbackData` both
         // slots hold valid data that nothing changes, and the open data is pinned.
         let reg_data = unsafe { *self.data.reg_data.get() }
             .expect("VFIO registration data is expected to be published.");
diff --git a/rust/kernel/vfio/pci.rs b/rust/kernel/vfio/pci.rs
index af9f6a3d48d8b..ae532616da752 100644
--- a/rust/kernel/vfio/pci.rs
+++ b/rust/kernel/vfio/pci.rs
@@ -10,6 +10,7 @@
 //! C header: [`include/linux/vfio_pci_core.h`](srctree/include/linux/vfio_pci_core.h)
 
 use super::{
+    DataQuery,
     DeviceBase,
     InfoCap, //
 };
@@ -34,6 +35,7 @@
         from_result,
         to_result, //
     },
+    io::ResourceSize,
     mm::virt::VmaNew,
     pci,
     prelude::*,
@@ -226,14 +228,35 @@ fn get_region_info<'res>(
 
     /// Returns a limit on the length of a region that may be exported as a DMA buffer.
     ///
-    /// `None` selects the length of the PCI resource, which also caps a returned limit. A
-    /// device without this callback does not support DMA buffer export.
+    /// `None` selects the size of the BAR as userspace sees it, see [`Self::bar_len`], which
+    /// also caps a returned limit. A device without this callback does not support DMA buffer
+    /// export.
     #[optional]
     fn dmabuf_len<'res>(
         _reg_data: &Self::RegistrationData<'res>,
         _open_data: Pin<&Self::OpenData<'_, 'res>>,
         _region_index: u32,
     ) -> Result<Option<u64>>;
+
+    /// Returns the size of the standard BAR `bar` presented to userspace, or `None` to use
+    /// the PCI resource size.
+    ///
+    /// The VFIO PCI core uses this size for region info and BAR sizing in configuration
+    /// space. This size also limits reads, writes, mmap, ioeventfd and DMA buffer export.
+    ///
+    /// A returned size must be zero (unimplemented) or a power of two. The size is capped
+    /// at the PCI resource size. The driver must keep the MSI-X table and pending bit array
+    /// within their respective BARs. A shortened BAR cannot be mapped unless its size is
+    /// page aligned.
+    ///
+    /// The first call follows [`Self::open_device`] in the first open. The size must not
+    /// change while the device is open, and calls can run concurrently.
+    #[optional]
+    fn bar_len<'res>(
+        _reg_data: &Self::RegistrationData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        _bar: pci::StandardBarIndex,
+    ) -> Option<ResourceSize>;
 }
 
 /// A VFIO PCI file position, encoding a region index and an offset within that region.
@@ -369,6 +392,37 @@ fn callback_data_with<V, F>(&self, f: F) -> V
         let (reg_data, open_data) = unsafe { self.callback_data() };
         f(reg_data, open_data)
     }
+
+    /// Returns the PCI device that this VFIO device was registered for.
+    #[inline]
+    fn pci_device(&self) -> &pci::Device {
+        // SAFETY: By the type invariants, `vfio_pci_core_init_dev()` initialized the wrapped
+        // `vfio_pci_core_device`, which sets `pdev`.
+        let pdev = unsafe { (*self.as_raw()).pdev };
+
+        // SAFETY: By the type invariants, an `IoContext` reference only exists while the device
+        // is registered, and by the safety requirements of `Registration::new()` that ends
+        // before its driver is unbound from `pdev`. So the PCI subsystem holds a reference to
+        // `pdev` for the lifetime of the borrow.
+        unsafe { pci::Device::from_raw(pdev) }
+    }
+
+    /// Returns the size of the standard BAR `bar` as userspace sees it: the size from
+    /// [`Operations::bar_len`] capped at the PCI resource size, or else the resource size.
+    fn presented_bar_len(&self, bar: pci::StandardBarIndex) -> ResourceSize {
+        // A standard BAR index is always a valid PCI resource index. Fall back to 0
+        // (unimplemented) rather than panicking.
+        let physical =
+            ResourceSize::from_raw(self.pci_device().resource_len(bar.as_u32()).unwrap_or(0));
+        if !T::HAS_BAR_LEN {
+            return physical;
+        }
+        match self.callback_data_with(|rd, od| T::bar_len(rd, od, bar)) {
+            // DMA buffer export with a driver limit bypasses the cap in vfio_pci_bar_len().
+            Some(len) => len.min(physical),
+            None => physical,
+        }
+    }
 }
 
 impl<T: Operations> Device<T, Open> {
@@ -662,6 +716,7 @@ pub fn core_get_region_info(&self, info: &mut RegionInfo, caps: &mut InfoCap) ->
             };
             return to_result(ret).map(|()| 0);
         };
+        let bar = pci::StandardBarIndex::new(region_index)?;
         // SAFETY: `vdev` is a live `vfio_pci_core_device`.
         let pdev = unsafe { (*vdev).pdev };
         // SAFETY: `pdev` is the device bound to this driver, and the PCI core validated
@@ -674,9 +729,8 @@ pub fn core_get_region_info(&self, info: &mut RegionInfo, caps: &mut InfoCap) ->
         unsafe { provider.write(p2pdma) };
         // SAFETY: By the same reasoning above, `pdev` and its BAR `region_index` are valid.
         let start = unsafe { bindings::pci_resource_start(pdev, region_index as c_int) };
-        // SAFETY: By the same reasoning above, `pdev` and its BAR `region_index` are valid.
-        let bar_len = unsafe { bindings::pci_resource_len(pdev, region_index as c_int) };
-        let len = len.min(bar_len);
+        let bar_len = dev.presented_bar_len(bar);
+        let len = len.min(bar_len.into_raw());
         // SAFETY: `phys_vec` and `dma_ranges` hold `nr_ranges` entries, as passed by the PCI
         // core, and `len` is within the BAR.
         let ret = unsafe {
@@ -686,6 +740,29 @@ pub fn core_get_region_info(&self, info: &mut RegionInfo, caps: &mut InfoCap) ->
     })
 }
 
+/// # Safety
+///
+/// `vdev` must belong to a registered `Device<T>` whose open data exists until return.
+/// The VFIO PCI core calls this from `vfio_pci_core_finish_enable()` after `T::open_device()`
+/// in the first open, and when handling the BARs of an open device.
+unsafe extern "C" fn get_bar_len_cb<T: Operations>(
+    vdev: *mut bindings::vfio_pci_core_device,
+    bar: c_int,
+) -> bindings::resource_size_t {
+    // The VFIO PCI core only asks about standard BARs. Treat an unexpected index as an
+    // unimplemented BAR.
+    let Ok(bar) = u32::try_from(bar) else {
+        return 0;
+    };
+    let Ok(bar) = pci::StandardBarIndex::new(bar) else {
+        return 0;
+    };
+    // SAFETY: `vdev` begins with the `vfio_device` of a live `Device<T>`, and by the safety
+    // requirements the open data exists for the duration of this borrow.
+    let dev = unsafe { Device::<T, DataQuery>::from_raw_vfio(vdev.cast()) };
+    dev.presented_bar_len(bar).into_raw()
+}
+
 /// Build the `vfio_device_ops` vtable for a variant driver `T`.
 ///
 /// The open callback and the implemented I/O callbacks dispatch to `T`; unimplemented I/O
@@ -766,6 +843,11 @@ impl<T: Operations> Device<T> {
         } else {
             None
         },
+        get_bar_len: if T::HAS_BAR_LEN {
+            Some(get_bar_len_cb::<T>)
+        } else {
+            None
+        },
         ..pin_init::zeroed()
     };
 }
-- 
2.43.7


