Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75435606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uX27IOS3
Received: by kanga.kvack.org (Postfix)
	id 7E40D6B05C0; Mon, 14 Dec 2026 20:25:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76D306B05C1; Mon, 14 Dec 2026 20:25:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5BFA46B05C2; Mon, 14 Dec 2026 20:25:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 06FEF6B05C0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:25:44 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0F45DA8EA1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:43 +0000 (UTC)
X-FDA: 85544475366.03.13B687A
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012071.outbound.protection.outlook.com [52.101.53.71])
	by imf11.hostedemail.com (Postfix) with ESMTP id E3A9140002
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:39 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=uX27IOS3;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf11.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.53.71 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797297940;
	b=18+B4DH6109LmX9MjoWYXl8DODExNXpTdoE+dA9l7BXBXUn/8mLc1cy1MhE1pjp0FMfGu5
	wGoPp9h2WDa0QVMPbNSwr1doIDwqlkC+HEZ+Q+XHN9gsC1oKmKhng6ypLqhHXmge+gGUqf
	Kf3v3P6VdbXkt9CuppDF719x/5xg+So=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297940;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0z5QhpeOiEYbCvAo6fAvy6A7T/HYTBnPSoFTvTLWWSo=;
	b=K3uydJci7ri2VntuhQl69JWroY7Of2F0p1I1VqxMhRAKv+PIl34MqRzyqHZMT5ONbES4EU
	PWR4O2JRfubilxKcyVijFJTdAbIt+i3etbzrEd4uYbpyDtrffBEtkFrgMRm1WQ2PAc8wMg
	JqbC/veL/00DBEA/ukzeBc458XYEKjI=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=uX27IOS3;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf11.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.53.71 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XHWsRKfi8KNhvLsAKnKufNu82uhtRVIm9xaXbSLMSogxz8LSvJ9kLNUGFD7op0eEWA/aNW96h5aPJR4NkMJVNA/rqry73ipdeMwN+DNvvS8oiQYDvKu3duCvxTObhBq/qhtsUUW9wBapOCR4TLhF1yM0EsSNGRj8R00j0ljpFU2DnZ5TuarCo7jbKYUY6fOBgD6QVNy/OI8juyXEErVFklJKp+fBSTx7n3sJaT+1+HHg+NOw/tW5i3BuYQKJeNIgW87qQze6qcpWiRaQHDsqHc7XMHTLv7lCW88AfQR/6FDpmqpUoav45kdl1fPSLEhlOXHvKE2yRFdhlzahoc79Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0z5QhpeOiEYbCvAo6fAvy6A7T/HYTBnPSoFTvTLWWSo=;
 b=nj6pCehAo+/v4DMsFtrbvEDB2STup+xhyOaCCfa/75xAy7T0gG1rEax+B7W48nMr1i4epB6pyT9VIDJ+ayQSm/+zcsAGSIy1ZOIh9/I3MRqL2abqKPgiu8O8b1OODK77fy0ZWwrbMZKpP3No2hEhrBD2DfJvIqklEdYMqlOKFAG04/g8FP8s0804p5Ywz78VSlaWlcsGj/37Ky8ZDcfz8Xv21NyknOX7oXlu7Z1WU+MPIvmf0/3R1/aEeCbxYIThrghPUdQCGP3iW1BimwBBVKS0v1zeANz8Ysj05yBouC/Bf8f2yqipWlu6QW1t/bGf/0U/L96YdOqJ4Yr/XNqHvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0z5QhpeOiEYbCvAo6fAvy6A7T/HYTBnPSoFTvTLWWSo=;
 b=uX27IOS3ssCYZOOy9ru90uSxolkdOVZaO75/blAAVx4ch0VKZPS4pysPDAwzVMvnWhCHDa9OwtpC3xiUWTLmeFzLXfMpmCHsKTTc1Xdd1UAphM/Lu8zEZkCov5VAds92yhXNUoOOSYlcVrrylvzvIY0VtIl9ghsTGFGnZ1GUBCmq66k+R1oLNm2jQ/DDl1l8pv0kter/LAM1PvX7CBgFlrswmbCSlvpFoXIyLeAIN9kfVd9wtEJ/N/B6/L97qf/ZpAgIjhQ6S3txgqYpF4eWyWjAdM+rrWm+INQ+qrgsnNUjI/6W80PF2NBYjunEFypUUbro/9YZ6rHuBVqxjy+KZw==
