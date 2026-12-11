Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5104606A6A8
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A7EzlK/V
Received: by kanga.kvack.org (Postfix)
	id 530D66B0708; Fri, 11 Dec 2026 08:17:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 509C06B070A; Fri, 11 Dec 2026 08:17:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F6CD6B070B; Fri, 11 Dec 2026 08:17:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F24F36B0708
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:17:02 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7D7BA1409C5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:17:02 +0000 (UTC)
X-FDA: 85531752684.02.03A11F9
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013032.outbound.protection.outlook.com [40.107.201.32])
	by imf31.hostedemail.com (Postfix) with ESMTP id 680C220009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:16:59 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b="A7EzlK/V";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf31.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.107.201.32 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796995019;
	b=HL7VM6ozge5Ljamr8PJg9M+q98MyV2uxwB5Aycw+kQ116MnV3DXV3Zpg72gmZ02Xbfndic
	ywj/5Ae/jDMl6AOyRbtvaWELv4zbr13HNHdQczBpnpH3Ycu8kDsEFujbFDguDnTtB5hJSr
	ti2bL/l9/FpIHT3esot9PNm+IEz6Smo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796995019;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0SruwUIo9TfAwGG8C3ASIvGdvB2aJgNc8jUwz+VNhdg=;
	b=IUfKBgqDaUXm8JKFZVvqpeJbFL20QuEC6fqKMcWyNsiVxKOXLPvX81jv5xsfrQu/gdBY+f
	QFUw/MzaN9r+AuNPQzxzJ+rU7jOR2ukn7J3gNDV47vASPNWbylP9nvuxSaip3YndfFayr7
	E9GXEYz+ajYHIUskhOI/KHRlLaa2w/c=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b="A7EzlK/V";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf31.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.107.201.32 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yRAIM19W9cpdOj3RgNEvPzVBQJEKi3dd7Sw1qYUw+JDpOcwlm6QULDcSxJCpKR6qQKotbDiirtN9eI9GzrwCkiUFEz9zEbNwZggNZnFLgbZRApnmhSyl3qtjnT33DM4/Ric1EXCClwKtplSvM9OsVZyODrgYd+QWsFnG1VIFvPYkuQdBGxiuf6AABbrYnmJVVs4+7uJ/eS6QnhZqCIWuLzcPKCh1tAPFVwCVaK/LLnXxO455wwENuNeQxjmWgzB1WHRMLg80irlbEHpClJLrJRXbNccCnmQmXkOzF+zHeJjQgGBOPuaJKh1CBXcgpzMoF8JhRSkQ7g9XrK+z8q9J4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0SruwUIo9TfAwGG8C3ASIvGdvB2aJgNc8jUwz+VNhdg=;
 b=fb6CX8ymbqWMiakIyDoADlln4MM6SzOXDMEAmE7thuB07GJpDwRKSYj9l/96Dp5i0tHRPejAZUU9Ajr74wznXquSWOMdqGZ0S8QOUCBOuLCm1oocqiyc7N1oz6XFOUV4lSa1CnMB9kCqtLv2FKZIXPdfRfGxUfB662T0XSq+Vka++9UM/pmUQtF282bV5kK3Pt+NznrscRDLl7XBBCoQ5Rf/aLBo5jFbM1XokbNPGMVLOXLfbkMH+eUcJQ3EfBBJp7E2HjB02zS5c0ijBCJr5hnJ3q6n9TYF9y768GKDdLxJhEfbAD2IByVGm8jUgRqQCqLgivcB9fuAluW9RpuOVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux-foundation.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0SruwUIo9TfAwGG8C3ASIvGdvB2aJgNc8jUwz+VNhdg=;
 b=A7EzlK/VbOWsz4QDRqJliTElKiOFVgG0fhBFXoddk45wdcT1b7ykEfId7fInKdKyLvTEZka888ZXfBDPs7CH2392j0bqSih6hTMkbtNjHrBKcTJPNQVIbgZ8qFRCCjo9IlXgZUUmeqK4/A/+pDGKHIsEF4vCN1lBJKdzNalF88s=
