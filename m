Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 987B9606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DiMKIXLb
Received: by kanga.kvack.org (Postfix)
	id 6AB826B05BA; Mon, 14 Dec 2026 20:25:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E59C6B05BE; Mon, 14 Dec 2026 20:25:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4AE346B05BF; Mon, 14 Dec 2026 20:25:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BF5036B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:25:37 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 06750160599
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:37 +0000 (UTC)
X-FDA: 85544475114.26.373B453
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
	by imf28.hostedemail.com (Postfix) with ESMTP id C84D9C000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:33 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=DiMKIXLb;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf28.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.57.15 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797297934;
	b=EUtU7fX4uzBx2nzXkpv5sjI+S6DKA3350KrLEmYgm/Vy3N1DyXwjRR2qmbAEXImZOCQUXM
	M0dBj5KiOfeR/7n+cZlUL0NnB0xy1YC4xuQBWIxYNN4ri5xD6P29JBqxcdqMTwQQKa28ox
	jauzEH5LQFVSI7kYMvO5qb+GeElQfl8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CWwL3wEX9Vf1A5ax9ciZF7TehCEhWWPUsOPSw9vvLjY=;
	b=FVXXcVy7hDukijfGsatUrBpQUofpezfJuchdHUUeGPQc3pzSAqR3bgtLBla412y7X0vVaS
	+WyqSnayCvV8NwwQZUfktoRVOHjeqG2c3qp6ewO8QOTs1Y0h6+SRJB6b/WSCX0Ih5yKoQ3
	jyB1sf6n4nG+SuhRaB02tN82mDuZXlQ=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=DiMKIXLb;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf28.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.57.15 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UkuyPbmpJz44D7xp6dhL1Rd4nzFpXa3JHWiP8cNqny50P4m+vSBwLBbXV5J0WkucF/UzSYc0/w5DN93dWIzVphnEHCzSVC9RC4jS3F4e9dZ+Mf/5w5/TKKAMPIhzIcVIy9z9V6f5AOwC4zKIniUtHWZ1NEVkQP8/es5QK41REjMP9WTc/nADmwnNbmfzFbQWsGWWlgaY9AAJsTmfJRp0sITpotmB5g7ELrbaIr+vb7Kgi0cBfVbLnnrKISPtm+AG8dwqp6DZWij/KiOaUkmsbpurrqqD2yJfz97ZOgmsx77fqANx09Di6pWblWX4x4xBVF9f1fjcJWRulI3PV2LVww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CWwL3wEX9Vf1A5ax9ciZF7TehCEhWWPUsOPSw9vvLjY=;
 b=A9O9/vASdNNFMaXe2xUOsjUz463fmdSP6WUtu5P80G5XdaOwuhKP8p+3jOJAyVpSpyv8P+ZD2M4hyusHFenEVAhoQ/rlNjgpsF3MfB+11K5tCExpaUDHTP11Tss09NoAlBBoWXBSKYplvy2Lcb8mNz35u6Ld0vfaSvOBjauEusjM3RGb9/zynkS8JjV8DGq37QRFZ6/SASts36mzFxltoRfzVABNoq+6BF4ZHuNw4f0ROaTZQYg3Ug2nDAcQI3Tul+QFs2o272H7qcQ0Ny/fHU9MhIQ6aF3HsdIwkXPFoHOZok9oor3d4fqUIJ86VVwVnu4T7HvHXwWhUOuyDygVoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CWwL3wEX9Vf1A5ax9ciZF7TehCEhWWPUsOPSw9vvLjY=;
 b=DiMKIXLb8DhwfpijpMfBPmvmYTEMJ4u8EN6iPzlN1QTRK3C6MvtYVtjfX3n0O+SjbYE0mGSEd9X4XPky5zKzgBJUvl9NByx1EFDq5O5pf3SYaTYgIIZAp3DnuyZAmOVUudkrZxBsh0Kn2iCFVx1HDbIyR1bh0oUNKorvNnxfx9KcTaqsPa741xZtLEXr1w204as/bg9QT+nvSq/ej9ZL52buXcA4u+56iKUZbHVjCDnqAs139Ppp2QmvXFWZnzLUFbAA361C1T/bQFD8UaxBgwdq7DWUZoPS9AqmimnMKYU/MxSQSFiLl9oOba4llTqWNzP3akB3N9A+LnCtTt0sHw==
