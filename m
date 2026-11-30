Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EDFF606A333
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bl4ivkcz
Received: by kanga.kvack.org (Postfix)
	id 50C556B05B6; Mon, 30 Nov 2026 12:26:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BBBB6B05B8; Mon, 30 Nov 2026 12:26:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 385CD6B05D7; Mon, 30 Nov 2026 12:26:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BB73C6B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:26:57 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3A91480B34
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:26:57 +0000 (UTC)
X-FDA: 85492465674.22.741EE3D
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010038.outbound.protection.outlook.com [52.101.61.38])
	by imf17.hostedemail.com (Postfix) with ESMTP id 1F4A14000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:26:53 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=bl4ivkcz;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf17.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.61.38 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796059614;
	b=BtS0C/KMrMSdHPiJCukSEcEPFamh8SLlD3yuhRX9DF+6OQ63uRTuTI4Qh9VTayZoS4UV4p
	BwJ9RCGFUz3yKwl1KZoN/sscwwonvtQbP1iXfIC3GPaveuSWQ2CB2NAjYOoJmrsSTsy7v1
	BivdSfpQVDHZS2aF4U+pid2tRxLQdKo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059614;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=sCUDMF9OomAMh+B2vL0wL2OxtoC0huRsL01rzU5O1QU=;
	b=50xN895Ae6CRQeFopnaK8vI9LUJJaPVp2GzvUZ8cObJEwHL6e1TxL7JGkPedf38cjubXE7
	4ZB+N5N6O2FZrovZpLLWgvaf09BR8HYDYVZHO26RFUVi5rxEqPue34ckgL79zgeUgpu3o/
	se0AKUxOby2YJHIgt18Xc8CnVXVG2Nc=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=bl4ivkcz;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf17.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.61.38 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zm+CozuqD58lkNChqzCbB19wifzSUe9vPyGKMXSCLTn9tkRxEoMXWYFHtiNROGzp3heA/fIWoZP/+wPfKs8Zo156rYxIv7UOWCxhvexvMoVNv7etkfc20Eg+QB1yP0pEFKCyFArmtKLZmpdA+TEFIms9axfirKarwuYj4nV0/MzXku8NDFoqrSuJRYTf6AMrPlZx5an0RYOpkp574aqM1cihkUFD6Wqd81X5djrIJmfYKQffR7sBfyAEw/zBcmcWJ2L0YvyYZDqV6NJtz5ubAB+V/916VYDaEhuYK7pWU75zPcILCfCFpY0d2/GKdOgBYLMhhve7Zb6JYr9dmw/d6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sCUDMF9OomAMh+B2vL0wL2OxtoC0huRsL01rzU5O1QU=;
 b=UShQwvWAUMylGybS2ytHT9xFQW1p8n4vMJu+WwK/ZML0LocC8o7Me78seXRKtqL9ik6ZFOwH7PR2BO7R2BKF5U9RAKb51ZWi6gcJ/K30K/vfN6Pxu0Me9hLuufHkTKhzP61fg91r7ZhHAlFulHpVnJBspOt3nnkro+gU4aJI8/7C3M0TrCMc+Bvh9JBE2HCCtbGYh7FroRCBky4ucgReuBpQPYp1iPxPuzeNEoLgtnQnwF6gizE/cI3VdJzmtEyF9XX5DoWLedwJ1o0zYUMOiTlket+z+5EROtsLwDijZuaHAOyC2LWb28jtILRb0QvxRx86P0EnqfFzTP2C14/z+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux-foundation.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sCUDMF9OomAMh+B2vL0wL2OxtoC0huRsL01rzU5O1QU=;
 b=bl4ivkczy2ti524RUW2vc/8bB+XaoB2Ha+HFzG5Y5GQIo4iKeQq8QYNwb6xt7oQYxRyfnZcnCV4LjO0Vf3r048/T1tuhrclRoLnKkZg67/0x1SE7zZj4JT0h68Z+luyi/2joi92S3ocwvfOmSWgE4cI69EpiqhjI/VQ9XXsIY6Q=
