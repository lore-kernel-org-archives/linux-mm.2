Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3ADAF606A688
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CnHEqJ74
Received: by kanga.kvack.org (Postfix)
	id 4E0976B05B8; Fri,  4 Dec 2026 09:49:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B3E06B05B9; Fri,  4 Dec 2026 09:49:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A33A6B05BA; Fri,  4 Dec 2026 09:49:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0BE4C6B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:49:44 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 85E611C3C49
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:49:43 +0000 (UTC)
X-FDA: 85506584646.17.2712577
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010025.outbound.protection.outlook.com [52.101.85.25])
	by imf03.hostedemail.com (Postfix) with ESMTP id 38F4120017
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:49:40 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=CnHEqJ74;
	spf=pass (imf03.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.85.25 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796395780;
	b=8j9lC4qxSqlOeEJCc7mp46+GAvxrpnIkeUnDw8MwYmbYWwxrrXw0UpXZsZJGWLD7WIDNiX
	V/mZDuHI8fcEuh1qItZQedO10YxoyKRBecEyqEyM8ruoVzNmfrhavdFswMhMLJphuB6zuu
	8X8aqT1RIv11Y115UJM/rfiTF0Nruqc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796395780;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SDs27VkVGpp01idTEE0snIItw3ZEZ7qWfrdBhs9kwY4=;
	b=DfTdjEZ9KL/SYdA/ZZ02YHvsmieHMxJxpKWnNOwKtKMtQteC2f6wCMCroSS8gbFC9f6WM+
	wnnzauZq2IqS5dFusR5HscsxyCRUvddS2teDbcHClw+5WFhzWeKIYwGqinmt0EuezZ3KhR
	xOTgMQN5VGz8u7x74ByJSpMhMk/yny8=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=CnHEqJ74;
	spf=pass (imf03.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.85.25 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eTC+ZsP84e1w/SJrpXXDUmFd2Wx7jUuWYpmbJMBJcTrxFkI7r5XXdhdSNZs9gnxhozukN2/V8auYFV0vCIRZu+jm4xsx8OmDtNZ6vLsVaD345CcPnRbzytPI6/ujgG59k/zJ9/RabBA760t+elijfGWKsP873N1Ykl+hW5zRh5Hn+Ab6lBAdjuxWUjjsyDqHpVQEwstq6uD83XkWLd0l9X/+2qKQQjjUKIMlJoyJQvR3A/xn84jMw3WBQihOeiwW3mSO3Vx/KFZGMChmvnWTAIauqTPpoRdLLYXSEYj28mnlSLs2oG8w60iqyv9l5tjI0ON4IlCzbTVl+t6Jg/7IQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SDs27VkVGpp01idTEE0snIItw3ZEZ7qWfrdBhs9kwY4=;
 b=GB9IqOp3+E/t4k7snvILppBhwxY0mGlZ9iRINc7oK+WfSWStLxqRqcyufw6v2iixthGEdmQd9Gm/7vY+REO97eV9ukCzYmRw6HCxdMAZd6w5bh9bb/reLQXVgyVqHFXhzeSGLj2XbrD3aVnOgXi5fHdj69/wclg6eNslMj3mmE/sgm3tSX2z5zkcKB/Eo1zaqKJoyBMfCFMxOQ90ypx06wqQb5iFCX0+iOESLwz+QZd087elmkoUcmf7EcTrIRCJXeGhipIqG3wKjbmTm0rT1oEBbMA6sY91J5WadkR68iS7iaFMi4Ab5Sq6hoF0D9hKDUOPWugDX2JowFG0ui0xlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SDs27VkVGpp01idTEE0snIItw3ZEZ7qWfrdBhs9kwY4=;
 b=CnHEqJ743BS4YqDl0RCSeTSm6u7xU5aNn4ZWKKRfPB+yieYga9vWfAPZqYj50U0Yat1lqJTjzhdgt0TeoLGMBUPaymJMMjV7oj5DwYCb9T81Df0160bNnBeeKpIBRqJNbMj+8p9x4IBlibas/PJz9aQ+BuL7zydsmF7pnE4Hqp6xHgWyfYC2ix9kQqnUDhZssqB6uk4RDiBKsKSK1soWIyVPHv6h2KT69IL9Zv29Xd8W6myeHKFajVExe2+/1isq2mG/3TxEHJWwZMN3wvFNkFBUSq0k9vXkuGHMqds8snKKBE67Ca0RKcheJJ+LLGLbNjFgp+87h4DVNa/eboR/ZA==
Received: from PH7PR02CA0028.namprd02.prod.outlook.com (2603:10b6:510:33d::32)
 by IA0PR12MB9046.namprd12.prod.outlook.com (2603:10b6:208:405::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:49:28 +0000
Received: from PH4PEPF0000B60D.namprd21.prod.outlook.com
 (2603:10b6:510:33d:cafe::19) by PH7PR02CA0028.outlook.office365.com
 (2603:10b6:510:33d::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 14:49:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 PH4PEPF0000B60D.mail.protection.outlook.com (10.167.243.88) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 4 Dec 2026 14:49:28 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 06:49:15 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:49:13 -0800
From: Simon Song <xinmengs@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
	<rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
	<linux-pci@vger.kernel.org>
CC: Zhi Wang <zhiw@nvidia.com>, <alex@shazbot.org>, <jgg@nvidia.com>,
	<yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
	<airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
	<kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
	<aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <boqun@kernel.org>,
	<daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
	<jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
	<dri-devel@lists.freedesktop.org>, <peter@colberg.org>,
	<xinmengs@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
	<linux-mm@kvack.org>, Lorenzo Stoakes <ljs@kernel.org>
Subject: [PATCH v5 1/2] gpu: nova-core: publish typed SR-IOV PF APIs
Date: Fri, 4 Dec 2026 06:48:54 -0800
Message-ID: <20261204144900.286240-2-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60D:EE_|IA0PR12MB9046:EE_
X-MS-Office365-Filtering-Correlation-Id: b84dc280-e7ba-4016-fd0e-08df5215cc16
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|7416014|11063799006|6133799003|261009223027099003|22082099003|18002099003|261026140227099003|56012099006|261021123027099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261026121527099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	BDgSHZ9YZDQSEZDXE54V69ybI/zXrlXvsoQwRjigo3cGuNJUYs0y++VGE3bBerIT5/hkP/UKjYzvmjIo6ydk3RiyRqj/C7X4MMo4xHHZH5EIVZ4Wl7b5bJw+nms43Z/3rYTX33o1wNkJow/L4yQtJFz2jqhyiw5quaq0nkRpmFcIj8e+DVNjfkTHNPliRr/cusZotXUs4Vk21pVTL0PlTkB2rij626RG2awgvYD+2iJ9uRWVBfIsTQVSwvFKTCejK22fbtlGy50/MLXWwO4FCKFj+fxAEcGTPJquELkvW0utO9JMU42RXg0O+OWw4r6+xU3qrVae0e+w/KuGU/yecHjm3Y1lDjs1pPOb4S/THHjG/R02q8saCjFEqVzT0jBPVT6lhMLR5tAIlLoERyMyWwlqNupBzgurVjZ0G9T6zMeOFsd/xkJSND+6ZhESKAe9jbVf/6DVksovU77qK08OK2bcwLADBWUykxBgLapcEq8CuavzVdKOKRSGAgMjVdBZGKVgLvcI4aRV3lSuoJcSImJlPqGkbEGcF7hCZckw4+y4vYKQ8qxA76H6pumlRXyHhC8RsvDEDvBLOpgl2cDe0KXnjbn9Jz5OyrGWTYi6vOJyEu+mID+zP0Rf3w+/7R+CnmOjeYNlVrEZDOtxW5hw9BAIV4X23bc1E6KqQ8WPZ+rC4unAkvyRSTwot2IgGC5np3cLRqqu1QmtHboWjXFAGw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(56012099006)(261021123027099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022113327099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pZwkFS8shnJ7N6NCl0fwJpWC8MOmU4Y0+rH+jHTdnhChdhhMoVSVZo4LOerN8Schhz87BABedEDUE6M44Y4RKBHo+URpjrlHg3u9u6HrweDlNl09vzAHMVwweNhSy0N1ocbzcHdHcUUP1/CfYiEL43EnQQ3szcgJkSMJi19QGI9F4xwiIOKn2SpibddvcveizZ2nNVag8heCW0Nxe5AYyiO8NqnCF+jsQqlXnrC7Kv/ogtjvZR2uQvnrmt+oHYCenZ20qwMyevvo3GwGfbhPPVpWyZ5yJDa8B0bAvQsOc/YzlF0ZIpUit+jqR5jj2Ue5NtHxf4LXg8zWGv7hTvaaNI8LIpfZF5Ar9Yyix+0vgNKpy/31ITQRXyCjhLpnwZdd2BrTgnZ1icoJTD/IUUNt0ReHqjiHUv82hX5rVKxdqIAM86NohHjYyHr8G0mfP7JG
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:49:28.1325
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b84dc280-e7ba-4016-fd0e-08df5215cc16
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB9046
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 38F4120017
X-Stat-Signature: nbbqopjm84oakbm4ck17o6hwanp8xfzo
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796395780-900791
X-HE-Meta: U2FsdGVkX1+q5az1gHpKhCHNFpHBElXkIUBneutSYWnRxNHFVUby5+kSwOj6LxuPbBWmKXDN81QTE7UvekESXCduHpEgEutZGlGM9OgFPl7TP0oUnfEFF4R0lGtmBK3avPmMbD+zL9EIHt0Vp+1eJhRWsuoKCG8IAV5gR92vTpWin3UtjYu7zC4t/pYGnHGtJtD2Mr8T590RhzBdvs2tnbxjgqCkq8oggQYgo3FwxELMqe8NdzKE6IpguRUrh5B6QS5ifdxbbQxn7KIK3Fl6w4FnY3Kh637MtLuCH7UE8OJJf1VFJ9tA4vtcMOXCwcrG1JTh7RzfTEMKJnujT3TTKtKQPLi5I93PGEeHB7YM1hEEMWyDfmH28JiH5VV252MwKJBflRNXbzKFrdkK0Ny5sTXeoDsrvH4GtBvZkcOwm/PTXMHKQJWbpLLLgc/AETm0pbl2LSpDT6xLRN21jo3NFbQcYcgbDF+aj0qDDWN2H9KSUpyQEdHAI7AlVAVmltx+EaqrhisVE3bDmWyW9I9bgy+pvcdnBmwdueOvdtak6C2ucTdRjdMHnS1OgSzTcqLQdyvbsyUqjW4obPMmQbCfZAQ1f07Z3CdQcdh81Oxg/cpUfDy4/j1qN9lWIvKDWDCFO7/qEcV6irIvrmHDfHhcqoPqJFFaOQMWcDDMfoUuZi8gcDrZu5+HlNd1BOba2JuMSIwwHhEkCwuxEO6G+Yrv1WY12ZPhWZn4Dk1fB+GDKAoXQE834kpOebyYAuF+YZ+uCBpVci5Fx1Ff2AmALOuBztWe2+zGIZbwoCFhFKZo8JP2Bu1ew12UOsDNy+6ocxVeIj3xQ9VBGV1w5luzAqbooS8YGwUx1+HBPCctzEygA0gDpMwHApLr2zzKimUy3JJas7sclYKm8Sa4W1cTF5i7+qsCDqF1SC50cWR/+t93b10PoDozlecufUA/vhnYDbBUlrch+ZjOC6OczLRCE7b
 aOI7NKyL
 0EDq62Rg067Dt2WHP0QfDD661Ul/ZCnwSVOpHxrdsfnoFeOxKeJRbwPYsKn1mesS5KvISJ5bXoDadEpHEK6DHod/GjclFFy/yCxPKCUS4UkU8heQlOlDOpHV0NbhKYCbHm4K1zIkCfoaxv7WuD0lhV7NfxTQmtxd1Ly9K4qqKczjnaAomcB+xOfORtKrc3KwcMEdCF4StL1g9+6YmHoEV/pqncL958QmkAoSqnEwHwEZil4WVkKu6YR6KY8yJprAx03xhdNVnoyxCf2W7/kubK4K8rJe+PZSmYaY/yxT9ydtp7ZLeUNlF8VtM9PKFnZw3xLDGA+UybArvEXhmQ/l6Az1kFnioJLILvxGfbJv/+h9wmGiadcG4WD/QzVEhJkLO2geUZ08Ar8TBPO4/LFa3+UA2//vv/cRcFyR03l0GxrFWhi2BXJi6JuqeIZcFR52jfHdtQcQ7HHm3FOizL20FGOZ64AlbpRP9KkjKbwTOrStVltoXYGb9Up7RAtxzDmF72oLayDAXdf1eYBC7A1gEBAXWf0QVHcTZZWqsWiM0M6jCs/NoRz89E2gNR9o0z1xaC/pl1gpRwzyjGJDGDIDSVo2+9TXadc5JUtS41aK1+lMk7qP+PhTOAjTfmopbdrHUemEEYqKjqw5ffhV7lR3keMXv1DEqtSa5FzPK+qPs04NRBSsVY8KSjBxidPC35X56cEMnfSCpvfGl4KrLxm1IIScu+wJbMrdYQ2ocNnNYeCLA9JZiO+YEOxjbsqTNrzj7PW9yW4Ecc69eaqpDWZzUFqG82DlaKEgY6wFUdFFljx1LT/ZGTKdjtUDMqfsZeqCnvWxdOqG0GIU/Gsc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhi Wang <zhiw@nvidia.com>

Register NovaCoreVfApi as typed SR-IOV PF data once the GPU is initialized.

Enable and disable VFs through the sriov_enable() and sriov_disable()
callbacks. The VF registration removes VFs before dropping its PF API
data. Declare the registration before the GPU so its borrowed services
remain valid through VF teardown.

Expose a VF-side handle that borrows these services for each operation.
Return an owned instance on open and close it on drop while the VF
remains bound.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 drivers/gpu/nova-core/driver.rs        |  34 ++++-
 drivers/gpu/nova-core/nova_core.rs     |   3 +-
 drivers/gpu/nova-core/vgpu.rs          |   1 -
 drivers/gpu/nova-core/vgpu/vgpu_api.rs | 171 +++++++++++++++++++------
 4 files changed, 167 insertions(+), 42 deletions(-)

diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index bea1b1b0844c9..34c35b5e648fc 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -24,7 +24,8 @@
 
 use crate::{
     api::NovaCoreApi,
-    gpu::Gpu, //
+    gpu::Gpu,
+    vgpu::vgpu_api::NovaCoreVfApi, //
 };
 
 /// Counter for generating unique auxiliary device IDs.
@@ -35,6 +36,10 @@ pub(crate) struct NovaCore<'bound> {
     #[allow(clippy::type_complexity)]
     #[uses('gpu: invariant)]
     _reg: auxiliary::Registration<'gpu, ForLt!(NovaCoreApi<'_>)>,
+    #[allow(clippy::type_complexity)]
+    #[pin]
+    #[uses('gpu: invariant)]
+    _vf_registration: pci::VfRegistration<'gpu, ForLt!(NovaCoreVfApi<'_>)>,
     #[pin]
     #[uses('bar1)]
     pub(crate) gpu: Gpu<'bar>,
@@ -107,6 +112,10 @@ fn probe<'bound>(
 
         try_pin_init!(NovaCore {
             _: {
+                if pdev.is_virtfn() {
+                    return Err(ENODEV);
+                }
+
                 pdev.enable_device_mem()?;
                 pdev.set_master();
             },
@@ -138,6 +147,12 @@ fn probe<'bound>(
                 Ok(())
             }),
 
+            // SAFETY: The registration is stored in `NovaCore`, this driver's bus device
+            // private data.
+            _vf_registration <- unsafe {
+                pci::VfRegistration::new(pdev, NovaCoreVfApi::new(pdev, gpu))
+            },
+
             // SAFETY: `NovaCore` is dropped when the device is unbound; i.e. `mem::forget()` is
             // never called on it.
             _reg: unsafe {
@@ -154,4 +169,21 @@ fn probe<'bound>(
             },
         })
     }