Received: from CH0P223CA0030.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::6)
 by CY8PR12MB7099.namprd12.prod.outlook.com (2603:10b6:930:61::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 01:25:26 +0000
Received: from CH3PEPF00024581.namprd04.prod.outlook.com
 (2603:10b6:610:116:cafe::16) by CH0P223CA0030.outlook.office365.com
 (2603:10b6:610:116::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 01:25:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH3PEPF00024581.mail.protection.outlook.com (10.167.252.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:25:25 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 17:25:06 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:25:04 -0800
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
Subject: [PATCH v7 3/8] rust: mm: add VmaRef::size() and VmaRef::pgoff()
Date: Mon, 14 Dec 2026 17:24:38 -0800
Message-ID: <20261215012447.2730289-4-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH3PEPF00024581:EE_|CY8PR12MB7099:EE_
X-MS-Office365-Filtering-Correlation-Id: 57244d20-59cf-4c35-ac42-08df5a4a4c03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|82310400026|36860700016|7416014|18002099003|22082099003|261102123227099003|10067099003|261021121427099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	DQ50RNDMQzWc2eQ4PpHYMNylFcFjnp3g9SL6HIFl5ufyhwBCBfhvCF6A/ADi/WVehuE9ySltAWDsn80yfmw+jyDjlIYEiu9dlgA/WBwZBtvZRzG0FScNpu93y8Gk5qEwuC8rIPto+ByryCw2/pvsyXcs552YstbNd6g/pabHrIhEaTkvkvxHRcpRAIFsm1a45KGFCDee3RuC58OI3vEcwN0pD0K52dAbeBLKYCNggI7JPOpcx6oow1/5499wSGANT20azbGwxF6iLTt2vr3NJb/Rmoua9tEFtO1cF3tdR10A/qQsMxd18iOo2csvCHJzn3XR/D8Z6FTPUBSawMKamyWPhJAuc4sxv2+vRxKOdbhHoU87LNUpl9OVysl8HyintRZVDVh4FOLuKiKAz8N5t8NGU7tK5quQMOwOY4cbZMvdPutWfMeL0qnI1lxdnwmZR+r9FhunZC3HCO+s0lTw8LdN7TQNEbzKHQxSeJr5jLabmzJYaYtWI2Qx6f9lDp0guuYoG5B+AGtdRE+FKBzWR+2PK6M7fm+SABqaEFzRqu3lXB5oAhaGkuduFwO/FHtXG8Y8THpNnGQvIfs9lCJab//lV4rpI3MqeRUNo96+G/mi7QOlVwz7L91EGOqPt7OMC0fxt6+h1/DcishANxB/nYHJkVxcVK17zkOxqUT+1oQ4bY/7UlRv+8V0AEennHzC4alL2Tr0Vl5n/8K0wtPu8w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(82310400026)(36860700016)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021121427099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	K8GNVSsZQSIHSjn97TaXFI63xl2tidpiLFo6C1TdDDJOSt6vLO+/OXSbudTkyF6ee42DHiFRsxtxVJ/0W+j+neDnRhQDh0FMnCl1EEIt5IDPtiHboHQK4gs6wFNocs7L3HZRJg+ZDuD0OLO96wJ+IXYN2HL3yz/TRLBLHB1PhLy1YjNtqv8XE7LK7D1dblTOJmcXyfjAtn1lA8zVMIz58o5kSyHObgTS8Hpz3pUks7qldub5S7DPpkYMmws+zOkzvWQx+MIGAjinyR5AAw+ZoJsRG6LdKQYNIv93718NhwgSyT/CTc4/O9rr5M0lvMZy9YcVO/tc8tVaBy6+VhXR3HGaRYyjb4nVuQNQHigdzM5fZ3QfDoMeJaXuCW24oiJLye4VWRHiBe0+/MNmisBh+5e/O75e9qxYAwulm4WspfOvAd9CIBuBchT9o6jM8a3g
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:25:25.8176
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 57244d20-59cf-4c35-ac42-08df5a4a4c03
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF00024581.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7099
X-Stat-Signature: f7g6jo165dhjnyigk4tmue4awdty8iq4
X-Rspam-User:
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C84D9C000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797297933-454401
X-HE-Meta: U2FsdGVkX1+kA34/okS1k//ESE7E1Ct3UHFxqb7W3r/PS5UWnnkNG3dOe8wwTg8sI+iOEB0jrKUN6ibl2M+85cnSzq09U2tkzfOXSB93jBOOStUo1u4Yy81mRKQxpVWxvC6RMjHJtB83uT7fyMOTtFIg7GdyHAsdi+dS6p4onsqIF6i0Ixfax6L9XTFb/o7z04l9jscBosHY1nM7XpRL9duQMtNTI7XXLJ/kqbfG0yopDSGzvIvDuuPEsjJdPwC/1JKaHM705+sUVJtZO+nWvTnNW6C4ttvYpRCku0o1KoYO4KVq4JejLRMmdnUPg1+khqOtqCoVBIcJTZ39JKxBIzZaCH9fqddm5e/3wz8/SqE5hcYcGLxrK8X0RDbIsaMvYoDcG7btwPY4WZUOdnR2kMv/7pz2T1mUFjqLmSAMU+Mz9C+5OQXFR+rr+ma+WvN/AcfC+dCl05iQr46YOy5V09tI+8IvfVyi788Xsp0UEqDHuAn4yT6MMZpra24vQbSXO9PKQ9Jc1xj/F0RegbbtRRE0wbLvtc78hrM5BYg5FqoxPvuPd4qxbZKp8B9l0WUaq5C9Xx+fD3n5dStdEdSajH6dwNVRN71KT/pnav2+BxQIt2FYS1a09aV2cNBfREiVkYcSfJxnGlxwm4v9FKshCWKYynCqKC2V3uZGYpOjoR0ux2z9LTZrP5rbMZxZ75xV+eEXEzIuGuVltr3YyRtMZ4KA5mERIsnoV6a7UGij14uNuC0ClvAaBrILxKKFj08M0eQtdS0q1Ld1JbCzxg5gKa2DTI3stENN+EL/Y/17nsS5sz3M1bTIILtvdqpC3rCqHYVH6WT+H1xeQmGXjBFqaqjJ7AXPnXX0loF8BtxGB8As0uYiRagiWIK9YuSYmtG+YkUbCxrrPKSYbzv1EgHF+urV7U2Bppmx05H7gtR0aCoQw06C5iclaMzfMXeiC5dluSvs2W6Qw71reyW7AfB
 iOlI/ydY
 U9h+0DpCPY3B7Be2SXbOQERZ0wY6MRo3QLJcIV0uhwVliUBVmIxXPoRdsCNWx8p+yHWsG7dj4VR36sAGa7+i2wIXr67eq+4pceaIgAWfCdWKsL/uzySd1acv1jpUjsuVC6QFi5t9X6X8jNJ5NXL37RmuICLmfoV+zuSvf+2JBGhISrPr0XWSP4zqiD+eb5X21V50acJpZ2PUo8JqeV6Gg4fRr6HlcShxmTwo8j54brVEApWt36mxBaSxoyPNnVFLqJ+tnjIu3ipyN+j5AmDkkSon4KrdkaM7XaunF4/dy8n0gUxM70EtJ9j4Afyrel8gpqxE9zXEX0mAGFi9T8jWE82yzXPzxXCYdmZNg4lzDFvu94lvUpLsWQI7ihFlSqIUd9Yzp6nCoi4vkWO5bMfnAfyIc+cWX6y8QLq8wSojjCb4W+9E5y2i/0ERCX7x51oM0b7xl2jxbXnkXu8vrUXsCxL3/mItyJhOF4C5UuMJsz0aFOEoCuczGJH22R2x5aqzNaWkBNyMz9l6uTvyiXgqZDdFHxqj0VbRU3Cms+HVhTiuYWF+FyHfz4mdoUG5ICSePEo+3CcDU3nQcNjTvy6uT2oJP6cQZIG/H7g4/rZ9G+jSvP8tRmMSXDuuTp/jTz1pgEmjs+3iXzQWE2EyESasRI5mPkaOaSQACa66QpeMvmG81E8zVSe6l8AYAux249dPiQ2LKFJiwhBFHsNUouC3sLjM0QwA8Z/hLYmwZiZZOQrv2EMcLeCCVucruvi8PVwup3P9CtGd0u7JA6NYunCckkp8acXExS7VluIeouC3KpwG87FSYspyGS8uoxY327xR6XXKS8UGKn1D4y9R3fBiyYH0NsWw7M9DOnYw9rFJS1bgZkpc=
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
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/mm/virt.rs | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/rust/kernel/mm/virt.rs b/rust/kernel/mm/virt.rs
index 63eb730b0b055..b0210869b757a 100644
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