Received: from CH0PR03CA0234.namprd03.prod.outlook.com (2603:10b6:610:e7::29)
 by PH9PR12MB677494.namprd12.prod.outlook.com (2603:10b6:510:412::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 13:16:53 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:e7:cafe::5d) by CH0PR03CA0234.outlook.office365.com
 (2603:10b6:610:e7::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:16:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:16:52 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:16:51 -0600
Received: from pankaj-M75q.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 07:16:50 -0600
From: Pankaj Gupta <pankaj.gupta@amd.com>
To: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka
	<vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
CC: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>, "Farrah
 Chen" <farrah.chen@intel.com>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>, <pankaj.gupta.linux@gmail.com>, Pankaj Gupta
	<pankaj.gupta@amd.com>
Subject: [PATCH v2 2/2] mm/page_alloc: do not accept memory proactively before watermarks are set
Date: Fri, 11 Dec 2026 07:16:48 -0600
Message-ID: <20261211131648.280549-3-pankaj.gupta@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211131648.280549-1-pankaj.gupta@amd.com>
References: <20261211131648.280549-1-pankaj.gupta@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|PH9PR12MB677494:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f3cb1d1-7b45-4f98-3834-08df578905c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|23010399003|376014|7416014|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	qaYwEQs9+dhIIEwlsS9inCA0yQMhJ3m1y9wParDM44iqh1tgGSzjr7FTz98vzmH/YgSoRjbUz48pqyPMSIJETdbHEeslS+zvZ7Ngs2ucqgviy2gBlpHH0Y5FMla8YAP4rZ5RWVL4yPI62S28C1ZoIRVDSOLlM7mleP1LJ0EHJUaaicz3YT1qoLD9jeYXtDc3zV30fpA2CJxZpKeZ7soBcfkMCmNl4vs2xZhYa4I1FWQ08hekYOFJLRcYLCVq8JatWQBrNkweryQynXDDZGrQXO0F9z/HaN95Ty8ZFXEyKm7YtAQO3hzIgNDXEE7oD+eJx1ceZ+E2XnVUwtT6OWJjdypvlN4UoJFAi56nWLGTVWSSlyS7m2ZXrIkkOiAs5HIdle1GgyDwGVSLUuLZXy4RhEYcXSQSEgIeTw2rfghEHg1XOM2MmyE+Sgu85o0sEJ0AXV2Qd2/LQvXkOB8FfZTYlL35IQKlwZ459KZ8qd94SZkkll3HJjUy6uP+Crro1xWZk9jAi4MizGn5rcEDUIIWgi6fAVRv++ZfOwlzC5sRMadkAy+NSyRpCE5e/+B/DhIRCrEz37h8anGcM76z2z0G+mHklNsy+npE/LE+Umjz75Gg/OwDIgUc9x/YJcks1Yz95AYVCxgVjfjvfZvxiLJupDgWlflwPNC3LU57wt9Tu1oW2D/ZMquO6Fj/qEFRY/Eyu2DhfifAyAgwPwQnlltDwg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(23010399003)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5E5GFjLkCFuvLN5FtVznAhHeudODSfNZEPVgDUbUtp9AAMrzA0iQqmS+sCDTQIi9q6I8aP6F+Ti4EeU+Jgf2VBmht3iMOuqhL8xF7vkKlsV0+xK4HCgX/HFqiOP7ltpa6eAeszy0EpnxSwik/OLlAI44N31+577vT93Ks3HO1m6sg80ODcWHH39e4Rpgy4zmm8EnBHLuPvHvTnOsEx/yUWwupVIZC+TJYnvynHl1wqntoIKL9tpWor+f6cH8XOxPxErgENKTuH1OS0JJdbV+pc1bWKN2LASjESRp+Xna7ElotJenYitRwcYW3nl5QIYhfEqQf07ado2GCY1K6xvEEN7t8jaNsFeakjMnZtmaBkcKMnjpIK8k7Xl0W2NVeLCCAK7gtgnBzpoyCPcHWlWNXXmK/R9aegJIyXPTy1Z52CZqGDfCg9sWtKny+qHzBTDB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:16:52.8589
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f3cb1d1-7b45-4f98-3834-08df578905c8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR12MB677494
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 680C220009
X-Rspam-User:
X-Stat-Signature: biujuizjy51fg8b7epyoycy47bmhggqn
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796995019-266234
X-HE-Meta: U2FsdGVkX1/3DY3PxHfufBsr32iuxgK+hkqlh8742/dU5CDkUv2nNYSQP/9bockQOsCPoNFox7MRu6pXPmpZDI7NZT1E7x6z2IpaCXuBFPViErHnrUuFMsU3dn6lD0AIQwq/M9CMY17Iqmrj0bjT5bs9nKTF8pIE/2b9Y6zu6UWWOYxUFPk2ZdZhu51N3qXWjWskbLtbSNdVeIvOkEBMZhR3mjSnlBvlrvGkBjeNE+hQGctVPzjnKydsa3Issl4cgVlWZx8reN/t+CZlTp4mXzf2vMiQJCbmoCgm9M87dMPFAqEzQUbJL5ygdID+fbmV7oZ3926sHo2qQF2gtjRpgR5fdCqqKoUoTKwVwW19RNsLE8/5xpzH/QtvHtvISfzJAV+ExQbk81ECLeIK9tQxG3fFii+jP5qIT3mWIaBOUW1Q1p1zbkGo3W6u8sjCDMDBAufw/Oy4Nlmg5V2DvyaXlW4InSlSSrqUj8fZW7vlEbEJsDvees9XjdeBZnuANQCmgH8VQJTJm6mimgjJKDp/a6raHCekaeGY8qMaMQxcgvF1Kl6TR4I7BoCwDLHy/1gczGI8yFc+KKFXiXors7aPSIyC0e40tR/l8p3KO4B96IcWik4ThN1TPueyKSiAMPW7NIC1xAs6y3OAQguHlNiflcjUY0hzjAkDieWG9nkSAt/TM8REIcAxX24LfU+TJTtMW8FqoACldjz/3k51Ga0lcKLGWBAY3uOmn4HTNpOsK6z7xaLJQYOQZOsifndhYZwypW0tZ/OiGM61Z1bwcEyQ0a97ZpAGb0rkAAtQngkWXrgzoJ322JCLglpec2pAzDvzQ9GT8c2LmB5L15CatK2Be3DDC6fqtg7cHHCcXIYsxDCOebCLeMwVzB6lo/sDB1MKbu/TeDNx0tC4clSA8W7Qy6zw5hrieacj+1RLD4EaVDyCGyzSmFutkNkFg4gX5N3qkz9+Rqa1jx0nLDutVGA
 Jr3jZRFW
 3dq2RJQxFutiSxmr5+XxqQ9jKCnutnJxcamKF5AY2jNwFUDov/FNZVKNxhiNokOvhF8Sd4xr5Wf3S2tDvNbTbdcQGoynrzlybNeXUWUb3RcPVQPoOktWtSgSftOCCUTkB2/yFXvt4F0uJ7H+TyIGtnuds6BiSfBqNiaX29LIXlCFVqwzzCPAzWe5wwn/w693YyAxo+e58QXg2EGBTHOtqzfK3oV8HOEdwEWiUkpKkCtx4toP1zjnl5skjbdd7qAvRrPYl9Pr07YXvL7tguHSZOiBG6VqHCcBfFTU866GqtaLo/ZfFUP6DcCZ8BGkBVuE9QEannLnxvsV40KEQ+okV759EpnGLtU0c98030PJPIozmWH7NiWQhd/JVrQOvkyLWFQiwMBn5OOV+FDdL0s1YJUZZWD8FQbJi1raBU7g57bkH/NhnkNwvEJq2mPRauvHUV3SUJ8XnYAowNm/CxWZCOZuQOTNegYR492kGAGJ/Rvxja5X3ZM1PVlr2nCWGClUUdisioY2M/v9u8Atrgovku5AdksM16v+n/tCHAqqaWLvY2c3r28PuJ7rolWw4+k/14S4YF4CIsRfY5w+fHnts9Pw2ag4WQYe9tbA0z/QlwlNOl0790GppdP6Q0tJ64ltSK77BYzQxAzlg/6avaWgolvfnZ5JGfCRfOH3e9F9Hgi0D2bY5hHcbJ2qaGOaj3iJIVJs6e5EgnnT6gHfC/cLvOQ9JvwUf4NX2ZtAduY1UqTx0DBNJNtgdG0rIl8t4g5qIcKHy1qCSBEN7DOvbiglaKesoCXBWvGf7pm4GpHgk+QgC/VI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Zone watermarks are set in init_per_zone_wmark_min(), a postcore
initcall. Until then accept_memory_to_wmark() accepts one
MAX_PAGE_ORDER page (4 MiB) on every call, and it is called before
every page allocation. So early page allocations accept memory that is
not needed, which defeats lazy acceptance.

Make accept_memory_to_wmark() do nothing while the watermarks are 0.
Add accept_memory_for_alloc(), which accepts one MAX_PAGE_ORDER page in
that case, and call it only where an allocation cannot be satisfied.

alloc_pages_bulk() no longer accepts memory and retries after a failed
watermark check while the watermarks are 0. Accepting memory does not
change NR_FREE_PAGES, so the retry could not succeed.

Memory accepted before the watermarks are set, SEV-SNP guest with
19 GiB of memory, before and after this change:

                                      4 possible CPUs    255 possible CPUs
                                      before   after     before    after
  CONFIG_DEFERRED_STRUCT_PAGE_INIT=n  3.0 GiB  20 MiB    13.6 GiB  48 MiB
  CONFIG_DEFERRED_STRUCT_PAGE_INIT=y  1.0 GiB  16 MiB    2.3 GiB   44 MiB

Fixes: 800f1059c99e ("mm/page_alloc: fix memory accept before watermarks gets initialized")
Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
---
 mm/page_alloc.c | 48 ++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index adba323ba894..524c5c27bc22 100644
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
@@ -3927,7 +3929,7 @@ check_alloc_wmark:
 		if (!zone_watermark_fast(zone, order, mark,
 				       ac->highest_zoneidx, alloc_flags,
 				       gfp_mask)) {
-			if (accept_memory_to_wmark(zone, order, alloc_flags))
+			if (accept_memory_for_alloc(zone, order, alloc_flags))
 				goto try_this_zone;
 
 			/*
@@ -3964,7 +3966,7 @@ try_this_zone:
 
 			return page;
 		} else {
-			if (accept_memory_to_wmark(zone, order, alloc_flags))
+			if (accept_memory_for_alloc(zone, order, alloc_flags))
 				goto try_this_zone;
 
 			/* Try again if zone has deferred pages */
@@ -5316,6 +5318,7 @@ retry_this_zone:
 	if (unlikely(check_retry_zonelist(zonelist_iter_cookie)))
 		goto failed;
 
+retry_pcp:
 	/* spin_trylock may fail due to a parallel drain or IRQ reentrancy. */
 	pcp = pcp_spin_trylock(zone->per_cpu_pageset);
 	if (!pcp)
@@ -5337,6 +5340,12 @@ retry_this_zone:
 			/* Try and allocate at least one page */
 			if (!nr_account) {
 				pcp_spin_unlock(pcp);
+				/*
+				 * Unaccepted memory counts as free in the
+				 * watermark check, but cannot be allocated.
+				 */
+				if (accept_memory_for_alloc(zone, 0, alloc_flags))
+					goto retry_pcp;
 				goto failed;
 			}
 			break;
@@ -8052,13 +8061,8 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
 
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
@@ -8076,6 +8080,28 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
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
@@ -8107,6 +8133,12 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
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


