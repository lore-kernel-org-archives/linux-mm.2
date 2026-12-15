Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58A65606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BmcBG8Pg
Received: by kanga.kvack.org (Postfix)
	id 7E3596B05BE; Mon, 14 Dec 2026 20:25:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 793A16B05BF; Mon, 14 Dec 2026 20:25:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65BCC6B05C0; Mon, 14 Dec 2026 20:25:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D6C26B05BE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:25:40 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AE03BA8E97
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:39 +0000 (UTC)
X-FDA: 85544475198.08.5936083
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012067.outbound.protection.outlook.com [40.107.200.67])
	by imf07.hostedemail.com (Postfix) with ESMTP id A69C740010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:36 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=BmcBG8Pg;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf07.hostedemail.com: domain of xinmengs@nvidia.com designates 40.107.200.67 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797297936;
	b=VOfOq6WQtVJmdA3vZBCs0kJ7JFovbkcM1Ms2NU2U9kTAvswvgOT6su0LBrXCytzYmmPWjC
	e6Q/L3I96eNxCHP8MtmLNqhHyZp+hssMQJNsJE0gZFZ1JjplLvrNjtQ2E0rFX7isMd4Lj+
	tdtD6zMNtcsZkhIX2B8oUB1UQOyF/io=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297936;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Yp2kJt4Pz1hd8AD8pZNqvhRxMuTaY/L51tBsWjfK538=;
	b=c1VNuP59COMNm01yPbe5uayR58BjXMIq+i3qPGrt1d5wkctWnJGnmMUML+FgK8qecfYzw7
	VhhY142SUOkkj6P+W0ipzEAw+KFVDP8rxr4ipvzoHr14TMl6JiTwDevoMQqDMleslWNhLy
	eeey+zerq1ta/54mMSraXuALsug45a8=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=BmcBG8Pg;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf07.hostedemail.com: domain of xinmengs@nvidia.com designates 40.107.200.67 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V8CW/bVEixGZlLWP9RnbFa9amhSLfNPZs8mj7RXnlTcPw9k9lcGomtVQ6l1jP7lSx1AnGUPntxlOYx76q5uRv/Wxg2WkqEo3gcKtFzMeHa7yJzgTyTxFDMM3HNIQkMifFLF5+2lu6o6cNeB6qsM8QQhkpB6f5zg2bIhO5HslXLnnBZvBdbyecu85Ybg8mLA53kWR6jrm3XG5F0PEphQYJ+hFD5ctrFzvsEAUM+o7aRiXwzjzZENiQAsQZNh9J34cGWULsPWkCwXnwStnPsp95E5qBTe7PbcCcsVdOvLtcDfKMfG9WJg1BBG5P1dd5Waab3w6Q9evRrIASJEFcw+GTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yp2kJt4Pz1hd8AD8pZNqvhRxMuTaY/L51tBsWjfK538=;
 b=nEQnO4VflsnC7bIstOvNyDkcEq2sIIqzcabzkvFHgKGxfM3MwN9HkOMf5DLk+d4kccKJGmMpJO5Iu+cs3QUZUM//HJHpq+ZW7s84tApXHLpm0BXbf65/JaaXIus+6iNIsj/MT+3IvUJPNPH9rnkw0q69k4dZV8QEPkXHRVcoruQLvEL3Xu5p2hn+bLQfFymcycUAfRgB27yhODqRIvDY0tl3UfaF4LcYpUNmsRFZ4mvB4NmgJ+yXktQiQzHXZVNBx9lbMkGOBaow9zzPlIEWL8y9nuZcJ51etZFLj4/AyyweQVLW/DanYbBWNEVyHTuoZvAl/USPkZhTMWSUzQyncw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yp2kJt4Pz1hd8AD8pZNqvhRxMuTaY/L51tBsWjfK538=;
 b=BmcBG8PgT73ky0fJTiHO/S42W6MQSVdhgR4KdE+qBBlqsDHB3De8+qF1M/PTrI3kJ5nyQeletiKWxAiGXOktN+80UWKti3z6n9+QdlCF6fR6BymUK1EmCI1UdgnfoE7uaDgBv33jA2Zw9FwZ5f9k/e3E4kSRxT4lfWCPJ9WS3yeNWvkaMWw7RTNVc+le4StfNL1d7536cET5ET2OdQRlaQ8R6zHXWNFXgkiyRRovH+tDeh4zo19LeLhmWva9NgkgyL4GfQ1Kn8aJ2ViUHrGwr54hIDrtNqyXKZW31/TnmsfxvNzrtXocbg8zK+jaTpv8AY7VtoBpJpzzHQj4H4AbMg==
