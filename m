Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78A75606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YQIZv9G5
Received: by kanga.kvack.org (Postfix)
	id 480AE6B05C2; Wed,  2 Dec 2026 07:24:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 431CE6B062D; Wed,  2 Dec 2026 07:24:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 320C86B0642; Wed,  2 Dec 2026 07:24:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 01DB46B05C2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:24:48 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 770C3401EE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:24:48 +0000 (UTC)
X-FDA: 85498961856.18.5916723
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012017.outbound.protection.outlook.com [40.93.195.17])
	by imf17.hostedemail.com (Postfix) with ESMTP id 5124A40008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:24:45 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=YQIZv9G5;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf17.hostedemail.com: domain of abhshinde@nvidia.com designates 40.93.195.17 as permitted sender) smtp.mailfrom=abhshinde@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796214285;
	b=YE3dfIo6ZaljRius49JF+5KeC5px8H5QJzdLQV2yevAjLvSf3Bz47ImBN20gVuMeEkMhzU
	ay7ARrFlVYFBK+g3AAzyoO/B4Ungq5+LlwlS1yb6k+w1C1IMVsENPxDDaEV5wQsDql6X+D
	ZGRK+vuIbNzj3jVLbETCZshiScBi4zY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796214285;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TBHdSFcOlYzHnZBN9FpHi9oMu5jwiBreyJpaMTKapIA=;
	b=AeHdXD7OGyO8IR9mCrcISnAQonLSU0vls/mF0RVgUN4RQhM6VRGcgK8/gFph0aWzaI0K4I
	AUWSIKI2Ts1Cpb73JWpgdXynha0+pyhnUCCxsPAJRA4F7QfGu7Yd6XzJeZTZoY8uOESbve
	OXWxt5/cdn54qGhi6Jk9xdQcrQAg1LI=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=YQIZv9G5;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf17.hostedemail.com: domain of abhshinde@nvidia.com designates 40.93.195.17 as permitted sender) smtp.mailfrom=abhshinde@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xDjWaMk7auJdYeZPIXh50XMz+NJnkuFnc99PQ0PloIMl4aPQcTJzYkepInnv8+rxhdL+iAHSwKKYj0rWg1mMTd03KZMAuoKziktg62Yom1L3bWHJh7BHuyh7LV/e981Sil4I8DoYdbqEQDKBCBvjGTR6+qPAUdOlh5CYUh6OLPqFSUIevixs9BAi4yee2TR64yPlyffO8Mt/yVbDTLuoJVl6cNghLhpRLmZJlYU7jBNtxEYDbGNaayPOHucSGPr02+Ae+BZbj415LHbIQUK2DRYc2/GbeeujyihGeodmTJGl5SdOWFXJi6JtuXQvjyvr1bEUsY6CocGeH3qNmkWIJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TBHdSFcOlYzHnZBN9FpHi9oMu5jwiBreyJpaMTKapIA=;
 b=suGwfKFnpktKHoEp326YQgKv6l/LLwBzVayrRsmt6ClXndAciKsF53uZoDnsdCWIJsc6KNeo8aZ1A1K8YT69d/rCyMJPUVaw81tbAoPHfwMiUvX8Jk6xHzDVdW/C6IifsbykahwBGFvkCWaJtBUMYAdsNBP1pwsUQk+SLEiyc6MuYC3/tf8pQV/JYDmk/7GfPKMriOdF6n6OLA5X9Vrp67KEvVNszgLvRNmNAh4mlIRO9WpllVQeklO842JviNOSQrW5zpwj/tC8slgBT57i9Z2CgM/yHtw5+qrg+TqtIEAK9fxu7pMawgWODb9gjNYr52Ahvwqd5HxL8s3K7IKzeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=huawei.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TBHdSFcOlYzHnZBN9FpHi9oMu5jwiBreyJpaMTKapIA=;
 b=YQIZv9G51Jzo9NBmUZyFNh7HPuahJjE0Z+Nkihi4jsuOHwthMzUbuuSIHD2+1US1VjioHI29nfhXHbPsoKGpuX9GHF5JMr++OKm0ATm1jIBvcT+kpJ1bY9D2OUkkHV8xP5ECzGXVBIAusAXk54OTaJiwat2ypKqHRg8BkNy92e2GgXUHUepDxJaryJDGfnXz1igsMJOKySfP/8alC1yTLld5UaxIGxbJJqk3K/4pbOQ4I2G3Mgf+QqpNrlSFsOts2HQPHPcUrNftenH98T94irqeFBNvh6ZAJgLwimJeKB0HaPjJ3O2CRdnaGZrwPw8d5IOebvgQx/jiik6k2xyPIQ==
