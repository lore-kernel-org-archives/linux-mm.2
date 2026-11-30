Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77BC3606A337
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PE/CvwX2
Received: by kanga.kvack.org (Postfix)
	id 61C666B05D8; Mon, 30 Nov 2026 12:27:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A7246B05DA; Mon, 30 Nov 2026 12:27:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4478E6B05D9; Mon, 30 Nov 2026 12:27:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0AA946B05D7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:27:01 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7459C40B72
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:27:01 +0000 (UTC)
X-FDA: 85492465842.27.7DD6EFC
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013066.outbound.protection.outlook.com [40.93.196.66])
	by imf26.hostedemail.com (Postfix) with ESMTP id 49B36140011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:26:58 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b="PE/CvwX2";
	spf=pass (imf26.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.196.66 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796059618;
	b=Q1us9WaRAQ80Un2zT+luIan+/gGdL+gTxg3ieFvTrIBtFF3BmJm/fw3hzH+XfHAeb155zO
	M3pOu2MG9dnHlN2IQIljfgHpdbWseAZxE7avex2YgehNa9wEEoQ7xU9x26AyWNaG60ka8h
	kL41UYdcWQdL4dw+UO9xIKJ2M9kczlI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059618;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QHhMvyiKsEU8lWFXJeZE0YTuvREgqRMhOpHp8H11tqY=;
	b=Xi4ddWBy/e9upd8Mt62CI6/T9iBD81kzvUwPdMv/tIxmAOACZKxVsH7eITjXajktyJvFCH
	B5bKCY+IEewP+y4jYHcrt3oVKMNs+2TDXCDaO0KfxkP7bXYvRFUKSA7osALYQyLSLAolN8
	t342pfo6HRkHrdiuW3pTRZ2wqtol9yI=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b="PE/CvwX2";
	spf=pass (imf26.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.196.66 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hh+Bo5wKW+XFFXGBfn96O69TsV9Bal1YSX4ymwaJ35MG42cN/gA+QW0iwdj1MJLYdEqNjp/E84fLZQHqNXvzOK9SgCQvXWj/zbtVY3wkqueUFyD3cRpakHArYEIr/B8PqDZqqgWfMbOkeQLQRK4LjXYkS0n4M9b/7E+ObHspLNVwdS54+G++ih16SOlpgvy+epGmiQDqYW0/lmk3RYAnm/Effx1Hw7LggLExbnCtw/+GCWg4TT32GamR9snGwJzaBwVvy9Fi4juZIPWsV3/tBJ12XtIiT3ZhDPwprbpVOirl92kDE6GZlchooY8Av4kTB6+Ui2RGu0n8pkGNYhBACA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QHhMvyiKsEU8lWFXJeZE0YTuvREgqRMhOpHp8H11tqY=;
 b=rODDfocGSOqg2Ous3CL31m9Q9R3hHYaXGid3Bk7dprtSlXUUsDinBZTomGtTyxl/TJhfJmmiZ6tCfkpSekOCVWr729cjRIJ9OW0XfpSNBUKPJ4k0DWoRlH1gQuioh8DLGrkCyQD1CUqizXaJ6/2XaAaDRIf7dS3eeOavmYNYRz2cDmvO57FCqPmr3I4f1JrLecHEkJC4852TYSP4ZaSMps2l94kednSElPAgeK1iEzt6ZKvuq43yqBf+MblWVcrddWxxSKGNZstTP8jQEpc6DXp0conrWz+tcegDgPZUA+RZAlcaekEzFGUlfxMED4ytuE3O9Ah9fWZP/VsEKPR1YA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux-foundation.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QHhMvyiKsEU8lWFXJeZE0YTuvREgqRMhOpHp8H11tqY=;
 b=PE/CvwX2YplQYhmhSK002bnLpjU+vbOnVGIhgeFEQyd5E1uSGP+Yq8GX4ySU4lrQ2innxwtL/O7/x8NThrQKoLGu/86GC1G0OCR/nUSygXarbzX+hNSqXD+ksDFIRDm/ZLu2VBqnxGxHBylmv1H5fXGLdm7qe+41nVeZGTOTXBs=
Received: from DS7PR03CA0261.namprd03.prod.outlook.com (2603:10b6:5:3b3::26)
 by BN7PPFDE2ACDA69.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6e6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 17:26:51 +0000
Received: from DS8PEPF000000DD.namprd05.prod.outlook.com
 (2603:10b6:5:3b3:cafe::9f) by DS7PR03CA0261.outlook.office365.com
 (2603:10b6:5:3b3::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 17:26:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS8PEPF000000DD.mail.protection.outlook.com (10.167.23.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 17:26:51 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:26:48 -0600
Received: from pankaj-M75q.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 11:26:47 -0600
From: Pankaj Gupta <pankaj.gupta@amd.com>
To: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka
	<vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
CC: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>, "Farrah
 Chen" <farrah.chen@intel.com>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>, <pankaj.gupta.linux@gmail.com>, Pankaj Gupta
	<pankaj.gupta@amd.com>
Subject: [PATCH 2/2] mm/page_alloc: do not accept memory proactively before watermarks are set
Date: Mon, 30 Nov 2026 11:26:41 -0600
Message-ID: <20261130172641.237214-3-pankaj.gupta@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130172641.237214-1-pankaj.gupta@amd.com>
References: <20261130172641.237214-1-pankaj.gupta@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DD:EE_|BN7PPFDE2ACDA69:EE_
X-MS-Office365-Filtering-Correlation-Id: cf83a0dc-bf7a-402a-1161-08df4f071ee3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|5023799004|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	5/wBjOkdtr3JmPq+tTQxm97ZI3fLjy/zvFz4eykE5XSe/6KGZjE/Pnws+7NyyJGOOqPO7HQTiWfIOatLcR7uoGEVrZg4HZdj3+cvPIvL0LlXMgn1muS0lyy4yM3CR9/2aZDHIhzqmtidH5sN/1Sf+4OsO2uFGAfK1mQn/DY0hI7VBvZHAEXPM8EBLc5IIG2oedQW2F/j92gRvhmkSBLGdEeKt/ezeaonsJcwS2kftmzmHpnTzVc6BUdhNIsNtOU9+8ozn1FZy5loQfOZ43gE410nOWyoXS0pmF3lSTTE8wa52O2Wb1wcdHa9sL8Njmgoy7Xterlxx7e8iwqfNuXOT7tRb85mLXAC7AF0zbtXBRQ5UighzMi4v+4zuKgZh6iElcK312+z0Z5ee0mFt/XbzrkbS1RQsKuD/7CKnzhd0COQsVDM+aHUxilho2dTK224PEMr/bFsr4RDYQFvInh0yNpoLD3n9jIK2X29WzLkJ7nKgMw1fRyVunJKNcn4Y2dqfeL2LQ862fVEc/G+jjnx0SfdvMV+90i6SijpXFRX3SwJLB9LH7ySgVH7IYIacq62JwXTn+t2SQo9piuT0f0Dv1fTTN7D/m6cPpaWzrPAclfImTkVL5sNLwGKQIVPnOvbTuDglqXpjlE161CdGkG8SRUCRZRaL+bsoMfhCSQpnYLqdiUZjz00nRil12iqc92+h7xA0iL9wmtvabTgc32mrw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NxJWJv8Dw0Rdo1u8Gtjov8glk6dCTx1c5y5E8DRPansZWo+i58YGRUZBWYWa+oH7+gSfecAjBMo9MrPj7Y9bfgvFqW9oOfeRfW/g69WUewkqxnJqY5euEDJtgYf7CrWrTJRbvWj+Jj4T3yS0vXc0wzJNV/wz6pzRgEgSCHHeq4FVNJ/Vwe9bmBCy0RndcsC68AbUWjMhxzlQVY21Z7XON39xXmlLBOdBdcHjWoHqD3/q7LgX9jxaPdYHFN1fY92u83rs59slvedfLHqI0sPMp4lgE76GltYp4KlcGYdAvAr09aQAXtkluCcjHC+3eGSMV8JVy+EaivhfnUsTBx2nzsuK9uli9DBOqUWUBay3YGDytMInBGsOIcEnTrbsAbPCzorx8vR/wNuU9H3JOEU0iqS8sMVMsuqV5PackWY+c4pe6dswyeOW2Kfd8pH2zL2M
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:26:51.0711
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cf83a0dc-bf7a-402a-1161-08df4f071ee3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFDE2ACDA69
X-Rspam-User:
X-Rspamd-Queue-Id: 49B36140011
X-Stat-Signature: bfn9amyqa9y6qgsajznrospz839qchgq
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059618-22711
X-HE-Meta: U2FsdGVkX18CXihi1kzbAKsBhU1CXnAGOm5SQbwNcprQE5BHhnwOrSa0eFYk9bgiPL61xub7woJACkY/kPUeKdlaWDXni7POvWe8NfEZXxUV63UcNnw7F/jQhRAI8AMoBSXEe98gaQsClPUpV878kyEnbSc9EJOufT/mwRUpCmPAYl1gegd+aMrk96Unje84/6MFy/r3KpjDkVBUfMcPtPjqwPI6llYCGd3RtKmwPkD4y9IQ3FeZgXsXbJDbGDk1kGaUaMwzm8r7cWwURl7cLMnOgxgIMNpU/OJB47bvL/DoRzj52PxCuJ8xzeeKJj1vLJsDkznq7bMpsp1E91h42AdRlVQCpqJT7M1a62V0JUPYu760lDEDxKfdlWi9oBzXkqULy5soWKLC+ci+mV8Xm5qEsJvrsilJsMmijXWSynyPtMri9WmMfVaeAMgRyeNGv9RrWekugUVCWN4bAD7SloPs0fYip85nanRXqy/VQa/YawL9O027N2Oe8YkxSXfKboFsLJCe4yeJT6Bk0mOdtyujjq5GxzPivsbAoV0nwZhMw42xYiiXY5taNj7SuBP9U+kQAjR0327C7mI77riKDJZt9F/bOFZlJ8FWaj4KWbWlIth+3QHDAJqBMaMOhVzU6memt+izyF18gT4wv2t2Va/AKb6IpILNlNne6RdMg9xwRkslxZ6r6iCMhT4rtyHS4fQlXbIFhciVzgC1769Ri+KJCmDgM0N4hkfewmxgWUf3C5J5L4iumlPEFoMp/OBFoyMemWlSZDme/zDC+kNa68DymDPOgaYS/Qts8BBlIa2TMJLEiOuis3EXhzR0l4BtZs26gzsMA/Vy2BG0E5n6cvXBNjYxNSZ5IqeR0P2yThAHRhbJTAK/mILxO43PTNoNylyQvPdW/NvHr2q8CI07wz9YQEVy/4c6FqJLYs7rM7X5qj2jzUuJyQrGMWbNZWl1WSNrOERWP753zA1b2uw
 /EW3x6xm
 Q2oTiVqARgcyWR3kcr7R2x7Cbgu3gkAxVSWtoOKk3qmJyA1S3LIexVJMVxXk7HhJ7LB8xuEpzZ+rTdVWfiST/MGNx9n5w6i9PiAHvyp23QkPpNdI0kuN1d9mr3ttUy7HY60VOiQGk5E//+tV4+NdHIh5bTRFFrpsf18e+/r1woVkJvdoqrqLL4/BOoftR/uEbYWLma4WTVC0sfUxeDCbmxBQzP7AdC0NHI39cYFhp5AS7QWWVXKTJJL9BPj1w6TUftNnUfHTP1YmTAHSVfUG7r+OiVcQyjI2hFtCPBo5NrU5x9lBd6l2j00gDuWVNNiHBULUUx8Q33HxU1EmNWyiKvlNgSPzNFCq2spvX+wLLRyWBJiQkU9GoZp7lQO5teROXdOM9o3I7P5WJwT6lfr7s1ESVA0twANi3veSrxWe2+yk+T8Ihpe88VEf0hMXCxmSHzeV6tmIIcot11OHb8JPkIuJaWaxV5wXKD+akwDxX5k5H2NZMkMPq2s7TFnJkhlAs7+ldGTB998euDF5XjYSic1ETGjVLgO5tkOt1HCL9wJfAmdXguOObY4rieC6hqATYzbMvWNkwp+Op3DhvSpld4wmFez0VsFA5SQYNIxRLBgYfWtmunY360FJIksHU6Alrga9n2Xqzo2GXULyP0uY9biCFCup24SfSe+n1AZNWohXH1GJXy6zDon6iabc47ZFo7PKqoQuOD07ZTJG3Sj0ZeSYFyD9SbGH8s9OrQ3DN5M+FRtvlGItW+A5QjjiY5FvzEcc2H8AYv0F5q6lFFMCJ8eRLS2IyA1xPRnYCHTSIMAonzmk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Zone watermarks are set in init_per_zone_wmark_min(), a postcore
initcall. Until then promo_wmark_pages() is 0, and
accept_memory_to_wmark() accepts one MAX_PAGE_ORDER page on every call
to ensure progress.

get_page_from_freelist() and alloc_pages_bulk() call it for every zone
before they try to allocate, so every early page allocation accepts
4 MiB, needed or not. This defeats lazy acceptance.

Make accept_memory_to_wmark() do nothing while the watermarks are 0 and
move the "accept one MAX_PAGE_ORDER page" fallback to a new helper,
accept_memory_for_alloc(), which is called where the watermark check or
the allocation has failed.

SEV-SNP guest with 19 GiB of memory, memory left unaccepted after boot,
before and after this change:

             before      after
  4 vCPUs    3.1 GiB     14.7 GiB
 64 vCPUs    2.8 GiB     13.9 GiB

This also reduces the boot time of the guest.

Fixes: 800f1059c99e ("mm/page_alloc: fix memory accept before watermarks gets initialized")
Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
---
 mm/page_alloc.c | 43 ++++++++++++++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index adba323ba894..0ca638c0da46 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -301,6 +301,8 @@ static unsigned long alloc_stall_warn_jiffies = INITIAL_JIFFIES;
 static bool page_contains_unaccepted(struct page *page, unsigned int order);
 static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
 				   int alloc_flags);
+static bool accept_memory_for_alloc(struct zone *zone, unsigned int order,
+				    int alloc_flags);
 static bool __free_unaccepted(struct page *page);
 
 int page_group_by_mobility_disabled __read_mostly;
@@ -3927,7 +3929,7 @@ get_page_from_freelist(gfp_t gfp_mask, unsigned int order, int alloc_flags,
 		if (!zone_watermark_fast(zone, order, mark,
 				       ac->highest_zoneidx, alloc_flags,
 				       gfp_mask)) {
-			if (accept_memory_to_wmark(zone, order, alloc_flags))
+			if (accept_memory_for_alloc(zone, order, alloc_flags))
 				goto try_this_zone;
 
 			/*
@@ -3964,7 +3966,7 @@ get_page_from_freelist(gfp_t gfp_mask, unsigned int order, int alloc_flags,
 
 			return page;
 		} else {
-			if (accept_memory_to_wmark(zone, order, alloc_flags))
+			if (accept_memory_for_alloc(zone, order, alloc_flags))
 				goto try_this_zone;
 
 			/* Try again if zone has deferred pages */
@@ -5295,7 +5297,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 			break;
 		}
 
-		if (accept_memory_to_wmark(zone, 0, alloc_flags))
+		if (accept_memory_for_alloc(zone, 0, alloc_flags))
 			goto retry_this_zone;
 
 		/* Try again if zone has deferred pages */
@@ -8052,13 +8054,8 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
 
 	wmark = promo_wmark_pages(zone);
 
-	/*
-	 * Watermarks have not been initialized yet.
-	 *
-	 * Accepting one MAX_PAGE_ORDER page to ensure progress.
-	 */
 	if (!wmark)
-		return try_to_accept_memory_one(zone);
+		return false;
 
 	/* How much to accept to get to promo watermark? */
 	to_accept = wmark -
@@ -8076,6 +8073,28 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
 	return ret;
 }
 
+/*
+ * Accept memory after the watermark check or the allocation itself has failed
+ * for @zone.
+ *
+ * Returns true if memory was accepted and the allocation should be retried.
+ */
+static bool accept_memory_for_alloc(struct zone *zone, unsigned int order,
+				    int alloc_flags)
+{
+	if (list_empty(&zone->unaccepted_pages))
+		return false;
+
+	/* Bailout, since try_to_accept_memory_one() needs to take a lock */
+	if (alloc_flags & ALLOC_NOLOCK)
+		return false;
+
+	if (!promo_wmark_pages(zone))
+		return try_to_accept_memory_one(zone);
+
+	return accept_memory_to_wmark(zone, order, alloc_flags);
+}
+
 static bool __free_unaccepted(struct page *page)
 {
 	struct zone *zone = page_zone(page);
@@ -8107,6 +8126,12 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
 	return false;
 }
 
+static bool accept_memory_for_alloc(struct zone *zone, unsigned int order,
+				    int alloc_flags)
+{
+	return false;
+}
+
 static bool __free_unaccepted(struct page *page)
 {
 	BUILD_BUG();
-- 
2.34.1