Received: from BYAPR07CA0102.namprd07.prod.outlook.com (2603:10b6:a03:60::14)
 by CH4PR12MB795688.namprd12.prod.outlook.com (2603:10b6:610:518::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 01:25:29 +0000
Received: from PH7PEPF00000009.namprd04.prod.outlook.com
 (2603:10b6:a03:60:cafe::26) by BYAPR07CA0102.outlook.office365.com
 (2603:10b6:a03:60::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 01:25:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 PH7PEPF00000009.mail.protection.outlook.com (10.167.243.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:25:29 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 17:25:07 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:25:05 -0800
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
Subject: [PATCH v7 4/8] rust: pci: add a conversion from pci_ers_result_t to ErsResult
Date: Mon, 14 Dec 2026 17:24:39 -0800
Message-ID: <20261215012447.2730289-5-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF00000009:EE_|CH4PR12MB795688:EE_
X-MS-Office365-Filtering-Correlation-Id: 528ba835-ff97-4c1e-02d7-08df5a4a4df0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|7416014|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	oIoyJGzLqmNoTB5gpXrHRtwCKhLjfD1W7KByFXvhnlIHhp/njvzxLzKoYPoqxc9p4C+IwRUs+zRx5I60c44ciuza7ghE51Am5275MYEzf5Bsh7vw5NAfNu2DGtrCwkWJDS5pweD+bjwBdlZbMF9VwPIw6b6QWURQRix+ZKK8mtFkBuEVmlfxP5JHQaLb3/rB4fSmNZUBKkzccN4+Fde+hX+byMFN8lLV2eZxzFjCBShaoe3lswTBlEtdbeIE9izCBrKv1MtreleRc3YLCk5rygETnledR8UcgDsxw8XydoL4Yj3YdjVuAPA+jv6khiR0yQm7xz8W+DVgbu0CkKQwNYdqmUpagyAS15qVEQebG3tWJAIlPLCXddQ2U0RxbYoGFzrrjw0+vu9oVstV0fD9YIr32+8S/TNZP+z+3qCLWuCC5TqW5OcBFHFSL8BpBXxAWsP20qDqg/DesoIx+BwGeTaAyN5sgRm59pmTWIL+7Iw2ukt3FEe+hchNVqHLItpGtjfLvUzr/ZejHSfnPYUtWelDEouim112RDIuCb/lW7S8yZ5dAPrBMz/ookv6coKBY8fhmwJ3dxac4HICebpd4mliRrY9Ls6IxQa3GGF3I9Ni5uA35iuPv0OGQsdsu0sSb5hLeI68KnEdruUgRZmYX1UrzAROt+9jZLo9k6gBYkULAsJcPPqZCH8aqH3lSh+IGaLNYtvUG+hP5/07MZN1Sw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(7416014)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pa85bRsBXl+P/u55uK/G2ugPGy7t9Nk3k8Jwq+cfqO7TxrzioX8PeXtESWnFyesBcbizpRykzSlTDkyvLD2sIcpJu/Ued6TwT5nNViDEY11eK/IGvDVO00nsihcI7zmW2EOGlS/336dhY+gBM/QN/GQ/z3GOYl+kMn0HNPqOL1O0+mzMfIgRRlpBIoVyM3icWn6b7wNjankHnPW0uUURg8Ozcd6NAFsGscVkxFJ9IxKmTuqcyfeHSshHWv6ypw8BqtQJJFYcRFzn9zjbx4M2+aaNl2CYLlLX1XAfIIQDozbM4p3+rLN0vBLYlXYJ4lZZhX3W6Rw5eVBPvyodHCkNF1cAiMVOLvOZsrRmrOyncwymtRyPb9egmXHPBhHARFDGlGCVraxcSBRrkATY9f2YHXj+8GHrTBhiTl6XMv5OAOCFK2zOCq9WhLYKQWCOi2G6
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:25:29.0993
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 528ba835-ff97-4c1e-02d7-08df5a4a4df0
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000009.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB795688
X-Rspamd-Queue-Id: A69C740010
X-Stat-Signature: d456cw6wkwowuaewmowzyaniu5hjqz3a
X-Rspam-User:
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797297936-919156
X-HE-Meta: U2FsdGVkX18O2ZiOP4h7TSxuLhwpkfcX1Dg6XSbzRYfCqnIiHhjkndBPBkpKe57JtuozQF4M2QFdZW7ybw0rmBE6PBtAkdsXEE85j9C5eH9IBD7ebk1r7/Oypov1eJeBdEt+crCNWZUBp890vBIczFLrZJFpgy+jgwvQ/BlCRpPYOPlcnisg6dCZ0XfLewUw2nVppXT+1N5P/3a6cTYLKx9FNPZ0T97CW1JfhBWa3EHLj9KBcr2GyaV+ysybTh/sByFVHIBl4YoTwlCBKbtyH8uP7FdiP6QBn/+nAXHuMiWZlBKpmLngyf0AOpypSS5ODbi1a9RnMG46jemgaigIZqVcSMrGdy/0jHBx3tvza6lUa3gDs95U2MOSi55Nfh8/GvAJTRfy/FQpR01hX3xE9XyebUkiYXnFop1M9CfFCoC7j3mgTAsSxhB12CsAQZx1phTQ8QBPkX2aqiYdkgLV+huPnj1tlEnvhVUStohNxVcGnr3Z8BXjvC84StbKtCaiyYcn+F3SUrvnqD9twrEjjRhznbBlM2HMGNtjSaGAWJZF/KXMb7KnKIWM9Kct7ng20nsvC4b5Oeogom+biSAkLltSVYY9wZ6CInhIXPPw7KVF7cTT6hyNjWty9YL7wcpDwpjB2oly3r790+s5K20DtU0emiOKG11vxC1A13NviG8YGkUE2qpL2AWQC43eRqwOYyMiPcW3+6b7wohLSB3Z8QzniiDoszjIo8FbMLq37vmVbdL3JAvgIV/eXoOE0dwbSpZCL0K8fr1JK9TA6ZeGwfHU+IqeRnNaYwqKWnoQSucVQYfUUZ//buK0c+MTgpKy70tVX4xLuywKjqV6CgOcizU4XDasKiTbjC3S6R1NEeDEkHD2xIVz7rnv0cVEqXXSdYsBytxjqHnuPo8LY3KgdF0sMjVoSMWi9hVUUm6j8rnGT9TVwoBtKgUTqncBQen7KnhZcdTDGw6eSsWNug4
 0Fm4Gycb
 ireB+XASecGevfjoiQualaw1CfHMkVceMhHzy+EnfGRR6wcVbcnnokN6espQJpQLtbBYLlGTQ6pPlNiTL8Go04eY8pU6d5BqQYWkexU2zV3Cc4nE4Z2N7SnIay4p4dxR9ebelEKbN8lj7y9swN3aoiLMsK6wEiMS+1wLyOQ9/DFjjEqVk2LWKL/1/j7gTaQLATURyaVt5rmPJiyjVT8i9WMDBRwG6fwgDIPkSS45Hc4unoSDxFkH5OiutyUYaFMOBjj4Tf9qIwqG3ajgUoZ/SJfFq6qGt4koiYy7GoXrkmmlxQevKAbt9Ks3iAMeez8njdl96I1Sngn5Nsql1Wv1baQP7frBP8dmmmVFidH7d6IlzUXlTtmFl7rqANUEdM66ZcFogDL8cDetFVEdzCVO/iPfpJaUEQc3TgYU0J0PEN/BUoQ15gJ9eSgM1KTdoGrgZzBh8ggq/oJeAPyCTQ2Q/XgWwiFyi8Yc3MUnNPmUuJcMr1dOpyGnHvOwPA7jhJjLO+HyVAQtOaXtMC+5QUCgqyl4WoqKz/LYiaO/KRNpVyzBc0gVs9SpBeIQUmScbjgZsVFKcmHRB9gxGZl12ir1drvafzMX7t1fXfNjpF20hBoKkq9NfcNGekTWbge20iiJyNwMTnrxGK/j9eYrLRkoNLXTPPuPe6VAbdCUJzP+viR6HyWkSw2LVLowZMo9e21lpBOieiTBKvkWN3BpsBsVcvCWKKbqh+TJCW+YjpvB9Hqc7OD2jIdM/NxFvMy8+fW9Owkf4cPjLahIXIj9ngd+fYDbBu/L4JDrTshqIkB3f8ldDt6TiHVSZdQYboyi3/Z/tmbzF0EOGM6F2yFd6eBI6dvzJlh1hYSKLqJyeyeJXPbc0+L8NrkzB8flXFTfY3EoUEbHgYkGT0zGQUoo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The error handler of the VFIO PCI core returns a pci_ers_result_t, which
the Rust VFIO PCI abstraction has to convert to an ErsResult when a
variant driver forwards its error_detected() callback to that handler.

Add ErsResult::from_raw(), which returns None for a value that ErsResult
does not represent.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Acked-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/pci.rs | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 078da469d98a8..b19579373b91d 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -459,6 +459,23 @@ pub enum ErsResult {
 }
 
 impl ErsResult {
+    /// Creates an [`ErsResult`] from a raw `pci_ers_result_t`.
+    ///
+    /// Returns [`None`] for a value that [`ErsResult`] does not represent.
+    ///
+    /// This should only be used from PCI and VFIO core code.
+    #[inline]
+    pub fn from_raw(result: bindings::pci_ers_result_t) -> Option<Self> {
+        match result {
+            bindings::pci_ers_result_PCI_ERS_RESULT_NONE => Some(Self::None),
+            bindings::pci_ers_result_PCI_ERS_RESULT_CAN_RECOVER => Some(Self::CanRecover),
+            bindings::pci_ers_result_PCI_ERS_RESULT_NEED_RESET => Some(Self::NeedReset),
+            bindings::pci_ers_result_PCI_ERS_RESULT_DISCONNECT => Some(Self::Disconnect),
+            bindings::pci_ers_result_PCI_ERS_RESULT_RECOVERED => Some(Self::Recovered),
+            _ => None,
+        }
+    }
+
     fn as_raw(self) -> bindings::pci_ers_result_t {
         match self {
             Self::None => bindings::pci_ers_result_PCI_ERS_RESULT_NONE,
-- 
2.43.7


