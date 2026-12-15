Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76829606A6A6
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ezf/BINL
Received: by kanga.kvack.org (Postfix)
	id F0FF16B05B9; Mon, 14 Dec 2026 20:25:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9ED56B05BE; Mon, 14 Dec 2026 20:25:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC3D46B05BA; Mon, 14 Dec 2026 20:25:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 98EDA6B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:25:35 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2969FA8E9D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:35 +0000 (UTC)
X-FDA: 85544475030.05.090628E
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010050.outbound.protection.outlook.com [52.101.56.50])
	by imf26.hostedemail.com (Postfix) with ESMTP id EE64B140004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:25:31 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="ezf/BINL";
	spf=pass (imf26.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.56.50 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797297932;
	b=FcPd7ywAuHIwvpKpS2om2jarSg3C0z/w3jO+ATlkDQM+p/d6I9uBYejVlzPdSeZLtifpVI
	qPf/JyhEth3T9us74kFapD5darTyLYlwoIy8jKeJJukzWKq+zNjhZG58vHav5QNwjZ911R
	6BOUj53KZpnZVU3OSHkJ0XLPB70WhlA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297932;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LpEXRsN5JxRCcYe6Wr1/hBqI04w5gVgPHfK3pPqgu/U=;
	b=Ks1+fTxOI58QeZsKwhTjR+qW04ifeOJXCI3DcPhJI3hTOHrpDePfdT0oVn9IDAWD02XrKk
	SVnGuh+ZR1vZOy9r3W4gakSVHJoDC9l3sssD1WK6eNQDrBJccNk+s1OrSwEjb8XDTRK8sm
	ruVRGvwk4VcAp+JS3A9kzRxQ9ae4lmQ=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="ezf/BINL";
	spf=pass (imf26.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.56.50 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g+t2t9zM6RykQZNVrSCDEWsEykfattdo3LLvoJAoxnJfi5hch6YtedDlvNlvBV2DWDytifK8FCdEyxd+8pWHBqfF9mcTxZCeiAwAo8mB2vC8kG+zGjgl3L3kMm3ZcQK9gshak7I5A6Ddwz41D4Iyq2rcyUSqf/KnN9UAn8XRaM88tOVY1PNVI0LII17W0NmCM6avx5kbuIe9uj0Q3D5QoXC73QFjEwHibQbaai8C/dqomjacdVRew/kaWzem1hChrZtAybVlTH4OeIQgQajzK1NaFxSayPQ89yrY77i8l/J4NCcbGFWYQ73i3RHARSHLpBrU5bvDPzY/HoSN02zfVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LpEXRsN5JxRCcYe6Wr1/hBqI04w5gVgPHfK3pPqgu/U=;
 b=LV7vxVj1aOOuOM9iREzjnn8VyIrPez/6ddzUHlRT5Z+hF2Idw3q3Z5UD8Xh3LdrUn3oGSfkFpdCWlsJ0QobmHaZpAUCBuRgDF27I6VBaxjlHxBtfaNQv+e+wALxOpaMkCEEYsL7u75KtglXV2OmYwrU8lX7Ojzu2gy/kDlm/5AMECgP8C9HomvSYyttxZsFAV58aG1IX0mqRn/iZJvp6jG3ui6Xe6Sva/Jrsaj3iiHYtZGCnAKK6YPnmHjSa/0nCL5KLhhDl09sIjoe5zHJjYFE9Ma+dmK+6bVwVMtCv+c7meV8eONYEQ9CcmaJ978krr6yf3/szrSsFHkym00gJyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LpEXRsN5JxRCcYe6Wr1/hBqI04w5gVgPHfK3pPqgu/U=;
 b=ezf/BINLpuNbrGZYAw7r9HWzA+Gbj4DwIpM7nAZWQJKDxh1v1HH1hF4YaVv00vlnrChjRjYB3ZzxKMlb/E2oxlRdt9PcRQ59pTeSXbqNj5lKtvgHxdjnFgTLmvWxIB4z2/rCKii1D7dZuyzC4oNbQ8T/cz/RBQBZsVGjNTHHhm/KwOEXojZzkZ+EZEdPoHDQ9P8C+nTDVJwDa30VxTbL8i33/BjtQWpbU0eVPkGCptSFDHGg+hVTTXJN8DDScUzj7Q2SkFJAr8QZQx+E0gwbluJ5n2TV9DEdh2Y2S/nOHRJLfNZ2j1MqX6UP+ugVqhJBkLUwjPSP9poaVnxoV1ZLGw==
Received: from CH0P223CA0029.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::11)
 by MW4PR12MB7465.namprd12.prod.outlook.com (2603:10b6:303:212::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 01:25:23 +0000
Received: from CH3PEPF00024581.namprd04.prod.outlook.com
 (2603:10b6:610:116:cafe::4b) by CH0P223CA0029.outlook.office365.com
 (2603:10b6:610:116::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 01:25:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH3PEPF00024581.mail.protection.outlook.com (10.167.252.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:25:22 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 17:25:02 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:25:00 -0800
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
Subject: [PATCH v7 1/8] rust: uaccess: support bounded forward buffer traversal
Date: Mon, 14 Dec 2026 17:24:36 -0800
Message-ID: <20261215012447.2730289-2-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH3PEPF00024581:EE_|MW4PR12MB7465:EE_
X-MS-Office365-Filtering-Correlation-Id: 4eef78d7-d330-4108-6e24-08df5a4a4a48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|7416014|36860700016|1800799024|23010399003|11063799006|56012099006|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nW0arJYkclXg1it6fl/hiSBIOiJ3rIzL8pvUn/BSZ5zTM0InquYDzDrIuapuwsEXjQDXdTm3ggnfkxCG5GOoXzrRWqe/rspOtyU5Jg3jcxxMB6De4y7EcM14C3KfJxdcvTO3Ka4DNxgrgqN5ngEhhZUqNFMI9I7jBm7BB8iPgalMl0e7RhCALzCaJo8F7Rgq6++fPntMLC0rw29UdjFsJOF6l53w+8cLahrKSRzVy/M/aUH2tHSUKCmfcNjboryZOPAGBV9kQa6fLdDjLTnmWvHKKp8bgzLjZHlTJqao4eIt9EixmilF9S6/P93S7Dbld38xWLG8fdPZlLwyq+SBmqiF/FxN8nEO6iXZkKpMJSE8V3RSeMAtxDQGEs/SGJSkqMp6ZDxqZHElBAamdUGMsuWj1M7wt34YZN9f3ZuH0rQOcv0/E09a25+bA3m+1n9mrOw31syFFcvagYPCQ8vpDgUnmQrGzQKwXcuPN4U6LHdXCWKXZ1NCr9E9L6HGkDKF2X8R24rMqZV/86EZ8+XmsoVUDJ23PVqrN9+az3MoD5p7u8joehrkWUVDl3rPAZ4646SuRP8TI2HDulMIoIg9ButNlUsq/n/J6PzfxOhaboqu21VpR8/hrAQj4eEvv73KRbLr5ezXGV6VpIX3uHnkmYOFYVx+4IHXEP5tM1ObGfD6NHvPPBdGBcC0A8Qu+WOsgGQ1WZUvzj9kleNED1sS7w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(7416014)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NAJvJeH6CQx3eGJNsOrdv6EJbzpIP4bxpXDo0PgRDgqZpdN60hATHqCeI0i78fPd+dCW3GuCQG83cW8RUAzkqavdgDbKbgMKUZWKSNarVrrTBGFbOM6Lr0iua9aCtzQyWYrQP6MRtZJ9RaXiboJhHb2vOnnyfJwkmBSWDQGo8fccargLIG/2iha5yIFoZJugp+896z++7l5714QNxT+PbHpKEJI+SrDBJjFSclYku0ZLlxIXxipTJBaCWDQBFO/2awyZitjHQ27DvbP91htqHVzTJptwotMN2zmvZiYDj2SWwwNwteria1wbIKRSneGBU/MERSLNpGxCNDlUS3UnXgJjYOuq/+AyNsbSK4Zfo+UCwQTXIX4f73TQk1KdwLQh64/IobGjCMd/oItNh3RHPrCJBsQdkn15V4aXkq5J6Y1g0I4wGCfzL8fVknaTJ/1R
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:25:22.9125
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4eef78d7-d330-4108-6e24-08df5a4a4a48
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF00024581.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7465
X-Stat-Signature: 9xkx3be55rpeyey43wouonichp39nfk3
X-Rspam-User:
X-Rspamd-Queue-Id: EE64B140004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797297931-810108
X-HE-Meta: U2FsdGVkX1862o/Mn3H7JeTX76GatKXGL2Rae4ZggINdvIJS2jgYumLTBs2CjkNBHafjDW8O4ivkSYc7TZWr+JxssT/AL1tTRJiV4+9nutADp6IFe8JYfz+CicLq9Pd1O5Ajr1RHtnrHTO0eXwc23jz/La/c2Zqv5azxMhicL1XxihZ09tFcf163DE5rjkUKuNnuVr2ZiEQrVcDKcv/I2ZomQ+yR+qWn0U308fvovwBmyx8HK/8oqhZ7c4EYNNxJ8tOspzvNPtWxoONkvM0xbSs57L+Kh4XrXJlHa00zDxhX1HUvKR7SgRrt9Ho+ZZHA4iM7Ew56fnp3MSWwr7f0kskcsV/eYe3AjZv5Jyvj5KzSNH0buK6tFasZ6VqWiJiwR/Pr209Jek4wPMun4mpUjodftE9hG6VG4urQNYuMBOPgiMIcsAjuA2jGr+Nf5a8e2F48QMajYyGNu/Q/G+hg8YUMB3pURv/R5PiHd/mVq54xGt6TTAi18kQEUHWq4/MGiAEXs7ukrmQwCid8p0xNajBVcOtVPOQSwAFm/nu5z9tn6rwKkk1BZQlxmE7HeFuhHCGryiubqHnUkHsnUSZc8NnqOReBgt4gxf+b/UCaQbsgUyb3ZQknETFIjEpcBKyM99tcARRWoPOAxnot0YY1PJNZT3cz8p4AIad0c68JCM3fnJf3VJO7SuistnFOxWfsc1myi0LaYvevWS0ayLO3PNZ7+e2c5sZXsiYxHjUJFlOyPp3JTzR8rFbVRl/QavkNf5UnCkZvQZaf17721cf4ubEZ3hMWnHTA8oYxlW973Xi0JMdcrnbEvrH6Ec5MpLcFZMBjZMtYhEaM1m4rShyKJSA5hCOZu3gAM9RKkw4Fp3gu3Hg1gUIDuwiq3tJrIAZ3tn6dNywrEio40cSQXPEy8XY025/jIgBVLw+Z3T1lsIPB2OTG0nwPrCrHyeAbQ5Gq378WUC/1scADSRk9CZ2
 /MGCU4Y+
 E6kgHtp1dw1aJZJ30DBxKx8UzElbsrtTdKlTlkSxAgtQCcGnavFA1J7QGx1A2e7eYn3p6qUGST1zHAnFt/EBrDKcWTbOtLNPYR6uRumkPK0fkIbo+ipljxav+FSlCiRFVsppTb9mIVVgg0VuAqZM8SdIeKfY515uE4fO04NF9MCtc74h7KApNX79VqYjgNJQolcVEigUXjPj1+M6mItftKY1/2LKqKj3vk4MjGHyZEvESFCFjuZVSotKD3dMKSwwzkv+2yEbAGGToYOBZJPkr07iL6fevJLu6G23HqbEZOvHC1Jla/w8jVXyLvYPKIun5QW0fNHojtkKZ5vEKpBoeEETdYdaYC5rt6J5ANcN0Nz+St+sHm7vYfx2msdTvViOmIPWleqHOf0ob+oJa+/WAvGIvSTT3ZzPAWqBh+ncbTMSIz0bFfG36IULkPEyWnu8mFFxRWcbNcqJWVuMRfysN4NGXeuBEwVqzDX9VW2ry4zHMsqVRQLvA03VOPE+2kRbg10GiFOxrF0lpeJC3R+OdO+cK+pfeUAnIY9R/MxB+chrrCKYcNJsusXEV1d+A+qObP+zvyp3dz+wDbVytrJyfjTI92Y//kykEa9tBcxClsDMV+LqC5kAXEAgHdrdZYlfgcGqRh2Hu9GhE2OI11AMnRSp9BYYFFfiMr3k7JuN5cS/WR4mLrENetNwxCQg1Ua7on+qcvSgFHtJDEJs+FOc65eyVtpK0Of018DArpIzvZf7cin5EHU6NifJ6DQwrLav8GmV4AHgppCoDBUxWeWV8gwiwQvgEtruv7jeOpl/lmZ6Soifp7E/TWSkjVej/d0iLkF3iYR44ro78VYvQDUhS5/sB1A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VFIO PCI drivers need to bound user-buffer transfers delegated to C
and traverse device-specific fields without fetching preceding bytes.
UserSlice should cover that use without a separate VFIO buffer type.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
Acked-by: Miguel Ojeda <ojeda@kernel.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/uaccess.rs | 42 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index ab6b34a0fc97c..9c7930950ea4b 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -15,7 +15,13 @@
     ptr::KnownSize,
     transmute::{AsBytes, FromBytes},
 };
-use core::mem::{size_of, MaybeUninit};
+use core::{
+    cmp,
+    mem::{
+        size_of,
+        MaybeUninit, //
+    }, //
+};
 
 /// A pointer into userspace.
 ///
@@ -226,6 +232,18 @@ pub struct UserSliceReader {
 }
 
 impl UserSliceReader {
+    /// Returns the current userspace pointer.
+    #[inline]
+    pub fn as_ptr(&self) -> UserPtr {
+        self.ptr
+    }
+
+    /// Limits the remaining buffer to at most `length` bytes, keeping its current address.
+    #[inline]
+    pub fn truncate(&mut self, length: usize) {
+        self.length = cmp::min(self.length, length);
+    }
+
     /// Skip the provided number of bytes.
     ///
     /// Returns an error if skipping more than the length of the buffer.
@@ -458,6 +476,28 @@ pub struct UserSliceWriter {
 }
 
 impl UserSliceWriter {
+    /// Returns the current userspace pointer.
+    #[inline]
+    pub fn as_ptr(&self) -> UserPtr {
+        self.ptr
+    }
+
+    /// Limits the remaining buffer to at most `length` bytes, keeping its current address.
+    #[inline]
+    pub fn truncate(&mut self, length: usize) {
+        self.length = cmp::min(self.length, length);
+    }
+
+    /// Skips the provided number of bytes without writing to them.
+    ///
+    /// Returns an error if skipping more than the length of the buffer.
+    #[inline]
+    pub fn skip(&mut self, num_skip: usize) -> Result {
+        self.length = self.length.checked_sub(num_skip).ok_or(EFAULT)?;
+        self.ptr = self.ptr.wrapping_byte_add(num_skip);
+        Ok(())
+    }
+
     /// Returns the amount of space remaining in this buffer.
     ///
     /// Note that even writing less than this number of bytes may fail.
-- 
2.43.7


