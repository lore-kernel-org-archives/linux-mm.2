Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C966606A337
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=41XSomHA
Received: by kanga.kvack.org (Postfix)
	id 43D1C6B05B2; Wed, 16 Dec 2026 10:37:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3EDAF6B05B3; Wed, 16 Dec 2026 10:37:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DBDF6B05B4; Wed, 16 Dec 2026 10:37:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B98F56B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:37:02 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5F02140A4E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:37:02 +0000 (UTC)
X-FDA: 85550249484.10.6A3601D
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013013.outbound.protection.outlook.com [40.93.201.13])
	by imf02.hostedemail.com (Postfix) with ESMTP id 161D48000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:36:58 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=41XSomHA;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf02.hostedemail.com: domain of bharata@amd.com designates 40.93.201.13 as permitted sender) smtp.mailfrom=bharata@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797435419;
	b=vhqWIAcQDqEd1by+U+GjZS2pV1X5KnrgwpAuG3Ny/JkGutnCWMusdOVGoi/ckWPWLJYq+G
	sqc6lKVnSCPn/IK5a8Qai5Mjmf/Yheu/5ToQVttdL0iajNNLYHaJ79+cW5JA43OhkljcOZ
	/iC0WJPpIj/tSysjsBWemPD6/Mpj9o4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797435419;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ccudUrwgso6RoqQZSPvUsdOeCb52691jq3MjMmcp9hg=;
	b=aFvpTVHW/f2K29zmn+KV8T5/rkPXDvQEPOGrfcIWAUh2xrXvBQo+syOttmauwpsQ/aeNyx
	A9HpKNEmgPlz4nPAHVR8Y5wdK1h3gQhGTtn/+RQwjRwI3NTkSUTEtPkloecbdJ/O9CM8zA
	WFj0XkKVJcwW+/Bg+6RK4dYHQfkFbzQ=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=41XSomHA;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf02.hostedemail.com: domain of bharata@amd.com designates 40.93.201.13 as permitted sender) smtp.mailfrom=bharata@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T5825KYL78jRkRpCSQpR06WLA8zs5ScGIOXe0x1TWmmsUll0vUP8Ig7ytwMLJFnhUKUaiSW9/00N4zLE+8CKclWDYjlD+5EM4USlYXwTw2AGmk9V81CwRQlic5LIyd/Xy4RfFgGG0m7KcOpK8C9GnFcK6rafYtQv5pm2r3VxXLmndeVtKEIhnHMXTvSRA46XvgxL+sMLR40ymjJFvFT2yocRRL/CvtivKZCrJeTo1yjqBBS7u9FAkUnjX4GvHWzDeJE0MK4CJyQzOaAMwRodO5lrzoDghZzpXn2TkHEQSrKo07YaxbKN+k7uh7ptHgx4dEWexlcPKV4ksLMdKXzMhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ccudUrwgso6RoqQZSPvUsdOeCb52691jq3MjMmcp9hg=;
 b=jrUdv7iNLL+W2wEuWASoJFARqvL3quKU1ouiVWDRLyPJNAVL56TADy3iKBFG1yB235gtGpNiGcz0PA+4zSrq7G7cHHA1NDecKI5KRofw0qSRI7afiKxAHHTRBD+OioowXQwIyvvCEyjTgMPHMgjL9PJN2JIR6CmPwkCeRAOrLGYAedVRWyqYoWU/W0gKexJO0mUauX/uiZDqWtjUfr9wIjnWti+cuCM3FUitTktuP22H8fHvTIHhcBy1Q+Y9K+U5uQHldwRg3W/S1+bb4XpMxsknUTJNCIltCKEsTGZM9oVMyyof8PWn561rcVrltXtBLZyL52RzArJroeBbDuWm4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bytedance.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ccudUrwgso6RoqQZSPvUsdOeCb52691jq3MjMmcp9hg=;
 b=41XSomHAnTJKcBZYX7emmNZolx+DRBsLQLF8Y81ctRz2P1wGJP/jKlABtIynp2oLE1hdjHf0og4k80KiYf6WlAwJJE27tYmTXBrtoQc4NIgs6z553YKtbEcy0dtyD0Dj3FblIzoA+6erTpGbatjjoDqmZSMLzowTn7PcwCiaNpE=
