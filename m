Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2B7D606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=hVsZqI1P
Received: by kanga.kvack.org (Postfix)
	id 979FD6B05B1; Thu,  3 Dec 2026 06:56:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 923FA6B05B3; Thu,  3 Dec 2026 06:56:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 814096B05BD; Thu,  3 Dec 2026 06:56:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 106C06B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:56:28 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8B57A160632
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:56:27 +0000 (UTC)
X-FDA: 85502519214.23.E6B27C2
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010052.outbound.protection.outlook.com [52.101.69.52])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7033C100006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:56:24 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=hVsZqI1P;
	dmarc=pass (policy=reject) header.from=nokia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf05.hostedemail.com: domain of stefan.wiehler@nokia.com designates 52.101.69.52 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796298984;
	b=ivnlw06CkM/Z1NH5o6VouljlXb7co6swoTZ8NOGRuP/2J0n1Lcrzoo/WL+EsM+nM4dmvSO
	ymiHLY4mCmP21+Z9tb5GNHK+uDloVlvPuX0PgfGSlq38Sgj2m3VBUIeuZWLZbTS8qW3QXy
	SIr/DALV7o58jPlCHUtlusf4gDHtA44=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298984;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=DY5+ZQ2NjjBrU7Iaq2yPQX7UHnGlCQdMx5Apu5Y/wxc=;
	b=j+ufh8xrqvgNfkS8/0FzEbWOwB6XKw74p3VkCKzcTbcmJhlk/9oyU2G7eBeb2U8MtewWSg
	Gk5jkC/XFHaiBoABqbmGqZoFY0IK/dDMdCc4XcwJS9cLI471nyWrW/LnZHluTHWJUQVW4p
	Y+hkAz1rqmiOHxpzVLzQ++BvGw45iWQ=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=hVsZqI1P;
	dmarc=pass (policy=reject) header.from=nokia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf05.hostedemail.com: domain of stefan.wiehler@nokia.com designates 52.101.69.52 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=flcIV3PODr1FImf4gVM/0+htNPGdD7xaisMktSqqevS4I3f/6+s9fuD6f1Kce21uk7kLEj93KUfxch2B9ufMev3BSNzSORbmabkfQjC7ry8wwk3Y0aTmGO3kPvhkr+9BqYb2i0cpc/Qw9HryOmtgwUZJvcoAsmpMRH0ifK5m9lgyDA+TpkNWjv7GecH4IUBIFLEmJBwPVQMAGSKyafceoDNgqGqGqjYByHcnQ1Tlr2vVBFsh6PQuVv0jV5lGtpWNGE+1rj50yYbBRDSbvoj10nyFCHSsUt426qpxDt288YUuVMrOFokXJIHffDrnPVHRkkgh2dZ6QXDyLbFXxnrp1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DY5+ZQ2NjjBrU7Iaq2yPQX7UHnGlCQdMx5Apu5Y/wxc=;
 b=hfTd8N4pnqEQLfU+FuAKLNZPzc2dK+S+c+YWzcd1dxOYA1nnQAegtWmX0Np9uWe3ybL/dqijN5CT332RxYikLmdbF/ZX1wEIrIGP9MhQxLvTvN97tYoCxAjK7qTW1aOpYNqpAolAO8n/d9ap9f8eKdlyNPq0atqH9xX+FCLz0rRrosGOXDBYr/zcigA7wEeEXd7Vh145s9EPN1g7l0GnbawKcKI/B3RDzBMQkI1vjLkDOsKIHR23Pxx7hqatiDY4mpvjXp2O7PhF2LLeJNUHDzTTiO137fzlz3CBb1qyrj1O0Q1aVqkFPNQZm6yKAfLF3SMtPuEEtfCza0PCfeiknQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 131.228.2.23) smtp.rcpttodomain=arm.com smtp.mailfrom=nokia.com; dmarc=pass
 (p=reject sp=reject pct=100) action=none header.from=nokia.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DY5+ZQ2NjjBrU7Iaq2yPQX7UHnGlCQdMx5Apu5Y/wxc=;
 b=hVsZqI1PmEyxs46orxGiIIS4Lgj1kdn1qhIbKJiawSucMEdHk6LNmO7mwlGq/98LB7p3rnxhNM7W7i2dKkDb0K7x0ovG2I0NIquxhXq+NIGDtxXcMemGRK9AQ6dCENGLtgTTNCLEfFr5Evxl7LAlmk2fnOw35Ikpr/Hch9C5SH0V/SKyUNZQ4TkRDj8S5LnuCQZ0DJk7AY4pqFOO9S/61pBEbUmk9aiJCgB6x4zCFH5mKKDzPQ1rvfFX/zhzit3wMFFv8QGBr/IKQjE3rVVaiPQmiVeDqZZOE/9e9Ua8io6N5iWzZs6+jgPrjSIbdUL0Z4sY9ZbFUPinhMciq8thGA==
