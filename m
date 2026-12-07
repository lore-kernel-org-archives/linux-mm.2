Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5288606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Fr/gwxwK
Received: by kanga.kvack.org (Postfix)
	id D9EA96B05B8; Mon,  7 Dec 2026 00:44:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4FDA6B05BA; Mon,  7 Dec 2026 00:44:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B06216B05BB; Mon,  7 Dec 2026 00:44:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6849D6B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:44:13 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 899B0A8550
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:44:12 +0000 (UTC)
X-FDA: 85516096344.01.22CB84A
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012055.outbound.protection.outlook.com [52.101.53.55])
	by imf26.hostedemail.com (Postfix) with ESMTP id 6F088140003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:44:09 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b="Fr/gwxwK";
	spf=pass (imf26.hostedemail.com: domain of bharata@amd.com designates 52.101.53.55 as permitted sender) smtp.mailfrom=bharata@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796622249;
	b=bhOZKgLuXggDsDHfAHaxrx/dkQnVL4aEAcXoDDyssNZ5RG0vRkbCDr918GfNJoQbLO16lx
	2QASa5Wpm1t/lkbZxoGj0DUT5EGEMfSA0lRKp3Fq3cAdg4TnuyZkUSuDxG0zNoXXFsxFa/
	Cnb8VdDgs8RpPJxaxVqxIvs8bl13udk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796622249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7xHD/n/UHEPMCbdb6Ef24+/9uT1J9Wy09uuv44snRFQ=;
	b=XeWh9X5z5kIspLMMak2aSg4hoRenIz1wPb5Fhoh7oJ0U2d3WTpT44FJrERqJ3W6GfrgoVS
	I1Rq0VA/KBqX6lOuxJ2efw59NN2m7dmK+Cb7obbnGAXKpTHNryXwzh//yyl6PAokhxdVqv
	F2OhmfNefYrKl3AltTECYjP9WHhSgns=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b="Fr/gwxwK";
	spf=pass (imf26.hostedemail.com: domain of bharata@amd.com designates 52.101.53.55 as permitted sender) smtp.mailfrom=bharata@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ofNoGo4auPUnh3Zvr0SseGBO65/hyEeVqgEK2GoSjVpZupBEDFMU0WWrwm22sFR9I+yUIiAHfbTFwAbKd72vzVnvq6yvqhE8v1eL1NPvsMYUo9XBdwLg965zTovdp1cQEebHSarBk7kBi+iowqti5kR9hFpdTrghWF7qJvSb8C9u/QvsB5VECBchbBbe1v95JU+fxtbtjCxXhDNOsXyxOp88ZD7lUUDNiDdESef9jZ6AvTsZCPJzgG8je4DE0Ji3mWYScCgrUmt9M/eSftclCUPs+Ofphucxs6BjDAwghBY8MY8twR/Ahv3K5/H2UYX4YnxDvwsBWawlA+YAicncLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xHD/n/UHEPMCbdb6Ef24+/9uT1J9Wy09uuv44snRFQ=;
 b=CLzqOeM5F8rFx0pOY/+0H2c2lRkPcN5MCq00EimrkiMehaWTojrOK3C4kl857n2HcR8HQa3X7RxvhTJL3u3Qs3/rI7PMh77vcwejH0gg5KqySGHa1GWVyvJT/iMaKjqNRD5vxr4tPNK2AfTTpytUPM3+GMl7WuTUdtXxNrhAE2lASWUIWHNbrRujnZlO9XW+izywXWb5H72vC8GfF0JoYbU87g5CFoJX5iDZ9HRxjqL1TC6hgjSHqEdwWUGSCO/VV6JY2JKD7I0FPj3PiQLWPWK2b7g5DCTzhGNdzAC+Kmn8uFssvwrdXIuRWpIvBDa/Lp9ca5o50vL92T8pBWiZZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7xHD/n/UHEPMCbdb6Ef24+/9uT1J9Wy09uuv44snRFQ=;
 b=Fr/gwxwKauSGCIP83dlYlC0l/WJGR9relWqq7R0oGyaFwaAZDLwBkWHdnUT17d+0COPIDJuUB8FHVujsfoDJHycHiLMGMYjj+VQ2HGtBaUOgvRn2DvDF29MiI6rUMUmHJAOzTJd6a2PRdnCOdwhsc9WK4AxjOu2mSBIxH6BZwLs=
