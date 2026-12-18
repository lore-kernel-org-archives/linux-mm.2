Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C817606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OUzWoIk5
Received: by kanga.kvack.org (Postfix)
	id B29776B060C; Fri, 18 Dec 2026 13:02:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB26B6B060E; Fri, 18 Dec 2026 13:02:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92CF76B060F; Fri, 18 Dec 2026 13:02:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5CA4B6B060C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:02:56 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AD84C808F9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:02:55 +0000 (UTC)
X-FDA: 85557874710.01.A0A20BB
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010028.outbound.protection.outlook.com [52.101.85.28])
	by imf06.hostedemail.com (Postfix) with ESMTP id 5996F180013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:02:52 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=OUzWoIk5;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf06.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.85.28 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797616972;
	b=mz8q593tjmjIiGjhGHE3MsZW5jwML5xMcHoTpGqW83aDj/rl6QHJ1lDzs/qRLV3eRb0owt
	KeJp9FoS4zAZYrzqUrUZ2mQEojIFWQXEmqSqSnzFlH/fC8Ks3sk+2ELEyZqGxREiyGTJya
	qYoZez3uPeFUBAuytz62rpEjr0jWb74=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797616972;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4OrQfK/GXdG4MQ4lbFF9mT8r6HukoR4ovsHgD1rTTsU=;
	b=bqSqWrdT0/WIUzbiWh/yKqUBuHx19hyEihCmKv2uI66ihUFyoq1z5sm8QZNgitiQytLQKy
	OwoXvI4bpj2y83X4g0usLnqMC6vEmt8DvljL/vq3nEjdUovnmvkdy7ho2mQLOOcIong/9n
	dAypsFeL57DVBSqhESxJq0i87tDfgHM=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=OUzWoIk5;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf06.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.85.28 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RkdPt0HBu/sH7l8JdTgEu4+Ggquy9rC6Ht2v8HbxzEQPIBnODRiCFYfv4VgRs9GOh9J79XbOfJ54hEd0gM5kZVc/No0y+yRGEj7z1xvny9DaGIJ9asrenudbOOlT4xkNzKzhJipy7v3a6Cq3grEDuSRl/h/xqT0bC/ksTgNEAHpgC9l4qToRsSuHCPN5fjh3q6M3PEYK3qSlQbJLyzs0xmsVJQCfp9qbNqZSmpFihKCbpUAeiMKt/1peRgTn96knj5FghV2F9P6JTnyHayy53vtY7A/Y9cbol+gplOnvDQgvGQesxOVtPLUJUdb2bcgR2OZyv8x+AD6IwIoxn7nOWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4OrQfK/GXdG4MQ4lbFF9mT8r6HukoR4ovsHgD1rTTsU=;
 b=zL/NOCH6aic3nHPXaCQb0oNUTsRJhZtf90e5UE4auKQ5oAXTK+Y3YZ+gwFwzrAMknaMmRoxazpt+h1UnQz0rs7VIsXZN557KMue55NNJoeMAZNiGJxgKiue5DI1kk+lz7vdXRMIeRqIXTpCRthk1cE2BpvEiirPUsu3DA/1dKKL+lyjMk6k/qinpkQ/PV7EMt7yj/d3+Zw+PngWVr1DI7aZOhZODDwJH2jyB8CpdAA6BnPMGvWgUvCgEjriUF0K7GbtjrADJifxRXFot/ybNqu9eacg4QvYRWdT+n7SWkPsi7DKlLzdx0N5ecQ1LBAM6LxwPr92adkbQGlLoqILafQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4OrQfK/GXdG4MQ4lbFF9mT8r6HukoR4ovsHgD1rTTsU=;
 b=OUzWoIk5jWF/aD6QF1vivYaUuu4v+Fm1n7gzLBkZLR5XT0IfjcIyGnMHZW13nxykXp0LHxhFnt2ZRi2U/c4CkOcs2N05603qpKCIcEmgHS0Js0uffzFQ9jC2jv1B+MgoqpJ8l/2LetZuse2l/JJmAh21XLYF/cCy8lcrTpH3QBa4GLBj2fxW8dfozSb+7NNwn+JvuDZkMfFDr8ijfbe+WPSvs5tgrbTIcWbrpeymV9zbKLsPUUGvSJIJuXaIgNuCkNfIPkDPIjcuvSvPI7aFQaNTEiWzI2i6PVkXVokqkJD6Sln6tSjhojIBFPzPSGiSqtfJ34MOqJog8PYLGSCoZA==
