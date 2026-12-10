Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74FC0606A688
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n8LiX/9O
Received: by kanga.kvack.org (Postfix)
	id 8AB096B0899; Thu, 10 Dec 2026 10:47:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85BE56B089C; Thu, 10 Dec 2026 10:47:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74A6E6B089D; Thu, 10 Dec 2026 10:47:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3E0A06B0899
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:47:08 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BEEC31A0653
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:47:07 +0000 (UTC)
X-FDA: 85528502094.05.A7BF07B
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010003.outbound.protection.outlook.com [52.101.61.3])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9B53AA0019
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:47:04 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="n8LiX/9O";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf15.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.61.3 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796917624;
	b=IjpKPum4hgG0OKlJHFHEu5oQcUFFb7BIcUdDgIzM7GVrIHO+1dIywDKpIUv+P+cbsdKwrr
	sSvUTDzUKtktWsJJ8jpPP3DhG4zMgxWVU4y5eGs+FVrr3ekShtnBS8epdb25tT0qScHutM
	h5wDo8gdJY8zZ3tQL6BkdquUm/0ebHM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796917624;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TeJAYCOsQJjc7BlI8Fr49VGCtP9eB6xUk6WRCr+rFn0=;
	b=71/KZlRiueXA3crmtb2Mq7PnWooZ9c1RJoWuWCwvVbcE7AfS1yPcPBbK07Kfa2Do6rsqnc
	hSCim5FOipQRkN0gF+uKCIzMFd8LI92Xbe3mC5hoSjMX7IZPm4Oj/XTCxTaUfZGHJwcnuU
	jTMdDHfN/b/h77pgmhZnjSrqEiVJ4eM=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="n8LiX/9O";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf15.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.61.3 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A5U85zGf6CKqO5dZDkShuP8NnVZecEGrMheSm1BS4NIuAZhCRGMvj8VCTWhP6wlVWo8zOBbfc7UOozir2mlICouaTNg3dpehvyi4ryIKgDT2WmvMnBFG8PgXuQTJp3xj8ld2I2iJR+KH6fCyCP2YjQpklSfrSY/Alp+/hxBw289AYy7WOcV6xKUBxWY8gapa6mMfzVjhG7ZZfolrTI42HpUb2vSora7jDL/2I8Liu8ZsVGdfKXN/7DYJYXNDAq6jbRkLmyn5TtPW+NFUymnVkP2852HifmAnd92Em3mrcFuuzxbiULdnU/Wg8r1hTXmJiGvWv8xW+7ZRX1qUOFA0Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TeJAYCOsQJjc7BlI8Fr49VGCtP9eB6xUk6WRCr+rFn0=;
 b=A1YiWmgylFAOLh/gOFzhUcnKjowvQGr0GuJkckKSRsUhyxwVG3GUBhZzxB0R+rJ0s+Jtsd7HGKniKWpuGUvcp9lpDX7OP5lsXxwCEN0jnQg69DcZKyQyRUzw80gILvTq+dpYCpb3j1nrFbZ4DvMMzYU8Gzh3PG5kYwqH6BGhRF4SS2Lb8jXXzZn+uQ2QtWRtdMDnxzjBwA5rn54wmjpdAApBYGS0501M6jQLx6rO0aSsnCdGMsrAIAcD/oV5zCqQIP0n9Ef/hrZg6/GCQaQPXTjA1VV0rqsZGjfwrbF2uK9HrEh+/mazFqhBM7GDSlpqGlyR8tKjtTJSwKwPQxqlpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TeJAYCOsQJjc7BlI8Fr49VGCtP9eB6xUk6WRCr+rFn0=;
 b=n8LiX/9OkzymwxDDSuuwn/nrnaYo6eTFGMm1DXS0DX9r8VRo9388VaktzdK8e+7zFCR4//zKtPu/pf99zM2xP6EqjV/l5jzZ27VY5z3l6sTu+raa5LY7FizpSKi7+T52D8aE+ZRtEliKCidRAZns4YR/FZijtiHf0X/HeZYy87zBbdlkK8w5TFOdHdRSrDoUbAphxY+VH4GCr5DZ0kVdLOhNIdecOQ84hAXyuDQmtW0LtvcT66x3cu0SiHz4gUNA2PiTL7K7P6+hHK2pLK+aNKXOVpTsDjlTQtXh0aJfJsu3ROV1qBTlAdOYLfTKqa/IGQzlr8tKffqmV23E/FT35Q==
