Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C17EF60A2604
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TFuK9H+V
Received: by kanga.kvack.org (Postfix)
	id DD6506B05B8; Mon, 14 Dec 2026 20:25:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D86BB6B05B9; Mon, 14 Dec 2026 20:25:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C28406B05BB; Mon, 14 Dec 2026 20:25:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8E9716B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:25:35 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F0DB6A05DD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:34 +0000 (UTC)
X-FDA: 85544474988.26.C08DB8E
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010031.outbound.protection.outlook.com [52.101.56.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id B7641100004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:31 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=TFuK9H+V;
	spf=pass (imf05.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.56.31 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797297932;
	b=D7scclMS2mN0ja+/S5B3i7EmVgxY+Pyotc3HrygOLbrC2hzyq0Cg7KtxJNDhYwl/kunWnv
	qpeL8F/eEy8Po7tbCVsnrFKVWxFRPRAT5lEFXIfUVAtZitdYYK7Sqw2FV6a6S6xepFYEiu
	dvK3vbstDvOhhi+BLkjDbE950iKC+HQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297932;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3gzr/RbAXId7cWrsuk86VZvuMpbv8wBaWRdqBOicS0M=;
	b=U0r0aCudXMO6D8nyKPtq4k0ZgHjtKeWPBfkDie9uMYDpfQd7qF4BbkNB7WVDi3ubLWoSxm
	JGoSK9GogTPbgHxE0S+NP8cXD8uG9VgVtUTBiR0SIftpU/kr5l+BONseNxI5tSKvXp7P4D
	o0lOhaKHSXnNgKIxBTJgEjD8acnGX6Y=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=TFuK9H+V;
	spf=pass (imf05.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.56.31 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SYTOx3HiksLUOmcFkvkyfNmkP+4O/xoxAeyB1+PO7i4+zw87/v/xUGHcnH4hhysD895TF8M8ABhbj0l/2rWoA1dfldE/ah29OL4FwCS4l9gpEl4KgxcbJmJOQJKLG0+S5lOPebzcY/RHj4FwUyl+dtXd24wmD6SsgRRhKjO7aIZlfBSTw0FBf7q+pMk4Iwru/gxaCw4hratB2H9r4jhVCyeStgVaWU7hRo18H4hAa1HgI9Bw8NW6Ogg5UyOLrURNQb09L/mlME9wS4v+eOq6GXhy/SLMUJd/Ym6dLlvx7zud9m6LuqL+GtRlmBLfvHOYNunHY0UUbUwJj7BH7fDl7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3gzr/RbAXId7cWrsuk86VZvuMpbv8wBaWRdqBOicS0M=;
 b=yOeo9+1LpUBAzHJTEb8PRL9cLa7EyGTJmAETtHuZXYi0MwPfkXv5m8DHDbIyjRrfwEJkimOKhyyLX9f6lDPlI/hxMaxW/ya5Z96dVMR+0oNId1V5uWnI26TZAsdzfjWDSptTbnnKWKBl7CjnCuyPDIzzAoAAxwGvIRPl6smrST5w+C6eTCNwg/atB9kwf2c7/3IISm9R/YrBkoxzk/ykRtICK1qLC0NFEzdHRxWtZfcKU+p+MEH7Vy04IHn/+rFqYum9FEcaXf36LOMKTLh5Fyf+uvw6XayRXSCpFjiMNjv25uRTQALaamBGZNyujF6fpGHynxwwcFrdB0LiVdYcGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3gzr/RbAXId7cWrsuk86VZvuMpbv8wBaWRdqBOicS0M=;
 b=TFuK9H+VR5OXkwHTzeK9Yw7YnN8dcXjM2HstHnY5sMd3FWzpibEiJyBAYvTR5x72WPtpShYPsJTUqIl5CXKK7wsOCCJvsEkpI7YFI++Y/VDLvAK3MW79ywQ9odJjfHw6LDC/m46Cpovb/lpxiwaFyG0r2jWKVrCDxvLb8xK3f1C1RvFPiMUpTI650BNLya/gLNWlpPUZelaEHfzuhdkFTgZaWJ3YCtuDw3xX8KDjgSBH6dNLUlU8sN/TwTi+FmmKsnb2HTFWy+3dOKqBBj+9bICiR2O+V+mxQSj3a5ms+4BXWHOOeoW98Oiy68VKH8ywGjeS8gi1i0oAyop66wQchA==
Received: from CH0PR03CA0450.namprd03.prod.outlook.com (2603:10b6:610:10e::28)
 by MW3PR12MB4425.namprd12.prod.outlook.com (2603:10b6:303:5e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 01:25:24 +0000
Received: from CH3PEPF0002457C.namprd04.prod.outlook.com
 (2603:10b6:610:10e:cafe::9c) by CH0PR03CA0450.outlook.office365.com
 (2603:10b6:610:10e::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 01:25:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH3PEPF0002457C.mail.protection.outlook.com (10.167.252.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:25:24 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 17:25:04 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:25:02 -0800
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
Subject: [PATCH v7 2/8] rust: vfio: add common VFIO device handling
Date: Mon, 14 Dec 2026 17:24:37 -0800
Message-ID: <20261215012447.2730289-3-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457C:EE_|MW3PR12MB4425:EE_
X-MS-Office365-Filtering-Correlation-Id: c3f98826-3013-4384-feac-08df5a4a4b37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|6133799003|11063799006|5023799004|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info:
	N+P8EDGxBKDB82+EpzVECqcmNLHKwP3i4mp6eQHdbG0mTAZvj2S4D6G4nSjloQP7+kQr+slN89OaVezqZk5QYfK3PWFaEeV24zsDMhqE9sHO/Nfanq6Gvzeg7hjCP2tL4lqF1VddkT/1OVov+W8xyGa5leTLqv8uqmoN/yxAV2EZ0+B9ET5dNgtpp6iBX3vOCf1h1+pE0RMkyJD5fV3Lhe0U6X3b7xU1LYJsAhZVOTbYKzgTYLx7KXGty46crf5PUclO86EOq+U1tA90m23UqS43ygg9FU6T4Jz8P2+U7NaMik6GAldHe/ImT3IBy37yENpYkfLLklk2ygYfMmJRX0fDJA8TpuG5HRynp/doThLbmFSOhEbaFaaIL3EZwE+vXCpnRd4FcLzs3duUCq/FOxR3ECEXlcVcFGRto+qSUImQx5z8Pnhh1xsfYeyqLRctlRZ2nfdvKYzrd4cwgTnLHIgpZqJVd8XVeTzS+9IWMHs0GlTKBQ+vz4cRutwnKS1BGf5TAgFJGmy5retpvFZTomfcGDemRQKuip+eJvJDTDsCEvSFbRhoNsM68PLf8WZ+0QKgwqJ6InaRdONTNXjR7ORzLjth/r6qCVKsR98VBr7UKS0XwkbLxtu64mjDD0WEmOzpct4QFKvZo9K/2i2izx1LYgu00GWQf2xeQJP1sFcVE4zYKuRi9+rwy/SPKCOhYDRVIQLUKrGfpqJTCMKvqg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(6133799003)(11063799006)(5023799004)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	90R6SGj+w36oS9rmvBSx0Vn/dOTS+5buWGXQiyyLHkIUtv5RPbifYZQ8CCOcBNOqjb8T8sMCI9aXV27oBMEsL8uxqBBo5w1KuTPr9rwd3c87IVGPiviDJvOzG6SNRSLB69CBYBVs1wZuTrEp2DmZIVbq4Y2YZ4HGF5K6EZ1q86fdtNkHpbuRFf/80K6d4IiM9mRweyH58UjKwZVWrRgJBkWHxLXfHfqIPLh8VQkb3xus8x6mzUlHdpU0EzCyipflIt2NYKTYO0YQiRQt7CjIGgOhhMwtGgHoo371iAwL28mLw1jvOfEoCUYK8B/QD6ZerniX8ZlM4iPwd+ZNswTMkPkZoZ8VZDuf9tO3Eyvg1+vuADclpyyHxkAJ07fRz6kkJakU+izRgPg9TF/L9cvuln71rOOCYUMywLLT1JPksEVGkGs2cawou4oaKKahgarb
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:25:24.4838
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c3f98826-3013-4384-feac-08df5a4a4b37
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF0002457C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4425
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B7641100004
X-Rspam-User:
X-Stat-Signature: wnm7utpzbmop549c69g8f75utdh9tb7w
X-Spam-Status: No, score=-25.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797297931-517045
X-HE-Meta: U2FsdGVkX18f4RA2zxQPfKo3KnuwfxtHotcSZ8ij8FtsGdQAHZ22kXprUmfC/RhPjG3frTOkDYDS20XzfTCixJGiTtnG/e6Enar2QJcRAjD1DTSamlsUU1mOMSM94uJnUlfGma5YP+i0EzZVEwuNXopEn5YdulF9XEHxC0AdSGEs0fT9mp6zfLGpryRRq50YKC4Mq5eeTawdAJNtsSE6Fn59pKj2AfapGKGq6v4HSOkKHfeA46hEwGmCVaZnNw/PsVmjY7u0IOaCUkmeiwm0w/Kvk8lpsYJfs+mLrPr2JTFU1lnge5MdR6gnIMq1gshIn3FnVl46qdBOcyZcKW/uw6/J/0UY+pSEFUYWZDVrD28taFQ8hyGXFvtUxnRhgEwlsX2kvio5o8ecYvsgeyStkzlbQy/6HEFM+1MzrFRxr2/3nQlW3PGWD75i/lRL9oPABgtTGpU6aSPrx32Vm185wcMm6EGUfdd+9bFMpoNkbtDJ1/HckXnmyTeZQ3N70LY3cUYEIhnqoAJRv7clyBwPiWPBfjwinKuxn4ur9Ors/dwmCwfGHexpU0bNIec8f3tbuvxz/Z6ySSkgKtDAohGEaDVWiPn42nOVN9v5Oo3dAVUuHK3a5tveop9IqLK/oyHojMKPLuKm67J3ZbN9F4RRRxhY1q4MEU/EAUxylntou5cfCLNNV3MpD7OPHSyl3zHACTRCEzAB3TjYFjYKB0xvZV1U5pgggFSPYWLcfjawbSd1aMhng333c8X1MbtwgExDxMJIelPLzCAy03X9lb8xLST5EZlrJvEaY8FTpy8lfUWlSGvVtf0YdCiwz3sHIr95x+zCQJJ21BopigvQdls9LmGvoKn3hFFrVTFIw1YyiPfcRHM41kCgfBffC99p598hrlBzIgV6uoTber7uz0shgdrrX6qHFos7ryamevSfSxC6z6KpG6O/ppT8p3EH1xh47hVKYzqG9K+QDYcNCaV
 64WGqJD2
 pdAVwp1UYQPEJOgxXVj/Rl4osJStmJuor659k1DptXqVUuWUWpGUZU4wKbhCAwkM9wc9pCl3M78JJ3VQKPYcpTEJOh+uA1GXEfFFogymSm3gRDwngu1pCCb0+049IOwoI4lnFMOlGMskWHHJKHBtKf6tfTF4FDAFqw5zE4xbaCW3+wKxCS/Aq46JEUmiDNSVq+A704nGz5w66zq+N9Gq50/KWSce9oT/Hv2SGDvlNCvYvwEbG8+MpzYZxKvpJggPcb/UUJgHNjBtAU27+XCnKh2WpXuYfVc5jYpxuDNofQ84G5OmZh/W4IfYos+r1OLKQCxQ2ohm8LnrxYVVcgEJqp8AKkG09Tl27a1J5RF20qmxAI5j2FJqUgkwLP3xoQy1izuiNkyLCLwMDeg1mMNFzcJpUXR5nKEWASnvGQu5MGV3jj1ZUooyhgkG3z5RZRD4CNzUpZjYaDj9WUHZQvo0voUfa70EDMRtJsgcHMDlWejZTIfcJi3E+FZHkYg91KQZ9+C53LGWr8ebYgzON5kTh8FilaSGWtmvtp7TlZAq9Zbn+5UPZp0ydrv6ybQhSugSEZnzzEplhUTVcINRwAO1dPElss1dXpmTgFSXTpQ+w34slEMSGH2MfHMlbIBXzceVBC8zkkL2y7U9o67AzoE5GF6IBxz+iwz/F69+Naw5CV/iyoaa6wZWCheG5KvvXB8y0tUpohj8ZejXCHHPQXhinkN15KHlzo3LrPzPk1rmyqz8wzQmNwLkIpYVvMjWvmjg4PRBjEQvR3De1AkYFnAh5UStU86cV3GSoxpvJLVFOmTJCxCvgxcZReWC2BXw7AFpHFRhh0G7nKVMOFEk2G2fasbHAZ/BzA2LTxIQV2xfVa1qs1ZOoNz1SYzlQgEqseeCDzGLyYOT+1oNWiXsT7mJcun7yZXoqhQdbvI2McStm8ZNYpIRrNMWaC+ki10q/9kTavxe4SIFR8cTO6I1G5rULaA1GRyYy
 3We/RS5N
 lvpH5aU+gd0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhi Wang <zhiw@nvidia.com>

A VFIO PCI device contains a VFIO device. Expose that relationship in
Rust so common device handling is independent of PCI resources.

Add vfio::DeviceBase, a C VFIO device structure followed by pointers to
callback data, and vfio::Device, its alias for struct vfio_device. The
data is registration data and data kept from the first successful open
until the last close, which can borrow the former. Share reference
counting and callback-data lifetime handling in vfio.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
Acked-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 MAINTAINERS                     |   4 +
 drivers/vfio/Kconfig            |   8 +
 rust/bindings/bindings_helper.h |   2 +
 rust/helpers/helpers.c          |   1 +
 rust/helpers/vfio.c             |  12 ++
 rust/kernel/lib.rs              |   2 +
 rust/kernel/vfio.rs             | 362 ++++++++++++++++++++++++++++++++
 7 files changed, 391 insertions(+)
 create mode 100644 rust/helpers/vfio.c
 create mode 100644 rust/kernel/vfio.rs

diff --git a/MAINTAINERS b/MAINTAINERS
index 49b3d2d26e97d..0bb66f8b92632 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29361,6 +29361,8 @@ F:	drivers/vfio/cdx/*
 
 VFIO DRIVER
 M:	Alex Williamson <alex@shazbot.org>
+M:	Simon Song <xinmengs@nvidia.com> (RUST)
+M:	Danilo Krummrich <dakr@kernel.org> (RUST)
 L:	kvm@vger.kernel.org
 S:	Maintained
 T:	git https://github.com/awilliam/linux-vfio.git
@@ -29371,6 +29373,8 @@ F:	drivers/vfio/
 F:	include/linux/vfio.h
 F:	include/linux/vfio_pci_core.h
 F:	include/uapi/linux/vfio.h
+F:	rust/helpers/vfio.c
+F:	rust/kernel/vfio.rs
 F:	tools/testing/selftests/vfio/
 
 VFIO FSL-MC DRIVER
diff --git a/drivers/vfio/Kconfig b/drivers/vfio/Kconfig
index b9d6e1c22aed5..3b8a647d8ba49 100644
--- a/drivers/vfio/Kconfig
+++ b/drivers/vfio/Kconfig
@@ -14,6 +14,14 @@ menuconfig VFIO
 	  If you don't know what to do here, say N.
 
 if VFIO
+
+config RUST_VFIO_ABSTRACTIONS
+	bool "Rust VFIO abstractions"
+	depends on RUST && VFIO=y
+	help
+	  This enables the Rust abstractions for the VFIO API, used by Rust
+	  drivers that expose devices to userspace through VFIO.
+
 config VFIO_DEVICE_CDEV
 	bool "Support for the VFIO cdev /dev/vfio/devices/vfioX"
 	depends on IOMMUFD && !SPAPR_TCE_IOMMU
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 3791af0aadc73..a5781bc1ea85f 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -93,6 +93,7 @@
 #include <linux/task_work.h>
 #include <linux/tracepoint.h>
 #include <linux/usb.h>
+#include <linux/vfio.h>
 #include <linux/wait.h>
 #include <linux/workqueue.h>
 #include <linux/xarray.h>
@@ -115,6 +116,7 @@
 const size_t RUST_CONST_HELPER_ARCH_SLAB_MINALIGN = ARCH_SLAB_MINALIGN;
 const size_t RUST_CONST_HELPER_ARCH_KMALLOC_MINALIGN = ARCH_KMALLOC_MINALIGN;
 const size_t RUST_CONST_HELPER_PAGE_SIZE = PAGE_SIZE;
+const unsigned int RUST_CONST_HELPER_VFIO_DEVICE_RESET = VFIO_DEVICE_RESET;
 const size_t RUST_CONST_HELPER_GENLMSG_DEFAULT_SIZE = GENLMSG_DEFAULT_SIZE;
 const gfp_t RUST_CONST_HELPER_GFP_ATOMIC = GFP_ATOMIC;
 const gfp_t RUST_CONST_HELPER_GFP_KERNEL = GFP_KERNEL;
diff --git a/rust/helpers/helpers.c b/rust/helpers/helpers.c
index d62c7be1ca7bd..520df156283cc 100644
--- a/rust/helpers/helpers.c
+++ b/rust/helpers/helpers.c
@@ -105,6 +105,7 @@
 #include "time.c"
 #include "uaccess.c"
 #include "usb.c"
+#include "vfio.c"
 #include "vmalloc.c"
 #include "wait.c"
 #include "workqueue.c"
diff --git a/rust/helpers/vfio.c b/rust/helpers/vfio.c
new file mode 100644
index 0000000000000..f1b371554b43e
--- /dev/null
+++ b/rust/helpers/vfio.c
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/vfio.h>
+
+#if IS_ENABLED(CONFIG_RUST_VFIO_ABSTRACTIONS)
+
+__rust_helper void rust_helper_vfio_put_device(struct vfio_device *device)
+{
+	vfio_put_device(device);
+}
+
+#endif
diff --git a/rust/kernel/lib.rs b/rust/kernel/lib.rs
index 1ab41129d557a..6cb471b386b45 100644
--- a/rust/kernel/lib.rs
+++ b/rust/kernel/lib.rs
@@ -147,6 +147,8 @@
 pub mod uaccess;
 #[cfg(CONFIG_USB = "y")]
 pub mod usb;
+#[cfg(CONFIG_RUST_VFIO_ABSTRACTIONS)]
+pub mod vfio;
 pub mod workqueue;
 pub mod xarray;
 
diff --git a/rust/kernel/vfio.rs b/rust/kernel/vfio.rs
new file mode 100644
index 0000000000000..1744bca3f70c5
--- /dev/null
+++ b/rust/kernel/vfio.rs
@@ -0,0 +1,362 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Virtual Function I/O (VFIO) devices and callback data.
+//!
+//! A [`Device`] wraps a C `struct vfio_device` together with the data its driver's callbacks
+//! use.
+//!
+//! C header: [`include/linux/vfio.h`](srctree/include/linux/vfio.h)
+
+// The PCI abstraction is currently the only user of these helpers.
+#![expect(dead_code)]
+
+use crate::{
+    bindings,
+    prelude::*,
+    sync::aref::AlwaysRefCounted,
+    types::{
+        ForeignOwnable,
+        NotThreadSafe,
+        Opaque, //
+    }, //
+};
+use core::{
+    cell::UnsafeCell,
+    marker::PhantomData,
+    ptr::NonNull, //
+};
+
+/// Reset the VFIO device.
+pub const DEVICE_RESET: u32 = bindings::VFIO_DEVICE_RESET;
+
+/// The context in which a VFIO device reference is valid.
+///
+/// Callback views can only be borrowed from the corresponding VFIO trampoline.
+/// They cannot be refcounted or shared across threads.
+pub trait DeviceContext: private::Sealed {}
+
+/// A callback context in which VFIO keeps the device open.
+///
+/// Registration data and open data are available throughout such a callback.
+pub trait IoContext: DeviceContext {}
+
+/// An ordinary device reference, without callback-specific operations.
+pub struct Normal;
+
+/// The device is undergoing its exclusive first-open callback.
+pub struct Open;
+
+/// The device is borrowed for a VFIO ioctl callback on the current thread.
+pub struct Ioctl;
+
+/// The device is borrowed for a VFIO read callback on the current thread.
+pub struct Read;
+
+/// The device is borrowed for a VFIO write callback on the current thread.
+pub struct Write;
+
+/// The device is borrowed for a VFIO mmap callback on the current thread.
+pub struct Mmap;
+
+/// The device is borrowed for a VFIO region-info callback on the current thread.
+pub struct GetRegionInfo;
+
+mod private {
+    pub trait Sealed {}
+
+    impl Sealed for super::Normal {}
+    impl Sealed for super::Open {}
+    impl Sealed for super::Write {}
+    impl Sealed for super::Mmap {}
+    impl Sealed for super::Ioctl {}
+    impl Sealed for super::Read {}
+    impl Sealed for super::GetRegionInfo {}
+}
+
+impl DeviceContext for Normal {}
+impl DeviceContext for Open {}
+impl DeviceContext for Write {}
+impl DeviceContext for Mmap {}
+impl DeviceContext for Ioctl {}
+impl DeviceContext for Read {}
+impl DeviceContext for GetRegionInfo {}
+
+impl IoContext for Write {}
+impl IoContext for Mmap {}
+impl IoContext for Ioctl {}
+impl IoContext for Read {}
+impl IoContext for GetRegionInfo {}
+
+/// The data the driver of a [`Device`] shares with its callbacks.
+///
+/// Bus-specific operations traits extend this trait.
+pub trait Operations: Sized + Send + Sync + 'static {
+    /// Data owned by the registration and passed to VFIO callbacks.
+    ///
+    /// It can borrow resources of the driver's binding for `'res`. Per-device state lives here.
+    type RegistrationData<'res>: Send + Sync + 'res;
+
+    /// Data shared by callbacks from the first successful open until the last close.
+    ///
+    /// It can borrow the registration data for `'reg`.
+    type OpenData<'reg, 'res: 'reg>: Send + Sync + 'reg;
+}
+
+/// Callback data stored after the C device structure.
+///
+/// The registration data and the open data of `T` are both written with the placeholder
+/// lifetime `'static`, because the device has no lifetime to name.
+///
+/// # Invariants
+///
+/// `reg_data` is `None` until a registration publishes its data, and is not changed again. The
+/// data is pinned and remains valid while the device is registered. After unregistration or a
+/// failed registration attempt, the pointer may dangle; its pointee must never again be
+/// accessed through this device.
+/// `open_data` is `None` outside a successful first open, otherwise it owns a pinned allocation
+/// until the last close. The bus-specific layer drains callbacks before either is released.
+struct CallbackData<T: Operations> {
+    reg_data: UnsafeCell<Option<NonNull<T::RegistrationData<'static>>>>,
+    open_data: UnsafeCell<Option<NonNull<T::OpenData<'static, 'static>>>>,
+}
+
+/// A C VFIO device structure `Raw`, followed by the callback data of the driver `T`.
+///
+/// `raw` is the first field, so the `vfio_device` at the beginning of `Raw` is also at the
+/// beginning of `Self`, as `vfio_alloc_device()` requires.
+///
+/// Use the alias [`Device`].
+///
+/// # Invariants
+///
+/// - `Raw` is a C structure that begins with its `struct vfio_device`.
+/// - The data stored is only valid as described for `CallbackData`.
+/// - `raw` is initialized and remains alive while borrowed. The reference count of its embedded
+///   `vfio_device` owns the allocation.
+/// - For [`Open`] and [`IoContext`] references, registration data is published and remains
+///   valid for the reference's lifetime.
+#[doc(hidden)]
+#[repr(C)]
+pub struct DeviceBase<Raw, T: Operations, Ctx: DeviceContext = Normal> {
+    raw: Opaque<Raw>,
+    data: CallbackData<T>,
+    _context: PhantomData<(T, Ctx, NotThreadSafe)>,
+}
+
+/// A VFIO device, wrapping `struct vfio_device`.
+pub type Device<T, Ctx = Normal> = DeviceBase<bindings::vfio_device, T, Ctx>;
+
+impl<Raw, T: Operations, Ctx: DeviceContext> DeviceBase<Raw, T, Ctx> {
+    /// Initializes the Rust fields of a newly allocated device.
+    ///
+    /// # Safety
+    ///
+    /// `this` must point to an allocation with the size and alignment of `Self`, whose `raw`
+    /// has been initialized. `Raw` must be a C structure that begins with its
+    /// `struct vfio_device`. Nothing else may access the allocation during this call.
+    #[inline]
+    unsafe fn init(this: *mut Self) {
+        // SAFETY: The caller provides exclusive access to a suitable allocation.
+        // INVARIANT: No data is published, and no open data exists.
+        unsafe {
+            (&raw mut (*this).data).write(CallbackData {
+                reg_data: UnsafeCell::new(None),
+                open_data: UnsafeCell::new(None),
+            })
+        };
+        // SAFETY: By the same reasoning above, `_context` can be written.
+        unsafe { (&raw mut (*this)._context).write(PhantomData) };
+    }
+
+    /// Recovers `&Self` from the `vfio_device` VFIO passes to a callback.
+    ///
+    /// # Safety
+    ///
+    /// `vdev` must point to the `vfio_device` at the beginning of a `Self` that remains alive
+    /// for `'a`. The caller must provide the guarantees of `Ctx` throughout the borrow.
+    #[inline]
+    unsafe fn from_raw_vfio<'a>(vdev: *mut bindings::vfio_device) -> &'a Self {
+        // SAFETY: By the type invariants, `Raw` begins with its `vfio_device`, and `raw` is the
+        // first field of `Self`. The caller guarantees validity.
+        // INVARIANT: The caller provides the guarantees of `Ctx`.
+        unsafe { &*vdev.cast() }
+    }
+
+    #[inline]
+    fn as_raw(&self) -> *mut Raw {
+        self.raw.get()
+    }
+
+    #[inline]
+    fn as_raw_vfio(&self) -> *mut bindings::vfio_device {
+        // By the type invariants, `Raw` begins with its `vfio_device`.
+        self.as_raw().cast()
+    }
+}
+
+impl<Raw, T: Operations> DeviceBase<Raw, T> {
+    /// Publishes the registration data passed to callbacks.
+    ///
+    /// # Safety
+    ///
+    /// The device must not have been registered, and this must be the only call for it.
+    /// `data` must point to pinned data that remains valid until the device has been
+    /// unregistered or, if registration fails, is not accessed through this device.
+    #[inline]
+    unsafe fn publish_registration_data<'res>(&self, data: NonNull<T::RegistrationData<'res>>) {
+        // SAFETY: The device has not been registered, so no callback can read the slot, and
+        // this is the only call that writes it.
+        // INVARIANT: The slot is written once; the caller keeps `data` valid.
+        unsafe { *self.data.reg_data.get() = Some(data.cast()) };
+    }
+
+    /// Destroys the open data.
+    ///
+    /// # Safety
+    ///
+    /// Call once after a successful [`DeviceBase::open`], with all I/O callbacks drained and
+    /// the next first open excluded. Registration data and the resources the open data borrows
+    /// must remain alive.
+    unsafe fn close(&self) {
+        // SAFETY: The last close exclusively takes the allocation published by `open()`.
+        let raw = unsafe { &mut *self.data.open_data.get() }
+            .take()
+            .expect("VFIO OpenData is expected to be populated.");
+        // SAFETY: `raw` came from `into_foreign()` in `open()` and is not used again. The
+        // allocation is destroyed without moving it.
+        drop(unsafe {
+            <Pin<KBox<T::OpenData<'static, 'static>>>>::from_foreign(raw.as_ptr().cast())
+        });
+    }
+}
+
+impl<Raw, T: Operations> DeviceBase<Raw, T, Open> {
+    /// Creates the open data from the registration data.
+    ///
+    /// The [`Open`] context guarantees an exclusive first open of a registered device, whose
+    /// registration data remains valid until the last close.
+    ///
+    /// # Safety
+    ///
+    /// - No open data may exist.
+    /// - The caller chooses `'a` and `'res`; this function cannot tie either to the time the
+    ///   data is valid. `init` must therefore use the registration data parametrically, as a
+    ///   function generic over its lifetimes does: nothing borrowed from it may escape, other
+    ///   than into the returned open data.
+    /// - `init` must not capture references that are only valid for the callback and store
+    ///   them in the open data, which outlives the callback.
+    /// - The open data must be destroyed with [`DeviceBase::close`] at the last close.
+    unsafe fn open<'a, 'res: 'a, I>(
+        &'a self,
+        init: impl FnOnce(&'a T::RegistrationData<'res>) -> I,
+    ) -> Result
+    where
+        I: PinInit<T::OpenData<'a, 'res>, Error>,
+    {
+        // SAFETY: By the type invariants, an `Open` reference only exists for a registered
+        // device, which has published registration data that nothing changes anymore. The
+        // data remains valid until the last close.
+        let reg_data = unsafe { *self.data.reg_data.get() }
+            .expect("VFIO registration data is expected to be published.");
+        // SAFETY: By the same reasoning above, the registration data is valid; only its
+        // lifetime is named here.
+        let reg_data = unsafe { reg_data.cast::<T::RegistrationData<'res>>().as_ref() };
+
+        // Allocate before calling the driver so allocation failure cannot follow open.
+        let data = KBox::pin_init(pin_init::pin_init_scope(|| Ok(init(reg_data))), GFP_KERNEL)?;
+        // The stored type only differs in lifetimes, which do not affect the layout.
+        let raw = data.into_foreign().cast::<T::OpenData<'static, 'static>>();
+        // SAFETY: The first open is exclusive, and no I/O callback runs before it returns.
+        // INVARIANT: The allocation is pinned and owned by the slot until `close()`.
+        unsafe { *self.data.open_data.get() = NonNull::new(raw) };
+        Ok(())
+    }
+}
+
+impl<Raw, T: Operations, Ctx: IoContext> DeviceBase<Raw, T, Ctx> {
+    /// Returns the registration data and the open data, for an I/O callback.
+    ///
+    /// # Safety
+    ///
+    /// The data is named with the placeholder lifetime `'static`, which is not the time the
+    /// data is valid. The caller must use both parametrically, as a function generic over
+    /// their lifetimes does: nothing borrowed from them may outlive the callback, and nothing
+    /// borrowed for the callback may be stored in them.
+    #[inline]
+    unsafe fn callback_data(
+        &self,
+    ) -> (
+        &T::RegistrationData<'static>,
+        Pin<&T::OpenData<'static, 'static>>,
+    ) {
+        // SAFETY: By the type invariants, an `IoContext` reference only exists during an I/O
+        // callback on an open, registered device. VFIO excludes the last close and
+        // unregistration for its duration, so by the type invariants of `CallbackData` both
+        // slots hold valid data that nothing changes, and the open data is pinned.
+        let reg_data = unsafe { *self.data.reg_data.get() }
+            .expect("VFIO registration data is expected to be published.");
+        // SAFETY: By the same reasoning above, nothing changes the open data slot.
+        let open_data = unsafe { *self.data.open_data.get() }
+            .expect("VFIO OpenData is expected to be populated.");
+        // SAFETY: By the same reasoning above, the registration data is valid for this callback.
+        let reg_data = unsafe { reg_data.as_ref() };
+        // SAFETY: `open_data` came from `into_foreign()` in `open()`. By the same reasoning
+        // above, `close()` cannot pass it to `from_foreign()` during this callback.
+        let open_data = unsafe {
+            <Pin<KBox<T::OpenData<'static, 'static>>>>::borrow(open_data.as_ptr().cast())
+        };
+        (reg_data, open_data)
+    }
+}
+
+// SAFETY: VFIO uses the embedded class device's refcount to own the full allocation.
+unsafe impl<Raw, T: Operations> AlwaysRefCounted for DeviceBase<Raw, T> {
+    #[inline]
+    fn inc_ref(&self) {
+        // SAFETY: A shared reference keeps the initialized VFIO device alive.
+        unsafe { bindings::get_device(&raw mut (*self.as_raw_vfio()).device) };
+    }
+
+    #[inline]
+    unsafe fn dec_ref(obj: NonNull<Self>) {
+        // By the type invariants, `Raw` begins with its `vfio_device`, and `raw` is the first
+        // field of `Self`.
+        let vdev = obj.as_ptr().cast::<bindings::vfio_device>();
+        // SAFETY: The caller owns the VFIO reference being released.
+        unsafe { bindings::vfio_put_device(vdev) };
+    }
+}
+
+// SAFETY: VFIO serializes open/close transitions, and callback data is `Send + Sync`.
+unsafe impl<Raw, T: Operations> Send for DeviceBase<Raw, T> {}
+
+// SAFETY: Shared access only changes the embedded class device's reference count. I/O callbacks
+// share `Sync` data; VFIO excludes them from mutations of `open_data` during first open and
+// last close, and registration data follows the registration lifetime. Mutable C state is
+// managed by the VFIO core.
+unsafe impl<Raw, T: Operations> Sync for DeviceBase<Raw, T> {}
+
+/// Capability buffer supplied by VFIO for a region-info callback.
+#[repr(transparent)]
+pub struct InfoCap(Opaque<bindings::vfio_info_cap>);
+
+impl InfoCap {
+    /// Creates a reference to an [`InfoCap`] from a raw pointer.
+    ///
+    /// # Safety
+    ///
+    /// `ptr` must point to a `struct vfio_info_cap` that satisfies the VFIO core's invariants,
+    /// remains valid for `'a` and is not accessed in any other way for the duration of `'a`.
+    #[inline]
+    pub(crate) unsafe fn from_raw<'a>(ptr: *mut bindings::vfio_info_cap) -> &'a mut Self {
+        // SAFETY: `Self` is a transparent wrapper around `struct vfio_info_cap`. The caller
+        // guarantees that `ptr` is valid and exclusively accessible for `'a`.
+        unsafe { &mut *ptr.cast() }
+    }
+
+    /// Returns a raw pointer to the `struct vfio_info_cap`.
+    #[inline]
+    pub(crate) fn as_raw(&self) -> *mut bindings::vfio_info_cap {
+        self.0.get()
+    }
+}
-- 
2.43.7