Received: from DS1P221CA0010.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:451::16) by
 DS7PR12MB6021.namprd12.prod.outlook.com (2603:10b6:8:87::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.10; Fri, 18 Dec 2026 18:02:30 +0000
Received: from DS2PEPF00006E22.namprd05.prod.outlook.com
 (2603:10b6:8:451:cafe::a6) by DS1P221CA0010.outlook.office365.com
 (2603:10b6:8:451::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:02:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS2PEPF00006E22.mail.protection.outlook.com (10.167.23.215) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:02:30 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 10:02:00 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:01:57 -0800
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
Subject: [PATCH v6 2/4] rust: vfio: pci: add Operations::bar_len()
Date: Fri, 18 Dec 2026 10:01:33 -0800
Message-ID: <20261218180138.3970518-3-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261218180138.3970518-1-xinmengs@nvidia.com>
References: <20261218180138.3970518-1-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E22:EE_|DS7PR12MB6021:EE_
X-MS-Office365-Filtering-Correlation-Id: fe6b2cdb-2248-424a-3b72-08df5d31158f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021135927099003|261021121427099003|261102123227099003|261102130727099003|261009223027099003|6133799003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Nriv3Y+zQGgS8RTwpR97dC12n94a5chYA9X/m3ERJkjJgSqsOI50Vf7JfJc/Sw3A4AZHTpbCGsxvLGsBupzKrgTtsNWT4DLm3HEKCF8CBKk7BHi8DlQ/2d7iAYt5C+0dfWx/72cuzGf8NFz13MEeDGop+1lalPA6kdwVFvJVjX5nl8gRttXT/n+/fd6KGUVGEIjmcvBURWmL+LwuJW23pjcvIhSU2LFDXu5AyJV0mg51nrH0EbnBmbtni3TLgEAvz8AsBkox+NoJrRUSBJ32nSL3qFUb/9pMddXdEw1/gMqjW0XdO2ofxETi9I+UxXOvZmoMW3x+sjbsPQ05Pu6PMZBQfU2UWYh+Zmhh1lzyF0JpO6dyAE88zuICtyBoJXvu0Ohpkor7HVw9Sb9QbPmEwfrRnDcCQmmFas19niTry3COyS8XYoU3986qF7TTvN0WQQAMz4CV6zCbtYVrsAcD67tkNcXnhM8/vS3EFWW70kAuWJbJPNe7DqzcYqLnNBngZNl+rpIIArmFL8SlWL0sme5qb8KnI+AHJsekWFB0UxyN07d6XhzQMmWjTErmx4VtF1R6kwKIAjnXW9SdLdmzTvtoXLAgLoVQbX2CR7JyNoI7T5YEqEUdbj4bkCjZjC2eTxeDJxkU96EpsJ+jQBaymmjoUgxvx/qgFS2EYGVWzwwLgnCdyMs9er0SvEoXo1W2u8EQMGF3Kch9oMR3hhj1NA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261102130727099003)(261009223027099003)(6133799003)(5023799004)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ze2pf/HK0hf/cnNSesb1zydyaJHGfhp4Tb9p4JZrZNONhWU4Z6xM3HN4o4JtIdMcaMKHdv/3lMQgonyPtCGcAAk7TA/WIsEVxenXetaQFrws5ALEl59uN84yNXagtNJdCNb1KN0trKdAMC61lE9SSqTHuWvHJ89g3XypbsRwk/OPN0NUE2EEr1ZBTouq2La3F+CNBtB0eAWBIAe5aP7x6Z5XSXoSBKk01j5qZaGYk6lnOEV92E655qq8OA7hZmcSZEqSAQs5lguu6DqV5gPIPDMmWec9xbspd+VrNbdX02AT/V2iw/OnaVxQR6BOlq4kkNUA9odQAk6vc2+ZQRNg2PjlMnG6286wRYajCg8CYj38lCKqLfIdQbI9k59/3RsvlSNT6AZtSvyN2tAMvNgBfgoSV3ilImUcLdEw212zMSwcsqxsKPqVTplczYWJKmIS
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:02:30.5242
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fe6b2cdb-2248-424a-3b72-08df5d31158f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E22.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6021
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5996F180013
X-Rspam-User:
X-Stat-Signature: o6fyizsaedkw7pzrnrd146kzzrg8886s
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797616972-611974
X-HE-Meta: U2FsdGVkX18exX0LpCtHJjxmn7rbp+aciGnbzl9ubItzcD8c0CHCdmhHtjWLLUa3i2RN3uGrFpLoqageU75o8b1w6SuqmPOJwA5IJL0sac+qgYfYR3dZunYoP/uRI4HGjdMwiASFVm4cARC4NQ/jagfolP3VVQgpO9MVJXSKqieZSNWl8bkZtlfM5X5cjzCeoBRKg7Y3Z09BfeqK2vDKteNyPD8r3R6tjvSZCI28R8yjpXSkp/TyJZj+a1/YnOLSr990z1u7Sdd4aaDZ8hQEtQWC9EdAtviExohwFlS9qpQGGjoyAFT+JQW3kGX3wYxfCDompHMK65GS7UGeD0wi4Ny5pgUxSGKXNfe694KUkluIKrJuw4FVd6RzfhagIVLehF7ZH3Ty1jwJegeeHJxqzanK9cmwUeqSjXRymc3gU9wSVeSyOhZfXbmPDuXwfPUJGGfnVKmgg9nHx7d5S6LEzt+8EWDhirwWQt62MLRWC861qOOszH6s6Faxchy2p43cvcMxg0ooQY6vl6PqwKBEIQ5pfz/dYFlg5I4584cM/avCaHxPqNrqffH/76voAe1HnxKdOUdrV4wdDGf36bdTBNaumfC8WqDnu6y428cev+o4uw4vvphuLDb6KIByr34tPEsgVBrUeMd5tcGJ8HSM0NY7sdR751zNVSjAD+8ndm4iO+gH7aAYirc7OqT2i2eMZ7dnUhmdz2NiXsLOrATNjbjezBJ8KIWnWlqeraVuIjaQE97+Q1CJQRpCV05RLclHR+LSc/9OOLqJ/yjg5DR6xkIber0wiDiWgLHp750HQcHta/S1BNA88hEsnH9VmDTfFDM8EZCTewrnI3hXVHPC04op7YgTAsyw6YMwGvBCqgoe0M/whZO9ogg0rweXEzb2mOkeuneWxb2YGCJGAKDMP2tbxCc943RZxm5QSfiwhI57Ott4bNncO1jDcqbOcZG3tszVBPJEQWGfeeQi17Z
 tBleAW1b
 +JJpVaXEU8+q0bEF0O2M4DLjwDjmp2hAqjWJY7ZYkAWFHbCnulVWv5nq5HZnE5xzdbXQy2ybRAXB7g2/UclWn9UpGyDDrs39INhb9eLbJGlgxYcemvebV70/L4Rq8jr6vltgZYFP1f/lyR2CWiplufZG4w24zmVC+VRH5lBdiJf0zazJIaYBByam41URuEXUrijnulJeiYubPBxipaOa2ZddPKjdQUHnSn8zvBhBU7d/G2Kvh6cA14cd32LeXcUM8TLdGTuqy0c9BDKPHvlv9AGBMTeaVjzxxOj8Zf0xPleHc96nytsxVy1k85snUK7UtKIXgN/8TXzawAXPMcY94d24NssVurB5NiizSph3dueaUCvWJyxDFpGGVJj24JJUbAgZEwB/GoFtEeZaR3Evmw2GHqYXNspg2UpZk0Qpnmmu2bHMrsZAsyYRdsLaQfBoVmK27GPd8kbUhymYrtPe3qG6xtcMRokloaueWoRawwPvjjvxdKuhbxCAxHqF8M4xUxLI6U7XHLaF2w12RqVyebMSceLoANhpusP2HbKvxSQCGOCzYxqUeEGrDr02T0SWi4Jd270KKD0j0dyyCYUqsijH031qPzNO93uodrKk3GbJ2xwepRLy01T42WqYxsK02C/zu1fHi5T7KiBypHYMDsz5JQ5ZgMpIwr9RiE+btfV+pZg1UF7sXPKD8KQkGtUD+aAr7Q3lKuV2CQEKu8xuUBx3wHOmYKKYrRkeYauUhZmDgL8SUK1Pv1ORCmO4boSYsqyzAqPEpUf3sIbupxOaGZiVWD0JWGhD+cIEGXj1gxi6LromhzNKQPfODfcZ81zhmAUL+eID+16MiCOF3DcalDTBrfaBY9Ng0Iff6oMv+y+dGb5FgdYVwu7K1EQ==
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
index ca83a6a56cd3..b62709c3e24d 100644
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
index af9f6a3d48d8..f154b390dae1 100644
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
+        // SAFETY: By the type invariants, an `IoContext` reference only exists while the device
+        // is registered. Unregistration drains the VFIO callbacks before the unbind of the PCI
+        // device completes, so the parent device of the VFIO device stays alive for the
+        // lifetime of the borrow.
+        let dev = unsafe { device::Device::from_raw((*self.as_raw_vfio()).dev) };
+
+        // SAFETY: By the type invariants, the VFIO device was allocated for a PCI device, so
+        // its parent device is embedded in a `struct pci_dev`.
+        unsafe { device::AsBusDevice::from_device(dev) }
+    }
+
+    /// Returns the size of the standard BAR `bar` as userspace sees it: the size from
+    /// [`Operations::bar_len`] capped at the PCI resource size, or else the resource size.
+    fn presented_bar_len(&self, bar: pci::StandardBarIndex) -> ResourceSize {
+        // A standard BAR index is always a valid PCI resource index. Fall back to 0
+        // (unimplemented) rather than panicking.
+        let physical =
+            ResourceSize::from_raw(self.pci_device().resource_len(bar.into_u32()).unwrap_or(0));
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


