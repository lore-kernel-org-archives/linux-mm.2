Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B819F606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=R3Puoz2R
Received: by kanga.kvack.org (Postfix)
	id D8C026B05B3; Wed,  9 Dec 2026 13:42:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3C966B05B4; Wed,  9 Dec 2026 13:42:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2B246B05B5; Wed,  9 Dec 2026 13:42:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8E2086B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:42:47 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 65FB91C3D0C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:42:45 +0000 (UTC)
X-FDA: 85525315890.14.6010B25
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013047.outbound.protection.outlook.com [52.101.83.47])
	by imf15.hostedemail.com (Postfix) with ESMTP id 0C733A0013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:42:41 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=R3Puoz2R;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of stefan.wiehler@nokia.com designates 52.101.83.47 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com;
	dmarc=pass (policy=reject) header.from=nokia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796841762;
	b=zUSzigPY3kQZdKyN+sDMla22oD21bvLHJMyfPdk2CPYecvEkuP3+NxoIMC6Q2an+vfUgWK
	ELW/La0guU9PYUns6ibvNlDXkGpk+LcUXF7APC6X5kf78AxaTp5Pko4XRG5HXhzKPwA0oB
	79wNYMyzQWD/lCRFr2MrIZEMDXk2BXg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841762;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=mLI3Cf/tDMlcDwKKKLZw4WcwVuB1ujQJ1SsgUHO/wdI=;
	b=CCZCrilBE+p4hX/SaJgYW4OMf249G9dsKlGUiV/IHUzdS8mjf6YPdGp+kLcVT9gfHwwCi9
	eeUgMlTPkrrUhMdWFXUptgXrai0gkmudnBPQ6YYC6Xrv7XG1uKUfAvn79KyzjhaCcdoTRv
	I3DwduRyLQja31mVsTEmZb+U3EtQo9w=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=R3Puoz2R;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of stefan.wiehler@nokia.com designates 52.101.83.47 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com;
	dmarc=pass (policy=reject) header.from=nokia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eId3VhmL1tstkMvDSizFWkyZuVy0mq7sxTnaqU4hQnUJeRtxoSanyYqioCW/dQRP8+nBZHBfBR0sZ6hXLViYhV8Se5SNghqpLIOGOjnJGcXOnpni93dO8g8vKb6efvqBgFB0V22+CcxZO+8RC0IB3AOM8WQm2R12lDUXq/oKej8/VM4p93AxkpNpSDsXQw3lSE2t4GLYxfgiqUVH1J0s92/jgxVVs8MxTZMBli5WKXagD4XPP2+NU94sIhbLR6+XZmIFGeY7URz3rqdVFkZ8w5aYRM/QDLI0w7xfndeXY/R8iGvSdjOuyZvwSPLoVL2PJvKTVxogo/TYantKDLWRSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mLI3Cf/tDMlcDwKKKLZw4WcwVuB1ujQJ1SsgUHO/wdI=;
 b=lOJ3+HxvcEpMUAQvRJMBNe3B61tucNlViQRYYHlbDFBhiPO75cxmI1YKQUTiG4C5rxgSETiVeIKHTo/l+37N+eHC5wlcZx1YJQxvf7XNXdrM5o7uvRJDbF5rpFYCTC42YyfCpPeAnIVI2V3MSV0jGMsNoCUsk0zwy1jSou//mAVcdcGElRJUUaB8lwnZuf4itK1NPE1N0rMD/yUybc/V22tK3UDJaLZkEMFV2lhD+ml8tbSJtc5/Vd4ihZKZLYTu5lUqtRjJugg+kI/1sJaovogglm9vb43MBtHkoR3tUESnMfmwzmq3palvwmyx4ssuVxzwZyEulPywm6GCmLiV0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 131.228.2.23) smtp.rcpttodomain=arm.com smtp.mailfrom=nokia.com; dmarc=pass
 (p=reject sp=reject pct=100) action=none header.from=nokia.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mLI3Cf/tDMlcDwKKKLZw4WcwVuB1ujQJ1SsgUHO/wdI=;
 b=R3Puoz2RqB4bTpDoGIS1hO0P3y4J28fLEJzg/6sl8XtpysfXPFEysyNuNSe84WGLVD3HJUEPn9bnWQJpOl6mWyP+aeZZDa+MP+iEfBKO55SbktsmjcAkN4lUUMCk8YOzwVFhu4nWeC78i+omPz/LcdJIn3eO+mcnLCePyYkfF4i/t9crF/icFE6wjKEAxBYZIZaq31p4v4k7TbatzgmYtbGSA9xbcqKaAS3hPmAW4coUgrFRWIS+FcENYkpWyQnBWDcJvvDNuUyVN8+P/afvU2oVimrOc2DVNHl5zu/gPlrl98+9XY4akYshxg/WLk/IVDHAO+Rv6uZ78MO0UkOXZQ==