Received: from CH0PR03CA0435.namprd03.prod.outlook.com (2603:10b6:610:10e::9)
 by PH7PR12MB7939.namprd12.prod.outlook.com (2603:10b6:510:278::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 15 Dec
 2026 01:25:29 +0000
Received: from CH3PEPF0002457C.namprd04.prod.outlook.com
 (2603:10b6:610:10e:cafe::85) by CH0PR03CA0435.outlook.office365.com
 (2603:10b6:610:10e::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 01:25:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH3PEPF0002457C.mail.protection.outlook.com (10.167.252.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:25:29 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 17:25:11 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:25:09 -0800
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
Subject: [PATCH v7 6/8] rust: vfio: add PCI variant driver abstractions
Date: Mon, 14 Dec 2026 17:24:41 -0800
Message-ID: <20261215012447.2730289-7-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457C:EE_|PH7PR12MB7939:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a21b221-402b-4ea1-675c-08df5a4a4e1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|1800799024|376014|36860700016|82310400026|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102125427099003|261026140227099003|261102123227099003|261028144727099003|261102130727099003|261022105027099003|261021121427099003|261022113327099003|261022075727099003|261009223027099003|261021123027099003|6133799003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	kodcDqYu2ikjOyqJV4cC/1/xlzEPi679t/gm8KVcdRaG/v5Oa+V1L3qhWsSgNdvHrjKa/thFUbZv0nnYb0p3DGNc71hlcV8b7MsNOEczHrvV+sgrcRlsN78gcSN8cmwjLnqi22lKdIvaiyCy5XIOBk1rnqAsNVXRYaMhe8MQakgWitHAZXnMRsUWjJtrMBro5Xv0M2CYJCKWMdnknvQxhwx+KAB7OxGJ2c6U2CudvR6KTcYM+reniO3M6hMlwxy0JnkrfCOUKJmscMb2ZPn4/wdk4WaGXyY6DMBGfn6NrYi9dRhgrf7OOjxS2YoCqlNl1OeYvdSmMbbomy1tJ8AUszzRowDhv++p0sWQKiwzyGlU08kDt4PtI2XCfLsNK0kIyGXwVn0L9wfOEdnxikWY0oa7jWgqI1lH5tAijOG0d0hn8/g7I+iLmEC9dfRmaAvKQeTriyKL75JekGBlCFsLxNN4fpFG4MiCrP77Sva2y+TO2wboTMKOcfYA6I2AEYumTN5Xf66gr2vV3WyzvMjgxujUJpxWdgiBDkVvORr+C7MJ/4rktAEpd96N3OFIkD+bqPFDbpChHm9QFnuQm9SdWhC6gLAzmyneYUrnAeC/E1oolzlsvT7xxxNITg2n18OTIh2LKKeYemOn6dleuzTHitsLZfKp267Y5dg4J8BMez4dW011ToDrwlR6Zp0H5dYmNQ/OK/s/qttS0RF7ELq5IQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(1800799024)(376014)(36860700016)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102125427099003)(261026140227099003)(261102123227099003)(261028144727099003)(261102130727099003)(261022105027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261009223027099003)(261021123027099003)(6133799003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OFqLhi/Jn7XZdVXWRdNCprjFNkus0X5SC64aYm5TP9LZXUTOL3zEvVG90yG/tg7KepCDAIL2YHY1f7pQrHpbelQ5C9ySby9EydBNTi3cvuWLFdY1J4EXAnGeVoEAnBRkHxi5SC7TrKgZ29tJioDe5jY6h2X2CGKiQllDbn4CuvDZXXc8mmvtgJdrV49cD61588uL6RK6qNm/0VED53JATVdNOVLB7gpZrJMIujdh3lPof2LxTWapzhK2z2OECvSzjO/1GOW7lgd7cecIPGCACixARz0NapBVlEwa94ukFTKsL6H3C5m6BfHPtMihXOjcEI4rq+DasBn0V7AaArfOzPtEUNbulHOTu/BkRVIRDPcnt9g/kyAco2omMqo8VNr/o8B/SyyxZbG0wOVLQ2dX0h0FJmhVBMscitycnp0aK86/DG7RKXtOf9ZGGmDF1xUS
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:25:29.3292
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a21b221-402b-4ea1-675c-08df5a4a4e1a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF0002457C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7939
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E3A9140002
X-Stat-Signature: 9kaducemcndyjio8o56jc86u8y1zkon9
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797297939-799579
X-HE-Meta: U2FsdGVkX1/rWCfEivvlweWxFCVdn+VJ+gxF3AxVApLm2/PXKxCR8y0vIYxiZghKJOIbCZ3RLcijeio8rqeJ8xFEajZfcUC0MCzXw8SjqlqqddVrkJMpYp7WFznKl+TzyeKdHllr8n0Eth2hfzFq6LbzxrwzxqClXygn6c8zgGNoiGZe07ORApIExncOUIDsurr056J3htK02G18jGpoIrDRoJqyqsSs0K5ea73b/09/YPqJwfw8dSo7i0tXxNl+VPxIHhCFIWNYrKM1MMRmsbncsgR5J/E+5yHkHxBpwWQqfRb6jIekZy/j8NYPj3kXTW595fXN2m4VqFFaQil+hYE6wsvjsBk2Jx/Q6M3iMGwqOaLCvKq+YkPQpWDvZb2qxjNKcnLH8IiTI9KvRND7K0fh0A8hLhsnsjY/wSG2JQxwZNm5+VCZ84cC2FszZVmvIn2mWFRngHyDCEFRkaZsugFG4MFNlYUME4mJJLtYaO/OmcZd0A2d0SPQPyc+kGv56Dan+HGeByKAOPBq4J9JrX85FEGp5qKyqyFvFqxxBfnD+IFwSezGpKOYlInizp7QHXbVYxBY/8zOn9hsYds+i0aWnlA3yU8amCxuCuMcdk11Krvc7N+QbgYxcaiyR7JQz4F/+AVUYCKHjb9Az7zxLuzb42z9Ip9+UULN3/2kVxCFoIVa8UkJhJuqgUH5JJOJECZ2wYquQLNVoWc3VKY9nV7675kwdRp2EWtkNQqdtrjP3WZIrLbU6I2Juv8m0+PyUpc7kyiyPK6ZK7xHLG7Iu1NgTPIZ3IGpaZ4W2/hoKHUo+n8u1Rs9kTSdvjH8pOXUZYjPj9goI5EnSjDc5g96G5vSamLa/tZegkm1PRyCPH+QpvV5iVN5a9Fvoktzzgd2tzIDIDBWBo4Sn9YAvlOJHg7b0dDJOB5NHmwcRX73AAClzVbQ7p4HCV+fh6ym8IyntVA7/7A5++ElqewjpJp
 gsxneSpK
 MzpTMciHJ21GyBxkhyfaw+W7fLNxjDqIRNcQ8qvuU/RDEk1nAFmscf98NlRaJyepCCDCXoqieUsNkzt+BFsYRtEPpx2enBg6Klhf83Rn/zBBOzvehjTeh05oT2YZBRSzpMB1jxmyz/BHiQOgL2rMwDLvKln3JgfYb066Vhs3XYryxZsLKtmes2G05YETzuL3D+BRqKt7MRpwMYtaM1+fesbqMfMfg89EGzN0iDqdv1QW4kdcsyKQi5IUWFRQojWjuMRcWfBpx5J7DAk0ARPJ3gq4/hoWCHlOnkK0KA/tebW48tgOTKALQP8aL00tcMNdWm+rehSlUEecSvN8vNQTdipzRF4kMcri5zDFQ2s1ufCW1EWn76wd5z7pIab+EtriFePkk9Lv9h+KGJ9LgaSp9m3MRlPKuvwxLMfHr+XWe04jenkVwq7nj1R6E1Mdpkserl1NtuSQgTDDnx0vPEtxPkKm6J0IPQ8zLXEGcwfUL/gYDOV6sJZl9bdT9aTq8caKP9xo5QXQqmoIVssSTgQ5MMFdgF555uAYN8+SfiJlvviuLHH0VET7x3NMw06uw47Hn/Vp8kXwXHPNcDRzLNHb4nyxHhtnQmBex3fvEhuCUsHN+neNl8XaY2Yzq3x0PMgb8iivQnzMoLL/F4FWY4qSrY0yE9tDxTqaIBmynGK2aR2ehElto9kuqjhYnbsuehm5r+nJlOsF2qgW2b0bU23fPLjjMj37tv2eDKt+ZZr+32jKldAdX+C2GVnVlpI6HwyH/SOfJ3Ru2JLMZDbiVunrH3pVP+lmb62c3HXIDJJ5QKYmRRardZhbqGuj/84dSWDVAi+mTknszU/H5UrtSikzsctXx8hS9jRTVehsCDAjvNR/LU7e8nN/ZH5dRxeudck/id9WVydknjUdEfj4v+fZ+ze81pdrU06MZLayGoWtMZfCOUjaal+dkYJQb0+weCF0BIWX7BOj1Z92ctlOPBU4gmxoC1Q==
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
Acked-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 MAINTAINERS                     |   1 +
 drivers/vfio/pci/Kconfig        |  10 +
 rust/bindings/bindings_helper.h |   1 +
 rust/bindings/lib.rs            |  78 +++
 rust/helpers/helpers.c          |   1 +
 rust/helpers/pm_runtime.c       |  17 +
 rust/kernel/vfio.rs             |  17 +-
 rust/kernel/vfio/pci.rs         | 890 ++++++++++++++++++++++++++++++++
 8 files changed, 1011 insertions(+), 4 deletions(-)
 create mode 100644 rust/helpers/pm_runtime.c
 create mode 100644 rust/kernel/vfio/pci.rs

diff --git a/MAINTAINERS b/MAINTAINERS
index 0bb66f8b92632..8fe8d88654a7e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29375,6 +29375,7 @@ F:	include/linux/vfio_pci_core.h
 F:	include/uapi/linux/vfio.h
 F:	rust/helpers/vfio.c
 F:	rust/kernel/vfio.rs
+F:	rust/kernel/vfio/
 F:	tools/testing/selftests/vfio/
 
 VFIO FSL-MC DRIVER
diff --git a/drivers/vfio/pci/Kconfig b/drivers/vfio/pci/Kconfig
index 296bf01e185ec..e108804524e32 100644
--- a/drivers/vfio/pci/Kconfig
+++ b/drivers/vfio/pci/Kconfig
@@ -7,6 +7,16 @@ config VFIO_PCI_CORE
 	select VFIO_VIRQFD
 	select IRQ_BYPASS_MANAGER
 
+config RUST_VFIO_PCI_ABSTRACTIONS
+	bool "Rust VFIO PCI abstractions"
+	depends on RUST_VFIO_ABSTRACTIONS && VFIO_PCI_CORE=y
+	help
+	  This enables the Rust abstractions for writing VFIO PCI variant
+	  drivers using the VFIO PCI core API. Say Y here if you want to
+	  build such a driver, even as a module.
+
+	  If you don't know what to do here, say N.
+
 config VFIO_PCI_INTX
 	def_bool y if !S390
 	depends on VFIO_PCI_CORE
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index a5781bc1ea85f..06bc8508064d8 100644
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
index f95295f1b4ab9..d4a8d27f7bed6 100644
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
index 520df156283cc..04436befb5aff 100644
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
index 0000000000000..35edb5e006912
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
index 1744bca3f70c5..ca83a6a56cd38 100644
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
index 0000000000000..af9f6a3d48d8b
--- /dev/null
+++ b/rust/kernel/vfio/pci.rs
@@ -0,0 +1,890 @@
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
+    /// If initialization succeeds, the `Registration` must remain in the bus device private data of
+    /// the driver bound to `pdev` and be dropped with that lock held, during unbind or probe
+    /// failure. It must not be leaked.
+    pub unsafe fn new<'core, E, I>(
+        pdev: &'a pci::Device<device::Core<'core>>,
+        reg_data: I,
+    ) -> impl PinInit<Self, Error> + use<'a, 'core, E, I, T>
+    where
+        I: PinInit<T::RegistrationData<'a>, E>,
+        Error: From<E>,
+    {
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


