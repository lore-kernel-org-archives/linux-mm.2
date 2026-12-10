Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D139E606A688
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OnAmBnpy
Received: by kanga.kvack.org (Postfix)
	id 9E5186B08A1; Thu, 10 Dec 2026 10:47:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91FA16B08A7; Thu, 10 Dec 2026 10:47:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E7386B08A1; Thu, 10 Dec 2026 10:47:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4F4D16B08A3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:47:27 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C549914075B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:47:26 +0000 (UTC)
X-FDA: 85528502892.18.65B0160
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012053.outbound.protection.outlook.com [40.93.195.53])
	by imf13.hostedemail.com (Postfix) with ESMTP id AB4F120004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:47:23 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=OnAmBnpy;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf13.hostedemail.com: domain of xinmengs@nvidia.com designates 40.93.195.53 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796917643;
	b=IbArN8aXbCynUh/XmgScM/A7+xtATGmnuQb82IhJyGHKY/97MrRp5CY5N1gaRkuwva5r+N
	qH3rLq9e9VICuQWOw1651+1RI/31jXsCEGFtjg6pzlV4SjgPIBuanBujZsPs8wom9kHK4M
	N+D4ZQLH5GbOLBRK52E98a34fODQh2Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796917643;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EiFwAY776Re0nM7eQBWN+qTqEXuylEf0mc0b6spexn0=;
	b=2p1zuxfePkUVoiqtfWW0P2UyrV65ais4Q47ken/P0G09kmL4ybhoHEuIEr/BxWaEY3CSZ3
	pvkavyw3Fe6VbfN2bzezQnVOpou9hJzJOk60ZyCNrwpcFNwAVUkxjs6e21VEpkqlLlNwz+
	JGPjrpzHfomB06HPlPxxwo0a/cB9UBw=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=OnAmBnpy;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf13.hostedemail.com: domain of xinmengs@nvidia.com designates 40.93.195.53 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a5CjbJKNh2po6g6iwcnrpEHD9Z7NlohJ3U/e8eLEPR+EFxDMWPDrtVL6Dq6/J8Q7nXQf+r09LTw7+Gfy1P/Mhm4Zee9x6zi+m0XtMuHnwZQ5xlefXSTf/KceQJjeMvev4wdx8lJ346mVaf5Gt8AePc/8ubXG30bzbg2Yxqj74sNf2DgJP43zRbxGYlvbOv0Kp78hFYEbY9Jy9gvHRQ2bKIl75eVrcKhtTYH+moxCUuqDDaPpP2jj5gpz48fGEZxrhLcz4Eu4wIcVf6P1YTS2rCNnsVsmdcXm220vrYokW+oqsqh0QNNWr5CbXzbnIP76eIbpo/HSs/Yj7G+jHKrvjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EiFwAY776Re0nM7eQBWN+qTqEXuylEf0mc0b6spexn0=;
 b=PuEbCW7WJO5d8FsRNjm/46Yni0A7uHDSjIGaUoLqUBJmiFEsqqZKHMV05WyKiZUFwL6XFFm6NQHHdCa+QHrLw9Y/PTFsYSBwczrwSwoRH1vWfeokbgzKfQFMMFpCAL4Lu6efu+lvlh++syVyeNY2R5Wp5ASR/gfrOmUgapOfQnZG/mLDpZC8piGL9L6RbujyoWM5o/nWSKMQGWI97Akw2V/XvXrnTA8TTjANdSo7MTNbRVDKxdXzqcKFXe7p97lRLn1BaWS6bnDOAiHWIGvfrHImQAyMhomF4krB908as7DPvk8PbHovVT+yzlYY3bJV4q4KhFEHPShbOMOvJuM60A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EiFwAY776Re0nM7eQBWN+qTqEXuylEf0mc0b6spexn0=;
 b=OnAmBnpydjCH5dTGpzwst3J2j85LzzXu7hXwt6N4wRRCRfTDwFhmX7uG318ryJ0Drb0VtpnmnwQtBWVZOKmo1CHlAIQnMhT+OqVFsObyCO5qK+YCyk4Pku3ln4tde0ROZLBlSOJTmxBYXcM5AkhD3srEXxfW45YQNnnE9j67gv4fklC8HgcZ0ZRt81a6yr2w9zwKnWPLIDe6sj3m7Rss50KgKQ65zuGXDzB4KDTHsOpP3YuE1dtuaoWj6UU/5u7T3HtUXlpw184w3dNyqhjekTlUWplHKs8TA4fkqsQVvKziq3DqhzCJH+1YruEuczKr9BK+vC3Uovh5b0s/fvuqdg==
