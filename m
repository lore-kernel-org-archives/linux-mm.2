Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9FF3606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ma5huo3E
Received: by kanga.kvack.org (Postfix)
	id BCB3C6B05B4; Mon,  7 Dec 2026 00:44:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA1F36B05B5; Mon,  7 Dec 2026 00:44:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A90AC6B05B7; Mon,  7 Dec 2026 00:44:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 055276B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:44:04 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5AD2C1407FE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:44:04 +0000 (UTC)
X-FDA: 85516096008.07.E6955A9
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010044.outbound.protection.outlook.com [52.101.46.44])
	by imf28.hostedemail.com (Postfix) with ESMTP id 49F7FC0002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:44:01 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=Ma5huo3E;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf28.hostedemail.com: domain of bharata@amd.com designates 52.101.46.44 as permitted sender) smtp.mailfrom=bharata@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796622241;
	b=qvoc3mRUTHyma4ZT3ca3Zd1K40S0loC9Vgq7dNl+fdHygsAXJQuZjs12/EOntsYvGWrGcP
	AFQxGjMULdevAd2SiHxDB+t52TcAvzCGYlUN8ffqJkR6DslqsM6bIgdIf4IZWwrBwIe7HE
	DDPto9Ub3WOm0c15TkN1YNib/TY9TxY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796622241;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=qyjVl73i4OD0aHIW/xmyZ5Ee+GcL3NSq4mY8p1lmHDc=;
	b=jxGudUg5WWmjztN4dgL+a/u6oFUBBr2Ha6+8SjkOYeELH/WybZafU2AniJd4cJnpoZujpl
	vBZFlGHMxU4W64vraPYX1VYlKtD2PGJ9IL41LqPGpb9r/cdk2bMrJ3c9XNk0fNR2MjFCKG
	kPYGCT/h127xesQ5MMf/ggxBohtdEIk=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=Ma5huo3E;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf28.hostedemail.com: domain of bharata@amd.com designates 52.101.46.44 as permitted sender) smtp.mailfrom=bharata@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wFfZm8rVLHeNmX5WefKP90oXWrPXpDoknMenh87ar+oK2qOmTpfwL7UFCSt/tHAtf9TftWlTfJKtlipmjVsgq3iKj0cbGghY6/MdpBTnj4o4tyswQ91n6qi8NESOJXqxye7xhnIxIGIg6KhxJXEtZdjAiTyvVrD8W9kV2SevOUigSibxKdl/h7AqieppbWBzgexPqmuxxeR+vRbqGNDSh44rexc/JA7MCAf4DzoouhWFSK1agQKPqG4RljFr8+94dMAUNQm7J4xNSmjZWTfjdGApgiW+0dnk9N+OkW3ruP0LW287asdCNQvXy9kTqbkkqgqK2Sl4m76VxfjBsNA+1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qyjVl73i4OD0aHIW/xmyZ5Ee+GcL3NSq4mY8p1lmHDc=;
 b=G8rGxd5teBb/OKMTWq80wvyuTlycXUuppgYJ/ndLsIF/9JUQWi9PB827FC2I+4cD0RSpeVISgaILa2GcwtOjRJP9QWdvUlvLUZc18mEn+DUsD4ahJor0IYJegmEq9cCBuMV+Iq8HZa8MQJ1dDVZu4xR7LODIOA2wfB4OZA5oO4+axxWmS4CIZJ123dAZtGfCQuwdCyzzg9+FMlwwGpBypv/yzzqhhflRvq1LkL/DRWcx+uFYToFj2mJRQhqY4n279YkInkSrlDavt687nphftp2OUt7dzu5wMzFsjGybIrhu6wckUyTLWJ1j9BrBlrbq/rS4ZLezDbKUng24cUfvOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qyjVl73i4OD0aHIW/xmyZ5Ee+GcL3NSq4mY8p1lmHDc=;
 b=Ma5huo3En2+vmaWfO78wRVHHWxGqx5EVoNxaqBQ4diSXusMnZ6beC6SQ+Yka6vswaUUuuWq30plGV9crHYFi7TlIRf04uV+Jm7JmyGlrC6OH+mqkzre/LxQGwFoveSX2Pd9yX6euL9qgoB9NhIknbx8OfsjMbZ7oO79hxkV8UWY=
