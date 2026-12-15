Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91FEA606A6A3
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kL7fZCy2
Received: by kanga.kvack.org (Postfix)
	id AA9256B05B4; Mon, 14 Dec 2026 20:25:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A52A06B05B8; Mon, 14 Dec 2026 20:25:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91AEC6B05B9; Mon, 14 Dec 2026 20:25:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 626BB6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:25:32 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 063B0A8E97
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:32 +0000 (UTC)
X-FDA: 85544474904.11.59793FD
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012011.outbound.protection.outlook.com [52.101.48.11])
	by imf12.hostedemail.com (Postfix) with ESMTP id C75474000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:28 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=kL7fZCy2;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.48.11 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797297929;
	b=whN4FJzMVRfEBLLW8z0gH2HZRzNGRu0O9RjDPgTTE/AU08tj4IF7bvnOhAXl8uIYJX+gAm
	i40by4HCQX/ncGGEjLOreHSddWbOlJsNMpIyLWdYCHg/y33ZRa22Tb9CSNnYgtWXARDgpT
	IO/7SbMGoBs3vxS4vOdUxXT5MxQ+t+Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297929;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=W/pr/8WVS3EaSCfZscVsixRqOAnILTcvvIgprYct2zE=;
	b=TpNH9bbqeL6hKs31S0ppJoCWBCBREe4zkno+Z0nQ4iEDsU1Wkk7FJVGQTUOPw2XkDBPko1
	f1iOrK4/MHxj7qtBW/ZvcgYfYeKuFlT8iUjJMckKHQVlXaTpWX7u9/32KEYD1vRMV7eMwt
	mF252fdLRjevJxToRY1BhVD98s65vkg=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=kL7fZCy2;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.48.11 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=amKoIhThwBWIVyWWm+a5gOp6vAaEz3sRry7phVF7QLNhWsBHaKp5UQHSAWrwT9bFsbmx5ICBJ1HJC9m2OMqW+IAl2paA9Rdur8SLZOVRSSDw8KJi/VaxSZzm5u8icLjgxdT5g6o/TaFUt8eygD29u9TDQus9aGjZuVIvc1AU+9Kc8Qq4gYgB7RLHb1rSprgZ4pILxx5/tx+AR50JpCbFoADZMVbA5acDMQQPA9y4daXa7QBNuNKk07EBYdndP3YK+WgIT7SZQnNVHJIDWu8VJ8XhjvEIllwzGAvfmnGLEoFKD1y217Ja4WTjyRtyHodOLiB0pideVUQkl6fDKgQh3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W/pr/8WVS3EaSCfZscVsixRqOAnILTcvvIgprYct2zE=;
 b=aE6rng2uqnsPMpZ1BwqYdBuyCOYOXBfxNlvjlrcYpVB4rr6k5+a4NtvayQQJn1AI3KmVb4ywt6QXKPEeiws+IeWGxKh+e56KNEakRBmriEHWJQleU26rKFxecm7ZUYa5KdfSoS/AD4Lnv5VZtllV101JEr+t/qhg13u2CkqqAa3nJZvq9wcv2TqDuziWI2UYcBLD8Ki5E7O9+F6Tdu7vmeVpzhlBlPwmoMLMG0E9AC5gWgljlduHtx15zksAZZ2mGf63bNUI7qdC0nfcsljw/Za2cGkjHkY8zF+aV8XWOU1weT2QiaQMkin3YVHcSapCGbOtqqXDfM6ULU7/g+g9gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W/pr/8WVS3EaSCfZscVsixRqOAnILTcvvIgprYct2zE=;
 b=kL7fZCy2a1nPp2xBIf4L80IukFvAXotdZgUU5+3c5VVfSrfDpWM9IEo2LgILSZPwLn+1njYxkaqGU/Bs//mZdgEeVx3wAgOS6FVZSFdVgNwR16GNxdpRP84UmPHlNm/hEomfoCcKM2HO71PC79mXaQZ+LzpzjpPy8t5vVdde2hR4VrcmIngacrt4rA0GRe/CQ1j4xTppXc8T8J0l8kzB/x5G2q26BYkRcj9do4kMJB96v9D7p/1b5ZCpjXMDQwffZDfhRhSeHKHcOwuKBCOiwjAZ1e851LIlI0lvvvmb0p0OFi8NSzj/yqm3X3Tx5O416jQ1SxuViG2rX8hPL184kg==