Received: from MW4P222CA0003.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:114::8)
 by BL1PR12MB5706.namprd12.prod.outlook.com (2603:10b6:208:385::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:44:03 +0000
Received: from MWH0EPF000A6733.namprd04.prod.outlook.com
 (2603:10b6:303:114:cafe::18) by MW4P222CA0003.outlook.office365.com
 (2603:10b6:303:114::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:44:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000A6733.mail.protection.outlook.com (10.167.249.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:44:02 +0000
Received: from BLR-L-BHARARAO.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:43:58 -0600
From: Bharata B Rao <bharata@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>, Bharata B Rao
	<bharata@amd.com>
Subject: [RFC PATCH v0 3/4] mm: Asynchronous hot page promotion - pghot
Date: Mon, 7 Dec 2026 11:13:17 +0530
Message-ID: <20261207054318.416224-4-bharata@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207054318.416224-1-bharata@amd.com>
References: <20261207054318.416224-1-bharata@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000A6733:EE_|BL1PR12MB5706:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b3fde35-df41-40d9-96be-08df54251994
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009221227099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	unStSBrS+ZAc4+M8grn8Mxa6XxwACOUAdgja5pNVE8XCu+1nA6a/0V2UKSecoi+x0JJrt14lFNWkJihohbz2n/pWR/C6GxCAqLBmZ3wWB038x21Y3VwbT29PB1L4+g9TQnuZ6sVkKE20e572CeGIK7XMTxbYshGOqkyZnYMd1FeTJb4IaheCni7vbFPMYnhdbrdF4vn5qEsZ7Tcp+8WR/jTyVOL0vxteWHg4e/XM7h7tMQKdhcWZqNN5RYOY5s9xttXKUrw4r5d6SmZ4+vF53la0GFThWWMl9sE+UaZ+doPZL5Lr+Z02kSspLCqjUWn5R3KMutDpsNTSyLCggP6PjhNZJACoYXi/sOBEkjQPH2XrI7QiESactDPnPmyjuSy5lfOOrA+pPjyY16celJLcDO2zRupkPUXkbMmiJRwZNWFIeY16KgP7LhXjXiU9+qvcj3+owB33lqMhXVsoP25jdw4+8cyBSTBLSt3ERmH8iCDgo6oJYFryfRABpqa0VEv0FSYMzyGyAGAU8dKm7Gs4EI726HT7CukXWrIQI+Tkbu2Tp6Pq+BfiJt9W3LSKE/zck180voRLfCHYpMMVsI5ryrasWF1XCaz83E+ldvYvfbVbgjLQXnkR1dyPClCQ45ZfQayGENdBZJ3L0uWshIe08Hif4BjRDH+9wH1glvMGZd27ZNfYJu0/O0DSK1E2ipm79fwX3vNhLQ9GnX2C8fHajg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009221227099003)(261009223027099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pJxoHEzjRz54yxXrgeUiTp63pq7CE8dP53cp7i6z28YGc5aLMwMIldGHhcwKnpFJxtIgF1g7ST5ne7UlupPOGKP1lsTgaoH/cWMdj9jNGn4p5oaMkB+1ac1CXNCb6+WtPDIb2L0ZzSczDE1oknqNpChC7QucfvQToRaEkoIhxKJLuPCgawhaGH5bf72vexS0FmdFpYSDfxTM8OLJbsypSzyIIBoUR2aZotdkjqdM4K4WpurEFKJNzmJXep88p51GJ3dkxttnum0n1qQ6PdTjt2JClF6u17Uuy+ZtC0ncrqxTjUCnUPtJY+upNOFIxOyoh9GItwCzgFMXrfHx1XQIIV/ELQlAQ01kB3CuJU5LXO2vScWfaxJ0UmT1RhgR0XcEb/i0BugAw3T3os30TXXIQ84Og+XGDHRMd4TL9YCvX9z1WIMhVILjNm4ZYKLGgkqz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:44:02.8509
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b3fde35-df41-40d9-96be-08df54251994
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000A6733.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5706
X-Stat-Signature: 8q1dfgrmiju7inyy8ju3ubwgjmuumnyo
X-Rspam-User:
X-Rspamd-Queue-Id: 6F088140003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796622249-174171
X-HE-Meta: U2FsdGVkX18eSlK5Fh9k43LZW5AYFfEVTGBcvY7uq9NOjW+qQW4q0Hndg8w+AcwT2tPZWDC6smSi4NTDNevokY/v0GWKfVPDwCn5/N945n6pHCh4KjrIrxtO7bdKrnzxm+tmEuMiym106sFBLGzvl2aUhdrCpmV0bZaGBrwcd9oNQ8WFUabVjWPL7zaQUQh0ZVIJxd2VFS1XFaGOyDlRsImpx6+A0YVlXs2Ki6R6k6PxbLPz2eg0avHVMsa2OmFmSpCsnwvCdUKDmGxcIqEpbzXRhhQSx7TuQk1OD/u9NzIel2rCCnSqEIGSU1oiAxSI0EqmdCHnp4TUzfPAvoT1vXjuWjzar7M30N9Lxm1SSO6OAYzBOAcyk6l0opbJhP2ohmy/VGOUNRj0XH1VvAEm282PRsgxGwMaDCpYPnPHk8P1NnsqfUt1nVITV9XQBuSyEdDpmN4/gP8uDS+EAa4aj7eSQMNcNSUFOkQ2qnbwj5rRy+6L8HHVPSJLRL5uyab9Inoye6n9SGPlwQnwaAXMH13FWMjhxNJRWkx6X0hWTR3oR79OYq7+k10rBfx9QyNYewVV0jslO4pzHKE690UI9TPD7KRfSR/OebelV5MZr/9E7/UwUzlWqIbN6Z7aK30tIEeP0yeGF28k4VuWabERmMVYWbVnjukrwyA2Tm+BnR4YqrbFpKkKvRBkLyqpAoDOvKUOMWD83uEkE6gzqwi1AxgJmQeR61RJqJ3Dlw/Nfjrn4XqRylTagPOFQBi+1tA/4nI6nvJI2E17fFbw9+QQfZUm4PRBB5+vzdrh1h/0uCBawRfl48kH5YRWm67Hj60MtCMCKTVqnzacv4C/p48tixZdaNlH5ruMq0E21TajTXIwypVmtlJptRZuvwg8vM7NiLD6yQsTlZtqb4YCFVejGbSsi9z9pD1qlWSW6VT5Bw9KkoZeXGieUA5Gk0CWkr1t/voEPvGn/yhF3ljzMH6
 FVha+d4M
 09HbWGRM3hfK/I3+7kWtCXwotv6hxR+3PdgqdMeMM1fuwgi6xe3NmjLlQqgscHw0mCWnBvFcDqZrawV4k4y/TTLouWjooVoCPACoZ5GSefKbiac0jakb0w7y+5Kf4kM3loiurXWsu9YUTX8mQ3HwwaFJFlbvgKW43WbqkFCbB0VDqjClkbtZnPouwK8rH5vVxnLwugnI0GeqQV7dqmuyrH6WgdxL7dg6lg6ENKZhLbJblCSTasbQQhqVGR4kP2xCGEpVH1Y9+XVrQDC2t90SdraqXxT+riVWATqXu4Ar2tonGXH8uATINdLdaDKFuEuOYusdPOygQj81lYnexF35ofBif7sbWqs6yN5p657aCDBIUaV/Ub6QRssPlu/b2dhL+pq3JHZxxUHCJviEYgT3E2OZfjO6dWIV+H6jv8F4imugSobvP3F89Tvv0qmqotNjm8STt1WybZu2a2aXlFUNqdWk3+l7rQBvSgSnE65f7T5euKXqgXyyjV1Kd8ioQfLef5lnKD7njZd6t/zQMbUY67uq4Ql96StsAYXzPjXEMxKs+3PAMasotgqrmsa1qgqfMsokIcxDvAh2qL4iIHNaydNWQYOKdTeuQGR+HYxmm6ohLg7+3Hp1yiWkxfyFjcvmHRWgvLo3PcVgA77FPJtNW2FGxRgOLdPq2/rYJ2oa+3j/xzGymeI4p5pQ5tWUAmMG6AUw/7boPe9SFKQjg1lAOopHHhB5drd+fiO3f1r9ypsgSxbDnsV/mCUZCzDNPQo0Fybnh0RlL0u5EUCDUkX1s0a+aKjyROciIeLFvyuatzI7T+BxU9nRZFQrKXlBZiQO2hdCWpOkmKdiKo88=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pghot is a sub-system to perform hot page promotions in batched
and asynchronous manner. Sub-systems that do hot page promotion
(currently NUMA Balancing, in tiering mode) can hand over the
eventual promotion requests to pghot using the API provided by
pghot which looks like this:

int pghot_request_promotion(unsigned long pfn, int nid)
@pfn: The PFN of the folio that needs to be promoted
@nid: The target NUMA node ID for promotion

pghot stores the promotion request in the form of per-PFN migration
record which is 4 bytes long. The migration record currently stores
the 10 bit target NID and a single migration-ready bit (MSB).
A pointer in mem_section leads to a per-section hot_map. Hot maps
are allocated for lower tier memory nodes only.

Promotion is performed by per lower-tier node kmigrated threads
which scan these section hot maps for migrate-ready PFNs. The
PFNs are batched by (target NID, memcg) before asynchronous migrations
are done. Two debugfs tunables (kmigrated_sleep_ms, kmigrated_batch_nr)
are provided to tune kmigrated's periodic wakeup time and the
number of PFNs to batch.

NUMA_BALANCING selects PGHOT but there are no callers of
pghot_request_promotion() in this commit and hence kmigrated just
starts and remains mostly idle. Changes to NUMA Balancing to use
this API for async promotions will come in the next commit. pghot
adds 4 bytes of overhead per-PFN of lower tier nodes when
NUMA_BALANCING is enabled.

Signed-off-by: Bharata B Rao <bharata@amd.com>
---
 Documentation/admin-guide/mm/index.rst |   1 +
 Documentation/admin-guide/mm/pghot.rst |  44 ++
 include/linux/mmzone.h                 |  14 +
 include/linux/pghot.h                  |  91 +++
 init/Kconfig                           |   1 +
 mm/Kconfig                             |  11 +
 mm/Makefile                            |   1 +
 mm/mm_init.c                           |  10 +
 mm/pghot.c                             | 837 +++++++++++++++++++++++++
 9 files changed, 1010 insertions(+)
 create mode 100644 Documentation/admin-guide/mm/pghot.rst
 create mode 100644 include/linux/pghot.h
 create mode 100644 mm/pghot.c

diff --git a/Documentation/admin-guide/mm/index.rst b/Documentation/admin-guide/mm/index.rst
index bbb563cba5d2..4d6810b02365 100644
--- a/Documentation/admin-guide/mm/index.rst
+++ b/Documentation/admin-guide/mm/index.rst
@@ -43,3 +43,4 @@ the Linux memory management.
    userfaultfd
    zswap
    kho
+   pghot
diff --git a/Documentation/admin-guide/mm/pghot.rst b/Documentation/admin-guide/mm/pghot.rst
new file mode 100644
index 000000000000..49fdb1abee54
--- /dev/null
+++ b/Documentation/admin-guide/mm/pghot.rst
@@ -0,0 +1,44 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+================================================
+pghot: Asynchronous Hot Page Promotion Subsystem
+================================================
+
+Overview
+========
+pghot is a sub-system to perform hot page promotions in batched
+and asynchronous manner. Sub-systems that do hot page promotion
+(currently NUMA Balancing tiering mode) can hand over the eventual
+promotion requests to pghot using the pghot_request_promotion() API
+provided by pghot.
+
+pghot stores the promotion request in the form of per-PFN migration
+record which is 4 bytes long. The migration record currently stores
+a 10 bit target NID and a single bit migration-ready bit (MSB).
+A pointer in mem_section leads to a per-section hot_map.
+Hot maps are allocated for lower tier memory nodes only.
+
+Promotion is performed by per lower-tier node kmigrated threads
+which scan these section hot maps for migrate-ready PFNs. The
+PFNs are batched by (target nid, memcg) before asynchronous migrations
+are done. Two debugfs tunables (kmigrated_sleep_ms, kmigrated_batch_nr)
+are provided to tune kmigrated's periodic wakeup time and the
+number of PFNs to batch.
+
+Async hot page promotion is enabled automatically when NUMA_BALANCING
+is enabled. Only the tiering mode of NUMA Balancing makes use of
+async promotions.
+
+Debugfs interface
+=================
+Path: /sys/kernel/debug/pghot/
+
+1. **kmigrated_sleep_ms**
+   - Sleep interval (ms) for kmigrated thread between scans.
+   - Default: 100
+   - Allowed range: 50 to 1000
+
+2. **kmigrated_batch_nr**
+   - Maximum number of folios migrated in one batch.
+   - Default: 64
+   - Allowed range: 1 to 512
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 72ffb2959c4f..83b1775a7130 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -1177,6 +1177,7 @@ enum pgdat_flags {
 					 * many pages under writeback
 					 */
 	PGDAT_RECLAIM_LOCKED,		/* prevents concurrent reclaim */
+	PGDAT_KMIGRATED_ACTIVATE,	/* activates kmigrated */
 };
 
 enum zone_flags {
@@ -1620,6 +1621,10 @@ typedef struct pglist_data {
 #ifdef CONFIG_MEMORY_FAILURE
 	struct memory_failure_stats mf_stats;
 #endif
+#ifdef CONFIG_PGHOT
+	struct task_struct *kmigrated;
+	wait_queue_head_t kmigrated_wait;
+#endif
 } pg_data_t;
 
 #define node_present_pages(nid)	(NODE_DATA(nid)->node_present_pages)
@@ -2042,6 +2047,7 @@ struct mem_section_usage {
 
 struct page;
 struct page_ext;
+struct pghot_hot_map;
 struct mem_section {
 	/*
 	 * This is, logically, a pointer to an array of struct
@@ -2066,6 +2072,14 @@ struct mem_section {
 	 */
 	unsigned int compound_page_order;
 #endif
+#ifdef CONFIG_PGHOT
+	/*
+	 * RCU-protected pointer to this section's struct pghot_hot_map,
+	 * which holds the per-PFN migration records and the section-level
+	 * flags.
+	 */
+	struct pghot_hot_map __rcu *hot_map;
+#endif
 #ifdef CONFIG_PAGE_EXTENSION
 	/*
 	 * If SPARSEMEM, pgdat doesn't have page_ext pointer. We use
diff --git a/include/linux/pghot.h b/include/linux/pghot.h
new file mode 100644
index 000000000000..8d9727f992f4
--- /dev/null
+++ b/include/linux/pghot.h
@@ -0,0 +1,91 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_PGHOT_H
+#define _LINUX_PGHOT_H
+
+#ifdef CONFIG_PGHOT
+#include <linux/mmzone.h>
+
+#define KMIGRATED_SLEEP_MS_MIN		50
+#define KMIGRATED_SLEEP_MS_DEFAULT	100
+#define KMIGRATED_SLEEP_MS_MAX		1000
+
+#define KMIGRATED_BATCH_NR_MIN		1
+#define KMIGRATED_BATCH_NR_DEFAULT	64
+#define KMIGRATED_BATCH_NR_MAX		512
+
+/*
+ * Per-PFN migration record (phi_t) layout and unit conventions
+ * ------------------------------------------------------------
+ * The per-PFN record is of 4 bytes wide (u32)
+ *
+ *   u32: [ ready:1 | reserved:21 | nid:10 ]  bits 31..0
+ *
+ * Fields:
+ *   nid   - promotion target node
+ *   ready - MSB (PGHOT_MIGRATE_READY); marks the page ready for promotion.
+ */
+
+#define PGHOT_MIGRATE_READY		31
+
+#define PGHOT_NID_WIDTH			10
+#define PGHOT_NID_SHIFT			0
+#define PGHOT_NID_MASK			GENMASK(PGHOT_NID_WIDTH - 1, 0)
+#define PGHOT_NID_MAX			((1 << PGHOT_NID_WIDTH) - 1)
+
+typedef u32 phi_t;
+
+/*
+ * The target nid is packed into PGHOT_NID_WIDTH bits of the u32 record, so
+ * MAX_NUMNODES must fit or nids would be silently truncated at runtime.
+ */
+static_assert(MAX_NUMNODES <= (1 << PGHOT_NID_WIDTH),
+	      "pghot nid field too narrow for MAX_NUMNODES");
+
+#define PGHOT_SECTION_HOT_BIT		0
+
+/*
+ * Migrate-ready PFNs are tracked per sub-section: one bit per 512-page chunk
+ * (2MB with 4K pages), so kmigrated walks only the chunks that hold them.
+ */
+#define PGHOT_SUBSECTION_PAGES_SHIFT	9
+#define PGHOT_SUBSECTION_SHIFT		MIN(PGHOT_SUBSECTION_PAGES_SHIFT, \
+					    PFN_SECTION_SHIFT)
+#define PGHOT_SUBSECTION_PAGES		BIT(PGHOT_SUBSECTION_SHIFT)
+#define PGHOT_SUBSECTIONS		(PAGES_PER_SECTION >> PGHOT_SUBSECTION_SHIFT)
+
+static inline unsigned long pghot_subsection_idx(unsigned long pfn)
+{
+	return (pfn % PAGES_PER_SECTION) >> PGHOT_SUBSECTION_SHIFT;
+}
+
+/**
+ * struct pghot_hot_map - per-section migration record
+ * @rcu:   used to free the map after an RCU grace period via call_rcu().
+ * @flags: section-level flags; currently only PGHOT_SECTION_HOT_BIT, set
+ *         when the section contains at least one migrate-ready PFN
+ *         and consumed by the kmigrated thread.
+ * @hot_subsections: one bit per sub-section, set when it holds a migrate-ready
+ *         page. kmigrated walks only the set bits.
+ * @phi:   per-PFN migration records, PAGES_PER_SECTION entries. Allocated
+ *         separately so the array size stays a power of two.
+ *
+ * Referenced from struct mem_section through an RCU-protected pointer
+ * (mem_section->hot_map). Readers must dereference ->hot_map under
+ * rcu_read_lock() and updaters must use the RCU pointer accessors.
+ */
+struct pghot_hot_map {
+	struct rcu_head rcu;
+	unsigned long flags;
+	unsigned long hot_subsections[BITS_TO_LONGS(PGHOT_SUBSECTIONS)];
+	phi_t *phi;
+};
+
+int pghot_request_promotion(unsigned long pfn, int nid);
+#else
+/* pghot not built in; request not accepted */
+static inline int pghot_request_promotion(unsigned long pfn, int nid)
+{
+	return -EINVAL;
+}
+#endif /* CONFIG_PGHOT */
+#endif /* _LINUX_PGHOT_H */
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..58929aee46ad 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -820,6 +820,7 @@ config NUMA_BALANCING
 	depends on ARCH_SUPPORTS_NUMA_BALANCING
 	depends on ARCH_HAS_PTE_PROTNONE
 	depends on SMP && NUMA_MIGRATION && !PREEMPT_RT
+	select PGHOT
 	help
 	  This option adds support for automatic NUMA aware memory/task placement.
 	  The mechanism is quite primitive and is based on migrating memory when
diff --git a/mm/Kconfig b/mm/Kconfig
index afff1b25b543..5f1ce2c5870c 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1530,6 +1530,17 @@ config ARCH_HAS_PTDUMP
 config PTDUMP
 	bool
 
+config PGHOT
+	bool
+	depends on NUMA_MIGRATION && SPARSEMEM
+	help
+	  Asynchronous, batched promotion of pages from lower tier memory
+	  nodes to top tier nodes, performed by per-lower-tier-node kmigrated
+	  kernel threads. Promotion requests are submitted by NUMA Balancing
+	  in memory tiering mode.
+
+	  This adds 4 bytes of metadata overhead per page of lower tier
+	  memory.
 
 source "mm/damon/Kconfig"
 
diff --git a/mm/Makefile b/mm/Makefile
index 2a3ec53d62ee..d6b35727270f 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -149,3 +149,4 @@ obj-$(CONFIG_EXECMEM) += execmem.o
 obj-$(CONFIG_TMPFS_QUOTA) += shmem_quota.o
 obj-$(CONFIG_LAZY_MMU_MODE_KUNIT_TEST) += tests/lazy_mmu_mode_kunit.o
 obj-$(CONFIG_MEM_ALLOC_PROFILING) += alloc_tag.o
+obj-$(CONFIG_PGHOT) += pghot.o
diff --git a/mm/mm_init.c b/mm/mm_init.c
index d99af80ec752..be100866328c 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -1408,6 +1408,15 @@ static void pgdat_init_kcompactd(struct pglist_data *pgdat)
 static void pgdat_init_kcompactd(struct pglist_data *pgdat) {}
 #endif
 
+#ifdef CONFIG_PGHOT
+static void pgdat_init_kmigrated(struct pglist_data *pgdat)
+{
+	init_waitqueue_head(&pgdat->kmigrated_wait);
+}
+#else
+static inline void pgdat_init_kmigrated(struct pglist_data *pgdat) {}
+#endif
+
 static void __meminit pgdat_init_internals(struct pglist_data *pgdat)
 {
 	int i;
@@ -1415,6 +1424,7 @@ static void __meminit pgdat_init_internals(struct pglist_data *pgdat)
 	pgdat_resize_init(pgdat);
 	pgdat_kswapd_lock_init(pgdat);
 	pgdat_init_kcompactd(pgdat);
+	pgdat_init_kmigrated(pgdat);
 
 	init_waitqueue_head(&pgdat->kswapd_wait);
 	init_waitqueue_head(&pgdat->pfmemalloc_wait);
diff --git a/mm/pghot.c b/mm/pghot.c
new file mode 100644
index 000000000000..484b81f4980a
--- /dev/null
+++ b/mm/pghot.c
@@ -0,0 +1,837 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Maintains information about promotion-ready pages from slower tier
+ * nodes and migrates them.
+ *
+ * Per-PFN migration information is stored for lower tier nodes in
+ * mem_section.
+ *
+ * 4 bytes (u32) are used to store the migration-ready bit and the
+ * target NID in the migration record.
+ *
+ * A kernel thread named kmigrated runs for each lower tier node. It
+ * iterates over the node's PFNs and promotes pages marked
+ * migration-ready to their target nodes.
+ */
+#include <linux/mm.h>
+#include <linux/migrate.h>
+#include <linux/memory.h>
+#include <linux/memory-tiers.h>
+#include <linux/memcontrol.h>
+#include <linux/debugfs.h>
+#include <linux/rcupdate.h>
+#include <linux/memory_hotplug.h>
+#include <linux/freezer.h>
+#include <linux/pghot.h>
+
+static unsigned int kmigrated_sleep_ms = KMIGRATED_SLEEP_MS_DEFAULT;
+static unsigned int kmigrated_batch_nr = KMIGRATED_BATCH_NR_DEFAULT;
+
+static bool kmigrated_started __ro_after_init;
+
+static bool pghot_nid_valid(int nid)
+{
+	if (!numa_valid_node(nid) || !node_online(nid) ||
+	    !node_is_toptier(nid))
+		return false;
+
+	return true;
+}
+
+/*
+ * Mark the record ready for promotion to @nid. A record that already holds
+ * the same value is left alone, so repeated requests don't write it.
+ */
+static void pghot_set_record(phi_t *phi, int nid)
+{
+	phi_t rec, old_rec;
+
+	rec = (nid & PGHOT_NID_MASK) << PGHOT_NID_SHIFT;
+	rec |= BIT(PGHOT_MIGRATE_READY);
+
+	old_rec = READ_ONCE(*phi);
+	do {
+		if (old_rec == rec)
+			return;
+	} while (unlikely(!try_cmpxchg(phi, &old_rec, rec)));
+}
+
+/*
+ * Consume the migration record by clearing the ready bit.
+ */
+static int pghot_claim_record(phi_t *phi, int *nid)
+{
+	phi_t old_rec = READ_ONCE(*phi), rec;
+
+	do {
+		if (!(old_rec & BIT(PGHOT_MIGRATE_READY)))
+			return -EINVAL;
+		rec = old_rec & ~BIT(PGHOT_MIGRATE_READY);
+	} while (unlikely(!try_cmpxchg(phi, &old_rec, rec)));
+
+	*nid = (old_rec >> PGHOT_NID_SHIFT) & PGHOT_NID_MASK;
+	return 0;
+}
+
+/**
+ * pghot_request_promotion() - Request pghot to asynchronously
+ * promote a page from lower tier node to a top tier node.
+ *
+ * @pfn: PFN of the page
+ * @nid: Target NID to where the page needs to be migrated
+ *
+ * Updates the migration ready bit and @nid in the migration record
+ * associated with the @pfn. The pages marked for promotion in
+ * this manner are later migrated by kmigrated kernel thread.
+ *
+ * Return: 0 on success and -EINVAL on failure. Failure is expected
+ * in normal scenarios too (folio off the LRU, kmigrated not started,
+ * no hot_map, PFN not on lower tier). Callers aren't expected to react
+ * to this.
+ */
+int pghot_request_promotion(unsigned long pfn, int nid)
+{
+	struct pghot_hot_map *hot_map;
+	struct mem_section *ms;
+	struct folio *folio;
+	pg_data_t *pgdat;
+	struct page *page;
+	unsigned long idx;
+	int src_nid, ret;
+	phi_t *phi;
+
+	if (!kmigrated_started)
+		return -EINVAL;
+
+	if (!pghot_nid_valid(nid))
+		return -EINVAL;
+
+	/* Validate the PFN and reject the non-migratable pages right away. */
+	page = pfn_to_online_page(pfn);
+	if (!page || is_zone_device_page(page))
+		return -EINVAL;
+
+	/* Record request for pages on lower tiers only. */
+	src_nid = page_to_nid(page);
+	if (node_is_toptier(src_nid))
+		return -EINVAL;
+
+	folio = page_folio(page);
+	if (!folio_try_get(folio))
+		return -EINVAL;
+
+	if (unlikely(page_folio(page) != folio)) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	if (!folio_test_lru(folio)) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	/* Get the record slot corresponding to the 1st PFN of the folio */
+	pfn = folio_pfn(folio);
+	ms = __pfn_to_section(pfn);
+
+	rcu_read_lock();
+	hot_map = ms ? rcu_dereference(ms->hot_map) : NULL;
+	if (!hot_map) {
+		rcu_read_unlock();
+		ret = -EINVAL;
+		goto out;
+	}
+
+	phi = &hot_map->phi[pfn % PAGES_PER_SECTION];
+	pghot_set_record(phi, nid);
+
+	idx = pghot_subsection_idx(pfn);
+	if (!test_bit(idx, hot_map->hot_subsections))
+		set_bit(idx, hot_map->hot_subsections);
+
+	/*
+	 * Order the record and sub-section bit before testing the section bit.
+	 * Pairs with test_and_clear_bit() in kmigrated_do_work().
+	 */
+	smp_mb();
+	if (!test_bit(PGHOT_SECTION_HOT_BIT, &hot_map->flags)) {
+		set_bit(PGHOT_SECTION_HOT_BIT, &hot_map->flags);
+		/*
+		 * Order the section bit before the activate bit. Pairs with
+		 * clear_bit() followed by test_and_clear_bit() in
+		 * kmigrated_do_work().
+		 */
+		smp_mb__after_atomic();
+		pgdat = page_pgdat(page);
+		if (!test_bit(PGDAT_KMIGRATED_ACTIVATE, &pgdat->flags))
+			set_bit(PGDAT_KMIGRATED_ACTIVATE, &pgdat->flags);
+	}
+	rcu_read_unlock();
+	ret = 0;
+out:
+	folio_put(folio);
+	return ret;
+}
+
+static int pghot_claim_promotion(unsigned long pfn, int *nid)
+{
+	struct pghot_hot_map *hot_map;
+	struct mem_section *ms;
+	phi_t *phi;
+	int ret;
+
+	ms = __pfn_to_section(pfn);
+
+	rcu_read_lock();
+	hot_map = ms ? rcu_dereference(ms->hot_map) : NULL;
+	if (!hot_map) {
+		rcu_read_unlock();
+		return -EINVAL;
+	}
+
+	phi = &hot_map->phi[pfn % PAGES_PER_SECTION];
+	ret = pghot_claim_record(phi, nid);
+	rcu_read_unlock();
+
+	return ret;
+}
+
+/**
+ * struct kmigrated_batch - folios accumulated for one promotion batch
+ * @folios: isolated folios awaiting promote_misplaced_memcg_folios().
+ * @memcg:  batching key only, never dereferenced (see the folio_memcg() note
+ *          in kmigrated_walk_pfns()).
+ * @nid:    promotion target shared by every folio in @folios.
+ * @nr:     number of folios in @folios.
+ *
+ * The batch is carried across every chunk of every section in one
+ * kmigrated pass, so that it still fills up when each chunk holds only a
+ * handful of ready folios. The folios sit isolated until the batch is
+ * flushed, which is bounded by kmigrated_batch_nr or the end of the pass,
+ * whichever comes first.
+ */
+struct kmigrated_batch {
+	struct list_head folios;
+	struct mem_cgroup *memcg;
+	int nid;
+	int nr;
+};
+
+static void kmigrated_batch_init(struct kmigrated_batch *batch)
+{
+	INIT_LIST_HEAD(&batch->folios);
+	batch->memcg = NULL;
+	batch->nid = NUMA_NO_NODE;
+	batch->nr = 0;
+}
+
+static void kmigrated_batch_flush(struct kmigrated_batch *batch)
+{
+	if (list_empty(&batch->folios))
+		return;
+
+	promote_misplaced_memcg_folios(&batch->folios, batch->nid);
+	batch->nr = 0;
+}
+
+/*
+ * Walks the PFNs of a subsection, isolates and migrates them in batches.
+ */
+static void kmigrated_walk_pfns(unsigned long start_pfn, unsigned long end_pfn,
+				int src_nid, struct kmigrated_batch *batch)
+{
+	struct folio *folio;
+	struct page *page;
+	unsigned long pfn;
+
+	pfn = start_pfn;
+	do {
+		int nid = NUMA_NO_NODE, nr = 1;
+		struct mem_cgroup *memcg;
+
+		page = pfn_to_online_page(pfn);
+		if (!page)
+			goto out_next;
+
+		folio = page_folio(page);
+		if (!folio_try_get(folio))
+			goto out_next;
+
+		if (unlikely(page_folio(page) != folio)) {
+			folio_put(folio);
+			goto out_next;
+		}
+
+		/*
+		 * Page may be a tail page (e.g. a prior single-page advance
+		 * landed inside this folio, or a large folio spans the section
+		 * start). Advance by the pages remaining to the folio's end so
+		 * we neither overshoot into (and skip) the next folio nor
+		 * rescan pages already covered.
+		 */
+		nr = folio_nr_pages(folio) - folio_page_idx(folio, page);
+		if (folio_nid(folio) != src_nid) {
+			folio_put(folio);
+			goto out_next;
+		}
+
+		if (!folio_test_lru(folio)) {
+			folio_put(folio);
+			goto out_next;
+		}
+
+		if (pghot_claim_promotion(folio_pfn(folio), &nid)) {
+			folio_put(folio);
+			goto out_next;
+		}
+
+		if (!pghot_nid_valid(nid)) {
+			folio_put(folio);
+			goto out_next;
+		}
+
+		if (folio_nid(folio) == nid) {
+			folio_put(folio);
+			goto out_next;
+		}
+
+		if (migrate_misplaced_folio_prepare(folio, NULL, nid)) {
+			folio_put(folio);
+			goto out_next;
+		}
+
+		/*
+		 * memcg is used only as a batching key here and is not
+		 * dereferenced or passed on. promote_misplaced_memcg_folios()
+		 * re-derives the memcg from the batch. The per-cgroup promotion
+		 * stats are best-effort. The read is RCU-protected only to
+		 * satisfy folio_memcg()'s contract.
+		 */
+		rcu_read_lock();
+		memcg = folio_memcg(folio);
+		rcu_read_unlock();
+		if (batch->nid == NUMA_NO_NODE) {
+			batch->nid = nid;
+			batch->memcg = memcg;
+		}
+
+		/* If NID or memcg changed, flush the previous batch first */
+		if (batch->nid != nid || batch->memcg != memcg) {
+			kmigrated_batch_flush(batch);
+			batch->nid = nid;
+			batch->memcg = memcg;
+			cond_resched();
+		}
+
+		list_add(&folio->lru, &batch->folios);
+		folio_put(folio);
+
+		if (++batch->nr >= READ_ONCE(kmigrated_batch_nr)) {
+			kmigrated_batch_flush(batch);
+			cond_resched();
+		}
+out_next:
+		pfn += nr;
+	} while (pfn < end_pfn);
+}
+
+/*
+ * Claim the next hot sub-section at or after @idx and return it.
+ * Return PGHOT_SUBSECTIONS if there is none.
+ *
+ * The bit is cleared before the walk so a re-mark during the walk is
+ * not lost. The map is looked up under RCU on each call, since the
+ * walk can sleep and a memory offline can free the map meanwhile.
+ */
+static unsigned long kmigrated_claim_subsection(struct mem_section *ms,
+						unsigned long idx)
+{
+	struct pghot_hot_map *hot_map;
+
+	guard(rcu)();
+
+	hot_map = rcu_dereference(ms->hot_map);
+	if (!hot_map)
+		return PGHOT_SUBSECTIONS;
+
+	idx = find_next_bit(hot_map->hot_subsections, PGHOT_SUBSECTIONS, idx);
+	if (idx < PGHOT_SUBSECTIONS) {
+		clear_bit(idx, hot_map->hot_subsections);
+		/*
+		 * Order the clear before the records are read. Pairs with the
+		 * smp_mb() in pghot_request_promotion().
+		 */
+		smp_mb__after_atomic();
+	}
+
+	return idx;
+}
+
+static void kmigrated_do_work(pg_data_t *pgdat)
+{
+	unsigned long node_start, node_end, start_pfn, idx;
+	struct pghot_hot_map *hot_map;
+	struct kmigrated_batch batch;
+	struct mem_section *ms;
+	bool hot;
+
+	kmigrated_batch_init(&batch);
+	/*
+	 * The fully ordered test_and_clear_bit() of each section bit below
+	 * orders this clear before the section bits are read. Pairs with
+	 * pghot_request_promotion().
+	 */
+	clear_bit(PGDAT_KMIGRATED_ACTIVATE, &pgdat->flags);
+	if (node_is_toptier(pgdat->node_id))
+		return;
+
+	/*
+	 * Don't take get_online_mems() here. offline_pages() holds
+	 * mem_hotplug_lock for write and, when the node loses its last
+	 * memory, calls kthread_stop() on this thread. Waiting for the lock
+	 * here would deadlock with that. A stale span is fine, as offline
+	 * sections are skipped below. Start and size update separately, so
+	 * cap the end at the highest used section.
+	 */
+	node_start = READ_ONCE(pgdat->node_start_pfn);
+	node_end = node_start + READ_ONCE(pgdat->node_spanned_pages);
+	node_end = min(node_end,
+		       section_nr_to_pfn(READ_ONCE(__highest_used_section_nr) + 1));
+	node_start = SECTION_ALIGN_DOWN(node_start);
+
+	for (start_pfn = node_start; start_pfn < node_end;
+	     start_pfn += PAGES_PER_SECTION) {
+		/*
+		 * Yield per section, so a pass that migrates nothing does not
+		 * hog the CPU.
+		 */
+		cond_resched();
+
+		ms = __pfn_to_section(start_pfn);
+		if (!online_section(ms) || !pfn_valid(start_pfn))
+			continue;
+
+		/* Node spans can interleave. */
+		if (pfn_to_nid(start_pfn) != pgdat->node_id)
+			continue;
+
+		rcu_read_lock();
+		hot_map = rcu_dereference(ms->hot_map);
+		hot = hot_map &&
+		      test_and_clear_bit(PGHOT_SECTION_HOT_BIT, &hot_map->flags);
+		rcu_read_unlock();
+
+		if (!hot)
+			continue;
+
+		for (idx = 0; idx < PGHOT_SUBSECTIONS; idx++) {
+			unsigned long chunk_pfn;
+
+			idx = kmigrated_claim_subsection(ms, idx);
+			if (idx >= PGHOT_SUBSECTIONS)
+				break;
+
+			chunk_pfn = start_pfn + (idx << PGHOT_SUBSECTION_SHIFT);
+			kmigrated_walk_pfns(chunk_pfn,
+					    chunk_pfn + PGHOT_SUBSECTION_PAGES,
+					    pgdat->node_id, &batch);
+			cond_resched();
+		}
+	}
+	kmigrated_batch_flush(&batch);
+}
+
+static inline bool kmigrated_work_requested(pg_data_t *pgdat)
+{
+	return test_bit(PGDAT_KMIGRATED_ACTIVATE, &pgdat->flags);
+}
+
+/*
+ * Per-node kthread that iterates over its PFNs and migrates the
+ * pages that have been marked for migration.
+ */
+static int kmigrated(void *p)
+{
+	pg_data_t *pgdat = p;
+
+	set_freezable();
+
+	while (!kthread_should_stop()) {
+		long timeout = msecs_to_jiffies(READ_ONCE(kmigrated_sleep_ms));
+
+		if (wait_event_freezable_timeout(pgdat->kmigrated_wait,
+						 kmigrated_work_requested(pgdat) ||
+						 kthread_should_stop(), timeout)) {
+			if (!kthread_should_stop())
+				kmigrated_do_work(pgdat);
+		}
+	}
+	return 0;
+}
+
+static int kmigrated_run(int nid)
+{
+	pg_data_t *pgdat = NODE_DATA(nid);
+	int ret;
+
+	if (!pgdat->kmigrated) {
+		pgdat->kmigrated = kthread_create_on_node(kmigrated, pgdat, nid,
+							  "kmigrated%d", nid);
+		if (IS_ERR(pgdat->kmigrated)) {
+			ret = PTR_ERR(pgdat->kmigrated);
+			pgdat->kmigrated = NULL;
+			pr_err("Failed to start kmigrated%d, ret %d\n", nid, ret);
+			return ret;
+		}
+		pr_info("pghot: Started kmigrated thread for node %d\n", nid);
+	}
+	wake_up_process(pgdat->kmigrated);
+	return 0;
+}
+
+static void pghot_free_hot_map_rcu(struct rcu_head *rcu)
+{
+	struct pghot_hot_map *hot_map;
+
+	hot_map = container_of(rcu, struct pghot_hot_map, rcu);
+	kvfree(hot_map->phi);
+	kfree(hot_map);
+}
+
+static void pghot_free_hot_map(struct mem_section *ms)
+{
+	struct pghot_hot_map *hot_map;
+
+	hot_map = rcu_dereference_protected(ms->hot_map, 1);
+	if (!hot_map)
+		return;
+
+	RCU_INIT_POINTER(ms->hot_map, NULL);
+	call_rcu(&hot_map->rcu, pghot_free_hot_map_rcu);
+}
+
+static int pghot_alloc_hot_map(struct mem_section *ms, int nid)
+{
+	struct pghot_hot_map *hot_map;
+
+	hot_map = kzalloc_node(sizeof(*hot_map), GFP_KERNEL, nid);
+	if (!hot_map)
+		return -ENOMEM;
+
+	hot_map->phi = kvcalloc_node(PAGES_PER_SECTION, sizeof(*hot_map->phi),
+				     GFP_KERNEL, nid);
+	if (!hot_map->phi) {
+		kfree(hot_map);
+		return -ENOMEM;
+	}
+
+	rcu_assign_pointer(ms->hot_map, hot_map);
+	return 0;
+}
+
+static void pghot_offline_sec_hotmap(unsigned long start_pfn,
+				     unsigned long nr_pages)
+{
+	unsigned long start, end, pfn;
+	struct mem_section *ms;
+
+	start = SECTION_ALIGN_DOWN(start_pfn);
+	end = SECTION_ALIGN_UP(start_pfn + nr_pages);
+
+	for (pfn = start; pfn < end; pfn += PAGES_PER_SECTION) {
+		ms = __pfn_to_section(pfn);
+		if (!ms)
+			continue;
+
+		pghot_free_hot_map(ms);
+	}
+}
+
+static int pghot_online_sec_hotmap(unsigned long start_pfn,
+				   unsigned long nr_pages)
+{
+	int nid = pfn_to_nid(start_pfn);
+	unsigned long start, end, pfn;
+	struct mem_section *ms;
+	int fail = 0;
+
+	/*
+	 * No section hot maps for toptier sections.
+	 */
+	if (node_is_toptier(nid))
+		return 0;
+
+	start = SECTION_ALIGN_DOWN(start_pfn);
+	end = SECTION_ALIGN_UP(start_pfn + nr_pages);
+
+	for (pfn = start; !fail && pfn < end; pfn += PAGES_PER_SECTION) {
+		ms = __pfn_to_section(pfn);
+		/*
+		 * Normally no map exists yet. Skip one that does, so it is not
+		 * leaked. The rollback below assumes the range is all-NULL,
+		 * which the MEM_ONLINE catch-up also checks.
+		 */
+		if (!ms || rcu_access_pointer(ms->hot_map))
+			continue;
+
+		fail = pghot_alloc_hot_map(ms, nid);
+	}
+
+	if (!fail)
+		return 0;
+
+	/* rollback: free the sections allocated before the failure */
+	end = pfn - PAGES_PER_SECTION;
+	for (pfn = start; pfn < end; pfn += PAGES_PER_SECTION) {
+		ms = __pfn_to_section(pfn);
+		if (ms)
+			pghot_free_hot_map(ms);
+	}
+	return -ENOMEM;
+}
+
+static int pghot_memhp_callback(struct notifier_block *self,
+				unsigned long action, void *arg)
+{
+	struct memory_notify *mn = arg;
+	int ret = 0;
+
+	switch (action) {
+	case MEM_GOING_ONLINE:
+		ret = pghot_online_sec_hotmap(mn->start_pfn, mn->nr_pages);
+		break;
+	case MEM_ONLINE: {
+		struct mem_section *ms;
+
+		/*
+		 * Until memtier is assigned, a memoryless node counts as
+		 * toptier, so MEM_GOING_ONLINE skips the first block of a new
+		 * lower-tier node. Catch up here, only on an all-NULL range.
+		 * online_pages() ignores the return, so ENOMEM is best-effort.
+		 */
+		ms = __pfn_to_section(mn->start_pfn);
+		if (ms && !rcu_access_pointer(ms->hot_map))
+			ret = pghot_online_sec_hotmap(mn->start_pfn, mn->nr_pages);
+		break;
+	}
+	case MEM_OFFLINE:
+	case MEM_CANCEL_ONLINE:
+		pghot_offline_sec_hotmap(mn->start_pfn, mn->nr_pages);
+		break;
+	}
+
+	return notifier_from_errno(ret);
+}
+
+static struct notifier_block pghot_mem_notifier = {
+	.notifier_call = pghot_memhp_callback,
+	.priority = DEFAULT_CALLBACK_PRI,
+};
+
+static void pghot_destroy_hot_map(void)
+{
+	unsigned long pfn;
+	pg_data_t *pgdat;
+	int nid;
+
+	/*
+	 * Holding the hotplug lock blocks online and offline, so no callback
+	 * runs and the spans stay fixed. Every hot_map lies in an N_MEMORY
+	 * span. Spans can overlap, so a section may be visited twice;
+	 * pghot_free_hot_map() tolerates NULL.
+	 */
+	get_online_mems();
+	unregister_memory_notifier(&pghot_mem_notifier);
+	for_each_node_state(nid, N_MEMORY) {
+		pgdat = NODE_DATA(nid);
+		for (pfn = SECTION_ALIGN_DOWN(pgdat->node_start_pfn);
+		     pfn < pgdat_end_pfn(pgdat); pfn += PAGES_PER_SECTION) {
+			struct mem_section *ms = __pfn_to_section(pfn);
+
+			if (ms)
+				pghot_free_hot_map(ms);
+		}
+	}
+	put_online_mems();
+}
+
+static int pghot_setup_hot_map(void)
+{
+	unsigned long pfn;
+	struct mem_section *ms;
+	pg_data_t *pgdat;
+	int nid, ret;
+
+	/*
+	 * Block online and offline so the walk cannot race a notifier
+	 * callback.
+	 */
+	get_online_mems();
+	ret = register_memory_notifier(&pghot_mem_notifier);
+	if (ret) {
+		put_online_mems();
+		return ret;
+	}
+
+	for_each_node_state(nid, N_MEMORY) {
+		if (node_is_toptier(nid))
+			continue;
+
+		pgdat = NODE_DATA(nid);
+		for (pfn = SECTION_ALIGN_DOWN(pgdat->node_start_pfn);
+		     pfn < pgdat_end_pfn(pgdat); pfn += PAGES_PER_SECTION) {
+			ms = __pfn_to_section(pfn);
+
+			/* Map only online sections, as the notifier does. */
+			if (!online_section(ms) || !pfn_valid(pfn))
+				continue;
+
+			/* Node spans can interleave. */
+			if (pfn_to_nid(pfn) != nid)
+				continue;
+
+			if (pghot_alloc_hot_map(ms, nid))
+				goto out_free_hot_map;
+		}
+	}
+	put_online_mems();
+	return 0;
+
+out_free_hot_map:
+	put_online_mems();
+	pghot_destroy_hot_map();
+	return -ENOMEM;
+}
+
+static ssize_t pghot_kmigrated_sleep_ms_write(struct file *filp, const char __user *ubuf,
+					      size_t cnt, loff_t *ppos)
+{
+	unsigned int val;
+	int ret;
+
+	ret = kstrtouint_from_user(ubuf, cnt, 0, &val);
+	if (ret)
+		return ret;
+	if (val < KMIGRATED_SLEEP_MS_MIN  || val > KMIGRATED_SLEEP_MS_MAX)
+		return -EINVAL;
+
+	WRITE_ONCE(kmigrated_sleep_ms, val);
+	*ppos += cnt;
+	return cnt;
+}
+
+static ssize_t pghot_kmigrated_batch_nr_write(struct file *filp, const char __user *ubuf,
+					      size_t cnt, loff_t *ppos)
+{
+	unsigned int val;
+	int ret;
+
+	ret = kstrtouint_from_user(ubuf, cnt, 0, &val);
+	if (ret)
+		return ret;
+	if (val < KMIGRATED_BATCH_NR_MIN  || val > KMIGRATED_BATCH_NR_MAX)
+		return -EINVAL;
+
+	WRITE_ONCE(kmigrated_batch_nr, val);
+	*ppos += cnt;
+	return cnt;
+}
+
+#define PGHOT_SHOW(name)						\
+static int pghot_##name##_show(struct seq_file *m, void *v)		\
+{									\
+	seq_printf(m, "%u\n", READ_ONCE(name));				\
+	return 0;							\
+}									\
+static int pghot_##name##_open(struct inode *inode, struct file *filp)	\
+{									\
+	return single_open(filp, pghot_##name##_show, NULL);		\
+}
+
+PGHOT_SHOW(kmigrated_sleep_ms)
+PGHOT_SHOW(kmigrated_batch_nr)
+
+#define PGHOT_FOPS(name)						\
+static const struct file_operations pghot_##name##_fops = {		\
+	.open		= pghot_##name##_open,				\
+	.read		= seq_read,					\
+	.write		= pghot_##name##_write,				\
+	.llseek		= seq_lseek,					\
+	.release	= single_release,				\
+}
+
+PGHOT_FOPS(kmigrated_sleep_ms);
+PGHOT_FOPS(kmigrated_batch_nr);
+
+static void pghot_debug_init(void)
+{
+	struct dentry *dir = debugfs_create_dir("pghot", NULL);
+
+	debugfs_create_file("kmigrated_sleep_ms", 0644, dir, NULL,
+			    &pghot_kmigrated_sleep_ms_fops);
+	debugfs_create_file("kmigrated_batch_nr", 0644, dir, NULL,
+			    &pghot_kmigrated_batch_nr_fops);
+}
+
+static int pghot_node_cb(struct notifier_block *self, unsigned long action,
+			 void *arg)
+{
+	struct node_notify *nn = arg;
+	int nid = nn->nid;
+	pg_data_t *pgdat;
+
+	switch (action) {
+	case NODE_ADDED_FIRST_MEMORY:
+		if (!node_is_toptier(nid) && kmigrated_run(nid))
+			pr_err("Failed to start kmigrated for Node %d\n", nid);
+		break;
+	case NODE_REMOVED_LAST_MEMORY:
+		pgdat = NODE_DATA(nid);
+		if (pgdat->kmigrated) {
+			kthread_stop(pgdat->kmigrated);
+			pgdat->kmigrated = NULL;
+		}
+		break;
+	}
+	return NOTIFY_OK;
+}
+
+static int __init pghot_init(void)
+{
+	pg_data_t *pgdat;
+	int nid, ret;
+
+	ret = pghot_setup_hot_map();
+	if (ret)
+		return ret;
+
+	for_each_node_state(nid, N_MEMORY) {
+		if (node_is_toptier(nid))
+			continue;
+
+		ret = kmigrated_run(nid);
+		if (ret)
+			goto out_stop_kthread;
+	}
+
+	ret = hotplug_node_notifier(pghot_node_cb, DEFAULT_CALLBACK_PRI);
+	if (ret)
+		goto out_stop_kthread;
+
+	pghot_debug_init();
+	kmigrated_started = true;
+	return 0;
+
+out_stop_kthread:
+	for_each_node_state(nid, N_MEMORY) {
+		pgdat = NODE_DATA(nid);
+		if (pgdat->kmigrated) {
+			kthread_stop(pgdat->kmigrated);
+			pgdat->kmigrated = NULL;
+		}
+	}
+	pghot_destroy_hot_map();
+	return ret;
+}
+
+late_initcall_sync(pghot_init)
-- 
2.34.1


