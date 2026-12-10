Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FF55606A68C
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lcMWkdPr
Received: by kanga.kvack.org (Postfix)
	id 3A2446B089C; Thu, 10 Dec 2026 10:47:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 379E26B089F; Thu, 10 Dec 2026 10:47:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CD146B08A0; Thu, 10 Dec 2026 10:47:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E25CC6B089C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:47:13 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6CBB4A07CA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:47:13 +0000 (UTC)
X-FDA: 85528502346.15.33945FC
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013052.outbound.protection.outlook.com [40.107.201.52])
	by imf30.hostedemail.com (Postfix) with ESMTP id 434F980005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:47:10 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=lcMWkdPr;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf30.hostedemail.com: domain of xinmengs@nvidia.com designates 40.107.201.52 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796917630;
	b=N3uX7sUfLJ/RXxeSLKyi440QCmWmLhUQ63yw2Kp8vQO218OIvttfaE2MXCNzLmT2cZoRHj
	nu17nHNrudnrdtwgkhKFOVne/jwYGnq7vI8tDDqcxKpRMoN/Bg2uWX+UBhTpjSiIyoTJGY
	GrJPIo5cjB5xSa9rjLUJ2qSnaBuCl8E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796917630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FDRHuJteeN8ymYEgZY88vdZzyn7O5KwMlyn5UNjgAAs=;
	b=eQ6sRJ4dkANFZyxoqw2sZ//xi0v7Z5/18mnClIBbVf348a4ciigj2wubcxbFKcVPYku0m7
	FAVV1w4w2UPb0BswGuk82HRu+hrWXK+pyOqC0/COFkBXSwVS+eaJMYAsmc8wqIQZQUkbqt
	bJh3tYEdJH5apq1G3DGQwL6fS50YzR8=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=lcMWkdPr;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf30.hostedemail.com: domain of xinmengs@nvidia.com designates 40.107.201.52 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GJEicuo5kBoDfqwJvHMYFsysgLWhodOOu+Sa5Kj+X2p/xa4yJJJZBmjgfQbPrrAVGq5z6KN7BFo3ihOxwXVX124U1raduteGR7PfZVDh6CtCn0IAoiPz9Yhhu0GTqX8VO/cPkt+boftMC15TuaGLi6SycAQhNfAzOxoMKM3u0HRtxSr+QsmNNLvAC2BxN2IMGwJtbHcBgtgvNhS86eEDLj6IlXMePNeP3q8ts0/fubCvzCCWmfKy2eDR6sJLI6xx1ZjaZCEWqdt/mjCNptJF8zquzfnToz2hD9remyXBOXhFkZ+RSV2ZBsIk1438GWI6FvAKlncZmP1or2ROBwGzjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FDRHuJteeN8ymYEgZY88vdZzyn7O5KwMlyn5UNjgAAs=;
 b=mdTaLliL64BpKnWk/cHdl2ZE7s7MZMKevNqcmEbKmNcFiAO2sJWx7mizYZ/3h492dG7WvK7LQazta6YNj8AeYQcsDrFvH/4FQVVx13h1qw9g6wCfWI72l1AX6PQ9nIF9BeQZqwOgF03gVLT6yxdkqip4Nqge6Q6XE/0/gr9dpDYNBEa3bx0eo6TcJupyT1r8AD2ii7iKDuBwi21wHEYc1SeHocbyuQI9lcWSwXO7AdoZLI/2Fv5avuG79kOaJXAGhMorLjGRDRqJGPr+tEl+r27UBq2lHb1IEF6I+e7r/zJbHuhBYo3jMduz+cLF9dURQVL2f3vXV3HKtsGP/SxDrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FDRHuJteeN8ymYEgZY88vdZzyn7O5KwMlyn5UNjgAAs=;
 b=lcMWkdPr4RxT/NnxxyXTk5Hu8xFSRmIzdUDHNz36R2yJUntaJoGqTIENgaa/YdAO5LVGTf9pEz2Bb65nbPqCvIEVKKxKmyrOTzSs85tB8vJNAXGwvkHGpWKrNQ3qX34zq+BCRffa9kqEIyc78HnvCET1qvapqn+A7jB6/6JxExvMBQX8cS/MfiNKMuVGrRlW1NbtO1S1jVJhWhJypRpHKbDTcm25snSE0JjiUoOct4XirxhxAA7nR2hw0fkMhnZGk3vNP7hBVG9lcgRnEIckUOL49nHylZeujPeYQZfUR9ge7j/waxTyzJ2wtycX34+Wxyq34whIO18n38UdRpSxLg==