+
+    fn sriov_enable<'a>(
+        _dev: &'a pci::Device<Core<'_>>,
+        _this: Pin<&Self::Data<'a>>,
+        token: pci::SriovEnable<'a>,
+    ) -> Result<pci::SriovEnabled<'a>> {
+        token.enable_all()
+    }
+
+    fn sriov_disable<'a>(
+        _dev: &'a pci::Device<Core<'_>>,
+        _this: Pin<&Self::Data<'a>>,
+        token: pci::SriovDisable<'a>,
+    ) -> Result {
+        token.disable();
+        Ok(())
+    }
 }
diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
index 4185717245438..fecd6341c997a 100644
--- a/drivers/gpu/nova-core/nova_core.rs
+++ b/drivers/gpu/nova-core/nova_core.rs
@@ -34,9 +34,10 @@
 
 use debugfs::DebugfsData;
 
-#[cfg(CONFIG_PCI_IOV)]
 pub use vgpu::vgpu_api::{
     NovaCoreVfApi,
+    NovaCoreVfApiHandle,
+    VgpuInstance,
     VgpuTypeInfo, //
 };
 
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index f2dd5e73f8ee8..b792a446b2b66 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -42,7 +42,6 @@
 mod hal;
 mod instance;
 mod scrubber;
-#[cfg_attr(not(CONFIG_PCI_IOV), expect(dead_code, unreachable_pub))]
 pub(crate) mod vgpu_api;
 mod vram;
 
