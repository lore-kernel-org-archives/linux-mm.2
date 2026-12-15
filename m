Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7868606A327
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gmNdghI/
Received: by kanga.kvack.org (Postfix)
	id 76E666B05BF; Mon, 14 Dec 2026 20:25:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71E296B05C0; Mon, 14 Dec 2026 20:25:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5BF176B05C1; Mon, 14 Dec 2026 20:25:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BB69E6B05BF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:25:41 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3E84A14028E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:41 +0000 (UTC)
X-FDA: 85544475282.23.95BBA2F
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012004.outbound.protection.outlook.com [52.101.53.4])
	by imf18.hostedemail.com (Postfix) with ESMTP id 25D3F1C000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:37 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="gmNdghI/";
	spf=pass (imf18.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.53.4 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797297938;
	b=utd/xgH3rMpoBQv/JhsO9skpPX/Wi8JEm5f2ezqeOj5PN4fALa3jmp0DCZivQuk6PXdRsk
	6ALy8qWVbRJBF7DrVUmW6ac6qgtnickZQlVrJ7D1VgDdwhtBtErgSRdUwU0OffAp/itWn3
	EZhRxDWtODJDpA9UOehtL6lXwmtV+qE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297938;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jLR7qSPxTd+afqPsiPrscoff0J1nzKBbW+gkdkUAwv0=;
	b=w45TobcbsLF5w2FEMdhMUJJ2MSOSaCNz7fMgyC4i5a4UM66mcxmYaSt795/HumEtztNnZB
	2Xs+9Ve1Rz7+0jYBZLXkTV1cqL4NuTfN73MAdL7M199b6wu+p1aTTDgYt4fq+WFcVo1H3C
	qScXn4c587f7ChxGk6kpqBRYLag8qGk=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="gmNdghI/";
	spf=pass (imf18.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.53.4 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nGmvneI6RyPdMFmO3C2S2q/xAy5uWe5cfBDLFeaeWUjr7yRiU1byNNqHb2psZQwQHjHJiY8NaGqVOm53mJaXlC1RVgFqAQoDObo7yqkUp/FYGnDExKGpEd1WL6+7ERccBrttaCKnIcsMeK1/302ofVMfrZ4HizHCnArki3a8LOnmzJVgE8Ad9YgxXZaJWON0xUPhyAf680emROXqcoN8dhUApHtPQdJN3MNJBtUHEQwEN3G/X2NYJviVVnTyU/hJZRsAmFdeEikyn2aROWNv5w4oKA+jrRKSg4GaM2YHMFnh4ayubEExDzJ3KgQSC8jwiBMANIQCsuIYYKWEZBC06Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jLR7qSPxTd+afqPsiPrscoff0J1nzKBbW+gkdkUAwv0=;
 b=Mfay+RpWXRLMqAuWNhYzfLA3hJAeYG4pE9FXwari4k8RcLg4dxHWvnbVq9079UtqfR54FPA11t7Y8FQ4SxqR/1KFeWPdlbFBTIN7Us1foVgQWc2r1+Y7SERCwjZwg8YoFvjnJP9UjYV9SAOzlqEdNqk4YGkqcWmwNpNYzBudbs4ePXTsa3Xscub0NbQcjrIYh3/0lCzzP7qe36karU7Y5b8BCwb+/gtg86y+l6OAT8v/HcZDMphyqzAypuP1Q4lTUKlMAPivI2N+wtDPATLxwXk2iG1rsTRyXlbn5aBV8Owb9tdAHqmFduzXWEHUKfZai3jmWwUmvoGeka6sWACb1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jLR7qSPxTd+afqPsiPrscoff0J1nzKBbW+gkdkUAwv0=;
 b=gmNdghI/dWFLdcP3YZQ+grSmkj9r/EGedtrZ18fMcjtsgm7HWC5FHdDiLAtKWxmYjRbmszpAKWYb2JIkp5P3uVw/mtG3ec4+LYIs7cQhxL4O4Qv7JQXNyn/ytKHJMKT3vVgzDYb+dw38U71P+Qju/dT/XCnNIRKjC4aPAve64LKfyiqBGAY77lfZjsHBN3CDmFdV2Q0iG4v/79MZKZFe+xBeSzjJYJpNsHyIbmfNYNwHFuJsIA3BujRfQSkQkI+m8eowquNskmLSnGKwZOpgzO0nO0Lqo9Ku8KZClDgxwgHI2p4gF5YrHGaoEPS+GL91butqzLYl8Ytn7qU3HwZ3sA==
Received: from BY5PR13CA0023.namprd13.prod.outlook.com (2603:10b6:a03:180::37)
 by LVXPR12MB999196.namprd12.prod.outlook.com (2603:10b6:408:3dc::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 01:25:32 +0000
Received: from PH7PEPF00000007.namprd04.prod.outlook.com
 (2603:10b6:a03:180:cafe::4c) by BY5PR13CA0023.outlook.office365.com
 (2603:10b6:a03:180::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 01:25:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 PH7PEPF00000007.mail.protection.outlook.com (10.167.243.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:25:32 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 17:25:12 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:25:10 -0800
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
Subject: [PATCH v7 7/8] rust: pci: add StandardBarIndex and Device::from_raw()
Date: Mon, 14 Dec 2026 17:24:42 -0800
Message-ID: <20261215012447.2730289-8-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF00000007:EE_|LVXPR12MB999196:EE_
X-MS-Office365-Filtering-Correlation-Id: 712eefb9-a3ec-4ff0-d9b5-08df5a4a4fd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|7416014|36860700016|23010399003|1800799024|11063799006|261009223027099003|6133799003|261021121427099003|261021123027099003|18002099003|22082099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	t85GvidHLtzbkSjWZW7M7zNWFJYAYTUa42oWr2/9QE1lvMdcI8vpi5qtv9O1Kx0XD9mBcdV3jJHdKxxb8N/0ySf0qIoD7KmXIoepVephzU1U7lHkGVM89cwj1YNSR5m46i4Ff4wIyEKr4mc4rNWYObNCaTMzf2cffse4XYaR0WNb1LsUe4tzScXLHhHUDrrPa8ruwd7kgWxfRK3gO0TpGNm99RC0sEjW72pHf0j7xG64Su8wPuHuk9EgCxnceuBF+kHkXIDYvuKX+4IfjATFQ1rtRPJHWafNzyd9OGvBuz26KF0jOHwEUQ0gdSwZsz49/txEbGgMzxj8HbEjGQST6fXm6yxVYWWa/x5if1NxpH9VUrAyEQCmojzyJMX2PFbpjflJuQjAD5hPZNJLh2dPxE3Ic7NOsrgDPXklhbOQb9wrZcgUJdy/PaExsZ4JOCdcCYybKGzjR2QTGbOHTDxXW7jgqyQhjPHOunbaUcQxnhEAhC0BUW9g9rsRTQdQWfuqYrd4BJwPmzZ4ZP3cUlB6hCU8WTK9KscNqydLj/KXhRATqu6YXOOPIfMeI1w8PHlVdwpK/9insCw7nImZBfr6VG/5xATGPHUJK+/18M3cJvjIguKH1I64B924LgnsphXDlhL6B5dESIUmx22k5k6yVBfRJXAg8CtuAiHiMBwLcqqFBtIc/zh9yXSbOk4MwWf23aK3CziAu6O5rWQLRdXyJA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(7416014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(6133799003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+9mUgJHs4/5DqZ/Thp6YqdnJf8nO8p1rEOnGmqOZ/YsE+5Ej+SFPoCiwWgbPuEh3IpvoG6RZ6jrqhprEDtXjNMDx18tc/qj/N7Oyk9EZI/snciOwPhmKeqn16zQddV9MuubTOy89GuhxAX4hx7gXz17BNtx4ElouPBbKGIyH6WVwctxd9xrdOZB+c3raIOaiFXBMRHPUg6hMCpdWiNr6+WR1vPi5cw6KgGhxBOIzvlo0ZYZA3lMUbFSTU3F2lcx743PQTB9oxnSweb2pvWysLMQrXZmUKQAHYy3a8Wt562DRrZCahxHiR3K31KUwhMNOUetZmC5KQbc04hpcfFplc2GG/yfkQpkt0EjiF3DrtpLqJvh73x32W4hCMV/Y0PZ2Hf9961tIgJaKpdoGUJY8/uChypf/d+w2tzTF74D5AbZOaJhtxiemwIOl3g4X0J9y
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:25:32.2895
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 712eefb9-a3ec-4ff0-d9b5-08df5a4a4fd6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000007.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVXPR12MB999196
X-Stat-Signature: q6xnxb6pd1j5q8sggzid5cde3ig5nfki
X-Rspam-User:
X-Rspamd-Queue-Id: 25D3F1C000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797297937-826735
X-HE-Meta: U2FsdGVkX1+yEyboo5DFt+VGSl445MdNSyQg3fZZJkGniXWruZIdG7g3T22R1ejBLgRii+zx5tjkbkJLGoO+Sbt5U+zxV9QXzKLFAbEnMvr7SHmUEKSTkkPJEWz5uu2B/ccXZZanQ2veD3IkWSxXG1v6JnQShPvJI7OgJHOMJXfWMiBWcTbiqMfsD6dqzrH9CKm+lTYQVGUeuHz/4RxPjJ2tzy8+ItDDbO8yWpWmCCkyP+pewU/DQQh2LbvLrYlSVhTE3FF7045k48N6PThsMFiUFjFFkU6hSA+zqm9akpjYeqM9xGBSQE2RGC+EUKAggphliLYIDT0PR/w/nMzwYdwbSN6mPm1QDQ1XanorQ6Vd9zFl2h1r93DDWdQ99vu8/ghAX3GHT14qVv8oL9Zjc9U6BC6RVP1AzDFDz4RQvMo01E6iCJSlEI3V6cB1FXm04jk1nzzouVm+xxEJcs9XiTt+/EcM59VEpVjBpX2sa7V/IE2UP7ivTNTicKwn/GmaeVJxFMXck0x3eAse/2+oled2l9tBGGMO7CTgAX4pw8+Y9JNt9maHXMygFXiXVPeAKB1hh81PiYC3JA6vS8PlDRo8kftmPeI5CUdKtm1kPDnvqllTC+QdHNYY5l9i7rgL0lNGQRgQhccYmzj8B7qwb82eMLCXexbG7/bPLxal51HQs0YcnjEn3qdiknXe2+qshg7vBwt4AVPkaj7p+AXuxIXgLU6unKWJTC2UsZUhaoGiQ1mtmsjK2RpPqMu7A24+4LXzJYzCEcbIfygyaNfPYxsSIk91tBGaKiReIvzDat8bueDPWOxBQng8vc6ub8GDg/liJCsyr1x1alsDijfci24Q4DeSyMKNUEcWMVii1m6ardQN5jXV2iGvrwopshlgAjXocFLVyotfuYQGeHB1lCS7tOnLY8e0Qxjd8kC3obRgt2T2edBEKS7McHr3amMXKSWdWCyTWRBBQ137had
 Owaqn/kM
 ar8MuhFN/npUr0FMzvbUbV8g2Yr5yjEHSv9D0aMeyJn2tadIfdoNNlIOrn/FRHQzLMb++vtMYURX6IsK17ktedfTGVovcY+FdLs/aQF4T2iQ+LlT51FS2iAjGXDA3s6bOPuWEvDTIuByeaJ7k4Sgqc6uP77fl3g0CuqldvRrI3Zd/uDsMv3XB9lHLks8vt0dJy8ZVjYHLU+GvFzw7Ul6nN+QI5ShCJ5BT09UfNS6UR52RXLFTnK3+VEy0TsaKg0lUmhpcL8Gtx/EnsnFmekmfO1ZG4toUt+7sw+DFOzdocIpsYf1ShiygmGkmcpeddBgvP7buo1pXbmYaIhyypRfxkr9tRTsdR3Ye7PGXfVEffrN5rTLZeqX4oaKPF/2DDTjawW5xbu1eZRyK0G2JWN0EfXBtGX5UPOpshQXs9nlw1cx65JDWTpzimV9yu8NfgIaU2iKSvQu06WyqGlTufI8IFu9A/tTYK+leTAFii3fS1FFqhDfTJKQg/2vcFayLMMxBjCeVPXIwY/onHD/8Kvpq8CMJpPJm2buYliLv+ofmG41DjlLydSCtM6B4Qhd9iE0MlJcX8hLvq7doNOSAHbDZTonJg2qcJa5LqhE6OQqm3T3XTabHWX3VufEwSmzzatxxatQmnCcTjP8iNAvyKK+6pb1HHExItDi3v4Q1qcFrAcvsu7kfdwkE6HL0vPyo7ZloWR/BAhD8ncmi2KGXL2Cin+btJtyM/PC7yBAj7mTnd+QbHEKmlWJerg5mU3Ibf8QlWEpRr025cJOuUm/oggImtdHSq4xYLaC0b/i2/YNK159aRRS8bohJ3D9K0bXFq6zu/fZsNq6HRh61KGM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Rust VFIO PCI abstraction needs a checked type for standard BAR
indices in its BAR length callback. It also needs to borrow a
pci::Device from the struct pci_dev pointer that the VFIO PCI core
keeps, to read the resource length.

Add StandardBarIndex for indices below PCI_STD_NUM_BARS and
Device::from_raw() to borrow a Device from a struct pci_dev pointer.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/pci.rs    | 16 +++++++++++++++-
 rust/kernel/pci/io.rs | 29 +++++++++++++++++++++++++++++
 2 files changed, 44 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 706e8d8907477..1cbd61353c7b5 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -59,7 +59,8 @@
     ConfigSpaceSize,
     DevresBar,
     Extended,
-    Normal, //
+    Normal,
+    StandardBarIndex, //
 };
 pub use self::iov::{
     SriovDisable,
@@ -690,6 +691,19 @@ pub struct Device<Ctx: device::DeviceContext = device::Normal>(
 );
 
 impl<Ctx: device::DeviceContext> Device<Ctx> {
+    /// Creates a reference to a [`Device`] from a pointer to a `struct pci_dev`.
+    ///
+    /// # Safety
+    ///
+    /// `ptr` must point to a valid `struct pci_dev` whose reference count remains nonzero
+    /// throughout `'a`. The caller must uphold the guarantees of `Ctx` throughout `'a`.
+    #[inline]
+    pub unsafe fn from_raw<'a>(ptr: *mut bindings::pci_dev) -> &'a Self {
+        // SAFETY: By the safety requirements, `ptr` is valid for `'a`, and `Self` is a
+        // transparent wrapper of `struct pci_dev`.
+        unsafe { &*ptr.cast() }
+    }
+
     #[inline]
     fn as_raw(&self) -> *mut bindings::pci_dev {
         self.0.get()
diff --git a/rust/kernel/pci/io.rs b/rust/kernel/pci/io.rs
index 953e16735c6ed..e4e6e36a99d24 100644
--- a/rust/kernel/pci/io.rs
+++ b/rust/kernel/pci/io.rs
@@ -158,6 +158,35 @@ fn as_view(self) -> ConfigSpace<'a, T> {
     }
 }
 
+/// The index of one of the standard BARs of a PCI device.
+///
+/// # Invariants
+///
+/// The index is less than `PCI_STD_NUM_BARS`.
+#[derive(Clone, Copy, Debug, PartialEq, Eq)]
+pub struct StandardBarIndex(u32);
+
+impl StandardBarIndex {
+    /// Creates a standard BAR index.
+    ///
+    /// Returns [`EINVAL`] if `index` is at least `PCI_STD_NUM_BARS`.
+    #[inline]
+    pub const fn new(index: u32) -> Result<Self> {
+        if index >= bindings::PCI_STD_NUM_BARS {
+            return Err(EINVAL);
+        }
+
+        // INVARIANT: `index` was checked above.
+        Ok(Self(index))
+    }
+
+    /// Returns the index as an integer.
+    #[inline]
+    pub const fn as_u32(self) -> u32 {
+        self.0
+    }
+}
+
 /// A PCI BAR to perform I/O-Operations on.
 ///
 /// I/O backend assumes that the device is little-endian and will automatically
-- 
2.43.7


