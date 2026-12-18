Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 590FD606A68F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AzADIdKQ
Received: by kanga.kvack.org (Postfix)
	id 44B506B0605; Fri, 18 Dec 2026 13:02:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FB9D6B0606; Fri, 18 Dec 2026 13:02:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C9196B0607; Fri, 18 Dec 2026 13:02:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F399F6B0605
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:02:37 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5BB98140928
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:02:37 +0000 (UTC)
X-FDA: 85557873954.22.2127289
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013068.outbound.protection.outlook.com [40.107.201.68])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0CE5E10001B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:02:33 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=AzADIdKQ;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf14.hostedemail.com: domain of xinmengs@nvidia.com designates 40.107.201.68 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797616954;
	b=uyKEdb6K60fq0TICqvPJadEf8wLGO3tzxiYK83Y23k3WSGo8lQ6ODhZlRx7FvhmD4GMynW
	EWlD3aDrun4UBCPeX3pf7C5q5akDLKgXUE6PygfOrIumGUOe3FZvrGhlNj2PFBPTtYjjE6
	cwE9bfAXWdU8CFWrtx+ZrCt9BhyBWKc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797616954;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R4nnezGBFNbiokhZkRVmE9CBTQ5fy2SprqT/szB9jl8=;
	b=CjofAJqJKTJ84dLP+5vJNmjudmkGhQK92dmJuOnMcXQa3cJ+nOo5qeJcYe2ybtRBxmA6C+
	fgG1Z2R4jfZ5IcFMTKS6hMVOwONgNeqDGXIslEVLtlXzoXi0AiC8ZgpoAmhE0TEBlQUCv4
	2JF0Z9uLebQ+KuT52cPvLD3ajHQRBS4=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=AzADIdKQ;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf14.hostedemail.com: domain of xinmengs@nvidia.com designates 40.107.201.68 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sdamlljiYG9svoOaJ2dB8PM6FPvxYC1WFiL9g9iPR3wKS2C4J01rVoy5/Uk1FPn15xATXz17pp7ASp0mDyfNW5DBmiFF7yDaRtIExxfj5ay20x49zlyuFqVG+s+2Pv1au+8aqfPYT2Th1dsDf4f5Cm3Yxs2ONsaFXnqXTKGr5kYjFSrm3SKl9lvE6qoY40QMkQ2vU18ghOH2975bS2H/xQhmPZR6CNZae8C4jrR4dL4J370cMCfnEYUNLNnSk9T8d6W7o6qC3ASs+k/rR8oun8CgNMg/XaJNTHSmiII6bLp4pLxseN1teriYqEeMVdJmBA/YlCpfTPck9uawT88Oqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R4nnezGBFNbiokhZkRVmE9CBTQ5fy2SprqT/szB9jl8=;
 b=ljoX+eICpictM+3RkbAqY2n9r7lcNhX+ROfCf+orcaWBI7aqWEMmUQnoE/VgzupW/EFF7htvNqpWyBa+/D8YogQSJXkZ6ZZBAxVVvbCK6AiiA+RPDgsaCSKU2kVkQSIfN2mz4TOvFE0HrwoXQ7NcDUCsYrTNiYAUJc3h/r8g9Ql2Lfk4x57Vcui3VgSUcZaUX4exfebsaVDfpXCC6t//UThXA3yjIeIQif7sGVHhISOyTf4oovh9oUrwAXut669gNFN5N4yVQHFErjQJShrGHL91tC/FMXt6bSruHdsgJjQc2cphpLWF3tYZb61PKkzScgC9CT8Tab/9Z/2e7Ma5PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R4nnezGBFNbiokhZkRVmE9CBTQ5fy2SprqT/szB9jl8=;
 b=AzADIdKQrqdmgG7C7mtLRR6FLACwRU9ER6IylFAHYQ0fEzB47NTxQkxdEgGK785wOT/72azegMGRNMuUHHgZ7yOPi460j0OGxvPOCCo5cwr8hd0n3tJrfaEPvRekLmGcB9XATF6go/7S2DXRdwoGUyfFn693h0P28oDRGnbR7BUUhVb2tJ+dAoKG9JfUpEpLSK7uym0h2riSauXyHrpl7YsT7fAjBFflqFc3K1ktnSUB8BRZ6VZodAAmTcKLe2hWOhkxvw+DwOqQxdSW2bwL+2Uh4JRNgKudYNidvYQxWbPwsxCwHp67Dh8BwUCb9e/uUhQJNWuV5ox/Y8U/HgMyww==