Received: from MW4P223CA0005.NAMP223.PROD.OUTLOOK.COM (2603:10b6:303:80::10)
 by SJ5PPF0529573EF.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::987) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 12:24:39 +0000
Received: from SJ5PEPF000001EC.namprd05.prod.outlook.com
 (2603:10b6:303:80:cafe::4c) by MW4P223CA0005.outlook.office365.com
 (2603:10b6:303:80::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 12:24:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ5PEPF000001EC.mail.protection.outlook.com (10.167.242.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 12:24:37 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 04:24:19 -0800
Received: from abhshinde.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 04:24:18 -0800
From: Abhishek Shinde <abhshinde@nvidia.com>
To: <tujinjiang@huawei.com>
CC: <akpm@linux-foundation.org>, <catalin.marinas@arm.com>,
	<dave.jiang@intel.com>, <david@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mm@kvack.org>,
	<ljs@kernel.org>, <mark.rutland@arm.com>, <peterx@redhat.com>,
	<ryan.roberts@arm.com>, <sunnanyong@huawei.com>,
	<wangkefeng.wang@huawei.com>, <will@kernel.org>, Abhishek Shinde
	<abhshinde@nvidia.com>
Subject: Re: [PATCH v2 0/4] arm64: Add PUD THP support for DAX and pfnmap
Date: Wed, 2 Dec 2026 04:23:47 -0800
Message-ID: <20261202122347.1402285-1-abhshinde@nvidia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261117020237.4037980-1-tujinjiang@huawei.com>
References: <20261117020237.4037980-1-tujinjiang@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EC:EE_|SJ5PPF0529573EF:EE_
X-MS-Office365-Filtering-Correlation-Id: 6426499f-bb6e-4a52-f45c-08df506f3b68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|7416014|1800799024|36860700016|23010399003|11063799006|18002099003|22082099003|261026121527099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	O0ohV/8R3DxyoNoT+GZ69Q80GaF3wIk40PW6U3egXFHWC8irQwSTt4iJ/PiRSi/umFcS9rjdWIRe5u4nFL6q/UKrSPDjRn8mm1SAbrdMz44mmoypok2BzGlZWSr8hkCLOaLpWPwBWr1O7QeRDLgtN3q76jfYZnltNl1IT6FP+Wh6JFjqyx64MCO8k1yek7xJ/BYVR0k8bnvEGrYo7blVPVLshAExy3S7kCxxCRGYTCZ/PFy8gX5sMDFyRafjVCjTQD8KzdxmNWz+2CTV+vluljWrHf9PIdxwamKBUO8Yfhen57K7rEMMZs07LqKxClpygBajaXEQeOc5UgFjggf/V+oud2Hr8ojkc2ji3cIIxlysS5u2AXp5hO3QiP6aPGZaCBBeDfNwhplXQCbzQsvBgmOvYJA8qC84zGhMV+2aWDEtONqF08UfA1iSyUC1/fZ5SUFMFftz6UseArwOgtIu6eCa16XZYCmQPazco8lGjeKPagSblMvcVtu6OvhfS7BqJu1NhavEMQGgiTOKyP2pWiRY0kHpFNb9aYrDqFwuUQLGxcSbRdPishu286zpmOu6lOXRhsEubMo2iVpx/IipQRXCKjZVUWDhvKNuAV4E9mJlyDZo0y7xlPFPfawmLV9k1zzDtNH1MFoZmgtVC5eVQu1UHvlJMkCWUWd4SX8jgRdSfqm48wXiKeod/dSb2TV5mQX0R7n4si6DgSF4lBUdCA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(7416014)(1800799024)(36860700016)(23010399003)(11063799006)(18002099003)(22082099003)(261026121527099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zpq7FQWopzuZiAms9MFmHO4duEnylHhmtI+Pt019GGKgjtaQozCI/NwRXMV9yFd81sqzP/aqsLy+AbKDBo0nEQkHh2vKt/6q2DnYG8/cM7DsxfE7G8tU9GOXmF+BG+7NLej9cpvSj8ZlGdwWWz0cb8XIezyfTHCYJQPyp9lWD9uZgF25sGFc+QlY3C3YSS7arW1ExQyiaJvFCQ70fVWoGxvG14YKIt8g4mVh4b0uwyeSAoxIk9/UgPbANConEQNVCA5m4h+s8sPk6+9cOz9075Mk4SpJYgOqrfOmFpID/KljGVe8sShhTzUQ5bq1lz/lGuaYRnhj3cWFdyLLowiRK++CAXA8n/EQT+f7AsqAwyz436t3rnzxyd81QRInQm3i18qHXCL+qwR5h5pBmB8mLBJDrVgF5JRvc6lTtmxVa5lX2EU54B6FTBUe6kP9klAZ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:24:37.7932
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6426499f-bb6e-4a52-f45c-08df506f3b68
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001EC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0529573EF
X-Stat-Signature: d55oyxmz3hhc73kncpebmyj6t1pf1hzu
X-Rspam-User:
X-Rspamd-Queue-Id: 5124A40008
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796214285-297596
X-HE-Meta: U2FsdGVkX1/vV6qUG3W5UDN7blSU0b3ZZcOBZ3PdpY0j7jCIkNzg64Z7UybeoN8kALN9vebEVdKoECutrGfZj2YQJVq0v9jIZrjcCW7wHx6iz15a9Unr//sB99AXKJn2ifkJ8J38yXuPT5n2j0IgqhlTIrjwC8JQriTnBP/ovg/7qETdCZgDtyGBweHhskGIZg7B6XEJSXPSv9z0K/HnRxW0Jcf2t5Cw/sMOvDUq7ZOje9XV7Z4cjCP22KZkT29VaHRzkCsrNEgWyaJQH/pRwVlvijF1uBs9LdJWmzu+mNh8xKRn4bhRz56q0elh5U+ZlXgNlLnWnFwHjfJo9cOXea0rpolPuVTpZ7sRNECq6r4iH17rp/ZRNwIabgh2FfB8ppXmkOgf+20+clyijzoEr/6OPlwtiDZG3OGOwi/fzccyox0o/HBaoGAnM97criez//jrSAKsh7gp8ORFsYfju0y7TyI4HTFzU5i4REKR1O7PBqHEENmZadtknCGjotsHdlasFYpEfmd+u/MLtSarxsLOTBzt+pGMaak1zBy5EPkhqRgPCpIQdKIh4bcsoxz9O8eOED90tIE3BZWgzxPqcwAWLRR9s5eYD9TgRiwPL3wFPZ3nrta4wBn8gEW907M5cJgED+PZfJpHUhP5IrDvBbvujvQ/NMP9E3gWhL5IH5cjmIjgzZlRs3Mh3nN68K8Gi+/UQYWxP7IK7f67hTNTFfkB3cOYlPFtC3leHP3FbsmrzuqihH0YQHpxNbNnLHoXcer4w/dS5/OUdLzGI5VKPajQ20DVzP0HpHlBAKmdDOkDztZbxg84R5s9dIVw/pb3y0YMDY4KxwMSxNIJccX+lp56VZFfOzMp/rTb2QdKmNgNw6mJ8mx+VnRD9JveoibCLh+Ftl1EkNAJh/3cVFOKAE3t8B3Uttqn2jvuoUeg9mfFcJJk9ZiJxc+4TZZy2oBzyvrejALI74LMxi6JYVX
 BeB9iRjz
 gHDejEAy+8oNfWzjWkwSSn/atBIBSzgdbjD/ZCyV6CYjG/P/mekm1suSyGZohAtQalxNZWe5I+XCDYqJ8CedeKnQUrqdg8aUKkC1ooghjYTGM8lwJWxnAI3zOR3ehpyITzPFZclK++8Auj4UFosFZXWn47BFShiw/BZPy34TJp0L5leL1ZLmkpoIdojVD5bTcUGMdZf8xUo2LQjzh2mPofomK8zXg2P3YHAsWl76dBH3K/st8NzwpiW3x2zHIZTNzYXAklLYv0KnPM2ygwm1++dLj8jk5k7l65SagD0omonAd1b2IpV/hl4CsKyrLt6e9XefiY8MSOrnL7GZpz2opmcL6vpmij+7imTfgcl+OPJSgew8ivzec4GlcSTmCk9HOLwBfe9siyDbsHntvp6IaXv75lsusy4U77eoddgwA9n2KsRmByYjLzoCukdOXeO6YwIJTl8epxtVCM934gzbHUSTALErEIwu+y0t5+F+tZZNO+6uoAW68L8aZPOKSZvxfAYoUt8hpE60g3LykPtVzaiv3DC4fawZGC2/A0Jr1wd561oFkGIt6LqGPThIPhEQviGuKE+BNB14t2GU8pU+38xhiGquA+W234cyJN+fBmXGLGfsYequtwzH1NmWQ8TcGuuXP5/u6xYtcdAzhmhHXep6J4F5jWgNty6+cOApUE20PsXy20TOH+Ozvv0iVZ2ZVeM8T2uNlnjx9UwhJtGcOOi4xmuRqVbOO3dMoToeyiQllUXHmM/MP2MACXgaVWpm/olx8bwRacRrMQ2of0w6wFtqvyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested by applying the series on v7.4-rc2 with 4K pages, doing VFIO
passthrough of NVIDIA GPUs with nvgrace-gpu-vfio-pci on GB200.

Tested-by: Abhishek Shinde <abhshinde@nvidia.com>

