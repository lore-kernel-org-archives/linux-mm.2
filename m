Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7FEE606A33A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ydcs1NxD
Received: by kanga.kvack.org (Postfix)
	id 139E66B0709; Fri, 11 Dec 2026 08:17:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 111626B070B; Fri, 11 Dec 2026 08:17:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF36D6B070A; Fri, 11 Dec 2026 08:17:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BFBF36B0708
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:17:02 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5D5A0120A06
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:17:02 +0000 (UTC)
X-FDA: 85531752684.28.8753CEB
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011016.outbound.protection.outlook.com [40.107.208.16])
	by imf11.hostedemail.com (Postfix) with ESMTP id 450E540010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:16:59 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=Ydcs1NxD;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf11.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.107.208.16 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796995019;
	b=cIrauIl76/ioz9yFEfHYzZ4jVRwaI/4LrnsmnPTKW8XzeBoGzM3FfTv9Fc1IQZBVGaKmMl
	SheaCycEkqWETQubCRpMaDNW0kSpC0onIDR8cz/ukpze2up3LWsAe0L2jO9fcldeA+Ajqo
	WSbOmO5Xmp37tkZ0qwgfIgW6vkphc6k=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796995019;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CRNks5+TuarSFJ9stgWdHxM25zGTxD7NdVOzc766mUU=;
	b=r8webBDh6vfWZpcB6EEg/oym/bLi/LEBA3hYyjtUSuqaZd96KeMQi26czIQfnKv3Fmc8A9
	OZ6gYsaTbdkSVu01LQpuFswCgNTt/8B3cx45Os1AZqaJ+BlQntxLULDqjUUS8dw2iHTfuV
	oP3G9js6IDZpnhBDWpfrWwCx+wqPvBY=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=Ydcs1NxD;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf11.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.107.208.16 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vgGCxSVtSSddYp1jBSPORRb5VD2QWjzlK1IESkE5sBAfSMcviBQ1WgK1Wcul9A/ZfVu/K640VZz8VoBehkOoIirXlQ1WfoIgM7eebFnQj4A+4Rio9f1JG4HkReopc2TdA7e8cC9mS/IRvT0IxPpvqtPndR1d5VdvrJzYbEODjRtP5kX9kZEg2sWt2umVe1pZcX4kYyA6NfEqSGFjSvmG82sW0cuYbCtXGGFC654IM3JdTyATK4feLlQCvLw5X0UijmgKB4MDQQri8oL+LJgVf8URVT7X93kG0xdAymrZybRItEF7QmY3PpfY20yEercGQcwcK5mEBoNVInoznhOz/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CRNks5+TuarSFJ9stgWdHxM25zGTxD7NdVOzc766mUU=;
 b=XUBu5wj0K/h5H7MKhn2ZWTH1NLkC76NgRDjoyP+mPslJ8gYbpZEl9rva8q0QaKuypDpuSWEWBGkUtHRfhbBHID98JuzjW/RA60h1MDf1dcFO0d/AkRPd7oui5KjpCAZgBpPHi7KSKQNwM5BCj6kvAWkDMTAqn2ccgzZwGaA9LtUeae4hDJJgodGE/qYelcTg3/v0YS9kd5XJenujV5ZX16h2uh1hp+VA9Hfq8oJaQqw2e4X95K9agbP7mJ328IFua5fuv8WEysj8MSgWFlRQJdcYr2vyTQCmYkJOYIHPa8Ti58AviOjz6HA/HcVmuE4SPmgzrkm/NIVspjEa91hK2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux-foundation.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CRNks5+TuarSFJ9stgWdHxM25zGTxD7NdVOzc766mUU=;
 b=Ydcs1NxDfxRqXIlihNXSSgVtqbA8k6nUWDub/YQyo3MdVO5+7PluiHFG9ghTtehfthrxoFhUCeXnd5904qrekFo+0meSfOvxqr9HT91aW4j8IVZ0OU20T6+VGMu8xIApSJ7CsU0FLHPffEVcdCuSFHqKvpSOuVrhMfhNF1e0Wgw=
