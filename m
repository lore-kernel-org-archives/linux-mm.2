Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05D1F606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xsBFKXtg
Received: by kanga.kvack.org (Postfix)
	id 29D0B6B05B2; Tue,  1 Dec 2026 03:31:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FFD26B05B3; Tue,  1 Dec 2026 03:31:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A09A6B05B4; Tue,  1 Dec 2026 03:31:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DA3286B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:31:05 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 790B0120D9C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:31:05 +0000 (UTC)
X-FDA: 85494744090.09.F3E36B1
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011067.outbound.protection.outlook.com [52.101.57.67])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3982840009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:31:02 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=xsBFKXtg;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf11.hostedemail.com: domain of shivankg@amd.com designates 52.101.57.67 as permitted sender) smtp.mailfrom=shivankg@amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796113862;
	b=FbFxgGRbStxfuaPLg+2pFRqOrHhcK1vIv/W8HH29r4+s81sS+iBjCIr2xXaZnYa2kuk1J5
	Tc40cmWN5nAaDTRo407epFNwYOq2EvaiUlufQn9a/FgGGoX3tyG0ATNNXw7NsSFCa7DIi6
	+FxtIbjpJYiq6IRfl51OKC025Y69HF8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796113862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dbani7VxLWOcRF84fgFTRYjY2lUdv92lLZZRdbmIz5E=;
	b=Z8+FYQQI/ps8Hqx9SsHv6Ys9soHgbQ5JT/Jrkr5bHqrg3ehZMOvKCjBhRi0xtpdiPQkyXe
	uowGxNdABh1zuwdlkMbxkK1IuKIUj4aWKgZ4R6mfRJLJLCG5OHDsZesFBXsSBNNCPFdI2d
	+xA+6hxSKps7GEKlRXn70U2cIPXV/Zk=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=xsBFKXtg;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf11.hostedemail.com: domain of shivankg@amd.com designates 52.101.57.67 as permitted sender) smtp.mailfrom=shivankg@amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aHFD4Mgb5ivXy/Ypss0IId9IRfmnYQjLEuZCxgktblZ6QEhRKbIf4PwiY+IPr5cwBezEx9sT3BJHrdu6GazF8p2avyjYfomsV1nn7QRZF2tuZEnOEBPl71xcEJDhyi26xSgGQulb1aRzi4VEgCFDdOgn5IpxBD7GcJjPi+l4asK9P+nmnmpj6cX1ETQILolOf8gs4nyGOB/sBdQ0vkJjDp5eKa3WqW33ULG3oj7lwe1J+NVf/r+ZxpXh+XiIWVaDkz4tGVfmdMfSE225GJ1XkqsM/joDgIuFnjJEaff8Z1p67z4sSI1aBPhZY6HjE9u2fZ2/QRlvWydOtbw6atvg8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dbani7VxLWOcRF84fgFTRYjY2lUdv92lLZZRdbmIz5E=;
 b=TFw67CLucSO2bW6svDiqooZcim6VhjNy+5TyYrYG4AY+sNq+SJqZ0AXHKrMg4nn7TDFYyXzthom/c9pHiWj3CNqD9aXta3vyyJ0R3JelkpU2iQk9fWW2Q1WvQZwAA40JIcKXCPa/AwVfrScvnBiD6umAw3GeKD63GNgeps/p7h+WW0OIj2eHCjPlM5CH9B4QUZxNYP1BDDz2WhESlCQqoow5dj5w4pLMMp2Jbpdvg3T0uBYMuPawmZrJ53c91AVEwtKiZt0oxdv8uTUsCGPky6i2csQ3i2g4Ux54PTVzETWTb7yTE3MvnWo0qUq76CQjHmyZqhA37zkyWDrleuTCog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=oracle.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dbani7VxLWOcRF84fgFTRYjY2lUdv92lLZZRdbmIz5E=;
 b=xsBFKXtgopZIhz4kNCHzzWipubUAsrx5zHvTOmGj1r9tUYr0T2QCJR0QBYgsO+JlxROIrOoq0qoaTdJR0AF8iw0bFtcOV8IxeTChK0CH8sQlZEVN/BeQ/rkg+Asbp42lmTJsLUD3aQ/UwGZ1kbVPd8qJI553CqKaC6Q6Ttyo33I=