Received: from BYAPR07CA0062.namprd07.prod.outlook.com (2603:10b6:a03:12b::25)
 by SA3PR12MB368938.namprd12.prod.outlook.com (2603:10b6:806:531::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:46:52 +0000
Received: from SJ5PEPF000001ED.namprd05.prod.outlook.com
 (2603:10b6:a03:12b:cafe::59) by BYAPR07CA0062.outlook.office365.com
 (2603:10b6:a03:12b::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 15:46:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001ED.mail.protection.outlook.com (10.167.242.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:46:52 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 07:46:30 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 07:46:29 -0800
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
Subject: [PATCH v6 2/7] rust: vfio: add common VFIO device handling
Date: Thu, 10 Dec 2026 07:46:03 -0800
Message-ID: <20261210154611.2648364-3-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001ED:EE_|SA3PR12MB368938:EE_
X-MS-Office365-Filtering-Correlation-Id: c3dfea57-b6c2-4537-d9c6-08df56d4cf8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|261021121427099003|261022075727099003|6133799003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	K/ukEKw0ZaLxiHqmJ8MOX6Vpz4H+2JGE+Evlkg2LcrdlYRmYtYFYGta/dS6Huj9AHT9pP3UwKk0vdIVQPCFk4LaT+EEIEioKuQQ6xH34RkeUwXhRFcxQA2CIOOegQI6DMbbV2CVReqxKnl+q7L/WH5UMh97sS+xTvRzBLSJVztyIAYEnPaA/RgvpBmo60o9VMK8+EE1G4cWdbxKkr657xh180sfvoOnEEdCVUVvARNUa7+9NZhRElrPyJejABqwVPcj99OQLESOpt1UWi5vIpsPej4LvxZt+/lmM6YLc6lnUeaO5kBM7kncBD8lOQhrVpCSzvK0CmN4qYmvxOhEasFPGyZ3MGtZJvlxBaAJ+P4YM52LD/H4pW3HynMrtNpxE2RtxyShit1JGRiKzG6BNDlzYEQ/2XZKwnP1bjtGvYrnuyZSlK77OJaHsgIcA8x85UXi4HHLENtN4/MtKD9/Q3T3/z7xLTMb0yTI4w+bc7BPOltk9EKC5onH+YbE5X+cX4owBPQ8pSdZ3gzndVa8WDiE+sxnIpKe+nHEzOxMj1r0FPTnIEdQQ28NwZcQxRflRSp1KU0b5gEpIlcbUZqQtWlj3TkjIDr8dkOaaEajOVS5beL5YbTBlQf2LPIR/2J8mGd8lxzI/b87nnHW3siuT97xQAN9yl+P5JilD84REw/b2fQmVGc69tiZiwkzajFPAWngM90kfqUedgEq/oaR2VQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261022075727099003)(6133799003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Y5PJdVR59fwuHHUnk1nM8qLtJdWj79u4ROqjKspd73o7gJfMZemd2lfTaa2ss5twVg/VpW435B9ZwewyPus0C57Sp3YafqHIPj+fQqaQL1hwvbAwsWfp3G7N9RMBNLA1s1IvK4ka/9mK/WUNYQ86l92rmx+PGQsakPDXsF7xYHmPDOI240xuy5KJ7gpABvEXRHfLJ/GF7pqOM2m6ZOZLSDbMFPn546FWmPeaSFa6tySa5l2DWlfCYxpZajYX18vSy+sOfF6QPcvfcYQIc2BIo+aWKWvrWam2CBI1Za6P2eb0QuTx/1hT4h4g7Zhaz/XNaXQDOVe7lOl+SmWdJu+ImAckQjVM+GPlPYcfSlf4ixkUySs3G8lHqWwbKWdY4SX+P8LmASXfS2AaxofPpM/r4RGuD5htsiIWeoS9hiyBYv454SM8avA7lRwQBkKBsQXE
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:46:52.4764
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c3dfea57-b6c2-4537-d9c6-08df56d4cf8b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001ED.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB368938
X-Rspamd-Queue-Id: 9B53AA0019
X-Stat-Signature: s1k8ixkwujbj31qxbpzj4rsekkxotoim
X-Rspam-User:
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796917624-495880
X-HE-Meta: U2FsdGVkX1+Upvbz7p+dWtAI+XGzetqv+kYA794hUx2phqz+Mys3dxy0nBtNwW96WMtxtmZSjeThaMZ5XRJk4gODhn1IV6Uzn985MV5FzXDqdmQCGoVRMFQEcGBcP+roR8D3rZaCTm3gn5Ake4YgdEPQRM+K8TdDj6ZbfN+tJMniBT69KQnCJ/QadfZqISsiMGlPC8CMge9orz1UdQcFqF/bG5Tcvr/ctcvb4xU3ydaCl3+m9Ucj0IcRd2ZnM82fUH4m5CzZ7bY4HHambEdfRmdOFnN1LTitlTXvCEN8Rmwzq39QANuAHIvOpLTyEl9C1wtgPl4DgaM0Gd2ALxTWFs1nkbICEzFGQycZcIh4ENlKgf6fzKKCjwVod0Rjg+pfZ0hRgzBG82SYgz8N96N72kJbNgsnzYoyQOh5xU4iC3+Jj5JxFAgiTK1+FSuFAebn2qiGKzE/BdX4+CIkeNjCY6tWA8C+n+xmITpx3pFUjSixUPk7QK1EQeXb+xvhRHHvAu5Obqu47V9TlEoG56bFUu+eyFX8JI91jk9lgJKXYeyW6RO/O/w+oJbvQbQ716RafKsf/pvJIruDEot/IXI3yI/aUK70WMTW74ytJwPHUuQMVyKvreDq3SGln7t66i+GTb0GjheglhkqoARdH52Psye4MgyE/ygKE9LUSrMb5zjTVHJw7JTITmV9797JLc3cGFhSEufcSwPfA8eCn1vRCS8pSlb09/I22B33B/0c8kLkb2qQuLk84NkKZXVr7slqiMlHaBOwpjOXG4JjBAu7fCX7D9RelE/POvxp1M5iUxYUvSe5sfe+sdz3Ol5WehN4yk0iNVKGHCa/xTPdTTm9QGUFunOhURHp8xz1gpe/eIDxKVH3aZyccgZXWYx66SMys9WhqC9Q9B2Zg0Onjzjw9xGV+Gwr441tokjSupSSUYnR8P5R8vCemV9m5iNYFoElJvBFMj6ZYDQZd7VfsoW
 R6k9HX78
 HdRAdoJJFboblVk39U9XGyBVl01gphuCB1Olc480qoysvWPKhx1FRWEumM47KvG50O9AN+Gxta68W1uaBkUtuHedOryCSKWPdlidoeswpgQt45P3pre9fSiKsFGniciwUhppbuZVQhXPug6rx8o29YyWOnclTFRiMjf/4k/l5C2CFhIxWO/RgKnsypNoypXt2d0BwBzi0Om5/N2taCHkpNypa28XH8ek5/YOOQDO0s2OiR1HUM5G4bPHxXhF4mb6t0foTVj4tRH2aYltIQk1bkuGP/19yuzS14LAAg1upki85JA/yGBn6ZWXguHjby5sLB9eo5ckQA08oZhbQNCNJjA4unA9qCdbxMMZvrqFDHEriBzrKyvorji936gAlevYeER6TmGBENCR8sQvUaRXobD23LkwweShnC3BRB1H+cOEynBAfnYiC1d6ZobyXAsxfBZET2Hs6RriB3hUH8g4ciB64RixagV2M7KoUCDI75nSYDnGDEkoq+VoDRtQrDNgmRy16OadIQxrxUYzmMIE4zSdau7KTZMin452ZwbGk0G65z/dFV5I1SDiZeMe5S4mQ+wuFfG3z78lcI6hX4St8i0LLWUxPlm2IH6Hhn/j1v0OPPjTFQj+C2dlkv47IYz2Ls1v4/DbvRvkNEo9GHtizwFFfD8j/tCy2bUe0DRjBcfliQ93gRMOCLvuAi2TERwtKO+pblI2MGHI1QVRthoE/tVyJBT8R8BlU9gjL1aXhcTXvp3oOdyWSIrR4i8WgbFLeGbcjmObKoClKOx9WKThpohkM0Tq1bnxf/+3qOj9h/ZvdXK31kMZqkWzZAYree0wFOFUQaqNzhFAEdPrnkt6BY94h9OkOX0Z+p/CQaBfA8kI3H3uEqrLv2jivFCJnuQzHTZPsM67JmDEyCxBCvYHVTgs5qBZTQRPCUnV1JTXRCNfY6bfsgBxKOzqrNyja67rEvAQMEiZSydM66TOKcus4UTAyv8Rw
 ViG0BFne
 a8Ptgdwty10=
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
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 MAINTAINERS                     |   3 +
 drivers/vfio/Kconfig            |   8 +
 rust/bindings/bindings_helper.h |   2 +
 rust/helpers/helpers.c          |   1 +
 rust/helpers/vfio.c             |  12 ++
 rust/kernel/lib.rs              |   2 +
 rust/kernel/vfio.rs             | 362 ++++++++++++++++++++++++++++++++
 7 files changed, 390 insertions(+)
 create mode 100644 rust/helpers/vfio.c
 create mode 100644 rust/kernel/vfio.rs

diff --git a/MAINTAINERS b/MAINTAINERS
index 49b3d2d26e97..6d3953e8d905 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29361,6 +29361,7 @@ F:	drivers/vfio/cdx/*
 
 VFIO DRIVER
 M:	Alex Williamson <alex@shazbot.org>
+M:	Simon Song <xinmengs@nvidia.com> (RUST)
 L:	kvm@vger.kernel.org
 S:	Maintained
 T:	git https://github.com/awilliam/linux-vfio.git
@@ -29371,6 +29372,8 @@ F:	drivers/vfio/
 F:	include/linux/vfio.h
 F:	include/linux/vfio_pci_core.h
 F:	include/uapi/linux/vfio.h
+F:	rust/helpers/vfio.c
+F:	rust/kernel/vfio.rs
 F:	tools/testing/selftests/vfio/
 
 VFIO FSL-MC DRIVER
diff --git a/drivers/vfio/Kconfig b/drivers/vfio/Kconfig
index b9d6e1c22aed..3b8a647d8ba4 100644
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
index 3791af0aadc7..a5781bc1ea85 100644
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
index d62c7be1ca7b..520df156283c 100644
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
index 000000000000..f1b371554b43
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
index 1ab41129d557..6cb471b386b4 100644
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
index 000000000000..1744bca3f70c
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