Received: from MW4PR04CA0136.namprd04.prod.outlook.com (2603:10b6:303:84::21)
 by SA1PR12MB6749.namprd12.prod.outlook.com (2603:10b6:806:255::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:47:00 +0000
Received: from SJ5PEPF000001EE.namprd05.prod.outlook.com
 (2603:10b6:303:84:cafe::31) by MW4PR04CA0136.outlook.office365.com
 (2603:10b6:303:84::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 15:47:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001EE.mail.protection.outlook.com (10.167.242.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:47:00 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 07:46:36 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 07:46:34 -0800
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
Subject: [PATCH v6 7/7] rust: vfio: pci: add Operations::bar_len()
Date: Thu, 10 Dec 2026 07:46:08 -0800
Message-ID: <20261210154611.2648364-8-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EE:EE_|SA1PR12MB6749:EE_
X-MS-Office365-Filtering-Correlation-Id: 414e890d-cd88-4188-943b-08df56d4d46f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|376014|23010399003|7416014|18002099003|22082099003|10067099003|261102123227099003|56012099006|261102130727099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|261009223027099003|261021121427099003|5023799004|11063799006|6133799003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	VJBT4GxWTI7r4Pd9+L5xIZjJST2K3hzxM/RUVfRhjOW7nXh8dxoTe2ZynEN/l0dy2t41pH/p+w+DPM5nQ2Z2jP9cYoTCZvW10GQ0IWUJJq88WVRODk3bitRHkWskkJ/1gr9P5giwHTo9mv4kEvABqwNgbQm/IbGgpPAqjBQuQkfD05ES6gF8XQ9icOFJu5IiMx5dzb6Jd8ezcVLzCOvjnqujYmsChMZIE4rL7HyQuUn+6aiQhroQ5WL4o4+4LAFrftTUjAoHDKTn1Nt96YrRpgRgvk7We/f2ZRf6Z+38AAwi39SSXO6ebgrgQQGdJkNcNfx4MQyN2rlAf6sPTh3a9xJb/w1aXiJE1KQK4IpTYRoBd3ZaMA6qP+jx6nAxKDiuKTnSk53LfIzvumWuhNn9ZqKTYYSmJmmLYBSAUDuYlYWkqFZAFydWwh08AQuaG2xkT465z0C5kfz5X3E5jTNJL5lje6UIGd98J1fb4Ayp/QQgP6tYbp3x1bUhKAtxllKPO+qbqoSdEUzY+KZHR1AgTBK7yk+CgjUqz9zpDpPg3ekhuUSsuAnasro7MgIAwSm7lWodLjrL/0g7fNymKAHvixnuzwHqm3jzUObBeUqRZJ3vbO29OPblw4iWXO0r4KckXA+HhHouY8ILagW/jZTKkUwarwMYMWOmD/BcG9pw7p+pdTnWdAalx7Z2IFNtsV+4EOTzHUFbmtGKo9RucLhyUw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261102130727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(261009223027099003)(261021121427099003)(5023799004)(11063799006)(6133799003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	a13S3diyZSEfOV8dN4TfmWPNELfDED6iFz2ak+44KZKEyRXlK60/bcNWnyAyS8P1OWoaThZ4xKkpx88l6jnCVX+NGkr41bAvuYfTG9gmGx4Kr9OgQH1pb15MJGKrvj+MwG0WABahP10XU1NjCZiRJNA/4m7zt5k+pJfqSH3h/d8krKIT2uV62iZnCu3Wph1WDN4CIUEmvBD46T/Ukms/fdzh8HWpnulS+/cfGbH5qMIdD8jvQycmFvaSyQ+A7SwSOlFl5brje2VOYpjtH8Nb7LmlsAtB+ndEJjkqutwbh5gk7qOQS/LLQSS332MYi+LlZdMQcTtrHeLo+kaLAwp+ASarFl+RIvkwpwBk9T3jZ9l/y3A+Hl96L2kD5D7otypatNC2nh5Ds1k8SfxN3ShnugYBA+dXTBWx+o4qpQWUgPOcLmtsznJMSxkMtIWwtow5
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:47:00.6792
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 414e890d-cd88-4188-943b-08df56d4d46f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001EE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6749
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 434F980005
X-Rspam-User:
X-Stat-Signature: wsujz5g6oysue43n8nhsup4i51p4fpaq
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796917630-514855
X-HE-Meta: U2FsdGVkX1/diOSi/CkrhwKEQ6Hoto6FT0TAPsgOHKwYm+54v/oPqAXwyLjJpq3rWYC7oNH9heJSd0NxCwpE+yILiViYr6RQBlq2GHMazNykKDRv8sO5HvLHKCTofaR+n7jiKjBPUhKorqJURewqihc527RThJtHmA0bJT1CyvguS4NykInJsxeVZgAPYDUIejOYioFINCD1GxRJ+3g/h7ySz9+P6YA2bClzOEFZiLJovkXb+VxCJi12p5tMv5gxj094blCt2u/i1b/yukSwWxfLqe6p5vsChbSpEQDBkajvD7Q5vItLzVCS6+3QFsejhykw7M0bj40G+C+IrT/be/eJteZ+DsOtvEverx+XdyM1AOwaXjxz8qEAQvCEqrTrGDM2paB+L35JmohATdu6heYpOBP9CYy39dE5PpqtzX1SGu99TyEpta/BlUeCOMXlzrYYBNZK4mLXxL5owakov47XZxhoykeHmO2hA3ByQx8R0TTYMRVHpwO2+TABNUI/SFa7DxYApKo8JZyaljwhG1Mu+ZxKUYk4SzEC/7cAhfOQIi/nQasaWFR0/a1lEYuQ3gHgpbFzK/mfK51Qzkj18H9pOMzv/50aRBHjl/hz0srCyTRBNGu04ixmXhSomz3rAWSjYckvwBOtZEsC8J6IZnyg6Xy5wfAnPa25C+CEpOAsJgL61uAuH3a/5BmuUM/uWGAlVzoanfifFIw2hZvml5dkvvSiYI35UXrA/kRI8ztL6TeJXu4vnSpHDIKv2SJE9SOqtm+4lPR1EaoeiiqDMRAFj3n73v1tOYx7+9wo8WA9HnZTfxeUUUhW+tueo4UdnTxQQ5qvlPSbu1+oIZx2841WrSz+9DIUKw4DDiTZnpzYHDd0x9tbPr+07HwKXuH7+JMQwvl0yx1xjQiqs9TvxhD+PqVjRO7i5Gu3r5MQLrxz4I8fGb3nXSPeArftonob0cm6KKH9385ILvT+Hwc
 WsqbaQ5k
 V7j5/7hxZFOb6nRWezy1E2lp92vEIvzVKQ1Bvm8odv5MjE0LDF9gHLItaNIIL6U3nOXGCoWPJltxf9wtTUTF0QR2M5DFz5nk9JClmyDCVY3eqqOWNU7JMJirafE9A8c11nd9meDHT3wOjqYy0BIcV3NOfp6tdn1tGc4xMdi1oeqMMNtiwRUjexSo1/VEgxMUp6qeFhbYtnDm0kANkiyKXOZpMAzBtCcMtT0LirRj4J68zSBupkbektP+68sSGdhQV/ETDavq/gWb9XAReNLbXSQaICX3uXHTjeLV8akgyY95tMNfcaUgt/L6SAJBEJnF2sN20trE+iTAfcwZl9sf/6kbJEeoHCjf7iqTVs9g5xGqvvaF/gTjgrUvvqJt1Z/BtD0hC2UVFGaSGms4Tq1VtXbsbjl6P8N+dEPkyTJfLr0EbCFyN2hr53YGM8koQM2hPLPcXFK+JvsMd8JN2XjFcA7tmNweUvI55pKcpLDQKGFUkBJH8zgc1H6pJUp6e/eZaziKPiXxSjSSBGd8INzpVt4+VzOZJm2MWLk97/7o40LFoJKOAtHY5/nOcLmXF9ezimtU0KktlkPfO4O/BeVeS9gmfxZCHHUIL+EiyTV7vJ2oUA/wV+DzcYc/62trc9Kbj0FHWyzV7cINot0WqchK2/CiKoAdIDf1q6b9d1LEzRbS6NrofrjyZ+SVDgo+Ghki9j2Fa6fJ2/TMcepAUJqiei5kFuQ8hWyQgNip/f1LvTJUmY1EwqFCFTbtCqXij1H/9zsyWCX5o2o+EhFU/GfsS6p6yFwGEEkCLQyzPV/CsZm6l6aaG6azf5Rq7U6x/z1f8BJxFVrdIuhnOXQMrhdn20jAoQZyxkH5Lhkqp9yKa06WXGrYbf+iWGT4a1Q==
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
 rust/kernel/vfio.rs     | 23 +++++++++---
 rust/kernel/vfio/pci.rs | 82 +++++++++++++++++++++++++++++++++++++++--
 2 files changed, 95 insertions(+), 10 deletions(-)

diff --git a/rust/kernel/vfio.rs b/rust/kernel/vfio.rs
index ca83a6a56cd3..471ee926bec8 100644
--- a/rust/kernel/vfio.rs
+++ b/rust/kernel/vfio.rs
@@ -44,9 +44,10 @@
 /// They cannot be refcounted or shared across threads.
 pub trait DeviceContext: private::Sealed {}
 
-/// A callback context in which VFIO keeps the device open.
+/// A context in which the open data exists: a callback during which VFIO keeps the device
+/// open, or the part of the first open that follows the creation of the open data.
 ///
-/// Registration data and open data are available throughout such a callback.
+/// Registration data and open data are available throughout such a borrow.
 pub trait IoContext: DeviceContext {}
 
 /// An ordinary device reference, without callback-specific operations.
@@ -70,6 +71,12 @@ pub trait IoContext: DeviceContext {}
 /// The device is borrowed for a VFIO region-info callback on the current thread.
 pub struct GetRegionInfo;
 
+/// The device is borrowed by the bus-specific layer to read the callback data, while VFIO
+/// keeps the device open or after the first open has created the open data.
+///
+/// Drivers do not get a reference in this context.
+struct DataQuery;
+
 mod private {
     pub trait Sealed {}
 
@@ -80,6 +87,7 @@ impl Sealed for super::Mmap {}
     impl Sealed for super::Ioctl {}
     impl Sealed for super::Read {}
     impl Sealed for super::GetRegionInfo {}
+    impl Sealed for super::DataQuery {}
 }
 
 impl DeviceContext for Normal {}
@@ -89,12 +97,14 @@ impl DeviceContext for Mmap {}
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
@@ -298,10 +308,11 @@ unsafe fn callback_data(
         &T::RegistrationData<'static>,
         Pin<&T::OpenData<'static, 'static>>,
     ) {
-        // SAFETY: By the type invariants, an `IoContext` reference only exists during an I/O
-        // callback on an open, registered device. VFIO excludes the last close and
-        // unregistration for its duration, so by the type invariants of `CallbackData` both
-        // slots hold valid data that nothing changes, and the open data is pinned.
+        // SAFETY: By the type invariants, an `IoContext` reference only exists on a registered
+        // device whose open data exists: during an I/O callback, or in the first open after
+        // the open data was created. VFIO excludes the last close and unregistration for its
+        // duration, so by the type invariants of `CallbackData` both slots hold valid data
+        // that nothing changes, and the open data is pinned.
         let reg_data = unsafe { *self.data.reg_data.get() }
             .expect("VFIO registration data is expected to be published.");
         // SAFETY: By the same reasoning above, nothing changes the open data slot.
diff --git a/rust/kernel/vfio/pci.rs b/rust/kernel/vfio/pci.rs
index 460ac2937bd9..9da50b191a83 100644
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
@@ -226,14 +228,36 @@ fn get_region_info<'res>(
 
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
+    /// Returns the size of the standard BAR `bar` as userspace sees it, for a device that
+    /// presents less of a BAR than the hardware has.
+    ///
+    /// The VFIO PCI core uses the size for the region info, for the BAR sizing in the
+    /// configuration space, and as the bound of read, write, mmap, ioeventfd and DMA buffer
+    /// export.
+    ///
+    /// `None` selects the size of the PCI resource. A returned size is zero, which presents
+    /// the BAR as not implemented, or a power of two from the page size up to the size of the
+    /// resource, and it must leave the MSI-X table and pending bit array inside the BAR that
+    /// holds them. A size above the size of the resource is capped to it.
+    ///
+    /// The first call follows [`Self::open_device`] in the first open. The size must not
+    /// change while the device is open, and calls can run concurrently.
+    #[optional]
+    fn bar_len<'res>(
+        _reg_data: &Self::RegistrationData<'res>,
+        _open_data: Pin<&Self::OpenData<'_, 'res>>,
+        _bar: u32,
+    ) -> Option<ResourceSize>;
 }
 
 /// A VFIO PCI file position, encoding a region index and an offset within that region.
@@ -674,8 +698,9 @@ pub fn core_get_region_info(&self, info: &mut RegionInfo, caps: &mut InfoCap) ->
         unsafe { provider.write(p2pdma) };
         // SAFETY: By the same reasoning above, `pdev` and its BAR `region_index` are valid.
         let start = unsafe { bindings::pci_resource_start(pdev, region_index as c_int) };
-        // SAFETY: By the same reasoning above, `pdev` and its BAR `region_index` are valid.
-        let bar_len = unsafe { bindings::pci_resource_len(pdev, region_index as c_int) };
+        // SAFETY: The device is open for this ioctl, and the PCI core validated `region_index`
+        // as one of the standard BARs.
+        let bar_len = unsafe { presented_bar_len::<T>(vdev, region_index as c_int) };
         let len = len.min(bar_len);
         // SAFETY: `phys_vec` and `dma_ranges` hold `nr_ranges` entries, as passed by the PCI
         // core, and `len` is within the BAR.
@@ -686,6 +711,50 @@ pub fn core_get_region_info(&self, info: &mut RegionInfo, caps: &mut InfoCap) ->
     })
 }
 