Received: from CH0PR04CA0050.namprd04.prod.outlook.com (2603:10b6:610:77::25)
 by PH0PR12MB7093.namprd12.prod.outlook.com (2603:10b6:510:21d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 15:47:00 +0000
Received: from BL4PEPF000003F1.namprd04.prod.outlook.com
 (2603:10b6:610:77:cafe::30) by CH0PR04CA0050.outlook.office365.com
 (2603:10b6:610:77::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 15:46:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL4PEPF000003F1.mail.protection.outlook.com (10.167.249.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:46:57 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 07:46:31 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 07:46:30 -0800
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
Subject: [PATCH v6 3/7] rust: mm: add VmaRef::size() and VmaRef::pgoff()
Date: Thu, 10 Dec 2026 07:46:04 -0800
Message-ID: <20261210154611.2648364-4-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F1:EE_|PH0PR12MB7093:EE_
X-MS-Office365-Filtering-Correlation-Id: 570bbbe6-2a9a-44ae-c8aa-08df56d4d2c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|376014|1800799024|23010399003|82310400026|10067099003|261102123227099003|261021121427099003|18002099003|22082099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	t8TsCzCia27thpNEx/vbwEOIIdpFg+Tt+hFrjh7bYX2y+Piehh6mqqTH8FFhULMnuX1yK1FIOhqkeq/TWSJO2iXYoFn7EHogGWjF/v4gYr23adWqW6SYreAqZdtuZ6T+u1O34OYNJBY5CQellamZ8MpW8hqrk76CQqD8ziCQCPM+/I+G12VERY5LnWTpPhAFrlWD0KcqrKiKvYXWOYw0svhIDZjygwui86NLZjk8hhCtBIwiMrMKuNSIhp+atPXNU2woPVDBja6ybcaQJTLIgsTSeV/hxe/UmF89dxDAGE7f4loVE4ij1CwRYvmqrLj2TBO3YPgv+DgDmSwCY1jJPPbxu/3/1t6F03hxi/+auWgUI6wmVehMfAnbhWkYOdEQ7ufNCOvzjHuiCBqUZ/trX12ghVFkFFk6j+xCqxVzGd6osLlCAlj1/Gfj5gD8OK6aR/xDajYsnQ+VkCUnpWMumIb0cw05cE9VYKGYnpXF4cwt1eUbBDDSacSiaGs0pGa2TSnltAIibjzIC4Z04IrtINMBygQpA3HgupN4C848cN1lAL2de1UdvP2IMcK15pwDB0vxuAY4l25SaZoI4JLiRTj38xOZGqKrUTnoKnZO9af6K9Yq6e8R3/Dm+MDb/msQP/hdU4GeLsUgUOGUCGa9BoKaOBVUef8FOWQCXUGLivLwBDDYo/yGnDLdyiUUtpfObRZqasoDHMi5Whuoq8YjPw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(1800799024)(23010399003)(82310400026)(10067099003)(261102123227099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ATLnJ6PfRaKh3Cad6WjQJuIB1fQnXZYwp3bfTERz4Gt4GdCWIMpqv8DmvK1aUsCgCVjtdeDsdVwTZcEr4BKhOBgQ3tstsGYO6p2Pbw1TWA3I8whaGcpVZfCtdceoJP1gLJmm5+pyqUN9o+S3QeAH/wvJLoY00/ru4WjvQKLD38770GNlt6TnGhz1cM5823ZEH/5OQ9rfZfYwZsGzhk5pR4kuWdI7/VB/Qmrz/wl6sOhHO6TpbHTFf/hy1lax/3Hmk71i0gV6DKjc7ldxifWc04NfwFD83yrEZufQ7pKe4HEHaCRp2DXV3wXA5HgAgr08eAKzA77pKyYP7qT+mp9c4pfztRgOqGc12XrvKWuMDt3yZ12kSdFTb9/2jdejrHhU9TumGeEWRZIwYI7uppMDIxMGyGvhisk7U3wtcQ39D9FZiByrm9K9zseDNwiUUH5O
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:46:57.7541
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 570bbbe6-2a9a-44ae-c8aa-08df56d4d2c2
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7093
X-Stat-Signature: 8jakzdg4mmiispaqega8nrinu4e3eegk
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: AB4F120004
X-HE-Tag: 1796917643-966427
X-HE-Meta: U2FsdGVkX1/br4Fq2u5BRKRnV7FoR0ZJEckEciT7w00tNm1lNusWePMiO7SCaNEDx2rosmpJrrmKZExHk8829P36rUPLzS9gg1hUjgmZqtuySgdM3z1gaU+pUMUeEEpu+NJtvXG4vFaqxBJuaccupR6STvX4/QPj7dpqgdieOe5dZuj+wPYrBEn2seqlyHHijgMbsl7KflZ90BKBjf6Ibp738sdJz7JkxnBc2JldzweOpllhzcLUKAAAFtqNLWhJmerbMIOQMeP07glJ9LNib8SuN7vqlrm5wd6e1UwCqWxWwjn8l54oD1U4oRq2/KviiODpIcMkoGyeGVRbX+nqHCT5QQ3jKetgpGT9sRVB0gY/Tr7m0xoMEBTGgNDg0CE4Mt7B0jfig9IXFewdYOWJI5JBCEWe5hrCLMuvZOgMbX30W/1qoA7XLhDdDPOb65jWIbiRi0dHsflPc3nj9P10ScLVC0o1xrMU5FDpZIR4iElxswOjxp1RCks3NJ9dfKtmqcSkctYT8TrVn6+jPETC37neQg3o/4d3esHwzoKyPR/o4jZ8TKurBgy4MeaY88YS83QYc/680WlL5HgwLl0wSOK8gG7Yi1nKNviQwVhdxVlMSOk/u4OlBLCRoMGT/gVoIFggCZSmUMns2BVx7K2rMHL09TSh5mIKvJvYUWkURiYgs09LWVW1jHzxFU0b8eAVE/g/yPn+CUWE7D+jahS8/HNUNyAS4MU6wJNkt2FWspJj3kIvf4QZnIH0IEGHjXI+NnTJor+ts81idJVRXqW8kTGQZmu8R0/6Q4FQII7FUiU1odX2b/wp3OMZFaJNdgm1+pkkgK9cps0H/F4jhfENp93kniqI6nJ/ol0qdZ/VY6+nzZ0JjQr9tAm0vFNdjphETJ8G8v0iJKkYXS5eQaT4YN6jKPY4BwsJnZR4S57qEQNCgxzPTMXhhl6nLWdpLsjGMZtOd94GP+9rSN7XxAm
 X+qJr9fG
 2Zyw2BnM7j9xS7L4K5d3i7UmHbt9KTCG+HATMp5YNLilLpHdtMiyrA2AGLbp8YtThDr9FEzdbCDWELpvRDFxZuPUj912DGl1yOqY2yInSn0LagqFd3pbKSemkzxj1u/NLL+oIMbP2uWuQLzF6/cfk3Nk3YK/O22XbOTd9+xVElgsV+98vsPlSeoC4Xw2PbT27XK3sd/sMWM8GJdOSWSav2L6gWnyC3plaJg/HKhiDZKXgvdDkUomXUu6lBYuQ0ITEiuoiEYOqTEXoTwYGr2gTulpMNAwXZYlgV6aXfIh80Q94JV2kGFgSIZbKyTtdtYhiGciSK5i4BUn9XBaKOyCAXJveZJ55Is2B0kiIM7zWplMqgkCXq5THRFZLN9ekzi5rRGxscbpIKUf3soZwvLh13T1/iR/YMnCrdPrLS4ySaZa0WbFELwkSMkXLf9Z6a2RoN1+gtWOlX9MCEdf1sUEfvg1g6+IcZRxynQ1wvRLYt0DDudNSMm+kosGlW7b/09lTeLYSNJ62oBFD7hkDzrui6wk5C5sBpE6eieer3rfqG15MfaqOnOGiJxPzXWJCAQ0n2n2jxhMibZutujroSs+HPk3lMkp89/NDzc+Dl7P+/SWQV/593IKZg7TmPYQsEY73YbwThDgaqPnbj6JuDfW8wFfhKYLigNEEq/sVHeRDBaVhB5F3gVQRyjy8bPutRD/TqYKlmZozpZnQelBxzZ9BtTub1IqnCR6cbFgQxBDaCtPSPM7CvqWIBrJuxUv235KApTLy6lB8o8qIPTYWyg2mVnUQw2ozWaeMNQc60YE3pN8akFqCTZRNat5ExqMoK0HK+4KW0jQImkCnEnGjGRs8mhCu+BnG00XGKVVYgnHOKCj8ClAeKTOgp93Eg9CgoWH0R8PwutYqpDADBdLPGcd3K+Sk3MHy1i0ngssl8S+7gOm+8GrAFB64tmvpBQ==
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
index 63eb730b0b05..b0210869b757 100644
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


