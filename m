Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80C58606A6A6
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ra8tr+cg
Received: by kanga.kvack.org (Postfix)
	id 05DBA6B05C6; Thu,  3 Dec 2026 23:19:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00EA26B05C7; Thu,  3 Dec 2026 23:19:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E3FA86B05C8; Thu,  3 Dec 2026 23:19:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6D4CB6B05C6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:19:08 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D839B80278
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:19:02 +0000 (UTC)
X-FDA: 85504995324.13.C8485AD
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013044.outbound.protection.outlook.com [40.93.201.44])
	by imf07.hostedemail.com (Postfix) with ESMTP id C2FB24000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:59 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ra8tr+cg;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf07.hostedemail.com: domain of xinmengs@nvidia.com designates 40.93.201.44 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796357940;
	b=0eIdYwyLUA8vKC+5eKoBoaKgJ5eew5nTngnTmPmvBvllNSZM26Mc1ZBah70v/NvxYOAX1p
	h86tMrNDwql3MWTmfssV/mqI5TSwpJu1iKeWyhBq/PU6K/TlCGJMT2L5c/FGoBmjpZj9td
	m3l/H1Yv51/pL9hH8Ov1lSJ1RWNOTaM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796357940;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2wg+7yqDw/zktMpFCuhgzQmKTmCaEnGiNghUFA4H25s=;
	b=N+UxaznUMzrszjkzKcxvofp3A8h8JhVPiWOI+GqriOvqE638JABvjBnY50280rq0Mj/R6P
	U6kBY74DGPfDv3Bm+zMKOSRau5fB9bgVDUq7YsluqMHGO8Ppa1M9zcbeddmk4/wEDNWSIM
	fytAIt9VUIiLEqB+ow/HlAt1EfJn8NA=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ra8tr+cg;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf07.hostedemail.com: domain of xinmengs@nvidia.com designates 40.93.201.44 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tb8f94W1ge4xFFGl3neci+S3GU0LLpChsp5FQGRoKIVbmP9RfwPN8em+X4AgoX+dh5FjbzekCEU6gcFVqYancysvuJcxgH8I2s/fCY8byYGTj8ifzav7f1tpBf7k7q9wqtm0rfAZaz8lKdNAYsucLajfIGJXf0VZx0sEJYPdhBS7QfyXYD6KFWIGfHifYS4BYs1IlotzPJADfv/hGgSJiImeF7GN+v8kFZzlHkb6l50qdxK2rvXx90NhqoC0IhXY308mzuDaBiiWE2rWitAQDl9bJc491fxvhhtui1w8TpJb4T3K8CPCyGrIx3NFn5ndA262SVrUAeJ52jJ2JY0Iqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2wg+7yqDw/zktMpFCuhgzQmKTmCaEnGiNghUFA4H25s=;
 b=aTJUy8aIQHZq3OqqOp83SEriVXciNYFc8Kh9FxRPDrNt919nh0vg8ov6QtXXH5X5IDKIViGsGIJ1DLryPchdBQh6InkjJyaze6U7/Rd5pwOEQhU/o+ivYhwB75ZZ1T8VsxwWt8AWse5i7duyOH7yOufxyp5oPZd7oRdVk2HcLpJ2kTXE1doLiGaEY8YLJIRynWjiEbN25o2rqNtB/QU5g9RILDA+LNc5906Da1oQ75S2GDxzYfvialvLweZijMoQypDQBw7/MeOwNujqr3s5OPGQlFkDZqW2i4Qjk7McWuS/6LLDPXPoOUBFCV80uVeTEiiCFiE3j+0ZDU02PuhnQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2wg+7yqDw/zktMpFCuhgzQmKTmCaEnGiNghUFA4H25s=;
 b=ra8tr+cgCNrjl4unW26Ii7I/Vp1UHt3uzTUrNDj+ya7y/aOjsk3is8ywm7nvczJVqQ1ZD4pF+KHu9BrlStRkUftvUAvtxmLqxRVTn74T2VGYXj3MVHqyI6yNzi5Qe4CeCl7E3Da5K+0vkSvgvSz3NoRk0nUs3m21wF9oKZc90RKjUaDX075cyO0IxSU4rpKRHqQ7S5lpBBGnzp+qT11VXBISHt57Wwosr2c4SLya/ZgqdJU5kwaUd6h8i3mnwRLl14bthTRuXkHli+Sfx3lUNLOI8tBrKdnpoKQAW72Cet150lnii4d25r/d9Z7PjsPFm8Tgvhw7sWYZ8U21xSR/Zg==
