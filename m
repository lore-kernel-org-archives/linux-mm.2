Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A184560A2616
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W/zgtMsT
Received: by kanga.kvack.org (Postfix)
	id 8F9616B0897; Thu, 10 Dec 2026 10:47:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AA2B6B0899; Thu, 10 Dec 2026 10:47:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74AAB6B089A; Thu, 10 Dec 2026 10:47:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 25C746B0897
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:47:04 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A9FC7A837E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:47:03 +0000 (UTC)
X-FDA: 85528501926.13.2B36169
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010053.outbound.protection.outlook.com [52.101.46.53])
	by imf08.hostedemail.com (Postfix) with ESMTP id 90E45160009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:47:00 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="W/zgtMsT";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf08.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.46.53 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796917620;
	b=yeqeimnz4SWIExyvLZyfGDwUneBJIjFT19I5euTNCrWElXK7icqsS06B7ZIfH6jqbunVjp
	RcvqPEGsChYT+kS2P4lXlCrr3L2zjjilj2S90dv+KpSrcdMpoNhFEgWaX3momogTbrXBMj
	Vc1AOIBEsIbdRt8Lv1baowyMPtmixKc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796917620;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ZP/kD2JAlcyQs0f1mvRkWZOKhWUqTWgUNpLjxft4o68=;
	b=Hz2NAPI1uSZG1c+jGI8phFUNE2kcS9mkzn10dsNCkvPiIABsSUKIapSJJTvBIgDw23IWaQ
	T7NY5iZ6M/8e0M57kbwqGTGMDA7dZQiqCvJoKrXtnrr3N2XeEW7sRQ59Ed5hW3WY3UY/l4
	RnYTdrmjSLL1MZDjh44zDeQcmvHTUno=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="W/zgtMsT";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf08.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.46.53 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eK9BlC+bayyetygmBWVAO0Sdzps0Nmasyi53kjQVd6Ipy1JRhfL9/akrlVk4hXQ0VW5wwmoXMh2Aq5yY6ZvHGSpwhf0ZGIQBcaIEGRU3RlJegdez8RIYQdMUsl2RvMyZgGEKi+A/CEkugbR4bWj9Fby9ENf2ya7jncgHOZrQx4QxN9Arr7vs15ZJrBUYSn+xP5mXtjC6O1QAOQmqyyLdBmEk4CP2jvQRVe84eCOFu2PvGDejghY5Co4BlOUhMgXEb1Vwy+BnE1kEMzqK1hVtbbENu7chLXKoWZ4wIdiHjztbM9e92DJN7DDvyzSIuA7b3MNgxtcIBuRDrOnC02X7gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZP/kD2JAlcyQs0f1mvRkWZOKhWUqTWgUNpLjxft4o68=;
 b=SrbMkO1sDEggMiyD9eUeuxWeofqOc6Luzqs+QIcyFVOrWPnJ9tYhMFW3AkvNn73CR1URgE2TjdbDcJy0U3L10US6qo+UuBa59qG2aOdsoLh0IRfLag58NI5VrXs/L6l5LUy/hg/U5g+67h20VgxIfGiXBDc2bMxDZB483ip3p6+OokXfhJkJRq1RY9ly9oU/QI1AuUSE1lg9OAIaI727hLGdGR/+IZ/2jF0MqV1+s733HgCjKISBNp/MeyZTVUZuC41bKfM6PS09lyFixYHzHFBuSIbovR+aUVOIa0fuwn+qwpaHq6FTyyqFfNKEnUu3Mry7w8CR3QcP1Xs1deyG/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZP/kD2JAlcyQs0f1mvRkWZOKhWUqTWgUNpLjxft4o68=;
 b=W/zgtMsTIf5LLOw9ntBG8MupLSBo/VKuhmS8IxBmMVsoEz1I5k8OdIOx+W8/0geNybv447DkdDVb/a7ZCfIc+EZJ5VnuqOgALwL4mlqK8zEqD3cW9v8h7imHiB/hiTDD08t0+vpIppnZ/+FRMaumFWSZhYNHuwuOhTsqxXCT+p2fLYAGs1LwN9K1lkcBrnaFiwDKfCGeFT1H5n6ZFM4HXZ0Byzq6qADB/wo/g/yWQaJO4cRFbYsulJfqZ5ROg4deCv1KAqBzweG6VwUuMYnDjMWZZYEE9BmQ72jIYb8Au2B66Bm89qt59xe+XCIgblJIJHGzqrJpc4HzY/skQAHnIw==