Received: from CH0PR03CA0219.namprd03.prod.outlook.com (2603:10b6:610:e7::14)
 by CH3PR12MB8330.namprd12.prod.outlook.com (2603:10b6:610:12c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:16:51 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:e7:cafe::30) by CH0PR03CA0219.outlook.office365.com
 (2603:10b6:610:e7::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:16:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:16:51 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:16:50 -0600
Received: from pankaj-M75q.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 07:16:49 -0600
From: Pankaj Gupta <pankaj.gupta@amd.com>
To: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka
	<vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
CC: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>, "Farrah
 Chen" <farrah.chen@intel.com>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>, <pankaj.gupta.linux@gmail.com>, Pankaj Gupta
	<pankaj.gupta@amd.com>
Subject: [PATCH v2 1/2] mm/page_alloc: rename cond_accept_memory() to accept_memory_to_wmark()
Date: Fri, 11 Dec 2026 07:16:47 -0600
Message-ID: <20261211131648.280549-2-pankaj.gupta@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211131648.280549-1-pankaj.gupta@amd.com>
References: <20261211131648.280549-1-pankaj.gupta@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|CH3PR12MB8330:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a6557f4-59f2-4bc6-673d-08df578904cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|7416014|376014|1800799024|82310400026|18002099003|22082099003|261102130727099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|10067099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	lVquRQZ/HT0edBAdkKbNXo2jQZpepLp6T3B0NRftwAclRUlqb3/6q+Ow/udAE/4WD4Tf5hEs+4SLvy1uzzCHNyFhAIy0fUvFatUEa4jS5DWCV5U6fDhotLz7RWe6LTj9Unt2C+E+ZYMWDDnqSXfcCS/+HNmmp20xqIvXM2wN31pGxat9QlczhXVvI5rGpTFDWe2I8+qcjDoQcSFhlsj7+jkdx5NChqPAF19Maqfc3mJnnBqW1UqDgBpZ7qEwQbYVEcQ4/x21LcrkgCFX6R7wmeF39OqOKoKOFzT73NpSR/N7ayRf7d2UG9ngftYTxnLwXmFXtWPyyCWjM9wfZr4XTZvnNAD2MIX9i52NNEjiu5qn7TQzlReRo8nZKrJVnWCgZRwWaeznFo05/Wk9gGOeuV6vWxrCiehnVepN6SHnC2YcdzuO9DxCLeneC6M64rWAx+uwqQuEyH82G/+kOmJCaq5kGfwewQxrRvoKF8iPwGRfIYKhvGBppMKc5EiFgen62OK37rt8kcV4f0NFpVCuYIyi8AfcVDy0apN/8QaFRHRmL5KXydxmV8N37pKGF3NYPlMrUGgzJ/yGa2XW6IUopQdlpo3LLG5ImurhByAIt+9YYi87e2SaQlTxnVatuC+uldN1N56o5TbGKOlRJBT0O2a9Untk0xTDfrKdqz+7Z+b714hbczyHgKWJNhrWGFJAocNErXMb4k04i0uX2Iyepg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(7416014)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(261102130727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(10067099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BGWxIpb9hkHPB8EMaRmVQ8/9pqJ98Tn/VyFqnmq+oGtguXEAP0Tcku8i4f4oxqm65o2bbDIkIUZTefuJ7zFPIGKqtzssNzaJTfPTLzR1ZGUzbK6wHHj2jVbFJFhsoaV9c26WmiYm8uuPr+rk5NNEVtvzHE4xuIja2ZIEA2etATgSbMRIpSwD7fM+qSUx5hKDqDRnlz8YWJAJqu+Z1rYtXIJ7hqsGEZ13BtGxtrg4BnOh9+bB2z9D7wYK8eR/XjUGV+ui+Jr/wUy8VQVagfFgp5pqeE1tmoKU/WeA8ex0BI8SjYnXLfZOJdgeG/t7ckZRkhLf86Yh6VR5dA9aQgh63ljoV0bvEQlJfpvsGYaIMaVDVDyRS8F4W7V9aGFiCr5Abb3vm945PqfXCnW2N0hkftX7AOPXp4C8AT4VB6x5jnvVgY14ZcVZTXIzyYcDU0Cl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:16:51.2145
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a6557f4-59f2-4bc6-673d-08df578904cd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8330
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 450E540010
X-Stat-Signature: fet7yaucw9hjypyuxep3yw5dhh1prjbn
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796995019-257614
X-HE-Meta: U2FsdGVkX1/XAXYmWoN3tF8P/UmXXyNCCV7PJUW+9wDXb2tJV63zyUQd5TAw0QC/fl0yo7yyvo9NSj7h6+0/mIW4yclJTQqKF5CrYNrimwh/mWvleItIIi2YnBiID69ZHs2h+F3Lig9gFBKd+Hwe4wN0rgHpl4crQMQwG05if9/LW7XbNY6ZaDbwWC8YLfODsWd9ajuj2gUk0JVMWzOYi0qKXy6Js3Vn2V/4lB4fiCon0fJXhQV4tDPDBAtV/vV2FU3miyvNIlArTS08TxY0N3LbtCcva6UORkM+nGc56cXfKlvXwMBanpZGjokeiuz5ULE7kfxNc6Foxk8Hat709M+WJqrldZHK8KTtge0sJ+MhJRu39bx0V6ukwlQlNEWiMiVUr5OdkMCD7L8aJ2rs7UXq/kp/ZcNWNW7g2REKq9U9ahIpe7oDEPXf/R46KhY1r04n32SHBQNMxu6T1rN01WyHQK+gE9iJQnz3+vxSscnkQ/K4uy1+WZsH02Imh+s3fem+Z/yLKNJUTkMJzyQMbW6l5V91sY6ptZc3lmr8nl/DMzou8cMGee5GrI7rPgXdhL+a4mjgisfw0gHlpV79cplfRTse8bYimFOK9JNAC2LOabxdWfYwpshPK05lrwg5nESKJze9HvNnNwrmYer7y0hiXBixXwsctCm8dcgNjgoBTWVqFiFc88q+pOrcMCGdBWx7KIvMYdWp2UgvPwiBKsrvf9H0mPACpzXj4mQdPUup6c9nfQs2vTw1eb6fL1KvFm7ldeyWTY+73dZtQQ8fDa0560r1xy2UAldreiJvSmCJidW3cnGLILJiDLYLX0Gbyyln4/ekmKbNiDsZi8dtb91qLgSEEYvjF9Z0acGvCpMzkRNIg7RU2PqnSIUvu6GoRdxTdkTiVesZpvpx/SCjNWHTrhV1w42YL3ixw83mjSMbMGTNPgcYf+LU2v5eKOfT3K4qd0f/rxLv4Y9wlP/
 nMppnNY+
 75ZiBkMFQ6BolBeDW73HVpZxfX7e7ideKMLioFQsdmC1sn8w4L9THmnFvZmrLjc4HeCq0p7KWz03JaOInFe6/xXywRxnJPE4GkfrZwbFbg5q6S/mAXV0D913WeponHF4tho/1VwkP6prA8vY04a4CQK+t82myZxCHaqxJHAaORYGcfVpBSeriaYwLG+YmxaEqYgJlJ8mAFPqm/rXIaQ09pc5V56oNoC7LY3yaVCRe5N22uvrVQvoYk4BnyMm4pJe5O++iX109mjfdggPLGCfiM1XOQL2UFJ2ABW08ACEA5syYRx/dCbjy73ImFjpvJ85zzZwPLsGZMbfqNYPYbnsOaBhHTJxYEmub+1yb+NuzVgCjOxrILeV2FP0PBud5au/jOgcfAc/MO8bc6uWAAleYbJWnvStgkoZ6ZCeFq7EBbjsyYV6re4nCDKrvg8ZVwaQHFsyFxfkkFeEu+hsMZWnmmlv7CzKDJhwviKhp00+KlYAipKURYEcY7Pt08vQzyAwUvc+u1LGvq09A5DWEM6nwDnviNfbyRB7HGqRGqBQQjZYxVoH+FjALhBOxjDU1nuZJ8L82Amv7AUdj/KMfdJQAaTGnE5cI7SroPl7lom4HPjstsFW1uAyqu5dtNWb0Va7FxbwzalKqn2OJTX1v5+VgATd6lRXxZPUqWHy+nTJd8lgFCUpcdPTh9lW5o6g29HwXoXVt4IrAshP7F5n2NTjgFX0M2OQGdNWYYpOWTZHaoYlI4uTtoPki18gQV1g9B4Pgk6WlPzcoxeBAeApoJCYb5sdXe1vnyhR2z/gfnGwRY0ZdJO8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cond_accept_memory() accepts memory until the zone is back at its promo
watermark. Rename it to accept_memory_to_wmark() to say what it does.

No functional change.

Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
---
 mm/page_alloc.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..adba323ba894 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -299,8 +299,8 @@ EXPORT_SYMBOL(nr_online_nodes);
 static unsigned long alloc_stall_warn_jiffies = INITIAL_JIFFIES;
 
 static bool page_contains_unaccepted(struct page *page, unsigned int order);
-static bool cond_accept_memory(struct zone *zone, unsigned int order,
-			       int alloc_flags);
+static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
+				   int alloc_flags);
 static bool __free_unaccepted(struct page *page);
 
 int page_group_by_mobility_disabled __read_mostly;
@@ -3902,7 +3902,7 @@ retry:
 			continue;
 		}
 
-		cond_accept_memory(zone, order, alloc_flags);
+		accept_memory_to_wmark(zone, order, alloc_flags);
 
 		/*
 		 * Detect whether the number of free pages is below high
@@ -3927,7 +3927,7 @@ check_alloc_wmark:
 		if (!zone_watermark_fast(zone, order, mark,
 				       ac->highest_zoneidx, alloc_flags,
 				       gfp_mask)) {
-			if (cond_accept_memory(zone, order, alloc_flags))
+			if (accept_memory_to_wmark(zone, order, alloc_flags))
 				goto try_this_zone;
 
 			/*
@@ -3964,7 +3964,7 @@ try_this_zone:
 
 			return page;
 		} else {
-			if (cond_accept_memory(zone, order, alloc_flags))
+			if (accept_memory_to_wmark(zone, order, alloc_flags))
 				goto try_this_zone;
 
 			/* Try again if zone has deferred pages */
@@ -5286,7 +5286,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 			goto failed;
 		}
 