Received: from MW4PR03CA0119.namprd03.prod.outlook.com (2603:10b6:303:b7::34)
 by IA0PR12MB7506.namprd12.prod.outlook.com (2603:10b6:208:442::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:43:51 +0000
Received: from MWH0EPF000A6730.namprd04.prod.outlook.com
 (2603:10b6:303:b7:cafe::72) by MW4PR03CA0119.outlook.office365.com
 (2603:10b6:303:b7::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:43:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000A6730.mail.protection.outlook.com (10.167.249.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:43:49 +0000
Received: from BLR-L-BHARARAO.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:43:44 -0600
From: Bharata B Rao <bharata@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>, Bharata B Rao
	<bharata@amd.com>
Subject: [RFC PATCH v0 0/4] pghot: Async batched hot page promotion
Date: Mon, 7 Dec 2026 11:13:14 +0530
Message-ID: <20261207054318.416224-1-bharata@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000A6730:EE_|IA0PR12MB7506:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ed30221-f7a9-4278-d1ae-08df542511d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|23010399003|376014|1800799024|36860700016|5023799004|11063799006|261009223027099003|261021123027099003|261021121427099003|18002099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dtlWGmAHusfxXIP90s5boygd+y6tENf/v7I3ciRYbKRj4Q+GhmclN38+NeNLynYVmMBWExethpnEueYLPT4RxmoudYOBwqU4T8s1mA4VBu4a+OFDd+u7GMnbjyvyArykOPIc7T3EVBoMUZJRcIcmqKy2zQg2Epwefk8od/q6gMNzS7gWTSmf2grZpPWGRM0HkoqcAFQKT5Ua57uQ21RqtlfQZ4ITgdZLUlIh6nG8ipQ8S5IilcOa0XnfUrz2ix1i0vtNiVhEKCjxFA6x9U2Lcrc3gpKI1ewWRyzTuD5aMrKPARAANZFWGAUjRN0XxPvweNmSVjqM2sxvPN+d8dxlLRzWCSpj2tADG/n/3soeMmGdOJdE5TJuMLU93nRceGW/xzuu6WMGZZsxaIwiMzBhEachAW8pIq0g1z7ViT0VmFCrzk/Cq0Wxjt0UYOxxltRuowu5CTVnjAA7XpKI/MdVZmc1UyzUIUEs78b4/Aj1U7EFsze+8HhoawrbYlQ1SO+7O/dWUXjVRzKowkBgNlx8q5FfmLWEAR8aAc/KxdQnbxkNXr326kpPl7x35KFyYcJOCUGhmrAPc+69poTnwSNE2Tqxu3p4UjUI0GtV/uyFK3P1CmRc21GLYQ4tfPhFlpOXIk832dnfBZzUsy7RqJvudd2ICkX2HRNvZ07TsPGB8MHv0dmYuel5AcKDDKITRlfnPYB46uXYGnsYinswnl3c+w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(23010399003)(376014)(1800799024)(36860700016)(5023799004)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	p99T36rjitsrodYpdZU7gO2ZPPScWi7PMxWHnq5ULuSL6ql06L0LV2N9ZahuE7w+JrvMTZsLukfiLBHen12P8Khn/4pvwSC+zBsbQnZdHCb94nCccMV5NTRK41Y3hwE8kqgBxCi3+GcmOBQoXs/KKK2aLmgfQe4CXK7hk1Y9DtEH6GfraMTEa/Fv/GcIqxdJRZHpoEL7cks5mFCsbp8/TgMw71jXURymO9QbsiIHIWt0ScCmtgXRZ+KjayFhHqpXiBQJFb26CCbGBFojnPJ16nz5hqVuVErYbXsoSwSe4UKdNduMbAOU43qrxxEavMuXTLdiJA0tVfFqDamw+q6kj1nH3nqraw6Jtcy96b3miay76L+53m9I3ojVobrBkzoXtuRr0lqUXl4gC4jv5QPAIEwXzW066+y70VbcTwGc5ly5hMW5VHIUFAlR5ZOCRf5I
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:43:49.8031
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ed30221-f7a9-4278-d1ae-08df542511d1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000A6730.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7506
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 49F7FC0002
X-Stat-Signature: 455wqkd5eaw777kkeqixjj1t9wodru4e
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796622241-383049
X-HE-Meta: U2FsdGVkX18PZXnuwq8P/KDRZ2IuKMw0L3a3OETB79SfGZIGmFoS+W+cQVMGzZg+YEC1q7c0T1LxHGql0Is1lfAyrOEFdezWEq71MeYXoueIr8RWfpATbJkBCCSSHnk+vr3Yk7wMegl7Il8oRkvUIv6wJx7u8MBXUOcNKo8a5STRy4qUmo9d+R4fHSAsKmuwzXtWuUEjoZPCUWIyc/J1Qm4iYTWDvxIj5WB8yyIyE99ZvFD1rAoPJ/YxHELywLaQxOqJd4If3oM6m6jbFfHdn4athT1WSrakVXGf8LGa2WLW2eCovUtbLgTAJ+x032rhTUjg8teGSPnb/SId5h39KZnhCOD6wpAUALKS9N40eYNgQlNQwRtWl9mXmwfqyWQ5+PmVjAnjQFuhA1sw2qkUkGtmi+z51ijYiwNUL8pvwWi8fkR3cuXgfPYZV7bN4S2/nkeLjTVJb2cEDhQjG7xcJ7T1j5m3k/p2ER6FQ2LB8uQPFlgsmzRU92Gs7atB0auRXlOggM85yBSoKleeloHuf15ntxn4+gsEDhJiqzT4E/xg2woiOX4XEHP6eDnMbuZSh+UQ2Kbv9jKEFLc7YjRG6/72yo1vdaPk0DSm0JHHTsCIzUT7aoKY7wVT7m5svg3IBXzGRwi6IU/Sxm3S5eqZEa4fdFkZLyDS0wvWxpPt2fFr7rJcOlSQIAfIgyjWS9cdZ0puPmWGpr0EBvyLxLooIGJ92W4IDMaeYk7eK2ljz2nVJ+lQvyxHsd0sgVc1QKmRk5lNyyFQShmuaRYxd5bTikVaRTe3G4y1FMT0+HHupCNJAb6QG3E5S/IeYATEM3CPxLSXsAbby8orh2Nh4D/pmVQNVvcGQEYztA/Lnry+6MdIGh3nkG4Kt9Kc3wrbt281Fht+utkbOofZY09HQcP00qpVgSujK6hD2zmdwZENLsz5OaQWLjMsNX0JdawY4UmMTuqeo2KlPbOOWDQpIr3
 HBczA1vL
 T7I4CKcn0pUn0949j14OwnpVMVJsgbNIhX1dIu9AOzZmeZ4YLlSDXAm5wV2690RbK+ElbnXEgIXvX6oUst1Xo1g7KkacVWX4pfY/r1v9BWH7K9HVH8ccCZ2rXiCn3DIctkc5Ilyo0bWn/ftxkwYbZjsgZsF74c4o+Q2yZxo1OZn4qiTWWCVqltybtBk05D+XQ3GbyVzfi+LkS5mEz1Se/7cCihciUy3b6N5FNfkGobyktKmwnVLT1p4nO79BnFPe3JksHNFAIyRDqz9YWyn4ANx2vpu+EiXIJyW5HqDg9xzeI+Su9L+9SDm7LLbyNQ2fJoaH8ZzT5TKkr+Tz+YW2FCxzAC+oQLJBolVfGAD+TOs5oEWXCNCp/DCxMAfSKRSzM/cDychFyWdbuXHD3yAGbzOMLIc3um26FdapubHGAeqd9/DXde75rDi+TrQxZDiMJDu0QQdfvlQFvUJd/KnRTFMZI6n48EMlDcBgxOl8ExSUTx9ih349c2RW2Prq/3bJnkgfQWWMPFs3XFFPSIu77j+aIB18HZtw7ENg6gIFxZNpceGSqKNo/QaQerOe/hk6MtPAAw+7cVpKhcC3kWfcjKW0gcW1FBLWKP/8ZHs1bAss1C/Vq/tVnp7sR0Xrsdc8i06gXODh7/lBemNLDHZXSq5aXggaDcN2wUpmEWJWbizt+PNA1ynn8W/xq7WuoSeeT2zm9pD73b3BG3jJqGQaIjBjX1ebJn1CI8Caac9TJiNXJ1B1vJ1GYqjt/GE9FZ41zVqIijIhmcWTWS/aXlGdIA13gPXR/Ci35j7/s
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pghot was a subsystem for hot page tracking and promotion. It
collected memory access information from multiple sources, classified
hot pages resident in lower-tier memory, and promoted them in batches
to faster tiers via a per-lower-tier-node kernel thread (kmigrated).
It also moved the hot page promotion engine from the scheduler code
and made it available as generic promotion engine for all sources.

During the pghot talk in LPC 2026, it was suggested to reduce the
scope of pghot to just asynchronous hot page promotion to start with
and get that merged first. Accordingly this patchset just retains the
mechanism to record the migration requests per-PFN, which the
kmigrated kernel thread later refers to, for performing batched async
promotions.

No changes are done to the NUMA hintfaults based hot page promotion
mode (kernel.numa_balancing=2) except for handing over the migration
step from NUMA hintfault handler to per-lower-tier-node kernel thread.
Some behavioural changes to tiering mode are described in patch 4/4.

kmigrated needs to know which pages need to be migrated and this
information is stored in per-PFN migration records. Each record of 4
bytes stores the target NID and migrate-ready bit. The records are
maintained within a per-section map hanging off the existing
mem_section data structure. The map is RCU-protected and also carries
a section-level "hot" flag used to gate scanning by kmigrated. At 4
bytes per PFN, migration records result in 1GB memory overhead for
1TB of lower-tier memory. Additionally the one hot bit for sub-section
size of 512 pages would need 64KB for 1TB memory.

The tiering mode of NUMA hintfault handler calls this pghot API to
request async promotion:

/**
 * pghot_request_promotion() - Request pghot to asynchronously
 * promote a page from lower tier node to a top tier node.
 *
 * @pfn: PFN of the page
 * @nid: Target NID to where the page needs to be migrated
 */
int pghot_request_promotion(unsigned long pfn, int nid)

This API stores the target NID in the per-PFN migration record and
marks it migrate-ready. The kmigrated thread picks it up during its
PFN scan and promotes the page.

Test results summary
====================
All runs are on an AMD EPYC system with two DRAM nodes and one CXL
node, comparing NUMAB2 on the base kernel (sync, migration in the
hint fault) against async-mig (kmigrated, default batch of 64).
Detailed results for each benchmark follow as separate replies.

- memcached (8 worker threads, 100K GET/s fixed, 69 GiB promoted):
  While promotion is in progress, client p99.9 stays at 79-85us with
  async compared to up to 198us with sync (4K). With THP, it stays at
  90-104us compared to ~170us. This is at par or below the no-tiering
  baseline. Async also reduces the total promotion work, from 59.3s spent
  in faults to 17.3s in faults plus 22.6s in kmigrated.

- Redis (single-threaded, 100K GET/s fixed, 77 GiB promoted):
  With async, during promotion, the client p99.9 drops from 170-359us
  to 58-64us for 4K and from ~285us to ~61us for THP. This is close
  to the no-tiering baseline.

- Pointer-chase microbenchmark (32 threads, 2M promotions):
  Time spent in page faults drops from 21.8s to 1.9s (mean fault latency
  10.4us -> 0.9us) and kernel CPU spent on promotion from 23.3s to
  6.8s, with no change in completion time. Batch size 64 costs about
  40% less kmigrated CPU than batch size 1.

Compile test summary
====================
The series was compile-tested across the relevant Kconfig combinations on
x86_64 (gcc and clang, W=1) and cross-compiled on arm64 (4K, 16K and 64K
page sizes). Combinations of NUMA_BALANCING, NUMA_MIGRATION, MEMORY_HOTPLUG,
MEMORY_HOTREMOVE, MEMCG, TRANSPARENT_HUGEPAGE, FREEZER, DEBUG_FS and
PREEMPT (full and RT) were verified, including each of these disabled in
turn from an everything-enabled baseline. Builds with DEBUG_VM, lockdep and
PROVE_RCU, KASAN and KCSAN were also done. Since PGHOT is a hidden symbol
selected by NUMA_BALANCING, an existing config with NUMA_BALANCING=y
resolves, via olddefconfig, to PGHOT=y (with SPARSEMEM=y) and builds
cleanly, while NUMA_BALANCING=n leaves PGHOT off. PGHOT cannot be enabled
on its own. Kconfig resolution was also checked on riscv, powerpc, s390 and
i386, including FLATMEM requests. allnoconfig, tinyconfig, allyesconfig and
allmodconfig were also built, as were 120 x86_64 randconfigs with
NUMA_BALANCING forced on. No build error or warning was seen in any file
touched by the series; the few randconfig failures were in unrelated drivers.

base-commit: 4405c18c95d2d0f99f6c581ef0ee8591a1aa6ccd

Bharata B Rao (3):
  mm: migrate: Allow misplaced migration without VMA
  mm: Asynchronous hot page promotion - pghot
  mm: Switch NUMA tiering balancing to use async promotion

Gregory Price (1):
  mm: migrate: Add promote_misplaced_memcg_folios()

 Documentation/admin-guide/mm/index.rst |   1 +
 Documentation/admin-guide/mm/pghot.rst |  44 ++
 include/linux/migrate.h                |   1 +
 include/linux/mmzone.h                 |  14 +
 include/linux/pghot.h                  |  91 +++
 init/Kconfig                           |   1 +
 mm/Kconfig                             |  11 +
 mm/Makefile                            |   1 +
 mm/huge_memory.c                       |  23 +
 mm/memory.c                            |  23 +
 mm/migrate.c                           |  72 ++-
 mm/mm_init.c                           |  10 +
 mm/pghot.c                             | 837 +++++++++++++++++++++++++
 13 files changed, 1127 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/admin-guide/mm/pghot.rst
 create mode 100644 include/linux/pghot.h
 create mode 100644 mm/pghot.c

-- 
2.34.1