Received: from PH5P220CA0011.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:34a::11)
 by CH2PR12MB4311.namprd12.prod.outlook.com (2603:10b6:610:a8::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 15:36:52 +0000
Received: from PH3PEPF0005961D.namprd05.prod.outlook.com
 (2603:10b6:510:34a:cafe::9) by PH5P220CA0011.outlook.office365.com
 (2603:10b6:510:34a::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 15:36:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH3PEPF0005961D.mail.protection.outlook.com (10.167.243.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 15:36:51 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 09:36:50 -0600
Received: from [192.168.0.153] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 09:36:46 -0600
Message-ID: <0c3a2f27-c4de-4771-83cb-42b89cc0ddfe@amd.com>
Date: Wed, 16 Dec 2026 21:06:45 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v0 0/4] pghot: Async batched hot page promotion
To: Li Zhe <lizhe.67@bytedance.com>
CC: <dave@stgolabs.net>, <gourry@gourry.net>, <jic23@kernel.org>,
	<joshua.hahnjy@gmail.com>, <kinseyho@google.com>,
	<linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
	<linyongting@bytedance.com>, <rientjes@google.com>, <weixugc@google.com>,
	<yiannis@zptcorp.com>, <ying.huang@linux.alibaba.com>, <yuanchu@google.com>
References: <c288f28c-bc54-47d7-8e60-5bcccf331b15@amd.com>
 <20261216093729.36087-1-lizhe.67@bytedance.com>
Content-Language: en-US
From: Bharata B Rao <bharata@amd.com>
In-Reply-To: <20261216093729.36087-1-lizhe.67@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF0005961D:EE_|CH2PR12MB4311:EE_
X-MS-Office365-Filtering-Correlation-Id: 238e877e-df69-4765-503c-08df5b8a67a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|4143699003|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/jUCjRW9EVaONlAFCeMIlrBJOlITlmZgehjLFrMA/ZAxpD4a7cPOJOMB4Tc5/f3Cb42dEQlRlAOyA4nCnhMZC4I6GigNnKfIng9QnvrHd/teWHvyd7rjBrABwNI6Q1m74NClcvrTC/glvylKfa9vLTC/QnX/X8whXl8IgH5Ou0IMeZFFNvtXATXtfrIxGCJUq492J5H95RfpQiItYmTHsDG+qPQ/ARk6ZwWHnJgk9GW8poVyvBGeyDdoxA9Df3e3KatBhkEwzhuithWH387XArugAAjOA26hZS62o+Hb9tgvV5qi4xJe2Vfku4mKNlOwanUTizaiLAMr2BZrto9kcmuSMllWNazqtJypTLZ4o5+WrKOnZeMET31ckX5y0p7gDnNDveupA50EMJEtOAnRbEU/WGlgkmuz+jX7gSuxKI95vDlEPUKav66QrH9Ozb3QmevV97pfinASYgYr96nLpAKlpfov7x+Jc2uWg86bpJDf/BfuHqHVAIqeaOBwaOAVuMi4pp85PG44fFOXSo5bw6TQ60Zjekjt2YhxG2PLu0AyEE/FaIBnCarGvDn7TmybDq7QJQoRU/Xg5xqiVHC1hMfXx97wKkFQJhd+4H/8J6uzKdqxjh2uaHG71T2Dz4rWz0mo7/lNNOExKT8+tGpCeocno9/ulbVh6ff2dvxg7Kem/+oIWBPNK78apbvTXCKqoWx3HQ4HsevVYcQNDyFyFw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UhTieFvMwnduiJE0jjfWQxYZ1GQMClBJeue9SRFu1m+zIwGYDMqpRBABcgl7x0xZjHhcIxq4xVJ09Gzz2IfPBsppFv8Pr2I6z5sfxl3q+UBzQXeiEVFMJ+1EVyFsW73fQhWiPiu1sT3q4bcTx9qVdfRwArF2Gf9iaK9fwOIhe8k7P5+ZYANzNcOe5HFmvjT1vTNtj3AsEbMhslpRAatA30zm0qRLpzSeTMHaZ/Wc5BARfT0eXaAunTeiOAr3fUiBe97Vm0rpOp8vCXfI+54CvyrIg6jNfuA0e6ZBki29zjaBhxhunViUkrdxpX0PcR7giigjUAMTO0cpKLFJ8W1zroqjFZ4KzW7GE6UiuZViuNG6ReCDl7r/PcY+ONBdoxYz7GR2jbK4onhszyX2xNShhdQQvYsN1R0UCEl8UhBSJN6ATLhN2vtZVvJ1f5AC7eF4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:36:51.1878
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 238e877e-df69-4765-503c-08df5b8a67a8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH3PEPF0005961D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4311
X-Stat-Signature: e6ze1z8mntsiwnxnzi3mu93shnao4hx5
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 161D48000F
X-HE-Tag: 1797435418-281343
X-HE-Meta: U2FsdGVkX18oJTraYM58itZyDobDuqSbmce991qyfHLPta7vkWmoOwX4SeJOzTELUANYqNYgoF3Gx9R4fnNDgGkIkL+LasKK+QoONui8IAgocMIB17LZyC5R7LRZ8y2dPj1z4VFaOzR/Cw+o3yBy3uz0xcHfNrnKQ1fmwTQ252ES1QvbX77wfZekRG7FxU5Fh4AM966Xr22M3X62f8kn4Rd5vkKv4unTUkKLdrwQIh1jJqGHLhbwdZLj4Bulk0BQZoj3VhVELbjWWofqjJN7e4mY65FSrJ0pS5Riwp9bt0PpFYumjAH7hDzQRb5MtBNwbVBt/49Hg4tqFvVaNsQ6xd8RyA9By9SMkvTDyqu4/br8EJJX40ybC1oimTaoOPMBVyPHUuKk+PdBssOpyj2AYa2oaKg0sGBxq6mu3GU2TtqCNK+xIOka0i79jojUShwbDhLa7JyFeR4aoOc1ZNR87PIeNGMS/IVqVGegjhJVMCVllpdDdDD4/4Jn+45N3MqrqK/Bppa2aVmc5R+Of4hz6WtJsFce6oyuWSJoNwGdb+YMc1/l078GY4BDRqpJssAR5yi8mK+WBVA43gNUCyqx6Mlrzb5XrRCMQyquEehK4yGfodHVb7ql+BwI4nIpRvG28a753/KxiPGq26ucbPpwP0/PZdS3DwKAWWCYchZ7WJQRdskZKtH1cUtAnnDPLoQswfxyCg/tat+Pltp6MIvBLMkDZ6+JjsQbKAXQ1gDFLaIWrdVywORjDI9jvaCZsyrB1Gl8yuHW7r7SgVkbPfPLiNyF45iJrrVvKja+ApJhBzMMHs1PXs4mBgVV8nnoUm3SLvKF0fqHuBDA4Q/G8c0Fi6G6U5zrmQds4TBjgmuwD7VX4VTngWsehazAQADNKQ6PdYDl5e5j1a98gciZ/E4XZWbygaX9kUKijA/3KhIDjTC6/jZVzyOY4z22nWw+DdixcLxguRYc8D+cEoKp/hv
 vlI5esvF
 RLSyrz9b4fGuRmvic6cs3rYuCRFJzwXi96J/wF6g1h2hjzXDmqvS5OHunaeRrD2LEx11ygP4mYmW3ae/CzqTAaZtoEh2NlG3Y8XnUMfp/7H5gmuL6v2zSozT1GY/BnpTt9mNrN+fyGWpALMNHY8kvgBuH6LYjzhaXkhBUooUq+7n2H9TJzmeqUZg+ALotX++jU8tDunMx1bsQBuuG9LJgUnD23dcBp4BaexugjRKDRxYZ03DhFw866WI7eNKRxaz90fFcYl1jURts9Sp2LD4odFoux4l9zjfDOiTpddZr8O+iA6BMgKOPOMC+i9MX9avmCkBsADX2jjQXbx5xQyi/hKbf2EcHGGWaT3a89D2yLygmFVyyhKzV91/D2iDx+Zh88tjINbiz7YoI75PiSSQtZzxVgWT+Sy5NjlwVbAmFY2XPJNmooCy+VOFfZsJTkn8t+JoSYO1RDDCeHNcb57GFke4U624iO3fVeJSCsv3BHu/+aB4b/YGr1dL9aQWHTJ/x8Q9EVyAMob+CenR6fG7ymn6hPF7WLkHa76Hv/GQtaekQlVPli4/AgM2yEQR+SzmZVQ5ZoVEPrGg9Kr8+kbujNwdG1BRrY6VL+gquZiC+BwmQ5nUJ/ftVb9v1F6O6m6nmv+npyNDYs0foJImeQV4vSh3GPT7DpUM/qIYzJZT1mJ+Qmzse1hGZhR5nAnu5icOGpxLBWYCmRa9z79nJcgV0cK5tNZPnNww6IYACKhkgVT3+tUA2A+GuyCw2uDibMfoUBzPamcYKnyJLBqvmZ8Zr2lyjLU2EutRV+OOgCyHFc/k+S7WKZiZgY8uIVZArxhfc7T4t
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16-Dec-26 3:07 PM, Li Zhe wrote:
> On Mon, 7 Dec 2026 11:18:21 +0530, bharata@amd.com wrote:
>> Load: memtier_benchmark 2.5.1 on node 1, GET only, uniform random keys
>> over the whole dataset, 8 connections x 12,500 req/s = 100K GET/s
>> fixed, pipeline 1, 900 s. Redis is ~35% busy at this rate, so the
>> server is not saturated.
> 
> With the client rate limit removed, do you have any data comparing
> Redis GET throughput with and without this patchset before the
> workload reaches its post-promotion steady state?
> 
> I'd be interested to see whether the patchset improves throughput as
> well as tail latency.

With the client rate limit removed, the patchset raises the saturated Redis GET
throughput by 22–26% over no tiering once promotion finishes, matching the
synchronous path at steady state. During the first two minutes for 4K it
delivers about 14% more GETs than sync. The full results are below; they are for
the currently unposted v1 series rather than the RFC v0 kernel, and the base
kernel sync runs are included as the direct comparison.

Redis GET throughput at saturation: NUMAB0 vs NUMAB2 (sync) vs async-mig
========================================================================

Machine:  AMD EPYC 9756, nodes 0/1 DRAM (with CPUs), node 2 CXL
          (memory only, lower tier).
Kernels:  7.4.0-rc3-base+         hint fault migrates the folio itself
          7.4.0-rc3-asyn-mig-v1+  hint fault records the PFN, kmigrated2
                                  promotes; kmigrated_batch_nr 64,
                                  kmigrated_sleep_ms 100 (defaults)
          All NUMA balancing tunables at defaults (scan_size_mb 256).

Workload
--------
redis-server 8.8 (jemalloc, io-threads 1) on CPU 64 (node 1), memory
policy MPOL_BIND nodes 1,2 with MPOL_F_NUMA_BALANCING. 62.2M keys with
1 KiB values are loaded with numa_balancing=0 (77 GB used_memory,
81 GB RSS), then the whole process is moved to the CXL node with
migratepages. numa_balancing is set to 0 or 2 when the measurement
starts. Node 1 has ~256 GB free, so every lower-tier hint fault is a
promotion candidate (no hot threshold, no demotion).

Load: memtier_benchmark 2.5.1 on node 1, GET only, uniform random keys
over the whole dataset, 8 connections, pipeline 1, no rate limit,
900 s. memtier is closed loop, so the delivered rate is whatever the
server sustains. Redis' main thread is at 100% of one CPU in every
run, so throughput here is the saturated capacity of one Redis
thread.

Two pageable-memory variants:
  4K   redis default (disable-thp yes): 20.3M base pages
  THP  THP=always, disable-thp no: 39.7K 2 MiB folios (100% of anon)

Results, 4K pages
-----------------
Whole 900 s run:

                         base     base     async
                         NUMAB0   NUMAB2   NUMAB2
                                  (sync)   b=64
  delivered GET/s        272.2K   315.0K   323.0K
  pages promoted         0        20.15M   20.15M
  GiB in DRAM at 60 s    -        32.4     32.9
  GiB in DRAM at 120 s   -        59.6     61.9
  GET/s, first 120 s     272.2K   229.6K   262.0K
  GET/s, first 300 s     272.2K   278.1K   299.8K
  GET/s, last 300 s      272.2K   333.4K   334.9K
  client p50 (us)        31       23       23
  client p99 (us)        47       47       47
  client p99.9 (us)      55       63       55
  client p99.99 (us)     71       543      63
  client max (us)        239      23,423   22,271
  server GET mean (us)   1.54     1.02     0.94
  server p99.9, worst
    10 s window (us)     4        9        6
  server p99.99, worst
    10 s window (us)     12       528      13

Throughput in the promotion phase. Hint faults peak at 181K/s (sync)
and 190K/s (async) in the second 30 s window. NUMAB0 is flat at
271-273K for the whole run:

                           NUMAB0    sync     async
  GET/s     0-30 s         271.4K    227.5K   251.3K
            30-60 s        272.2K    205.5K   243.7K
            60-90 s        272.7K    229.6K   263.4K
            90-120 s       272.4K    255.8K   289.6K
            120-150 s      272.1K    280.2K   307.3K
            150-180 s      272.2K    298.8K   319.3K
            180-210 s      272.1K    312.4K   327.6K
  client p99.9 (us)
            0-120 s        55        320-510  48-61
  server GET mean (us)
            0-120 s        1.54      1.86-2.64  1.40-1.92

Results, THP
------------
Whole 900 s run:

                         base     base     async
                         NUMAB0   NUMAB2   NUMAB2
                                  (sync)   b=64
  delivered GET/s        289.0K   360.6K   362.0K
  THP migrated           0        39,365   39,366
  GiB in DRAM at 60 s    -        76.9     76.9
  GET/s, first 60 s      289.0K   314.3K   341.9K
  GET/s, first 300 s     289.0K   354.6K   359.3K
  GET/s, last 300 s      289.1K   363.5K   363.4K
  client p50 (us)        31       23       23
  client p99 (us)        47       31       31
  client p99.9 (us)      47       55       39
  client p99.99 (us)     63       271      55
  client max (us)        287      1,135    423
  server GET mean (us)   1.34     0.67     0.65
  server p99.9, worst
    10 s window (us)     4        134      4
  server p99.99, worst
    10 s window (us)     12       258      12

Promotion phase (~620K pages/s in the first 30 s, ~1.2K PMD hint
faults/s). NUMAB0 is flat at ~289K for the whole run:

                           NUMAB0    sync     async
  GET/s     0-30 s         ~289K     269.5K   320.2K
            30-60 s        ~289K     359.0K   363.6K
            60-90 s        ~289K     365.5K   363.9K
  client p99 (us)
            0-30 s         47        163      40
            30-60 s        47        42       31
  client p99.9 (us)
            0-30 s         47        292      48
            30-60 s        47        60       39
  server GET mean (us)
            0-30 s         1.34      1.71     1.13
            30-60 s        1.34      0.88     0.69

Observations
------------
1. Once promotion is done, sync and async reach the same throughput,
   and both beat NUMAB0. In the last 300 s the two tiering configs are
   within 0.5% of each other: +22-23% over NUMAB0 at 4K and +26% with
   THP. Server GET time falls from 1.54 to ~0.84 us (4K) and from
   1.34 to ~0.65 us (THP).

2. While promotion runs, async-mig delivers more than sync and keeps
   the tail latency down.
   - At 4K, over the first 120 s, sync is 16% below NUMAB0 and async
     4% below, so async delivers 14% more GETs than sync in that
     window. Throughput passes NUMAB0 at ~80-90 s for async and
     ~120-130 s for sync. Client p99.9 in this window is 320-510 us
     for sync and 48-61 us for async.
   - With THP, promotion finishes by ~40 s. In the first 30 s sync is
     7% below NUMAB0 and async 11% above, and sync client p99.9 is
     292 us against 48 us for async.
   Over the full run the gap shrinks to 2.5% at 4K and 0.4% with THP,
   since it only exists while promotion runs.

3. The two kernels promote at the same pace, so the throughput
   difference is not from one of them moving pages sooner. Both
   promote all 20.15M pages at 4K and all 76.9 GiB within 60 s with
   THP, and DRAM occupancy tracks within a couple of GiB throughout.

Caveats
-------
- One run per config. p99.99 and max are single-run values.
- The async kernel is the current v1 series, not the RFC v0 kernel
  used for the fixed-rate results.
- kmigrated2 runs on another CPU, so its time is not part of the
  Redis thread's 100%. It was not measured in this set. Fixed-rate
  runs showed 25.9 s (4K) and 5.6 s (THP) over 900 s.
- No memory pressure: node 1 never fills, so demotion, the hot
  threshold and the promotion rate limit are not exercised.