Received: from BN9PR03CA0775.namprd03.prod.outlook.com (2603:10b6:408:13a::30)
 by FT1PR12MB225387.namprd12.prod.outlook.com (2603:10b6:170:37::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:46:53 +0000
Received: from BL4PEPF000003F0.namprd04.prod.outlook.com
 (2603:10b6:408:13a:cafe::51) by BN9PR03CA0775.outlook.office365.com
 (2603:10b6:408:13a::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 15:46:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL4PEPF000003F0.mail.protection.outlook.com (10.167.249.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:46:53 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 07:46:28 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 07:46:27 -0800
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
Subject: [PATCH v6 0/7] Rust VFIO PCI support
Date: Thu, 10 Dec 2026 07:46:01 -0800
Message-ID: <20261210154611.2648364-1-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F0:EE_|FT1PR12MB225387:EE_
X-MS-Office365-Filtering-Correlation-Id: 2db86520-4329-497b-438b-08df56d4d037
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|23010399003|1800799024|36860700016|11063799006|261009223027099003|261021123027099003|261021121427099003|13003099007|18002099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261102125427099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022113327099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xNACb7oWxcUf27tLLNEIQTQyntc/xqzxFCzQcrtrx4cdNr28qGuJumATCd0nNzvGNs18HDTeyHqDHE6C8t6A3izu5IKPWAP6RV2e4DlB6e+o1lD4G1bTHtbZfiH6qqZ0ZTA4MTcH0TX886t2XkFPAmlfH6U0Nd+aupv9pPyZP3vwKGqE73uDYsROGJ209G1YfiPzFdMFjVq2INFljpvDdQtOMpuF8NmQMovLE/w/CSNQmamZeufD2yC+Sn13SaUyTKQI3PkhFn/2MB01p/DRh7UymFwrnFVc8IP6uaffcv2QacNWVKBCnnoyt1xO0CsdZys7CEUMIVE6EuBPLTJXW6Gk/lFezmfczzRWOT0wYFJm9MKSJKdzc+3OcjI9csod/XsG2B6uJJz8DpVWFgHW6rICePDICI/uyyY/xYtO1Xxp+B37aM0F/ffl6bGtdl5QXIXI9BaLYul1lRrFB3eSU7V3ZVSe+tUKkfdscjkXss8KnDdBjLdYJSeY1nSM+kNjB8vfPudM29hGJY+aD3p0HmMoxeq0rhHpjy2j4zAfSzPZ1l2GcCXce5YhseiBXKEXq+Zdg7ZNEdLDYOBe/H5zOTxf708Tz7syUOcdEVrRgPGO6gLNJzSGpFnhViGExmfpL3s+k8WRQBa2RO29lZAy15QGHM/htmn1sEbg+bz7bThqLmp0Lh0/G+yHy+ERgPAYkx2vpQRp01H44UnxZ22jxg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(13003099007)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261102125427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022113327099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7b8hV6ENrZsJP3YfYlxlUv6hafPHNi84u7D8HSnCn6P7xAg53Xz2stM6CZjAZ7JknwFafKTUKfZWF1PtXjvBCIDyL2p3uAGi7SbZYqCz7WxEhu4zwzsQvkT4bEyB8t7Irptcj+CHeThBwt5hFBXSsNIPrKevEg9SaZpBYRJdjBbh79q0F3LgmW0e6dZRMEONpaoKa4XgYtoxu5vMU+zTWRFKVcyrFfyLg3GKIomveYFL+RsBwnJ7hEdtA853QpdnRmHu5LaXdwUAPt3PYN2mZn3hkWD8++bh9kpT1ClY1gMw8lcCiZAA429zQZBVK2PfyVoXLOcAgqOmpfNdEHLP8v4QKokNaO6VCbYFYH/dVpoDTyPXa98nGJBLuEc/DvVP191fb56bzxckRbmjoxAFyvIfY8iIXbBte7zNWoHMgmdC/Wg+GdjdYHFKkUKi4nwU
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:46:53.4850
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2db86520-4329-497b-438b-08df56d4d037
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB225387
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 90E45160009
X-Rspam-User:
X-Stat-Signature: 4bgwdzcdqht45sx93t13gik3yoj8idse
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796917620-247101
X-HE-Meta: U2FsdGVkX1+dcHvlPjK3zidC+EHzmKLk5DYxsdUHtM87NNo2ViZftEs75tms+XJFo+mphw1X5wimDShopoFGxJnX/xgCV/mjt6XhiuFJyUdUa4hgRIW3zx82DV9pzdCAU2OxTP0JVljyHZO7bw0FuUu7gEbtS8lsndjoA95kIEsY/J/lyreIKjecLA338HDN/b9oZVXcTze/wApbFnTnMuwrwaEejsxbWESz3nCf9mPuE/EwnifG0AN+zglA2NWtFuN5BMMgDDeLViYvC5TjTx+uLnlvCF9Bjawi+BybRNn6FtcUsSu4EQFnY/aedAbuFA058KYiQx4GegU8NYb7SLCfoQ3ey/Rsgo+O7o5Ti8E/dYGaJ/Z62lrgc59HNngIN6N5yuONXAojx5Quo3g4KosDIK3Li2xwxwKawLy4vc1UhIS8olx4GcIq56bRNAQwzO9uYDEdf5/3J21/NnczU1uEREEDdPj2IlWAg3+yc405LvWsdmgmhWVV01v+uMuGOmkRGmk4d7B7sDgKcKMqo2LHKpenPSTe5XAnuMKQVELCPuLBdYFwfDdqjozP+rFcid3qR9XSW33eLAxWeRpNBAJATx6CRdDEQ1B10Lkx7Ln1CsYtGWqspTSe0+XmHB0WDD1FY/VJ5/t+a5f2Cz5oMLk5EK+ZaYdXtPus8sCURPMtQy6uqLvbDOqpwBXTJtGEqYH3UA9r6NBX3HvZ1QXixsGzuSnl1VR5u/uf0EutLuBnD0OJw4Iz6zfW+cn6CqCJg4BYPXsqSZ+Bt+simTdchn5IMCX8g3WvfsK/tC46FqnsgBALK94MoegM2c6mn9/c/9q5QhZe11evcYrLnj9CAPgpy5p0UKOgKFXItq+BOG336/fINnjM1P9w59+mRMi4nocJ7wNiJYmqTXJGvww/olM7QpxPxkQ9VOuJ9lghDowy2H4/L+M8lmpQ5MWpUHvVmOYTxK6EvkjVkOH3sS8
 ZYr1kEK+
 q0PL7JHNUM3ddlFMop2UP4B0fWqnGCMzLzsEmux6AeX2M0nn+LLGYYTgWafseQELKEk1HDPn7K5NyX54oaciOyFdSqfVBnBGZQSwUo6EQ6kvndT5qWl1zax9p0ZJCjyQdBYC6N5trOFjqTzlU98kNAoYjZ0X7o6y7aoNObLplNW0fJ2ECk0IzHHl7v5S+/b4RNs8QAk6Vk2WIX6C5hCzk/RXK5L5HNcFzf9sj8Pyf6+W4+jWuSvJrhZ9jCwHeiOSu8sVPQattK2otbv+MJZPMPw+JbMxkFiRjNZ86qXot7CQmkdGgVqGelJp+bxf43WDDf16wBKQ46c92T8FP7furcCKamCSjX+izAJojM6qa0y9fHrsRFyBU4jZ7ugVFxAN0JbPqC/fe1qiOiXTgbtYb9nkaj4N6dwcjOgrjB6+61Z3jVpoDctd4k/fOs/5v/1UoP6x5/ntbr/b4Du2H3cx7q7v+HLH9qJRrLut0dusNP8IDTcAr74D3MofRDXANqSq+cRDfTG75su1ReTrF7r5EOdgPnygt/OvPihymf7Mhiq6AeDgwkon7ru9En+se8mtoBZ+2MlIreFXSA8SJNXCILZ698B7dpq6T4rumrYkgNpXFqUyJO476cK8RD5bLSzEVjgkxn4NiNCw6SSzWEoiLsm/vAcQ7R9UdKcaj24KfAxn+l9Czy4tqDqJ7K4gYMIzBG3AnHlHUNCoJ5tnXE37l5Prpd2NnDd8oLgLMguqGDJJxdXKpneGQ+e5/yMi4wvae1WOpowRlZasMxuPUHff0QOsZWSUcG9chN/vEYUHTusYKUSNE5hilHL9rKZtxpBSYf1x6fUYJIf70UAIjKt2ca/srEkrNsV0WJ65XhY1nDBvhHlD02Rpzhln23LssPoeRv9vIzSGHR4ruWVVhOybcr/1PE7cwlim8GRC2kZ2P7L2ua2/OrBJ0u6ACpbVUclMXkkI6A3DwYBIFnJikSmW14CNUACqh
 5PvXcxHs
 9BfJEDUfEm+qEJVyjtu5Kg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v6 of the Rust abstractions for VFIO PCI variant drivers. v5 is
at [1]. The NVIDIA vGPU variant driver that uses these abstractions is
posted separately [2].

This series is based on the next branch of the vfio tree [3] with two
dependencies:

* The driver-core tag pci-sriov-7.5-rc1 [4] for Rust PCI prerequisites.
* "vfio/pci: let a variant driver report the size of a BAR" [5], needed
  only by the last patch.

Runtime PM is still not part of this series. It will follow once generic
Rust runtime PM support [6] and PCI bus handling are available. Until
then, vfio::pci::Registration keeps the device runtime active while it
is registered. The two !CONFIG_PM helpers in rust/helpers/pm_runtime.c
overlap with [6], so whichever series is applied second will need to
resolve that overlap.

Changes since v5 [1]:

* Keep self.ptr in UserSliceReader::skip() and UserSliceWriter::skip(),
  and make as_ptr() public (Gary).
* Add RUST_VFIO_ABSTRACTIONS and RUST_VFIO_PCI_ABSTRACTIONS Kconfig
  options (Alex, Danilo) and VFIO DRIVER MAINTAINERS entries (Danilo).
* Borrow open data with ForeignOwnable::borrow() (Danilo, Sashiko),
  release DeviceBase with vfio_put_device(), and mark small helpers
  #[inline] (Sashiko).
* Split pci::ErsResult::from_raw() (public, documented as for PCI and
  VFIO core code) and the pci::Device bound-driver checks into their own
  patches (Danilo).
* Store reg_data inline in Registration via PinInit with generic error E
  (Gary, Danilo).
* Keep publishing the reg_data pointer in Registration::new(): the VFIO
  device is a separate vfio_alloc_device() allocation, so it still needs
  the pointer (Gary [7]).
* Replace #[cfg(CONFIG_PM)] with ScopeGuard and !CONFIG_PM helpers in
  rust/helpers/pm_runtime.c (Gary).
* Define the IOMMUFD callbacks as nullable bindings constants (Gary),
  and use as_char_ptr_in_const_context() for vfio_device_ops::name
  (Gary, Sashiko).
* Add Operations::bar_len() as a new last patch [5].

[1] https://lore.kernel.org/r/20261204041727.4021092-1-xinmengs@nvidia.com
[2] https://lore.kernel.org/r/20261204144900.286240-1-xinmengs@nvidia.com
[3] https://github.com/awilliam/linux-vfio.git
[4] https://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git/tag/?h=pci-sriov-7.5-rc1
[5] https://lore.kernel.org/kvm/20261209025018.1786193-1-xinmengs@nvidia.com/
[6] https://lore.kernel.org/r/20261124113555.2480381-1-beata.michalska@arm.com
[7] https://lore.kernel.org/r/DNEJSKBMT41Y.3VPGE58EAZW8L@garyguo.net

Danilo Krummrich (1):
  rust: vfio: add PCI variant driver abstractions

Simon Song (5):
  rust: uaccess: support bounded forward buffer traversal
  rust: mm: add VmaRef::size() and VmaRef::pgoff()
  rust: pci: add a conversion from pci_ers_result_t to ErsResult
  rust: pci: add checks on the driver bound to a device
  rust: vfio: pci: add Operations::bar_len()

Zhi Wang (1):
  rust: vfio: add common VFIO device handling

 MAINTAINERS                     |   4 +
 drivers/vfio/Kconfig            |   8 +
 drivers/vfio/pci/Kconfig        |   7 +
 rust/bindings/bindings_helper.h |   3 +
 rust/bindings/lib.rs            |  78 +++
 rust/helpers/helpers.c          |   2 +
 rust/helpers/pm_runtime.c       |  17 +
 rust/helpers/vfio.c             |  12 +
 rust/kernel/lib.rs              |   2 +
 rust/kernel/mm/virt.rs          |  14 +
 rust/kernel/pci.rs              |  43 ++
 rust/kernel/uaccess.rs          |  42 +-
 rust/kernel/vfio.rs             | 382 +++++++++++++
 rust/kernel/vfio/pci.rs         | 969 ++++++++++++++++++++++++++++++++
 14 files changed, 1582 insertions(+), 1 deletion(-)
 create mode 100644 rust/helpers/pm_runtime.c
 create mode 100644 rust/helpers/vfio.c
 create mode 100644 rust/kernel/vfio.rs
 create mode 100644 rust/kernel/vfio/pci.rs


base-commit: fc7e17f25a5c45af2d5b2e377d7766d5cec16e1c
prerequisite-patch-id: 97378bf97b7d7b33063b15d291f29336f5e33af6
prerequisite-patch-id: 18a120b285f8ab19b36c05553f440723e142762f
prerequisite-patch-id: d6e9b7b55583e4ac23e6b32755c2caa718d1f9fc
prerequisite-patch-id: d7b5038d55b0ef7303a9ad4cb7928a64350d67c7
prerequisite-patch-id: e4e776f2c89d2805639698e2caaed214261bddc8
prerequisite-patch-id: cd390362d03adb3d760e4e5ccbc124f9fd939710
prerequisite-patch-id: 350ec30adfd0a060cf06bfd82eb1b38837a297db
prerequisite-patch-id: 177e11ebc6134400b5d890842ea0c54131e87d83
prerequisite-patch-id: ede40247c4907353e79f45407bb03fe30fbc3eaf
prerequisite-patch-id: d1d04f243abf4198210768d9c3ddaeb9c35b9bba
prerequisite-patch-id: 42d556b450160507fea8f0349dc3232a30acd2b0
prerequisite-patch-id: 57c6b97068bca6082017a55577729d98c4894e08
prerequisite-patch-id: bceebead1256fb5d1852dea62c6eb821dd1f97e2
prerequisite-patch-id: 0450f07d59d7b6de69d53973bca9fcbe4000608d
prerequisite-patch-id: 73128f0b699eb12eb3467322f0a8cfcb1b72e2f3
prerequisite-patch-id: 17ad29218ab662e1169573363828bc254c2bc7d4
prerequisite-patch-id: 450bc0fab21d806d2f1d3d8deb4986eeef52ebb2
prerequisite-patch-id: e532f2ff4a444a40c40a460d9cfe6884274d8962
-- 
2.43.7


