Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74569606A335
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pN6ahmES
Received: by kanga.kvack.org (Postfix)
	id 1B8C46B05B7; Mon,  7 Dec 2026 00:44:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1901E6B05B8; Mon,  7 Dec 2026 00:44:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 082136B05B9; Mon,  7 Dec 2026 00:44:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CB4336B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:44:09 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5B3581C42F9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:44:09 +0000 (UTC)
X-FDA: 85516096218.22.97793BD
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012067.outbound.protection.outlook.com [52.101.53.67])
	by imf08.hostedemail.com (Postfix) with ESMTP id 2FDC6160006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:44:06 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=pN6ahmES;
	spf=pass (imf08.hostedemail.com: domain of bharata@amd.com designates 52.101.53.67 as permitted sender) smtp.mailfrom=bharata@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796622246;
	b=QMVIOIF9xZ7RNjQF7m8VB05LoqPl91IHDoh/eH2zcnGCt1nEJUzD/cimZKW/lD8Iw668GK
	Lt6ATkkKJSk4NVQ8ncvthhxdrIDVJtwxa/FxclDBB30flvWDbvu62rlhSsb29qRd/ZcoXt
	CKkZ+CA0K+7Yy79eUrilj/tiQb00TxU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796622246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f6nXTkdCjGbVZUsKMLKi75OkBQV1UooQUbXvFSuE7Ro=;
	b=uvieAXsvAoFq/70c76WU1Y+MpmunJQ42R4fdpfhV7LC+u+bRX/uXmf84R5s/DFIGGpEl1P
	t0boALB9gUCrOXKCgRq5OAzNxHDZ9NlFXzaDZRiX9UVVJox7s0AYqwTA1LvsjGQWZfVq+N
	HInKVy9NB6LoEFUt0sn9/BP0qGEq0is=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=pN6ahmES;
	spf=pass (imf08.hostedemail.com: domain of bharata@amd.com designates 52.101.53.67 as permitted sender) smtp.mailfrom=bharata@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KYhxMOjgLgsK8vKlglH/mTaLDJlwGHsE8EPBoryWPIvDAO1ZcNKf+GC1xnWRS1ruSbgYJ6Jqd5nSMEu2JuhzDgIjUa6Ptn7V2fv+0sGIsxsBCWH6JutVbQyr8Wn8k1m2Ui6Tn7h6qeQ4bq43GdubFYuZl+Swo/tPHliLdoPSjDIyxMkKMTgPgx7r+vKhRXqQ8mBRuti9iHJ+GVzgK6KOboUzVpX4T+1birQZQ4//ADMwFS06Xc6/C5S/PxoHxquaQvvdmOR/+N+wm+yKyA4Mv2zqtzn4pKr2eZ58zQksK8T5Bqw74dVLY7rwfoOW87RG5Rz3vh0HzZFpbyhxqmLQMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f6nXTkdCjGbVZUsKMLKi75OkBQV1UooQUbXvFSuE7Ro=;
 b=iCXkCfckfqUyn26LLPZkAcDM2UysrWRcU1NlqmbzKiFHl5/q8yjKGJ8OYvsd4/UUVuyGO1gLIR5QNagkAytwtA6TavPCZzrecbXc3AF2OvoLrQ4u8Lc/ta0HNKjfjyFdhhsew4Jk/T4bTQ7fa4FH8Z/3/ZhsgE3zHECgCygC6U7IliIbTge5mIEz5dmkAE2gVlz/Ey2xk5I5LuU1IULZ1Kgt0QafQxNg1Kcfh0DAN7rE2TnwIfUQs4Ol7yn4b7eAYjXpoPHFhfhlN+AR2NtcJnCpNZtaxya9yeSTiFZGmHDOoj+dyRbZz1I4/jtH8SF92SYjDaUEMWMXCEdlvWEPog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f6nXTkdCjGbVZUsKMLKi75OkBQV1UooQUbXvFSuE7Ro=;
 b=pN6ahmESY9Crak+YkSiCzsTTjoSzQlX9DyZWrt6+9lRnU1Pc2ivpOzQN8MONlR8Ampw49KKf1gBTHrscVUDO76hqTrSZOKro3duVC8fnQe96KujgwxGr4jXNefxMd4xtDCCaviXL6Nt5sswp7uArnqosnJEr+Vq6GaHxypItv7c=
