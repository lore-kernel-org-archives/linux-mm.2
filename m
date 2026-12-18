Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68059606A337
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D0JpCJ5+
Received: by kanga.kvack.org (Postfix)
	id 50E456B0606; Fri, 18 Dec 2026 13:02:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BEDF6B0608; Fri, 18 Dec 2026 13:02:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 339226B0609; Fri, 18 Dec 2026 13:02:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 033406B0606
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:02:40 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6C0F91A0187
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:02:40 +0000 (UTC)
X-FDA: 85557874080.22.291BC97
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012005.outbound.protection.outlook.com [40.93.195.5])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1A5822001F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:02:36 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=D0JpCJ5+;
	spf=pass (imf03.hostedemail.com: domain of xinmengs@nvidia.com designates 40.93.195.5 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797616957;
	b=3eav7uDSRMd+LWPYJr1R2X2NvHQHtbLXj3FzLa6rjPtZKDwOVTviLVfMWGe/lvdg6TSafX
	98cXrUuGZOtVFe6R8dRwZot8Q38avzJPA1YvvDPR4fE33kP1WJH8ifl64Fe1X5HNe+j3+7
	bVTFT9Eku3oHS9KdhHGpjs0DrD4YRgU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797616957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=pOdYDeD8ZmFCgIn5cnQa9Rfk5OgZsFGOWFwJ6lZpABs=;
	b=HFWXKYxs8JpNIKpjIqt3XMpwWQnkmiiXzKyS261p6I46i/PCTSgoCRYaKlEm1tjAJ2l23J
	i9DetuxEOd5vrwogHqnOM9MhakXZp1kr5HvFzy8L0Vs3JnfqhM/nIQHrY9cm+bVl+8irE+
	fdk40NnkMoNHIrX3Bg90meAXfu8s3sI=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=D0JpCJ5+;
	spf=pass (imf03.hostedemail.com: domain of xinmengs@nvidia.com designates 40.93.195.5 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LmSmgOploJ6MLOv3Qce7NKZdwJY1Bd7m97DUlEQJ3ro4osHfCLr2m3LyTB5+ygYp37GEoh+szjJun10zCVt2varJp29swJl7bgz+s5R6YZYxCEoZHV5lSQu0DHSMt9Sg4UhZ7CaRn3JMXu+RAHS51QOW9LsWk16GGnZzx8DGfAYtE7XPBiwEnZOXMLNSRnfK4/YB7EuLaOkfYW6vw70jU6XjD8DOnD0kKIGFdd2pVk3ZrZYlGtp0GSDrdLD32vC0SGcKDUEo3m1Y9yC7Jw2XDmqqEMpePF/PNS5KEUEX+TyKsoxXgFaNbBHGsxeTRe54Yl5DFlsWTflfRBxAq6HCgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pOdYDeD8ZmFCgIn5cnQa9Rfk5OgZsFGOWFwJ6lZpABs=;
 b=rqeJE3RBe9iV3+iy+v/6hqQ/bwr/BENflIlDddrnpQA5WDuiLT0sTA1jMyt5TVuEOxFGBjzcx06Jybtg+cuZZqX4oOoe2FzPbwrE5TkeOTF4LwupmyiN1ZI1Si3Ce3mvh9hHOiLTDBOnajS9YSMFV5tL9RS08GCRITRE3sVmkHJxkuBQ/Oq3xUEax01ian4XtiZsQVXZkf5C/xQLE8BVnp+LFyH9sz/LN0izOXYsBa6vPIsU32l0htg+l7UG83gwICw0oiR5JNLjVVuqu71MotARCfLTXR29XhT6Lv1k5oM+1phi2dKIWE3YHP7w4aw76wtk4Mh1CHfhdGB0usIIRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pOdYDeD8ZmFCgIn5cnQa9Rfk5OgZsFGOWFwJ6lZpABs=;
 b=D0JpCJ5+6ksQMHf5XKUp0C3xd5GVW7CWZ6b/Sk25i6QB1t6UD7I1tFXzqX402+iN1dyxlDFq3U/FE2DgCzsiF/opiHK78xjGA9D6z88iZCpxbHd0qLjBKx4ye37E7prI0y1NbxqE87alAaaHUf+YS4nFFCWUpfpzn8YLT7lZ7ggN1OFBz+35F50T+kYS/DsCkeLOrONNb7+ZCm5Otp9Za6IqEk4kodjkaJ25TkG+dEAI+bJNVzXacX1GWU6ijE4kX4e3k4tE+1fcTVAPgeSoI6ixg/oLYID73UM0/B5XdwrvbvK5FfFeI9CpxOvMNfF0bUaj4vEk9rgSebRwow0wCQ==
Received: from CH5P221CA0004.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::20)
 by CY8PR12MB7587.namprd12.prod.outlook.com (2603:10b6:930:9a::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 18:02:31 +0000
Received: from MN7PEPF0000014C.namprd04.prod.outlook.com
 (2603:10b6:610:1f2:cafe::1d) by CH5P221CA0004.outlook.office365.com
 (2603:10b6:610:1f2::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:02:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 MN7PEPF0000014C.mail.protection.outlook.com (10.167.254.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:02:31 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 10:01:56 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:01:53 -0800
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
Subject: [PATCH v6 0/4] vfio/nova-vgpu: add the NVIDIA VFIO variant driver
Date: Fri, 18 Dec 2026 10:01:31 -0800
Message-ID: <20261218180138.3970518-1-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014C:EE_|CY8PR12MB7587:EE_
X-MS-Office365-Filtering-Correlation-Id: eee5b15d-0077-4e86-3f7d-08df5d311605
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|7416014|36860700016|23010399003|11063799006|56012099006|6133799003|3023799007|18002099003|261009221727099003|260925022911599003|260925021311599003|261009223027099003|261102123227099003|260925021911599003|261022115727099003|261026130827099003|261026121527099003|261021130227099003|261009221227099003|261026140227099003|261009220027099003|261022105027099003|261009223327099003|261021121427099003|261021123027099003|261022075727099003|261021135927099003|261022113327099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	NSaQXTuSV8dqmr9N6ytmA3ebjlE4WOu8RDtC4cQksXOPsh4VSqMrkyd4BGCnQT0PM0cNRtMf9EffIYnQ1+lUhu8CEWkN8G82nOvuSi8RhkoIa1QWWCBH9MltlzPWDKiq0bYBOJ62zUceeT0ZWg93GBNgXl/t/tncgVMoSpurV1e9iEBVrdQ+SifR0cwgztb6PisV8lJiX49F4KwwmmqhlR9nEQecaCmGl2QYo4GfVAg7D6lWTNXPHJE5tpIzkvlOFpq47gk7HnppdsQGtqs1BQteqypcVTRxbPyU30wznBgeHFNmTuy6c/4cmZCBJBc51VTczZ8Dat6Ou0ow17HaA5CfosqezunqHZb/Fr2b+KUipOA/9PfDg47CegfZScdcI0+nfjVwOoYa5YKsxwIrBVS/9vf35OxqIW62uVXSsZ5nS9fzgfEFkAIKdnIxfsJNPgLxmGsxXGYRFsfSkgptzzr6xx11hBydphxyTsyeqFhRjSWMRIa472Lr029yzFBBIr3ZUs6OVbSYocq8uOxSYEJfzfl4EJAVizWz+GDBnRGRSaNURBE5Ep8ZO9uAcvWDTv3oZE4MmZavowHexAtEJZAUGET3FWsNdZmvgEyUAdGQT6iMQXWgPOiz/zkKYO9ipd4oSggVG4IxIxfsrcWZzFzqWLI7cUVr49t168bn/BrkppvfFRMfZWoAV4YcrfKwHVJtyGUFvpcFaOWIpKu9xw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(7416014)(36860700016)(23010399003)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(261009221727099003)(260925022911599003)(260925021311599003)(261009223027099003)(261102123227099003)(260925021911599003)(261022115727099003)(261026130827099003)(261026121527099003)(261021130227099003)(261009221227099003)(261026140227099003)(261009220027099003)(261022105027099003)(261009223327099003)(261021121427099003)(261021123027099003)(261022075727099003)(261021135927099003)(261022113327099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/iUQDs0BPO4vDEPpcKIu938G59OGx7MW4mOCWDk8JeWEniq+tdP4bV2/o7OtUzv8hYcq8jfBZdqvLGuC4JNXeDtbRUz5aprptELyo5s0QTpyhGNgYikyEvDtbgmrw5T7Fo+EcCQCACKC/AssMWek3g5hsk33RS9PCouPgM4mCwLB6TlHoi4mRvCV1nJ86w/ZzrgPgO0yW/Pw190gRgxqUk4I8Fb80XWf3MlTIf453yTu95y6oCag6Q/u7hNVYtAt/4pYYH0hUfh/wtJjhZyZksg4/Al8mHvEdVt8Qrr0ACvJCJCKPNpRazyEA5NtYcOc8l50wdp5/fnybXCs7dFeSvYScxD8WZI8nR9+vK6/xNSpDY8FgphAdHj4sCH+A9kUbB75Xke0mJEFID2E40BmjlAiXkw/d0wbKQxLusVbwa6ZaCTmX0UywS4EtP9J+x0R
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:02:31.2725
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eee5b15d-0077-4e86-3f7d-08df5d311605
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF0000014C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7587
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1A5822001F
X-Stat-Signature: yg9annu85qmea6197syrs84rbh3kgnwh
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797616956-768833
X-HE-Meta: U2FsdGVkX1/z5VleifJD1pL5ZMGn8CIf1HctpxYr2t3BVBOJ7MjSplxapDrk7fcc1VEeDydLFTePw0BY2v2F9L58ES8/D3PGTJ0erQAHIPwWp3mRV9CGiBm7qXlsYqf80eQrVsOpf3v9/R9ZNvKn12eRq5G81e/V0N/WYPw8mMRh4n8tR1GHVIRD4f0m9jm6dn9qIPBGEiTPTUWbEn1AwEKJXFC6oc8qsf9GPmhgXuL4Qz3Kkb+XVyEIQU8KLoSWCJmxGpSZLrAT5Ohi7vCR1uGGvV/IRD4h1LXehrIsB+3kl1TddWKudHkdBdKtN52BtAbnUA4AOdc3GFik5b7WNe+lfuJbZ8IV+gp3tfdaNkE+A+Q/pMerWKD+ozmArWnnaoSnz26JwL80e2nLtrJ6wwtgafWcp3AWYe114JsZ2alblhbhusQLrVrgLQ7bjX79huc3DYRFRNh8iBXDCHK9ODXW8bDrxd/eJnnDNYF1Bf93wQQEqcraIGGSBZdlgDG4ls9zqBkXka0Sx5M+znGPfgHatAyrow/jmNa1Xe1GndDR24ZgZAVvH3twlL5LCPXpBjvfnrppot51sjXVl8+fcibzuDde8SJL3B6PxFWT2pwvtfzXXpi7vYiyiwDCXDuz55ggwnB3DiNMDq1UTX3R4sxt06IMVLvixd4n20/KyfJgnAn9nchi5HjYv5jtUgvm+Mdf8cKlVkX3ckwkNWkcBvMcqbNqC9Hz/SjsGVkeUUr7ZX2a2JmBKfZBk5ZWv6Rrklkif/Ia1w6OHc6h9XvGHTppoYvXua1mHKxwURdRJxZKNin4ZqiXi7Cn4MyRJupC7AStfZ2FaRMnTVTt2bs/5Pzg5EGDDe7DiEIo4oxFFhPnm07Dt+kB5kkFYt7iy4ZQyRgWCUbhtOPOCT5lqO+C93tFamZ7e1fNCUBapjtGOZs+f1SWEQjVrImM5N2mfBbm/hI/XMseBr9G1FWKGX+
 NxUXNisJ
 yheY8Bk9BCgaJsfxp4gnxQPYfBkqk0UVA6Puu67Zv7HyLtuYfmnWERL06PnBiYmOhAA7DpGP/k5+3deNRXbaay885oc7AfCWCUCGSF5twdzfIWWBRSiHHfj76v7J7Euiy+BIZ+gHwEUjGz6oTnwe2WpZgCS0iZGPvBgayFEm50531B8vD/hGX/yvF/OoUHA0GfVDFwPzw0bcn7J109fmDKdmCXt4t3XWX745/86BqO9rmuPur/LHnb2KMHu6jPyxMi+7ot7CIwaL+qohKa3Jc7YkWZruhcuX1rDxajeVg1vik6WkJlykH+p+1of4O4DpkgpJyMb3KZG+JImPEXrIgS2NeDwKbz4fJ83JKGCWad2MC0vmrO61vORgXNiVvKC9xlNWxeS4oKPjO0nAj4qOii4gVu2BxXpYH9aPjTZ14qpd64x8efHsN4HDwHl6l9OxhI2L4b+hpWw2FydfV61rDY2nL2+HUUZ1zmK9+qJOEm1IHa/COBgqwli4reAvzYqm+7JZzWIsEyb53BkRCAfdMg9lORIkZC+rAlEnYgXU5FgQqiPcJAoRG5x73szuwxXIfwzoXawfzE+Qd+mAlpQ4yVhPNWj04NTrpewb6v7bWAu84v3GtON3OA0D34HekaLodPktDK2ka4c6wnWPqJS+rm0gUU/ANo5rDcyBC0xBU9GjETXIT9Mu87BFQJopH7Uv0O9b/fZZdPglJPFgQJEUp415K2esIzY5Fk2J7Lfu7ErpoO2pFbY7n1E6VBWAOak9KrZ2FCnJ1M6NkCzQXV9dWvrDWPk239iMIwg99kVcLolBnOOQjduJm8oIUr3we5vkdM6xYoy1JHNQj0sWSAHTcwDgJDzwm1++pcmr4etun8E4VESdHXJhQf8Q3rQoe0pkRdlVTC1LVNnqZxg4lKWd0Zih7KiCjk9s1OoPlu0LpfVh7SnYKRpv7Mebrbg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v6 of the NVIDIA VFIO variant driver. It absorbs the two
unapplied patches (7 and 8) of the Rust VFIO PCI abstractions v7 [1],
with review comments addressed.

This series is based on drm-rust-next [2] and depends on:

* v8 of the vGPU manager series [3],
* the Rust VFIO PCI abstractions [1] and the driver_override opt-in [4]
  in driver-core-next, and
* the BAR length callback of the VFIO PCI core [5] in vfio next.

An integration branch with this series and all of its dependencies is
at [6].

Changes since v5 [7] and since v7 of the abstractions [1]:

* Drop pci::Device::from_raw() and get the PCI device from the parent
  device of the VFIO device instead (Danilo).
* Rename StandardBarIndex::as_u32() to into_u32() (Danilo).
* Rebase the PF API onto v8 of the vGPU manager series [3].
* Refuse to enable VFs when the PF booted without vGPU mode, and make
  the PF API data a plain struct (Sashiko).
* Use the BAR length callback [5] for the framebuffer BAR size and drop
  the driver's own limits and ioeventfd check (Alex).
* Depend on RUST_VFIO_PCI_ABSTRACTIONS (Alex, Danilo), rename the
  driver source to main.rs and opt in to driver_override (Alex).
* Document the guest device ID and the scope of reset_prepare() (Alex).
* Log a failed vGPU reset instead of returning the error (Sashiko).

[1] https://lore.kernel.org/all/20261215012447.2730289-1-xinmengs@nvidia.com/
[2] https://gitlab.freedesktop.org/drm/rust/kernel/-/tree/drm-rust-next
[3] https://lore.kernel.org/all/cover.1797530386.git.alkumar@nvidia.com/
[4] https://lore.kernel.org/all/20261206193147.618146-1-dakr@kernel.org/
[5] https://lore.kernel.org/all/20261211165300.3649359-1-xinmengs@nvidia.com/
[6] https://github.com/xinmengsong/linux/tree/nova-vgpu-vfio-v6-integration
[7] https://lore.kernel.org/all/20261204144900.286240-1-xinmengs@nvidia.com/

Danilo Krummrich (1):
  vfio/nova-vgpu: add the Rust VFIO variant driver

Simon Song (2):
  rust: pci: add StandardBarIndex
  rust: vfio: pci: add Operations::bar_len()

Zhi Wang (1):
  gpu: nova-core: publish typed SR-IOV PF APIs

 drivers/gpu/Makefile                   |  15 +-
 drivers/gpu/nova-core/driver.rs        |  38 ++-
 drivers/gpu/nova-core/nova_core.rs     |   3 +-
 drivers/gpu/nova-core/vgpu.rs          |   1 -
 drivers/gpu/nova-core/vgpu/vgpu_api.rs |  83 ++++-
 drivers/vfio/pci/Kconfig               |   2 +
 drivers/vfio/pci/Makefile              |   2 +
 drivers/vfio/pci/nova-vgpu/Kconfig     |  20 ++
 drivers/vfio/pci/nova-vgpu/Makefile    |   3 +
 drivers/vfio/pci/nova-vgpu/main.rs     | 423 +++++++++++++++++++++++++
 rust/kernel/pci.rs                     |   3 +-
 rust/kernel/pci/io.rs                  |  29 ++
 rust/kernel/vfio.rs                    |  19 +-
 rust/kernel/vfio/pci.rs                |  92 +++++-
 14 files changed, 712 insertions(+), 21 deletions(-)
 create mode 100644 drivers/vfio/pci/nova-vgpu/Kconfig
 create mode 100644 drivers/vfio/pci/nova-vgpu/Makefile
 create mode 100644 drivers/vfio/pci/nova-vgpu/main.rs


base-commit: 82eec08ca036053c2d28562a47a2dd51fa8d0720
prerequisite-patch-id: 1fb2d8fe9108da7d816418ba4f8f288122703a99
prerequisite-patch-id: 11aeed54984e12b4f432d7bb6a80e232b1ca5595
prerequisite-patch-id: a02187ce0e262fc5883ae19655c00dc277ea1e3d
prerequisite-patch-id: 9abca61816aebe87f81632ce040d779f8d459ba7
prerequisite-patch-id: 2464482b10d625f00781874da1a5629ba987ae16
prerequisite-patch-id: 3976516c5fb7f67f87b3ad26ac751e435c89eca1
prerequisite-patch-id: 4ce45428f16629c0a379f71323d43080e8c6be0f
prerequisite-patch-id: fe0e0212ef6d58d8285a015be829ea5a42aeaf66
prerequisite-patch-id: d36a007f583c3b0a42f25b8edf56bf35a77189db
prerequisite-patch-id: 33ff2c05873bc99c0e5cd8fa39f338910ea0f62b
prerequisite-patch-id: 4006723c0ca374d7908dc6b7524b7c1539d67b32
prerequisite-patch-id: bbebf3d1a59b63b6af6956481a00ee3b45e8ca61
prerequisite-patch-id: 7432a21c5699abd303c208a60639079102574ad5
prerequisite-patch-id: a334cc2342ef04a21321a0789618e6374f5e63fc
prerequisite-patch-id: e328bebec98dbda820810571c136bbda97850cf6
prerequisite-patch-id: 608360ba8d505f31db077de0bfaeead0adadbceb
prerequisite-patch-id: 0e2c730e835da86d9686115605850c477d7c1112
prerequisite-patch-id: f5a5a3fed710b57b5e663f60e2663108373bf0d8
prerequisite-patch-id: 1ebb0db4d9bf62ab644d31d1a14532b4b4a244d0
prerequisite-patch-id: 3df90df73767fe74dd9ddc3f6ce02cc73386b1eb
prerequisite-patch-id: a20de7990cb5c6b669343867acdd084376c1daa2
prerequisite-patch-id: 6511a47e1035d6082e13b6b9c97f66edfed2421c
prerequisite-patch-id: 274d0f2ed2d206b1a42aa5df743eaaa322c0d209
prerequisite-patch-id: 69f584c7b115853f128d76310ee5e38f633ad17b
prerequisite-patch-id: 73b530951e98376ae58c6913d06d9858d7852fc8
prerequisite-patch-id: a7a9f5b7667930efb8615a3c04b396f031cc5e9c
prerequisite-patch-id: e0833ce80177c8cca6d7d7174268a024776a0f84
prerequisite-patch-id: 083dc7681f52db78bd5fb06acc3c9e4164c41798
prerequisite-patch-id: 80d5465a5b0f5f8dc50bb058cebab17453479315
prerequisite-patch-id: 55cd966b891a2a847d9154b797b0c800beb52fee
prerequisite-patch-id: eede527a324250fbfbac828e9e32d62f1c4a054f
prerequisite-patch-id: c562d4a9a968509c26c318548afe7ac5851b062c
prerequisite-patch-id: a7ccb754903d87b514004dd40e32a3440531c82f
prerequisite-patch-id: 8d788908f0d05330985f25c69057fc3fd2a84719
prerequisite-patch-id: 999f8cdfaba87a1503651e924c62b46e927d64bd
prerequisite-patch-id: e920b1feaefb211a4c55b12d5806f374256073b5
prerequisite-patch-id: b5f3f6c6b0305c4ec420675a1d63bbc2e01fc025
prerequisite-patch-id: f9f3af726b5c132a3df690e4aaf230d5f17567fa
prerequisite-patch-id: 360efdb98a400f9bb8469dacafd2343e169619d7
prerequisite-patch-id: a3ffa430249ad2cb587caa062e4c2778c34ed240
prerequisite-patch-id: ced3e8e442591086917344ef943ae0f6d0224d97
prerequisite-patch-id: 80af37e09e6ca27caab9c552b2390404eede2ebc
prerequisite-patch-id: 90e7a9dc15fca1e7ae80d3f5f90982117b5b501c
prerequisite-patch-id: 725a2029fb0ca32059de9a37d7ba45716415236b
prerequisite-patch-id: 3eb1e8157177e97a693d7bd66d043acf932e88af
prerequisite-patch-id: 122da9f29a225609fb791bca4b35c7790eea71a9
prerequisite-patch-id: 73f438d336f95876fa83d1d27e4eb3775d46f804
prerequisite-patch-id: 069902c545fa98356b8d9a2f23a6575f2771c64f
prerequisite-patch-id: af49528fa1b17a793b113f61a6b43278487baa0a
prerequisite-patch-id: 7ad381f3aeaaf44d5d9347c40364bdb3c2964c90
prerequisite-patch-id: d4eabf36963f865975293d9326829004b98729e1
prerequisite-patch-id: 66093616f420527e2418b4214d0c5a14d4a60011
prerequisite-patch-id: 6abac2c47773885dfb4994b677fb28ef9f01b063
prerequisite-patch-id: 5f27419b39f4d34d2c0abb990058ce1cb70ca65e
prerequisite-patch-id: e5d4407b295817aa64be5de87ec299be6f9be04d
prerequisite-patch-id: d97f272cac153a74cad5ee346394f47e8a462802
prerequisite-patch-id: 8244615cdf196d81bd134600332d25687391d6f7
prerequisite-patch-id: 070f50e5639ed76e3b13dd6b2033dfe87aa46f45
prerequisite-patch-id: 96670bce1009ebae9b809b15d541500f2517df85
prerequisite-patch-id: fb9096ad4eb9fd4dc71d8fb7a5c95fccb941b2b7
prerequisite-patch-id: 86b49cf9bc231af2e877c1a1fcfe435d032edb6b
prerequisite-patch-id: 640fd97f8c070cc97dbe3e39700a83244e293d90
prerequisite-patch-id: ca7d961e12a16c9223a01ef961eb2cd7a8932978
prerequisite-patch-id: fb9f7c78ffd75e0fd70401ebf731573398ea2204
prerequisite-patch-id: e266b8c7cc89d9abe103e0e89c3b7042f83b0a53
prerequisite-patch-id: f2b3e9fd0175101c0c91e52ae8029e3ae49bafee
prerequisite-patch-id: 31009c4e3a2e76ca9a4668b9b482fdad935064f8
prerequisite-patch-id: 08b4a541bc2a9cd0dc0e759eed9605516c309ef7
prerequisite-patch-id: 8b4abe7a2b4259a2f501bb35f3f8806478d4d493
prerequisite-patch-id: 3e8e47f64a1c213901ddb89a48d0d24ebd88f9ae
prerequisite-patch-id: 54ba3c9bf70bbf82261c87a44113a79fabc0d593
prerequisite-patch-id: 35094e8dce6326b76dd43d54aef361ba58a32023
prerequisite-patch-id: 916e4a34c21772e5efc938712bd46ecc7ea2f8bf
prerequisite-patch-id: 2d5795f941cae1d4f2c1decfde08565ad95c67a9
prerequisite-patch-id: 8af50393bd11beba051c386e675f34a960daf31f
-- 
2.43.7