-		cond_accept_memory(zone, 0, alloc_flags);
+		accept_memory_to_wmark(zone, 0, alloc_flags);
 retry_this_zone:
 		mark = wmark_pages(zone, alloc_flags & ALLOC_WMARK_MASK) + nr_pages - nr_populated;
 		if (zone_watermark_fast(zone, 0,  mark,
@@ -5295,7 +5295,7 @@ retry_this_zone:
 			break;
 		}
 
-		if (cond_accept_memory(zone, 0, alloc_flags))
+		if (accept_memory_to_wmark(zone, 0, alloc_flags))
 			goto retry_this_zone;
 
 		/* Try again if zone has deferred pages */
@@ -8037,8 +8037,8 @@ static bool try_to_accept_memory_one(struct zone *zone)
 	return true;
 }
 
-static bool cond_accept_memory(struct zone *zone, unsigned int order,
-			       int alloc_flags)
+static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
+				   int alloc_flags)
 {
 	long to_accept, wmark;
 	bool ret = false;
@@ -8101,8 +8101,8 @@ static bool page_contains_unaccepted(struct page *page, unsigned int order)
 	return false;
 }
 
-static bool cond_accept_memory(struct zone *zone, unsigned int order,
-			       int alloc_flags)
+static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
+				   int alloc_flags)
 {
 	return false;
 }
-- 
2.34.1