Received: from DS3P221CA0001.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:45e::6) by
 SA1PR12MB8143.namprd12.prod.outlook.com (2603:10b6:806:333::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 18:02:27 +0000
Received: from DS2PEPF00006E25.namprd05.prod.outlook.com
 (2603:10b6:8:45e:cafe::ad) by DS3P221CA0001.outlook.office365.com
 (2603:10b6:8:45e::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:02:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS2PEPF00006E25.mail.protection.outlook.com (10.167.23.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:02:27 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 10:01:58 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:01:55 -0800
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
Subject: [PATCH v6 1/4] rust: pci: add StandardBarIndex
Date: Fri, 18 Dec 2026 10:01:32 -0800
Message-ID: <20261218180138.3970518-2-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E25:EE_|SA1PR12MB8143:EE_
X-MS-Office365-Filtering-Correlation-Id: befc8600-7c0d-4709-5597-08df5d3113bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|7416014|23010399003|11063799006|56012099006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7ZH4Kmd606wyyB/qCUiymFgkKYbblxkjDT3N47OHtzV6469RDVuDN6tfMijEAsO/ZP+LtSdriSkYFmSPpYCyflKhDVx3/V+weqiuyOELZ+DYvmRoCV0ieHbP90uEQESKLBw5HV30+MF2P/C2O+lqC5xdeOe2grflx41QWUidPgiW9W4fX4agC0tZsiyx6pv2ksM8rb+jyIuweN7zGae2dMBKjiXM1MTQHI0gG6C+gDxSof8tmpsDwS+IHaVBZt0CY2R9mXlPyXGFsD8MPlLwzHLVyORDf+jsDAdxsPvF9e+oZsLrFV9Mvatw0P6egr1EQ7rzzq3YeGs5dblOCNkX9xafhRQn5+GXVBjvOCuRrgM1Qc0FAXyhOxeXbWdTC27e8wJNMORPavTkxRA38Jn7quq538z95D741k3tuW5PnW0ne4NC07iSd/YkX4CuHaZ27DhngxbOCfZzQ/ILqVXNYgH0aEcf/U4M+W1s7jthQysPLXNajE7IlRnn50aqOR458bnQVGqU6Pbr5N1e+Pe5R3JUNRIjz47GpEZ9uo4qHegvayRgbHsMV3J4kOFQdVJZbDPDqDhNtDXsjiHgzghfh+PTSo5jokyTdlgqUD4G95a1r/Vnv4HzRjaBIFkOpCTwkm0NvXIyJGTP1uvAL0yDKLqWh1k6/9Utvb9jtVTNQS83rP0ftE1qtgyDDEBmlc/bHSpfwxKAS3WWE8z7olXxAQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(7416014)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VKbqtB+9KHbGzC/lf8WYpLPhQ6HbNQVmUygx6dIf0vI5YPB1NIqjF0MfFMPx+0+xcM3FKb7GdQ6o1HPI22qAnKootMUxgHunZYvoOfjUpVIeis3eo9+v7cD5e3/V2iW5/tYFVdRid0oB1C8DPW5yCEVpRLrPHZes4LYnjNFNk1E20qyNl8nJBKyUFvpbt4DLgoJgDLQReyl+gbBhhEZlH0kHGVkmSh2cOa9VZS/k6Ax8LkmwKZ/sELYc8G9YHLvAM3vMa7hXI215dvv7lfqEkea70Pq4lXq4n/60w3yvfw/wz3BfYWfKT3t5xqd+ooeAeaoA2FLVPm5JnwTtdKhm4C2yPQhyXdNYKYlDp/KyEEZmEwRt3GsPXW6X6tWnOj0IryYKB7kZj8S0s1ffx2do3tpOoXKpAcA250Ns2z+DJXO43cv5f3GCpLC+vmMHKi8Y
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:02:27.5006
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: befc8600-7c0d-4709-5597-08df5d3113bf
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E25.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8143
X-Stat-Signature: 596mc7zx4aqrregbtash7afhctpq17ym
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0CE5E10001B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797616953-713237
X-HE-Meta: U2FsdGVkX18+C3kmFxoQvFrjmbsB8ybsxtMyams8vP7MhsdROSYBmAhdSHsmB2gJ33PZoTMLrPffWztmHgX5Zdi6xg87aTxBjTZxQ41HkwlVSCJlO9kqfmHHerEa7laQp+Yzf6jzcDwgJfgIWC8xkOD+1Ca199trVPhBiFB+/24mFNtF/fsEXST51TydpwdquYPyQdjIKskwtMn+yxv9oUPMsVNL+oGHKPeRQvqbGVm58c2aw+Tvlf65sfOdsg006eEGQatTxfp9VmO7JngLzCaJjaWylAw9IgBnZKj8qEy4S1vJJXRSvUGRkr5dQuF2pp05b6kyQ2/nCdtnItpCXw74IRIlPwLp2/yG1AJ/bVfT2awePKo9Sr9mdeh2Q5uFxwcy/NVEsh5RwQXv8LfoyL77rieFhALdOJo9Ygn/pAW1z2rnn6i013Krr9I04X7dIRwvx8WibsXRvaj5mIOGfzs4tHcoKWtt7m2jwHjLNak0wxOGHOk6Ne0UJZu9m8Mf5d6c0aNw90bKrDiH5kLiVbBkqwDajVww6mmI/UYMypiccJmsFcVxKVOWpyzivUsJc1lQc6UG+394VhgORwGscm7r7PIi853IMBFiDay760kOFLIy+AY3YILJn9AcP7NJkvjRDqSBF0LD5v1eCtUCw5BLan4ygiLZNicxNtASJtXSmMCRF/PI4/eNbRgCrMCqwApD1zvKwymSu+Dp+XR/OemIfcGJqL26SBSFU/jIM1DTz+c3vIYcbeSrwZFs/uAwgGazF5eIQdQVN9+6VrdJGODFNtEvKhtfG9OJdWryPvtcF2yFRXLdUquH9V+ONe7scZkqKE1dYmFl4PV0T9iwktA68rQ4DGDNUcvu4Kng/xz7+4+KRU1MfTu6fmQEhZL1HcpJodtWed9l1D7JyE2KOShTN6QrRyHtLxY22GlCfA1Yk1RYt2SBP1YIx/PpiAIvN8jVYOEw1H/LJyWNyYX
 Zfg49U1y
 ANd2DBW8UudcMR+mvj43KpXXSa2p2/ebLRTTLeAIEaqn5o65T4/CCTSEWYe04wV4/bgB5jIlcRiZSHbsqiOPccnTLJ7RcLfEIf2eL3+4xTtWAXlNJr3tX3SAqQS4oSJdhRnhthE2eccrvydN0Z9XoQO0h0tB5k66jGnpLd7CJDiYgvv5BkO1mXRkn0g2F0/qHKZlrG4PhP0/SQL5bIZmHPNXjRuALQTda+riLt4d86cUcEd8lpILt3iScmJ1RAXXGTtseWlYAmf7NEiQDJP1ilstXJdWxkmA+Y/tWO1+6SBXBgdOLXPG1xtoETC6c8gr+YzskEJv3NsuBzizIGCx7AiEsuW9RFc8vtt677Pd5wzWEElsuqZgswL8xPACk1yJSE+utZvK2RWmj3/mNA25TfsisiwzVXdEv2CAjJ/SX7+ERjWavql1kavqxf3jBBDioBbQKL2EgCm7AfdfxCvf4w0w4CyIaIXDcDXDJ8Af7bdVYwk51hF8wUp4prvdV+xS3hPNhqOdOK6RqA6zlWJYns1DYPmjr2TG4H2DmnbQHvS7j0CRNTHE0NmMkGm3ZgIfuDRC38osHpm2YPQSYCFnraqi2XBkxYFT/sPg6I7ouQbA26+j6CxiIgOqHfPNk4cyRt9KhLNJllLpsm5mYIPMx2TdJR9lTQ8f5wYE5QrVJILHHdybUm+cy1yBYx7AlaeQIRQGnP9rKt4P0/82zGNjyvWw3moGC/puthQ23U9PLDexEbYYj83q83UKBZ2e4SRFeCj248uvyg+B3Vwj4orsCqfgrHd8g4ksu3eR5/hI7gQl8hAb6YtdW561mSa/lmU7qI62OuI2rzxREQ4QmWceLwEfwUiuNTyIGG8zk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Rust VFIO PCI abstraction needs a checked type for standard BAR
indices in its BAR length callback.

Add StandardBarIndex for indices below PCI_STD_NUM_BARS.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/pci.rs    |  3 ++-
 rust/kernel/pci/io.rs | 29 +++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 0938f03146b5..b086f1254c2b 100644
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
diff --git a/rust/kernel/pci/io.rs b/rust/kernel/pci/io.rs
index 953e16735c6e..3acac112ae52 100644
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
+    pub const fn into_u32(self) -> u32 {
+        self.0
+    }
+}
+
 /// A PCI BAR to perform I/O-Operations on.
 ///
 /// I/O backend assumes that the device is little-endian and will automatically
-- 
2.43.7