diff --git a/drivers/gpu/nova-core/vgpu/vgpu_api.rs b/drivers/gpu/nova-core/vgpu/vgpu_api.rs
index b263e96098a80..1064e461cd269 100644
--- a/drivers/gpu/nova-core/vgpu/vgpu_api.rs
+++ b/drivers/gpu/nova-core/vgpu/vgpu_api.rs
@@ -8,7 +8,8 @@
 use kernel::{
     device,
     pci,
-    prelude::*, //
+    prelude::*,
+    types::ForLt, //
 };
 
 use crate::{
@@ -51,27 +52,38 @@ fn from(vgpu_properties: &VgpuProperties) -> Self {
 }
 
 /// PF-owned operations available while a VF driver is bound.
-pub struct NovaCoreVfApi<'gpu> {
+#[pin_data]
+pub struct NovaCoreVfApi<'gpu>
+where
+    // The GPU resources are invariant in their lifetime, which outlives this API borrow.
+    exists<'gpu_resources>: 'gpu,
+{
     pdev: &'gpu pci::Device<device::Bound>,
-    cmdq: &'gpu Cmdq<'gpu>,
-    vgpu: Option<&'gpu VgpuManager<'gpu>>,
+    #[uses('gpu_resources: invariant)]
+    cmdq: &'gpu Cmdq<'gpu_resources>,
+    #[uses('gpu_resources: invariant)]
+    vgpu: Option<&'gpu VgpuManager<'gpu_resources>>,
     total_vfs: Option<NonZero<u16>>,
 }
 
 impl<'gpu> NovaCoreVfApi<'gpu> {
-    #[expect(dead_code)]
-    pub(crate) fn new(gpu: &'gpu Gpu<'gpu>, pdev: &'gpu pci::Device<device::Bound>) -> Self {
-        Self {
+    /// Creates the PF services that VF drivers access through the VF registration.
+    pub(crate) fn new<'res: 'gpu>(
+        pdev: &'gpu pci::Device<device::Bound>,
+        gpu: Pin<&'gpu Gpu<'res>>,
+    ) -> impl PinInit<Self, Error> + use<'gpu, 'res> {
+        let gpu = gpu.get_ref();
+        try_pin_init!(Self {
             pdev,
             cmdq: gpu.cmdq(),
             vgpu: gpu.vgpu_manager(),
             total_vfs: gpu.vgpu_total_vfs(),
-        }
+        })
     }
 
     /// Returns whether the PF booted with vGPU support enabled.
     pub fn is_available(&self) -> bool {
-        self.vgpu.is_some()
+        self.with_vgpu(|vgpu| vgpu.is_some())
     }
 
     fn gfid(&self, gfid: u32) -> Result<Gfid> {
@@ -81,11 +93,29 @@ fn gfid(&self, gfid: u32) -> Result<Gfid> {
 }
 
 impl NovaCoreVfApi<'_> {
+    /// Obtains the enabled PF services for a bound VF.
+    pub fn handle(vf: &pci::Device<device::Bound>) -> Result<NovaCoreVfApiHandle<'_>> {
+        let handle = NovaCoreVfApiHandle { vf };
+        handle.with(|api| {
+            if api.is_available() {
+                Ok(())
+            } else {
+                Err(ENODEV)
+            }
+        })?;
+        Ok(handle)
+    }
+
     /// Creates and boots an instance for a one-based VF ID.
     ///
     /// `sbdf` encodes the VF address as `(segment << 16) | (bus << 8) | devfn`.
     /// `vm_pid` identifies the VM process's thread group. This call may sleep.
-    pub fn open_instance(&self, gfid: u32, sbdf: u32, vm_pid: u32) -> Result<VgpuTypeInfo> {
+    pub fn open_instance(
+        self: Pin<&Self>,
+        gfid: u32,
+        sbdf: u32,
+        vm_pid: u32,
+    ) -> Result<VgpuTypeInfo> {
         let dev = self.pdev.as_ref();
         let gfid = self.gfid(gfid)?;
         let dbdf = Dbdf::from_raw(sbdf);
@@ -97,29 +127,31 @@ pub fn open_instance(&self, gfid: u32, sbdf: u32, vm_pid: u32) -> Result<VgpuTyp
             dbdf.into_raw()
         );
 
-        let cmdq = self.cmdq;
-        let vgpu = self.vgpu.ok_or(ENODEV)?;
-
-        let type_id = query_assigned_vf_type(dev, cmdq, dbdf)?;
-        dev_dbg!(
-            dev,
-            "vgpu_open: gfid={} assigned type_id={}\n",
-            gfid.get(),
-            type_id
-        );
-
-        let vgpu_properties = query_vgpu_properties(dev, cmdq, type_id)?;
-        dev_dbg!(
-            dev,
-            "vgpu_open: gfid={} vgpu_type={} fb_length={:#x}\n",
-            gfid.get(),
-            vgpu_properties.type_id,
-            vgpu_properties.fb_length
-        );
-
-        vgpu.create_instance(InstanceInfo::new(gfid, dbdf, &vgpu_properties, vm_pid))?;
-
-        Ok(VgpuTypeInfo::from(&*vgpu_properties))
+        self.with_project_ref(|this| {
+            let cmdq = *this.cmdq;
+            let vgpu = this.vgpu.ok_or(ENODEV)?;
+
+            let type_id = query_assigned_vf_type(dev, cmdq, dbdf)?;
+            dev_dbg!(
+                dev,
+                "vgpu_open: gfid={} assigned type_id={}\n",
+                gfid.get(),
+                type_id
+            );
+
+            let vgpu_properties = query_vgpu_properties(dev, cmdq, type_id)?;
+            dev_dbg!(
+                dev,
+                "vgpu_open: gfid={} vgpu_type={} fb_length={:#x}\n",
+                gfid.get(),
+                vgpu_properties.type_id,
+                vgpu_properties.fb_length
+            );
+
+            vgpu.create_instance(InstanceInfo::new(gfid, dbdf, &vgpu_properties, vm_pid))?;
+
+            Ok(VgpuTypeInfo::from(&*vgpu_properties))
+        })
     }
 
     /// Tears down an instance, retaining resources if firmware cleanup fails.
@@ -131,11 +163,13 @@ pub fn close_instance(&self, gfid: u32) -> Result {
 
         dev_dbg!(dev, "vgpu_close: gfid={}\n", gfid.get());
 
-        let result = self.vgpu.ok_or(ENODEV)?.close_instance(gfid);
-        if let Err(error) = result {
-            dev_err!(dev, "vgpu_close: gfid={} failed: {:?}\n", gfid.get(), error);
-        }
-        result
+        self.with_vgpu(|vgpu| {
+            let result = vgpu.ok_or(ENODEV)?.close_instance(gfid);
+            if let Err(error) = result {
+                dev_err!(dev, "vgpu_close: gfid={} failed: {:?}\n", gfid.get(), error);
+            }
+            result
+        })
     }
 
     /// Resets an instance and scrubs its guest VRAM. This call may sleep.
@@ -145,9 +179,68 @@ pub fn reset_instance(&self, gfid: u32) -> Result {
 
         dev_dbg!(dev, "vgpu_reset: gfid={}\n", gfid.get());
 
-        self.vgpu.ok_or(ENODEV)?.reset_instance(gfid)?;
+        self.with_vgpu(|vgpu| vgpu.ok_or(ENODEV)?.reset_instance(gfid))?;
 
         dev_dbg!(dev, "vgpu_reset: gfid={} done\n", gfid.get());
         Ok(())
     }
 }
+
+/// Access to PF services for the lifetime of a VF driver binding.
+///
+/// The PF's registration keeps these services available until VF removal
+/// completes and is dropped before the GPU resources they borrow.
+pub struct NovaCoreVfApiHandle<'vf> {
+    vf: &'vf pci::Device<device::Bound>,
+}
+
+impl<'vf> NovaCoreVfApiHandle<'vf> {
+    /// Borrows the typed PF services for a single operation.
+    fn with<R>(
+        &self,
+        f: impl for<'borrow, 'data> FnOnce(Pin<&'borrow NovaCoreVfApi<'data>>) -> Result<R>,
+    ) -> Result<R> {
+        self.vf
+            .vf_registration_data_with::<ForLt!(NovaCoreVfApi<'_>), _>(f)?
+    }
+
+    /// Creates and boots an instance that closes when dropped.
+    ///
+    /// The arguments have the same meaning as in [`NovaCoreVfApi::open_instance`].
+    pub fn open(&self, gfid: u32, dbdf: u32, vm_pid: u32) -> Result<VgpuInstance<'vf>> {
+        let type_info = self.with(|api| api.open_instance(gfid, dbdf, vm_pid))?;
+        Ok(VgpuInstance {
+            api: Self { vf: self.vf },
+            gfid,
+            type_info,
+        })
+    }
+
+    /// Resets an active instance and scrubs its guest VRAM.
+    pub fn reset(&self, gfid: u32) -> Result {
+        self.with(|api| api.reset_instance(gfid))
+    }
+}
+
+/// An active instance whose teardown runs while its VF driver remains bound.
+///
+/// Dropping this guard may sleep while firmware teardown completes.
+pub struct VgpuInstance<'vf> {
+    api: NovaCoreVfApiHandle<'vf>,
+    gfid: u32,
+    type_info: VgpuTypeInfo,
+}
+
+impl VgpuInstance<'_> {
+    /// Returns the assigned PCI IDs and BAR1 aperture size.
+    #[inline]
+    pub fn type_info(&self) -> &VgpuTypeInfo {
+        &self.type_info
+    }
+}
+
+impl Drop for VgpuInstance<'_> {
+    fn drop(&mut self) {
+        let _ = self.api.with(|api| api.close_instance(self.gfid));
+    }
+}
-- 
2.43.7