Received: from MW4PR03CA0311.namprd03.prod.outlook.com (2603:10b6:303:dd::16)
 by SA1PR12MB6678.namprd12.prod.outlook.com (2603:10b6:806:251::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:43:59 +0000
Received: from MWH0EPF000A6735.namprd04.prod.outlook.com
 (2603:10b6:303:dd:cafe::4) by MW4PR03CA0311.outlook.office365.com
 (2603:10b6:303:dd::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:43:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000A6735.mail.protection.outlook.com (10.167.249.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:43:58 +0000
Received: from BLR-L-BHARARAO.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:43:53 -0600
From: Bharata B Rao <bharata@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>, Bharata B Rao
	<bharata@amd.com>
Subject: [RFC PATCH v0 2/4] mm: migrate: Add promote_misplaced_memcg_folios()
Date: Mon, 7 Dec 2026 11:13:16 +0530
Message-ID: <20261207054318.416224-3-bharata@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000A6735:EE_|SA1PR12MB6678:EE_
X-MS-Office365-Filtering-Correlation-Id: 67ab1fc3-80ba-4779-cfeb-08df542516e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	FRIzqzCiR1JR1eg5vERxXCT4zWttMsnR6wqy6MgwpyjCZ4N0pXf1Rjgl6pga6aeRKQCGtX08S2lnw/XmdjjIrNW4utELYv54sqrosKAq38Uqlk7hAqj/+98oepYu3jp7jziFyeHrvlKf2vq8NORLYTpzYtYgDH+/vvlGX9MVhL6rwryCoM6VQmygV0nCDfGZ3ec2UEtdwVIiCBCv3gamgE0OUiaJNXSC9Mndxuwyi4e9GOBRE3UhpCKDe7hWMxaX5oRZVeV5tYdkJVco87rkMQorojHpXgWo1wu59Le5/0PdyIWTYbnWLCSbKPdQoTLHmQ8p8PkR/T1Ap6QcUPpZteic1MWYZrxJbjdXgT31zrRpHK6Wxz60LRJ4naC8qkIPLccsdl5+HOVieY+aZ478HO+im2fx4RTTpb7hLDtvYROYfljJVOcKqRa5lKx1gyKUdbn/uONo/LQrWRQcH/difUROHtx4k/oVOoRhGJHsDhTNHcP+Z2lxZ2E4iB0QhQJiWMpMVZe15HI5JyVaoU20zrMez/3j03TdlSzTLt0XrFcgveIjH9BuFyxm5CcBTYuU0YxonZMgr9Tns7HH31nPk6Y33l9EfShdzCO+suuf1BDhW5lvWyuQmPW62dKLnio8cQhy8p2sN6gTkI1jcNPXoSqXr7t0/SdkyuXWo6WBdBE0uXhif1celt6fzQQMkuOG8NNnXDE1EznAFWFQm34Htw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LdSxiIt90zgjMwUXyK5L8+vo0xa4cytV4tXBTJqA835/YHtXJ5D1EaipsgaeN3uJiC5JSEBK4MmYRQ1eesvteSrogat/2HrzCdC/t9Kq3RG7xUW55hIHWOeDyr7dm1nzRxUmOgUMues5vN4K36AIcdAQ7q+DmhEtlX683G1bVQlGhIoNNEGEFxDmNqt5pHo12gNEfM6HWVGWDWIi/xnU/UdVZn/uQkYBFK4b0qRuGQGwh3ZIO+Fqj3PDpEedpQXsMebUkQop+ZGmjsZQ1lZdDs+HDJhWilNViO4d/TIZccdgNQIOU2eEj3ijxfr8VjSMVBKp4XJKxjw+Hu+RRzxepENaWA9nNQCC/0Y21eyHksr5l6oEVXMqkugAJ6AZuqopRSt/H2q0rUZpL4LXDO8r5cdk3ykJVlgqLu9bSrKLc+tJJFjdCCvc9xFs5VTXBBVP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:43:58.3308
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 67ab1fc3-80ba-4779-cfeb-08df542516e6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000A6735.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6678
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2FDC6160006
X-Rspam-User:
X-Stat-Signature: 5nir49ywaepkipd5memz6qf9tjee9fyx
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796622246-712029
X-HE-Meta: U2FsdGVkX1/H67/rKKCCkoJV7Xsa9OwI2FGLx/f17etgpDTdVXiTKYLIZmvk8AFqK9pLXAWFjUL0LM5twQ9+wdUX0931es1LOTla+EhpbGwcNO4QSYswE1KKFYbm1w9rDInMY9Wou6GoecqRuPTx7beI6GjIAbBcerXvqvmlGNaY/o2uhgUQdzek0wfS2BFr+7GUBgeX0D3JRozcOBx0yXvdoo/wOb2AlTEjHD/SIvQH60np9SpXvykXnEOYal8q0rSJOFgCsK8EVnme5E9AHdtwU6a9DFRct0TIp+DQJ8ThSEqc1w+ayOCE5BPw3XqqZhMUAekFsBpEz7i4ohX6udlvSYqE9pyIXj31NSzoSq4o6sUrH9uOCibMdZC0RkLo4UzunQFag7S/ldlNLyrfo6SH9tq4nnR5V2XdJVOKguTXlOHi2GsWdkFaSiTJ6hPxw3BZjudKQV0ENRil31wAiufeWHa7SQqtHH0KunXItHzHbM6lUqWgV1/YSr9a3P43U5Wl5k5Q3bZdTPDgxWGod+HqjvS6+7aXcKl1B09BdSXWZ/PxPyi4xwfOQ7YqAFmncukrNqGwWyPJeCvVxESQeQ/NXaathiwlr9KUkB5u9nsmID86pSXJqnh3Pssp7zri3a6/Pwzja78zXCe5GjaaiWqwDFj6Sm0wP50dC0rujnJ0JH7cm7I61LPEjEDWlFqoosAFIxRXw1IrKkoT3xjTzui7umCRCCbqhrgBFsbCQWwyhlyQzmvNCLcnnl3dcUjuY6db9RjY/EA/mF6WFjNx8LvsR76PWF7n8IsT2QxWCxipojNvRHTYjE/Gu0q+H0cV5fQZTnJ+9omCfWG/oIGKNBgl3QmPg/5b/Jvi1Wiz5r5T5qycAfs/Lw80pS9xnHvDZYOKSt4D1JqjZA1mqJz427oamv2ES84pyLEXM6S7FvpiCFKGWdP0q9t+fDldbalzqgK5a0Ufr2oLVFKdpFz
 2elEg+Gu
 krDG7LBg1hs7x/O9utMFn2XNkziNyLCHZHMsisNSXpoQAjN9gFLA950kzWE4kqvKA4jaVSZfb/dkKXdXPP2z2tG9cs5FUPpb8Z8VEQP5dYX5qHPf1KrF5KqgjiilcbxKXgzejsX+OM3aVeinqM6QoUc+y1mq3qNk5q8UJki5hg5ZKyXSm7pSu5wT+qrD8FW3MEzafTp88fGripDcpzHmAOqnxaxxZcemGosWiZyJUCFIs5X8WKEa7Xp8+c4Zf8229SOJ4HvRWS0vLqiclUrq8bXS37YDtWmDXPmkGE0DBM0ghPmAf2nFfc9dtpf05Q4fpZGNZeFirjjFqUMogzs4Pzat1BA9KyMDM8VgXfruiaFxtmtYxkZvOJ5um17+/zh8PKJ8+jd27+OXpohNoAjiyKwm4qenxqnQxXbJ+9FVJwDZNC2sKrZvTIrzXHdsT94mVvBlIO9JWky1WmT9YQOOpKDAO3j0evij9dt1FK084dj9Zfm2TMH8/jIXqDBn/H7IjA3nd/6AnfryPg6z53ANG2p3P4j81R7v4iuaWCIpWM6/bN8USzCv7xyYvk6odbPSGXNBCsGOe1tv2qEfqJW2LrzIlQuhw7BrEzJMn3/PqTm8zwR3G4Mxjmn2JgaNMH/6i3hL1B+/YWTjf2hR0xRLGJSW9rAOwT40cXRis49SFLOD1KI77hcTGQSb29f9lV/H66gN3X2ai5bbA7JXq8WFgNlmcl1MRnh2L6zYchO+iIE7NP1YYai1Uu9cCkScE5YknBHGqiIbC6zUJw6h1rJFw0Nk+tOJj/gKKjKQyHGbAdpZ6XQ00KzzAXfr2BqP/WLbG0a8peQdhPuaSfnKzj8ugFIb/dxwSTM4dXMZwTvyKXTeS+bTIWOC5DQNL5ZdD8py45QZsfZQ2Pdoo7xedufuzFSZXaFnRhB1cxbmDWp1y3OE+sk2KnmTG64MVt1hP7g3+1aDWxryM3PYkxjY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gregory Price <gourry@gourry.net>

This patch introduces promote_misplaced_memcg_folios(), a batch
variant of migrate_misplaced_folio(). It hands the whole list to
migrate_pages() in one call so that the unmap and TLB flush costs
are amortized across the batch instead of being paid per folio.

The caller must isolate folios beforehand using
migrate_misplaced_folio_prepare(). Additionally all the folios in the
isolated list must belong to the same memcg. On return, the folio list
will be empty regardless of success or failure.

This function will be used by pghot kmigrated thread and is intended
to be called only for batched promotion of hot pages from lower tier
nodes.

Signed-off-by: Gregory Price <gourry@gourry.net>
[Rewrote commit description, memcg awareness]
Signed-off-by: Bharata B Rao <bharata@amd.com>
---
 include/linux/migrate.h |  1 +
 mm/migrate.c            | 61 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+)

diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 78424b3824c2..3bf0bada0594 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -113,6 +113,7 @@ static inline void softleaf_entry_wait_on_locked(softleaf_t entry, spinlock_t *p
 int migrate_misplaced_folio_prepare(struct folio *folio,
 		struct vm_area_struct *vma, int node);
 int migrate_misplaced_folio(struct folio *folio, int node);
+int promote_misplaced_memcg_folios(struct list_head *folio_list, int node);
 #else
 static inline int migrate_misplaced_folio_prepare(struct folio *folio,
 		struct vm_area_struct *vma, int node)
diff --git a/mm/migrate.c b/mm/migrate.c
index 72624f81cc7a..99a191f6ddd7 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2807,4 +2807,65 @@ int migrate_misplaced_folio(struct folio *folio, int node)
 	BUG_ON(!list_empty(&migratepages));
 	return nr_remaining ? -EAGAIN : 0;
 }
+
+/**
+ * promote_misplaced_memcg_folios() - Batch variant of migrate_misplaced_folio()
+ *
+ * Attempts to promote a folio list to the specified destination.
+ * @folio_list: Isolated list of folios to be batch-promoted.
+ * @node: The NUMA node ID to where the folios should be promoted.
+ *
+ * Caller is expected to have isolated the folios by calling
+ * migrate_misplaced_folio_prepare(), which will result in an
+ * elevated reference count on the folios. All the isolated folios
+ * in the list must belong to the same memcg so that NUMA_PAGE_MIGRATE
+ * and PGPROMOTE_SUCCESS stats can be attributed correctly to the memcg.
+ *
+ * This function will un-isolate the folios, drop the elevated reference
+ * and remove them from the list before returning. This should be called
+ * only for batched promotion of hot pages from lower tier nodes.
+ *
+ * Return: 0 on success and -EAGAIN on failure or partial promotion.
+ *         On return, @folio_list will be empty regardless of success/failure.
+ */
+int promote_misplaced_memcg_folios(struct list_head *folio_list, int node)
+{
+	struct mem_cgroup *memcg = NULL;
+	unsigned int nr_succeeded = 0;
+	struct folio *first;
+	int nr_remaining;
+
+	if (list_empty(folio_list))
+		return 0;
+
+	first = list_first_entry(folio_list, struct folio, lru);
+#ifdef CONFIG_DEBUG_VM
+	{
+		struct folio *f;
+
+		rcu_read_lock();
+		list_for_each_entry(f, folio_list, lru)
+			VM_WARN_ON_ONCE(folio_memcg(f) != folio_memcg(first));
+		rcu_read_unlock();
+	}
+#endif
+	memcg = get_mem_cgroup_from_folio(first);
+
+	nr_remaining = migrate_pages(folio_list, alloc_misplaced_dst_folio,
+				     NULL, node, MIGRATE_ASYNC,
+				     MR_NUMA_MISPLACED, &nr_succeeded);
+	if (nr_remaining)
+		putback_movable_pages(folio_list);
+
+	if (nr_succeeded) {
+		count_vm_numa_events(NUMA_PAGE_MIGRATE, nr_succeeded);
+		count_memcg_events(memcg, NUMA_PAGE_MIGRATE, nr_succeeded);
+		mod_lruvec_state(mem_cgroup_lruvec(memcg, NODE_DATA(node)),
+				 PGPROMOTE_SUCCESS, nr_succeeded);
+	}
+
+	mem_cgroup_put(memcg);
+	WARN_ON(!list_empty(folio_list));
+	return nr_remaining ? -EAGAIN : 0;
+}
 #endif /* CONFIG_NUMA_BALANCING */
-- 
2.34.1