Received: from AS4PR10CA0026.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5d8::20)
 by AM7PR07MB6213.eurprd07.prod.outlook.com (2603:10a6:20b:13b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 18:42:35 +0000
Received: from AMS0EPF00000566.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d8:cafe::8e) by AS4PR10CA0026.outlook.office365.com
 (2603:10a6:20b:5d8::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 18:42:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 131.228.2.23) smtp.mailfrom=nokia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nokia.com;
Received-SPF: Pass (protection.outlook.com: domain of nokia.com designates
 131.228.2.23 as permitted sender) receiver=protection.outlook.com;
 client-ip=131.228.2.23; helo=fr711usmtp2.zeu.alcatel-lucent.com; pr=C
Received: from fr711usmtp2.zeu.alcatel-lucent.com (131.228.2.23) by
 AMS0EPF00000566.mail.protection.outlook.com (10.167.242.116) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 18:42:35 +0000
Received: from uleclfsdev02.linsee.dyn.nesc.nokia.net.net (uleclfsdev02.linsee.dyn.nesc.nokia.net [10.47.240.2])
	by fr711usmtp2.zeu.alcatel-lucent.com (Postfix) with ESMTP id CAB106800F1;
	Wed,  9 Dec 2026 20:42:34 +0200 (EET)
From: Stefan Wiehler <stefan.wiehler@nokia.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Patrick Wang <patrick.wang.shcn@gmail.com>
Cc: linux-mm@kvack.org,
	Stefan Wiehler <stefan.wiehler@nokia.com>