Received: from BN9PR03CA0058.namprd03.prod.outlook.com (2603:10b6:408:fb::33)
 by PH8PR12MB8606.namprd12.prod.outlook.com (2603:10b6:510:1ce::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:18:49 +0000
Received: from BL6PEPF0006C3DE.namprd02.prod.outlook.com
 (2603:10b6:408:fb:cafe::13) by BN9PR03CA0058.outlook.office365.com
 (2603:10b6:408:fb::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 04:18:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL6PEPF0006C3DE.mail.protection.outlook.com (10.167.249.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 04:18:48 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 20:18:25 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 20:18:24 -0800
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
Subject: [PATCH v5 3/4] rust: mm: add VmaRef::size() and VmaRef::pgoff()
Date: Thu, 3 Dec 2026 20:17:23 -0800
Message-ID: <20261204041727.4021092-4-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261204041727.4021092-1-xinmengs@nvidia.com>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DE:EE_|PH8PR12MB8606:EE_
X-MS-Office365-Filtering-Correlation-Id: fc915ea7-7fcd-4279-033e-08df51bdb1cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|1800799024|23010399003|82310400026|10067099003|56012099006|261021121427099003|261102123227099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	s6ijBo3YkYu2Ca22fa3Ulj8WBdJDWkBxPAiMHCis+Tk9euqZ8q+FxuBjMKP6WXliZWcnEquFcSWyFASPYN8lt+XViEp7uI3qn3azgLL5ztVP1aoJwWN4GXOv2h8wgTbtLZlWcvQUqABgm+doe4S4yuqcUyZp3SbNacf4YrSTtG6DZmxRAW9Czacy1w9zW9UzrG+8zW5XWEY2Rws+fee+igqV/LTcqO2Q9sbQdl/nJIvMqhRiGAHTrIbdNun0z49FSOaWfw4pTpLMraGYnhyeQbhT9OI07cnhEZbkIjVD/QmqZsXxcy+plhCuVkM7MpUsAMa2SLG1/2NtgHzO641js/INtMMhnxE7cCLrhIGTztK2GnVU64DPN1gsFNIcuWWDyTmDYiOCYShGEOv+DalybScxXJmna3XE1dM5+GU7MxisM3ZnUK4yV3TUB9jNYLqgQLGNS4Kc3PRctAgy5DUJ0e4fWMzG39B5zxwAvXBGf7AvuaFk+HM/oz1oRdMEbzkqhkyB/KytXyeeKwecAQSwkXHXoHTwAb1mepjTTBM8Gc/ocoajm6FKYnh+QoqbdYPXbNBSnAJv1YTEEfgYN6NVMuA3QlHnFj5gaqlKhpQPGh0hMVgafj5MlWaj97VwucJyZXEXTCYEPYxL25RyntOivtx6Kb5lNYpPlbQeVe9wv+7JfvJ0th00NQnXLYa2R5XdYENffcI6ItdoohQCrLF3aA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(1800799024)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LGqoIe04pgmUG3Jx57jy9SUl6X40FDSrpgc5yJsjLrlqOwNDWRNDYD5cBQV0Niw70zHfxRgSOFcBZJpEAsSVOuhsaocfA7pVnYJZisQT0rmWDY9N6BwUVwDNkoykf1ffQoFgWiiiZUXKiYh9ajdZbcpl9HpUbaWyomIaLT6cydljYNTSveqt8C78aXvqkyA2DlFn9owiCp5eq2bWXpLibHntthmVVsYFBmnUj6M6AYaXMoBDL9SSPUiyKhLA0wxNP3OjN0s2Ocoz6bTakMsqq7zbmAWee8TKOQconlH2Y75YkJgWqzUMPrcgquYc4ghK39lbJJcomT/Aaq1heKZBba8Ex/lEd8mxRFAw3PxC6JFtL+ZMV/+s3u+c7BC8Mkk0OEIJf+Q/yB5O3+0++qpPlKC8K0hGAEnHxZBQX7s5//e3sL9TZ+v3F0I3Xzb5prTc
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:48.2183
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc915ea7-7fcd-4279-033e-08df51bdb1cd
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DE.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB8606
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C2FB24000E
X-Rspam-User:
X-Stat-Signature: qtb7ytn1wpx6dd7eejt3aw7egtkpcroq
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796357939-200487
X-HE-Meta: U2FsdGVkX18dkgiv3DFF2EI3/KsKwxl7pbZoEv89XlVuM9kobresv/jE7za3yA73kWsvwvbg4P9Gw+GvE4A8QilIiTdhwgODNBZvMbIPmjU/IoGcIMBhXk10Un8FPRygSMP1eijHHZ8Vyb++8NHYcmkgDXDOo/9G8SiTCi7cXld5PTKzQ+FuRh/8YlsbxlTYdnZtsPmQAfj1ClLa7u2460heuhgOuOcAQu3GTmYqoG/Xps8JxgGjPi01sp3mcYC8RH89LWsnD3lRy8h0MyL9HMcEeURS9/5VMF50bJofFhZdN8P1hDBG4MiMz2Zf+krE662CqPU/5VKW2fo8Zc6geHbMzU751ZkJnnC0rmp/dJ3GQJ0gzpkQHAVX+NJQXKOGjqPMzKz1pvIo4bkFw/ZAahzYlfWx34DSeEpWhi77uoK4WaP8ofaKZ+1yLkioiVzwsN+5luqmk52BiUMmDyJlxaRQwW84tsuOgBakcHCJcuOja67mOt1w/94XNh1qHNTMBc+7lgTzQus3S9IaxfY1rDZKIyqv2iBHc+8nOKwAjbCIVJnq2SMNNCjRgSU6TPwniAzkV8VhcO5/ChurtBLLeHiMtbwxsME3CKcLF588DmhtLQFhAm2Im8BAA348aRUiTPOFYLG0HmXhf/B/VwyPA8aYZMQhnBtTg5v50zma2OBlY8v6vgP3J6YeRG4NlIrQC9vgvIWlms5gwCfx22JEo2CdObF7uhjqicR6L9liaSRBgD+kowwWtdWr2XKsmW5bO7HC1P/dOK/6+dw8GlTxQl613A2O08Qz5f3m6fXrd5RKPDx02a4eWnMhrFs5254FztCU9COSiCRHNP+Bset8CQ9EAp3Or8jTEmY7lBoWYnAhMX/wu8cWYM05wngyyVAmAjsHzfnhjmJnbOXmNfmUDHbdaU0mW5wOeU20CfzvAJeMhF5bkMA3Wo0lNfYN4jCe9mOkpE+Pp9Q5brebBFQ
 XYRc9LSg
 pZ5OECcVgvavwOglis8rrWQuC7mnME8ILPHGW18Jb1laBvn+2Zc6i/ahRY4iyOuw5XBkBGBj7VuMBRbvqurmPMl1cPSbcZSw4dhpNxzneYa3RGDuRvXmlWDK358swMMx3zT8mIkUXPOw2+8u7boiRJtldGPlTxbQykeGvsLbFsI5/3S9n29PkdMEwfGKAzuzAa8OII5BzOViv3O+oKoFm9zOSwmvJd0i5nzqZHAJBjV3a8GGrO1B6q6ggbGhEZhL1k5gtPTRhHlSpilDVNEzJ9U55D7VlWIEZxo5lAICSFEH5O0sGpbnQZBqteOYiDhdAcwgvnw2UP6qrhiSt9XLa85PHpu5SaCSUb9BWmdRTej/njIIuToLsD/jkxqeezwFi7fS5Cc6FcpLtLZlMd2UYlZMGCsiKtpfXTb70NSue92OaZsV51YHbkxU3ch7RAV5xCH6R3o1lm+eMXGoZ1MspGoNSflyB09/FV5s8pu3md604N67B8UY8c0LBMRKiBXl9VGwVPeB0zXnh7NBRAD4jEibYRoR33UBp6vpvNedugkHXQKh8v1b4x+EVFozH44S/bRts/Mw2SAqMU7uf4K9TpTttIO1tOJlPnDu/Yzcw3oR9s8Qio52tOQeugyc80OFwRLiSUOMTof+6l5p3lAGyV5HafqfWumtthvd/4+lXGCIz1dh/yEF0+SEacHTgxBvvwiHVBy3KRN7cCHzuC/PN3u4WMfrQnysTJsLXQCshz275wifTjhLul1e2kY0AkIFZS9fzsOBzFYmX8E684mgSvci5fBHkaka5IehJIaOsl7W3ju+LAUC3PYFTm5M7j+IzSP9z7QV7DD3Gjj7u6Z3LsFTprrR2Ed4wIrRraQX6Nyye0FCo15LY3ttlyA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The forthcoming VFIO PCI abstraction needs VMA page offsets and byte
lengths for mapping bounds checks. Keeping these queries on VmaRef
confines unsafe field access to the MM abstraction and avoids repeated
length calculations in callers.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Acked-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/mm/virt.rs | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/rust/kernel/mm/virt.rs b/rust/kernel/mm/virt.rs
index 63eb730b0b05..b0210869b757 100644
--- a/rust/kernel/mm/virt.rs
+++ b/rust/kernel/mm/virt.rs
@@ -92,6 +92,20 @@ pub fn end(&self) -> usize {
         unsafe { (*self.as_ptr()).__bindgen_anon_1.__bindgen_anon_1.vm_end }
     }
 
+    /// Returns the size of the virtual memory area in bytes.
+    #[inline]
+    pub fn size(&self) -> usize {
+        self.end() - self.start()
+    }
+
+    /// Returns the VMA's page offset (`vm_pgoff`).
+    #[inline]
+    pub fn pgoff(&self) -> usize {
+        // SAFETY: By `VmaRef`'s invariants, the VMA is valid and the mmap/VMA read lock prevents
+        // concurrent modification.
+        unsafe { (*self.as_ptr()).vm_pgoff }
+    }
+
     /// Zap pages in the given page range.
     ///
     /// This clears page table mappings for the range at the leaf level, leaving all other page
-- 
2.43.7