Received: from SJ0PR03CA0041.namprd03.prod.outlook.com (2603:10b6:a03:33e::16)
 by DS7PR12MB9474.namprd12.prod.outlook.com (2603:10b6:8:252::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 01:25:20 +0000
Received: from PH7PEPF00000008.namprd04.prod.outlook.com
 (2603:10b6:a03:33e:cafe::9) by SJ0PR03CA0041.outlook.office365.com
 (2603:10b6:a03:33e::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.11 via Frontend Transport; Tue,
 15 Dec 2026 01:25:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 PH7PEPF00000008.mail.protection.outlook.com (10.167.243.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:25:20 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 17:25:01 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:24:59 -0800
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
Subject: [PATCH v7 0/8] Rust VFIO PCI support
Date: Mon, 14 Dec 2026 17:24:35 -0800
Message-ID: <20261215012447.2730289-1-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000008:EE_|DS7PR12MB9474:EE_
X-MS-Office365-Filtering-Correlation-Id: e014fc78-706b-4ebb-16a9-08df5a4a489d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|13003099007|18002099003|56012099006|261102123227099003|260925021911599003|260925021311599003|260925022911599003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+emOs5ptBVxXb6zpPSTMBM+WiQjPErs6ybI7VIMba+Miieq2s9NoJ6Mr6xfaxkXSleKZi0mP6OZoAMyh3l8BLP81hTzFH73AV0tFHH4s17kX6kUCKWMnCs0v8ALN+qDJDqp/vcdZ1uJiFAUdnBF7gzQu+7uUrdgG+TI12ZZmQpS0o07vJ2dH6VAPURbrVwUjpIiZQkN/hjhmpgwpEI4CmJYd6vcnebRo9bHzl+NaTYGJXs6ogmmSgZ+pz6DpGmEfH8aS6tVJWfMVb9dU2LF8rJV8qGRDerASFlPIFnYYn5pXWVXU/MC1t6rdMOZzUSHvi13hLEX/qTTXRGebhITkDJHDAS0LpxpeHfJwiagl2mMadi1FQJx7e0iv5NSKqw/tF9J02TZv/qVCSpiAcbeMYlqQCK5cJ6kX+KOTVAptMezafXxfLj2AP9vNtdkaTL7JmuTtIZUVYC5lPZ0ABILHNXfX/ZzRVTt6PcjcBNU3UhCvgiUNSuYupR//ULvCCOEYN9QH9KlARnqsIGgoJe/J0ZsuE0nM6CdbfHCT6ESHc0lNdnqmnTo3BPCkOV4+X5HvxmM6aWjPGSW1o2Ho4UksA5zfICBwDEHbka0IQvxp08A383IQSLgH5IvudGLs27Adi84Qr3xYyAYa5LT4FtwzzD01TcULZN5T7IR3yrdjb6QsRY9gC3ZaOaYwgxW5i7UR1DUOjhk2dSkVrf5Xsy9cFw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(13003099007)(18002099003)(56012099006)(261102123227099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	x/pqzpf9atbOWlKLjNnDJpO41Jk9WONTsusvb+mR9azK4LRxW2h2GF7geL+ZNfh2bZXlven5teISSfDAC94Sis4g1jFH+ESW8NPWyEelDGeOgn9ztUHlGYEYDlgBO+ZtmvhmwEUMeUUQCLBU05PcIiet3vRVFtz9Igo/CzWa0Uag/R9Y7wyF7j3/Vq2GcbNVPWYuOvhDyxyJy/CkSE+djRCMxSCUqPLhiQr5isxvq/3wWdeIrgySCimNvzk0o8C2n8kM++NV7TGu5v10BcKziyhaZH3vh+uhuU/TVyeCp90ODIyL2t179Zqg740/iV2SjdWHBeLB5TRb03LLC6+GZxFbEqyfGdsWvxjSJZFJEssPjfUX6UF59Myz1fRNCCsW91XzRxN1jIlyef+1egb3/xJ/UMG287m2MlXwxKgwMAjhPXCDaWrpY0WJ6w8WXbDu
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:25:20.1660
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e014fc78-706b-4ebb-16a9-08df5a4a489d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000008.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9474
X-Rspamd-Queue-Id: C75474000E
X-Stat-Signature: ot9jbj5xfdkbu1bhtbt9idaa35qp1xih
X-Rspam-User:
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797297928-904615
X-HE-Meta: U2FsdGVkX18OC4VSeTi+FpuDqFy0M+JB6jKQoxnvl3Pnrnq/6PNFPRJxrRT2KnUxEZJGNdrweJzcPEqWcdGs6l63d2pRHywgijoKVZ+co5jSUJq0r3gaXB+KYo0QUdRbMVZODPImksXKA8JH5+PpIcTtRkgtmErlxlYELd2WkzEY7Lu6RLMOUWVGIJnq32afFBQM6mDDXnM6/+adiNMjjUwtG4C0AtugcjewwXonZCM/9CWBM/LbcO4fJZqTkkYzTyB7MooYapxfqM+mAbD51zRp43alht/4y17LIb4iyGF1N5pgxGa9bq5Ot4kaF7Ji+zg0ch7K0cbkbhD9kxjoOslJRlPr2lDAcblsc5QG1pkc+m6k6e0cYIQwZaT58Qmr8XZyJ0qXhgyir875/Ld/Elh9pS79MPKAtBF6cZoChqMgpYYs11cCYHeinqf9HjnB4qt87L6tOdXierLXhzm5eWloPdSppt2GdfmQw/+8jgxLaQI2KyUlY0YdTr0Z2tmmYpeNTGnWYcEJGWajSZVZCT0/1L32ji71XqrcrdaoY2uDYXx8iWC0ec84c9UDCNqW3yUZMQFL5Hvv/gek6BUJ2jlFJYPyuOU+jfoIoLGWZ2T3ZBxy1mKq22vekpU4dDeiXBnTP+eHT5b/lGuBZJgtUE4gW6zTvJ8uycXVVUxLKRRUnVOtR5T5lqhu/Vs+u5J9mi++YqFJNHQ5cpcWUb39r+qzWK5mg68qaBWoL/pmANlnmzSn7DQPYU4ndLQIPxbuj+2ID1xMc9owoDe3jaa8e5efQd3lW8AKLiYQeAW8pPnztW2R1wlBVuX6LbtC5Ht2XhroZ56uMmmeL5ioIcDJuY9qmpprNeR8nJ9mBBJfoNfb4BkGRvyyG2q5LOq665Q8SgJgrNFASokDR6PZzjFP8JEsA/vOzoqK9IoPMP/5R7R0oQE4M/MngdE+yv7pe5+viIN+3QwdtpBsdnmdiTi
 T/vy2VjD
 wnCY/LZemAEN3rm3BrkUgg7T56pmv3S0AWoRoEIil48mVCWwG4x1mOZYGPGDD48sRwNWTXicYg3C7bi7Y32HqyKigtofatv51fiLsA4oMaRC806K3lHfvlnPhS2v1xf5MV+SBpdz0OtvtTwihE4/zX6UtNEurpXgv2XNyv2gwUdwbRAIByEuz2C5oP+I/JOWSmwRT/lGSVMdfnOllxU1eucF6H90mGK8di34+RhRtGy0kWBRRhh/N8qV9YCNGDJMIgFFtuui0aq9T2vZ+ic3k44SpAyhJTBMJexuG8A6di/+1++jqGNX56LrKxtyR6xUtzE3m4tU30GbMcV3j50bv3q6tKRpGA4h2ogf/QNvTYMKWiRwtsnd7IBPuGWzOKUnynJorLddNCG+5OqZnxOua7+VUJQJtJPoMut0mxTnSJlhdiYk52kJJom1hPzDLbMNHvL+f7MNlbFmNjnXOR5JvfFnXz0XGErBD4NjSO+MCPdooNyC5lbEFrYD8KmSj/eGEYhNLNm1sEzN1wZkmGaweTPdCFv8huSFyrdwVDBxgfczYlpI1dcumTmBwkqZCnxIQTJoTXYDehAwh3VScmXaiZaxYxPeTZTYWr0p8kUw6m/deLl7Fcb0iyHXqmaWjbzSsnR0JikuvO3aR1qZIPQPtDUntQmoA5oeFegfH8ia3RCgVvB68v6ai/FbFKMV64hsb7AA0X5E1GE5trkssoMa8YhJAuaqDGcJQJm09d6HnJXGip2evQwpX98QtvTwmpYOWkqzU8gKfHZDP6iJxBdhvNkLeQEm4M4zG+wbdBT0wW2zf8R6kCKr2gdBnHAnue9g2RxHxvEytr2vKqHvHmJhCcxaAsobEVQjHIcaPLldGrHFzjQkaW3xdBJS5+50gcfmu9/eKyzJHJu+BknxwYqMNFB9UdTtw/sTC6VWzSvmhnIu8mE1eostiMWCUrbtSiheEHamHvYqzkud0sADyLoFfiLUpdQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v7 of the Rust VFIO PCI abstractions (v6 at [1]). The NVIDIA
vGPU variant driver that uses them is posted separately [2].

Based on drm-rust-next [3], with one dependency needed only by the last
patch: "vfio/pci: let a variant driver report the size of a BAR" v2 [4].
Also applies on vfio next with driver-core tag pci-sriov-7.5-rc1 [5]
merged.

Runtime PM is still deferred until generic Rust runtime PM [6] and PCI
bus support are available. Until then, Registration keeps the device
active, and the two !CONFIG_PM helpers in pm_runtime.c overlap with [6].

Changes since v6 [1]:

* Drop device-lock requirement on Registration::new() init (Danilo).
* Add pci::StandardBarIndex and pci::Device::from_raw() (Danilo).
* Use StandardBarIndex and safe presented_bar_len() method (Danilo).
* Update Operations::bar_len() docs for BAR helper v2 [4].

[1] https://lore.kernel.org/r/20261210154611.2648364-1-xinmengs@nvidia.com
[2] https://lore.kernel.org/r/20261204144900.286240-1-xinmengs@nvidia.com
[3] https://gitlab.freedesktop.org/drm/rust/kernel/-/tree/drm-rust-next
[4] https://lore.kernel.org/r/20261211165300.3649359-1-xinmengs@nvidia.com
[5] https://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git/tag/?h=pci-sriov-7.5-rc1
[6] https://lore.kernel.org/r/20261124113555.2480381-1-beata.michalska@arm.com

Danilo Krummrich (1):
  rust: vfio: add PCI variant driver abstractions

Simon Song (6):
  rust: uaccess: support bounded forward buffer traversal
  rust: mm: add VmaRef::size() and VmaRef::pgoff()
  rust: pci: add a conversion from pci_ers_result_t to ErsResult
  rust: pci: add checks on the driver bound to a device
  rust: pci: add StandardBarIndex and Device::from_raw()
  rust: vfio: pci: add Operations::bar_len()

Zhi Wang (1):
  rust: vfio: add common VFIO device handling

 MAINTAINERS                     |   5 +
 drivers/vfio/Kconfig            |   8 +
 drivers/vfio/pci/Kconfig        |  10 +
 rust/bindings/bindings_helper.h |   3 +
 rust/bindings/lib.rs            |  78 +++
 rust/helpers/helpers.c          |   2 +
 rust/helpers/pm_runtime.c       |  17 +
 rust/helpers/vfio.c             |  12 +
 rust/kernel/lib.rs              |   2 +
 rust/kernel/mm/virt.rs          |  14 +
 rust/kernel/pci.rs              |  59 +-
 rust/kernel/pci/io.rs           |  29 +
 rust/kernel/uaccess.rs          |  42 +-
 rust/kernel/vfio.rs             | 378 +++++++++++++
 rust/kernel/vfio/pci.rs         | 972 ++++++++++++++++++++++++++++++++
 15 files changed, 1629 insertions(+), 2 deletions(-)
 create mode 100644 rust/helpers/pm_runtime.c
 create mode 100644 rust/helpers/vfio.c
 create mode 100644 rust/kernel/vfio.rs
 create mode 100644 rust/kernel/vfio/pci.rs


base-commit: a419016dfb5419993790b900be28ab9ef88b601e
prerequisite-patch-id: 08b4a541bc2a9cd0dc0e759eed9605516c309ef7
prerequisite-patch-id: 8b4abe7a2b4259a2f501bb35f3f8806478d4d493
-- 
2.43.7