Received: from BL1PR13CA0015.namprd13.prod.outlook.com (2603:10b6:208:256::20)
 by SJ1PR12MB6338.namprd12.prod.outlook.com (2603:10b6:a03:455::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 08:30:55 +0000
Received: from BL4PEPF000003F3.namprd04.prod.outlook.com
 (2603:10b6:208:256::4) by BL1PR13CA0015.outlook.office365.com
 (2603:10b6:208:256::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.8 via Frontend Transport; Tue, 1
 Dec 2026 08:30:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003F3.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:30:55 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 02:30:46 -0600
From: Shivank Garg <shivankg@amd.com>
Date: Tue, 1 Dec 2026 08:29:48 +0000
Subject: [PATCH v4 2/6] mm: introduce copy_mc_highpages() and batch copy in
 folio_mc_copy()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261201-batpagecopy-v4-2-dd82a573e573@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113822; l=4399;
 i=shivankg@amd.com; s=20260518; h=from:subject:message-id;
 bh=wKjD60jLv3D2m1cz6dPFXigQFxu601c28cxpBhYgPNY=;
 b=M6Fe+F9lZ7g2vqM2KTAThLWPFm5IIRElWHsvPpuzCwFKucMmh2JfCQuiD/gTAxwf0VFgeu8Nj
 6ITaMlYzjsGA5pn11Hp8DAFk8uyW1594tHLDy2Mc0W5Ji/CfiCDaqrb
X-Developer-Key: i=shivankg@amd.com; a=ed25519;
 pk=2l2QGTeXuGkZTtfmx0nPQU8iFZfjYmX/ymMojitevx4=
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F3:EE_|SJ1PR12MB6338:EE_
X-MS-Office365-Filtering-Correlation-Id: 031e2868-568e-429f-bb9b-08df4f856ad8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|36860700016|82310400026|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|921020|10067099003|261026140227099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261028144727099003|261021135927099003|261026135527099003|261021123027099003|261022105027099003|261021121427099003|261021130227099003|261021133027099003|261026130827099003|261022075727099003|261022115727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	eEiGlJMOsy/d2oG5uexjY/zn6gAYA4AHSAzQ91aLPSblWbOSzogBVvclzGwmDhWEZ4ZmVG978NsBwBrlQhJU3kAAEUCEXC1COMC+Xh8UPF71JhsO81ZgZZydK5kiMOj3MLRZDEKdC8/M9mF9OJkkBKEE77jM2m/AxDvJO1mjBYaYpEEJCMb/ON9J9UDH8OiN2xCPjH0lQO20CLyQd459gGsVlkTEq2x9NS+BhT+cZnTEsQFKTr+TaDhg2MfZO4cjAeyHxKLbfsFTQAVpvWANcV4C93MJ65jjPoGUpiN8rttYCUZJqlfVTaS4/KvaxzTcics/MyJZYaT3rRu1jMtJjQVJTa7a9Jkl5LvPwK+KDw4AC+GPBpo8acBRpIZ7hn+CoiWC0qVj1YGx2fHe/Q0SJt1JMxNRDC4ktQ9pIts3Qq01zTub6yJL5l9iLV2MuNBa94wZPlcVffUSN+rvlTAGf0TdmH9SbEqHX6ePeztB/8l4sMQoxfgHbQTurApe4NzOdl11m+WU+G0zTRYsEAvZwcfmNAfA4+ePAkCU7Jy9GdMvj+ZDmOrtnfLN8qb0CrKgTv+zh1TR1fNB7SpWierRM3fhxKAMCe2lF9vN5LlIs3/l0sBrSpg5K/fg1ede+exarztRPI58ZbenWR5UbrmNRbf561i8lp5aGGgtKVE58kNNjYUaIpVtVg9rxQ2+BMt5PYEXd0ZMQ4LepFLkztxroccjF5DCg9fPxW7dCUboBLntpF8TuTIHvlw6q3+Nc5YZ
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(921020)(10067099003)(261026140227099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261026135527099003)(261021123027099003)(261022105027099003)(261021121427099003)(261021130227099003)(261021133027099003)(261026130827099003)(261022075727099003)(261022115727099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MIiSHhlH+RKjfj9WpElDoq9C2Pfvvog1mGMM0Tie6TNdyW6yL9M8sR/L8ZyKfqKenEG3bNqLYe7DbWqTznXYupXviXCoUTSv5QK3kAL3zPdfIm5hhLz+JGJtTJThAUTz7HTIPHoLgE1YJl/4OBqxUJOKAxe/3k7MAFGJzmuCL5yRMWb74tWQP9N+YYinxJdaFIsVNKSsyBRdKKpHJ4wzCc3sdkYbkxCObiRubtCkJodpsNbDktKZyvv1pdK8/WpDqulILMZST/lDh9YbI1SQC02eScDHEI67NXMdb15+Uz483UjRFBVrIxOGVORIOguXEsoiu5jqR1bf5Fn4ugdejC/p7QzWZjvz1S3J2NXdeUWUgTCP/ZBuHA77ciPbboVgV+DmMgJwdGQGLWL0T1wW3uF5HuNIDsTczrQcH3UMvHkDXJD18VrRMoOx9pCDdQDE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:30:55.1294
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 031e2868-568e-429f-bb9b-08df4f856ad8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6338
X-Stat-Signature: 7dqzgh1xnut7kf5bzi5k3r3yqafhptp8
X-Rspam-User:
X-Rspamd-Queue-Id: 3982840009
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796113862-714335
X-HE-Meta: U2FsdGVkX1/RfzaT5lLodkCikFZE60FI7VBpPmyIRHG1YDEXYtxe3sY7DTvVLsLYk7zDlRBsq9btG0saDRRMXGE4+lXA9UQ4Q5vDB0YuOGYJN54Jy8ZO70t7/FsuzlOEC2KBqLmY+70/5nnQBHxLVIx5TOXyHSN1H2BFsMfLZZMJU/ILqXlxU8RQf1XsHQwR6+Gzm0QqdFHZkwY7JCpyBiipgLQhtKq6gbkCj5dhERvjDGf2hjIp1giJ+fVN9eBkzqfZTl+HGw/T1Xu3szQMZWdZDHo4/v993l2QYwuRxuJIvE83RF2YGxtUmfb+FYsX5NION0SBUEPHfkVoju0m6/o3os95w5h1X6vjacQUHkd2hNp20BJYfDFi+OsvWsTF8AOINZ1JggJXpQnNklEPk5rYFFTFI5CwDbrOP5e+x3FmDnvZLv2CXBLG/gKVTC8J1cy0fotXXsttO3tWHqZ69/k3Ls/khRjiMLbm4KSJxYgRQFL5OkwaVQC4Xg8RIDeFs+Hr92McCIs2f65c5k1be5coT0xnI48ZvXHwIwWcqrLvDHJDMAjylrlDsYHejXMnGPxRhgxjhFyaJ3LLOMF3xcrzNW5HmvSSCACn0MUkMhjUJ+me++1v4SJD7/EAfsZkLnBGUGonvjCjBdRJT8F0Aix/yS540xURMrHDSb2M/bx3Bt7wnpyEiZqdxqwzO91JxpAd4bXApEXxBC94e0hO6dF2UuBaYpjJkdr0oWHaXTyco2CNK/WAoTAALapyd9QtQBr0DiAvM6spTVe0tfAUwhI2RUyx1/FtYIvOs4UROleytglzbhl81bzJTPL6c4aBkjX6WO1mkUv5vUe1vlNZeCKLhkLfm1zpSVlDhghU0zlbM5ekWbR/xieB+PphVzVpblrJ+4Yz6JpLO4G3oZdi9mu7zUhXeY9RHfCK9ybcdJYj+4hTGWWog1ArQUGJggn89UH9quPSP97afYqkRek
 8UNC1iFV
 kbpwtTOu03Av5CaSEMqm4VFE1hjTsSUFiBaucBbNoZRLq3bH2FEb0Zoc4AgLD/GpKXrbLQS5z7LcoT3ToWC6y5jgCrJjL/dW3EGzQTY0QpFJRkKUEVpqg/jkRxL5uk/rIMiixBZkBDFIlRfCuMaixQAzF+agwDeXfQc5P4VcfZbscriPbPDitTpmU3HeNV+jmBczsR9fbi1Se4b1aXMS24CmxlsuQy/0xEHa6XOwDqFDihqmwM+IOWlDtWKM/ouXN/Fcqs2jutfR1FQcjxOlST/U2Aae/jImYa97i3QABXvNJ1sp8aDkxV1X3il2RROpbK0Nk/8UMNNUQGJyTidjvo0Gid0cjbwGeyGlbQcTSezozDIFPHuehIqqrdBpi8MGPY00CBD6vKUH67dgutwos6zXFh/ETFynxR+4oN8gMg7Mez6Vik2bsQFjj5izK1Q0R64LI6Q9ERNkeU9hrqbh8+iiuttk4PZJ9LL7DfNKIg0VCBUHFKyPWRTeP2/ApWAis/DmBxUGKzsNrIllFScBEpIH3sibLbCJmRVlVcoXcKmqTJ+Uu3xVjYWTHN1CBfbJnCrAMJM/BIzxwXANXR522Kc0fWBHC7WSFsssr+er1UoHJw7bSzQMi5pZ3zWY/5chTSoA4jK12fEVReK4z3OxoWLzMQpfHuttzJEXX2dJheSNAdF/vXTVRRbl8d5allJksTw4y9hka50/UgQIi14ZE4Fxq4bzqBKNeAwy5uw9OArgWoqfmjWN0gGVlJAazp1DVSKX1lJdW3/mEY6hr6WVhbwtZfEgOFsSvs+3e0UqefJn3QS1bCEOI4vepyuvxgZ3psk3PzPWBQLyJmO/LEN6ip5NyCA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

folio_mc_copy() copies a folio one page at a time with copy_mc_highpage(),
so a 2MB folio makes 512 separate copy_mc_to_kernel() calls. Each page
pays the startup cost of the string instruction ("REP; MOVSB" on x86
CPUs with ERMS) plus a cond_resched().

Introduce copy_mc_highpages(), the page range variant of
copy_mc_highpage(). Where copy_mc_can_batch() allows it, copy the whole
range with a single __copy_mc_pages() call, so the CPU can optimize for
the larger extent. Otherwise, fall back to copy_mc_highpage() one page at
a time, with cond_resched() before each page, as
clear_contig_highpages() does.

Switch folio_mc_copy() to copy the whole folio with copy_mc_highpages().
On a machine check, it still returns -EHWPOISON.

On an AMD EPYC Zen 6 system (single socket, NPS2; nodes 0 and 1 are
DRAM, node 2 is CXL), a single move_pages() call migrates 1GB of
anonymous memory, as 512 2MB THPs or as four 1GB hugetlb pages.
Throughput in GiB/s, mean ± stddev of 10 runs:

2MB THP:
  direction         base            patched         speedup
  DRAM0 -> DRAM1    19.57 ± 0.17    27.51 ± 0.78    1.41x
  DRAM1 -> DRAM0    19.44 ± 0.12    27.33 ± 0.27    1.41x
  DRAM0 -> CXL      18.66 ± 0.18    26.90 ± 0.51    1.44x
  CXL   -> DRAM0    15.38 ± 0.59    16.60 ± 0.24    1.08x

1GB hugetlb:
  direction         base            patched         speedup
  DRAM0 -> DRAM1    20.34 ± 0.13    53.88 ± 1.48    2.65x
  DRAM1 -> DRAM0    19.10 ± 2.65    53.78 ± 0.55    2.82x
  DRAM0 -> CXL      19.53 ± 0.08    44.10 ± 0.19    2.26x
  CXL   -> DRAM0    16.41 ± 0.07    20.89 ± 0.06    1.27x

With node 0 limited to 16GB of free memory and demotion enabled, a
single thread bound to node 0 writes 96GB of anonymous THP memory, so
~80GB has to be demoted to CXL. Median of 10 runs:

                               base        patched
  kswapd CPU time              4.25 s      3.44 s     (-19%)
  kswapd CPU per GB demoted    63.6 ms     44.1 ms    (-31%)
  demoted by direct reclaim    14.1 GB     0.46 GB
  allocstall                   7427        370

With the patch, kswapd keeps up with the writer, so the writer rarely
falls back to direct reclaim.

Signed-off-by: Shivank Garg <shivankg@amd.com>
---
 include/linux/highmem.h | 35 +++++++++++++++++++++++++++++++++++
 mm/util.c               | 14 ++------------
 2 files changed, 37 insertions(+), 12 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index 1bb0c1b707e3..6d5f3fa320d7 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -516,6 +516,41 @@ static inline int __copy_mc_pages(struct page *to, struct page *from,
 	return -EHWPOISON;
 }
 
+/**
+ * copy_mc_highpages() - copy a page range with machine check handling
+ * @to: first destination page
+ * @from: first source page
+ * @nr_pages: number of pages
+ *
+ * Range variant of copy_mc_highpage(). On a machine check, the poisoned
+ * source page is queued for memory_failure().
+ *
+ * Context: Process context. May sleep.
+ * Return: 0 on success, -EHWPOISON if a machine check was handled.
+ */
+static inline int copy_mc_highpages(struct page *to, struct page *from,
+		unsigned long nr_pages)
+{
+	unsigned long i;
+
+	might_sleep();
+
+	if (copy_mc_can_batch()) {
+		if (__copy_mc_pages(to, from, nr_pages))
+			return -EHWPOISON;
+		for (i = 0; i < nr_pages; i++)
+			kmsan_copy_page_meta(to + i, from + i);
+		return 0;
+	}
+
+	for (i = 0; i < nr_pages; i++) {
+		cond_resched();
+		if (copy_mc_highpage(to + i, from + i))
+			return -EHWPOISON;
+	}
+	return 0;
+}
+
 static inline void memcpy_page(struct page *dst_page, size_t dst_off,
 			       struct page *src_page, size_t src_off,
 			       size_t len)
diff --git a/mm/util.c b/mm/util.c
index 338f259b0035..d13e10716e2d 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -776,18 +776,8 @@ EXPORT_SYMBOL(folio_copy);
 
 int folio_mc_copy(struct folio *dst, struct folio *src)
 {
-	long nr = folio_nr_pages(src);
-	long i = 0;
-
-	for (;;) {
-		if (copy_mc_highpage(folio_page(dst, i), folio_page(src, i)))
-			return -EHWPOISON;
-		if (++i == nr)
-			break;
-		cond_resched();
-	}
-
-	return 0;
+	return copy_mc_highpages(folio_page(dst, 0), folio_page(src, 0),
+				 folio_nr_pages(src));
 }
 EXPORT_SYMBOL(folio_mc_copy);
 

-- 
2.53.0