Received: from DS7PR03CA0268.namprd03.prod.outlook.com (2603:10b6:5:3b3::33)
 by SN7PR12MB7131.namprd12.prod.outlook.com (2603:10b6:806:2a3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Mon, 30 Nov
 2026 17:26:47 +0000
Received: from DS8PEPF000000DD.namprd05.prod.outlook.com
 (2603:10b6:5:3b3:cafe::42) by DS7PR03CA0268.outlook.office365.com
 (2603:10b6:5:3b3::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 17:26:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS8PEPF000000DD.mail.protection.outlook.com (10.167.23.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 17:26:47 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:26:46 -0600
Received: from pankaj-M75q.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 11:26:46 -0600
From: Pankaj Gupta <pankaj.gupta@amd.com>
To: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka
	<vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
CC: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>, "Farrah
 Chen" <farrah.chen@intel.com>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>, <pankaj.gupta.linux@gmail.com>, Pankaj Gupta
	<pankaj.gupta@amd.com>
Subject: [PATCH 0/2] mm/page_alloc: fix lazy memory acceptance before watermarks are set
Date: Mon, 30 Nov 2026 11:26:39 -0600
Message-ID: <20261130172641.237214-1-pankaj.gupta@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DD:EE_|SN7PR12MB7131:EE_
X-MS-Office365-Filtering-Correlation-Id: 02f28484-44a8-431e-6dec-08df4f071c94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|10067099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|18002099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	+i3VQvn1OOK4BXqIkjy50qKgPU+MYq7jekrEMOfwWhp3bIUmYRvIO9AACh+mbCfr0qegakuQxnf93ZJYsUHxVOYZiU1BuNd8Z+T1vWffkNFBAk59bJrZlqOvKE+zyz/Ygfhaa62bS+73Nn4kZL2jS9C433O2giiCRk/PaNLhnV0pYFilOdbpPnaFyETB77npNQGzQUNxG/hqFDnSk7W5YyOSLz+dujfYSo/BOme64FhWmR/elEft7PYSyBCdELIfL5LP7WGHvfHcSj1t8tNFA68IPCYreLZGt3NIwDsEFkMKqsuci41B8IstNW3LsotOFYHFDlt+2EztkCadxohWtg6LQGEQeTaVz7Cyf2d0TQXCSM4/VM6XK6yfU0Sub7lbSBw/W/ENcjCUVJ+X+TYwHOgZHAim0qfTlMOhBStDwffYvn9IoNkYo6VP5Y5pDmjfYDsbA3RcZm3VMfTtosVug/7WbgSD5jd6+zldllV2TwszVH+fIAtwUJseR87itPVK/JNKZwpo498uh4Jz1Mlz7OC76NNse3qKGULz96vRVMEMpcdVCgj1g63EF1wcnyrwH4gyyz6750Ho4ztB4ZbfP0L7ZgdKBYs1H6WgjIxv8wKpeaOAUjhHL2jm1qoy2UPCxmRnttlSP8ZNkviVEZknEnrsnXs5aiHwkUxnudecGmaPX1ru7VJng/7bhxyOusjmLetbdIXZWdpJITom8zR6+w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(10067099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(18002099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4prKufupPwqHRqFLT95nY3l0QJ8dSnLK9vcdBohln0rR29aHdHC2tJO0uGS45sflePlf1yOTGnCXmrJLvwbj63xIxCKtqfz8/NwGVxjkeeQOTjTMCLw/DM9mx9hlkv2PWAu8ZLvVIdTlKXMJhg5TqQv5HJnGa7QWT718y1JI0b+C3om7kVvakKiyZyAM8bRZPNft3doDIF0GU2uqJCwEwEanke8U2WjYuJudiEcOdJ/wcH+q3yG1I30tcZObDJbRVfweqJAxn4+PFHBL6txDPWtvBGAGXlWtFyfhW6W3qpHhw/Py0E2xDxm/SO2bmZgFAUrCv2N3LclocGsoy/DYM19lcXEg8HkeQWICSdjdgQbNJ2aOq5nLrjGmJeXdJGTEwsG3GE4QQ4llQwImIvX5AXdst8QP1O91KA2I55X/Sb7wXS8QS9Ym74F4xpSiwika
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:26:47.2001
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02f28484-44a8-431e-6dec-08df4f071c94
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7131
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1F4A14000B
X-Rspam-User:
X-Stat-Signature: sj7qmwadukxzgr6p5fg9184rzap1qa9x
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059613-249686
X-HE-Meta: U2FsdGVkX19/LKyvHEMXe2aQfLnVjmGOC+k4J/KaXLvuNcHdQOhCeNK0W/b1pGWVVElYIjJlzj9ZWwkayC+b5c7Zipq0KIoTr4oz5sQ+pzWi7o+D5QagnYp9BVz0SMSsCVyEMxTJMdPxFvbEGk7Z6KEtchMJHfTJ2t3cd/s9P69NncftZC+aGanFAPJI9j5aLIQmZryPmr9X5710oPciyM6GaegW5KquiWbWoxZpq0I0Osu5q46uqZZXKmLXwcGy73ufRWRhEpRErvWXMgb4ATp51ohPwDPAVGmOGa+3g+M4sc0kv8KsAYpZ7KUJzct+HyJAyNLXDEZidGqClggGPyrVFPwjNAAtVEaPmfQ2ni3yBFKJLxENRNMbmDQtop5YUg4kr5A9POyMi4C5CINqv5PloHB0ul4dK9a+0MBHRvuw+02nFFHwVSSte/vaIdg1uZIhAnvu0AOQMpNv8AF1Ih8s5EALAo/YiteUx+0D1zXvazvCfE+90Jcy0J5bSUL0bXor980dirjOfux4O5UVO2uzAll6qEZaVnwvEGAW8TevTZxseFyGcMaezeGofBvVpX7bU7Vmp7vaSW+GT8u6QkFG4lPx7TgMhbf/6ji7aMGuMhcs+IQoSIVLvGJfDfxEa/G+VhkwDFXcu141/5zm6dxlDZ0r3wDy5VLlkwcCQdqyKufGHC/Ok63d8sy7+DA/nXeH+H3ryD/c6pDlFlyYzBi1OGzV93+vZSf03vFBj2fC4ZUG34Oog1OFH08p0wc/AKXWitLogsCixMP+hgrTYo/FLexom/mBwg/AuKjaEH0dC0N+OSsalwxvq2Aa86/2AoUuOH00zbZ0pF7B48LEwXe1LOeuuRXzE9JppeAxUQ/hj20zsZ4T7TRO1/33vFjgwVkDKjx8F/KirzX0DhGEmEs4rwdZiH9SrurYuPMtdHP240MvrGarC+hgrW7jdvG5Dygw7Bs0rBW9+j+Nm+e
 iUmd1yjv
 6VZeDZZ9c+MM2TE9e/cA7AaHCY0MXAa6KjeVE3uP1tidOH9I+9XblzyZVDGDNz4G4u47egB6clhFgrjBHX5o58kolbUY9fpobQzGeB2/HgB3LbDfT23KZlLqP2f8QuQ8ef4zganI5WvbvxofZmTfrOWxMeSZtdEIenEBoyNjhZRZhRUDFjnoDlDnjDzjMj/fr+11vxuG4ht8iUST7+DtU124J5oOh6CzQj4dPKhW98NV7G3wbI3gujndjVy+i2gaLZY1te0fdd6HxomeKIw7/EgTHVyxdbRPILpfjlU7igmic4Ey9EvdbvC4Egse7vLqhnr7KOhHVODC4/Rp4hGGjQ9+8njWihmKCSCGqYqiNkppBYVgC7/jKZhQvYATKqpmJOfbnzbNVsgzYooV6B6cVQPc/eCqrUcPwWx2phTSUe6MMSTKKyA1WqF4anED3EHsvP2uMo1Yf2pznuLH6BbI8tq0mYmgYm6qlUi+DGPmuka5vcZj8DQBKKZYfLQlncQAi5QmJDNhaGJ4v1ev4PrV0IFD303/GZxh20lbVgFxbKBYqtq7tu2S2ONldu1yruLKpGYk6A9C2Ssbdvs2/CqB1RG7xaOvr69UQJzUwipAskR2D9orX1tEBy7hKTgqX/MXY5eMW5BpSVeVCY8Cr2R8PQNcoHekaG4EYAQDc94O14YGzZ2+G3UgFt+ESSlxYDHNhU7hHHnwgkO70GQwILtbQIY1Dzuhey5ojxxX7ibvN4xjBtLY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lazy memory acceptance should accept memory only when it is needed.
Since commit 800f1059c99e ("mm/page_alloc: fix memory accept before
watermarks gets initialized"), one MAX_PAGE_ORDER page is accepted on
every page allocation until the zone watermarks are set. On a 19 GiB
SEV-SNP guest this accepts about ~14 GiB during boot and hence reduce the
boot time.

Patch 1 renames cond_accept_memory() to accept_memory_to_wmark().

Patch 2 accepts memory before the watermarks are set only when an
allocation cannot be satisfied.

SEV-SNP guest with 19 GiB of memory, memory left unaccepted after boot,
before and after this change:

             before      after
  4 vCPUs    3.1 GiB     14.7 GiB
 64 vCPUs    2.8 GiB     13.9 GiB

This also reduces the boot time of the guest.

Pankaj Gupta (2):
  mm/page_alloc: rename cond_accept_memory() to accept_memory_to_wmark()
  mm/page_alloc: do not accept memory proactively before watermarks are
    set

 mm/page_alloc.c | 59 +++++++++++++++++++++++++++++++++++--------------
 1 file changed, 42 insertions(+), 17 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.34.1


