Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0699A606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0iDODlKd
Received: by kanga.kvack.org (Postfix)
	id 29E066B05B6; Tue,  1 Dec 2026 03:31:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24E056B05B7; Tue,  1 Dec 2026 03:31:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0EE856B05B8; Tue,  1 Dec 2026 03:31:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CF3166B05B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:31:23 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 331EF1A0C85
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:31:23 +0000 (UTC)
X-FDA: 85494744846.30.51B8DEF
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012006.outbound.protection.outlook.com [52.101.48.6])
	by imf12.hostedemail.com (Postfix) with ESMTP id DCEEB40009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:31:19 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=0iDODlKd;
	spf=pass (imf12.hostedemail.com: domain of shivankg@amd.com designates 52.101.48.6 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796113880;
	b=4mnrUOVyYlkbol+GAPZyQfc3gejnb21RdxjMeAr5oWiEVq0iRR3qjvCMmx59rdTTRISCxq
	CuFnk8ivq53Cs1IEbwjenpmAe/XCeWOBDvCtJBzkZlfL8R0Qjwgb8gnGRm7D7NW1G7+ZzX
	CvWOIP/ZybAnc6FWPVJqnr6w0suDkrA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796113880;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sc+gvCRsCAcLqk9vEqxF/Z2nJbqDQY611CyZD3Sl7Hw=;
	b=SdY9JxokmUkO6oQa+LX6MwLCn23eSr63JL1CdqTlMhSKwgoT9jMGmZxXiB3T8XaHDpZXGr
	ZuJyKW7Ig0CiAwk/RCIDs9P1s150wPPr/IiEpxxWUysx1xhrBmQE315XKp8tD1GVySbY4A
	qqE5CdahExjb+OtbTtUEbKUlWnjE3+M=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=0iDODlKd;
	spf=pass (imf12.hostedemail.com: domain of shivankg@amd.com designates 52.101.48.6 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=js0ooyoR9lAr8Lwd8Ltjhzt/sqmQXqjr6mGCLqu5SVU1ZlmXD86rviIrdFTqCUecOcmpyqXYsQt7vtELdgoUAdsDsVG/pFoH5E3omlS07rXI/DOHnpqoIPRB6BF3CQyVnwUMBKaS8jbmZT7yo1FbOhqxg1Xc1LSpUOIFcLYhcwUeDT3PFOpYA+fffjQKiQBaxoHcOkpOKZ6jzWZvLohA/SInaDoRxhYXb3yEUufgdMNFcURbDIitabNxGs6g/F92xfTztzxzIEx/Y1qzlRGvc1QEjLmdEpr9cdCAkFL7/nGf3fp0jtlIXfOE0Rj8JQ+1TelTmWTTFPXmfE2mT1Mu+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sc+gvCRsCAcLqk9vEqxF/Z2nJbqDQY611CyZD3Sl7Hw=;
 b=hv+EbGwc0pG8vpeBhLabQc+uQVjTPQg4MbXs6jrpcCnWIBXmB9Nvhg3LzafSAXGA5DxtQuCZ4KvgaNWDAbhHpH4BwWAYnBRBGolrj0/KK/JLlgsW+poxfJAWf0RmMCvJ2COdxYhpb7PiMAYScvPwkSX3zJ4AMebRycBnXGg5Lu6iSEBkbA8CaWcuaiPExQGq1xrGgSzQ98Qd35tIIBadK7IEcvGEvmCLNh4jTXTzc7f4dGTSAGuSP0wS23RSQer7LoaLxTxx8yr70EonIPzhjIYkJQvR0/p1f7gFjFdVjHRYzmr/bsFlxHBRmzW3d2cfefQxC+QPV0Xm/9J6s/i96Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=oracle.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sc+gvCRsCAcLqk9vEqxF/Z2nJbqDQY611CyZD3Sl7Hw=;
 b=0iDODlKdTP3NLT0KzYE6gRzNYCUVHVwawgJ6HN88vJiNj+sPS8HPDNQwWNsMPYGq6PNBV/ZBDmf44gvCG1tr0HFjDGUiLWBPPfk5fsOZLyZA46/ERrDCrIAhmVWDbm4QaXOcUfbRGqjcVqvOYre+tPTvYIxiqp3Yr9+TxwwjENY=
Received: from IA4P220CA0005.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:558::9)
 by SA3PR12MB626779.namprd12.prod.outlook.com (2603:10b6:806:590::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:31:15 +0000
Received: from BL4PEPF000003F2.namprd04.prod.outlook.com
 (2603:10b6:208:558:cafe::2c) by IA4P220CA0005.outlook.office365.com
 (2603:10b6:208:558::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.13 via Frontend Transport; Tue, 1
 Dec 2026 08:31:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003F2.mail.protection.outlook.com (10.167.249.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:31:14 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 02:31:05 -0600
From: Shivank Garg <shivankg@amd.com>
Date: Tue, 1 Dec 2026 08:29:50 +0000
Subject: [PATCH v4 4/6] mm/highmem: introduce copy_mc_user_highpages()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-batpagecopy-v4-4-dd82a573e573@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113822; l=2692;
 i=shivankg@amd.com; s=20260518; h=from:subject:message-id;
 bh=K64sF2GV+q7wWLK+yB4vHaSqIIicZqmsTHHgraDAK5o=;
 b=P8+FMa/6DNHcjkDoogQ8xPbBkW4s1iwLBq+e+pI9MrdcOq7ScX7FVP5EK9VhvSRjWeuIlopBX
 fEc/CxjgqPFCbTWZZXpZtZkAqo/DadRjWw1ZcfdArwZzw3RQ7QqdzOG
X-Developer-Key: i=shivankg@amd.com; a=ed25519;
 pk=2l2QGTeXuGkZTtfmx0nPQU8iFZfjYmX/ymMojitevx4=
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F2:EE_|SA3PR12MB626779:EE_
X-MS-Office365-Filtering-Correlation-Id: fbdb237a-088e-4296-2964-08df4f85767e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|921020|261021123027099003|10067099003|56012099006|261026135527099003|261026140227099003|261026130827099003|261022105027099003|261028144727099003|261022075727099003|261021135927099003|261021133027099003|261022115727099003|261021121427099003|261021130227099003|261022113327099003|261102123227099003|261026121527099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	4FVnGiLDd+p6My6RWf1tFeg/PhwK431p+o+NRbMwnz8DJSAr9aBvqCcGM2IEpTRmFgKVezlxsGgCXuudXfWh01oliI4dRM0eNhHvztaZmW+hIh4/M2isCa4xklUL0jLZQIEG3IS69vbxvp+izfZHrdrO4XHR5Eyx5RRvGi6Y/fWum+MIYIw8lfkBEtk4qsx86N4q1bUrtsi3fE5c8dx0Z8C91xMC1sgbH3B4ca9RdwULETL1//uuR1iTm/YZFPQ5yAgIbSRtD+VUrdSD9eXwTQ1eRwWEK8BjQltbRVX2OMudGrc+p0uYFPyh4VRWsd7Y8evfPCiGTq8ImPb8frt295wW7J2InuqmNo8/hqO71puZDxqGsWLWYJTBqca9Fm9PpoKhsvXdvbGM2tfwADOtZepeRD28Whj4pYwcM6dkDla0Hfqx6yJQWeP75PZTjO3aHXWYp0rHNAGyrI4wpD8j//hXWgQbg3wLy9bC6wZUC3UTyHD9E5t9Pz5kK2oXjMzMKTpHR4V5nj3oy9MhUpyvgdjLTPK/55seYhWMAGG7KPX0SQZTXNVdQz/W6jxlRHbGEiP6IdNtFXlpl/W5Ota979YimrDww4zb6m0fGebuJz15AaxkclC3IgETpCHtVA9bRTo5O9bkbDz5Ud/78zs5RkH03oDcyT7ZGxWbmb+wrkh0L+grWg6mOz/6A3wTzgOER5f8Saha83J37OKkOMXf9/dUGjBo3r23LF9iSs0YOvGAN/b2yWp6T+yVeK38V5xz
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(921020)(261021123027099003)(10067099003)(56012099006)(261026135527099003)(261026140227099003)(261026130827099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021135927099003)(261021133027099003)(261022115727099003)(261021121427099003)(261021130227099003)(261022113327099003)(261102123227099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ApVvnVvgtm6Ts89VAVKuHBtsaQAL7IWmRrIGxWnPJkdG3wxeFRuSY/kRpoIaOdRcshkiU2yLTe6u8GlKKkYGuqv5zgdF8F2nvqCIx7UuoSv9k8dRq+6bk399dMI7lE433PBMl89pIO05bWrO67GLJT2Ht1v5iuf2COS2SAbpUCgV9IvcmtGqQoyX87iB7Ydvf2w02tcV7oMiY/BXPMlPKBatC2ysZ06h9hvyA4s6ksJqLxRlT9fA8SN7rJABd8nlPgs7Sz6NAZqiLgtZiBZgTy+cDm+k/NM7MP1oKV+9naLNKG9+lvW0BpJqirbZr/JoJYlMtwjkdmnEN0S1lFhYaiYyt4JvWWH+T4L/t4oCYB4R8QfruTCCW13tdAwxcZw/F0DsGsj/2dw1dZRAjk85V1MRp5rKXtq3h/6vGy6M8GF+vdYssuU/z994jakNm48H
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:31:14.6768
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fbdb237a-088e-4296-2964-08df4f85767e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB626779
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DCEEB40009
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 5y3k6gdyo7pd5p7edybigbyh1w1ggs3j
X-HE-Tag: 1796113879-722894
X-HE-Meta: U2FsdGVkX1+h5HBenPP5Kl7cCJ1Nc1eu9StoOGXG+OwAKcDO0Gp+B7+bbTBUDro/rGReVRj45eaHJ1/oWrfK+VFIwYCP82VkGRgUHHm3/Kdbt1z3s98ZAX9UYD3BIjciNKVUncET/S28aLwqN5mDV2jKUR/WcJQN4FLYw9vvFw+lYEcF5rVqZy+OwBODdSAqTyy+ypYWbF45va6lQzxfKzWUbYsLOu6cnx5ZQDXnRyWrRQXjQYPS5TlAfV+H5dhp+LLWkivF9C5r3e6n7U4e3qyoWco3JWfVcT5GUR27PosU/C7DVJL8zxrpLBNQdnWQWFpryaHMf6zXrh2Cyy/OwJD4CokMtecS7Md7nozf6DqAmsYSKIA/SZs6OVy9yjZLwNGFFP5WN2G2bYSdEIzDBUjOjLWjNLrC0a+pPN6pPfp6scUoQOLZeCB41uT1BD/ykxtl948fIkHoV5Ata2CSIRo71/bPUflicErYxUYX1oCqRPxWTRr2VmP3IHPALthHcJrW1xolmsATrAIpdxAZvQQ7KPdUT4IxI+6h+8Nk08y1aW/Da0TmlcmtscoQ2O0IMdL5S9TyYdGVwEO+NxsRpAOKGjLaTA7lyCC6oBuW3X/Xuc9YtjweAZVnJrZaGNhq8qrdFGKkdHp81gT6UMYTLV8lhWq6KKy3Tuif1bdHd0ZUwj77nYQeLMbazGzP5Iuh4zNvQf/XfzZ0sqkp/k9X7pluS1+JIEFhNbowD/o4TzyQ7fB1N9w6cmrdEG7es+0gDIoZPP3on+vBdNpniUrNw96jqAVjLMUy2aUqCs9dlliFB/asj+bjkcnuQqhLwpf2d34L8YMmyWFQp5pZ0BPeCAlzmBDp8/R4v5q1YTr6PfOnMV4kvEAf9DNsZ9jNtxQdDpMC7AEADr+9kVJnjy3IS1DqFuHdU29NwSyIMpDJLfZn3IHmfFpU5yqELlm5/4OzULXQayAJNqLp5y9pw3d
 BYDgnOkr
 SIHw9rcyZXC1YyXz9izhOub8sIMoO9fuvHFREnxsOrJ5/Ks1+baW2VFqzEZakiH8KNavyYlxxkh9YIg5NMZPwGM8la9Dbzrh8Abidp5VQD+jyLHWiCyMG4lTv8OAzqeCbZ1rS9sF8tVr9u2ub804iFb9igrWavAiHMip+bGZuNMVIvLSw8mygH+HUeE1FaPnXc475o9jWg9H+Z5dSyAGoe9mNiLK8oWC+rrqQk36jOqgySqzp4OJsOrXhwec2ibne3OvbA9KJVRnqnF1pjvc/KoOHheVDTW09Flu13UtID5pb1E1HSPedQ7F3ylRjnsoVbM975CjjevK//Eo2MivwfFrjgUIRLm6Wc0XRP61fXkKHOpSM/M2uX3h1NAhWMnNr3fm2GuXYEfTwZgXmlxAbT3mMhRY0caYsLNTp0IC4dsuuHGAKnOWVPtlaqJL2eEmG4gJ+kppXtbewBLzSurONAeo/Z8GFSSn0RfYDooMGfW/1ASJgZXFnw5n4nWdO4uCe/DaPdAmhKrln8w5cRBnnZ5SuCcZA8nbODCC0qtYGMbXF3f/nEeZ+kSsC2QqbnKxwfCiih79xk4LmyUePwXDHOnXk3w4IZN0tqaariM5mv/UFqCsgefE16cXok+KRTCXW1vQCdFJJdCz+1hK4BYmqrhA0EsrMzWLr+PHNOfL5cWxi5YZqegj+meVJX9c2wl0mbDbtFeKSJJWywottP0FbDoj5ZE9n78Qj6OmTNIQtl+HI21o2tfxJkLttOpzftiteQPudVlac/XNOhwtMt2lFaKePuj9z9tI4id7akPVa0USCTySNiGHkSPT63mK5H6zS647uzmjhs+vnvCs1GnfmPTqVBYzBkEUDN5dxNFojtnOmUuqZcoeUg31B35KTHHy3eNWG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

copy_user_large_folio() copies a hugetlb folio one page at a time with
copy_mc_user_highpage(), in the order given by process_huge_page(). To
convert it to copying page ranges, introduce copy_mc_user_highpages(),
range variant similar to copy_mc_highpages().

It batches the same way, with copy_mc_can_batch() and __copy_mc_pages().
Where it can batch, copy_mc_user_highpage() uses neither the user
address nor the VMA, so one call over the whole range is equivalent.

On a machine check, the batched copy unpoisons none of the range, while
copying page by page unpoisons the pages before the poisoned one. This
is fine, as all callers of copy_user_large_folio() free the destination
folio on error.

Signed-off-by: Shivank Garg <shivankg@amd.com>
---
 include/linux/highmem.h | 44 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index 6d5f3fa320d7..b65d879d6f3f 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -551,6 +551,50 @@ static inline int copy_mc_highpages(struct page *to, struct page *from,
 	return 0;
 }
 
+/**
+ * copy_mc_user_highpages() - copy a page range to be mapped to user space,
+ *			      with machine check handling
+ * @to: first destination page
+ * @from: first source page
+ * @vaddr: user address the first destination page will be mapped at
+ * @vma: VMA the destination will be mapped in
+ * @nr_pages: number of pages
+ *
+ * Range variant of copy_mc_user_highpage(). On a machine check, the poisoned
+ * source page is queued for memory_failure().
+ *
+ * Context: Process context. May sleep.
+ * Return: 0 on success, -EHWPOISON if a machine check was handled.
+ */
+static inline int copy_mc_user_highpages(struct page *to, struct page *from,
+		unsigned long vaddr, struct vm_area_struct *vma,
+		unsigned long nr_pages)
+{
+	unsigned long i;
+
+	might_sleep();
+
+	/*
+	 * Where we can batch, copy_mc_user_highpage() does not use @vaddr,
+	 * @vma or copy_user_page() either, so a single call is equivalent.
+	 */
+	if (copy_mc_can_batch()) {
+		if (__copy_mc_pages(to, from, nr_pages))
+			return -EHWPOISON;
+		for (i = 0; i < nr_pages; i++)
+			kmsan_unpoison_memory(page_address(to + i), PAGE_SIZE);
+		return 0;
+	}
+
+	for (i = 0; i < nr_pages; i++) {
+		cond_resched();
+		if (copy_mc_user_highpage(to + i, from + i,
+					  vaddr + i * PAGE_SIZE, vma))
+			return -EHWPOISON;
+	}
+	return 0;
+}
+
 static inline void memcpy_page(struct page *dst_page, size_t dst_off,
 			       struct page *src_page, size_t src_off,
 			       size_t len)

-- 
2.53.0