+/// Returns the size of BAR `bar` as userspace sees it: the size from [`Operations::bar_len`],
+/// capped at the size of the PCI resource, or else the size of the resource.
+///
+/// # Safety
+///
+/// `vdev` must belong to a registered `Device<T>` whose open data exists and is not destroyed
+/// before return, and `bar` must be the index of a standard BAR.
+unsafe fn presented_bar_len<T: Operations>(
+    vdev: *mut bindings::vfio_pci_core_device,
+    bar: c_int,
+) -> bindings::resource_size_t {
+    // SAFETY: `vdev` is a live `vfio_pci_core_device`, whose `pdev` is the device bound to
+    // this driver, and `bar` is one of its standard BARs.
+    let physical = unsafe { bindings::pci_resource_len((*vdev).pdev, bar) };
+    if !T::HAS_BAR_LEN {
+        return physical;
+    }
+    // SAFETY: `vdev` begins with the `vfio_device` of a live `Device<T>`, and by the safety
+    // requirements the open data exists for the duration of this borrow.
+    let dev = unsafe { Device::<T, DataQuery>::from_raw_vfio(vdev.cast()) };
+    match dev.callback_data_with(|rd, od| T::bar_len(rd, od, bar as u32)) {
+        // The size bounds the accesses to the BAR, so it must not exceed the resource.
+        Some(len) => len.into_raw().min(physical),
+        None => physical,
+    }
+}
+
+/// # Safety
+///
+/// `vdev` must belong to a registered `Device<T>` whose open data exists and is not destroyed
+/// before return. The PCI core calls this from `vfio_pci_core_finish_enable()`, which follows
+/// `T::open_device()` in the first open, and from its handling of the BARs of an open device.
+unsafe extern "C" fn get_bar_len_cb<T: Operations>(
+    vdev: *mut bindings::vfio_pci_core_device,
+    bar: c_int,
+) -> bindings::resource_size_t {
+    // The PCI core only asks about the standard BARs.
+    if bar < 0 || bar >= bindings::PCI_STD_NUM_BARS as c_int {
+        return 0;
+    }
+    // SAFETY: By the safety requirements of this function; `bar` was checked above.
+    unsafe { presented_bar_len::<T>(vdev, bar) }
+}
+
 /// Build the `vfio_device_ops` vtable for a variant driver `T`.
 ///
 /// The open callback and the implemented I/O callbacks dispatch to `T`; unimplemented I/O
@@ -766,6 +835,11 @@ impl<T: Operations> Device<T> {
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