Received: from FR0P281CA0181.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:ab::8) by
 DU4PR07MB11768.eurprd07.prod.outlook.com (2603:10a6:10:635::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 11:56:19 +0000
Received: from ZR1PEPF0000E6B8.eurprd07.prod.outlook.com
 (2603:10a6:d10:ab:cafe::35) by FR0P281CA0181.outlook.office365.com
 (2603:10a6:d10:ab::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via Frontend Transport; Thu, 3
 Dec 2026 11:56:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 131.228.2.23) smtp.mailfrom=nokia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nokia.com;
Received-SPF: Pass (protection.outlook.com: domain of nokia.com designates
 131.228.2.23 as permitted sender) receiver=protection.outlook.com;
 client-ip=131.228.2.23; helo=fr711usmtp2.zeu.alcatel-lucent.com; pr=C
Received: from fr711usmtp2.zeu.alcatel-lucent.com (131.228.2.23) by
 ZR1PEPF0000E6B8.mail.protection.outlook.com (10.167.241.71) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 11:56:18 +0000
Received: from uleclfsdev02.linsee.dyn.nesc.nokia.net.net (uleclfsdev02.linsee.dyn.nesc.nokia.net [10.47.240.2])
	by fr711usmtp2.zeu.alcatel-lucent.com (Postfix) with ESMTP id 47FBD680048;
	Thu,  3 Dec 2026 13:56:18 +0200 (EET)
From: Stefan Wiehler <stefan.wiehler@nokia.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org,
	Stefan Wiehler <stefan.wiehler@nokia.com>
Subject: [PATCH] mm: kmemleak: Keep full physical address for OBJECT_PHYS objects
Date: Thu,  3 Dec 2026 12:54:29 +0100
Message-ID: <20261203115429.2383861-1-stefan.wiehler@nokia.com>
X-Mailer: git-send-email 2.42.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6B8:EE_|DU4PR07MB11768:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 1642f1c9-2ff5-4db0-1a19-08df51347148
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261102130727099003|261021123027099003|261009223027099003|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	QFyf0cBpl9xEbkfqGEyW90sug407/YG6pwqaVabsN60o9Hr2H3H4J92P3QHZWKPwGRg389GaK+ssbVc277WagNOd0pK0sDLc6PqfDSDBnFz+is2UQ4ID90xAL+COxZvjQIYjsrdnrW8torHeQzMSY9Vn25688OGwxm9mLmEjYVawSPyrAKcS63nunAJF0jc+w0vrRXIjaVeHMSyE1pK5MIfDvZgpz7x8tGprR0D3mI6RJm4fFUTolEC7mWKhPiDOT7UB5VzT7CeVPQm0uTwEA3bgk+NpzYLVX57bg2cRQaQC5RzUh51s/BwnSu15hNmmT91CLK9yzV1TR/u8WUWfTn67V+AhlIsEYaGlUACg2s0nGmOUb26kCyx5ei7puG+kahGUdm98PxhNlHh0dM1s4PbkG0vQorVKmqOlrpk0g4MuGSxPCbZMl3GsDkB9H5skbopYwClR4RLyPFiZ5+pXL1MioWIDrNXi08LkY7Ts819EzDyhQgRLBSx5B0/x9yGMdIZtesSURCXm7sGCs7BtHVkauG6pKbn54+GAqSRStRXU31vkoEy16cVRl3wQZcFaWhiVmdJbdW8o/4JUbexQa9mvogiNSzMeVUFuHGocGTurIgh4KLxunSIXIL5KznsM3Q3xPUlvsgghN0A93zgTJxjr2XxuSl+iZ3nRROCbKHRwENKrfR0saP/yvBFON3B/zyv/tQ2uiNX05fA5SGEDOw==
X-Forefront-Antispam-Report:
	CIP:131.228.2.23;CTRY:FI;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:fr711usmtp2.zeu.alcatel-lucent.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102130727099003)(261021123027099003)(261009223027099003)(11063799006)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	r6lqZgZ1/1cRYyzbYXf09q5VakDBNkri9qYtora96NuXlUOdB2dvWobVGDFpYAs6BgxvksyTtJxEQpiSoxFtc3PiP3mluZZhAw5pbgZ1EJprVBxEZmkmVqgyJBGxeIbxB9c//m7Gve7k3bAaDaLDu9z8gCqPG8fhcKHH88IFgf1HVoH4pzYqViQL8DAKeIE4xVKCDnMPUzBxFcQBdC7Rz2lIZn9h7nay0sgrlvyKQsl//S6TQpr9j1/3oIbFypxgFuO/HWccZiCCx+m+lbGW0sO4dRZf2ozyLDEF5mLIbYsmppCVcVmDR93FwA+d2d2fwnPSV5oKWeJGa+19CKweLgJ90knP+1LwB8KG5s9nswMo9HX+fnxCga3wxxOieuHioY0iERJGOHWwHqCOe3X1GAzdQsiZkMXToVrXPKXoFD57purZ/HnHdtWjSuVVjoQh
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:56:18.9256
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1642f1c9-2ff5-4db0-1a19-08df51347148
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=5d471751-9675-428d-917b-70f44f9630b0;Ip=[131.228.2.23];Helo=[fr711usmtp2.zeu.alcatel-lucent.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-ZR1PEPF0000E6B8.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR07MB11768
X-Stat-Signature: b3gcg1uyeku1xxi1dxuigcjybecpzdz5
X-Rspamd-Queue-Id: 7033C100006
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298984-899677
X-HE-Meta: U2FsdGVkX1/QvzEc3sDhkEzmEbvuyuBVw9k1LSMJEH7xBaJAhhMlHQ5isQdEDPrDZoMHXsPDOIdZKVn3nxQ31lc0HfrnANCAvoNNm+nTEN+lUEwPMdYEhspv6SeCMYOI/NJgpKfELBGN03AI4B7W0oxsDIr7YirE7iTs7OSfqgeZrliuGsscscCHDvV0vmVZ41iz5gG4yzTujJOlsW+krfhVTKS0KlGpFGlPqfDj3yzjOvVHVb/IG7T7HhQShh4gJsXLrGLoH/dyhu99OzqfmqNeD7jFbuPo1E5R9TwbLDlvyQ4Rw7MJT0BRgo2Z4RYNeoDZNZc3Sz4O1BenYMB5GBQWQPUeuSeEvrIQ8ky5oR+E3wPl83xM+lukZ4BcFGiydd78pum7i2PvwhYurm0zN7PaZey/NdecvX+Qz89XwiYOm4uA2ub+bNHSODCD+z6xSTIooWtXdxYzZJzRK7hbjvVuknteGe/9bRFmbJrdtOxp2vFAxeSscvjL+KCr7UpFsmoSVBrUX+ekNL/kQl5h2SgIF1DAW+Z/1LtW+8KgFWNTlt1csyhLFtxpSv1weGJiOlvauZyMOw/MjXGBzrgqpak6WW/mCzjpVNvNj6h86DMDecdAW9KijgcoVZhvWh44RF/G34ft/twGpokJS3z1qMshcizmwAgG069bdQuEuERNRduyrM9oea4MA8b+D49DE1rhxK98LazIekuuXKgrarupY72M3HlO8RRVfqDAf6V8bM0ci7nYCIUTZyD7hJ3YkxuDrwXF3VdC5HlxCsklFCjLXPABd79s+vbYxJuXmXtnzHXn56g2A3zgVBlvY7RUa5vJC/jdf5+mM7GA3nF/JiJR9chXC2o0AZRbyt+EBA5ca3Meg4u2N1T4JpVdNXVD4eUA5fQ02pEfegPRLn9BqVG9JnUDc/foBoFueLUDkYqpEM0TCTb6s8l8zvA+ZFZLDVoGvjobaIHbMmoUUxr
 Vp5EYw5i
 XS1XnVDaEdAE+LfvYWHTA/Cu6HckVvTKb+k5nWSG/jAVkUKhPkVk3KA37v6U037+3rQOGIAEp6OoNYn9ZsopYI5e6LLunLwUpqeLeZe/xupX2uPbnV8M9sv+WEmIcuDgr3sDjZA8U8SzJMDj816874pfJYdCFRFc+qB2pmkZQwhpeIIsEkjSG5eMGh4MBnKm68P9rQPPQk+2i4JXwiaf7Z/L8utZb5HUHcQhPhyC0UDIm2rjT2YzzJOZmA8pLGJTFUKZAAUpwmtGUsB84IiqiC+dP0GHHQVJnR8AosNTkdZWLwvDRLDuRXjkKGwWmEhoztQeMbM+n9yWU/y+CUn7eA7hpaGWn3DXRCAuUafFq3UaZ3e9D8X/LNqy1qCiP07aO9Q8czv/QaRhR8gA1Y5hgrUbyb2ltqASLaafGtEJZzgobnSEz5ba9919VQWotqtAVv0tyM6u2//tVdO0Qdxjsx0ymacz4YByNYctaZi+LuvtUqt1AW71BKJ7oje9LZD1fAIYMmf0pbHq63UCLWpOSb3CwECH1861DTpc7QZ+2WJHvCLPP+f+vo7UBRgnjAVAKU66aP/JlZZP7Y44qZ+Qb5miO0JxS1q2N6DLi7VxbW030CHSf53mNjEU1FaX5BtksxCIEACNjgOfkkeLCyBCXc8Wi8+E4x+kftPti99RUnkqfdg7CXuTLOsJMT0NXpcT3URlYcmpJoGP/BozDDWpzIUL7ZNCV6rghua7zjiAXadYQ6B9p2CbhorEXvX67fAYvjyyxjr3VgfGUzmQXiUiI5froGjJj/MbDfWacTobbW7L4hvA45IsPkZJvnuj6vFC1KfJrhbFggXlpBM8akOc5DrFfepz+/mTL/aeOJmBOOOHQ+2MXXn+1FAP7cbNZO7u+/YIf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 32-bit kernels with CONFIG_ARM_LPAE, kmemleak_alloc_phys() and the
other *_phys() helpers pass a phys_addr_t, but kmemleak stored the
address in an unsigned long. Memory above 4GB therefore lost its upper
bits. At scan time the lowmem check then compared the truncated page
frame against min_low_pfn/max_low_pfn, painted the object black, and
skipped scanning it.

On our KeyStone II setup, the unflattened device tree lives in a
memblock above 4GB. Every pointer that only exists in that tree, such as
kobject names, property names and fwnode links created during
of_core_init(), was therefore reported as an unreferenced object.

Store the object pointer as u64 and carry it through the object tree,
lookup, create, delete, paint and scan paths. Virtual addresses are
still untagged and cast to unsigned long where they are dereferenced
or printed.

Signed-off-by: Stefan Wiehler <stefan.wiehler@nokia.com>
---
 mm/kmemleak.c | 118 ++++++++++++++++++++++++++++++--------------------
 1 file changed, 70 insertions(+), 48 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c873..2c466dd26f23 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -143,7 +143,8 @@ struct kmemleak_object {
 	/* object usage count; object freed when use_count == 0 */
 	atomic_t use_count;
 	unsigned int del_state;		/* deletion state */
-	unsigned long pointer;
+	/* virtual or physical address of the block */
+	u64 pointer;
 	size_t size;
 	/* pass surplus references to this pointer */
 	unsigned long excess_ref;
@@ -305,14 +306,14 @@ static void warn_or_seq_hex_dump(struct seq_file *seq, int prefix_type,
 static void hex_dump_object(struct seq_file *seq,
 			    struct kmemleak_object *object)
 {
-	const u8 *ptr = (const u8 *)object->pointer;
+	const u8 *ptr = (const u8 *)(unsigned long)object->pointer;
 	size_t len;
 
 	if (WARN_ON_ONCE(object->flags & OBJECT_PHYS))
 		return;
 
 	if (object->flags & OBJECT_PERCPU)
-		ptr = (const u8 *)this_cpu_ptr((void __percpu *)object->pointer);
+		ptr = (const u8 *)this_cpu_ptr((void __percpu *)(unsigned long)object->pointer);
 
 	/* limit the number of lines to HEX_MAX_LINES */
 	len = min_t(size_t, object->size, HEX_MAX_LINES * HEX_ROW_SIZE);
@@ -382,9 +383,9 @@ static void __print_unreferenced(struct seq_file *seq,
 	unsigned int nr_entries;
 
 	nr_entries = stack_depot_fetch(object->trace_handle, &entries);
-	warn_or_seq_printf(seq, "unreferenced object%s 0x%08lx (size %zu):\n",
+	warn_or_seq_printf(seq, "unreferenced object%s 0x%08llx (size %zu):\n",
 			   __object_type_str(object),
-			   object->pointer, object->size);
+			   (unsigned long long)object->pointer, object->size);
 	warn_or_seq_printf(seq, "  comm \"%s\", pid %d, jiffies %lu\n",
 			   object->comm, object->pid, object->jiffies);
 	if (hex_dump)
@@ -410,8 +411,9 @@ static void print_unreferenced(struct seq_file *seq,
  */
 static void dump_object_info(struct kmemleak_object *object)
 {
-	pr_notice("Object%s 0x%08lx (size %zu):\n",
-		  __object_type_str(object), object->pointer, object->size);
+	pr_notice("Object%s 0x%08llx (size %zu):\n",
+		  __object_type_str(object),
+		  (unsigned long long)object->pointer, object->size);
 	pr_notice("  comm \"%s\", pid %d, jiffies %lu\n",
 		  object->comm, object->pid, object->jiffies);
 	pr_notice("  min_count = %d\n", object->min_count);
@@ -432,24 +434,37 @@ static struct rb_root *object_tree(unsigned long objflags)
 	return &object_tree_root;
 }
 
+/*
+ * Address used as the object-tree key. Physical addresses are kept whole so
+ * a 32-bit kernel with 64-bit phys_addr_t does not drop the upper bits.
+ * Virtual addresses are untagged.
+ */
+static u64 object_tree_addr(u64 ptr, unsigned int objflags)
+{
+	if (objflags & OBJECT_PHYS)
+		return ptr;
+
+	return (unsigned long)kasan_reset_tag((void *)(unsigned long)ptr);
+}
+
 /*
  * Look-up a memory block metadata (kmemleak_object) in the object search
  * tree based on a pointer value. If alias is 0, only values pointing to the
  * beginning of the memory block are allowed. The kmemleak_lock must be held
  * when calling this function.
  */
-static struct kmemleak_object *__lookup_object(unsigned long ptr, int alias,
+static struct kmemleak_object *__lookup_object(u64 ptr, int alias,
 					       unsigned int objflags)
 {
 	struct rb_node *rb = object_tree(objflags)->rb_node;
-	unsigned long untagged_ptr = (unsigned long)kasan_reset_tag((void *)ptr);
+	u64 untagged_ptr = object_tree_addr(ptr, objflags);
 
 	while (rb) {
 		struct kmemleak_object *object;
-		unsigned long untagged_objp;
+		u64 untagged_objp;
 
 		object = rb_entry(rb, struct kmemleak_object, rb_node);
-		untagged_objp = (unsigned long)kasan_reset_tag((void *)object->pointer);
+		untagged_objp = object_tree_addr(object->pointer, objflags);
 
 		if (untagged_ptr < untagged_objp)
 			rb = object->rb_node.rb_left;
@@ -463,8 +478,8 @@ static struct kmemleak_object *__lookup_object(unsigned long ptr, int alias,
 			 * This is done to avoid deadlock.
 			 */
 			printk_deferred_enter();
-			kmemleak_warn("Found object by alias at 0x%08lx\n",
-				      ptr);
+			kmemleak_warn("Found object by alias at 0x%08llx\n",
+				      (unsigned long long)ptr);
 			dump_object_info(object);
 			printk_deferred_exit();
 			break;
@@ -592,7 +607,7 @@ static void put_object(struct kmemleak_object *object)
 /*
  * Look up an object in the object search tree and increase its use_count.
  */
-static struct kmemleak_object *__find_and_get_object(unsigned long ptr, int alias,
+static struct kmemleak_object *__find_and_get_object(u64 ptr, int alias,
 						     unsigned int objflags)
 {
 	unsigned long flags;
@@ -629,8 +644,7 @@ static void __remove_object(struct kmemleak_object *object)
 	object->del_state |= DELSTATE_REMOVED;
 }
 
-static struct kmemleak_object *__find_and_remove_object(unsigned long ptr,
-							int alias,
+static struct kmemleak_object *__find_and_remove_object(u64 ptr, int alias,
 							unsigned int objflags)
 {
 	struct kmemleak_object *object;
@@ -647,7 +661,7 @@ static struct kmemleak_object *__find_and_remove_object(unsigned long ptr,
  * tree root and object_list. The returned object's use_count should be at
  * least 1, as initially set by create_object().
  */
-static struct kmemleak_object *find_and_remove_object(unsigned long ptr, int alias,
+static struct kmemleak_object *find_and_remove_object(u64 ptr, int alias,
 						      unsigned int objflags)
 {
 	unsigned long flags;
@@ -725,40 +739,45 @@ static struct kmemleak_object *__alloc_object(gfp_t gfp)
 	return object;
 }
 
-static int __link_object(struct kmemleak_object *object, unsigned long ptr,
+static int __link_object(struct kmemleak_object *object, u64 ptr,
 			 size_t size, int min_count, unsigned int objflags)
 {
 
 	struct kmemleak_object *parent;
 	struct rb_node **link, *rb_parent;
-	unsigned long untagged_ptr;
-	unsigned long untagged_objp;
+	u64 untagged_ptr;
+	u64 untagged_objp;
 
 	object->flags = OBJECT_ALLOCATED | objflags;
 	object->pointer = ptr;
-	object->size = kfence_ksize((void *)ptr) ?: size;
+	object->size = (objflags & OBJECT_PHYS) ? size :
+		(kfence_ksize((void *)(unsigned long)ptr) ?: size);
 	object->min_count = min_count;
 	object->jiffies = jiffies;
 
-	untagged_ptr = (unsigned long)kasan_reset_tag((void *)ptr);
+	untagged_ptr = object_tree_addr(ptr, objflags);
 	/*
 	 * Only update min_addr and max_addr with object storing virtual
 	 * address. And update min_percpu_addr max_percpu_addr for per-CPU
 	 * objects.
 	 */
 	if (objflags & OBJECT_PERCPU) {
-		min_percpu_addr = min(min_percpu_addr, untagged_ptr);
-		max_percpu_addr = max(max_percpu_addr, untagged_ptr + size);
+		unsigned long addr = untagged_ptr;
+
+		min_percpu_addr = min(min_percpu_addr, addr);
+		max_percpu_addr = max(max_percpu_addr, addr + size);
 	} else if (!(objflags & OBJECT_PHYS)) {
-		min_addr = min(min_addr, untagged_ptr);
-		max_addr = max(max_addr, untagged_ptr + size);
+		unsigned long addr = untagged_ptr;
+
+		min_addr = min(min_addr, addr);
+		max_addr = max(max_addr, addr + size);
 	}
 	link = &object_tree(objflags)->rb_node;
 	rb_parent = NULL;
 	while (*link) {
 		rb_parent = *link;
 		parent = rb_entry(rb_parent, struct kmemleak_object, rb_node);
-		untagged_objp = (unsigned long)kasan_reset_tag((void *)parent->pointer);
+		untagged_objp = object_tree_addr(parent->pointer, objflags);
 		if (untagged_ptr + size <= untagged_objp)
 			link = &parent->rb_node.rb_left;
 		else if (untagged_objp + parent->size <= untagged_ptr)
@@ -769,8 +788,8 @@ static int __link_object(struct kmemleak_object *object, unsigned long ptr,
 			 * This is done to avoid deadlock.
 			 */
 			printk_deferred_enter();
-			kmemleak_stop("Cannot insert 0x%lx into the object search tree (overlaps existing)\n",
-				      ptr);
+			kmemleak_stop("Cannot insert 0x%llx into the object search tree "
+				      "(overlaps existing)\n", (unsigned long long)ptr);
 			/*
 			 * No need for parent->lock here since "parent" cannot
 			 * be freed while the kmemleak_lock is held.
@@ -791,7 +810,7 @@ static int __link_object(struct kmemleak_object *object, unsigned long ptr,
  * Create the metadata (struct kmemleak_object) corresponding to an allocated
  * memory block and add it to the object_list and object tree.
  */
-static void __create_object(unsigned long ptr, size_t size,
+static void __create_object(u64 ptr, size_t size,
 				int min_count, gfp_t gfp, unsigned int objflags)
 {
 	struct kmemleak_object *object;
@@ -817,7 +836,7 @@ static void create_object(unsigned long ptr, size_t size,
 }
 
 /* Create kmemleak object which allocated with physical address. */
-static void create_object_phys(unsigned long ptr, size_t size,
+static void create_object_phys(phys_addr_t ptr, size_t size,
 			       int min_count, gfp_t gfp)
 {
 	__create_object(ptr, size, min_count, gfp, OBJECT_PHYS);
@@ -854,7 +873,7 @@ static void __delete_object(struct kmemleak_object *object)
  * Look up the metadata (struct kmemleak_object) corresponding to ptr and
  * delete it.
  */
-static void delete_object_full(unsigned long ptr, unsigned int objflags)
+static void delete_object_full(u64 ptr, unsigned int objflags)
 {
 	struct kmemleak_object *object;
 
@@ -873,11 +892,11 @@ static void delete_object_full(unsigned long ptr, unsigned int objflags)
  * delete it. If the memory block is partially freed, the function may create
  * additional metadata for the remaining parts of the block.
  */
-static void delete_object_part(unsigned long ptr, size_t size,
-			       unsigned int objflags)
+static void delete_object_part(u64 ptr, size_t size, unsigned int objflags)
 {
 	struct kmemleak_object *object, *object_l, *object_r;
-	unsigned long start, end, flags;
+	unsigned long flags;
+	u64 start, end;
 
 	object_l = __alloc_object(GFP_KERNEL);
 	if (!object_l)
@@ -914,8 +933,8 @@ static void delete_object_part(unsigned long ptr, size_t size,
 		__delete_object(object);
 	} else {
 #ifdef DEBUG
-		kmemleak_warn("Partially freeing unknown object at 0x%08lx (size %zu)\n",
-			      ptr, size);
+		kmemleak_warn("Partially freeing unknown object at 0x%08llx (size %zu)\n",
+			      (unsigned long long)ptr, size);
 #endif
 	}
 
@@ -942,7 +961,7 @@ static void paint_it(struct kmemleak_object *object, int color)
 	raw_spin_unlock_irqrestore(&object->lock, flags);
 }
 
-static void paint_ptr(unsigned long ptr, int color, unsigned int objflags)
+static void paint_ptr(u64 ptr, int color, unsigned int objflags)
 {
 	struct kmemleak_object *object;
 
@@ -970,7 +989,7 @@ static void make_gray_object(unsigned long ptr)
  * Mark the object as black-colored so that it is ignored from scans and
  * reporting.
  */
-static void make_black_object(unsigned long ptr, unsigned int objflags)
+static void make_black_object(u64 ptr, unsigned int objflags)
 {
 	paint_ptr(ptr, KMEMLEAK_BLACK, objflags);
 }
@@ -1017,7 +1036,7 @@ static void add_scan_area(unsigned long ptr, size_t size, gfp_t gfp)
 	}
 
 	untagged_ptr = (unsigned long)kasan_reset_tag((void *)ptr);
-	untagged_objp = (unsigned long)kasan_reset_tag((void *)object->pointer);
+	untagged_objp = (unsigned long)kasan_reset_tag((void *)(unsigned long)object->pointer);
 
 	if (scan_area_cache)
 		area = kmem_cache_alloc_noprof(scan_area_cache,
@@ -1368,7 +1387,7 @@ void __ref kmemleak_alloc_phys(phys_addr_t phys, size_t size, gfp_t gfp)
 		 * Create object with OBJECT_PHYS flag and
 		 * assume min_count 0.
 		 */
-		create_object_phys((unsigned long)phys, size, 0, gfp);
+		create_object_phys(phys, size, 0, gfp);
 }
 EXPORT_SYMBOL(kmemleak_alloc_phys);
 
@@ -1384,7 +1403,7 @@ void __ref kmemleak_free_part_phys(phys_addr_t phys, size_t size)
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
 	if (kmemleak_enabled)
-		delete_object_part((unsigned long)phys, size, OBJECT_PHYS);
+		delete_object_part(phys, size, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_free_part_phys);
 
@@ -1398,7 +1417,7 @@ void __ref kmemleak_ignore_phys(phys_addr_t phys)
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
 	if (kmemleak_enabled)
-		make_black_object((unsigned long)phys, OBJECT_PHYS);
+		make_black_object(phys, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_ignore_phys);
 
@@ -1419,13 +1438,15 @@ static bool update_checksum(struct kmemleak_object *object)
 
 		object->checksum = 0;
 		for_each_possible_cpu(cpu) {
-			void *ptr = per_cpu_ptr((void __percpu *)object->pointer, cpu);
+			void *ptr = per_cpu_ptr((void __percpu *)(unsigned long)object->pointer,
+						 cpu);
 
 			object->checksum = crc32(object->checksum,
 						 kasan_reset_tag((void *)ptr), object->size);
 		}
 	} else {
-		object->checksum = crc32(0, kasan_reset_tag((void *)object->pointer), object->size);
+		object->checksum = crc32(0, kasan_reset_tag((void *)(unsigned long)object->pointer),
+					 object->size);
 	}
 	kasan_enable_current();
 	kcsan_enable_current();
@@ -1618,7 +1639,8 @@ static void scan_object(struct kmemleak_object *object)
 		unsigned int cpu;
 
 		for_each_possible_cpu(cpu) {
-			void *start = per_cpu_ptr((void __percpu *)object->pointer, cpu);
+			void *start = per_cpu_ptr((void __percpu *)(unsigned long)object->pointer,
+						  cpu);
 			void *end = start + object->size;
 
 			scan_block(start, end, object);
@@ -1633,7 +1655,7 @@ static void scan_object(struct kmemleak_object *object)
 	    object->flags & OBJECT_FULL_SCAN) {
 		void *start = object->flags & OBJECT_PHYS ?
 				__va((phys_addr_t)object->pointer) :
-				(void *)object->pointer;
+				(void *)(unsigned long)object->pointer;
 		void *end = start + object->size;
 		void *next;
 
@@ -1936,7 +1958,7 @@ static int __kmemleak_scan(bool full)
 		/* ignore objects outside lowmem (paint them black) */
 		if ((object->flags & OBJECT_PHYS) &&
 		   !(object->flags & OBJECT_NO_SCAN)) {
-			unsigned long phys = object->pointer;
+			u64 phys = object->pointer;
 
 			if (PHYS_PFN(phys) < min_low_pfn ||
 			    PHYS_PFN(phys + object->size) > max_low_pfn)
-- 
2.42.0