Subject: [PATCH v2] mm: kmemleak: Keep full physical address for OBJECT_PHYS objects
Date: Wed,  9 Dec 2026 19:16:19 +0100
Message-ID: <20261209184201.2577149-1-stefan.wiehler@nokia.com>
X-Mailer: git-send-email 2.42.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF00000566:EE_|AM7PR07MB6213:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: f1375acb-6b29-4c08-2bdd-08df56243142
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|10067099003|261022105027099003|261022075727099003|261021123027099003|261009223027099003|261102130727099003|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|18002099003|56012099006|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	7QViPmFe2NoPwnPM9Rr8LYodszKY+WVF1As4EsCpdKqs6AN4VwsI61hS0KNU69B/QNCTNUCi4FzESEnpuFHw46XzVYlHIQ+dM/nQFfqNLjgFq27GU4io2SYPkj3j1ftI9b9B3fDLtRbU/yD8NYvGVEllTaIcjQwHsdC3FAqTv6L3a8g7jL34zhp1z69B7r4Dw/BtMdFjJFAJmGVl7vQmwjSbSs3HpROMzdTWg9x+ZDk88pGvnC/MsM+hdK9MbqJlegcgHHzz2KUlhOoMxdyW9mNLtGGU33Aza+0MbFnrWZE+UlYf2KbNZFUsOPccfDSnp36s64gTMUkCPt9kMLpgNdwJZiIn9n3SXS0R9LspO31KAq30S71+R0ytB7dxhZlkZ5lPlU1PvnD9UvZlReVawgZJu4mUvUabEAPWXbG+yFTW3KAKCO8qiX4VoPdfCxs5XZ9S5OKTYN9fU5MXGhx7ab3DpfU2W9TMeeFrGsX0yIFyxEFlq//eGXdM+GtL/mzh9i2BuAPoIyjK2ePxvUoajssJgiDSBTQq/kT5V22iuViAwvdAb47P5+gOWsswed5tXTv7Tj/wzl5TQ4Tdg7e+shfAe7IjNMA1vhKYcCxBx02BJ9lBqhkdz1tT/boAxpZqR9iAEMvRc3iS1BH7VAuXYeQvvVBUhxp6655l839HBns=
X-Forefront-Antispam-Report:
	CIP:131.228.2.23;CTRY:FI;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:fr711usmtp2.zeu.alcatel-lucent.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261009223027099003)(261102130727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(18002099003)(56012099006)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	i/Z8KJYWN1lTd2jbWZSS9yNAAsX4QsRcHGP6zyXIN2feuP/gaf7NBgpRY44mHDbMC9QLwXA6Jwi2UOy8BwmwMQGnCBTIWA9b/LKS4K0p1W1GBRG+rsSmj8c+vOBxX8kpOqXGoHdRw7Gu5mUoKZsCV6UOOcd3dSkSJVlMiCzY9bQptsytZzjzBO2dNTf1WN8LiNgQWF1QkH13fsrACUgZ6gTJbivGYE1m3fcwJ3VUCZxrXAaOk1Uhm1XGzyl35xlCCUptDTqIC4oIkzJQGySeeGU/d/CxycGbqifp3rLNECJbAtWMRg4hYxDwNn/B6mPKkxvcbb+l9tPA9dktH5cUKnGBGgRQcuOGPNEIdh2+S6NULKilXDk5Yu2zm6WIMPONF4L0anRL384Jmpw0uL3BKg+QNjqDSQfqG7BHBwipT194sHicFy/IKAioMK40DHp5
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:42:35.3965
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f1375acb-6b29-4c08-2bdd-08df56243142
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=5d471751-9675-428d-917b-70f44f9630b0;Ip=[131.228.2.23];Helo=[fr711usmtp2.zeu.alcatel-lucent.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-AMS0EPF00000566.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR07MB6213
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0C733A0013
X-Rspam-User:
X-Stat-Signature: 7dtq4arzpsrfgyznjj6ghyx8cb5wicyg
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796841761-90875
X-HE-Meta: U2FsdGVkX1956FcmSOGv2WyHwPqC73NB5Ff55QpEj0jkqWA8SvEDfYwVJWmMFeq/tELGTlRMXBcia0tMszqHOsMWgOeMSwGlryfqKmNACXCdBgwQNPNzDuFv1f5MdPbLON79CkL9qUkrWubjrfEZ+B+g8f3RQfp2TQBAOIGJLh6W+2o7s6EZx+DWz7IGbeT/XArVicqEDMApYvw+DsHoSvthBtDlijpxUqrPi5CD7zk/DmOdMpVEs8bwj+8PicRWx1plVEIeQARCImZuE48X/PNJPjxNHiIsjpjnropntb5KVIThah47b5+FyynzjjLzdxATbSGerUUWP6RDpUsK8WYpLcAn5x6xoe1az1UL65IYTb8PRDIccepZCJ8KVbZzNN4eZHcyXypLh1ARS5FDnxdfteK0S19IyCfhxT1LzaCH8jEvHiRtRLNWfOrZP+Hgx1J8+5np8c+R7G2gsP8D/Hcw9dUjnGztGbK0sAH03E4Zxc4h05im5g8KdzbxJOYlX660Rp8q0UnPHSV8dQCf0QTBkciQL/t8HuZ9vmy/abTQSLy6w23r+37T7wzAk/KINbvBHI5cgZcSGWWlQgaoeCzBtb7UBTwvL+A5jLfyl97cAnYM5YUQMCLfg69LMblzV1vz5ggyqts3gpxZcUU3UEQOpFh/JkNLYlinvliXU7YXk/6Au8P94cFCWlxuyZAIP4PGuCCSP5P4g0CmA8r40hTgWyrfQ/tl8BeNkGxMVtSg2cVug+E7T78EWVBcQ9JYAhjrYKGXj+OeVtXi3byhMos7dm+IUy5GIoV4BU3ZwJjxgEBLWOP7ldxPQiK8HDPJAuxbRxNb80lxlMUFLf5/fSX3WTEdFmaRZ201uFFXIqksZIqOaBylCdtant0fPYyRC69QJ+eWOykDrxnaFjxKDRlrEFCdCmzxEmuiaZS54T8tBGsERz7ShXa6aDj6xhZ/481W4nnh4u/DY9HVqiI
 TGLR599E
 nPmBcLMJ0EJNzAe1OEGSvxKbMhHGc03pLE1NiodoTVkKBXbvqk10Sf0wRkF1zZxGELBwIDzOp4oXr90oGvPI3K5C+lkqHtxptbK5XtNJBnEOZXefdEVw29bwtmIp5MHERTaz0LPhQ+SEBzYWD89LqVL2uBjQTWeBH6dsxu1e+wrFAcWF6HgczeEwRAKVY4BseMu56z+1c3aWYX+ojuOwPUMlJBf8VzlFhA0D7W4hDzjyE6k19GdfIkJTIX2o/uugldmcU7VHsvqyMdPsBSflFHBxu2hERQ5jvR0nXDLnMSQNMUmrdUPUBVt+hVhS+Xab3odrfTceLKu0EickeAslpF78EY3otvWXMc/o072susiu1oFeQnYeQPIhqqowsaxppL9AS7pOEH9KWL6dEoRiKD578cY7jXdADpi+DaaNiGHhBzShNIrVbpq2zqsMRCYnjDU7WwO23tnx6Cqi/wr4Y4FAsxDVMM8n2oLvW5U5CeGurpWi2ck8arkaLkDL08OuNxAGmKblc2e+kugURx74Bi3zm0GC1Wm/+kueuKk1t8AmMKXgJRlKzy/SpTEGhY49HSHw6YEQLDYQ9FDbY4nWBSA4uHHgqPxMF3YcsEcrG/GYvsNcFgIGeVcoAm/IaR4eMl2CeqnjYKCIftLRnJrhUEEGuW5r2mSLU0vlOK/W6q2utyOR779j0X0YdveoKlMCfjJXHzixeJRc+YUC+u3nhO08ewdzW3JfRZo/UvAdWjGC7VKGMC9EKg+CnE+K3qdw7m5FK9C+JEernUO+Z0k8uIgJU/Cu+SNrCpMhEpqI9W7anoUZBV8k6iI0gX9fBHIovcVk2SbVCm1aBekM5b7pUXc7aAd/yZmgx7plvYLsT6vVambxtctqMiRP4XAUa0DyXPSBdu5yneX3OlLqxpWV6ZVObeVL6ovTpj7iCrloIQbklDw/gCajSlaa2vLvIYRBdvWptKmjl5Ki4j1neSGZv755jAXre
 PusAjGj1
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

Store OBJECT_PHYS addresses in a phys_addr_t member of a union that
overlays the existing unsigned long pointer used for virtual addresses.
The union keeps struct kmemleak_object from growing on 32-bit kernels
where phys_addr_t is 32 bits, and needs no extra field for physical
addresses. The object tree, lookup, create, delete, paint and scan paths
carry addresses as u64. Virtual addresses are still untagged and cast to
unsigned long where they are dereferenced or printed. Lookups reject
virtual and per-CPU addresses above ULONG_MAX instead of truncating them
into a match. The debugfs dump= parser uses kstrtou64() so OBJECT_PHYS
objects above 4GB can be dumped.

Fixes: 0c24e061196c ("mm: kmemleak: add rbtree and store physical address for objects allocated with PA")
Signed-off-by: Stefan Wiehler <stefan.wiehler@nokia.com>
---
V1 -> V2: Add Fixes: tag, store pointer in union, update
dump_str_object_info() for 64-bit PAs

v1: https://patchwork.kernel.org/project/linux-mm/patch/20261203115429.2383861-1-stefan.wiehler@nokia.com/
---
 mm/kmemleak.c | 137 ++++++++++++++++++++++++++++++++------------------
 1 file changed, 88 insertions(+), 49 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c873..097bb0e2b4ad 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -143,7 +143,10 @@ struct kmemleak_object {
 	/* object usage count; object freed when use_count == 0 */
 	atomic_t use_count;
 	unsigned int del_state;		/* deletion state */
-	unsigned long pointer;
+	union {
+		unsigned long pointer;
+		phys_addr_t phys;
+	};
 	size_t size;
 	/* pass surplus references to this pointer */
 	unsigned long excess_ref;
@@ -369,6 +372,14 @@ static const char *__object_type_str(struct kmemleak_object *object)
 	return "";
 }
 
+static u64 object_addr(const struct kmemleak_object *object)
+{
+	if (object->flags & OBJECT_PHYS)
+		return object->phys;
+
+	return object->pointer;
+}
+
 /*
  * Printing of the unreferenced objects information to the seq file. The
  * print_unreferenced function must be called with the object->lock held.
@@ -382,9 +393,10 @@ static void __print_unreferenced(struct seq_file *seq,
 	unsigned int nr_entries;
 
 	nr_entries = stack_depot_fetch(object->trace_handle, &entries);
-	warn_or_seq_printf(seq, "unreferenced object%s 0x%08lx (size %zu):\n",
+	warn_or_seq_printf(seq, "unreferenced object%s 0x%08llx (size %zu):\n",
 			   __object_type_str(object),
-			   object->pointer, object->size);
+			   (unsigned long long)object_addr(object),
+			   object->size);
 	warn_or_seq_printf(seq, "  comm \"%s\", pid %d, jiffies %lu\n",
 			   object->comm, object->pid, object->jiffies);
 	if (hex_dump)
@@ -410,8 +422,9 @@ static void print_unreferenced(struct seq_file *seq,
  */
 static void dump_object_info(struct kmemleak_object *object)
 {
-	pr_notice("Object%s 0x%08lx (size %zu):\n",
-		  __object_type_str(object), object->pointer, object->size);
+	pr_notice("Object%s 0x%08llx (size %zu):\n",
+		  __object_type_str(object),
+		  (unsigned long long)object_addr(object), object->size);
 	pr_notice("  comm \"%s\", pid %d, jiffies %lu\n",
 		  object->comm, object->pid, object->jiffies);
 	pr_notice("  min_count = %d\n", object->min_count);
@@ -432,24 +445,42 @@ static struct rb_root *object_tree(unsigned long objflags)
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
+	u64 untagged_ptr;
+
+	if (!(objflags & OBJECT_PHYS) && ptr > ULONG_MAX)
+		return NULL;
+
+	untagged_ptr = object_tree_addr(ptr, objflags);
 
 	while (rb) {
 		struct kmemleak_object *object;
-		unsigned long untagged_objp;
+		u64 untagged_objp;
 
 		object = rb_entry(rb, struct kmemleak_object, rb_node);
-		untagged_objp = (unsigned long)kasan_reset_tag((void *)object->pointer);
+		untagged_objp = object_tree_addr(object_addr(object), objflags);
 
 		if (untagged_ptr < untagged_objp)
 			rb = object->rb_node.rb_left;
@@ -463,8 +494,8 @@ static struct kmemleak_object *__lookup_object(unsigned long ptr, int alias,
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
@@ -592,7 +623,7 @@ static void put_object(struct kmemleak_object *object)
 /*
  * Look up an object in the object search tree and increase its use_count.
  */
-static struct kmemleak_object *__find_and_get_object(unsigned long ptr, int alias,
+static struct kmemleak_object *__find_and_get_object(u64 ptr, int alias,
 						     unsigned int objflags)
 {
 	unsigned long flags;
@@ -629,8 +660,7 @@ static void __remove_object(struct kmemleak_object *object)
 	object->del_state |= DELSTATE_REMOVED;
 }
 
-static struct kmemleak_object *__find_and_remove_object(unsigned long ptr,
-							int alias,
+static struct kmemleak_object *__find_and_remove_object(u64 ptr, int alias,
 							unsigned int objflags)
 {
 	struct kmemleak_object *object;
@@ -647,7 +677,7 @@ static struct kmemleak_object *__find_and_remove_object(unsigned long ptr,
  * tree root and object_list. The returned object's use_count should be at
  * least 1, as initially set by create_object().
  */
-static struct kmemleak_object *find_and_remove_object(unsigned long ptr, int alias,
+static struct kmemleak_object *find_and_remove_object(u64 ptr, int alias,
 						      unsigned int objflags)
 {
 	unsigned long flags;
@@ -725,40 +755,48 @@ static struct kmemleak_object *__alloc_object(gfp_t gfp)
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
-	object->pointer = ptr;
-	object->size = kfence_ksize((void *)ptr) ?: size;
+	if (objflags & OBJECT_PHYS)
+		object->phys = ptr;
+	else
+		object->pointer = ptr;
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
+		untagged_objp = object_tree_addr(object_addr(parent), objflags);
 		if (untagged_ptr + size <= untagged_objp)
 			link = &parent->rb_node.rb_left;
 		else if (untagged_objp + parent->size <= untagged_ptr)
@@ -769,8 +807,8 @@ static int __link_object(struct kmemleak_object *object, unsigned long ptr,
 			 * This is done to avoid deadlock.
 			 */
 			printk_deferred_enter();
-			kmemleak_stop("Cannot insert 0x%lx into the object search tree (overlaps existing)\n",
-				      ptr);
+			kmemleak_stop("Cannot insert 0x%llx into the object search tree (overlaps existing)\n",
+				      (unsigned long long)ptr);
 			/*
 			 * No need for parent->lock here since "parent" cannot
 			 * be freed while the kmemleak_lock is held.
@@ -791,7 +829,7 @@ static int __link_object(struct kmemleak_object *object, unsigned long ptr,
  * Create the metadata (struct kmemleak_object) corresponding to an allocated
  * memory block and add it to the object_list and object tree.
  */
-static void __create_object(unsigned long ptr, size_t size,
+static void __create_object(u64 ptr, size_t size,
 				int min_count, gfp_t gfp, unsigned int objflags)
 {
 	struct kmemleak_object *object;
@@ -817,7 +855,7 @@ static void create_object(unsigned long ptr, size_t size,
 }
 
 /* Create kmemleak object which allocated with physical address. */
-static void create_object_phys(unsigned long ptr, size_t size,
+static void create_object_phys(phys_addr_t ptr, size_t size,
 			       int min_count, gfp_t gfp)
 {
 	__create_object(ptr, size, min_count, gfp, OBJECT_PHYS);
@@ -854,7 +892,7 @@ static void __delete_object(struct kmemleak_object *object)
  * Look up the metadata (struct kmemleak_object) corresponding to ptr and
  * delete it.
  */
-static void delete_object_full(unsigned long ptr, unsigned int objflags)
+static void delete_object_full(u64 ptr, unsigned int objflags)
 {
 	struct kmemleak_object *object;
 
@@ -873,11 +911,11 @@ static void delete_object_full(unsigned long ptr, unsigned int objflags)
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
@@ -897,8 +935,8 @@ static void delete_object_part(unsigned long ptr, size_t size,
 	 * split. Note that partial freeing is only done by free_bootmem() and
 	 * this happens before kmemleak_init() is called.
 	 */
-	start = object->pointer;
-	end = object->pointer + object->size;
+	start = object_addr(object);
+	end = start + object->size;
 	if ((ptr > start) &&
 	    !__link_object(object_l, start, ptr - start,
 			   object->min_count, objflags))
@@ -914,8 +952,8 @@ static void delete_object_part(unsigned long ptr, size_t size,
 		__delete_object(object);
 	} else {
 #ifdef DEBUG
-		kmemleak_warn("Partially freeing unknown object at 0x%08lx (size %zu)\n",
-			      ptr, size);
+		kmemleak_warn("Partially freeing unknown object at 0x%08llx (size %zu)\n",
+			      (unsigned long long)ptr, size);
 #endif
 	}
 
@@ -942,7 +980,7 @@ static void paint_it(struct kmemleak_object *object, int color)
 	raw_spin_unlock_irqrestore(&object->lock, flags);
 }
 
-static void paint_ptr(unsigned long ptr, int color, unsigned int objflags)
+static void paint_ptr(u64 ptr, int color, unsigned int objflags)
 {
 	struct kmemleak_object *object;
 
@@ -970,7 +1008,7 @@ static void make_gray_object(unsigned long ptr)
  * Mark the object as black-colored so that it is ignored from scans and
  * reporting.
  */
-static void make_black_object(unsigned long ptr, unsigned int objflags)
+static void make_black_object(u64 ptr, unsigned int objflags)
 {
 	paint_ptr(ptr, KMEMLEAK_BLACK, objflags);
 }
@@ -1368,7 +1406,7 @@ void __ref kmemleak_alloc_phys(phys_addr_t phys, size_t size, gfp_t gfp)
 		 * Create object with OBJECT_PHYS flag and
 		 * assume min_count 0.
 		 */
-		create_object_phys((unsigned long)phys, size, 0, gfp);
+		create_object_phys(phys, size, 0, gfp);
 }
 EXPORT_SYMBOL(kmemleak_alloc_phys);
 
@@ -1384,7 +1422,7 @@ void __ref kmemleak_free_part_phys(phys_addr_t phys, size_t size)
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
 	if (kmemleak_enabled)
-		delete_object_part((unsigned long)phys, size, OBJECT_PHYS);
+		delete_object_part(phys, size, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_free_part_phys);
 
@@ -1398,7 +1436,7 @@ void __ref kmemleak_ignore_phys(phys_addr_t phys)
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
 	if (kmemleak_enabled)
-		make_black_object((unsigned long)phys, OBJECT_PHYS);
+		make_black_object(phys, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_ignore_phys);
 
@@ -1632,7 +1670,7 @@ static void scan_object(struct kmemleak_object *object)
 	} else if (hlist_empty(&object->area_list) ||
 	    object->flags & OBJECT_FULL_SCAN) {
 		void *start = object->flags & OBJECT_PHYS ?
-				__va((phys_addr_t)object->pointer) :
+				__va(object->phys) :
 				(void *)object->pointer;
 		void *end = start + object->size;
 		void *next;
@@ -1936,7 +1974,7 @@ static int __kmemleak_scan(bool full)
 		/* ignore objects outside lowmem (paint them black) */
 		if ((object->flags & OBJECT_PHYS) &&
 		   !(object->flags & OBJECT_NO_SCAN)) {
-			unsigned long phys = object->pointer;
+			phys_addr_t phys = object->phys;
 
 			if (PHYS_PFN(phys) < min_low_pfn ||
 			    PHYS_PFN(phys + object->size) > max_low_pfn)
@@ -2310,7 +2348,7 @@ static int kmemleak_open(struct inode *inode, struct file *file)
 	return seq_open(file, &kmemleak_seq_ops);
 }
 
-static bool __dump_str_object_info(unsigned long addr, unsigned int objflags)
+static bool __dump_str_object_info(u64 addr, unsigned int objflags)
 {
 	unsigned long flags;
 	struct kmemleak_object *object;
@@ -2330,10 +2368,10 @@ static bool __dump_str_object_info(unsigned long addr, unsigned int objflags)
 
 static int dump_str_object_info(const char *str)
 {
-	unsigned long addr;
+	u64 addr;
 	bool found = false;
 
-	if (kstrtoul(str, 0, &addr))
+	if (kstrtou64(str, 0, &addr))
 		return -EINVAL;
 
 	found |= __dump_str_object_info(addr, 0);
@@ -2341,7 +2379,8 @@ static int dump_str_object_info(const char *str)
 	found |= __dump_str_object_info(addr, OBJECT_PERCPU);
 
 	if (!found) {
-		pr_info("Unknown object at 0x%08lx\n", addr);
+		pr_info("Unknown object at 0x%08llx\n",
+			(unsigned long long)addr);
 		return -EINVAL;
 	}
 
-- 
2.42.0


