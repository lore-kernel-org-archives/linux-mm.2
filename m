Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85C7C606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V2crasN8
Received: by kanga.kvack.org (Postfix)
	id 9A35C6B05B8; Tue,  1 Dec 2026 03:31:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 952CF6B05B9; Tue,  1 Dec 2026 03:31:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 81B266B05BA; Tue,  1 Dec 2026 03:31:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 58F236B05B8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:31:33 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F0F8680D7D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:31:32 +0000 (UTC)
X-FDA: 85494745224.22.7365184
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010023.outbound.protection.outlook.com [52.101.56.23])
	by imf11.hostedemail.com (Postfix) with ESMTP id BD2914000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:31:29 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=V2crasN8;
	spf=pass (imf11.hostedemail.com: domain of shivankg@amd.com designates 52.101.56.23 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796113890;
	b=gkpalK1uRQ874ooVh3teXXaqOEto9QnE2fW5o2PVCl9BLZY/9ujmFtFcwGAfHpPfaJmq+1
	pMhHsL2cgdtfvZ98sF67tuoRV+8u4ac4F5mEDX1I1xvkvQpDzFHwNwX+R2q4PnchL0iJoX
	N6Pit9bqq/uvct5jMvk7hHULRRUXiPM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796113890;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cXTTq7q4BaK5V5vnTxzr4X1SUK1vrJuCGyFODlE+5IU=;
	b=8HU2WxoOHCTJzW6aRGeM2+OitvMDYTk2eeKjWguNM2lYFTraYW67SLR8xJAZwYrfpDVTsl
	x3Qa8HtoSxSNhn5jRgM4Evw1Gi1P0xy/FRbJqyYS89jDOMaf3/PIVewF07XsdTfjSgyvaP
	OxP5kVlBpNFqj0J/YgImOvYiAqyZ2O4=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=V2crasN8;
	spf=pass (imf11.hostedemail.com: domain of shivankg@amd.com designates 52.101.56.23 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZJ6f+Q3Au00w0iPYDl0C4ALYr8hVxnZVsY4h1YAqn81mbMXmxBgaGb93Nsp1Ou6ujdTViXXW419q/nkobbWlSZO3zd+VyHYPZz4OH+MF15ysgkHIX6fdxpjhtZU5I73cyy89hQrnPIsysnGorBNZChdbvSWiEGCEqepdFA7HfTyAxFXf7hTCtIOpRrHlNg1VF+oY7hGh97IjdfXmZXZMLdcW3cDDjJggiFWIueB5+iMWIlOrEtS4W+zRPeJezXTRn+CEUUtAENfuGHKA9cXJ0gHIrZLLZX8abTgnBzDcbIRbTCMtwdpNrasavwezfR++j28KdU216KR1P60o/6oAdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cXTTq7q4BaK5V5vnTxzr4X1SUK1vrJuCGyFODlE+5IU=;
 b=LL/qOy+u68VVpsqrHjpbO3QPyFIVLT8OkHX2PegtgnjPOG9iq1MZwhFGWSZsgj6OXOeqbpOBHmrJfGM2XDbNNgp7ZbnLUCEQx7ShXcvgowiFJ3mwNztXv+spaQjwAaHRxf8ZVXocMHV4Mct8z/n9U6c+0malVzuSotPTo3rX8CbP+0pyxXto3vVqI7j/o8frW6Xx1Vg/LTL2syA0OTg7Svn3rT+xB0MD8eyZ0JBpf96dWLJAfCvrT7pDn6EfbhsUgjmRCME7bDoYqvCe8KWXB+D7Tvh9Uwmtrc51VIErYEZmJFWz94re3DKkS7BzLHUO/4qb46UxVWIbAU7+LN73/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=oracle.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cXTTq7q4BaK5V5vnTxzr4X1SUK1vrJuCGyFODlE+5IU=;
 b=V2crasN8a+9gjG+eFc+Zafp6sGrf0kHZa0RnQuSVsDjMbCbd4FvuUMCijevanISqwrc9IP6fXQHYYqejX0G3xjoO8TGBujgh0OdrrpVDGg9ZaTVJzBz13gNOKGQX7GycHbaTB6BkFMw6ndsO0/iFQjkTnmFQvnplaE0vqron0bk=
Received: from MN2PR04CA0025.namprd04.prod.outlook.com (2603:10b6:208:d4::21)
 by SJ5PPF0170DF9F2.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::985) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.615.8; Tue, 1 Dec 2026
 08:31:24 +0000
Received: from BL4PEPF000003F5.namprd04.prod.outlook.com
 (2603:10b6:208:d4:cafe::9b) by MN2PR04CA0025.outlook.office365.com
 (2603:10b6:208:d4::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:31:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003F5.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:31:23 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 02:31:14 -0600
From: Shivank Garg <shivankg@amd.com>
Date: Tue, 1 Dec 2026 08:29:51 +0000
Subject: [PATCH v4 5/6] mm: factor out the locality range computation from
 folio_zero_user()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-batpagecopy-v4-5-dd82a573e573@amd.com>
References: <20261201-batpagecopy-v4-0-dd82a573e573@amd.com>
In-Reply-To: <20261201-batpagecopy-v4-0-dd82a573e573@amd.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett"
	<liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
	<rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko
	<mhocko@suse.com>, Borislav Petkov <bp@alien8.de>, Ankur Arora
	<ankur.a.arora@oracle.com>, Dave Hansen <dave.hansen@linux.intel.com>,
	"Thomas Gleixner" <tglx@kernel.org>, Bharata B Rao <bharata@amd.com>,
	"Hrushikesh Salunke" <hsalunke@amd.com>, Ingo Molnar <mingo@redhat.com>, "H .
 Peter Anvin" <hpa@zytor.com>, David Laight <david.laight.linux@gmail.com>,
	David Rientjes <rientjes@google.com>, Linus Torvalds
	<torvalds@linuxfoundation.org>, "Teja Vojjala" <tejavojjala@google.com>, Huan
 Nguyen <nhuhuan@google.com>, "Pedro Falcato" <pfalcato@suse.de>, Peter
 Zijlstra <peterz@infradead.org>, Zi Yan <ziy@nvidia.com>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, Ryan
 Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song
	<baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, Usama Arif
	<usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Ying Huang
	<ying.huang@linux.alibaba.com>
CC: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, <x86@kernel.org>,
	Shivank Garg <shivankg@amd.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113822; l=3779;
 i=shivankg@amd.com; s=20260518; h=from:subject:message-id;
 bh=iufxTiIITPPlc8L/pQtIDytG8QGtq3f3DSqFS+yFFhM=;
 b=OvVbFIFi1bgbMYa6VLGfPooCz3Z9TEMVCJZE+ZSZaWr9TTKcWg3wTy84F5KGTEzuLj+TGIrL/
 A23n+GfmD38BQll021BsWkoouzODLaLVHht6ZuLwd4gCXPmuI3v+Mim
X-Developer-Key: i=shivankg@amd.com; a=ed25519;
 pk=2l2QGTeXuGkZTtfmx0nPQU8iFZfjYmX/ymMojitevx4=
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F5:EE_|SJ5PPF0170DF9F2:EE_
X-MS-Office365-Filtering-Correlation-Id: 883f6a0a-cedd-472f-7783-08df4f857bef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|36860700016|376014|1800799024|82310400026|921020|261026121527099003|261102123227099003|261021121427099003|56012099006|11063799006|261021123027099003|261009223027099003|22082099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sU/YhlxmcxHB3rst4MrVESeOjZMgjvnXjBa6TF9i2GppxgK2dDGYnssMjnoJi2CfP6FlsFbox6gUU0LZu2ht9F4IuP7xgzrComefxLn/rRwltAVlgSO9BARlQYuPedMYmsZTYSrS9WyV9zrgqO15gw/SzslE1oDBOBxji51HVm+r1LkgViuhgJqDb+IBMd0zGsJ53MjgUuluWFMpSDJK/FraQzTUkihAVedOyAIa+nEUT2GsTRINtXzxFiq/JgaRo3KIaAFQJ7ZV86R0YWDAGpzgzCoAWRU4BL3gyyE8NUG37F5/fSuFYUH6eGXWCzZGvhx1xmbFJxhRvIUrOnFPaYDSWPYpjh4k+JF+NICNm/tAtEQqM1YXcPmZLgvicrxzNAlZ3Sil+oXy/I4FqPsjQWXoNccvsA2L4rpRBisxPy1RbNpd24IJlXHyOB7LNdZVaVna3gzasH/TV1lUeWmAIQdt9Xr5GVnUwFbc69lDoNyqnyZTfGj/Z6VN0+57jNtFWTFO9dB/pg74/BN6JZmX3W82JhR9muPl2zhsVtYISTl+prnS6mzbfYmqPY0Lz2D3V3zaVruQChecLCSxVHBNuIhC/JocgP6NeaV4Uz4frEvLv/0xdqNP3df0liWPUschbYR7shxseZg6h41diZeBLU5lI1rEtpJMiLZtsStsb8+jcg+Zyqr7iuE7vB/1sjpKi3zRwZE7lHICf7jpaO7b3PvEqnN1DXVGGcan8n2/Loz+Gy93eseSI1aV5gMKVqdB
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(921020)(261026121527099003)(261102123227099003)(261021121427099003)(56012099006)(11063799006)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6V5i0CQItshuYq3gT+XTCD0OYQrCt+0Yt9Cef029sNB3iwBjtdWsCxBlxmgr9GOxaR1pfX6d8uxvH7VUMlU/fBvyfgoOO1apkSsc2heNF1p+h7IrYFJJTIVUnxqxkTyBogkRW12MSJbWFB4bYKxz4+Cjxp3cLrrWILlVccp6v1FV6PdcYIUQhzkcWsplmgnwIHPxDlRwtwJ3nUCszBBeHP4MwxipAxicV4n7uqi+iMcsJH83eDwPZD+4rPcAaMLnL9MB3GliJNFAqIbAnAvlj79BOocTZIV7INaIUV9Tk51WgWAmZvQvljTBz38LLAdgXoi3TnR6EhtojLDp6BvOzlN7Xt0hsNYW5fYQY/IE+qGr4NpaIDUp2GLK4aHmJZSJA+PubmOThDiGfKmXcwVC0RgdRHgJNZ6782vu5QTptZen2WoaJaN7iq9em8Rzzuvt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:31:23.7987
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 883f6a0a-cedd-472f-7783-08df4f857bef
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0170DF9F2
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: BD2914000F
X-Stat-Signature: j6fr9wjhwy3i5iusyb5tk8t5xdby9j4c
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796113889-67445
X-HE-Meta: U2FsdGVkX19GB37Z34/Juqa8nDuKn+IIk34HVf25rHqf7ACmdnQyKmlzy6ZNib7nW362S768HpNSRXXMXUsn5xQqhq4I27CPlXnMCuY8Jsn+tl/oXVs/8vaGeMonGWsk4W87GeHGst5IkGjB8Cvft6Bs84H19hgdNVWYFEeseeOjZXKMn8K3/Ip+NDO1+NFK5Kv+D5brYpaQSN2/YFDGA5FzoL0NkcMfM/hqnldq8SwC03eK3hmkT7tphyuLih4f/0mPqKmayDJkdcmTJt5esB7bbfdYxwU+XajU3/IIt2oKZQlef55JG95PWDIhcLiB3gijEzHm7prc2Uq5Slck27cjjwqjas8dgi96w2ne5+RcZrT5BahXoKqRWy8pazAV3s4G2kGEdtO1Pl0aUnHJaLU3wpNFcpU3FxrMeLpPWgvk6JW0BzBitUwX4QZ+dsy0fRw0Nb2bxCDit7hOdLWPfHwilJIyVAbYHKzEIrMa63EcOFK67eV/WyczPq9ziA8ZtJ8xxsvUaWLrg2hBPe4FtrJ09LMGIbegFIAGMFIymaYw+BOwyAF6k1LrT3VpMNvUXdFkl1vOAdqhlK2c28UqYJROne36TN0aMc/WvzOtHPWnxF/ILOiVvmJxdYPCX3t/3/2ItRO2wfPW3Vm+QlvjDM0Vo/pFOb59yHR+no8mPuulEhKvbxYyO4UOt8mEczXAyzrts4vA0xE/USx3HZyl+TtwjWrMHsI0r5cuL3QqcA5kn8aNUec8XwZfa1VS2wdpJ5qsWhIE7SaOzTpHxvQT/xjBG8JIDcXwhhKh8Xsaw/6lbqBL1QbzG3ALFxKOTVJ2QvtHbfDPEczINPfNau4T+hk+4RUwC+8vJux8BpzMDGy/oCfATcE6OReY7SBlb+dZ78L1Be1fov1rNFa98PGKuZJU3z2VGbKyDjNeSTWAM7JGmHgKdIyXMGUNY6BU7266O79FzqGMEaeAR1m5Qzg
 Omi5Lgto
 guZnuTz1N/J82odQDaMQdOY2kg39W2/Ablps+5IBJLWDo+MiOr3+sJ9vLTAzGEizRR7qKfWXE96+b4fqxhmM8obhB11UvTRObsbfzgH/PBoI29NsnKpwlJ/nYJkL4ib2sKc4ge4gGZN6VAgxAd0yiTrIbBaTnkafAz8cBzA6OJdQmFAPPQOTdRoPITpW2ZEPHU4bZa0DezJS6YF4VbTAauvHQqmbBJsVvNIAA81mwPPrBArhP8G2LMPLU68H89WHMpekgQgoP/bChXA2mKyPur7ROQC32nLgWxykLFIoEVc0paxOqCkFR346NoYBXnPLvQ5NBIs3v57mIcjzZN6UNy+akB5cWzWl6/nn7lHd6FWlFGSAkNUAD4yFse4ZZXzKGulkRkholBrGvnyybtVogfvySkINVVDYM0AU5ObLi2/gbpu31C4szk34hcUYUwPAz9i6eLuAalSgNK8X0xahEIWKL/HhH88rhFBrgKi3rAulp837STYXjNhrcohs9rj2y+YGYczfPfiVPrdku+mrixpbIf9uNwVzKKlvYnaFDRt+MNe5cKjByEgV54AF5F+nNOqyZeeCtKzBzfUypPRhCDtXITHKWXwjtcNLFUB30fnnn65ETAWVxSGB0j+gDMGsq/24xRwIQde7SI+DNCX9/o1k4/2IP69BnC9gaZtaCJoea4MtGS8PfYJfGnAOGb/H0/IBc3dSI0P2WC2JhOq2vrGQYfLBCNz3XKGRGlYG7FVz47uaM+n9W5jA+LQFw5/xQXXgNzQbiI9pvdLDQKgtJHk36UW44NmrMZNsZh97znW79nWQfBmUoavb6JS+6x3FgMz4kAsPhfGMnVH6yk20mygAEd/g/QjCAv+6eKy8bqifKlw00zTZFsKgClSi+k8gf0xeL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

folio_zero_user() splits a folio into three page ranges around the
faulting page and clears them in order, so that the faulting page and
its neighbours are cleared last and stay cache hot. Copying a folio to
be mapped at a fault has the same locality requirement, and an upcoming
patch converts copy_user_large_folio() to the same scheme.

Move the range computation into folio_user_ranges() so that both can
share it. Rename FOLIO_ZERO_LOCALITY_RADIUS to FOLIO_LOCALITY_RADIUS and
generalise the comment above it, as it now describes both.

No functional change.

Signed-off-by: Shivank Garg <shivankg@amd.com>
---
 mm/memory.c | 44 +++++++++++++++++++++++++++++++-------------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index dfa307a9228c..bd2c276e83aa 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -7767,31 +7767,35 @@ static void clear_contig_highpages(struct page *page, unsigned long addr,
 }
 
 /*
- * When zeroing a folio, we want to differentiate between pages in the
- * vicinity of the faulting address where we have spatial and temporal
+ * When zeroing or copying a folio, we want to differentiate between pages in
+ * the vicinity of the faulting address where we have spatial and temporal
  * locality, and those far away where we don't.
  *
  * Use a radius of 2 for determining the local neighbourhood.
  */
-#define FOLIO_ZERO_LOCALITY_RADIUS	2
+#define FOLIO_LOCALITY_RADIUS	2
 
-/**
- * folio_zero_user - Zero a folio which will be mapped to userspace.
- * @folio: The folio to zero.
- * @addr_hint: The address accessed by the user or the base address.
+/*
+ * Split a folio into the page index ranges to process, in order:
+ *
+ *  r[0]: pages to the right of the faulting page's neighbourhood
+ *  r[1]: pages to the left of the faulting page's neighbourhood
+ *  r[2]: the faulting page and its immediate neighbourhood, to be processed
+ *        last to keep its cachelines hot
+ *
+ * A range is empty if its length, range_len(), is 0.
  */
-void folio_zero_user(struct folio *folio, unsigned long addr_hint)
+static void folio_user_ranges(struct folio *folio, unsigned long addr_hint,
+			      struct range r[3])
 {
 	const unsigned long base_addr = ALIGN_DOWN(addr_hint, folio_size(folio));
 	const long fault_idx = (addr_hint - base_addr) / PAGE_SIZE;
 	const struct range pg = DEFINE_RANGE(0, folio_nr_pages(folio) - 1);
-	const long radius = FOLIO_ZERO_LOCALITY_RADIUS;
-	struct range r[3];
-	int i;
+	const long radius = FOLIO_LOCALITY_RADIUS;
 
 	/*
-	 * Faulting page and its immediate neighbourhood. Will be cleared at the
-	 * end to keep its cachelines hot.
+	 * Faulting page and its immediate neighbourhood. Will be processed at
+	 * the end to keep its cachelines hot.
 	 */
 	r[2] = DEFINE_RANGE(fault_idx - radius < (long)pg.start ? pg.start : fault_idx - radius,
 			    fault_idx + radius > (long)pg.end   ? pg.end   : fault_idx + radius);
@@ -7802,6 +7806,20 @@ void folio_zero_user(struct folio *folio, unsigned long addr_hint)
 
 	/* Region to the right of the fault: always valid for the common fault_idx=0 case. */
 	r[0] = DEFINE_RANGE(r[2].end + 1, pg.end);
+}
+
+/**
+ * folio_zero_user - Zero a folio which will be mapped to userspace.
+ * @folio: The folio to zero.
+ * @addr_hint: The address accessed by the user or the base address.
+ */
+void folio_zero_user(struct folio *folio, unsigned long addr_hint)
+{
+	const unsigned long base_addr = ALIGN_DOWN(addr_hint, folio_size(folio));
+	struct range r[3];
+	int i;
+
+	folio_user_ranges(folio, addr_hint, r);
 
 	for (i = 0; i < ARRAY_SIZE(r); i++) {
 		const unsigned long addr = base_addr + r[i].start * PAGE_SIZE;

-- 
2.53.0


