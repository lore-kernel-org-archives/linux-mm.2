Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDB01606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1iecH4MW
Received: by kanga.kvack.org (Postfix)
	id A4AD16B05BE; Mon,  7 Dec 2026 00:46:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FA436B05BF; Mon,  7 Dec 2026 00:46:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E8D16B05C0; Mon,  7 Dec 2026 00:46:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 62C566B05BE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:46:45 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DC5741208E7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:46:44 +0000 (UTC)
X-FDA: 85516102728.06.187E6BB
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012018.outbound.protection.outlook.com [52.101.53.18])
	by imf23.hostedemail.com (Postfix) with ESMTP id AB7D3140002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:46:41 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=1iecH4MW;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf23.hostedemail.com: domain of bharata@amd.com designates 52.101.53.18 as permitted sender) smtp.mailfrom=bharata@amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796622401;
	b=pFpDWdTNDxguYyrF8BsX7XGCqxKWJusblQqAjl4qsbtaw4xHJhf9FiP+NWsisIHdulHISG
	/+eNULq6gDnWPHjqt4eFbFgqSf5lpwP5OcMImeZOoeNSNmzLLf80O9x5aectNYq4oI//zz
	JWbDDDWrkN9t1ZijxG10UDEbN+QFfl8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796622401;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CASSzKIrA8uuuk9G5hJUdsCpEIi83JjgitPZy3JXVf0=;
	b=aP3QvJ1ZFQFjVTiSryEYLTFtmKQx7FqdXYHG68bRjAvMqp6jzaFaPOewYqCaU6iFV0KjO7
	zl5x4LwUeLqJmJwBxwwK7VDFt3FIlLIawcIiotKTutnPvSMOrw9UDvaHp4i1ciyMmzFx2U
	wnYavaeqDDQrVceU4+94UuI0UDm/p8U=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=1iecH4MW;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf23.hostedemail.com: domain of bharata@amd.com designates 52.101.53.18 as permitted sender) smtp.mailfrom=bharata@amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yQ1ZedD9K2S/vJydtggzZvLurtNifGXWAa83cgMgsmITvPYmRrIa81fdyod+3OUc6EYwi/AhpjFn2j4MMGq09YDSWVj5fZudo9Qfcb5p5XqNAUT5hzrJ9S16EkgxebSj3s6NJKKFmyc1+Df6/1SkOyCxvzvTWaKOhGfmNkhhH9cw5GpDnyXLjbWEUx2lD1O/WRE2vbi6X0s0v5PnBHyNFUm+n4HTwNEe4+BXNm6T9Ze+C14d4ztNLoslOmk2K0GNomBxUbtya2m7uKtgvDnVY7cTgMaOPwUEeeV64fJvwFUihhh5I0Z7foy/lNR1txcF2etbmFKwbBT9vS7wqqYCfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CASSzKIrA8uuuk9G5hJUdsCpEIi83JjgitPZy3JXVf0=;
 b=jrafnFDzHyskNDanSEJCE8t7QRQFGetaRf2IISS1TleHccM0Xk9LE7GpXVUpWxz3pe/QsL7nKlhyhj8aVgu47RAxuyXho2a2g7egETfQY5ZeVEDpNW4+NwMiIx8BSdMfSBPFfs/oZUEYK+WAHOkg+GH6/khtlxVGv74Br4wsaSHXdJtAchQj9KXy4pDIoLPfxEmP4nV1/FiTRkTvdO69NXE0BPNYi14GChm5IjOeYOYa+OykcXSKpOAsJAmrUX+ksmku2NoR5vTGYwA7AuuBULcyPUGbJkXi3FHiaRMAs21L60gTlglqv/shDQ5oQwjFFFQ8+EzPK3S7hL7587l9zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CASSzKIrA8uuuk9G5hJUdsCpEIi83JjgitPZy3JXVf0=;
 b=1iecH4MW/5+NPNetRM5wdAUbkPiJLBD6JtTxgIcReA72Qs8M4zHKfcBB+8eXJloBlf3NAZreIp0A+WoamSZczd0uzFrwRGspbj+0dlSjeNEgFpy9kzujbQnIWRzAuJqeA/FiKrzuodGvXIfSxDUIvoAvY89EGLwkKANj45KrS7s=
Received: from CY5PR22CA0084.namprd22.prod.outlook.com (2603:10b6:930:80::28)
 by MN0PR12MB6104.namprd12.prod.outlook.com (2603:10b6:208:3c8::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:46:36 +0000
Received: from CY5PEPF00000E82.namprd05.prod.outlook.com
 (2603:10b6:930:80:cafe::50) by CY5PR22CA0084.outlook.office365.com
 (2603:10b6:930:80::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:46:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY5PEPF00000E82.mail.protection.outlook.com (10.167.247.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:46:35 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:46:35 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:46:35 -0600
Received: from [192.168.0.152] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 6 Dec 2026 23:46:31 -0600
Message-ID: <c288f28c-bc54-47d7-8e60-5bcccf331b15@amd.com>
Date: Mon, 7 Dec 2026 11:16:26 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v0 0/4] pghot: Async batched hot page promotion
To: <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>
References: <20261207054318.416224-1-bharata@amd.com>
Content-Language: en-US
From: Bharata B Rao <bharata@amd.com>
In-Reply-To: <20261207054318.416224-1-bharata@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E82:EE_|MN0PR12MB6104:EE_
X-MS-Office365-Filtering-Correlation-Id: a978876d-4c0d-413f-f52e-08df542574d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|5023799004|11063799006|261009223027099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mE6RZO6vWxeKTvtfx+N+i6KOH2kmBV1DDE6JG9uOiZ/MYq+e4BiN4mS+GxfPaNCe7PCnMquN3FKFw+trYuHCPNpRpWtJ0fmy2AUJrEiVdUNPmYZE1FWKgv754v8cmSAHdspqPqpGiIYJjGAkVdDQN5FNMTEgRC3Wsw6x9x30Q9S3HrR+4k3K0/rzfYeneKAezST5RfsmoIz/wm1ZZvcwkeQgGCq0f/BcEb6F/daoEV2pw3wQzC6MUe+GYr0hicfB/paL8hKtRnrYC9bZ4Brb7mTzWpUcWRF8xpg3HO+Twv6CJfrRQ6G9FsqBG3/YWgAGnEFbox/bO+vymIIqsP2/sgzKADeq7dRvKTytAx7TyfJ9BUrgbnDzydQbTZlMhWaQ6yUQSYReRVlp5IeEEbp6hG+eW8TK+OjRLjCfoXrRKTFOkyfvW92ejRV2Uel4THoe8p+3V20yH3xZb93JxV1Qze+bujiFA0F3x+ndDezdBZFJ9r7dY16CvB/msMdG6f0uy/AENtlj88Vj3KiXZXDYNLw0oTer8hVLpaWQ1KIwpCX7RfaqG/8JDStW2KJJzh+JejP3F3XPYlnQi/zsfpsGZzr4YYWFkUblm/T24AjWNVZCndmN3NL/SJJbAT83HCFLtIXeEm/NDuIMZlcArEE3Eui6cK7N0MSBqw1hh92BM4x45wUBrpZVcvNssr7uXfB9zA8Ajbjg5hjEw2+Ba5mNQQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(5023799004)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AgCjfZu/+ko5iD9+vVzYMDj3eNDqOOySwy/0U4dHNSkHaIJe9uTPZMmHmSsZ0s938mqkEZ+iTUBjDbtYtUzmKOpX0sv6QFLYN5gqvXTPwmbp/rb1GTlnn3m4OGL8NLfa7Vh/AJVttjH7FD54pQGnauRgx7VpiRQzU/gj8unFeCm28AV+JKsQrrbZFCO/tSsHJ5B/2IfP/xiJh0LrC5/wYogt+D/2CMhdRTE/0ioUsI0oS+W58Wb6UcjblwKjkfWii40xDjNbUZzZzUwfRdIwXGEkisVA+VXQa724oeueY6Jab6bm9RvDBQLWlX0Mu5iA94MOS76qSsCixRW2REG2k2u2fWZ/Aik54UtgAU2sKbtQRJwWqclDxka5ExO0jqnBYdLlAVWWRQVvl0HZ/heIFXs0BL6QYL2QWNeRdPxqWEo2esS6ORpxpCW2b6O7zqED
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:46:35.9625
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a978876d-4c0d-413f-f52e-08df542574d4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E82.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6104
X-Rspamd-Queue-Id: AB7D3140002
X-Stat-Signature: pyca8ad671x7iaa59rudckxdiz6uqxsf
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796622401-365071
X-HE-Meta: U2FsdGVkX18CguVrANwz++JIqisw7bunQxldusgrE+UGNvlH0+vHJ5jbHwjcwOX0iWgfND4U9deGCpu4imRCYIze+IX2mqkBJ2Z7YZU7wsPgwQOvCXgDGHLFHtIl4xTJ53gjEuCGvPH/oL5CP2J90kV2zT16hAMutl1KrSCwngisblmMhZQu0IY6CwcdUIALSfmfWLc4if0ZiTrRan8QPjPsdSaPdjcyPqwg38t4m/mYLvRVQUswqYQ9lqAaeqbGY2vR/0O2uWbOpxwoGDOepFRwm0yysPitdcB+lGhiP3Ult5LnMXoSTp9rw0SyoJ7iu3VySSd02gpUyu5GCcL7QR2CJkbt/laEnTOsFAbAItYOtQw/wI9tkfipdGbRxk5ox5j9r22IEi+ej2opaNy2r7OAPwThrKT+lagLkOFVwg81kFWwHbfHuvLTouZAqC2rXQVfLyKU/LCTGGj6I16MQB8rT+z38T3nHQXUwJjlVoSBo/yMNSkruckdEHYM9QGEMLwqwlvdr7/Tl9HXo13MxzmdE6bnpBtxEB2QPlb2e96qQVvDuO1NqOquv44vcEp3AgSuBwIr6iD6hEvOfmHQK+wvgCezjobasH34xM5NzyMno2fYgeYbTpVNIOaBmeVDxs3WSAAL+JNt6Bso9ky9choNrLGen5dOYv1wfKgkBcLnc5u7SThxWf81856p1oMSPz9h0+cL2ZcQdv9aGnnYKN0YFFFnO5SxKyC4ZVwyaIzJdRQpKclfLmxUbqZlYigmcU1GpDW8WqrPFObrZ27O4/hUmDptjt5dOMcCIyHdb+mQmEIuw9T5WXuSKTw5QV3qPsnGTgz7P2nPE4lYAVkkUzj0ngFpWsjBSrQW1VaUsCijByZvWk5r8J9zcX1kOTPrQ3+Gn6QPAJ5bzAV3tWKLgCvZLvqalMPtG7Fn11M4f9LkyfA5V1mABaYqE/5YVoTcdQV0bEnlyysM+OpAZIE
 +oOM+fu4
 2oibpsv9dgEcWpyUUXczfZHQhNPecWI/rgN6UqEA3YmH7NYKImXKch72ujPqRXoxhq8Wiv9ObqYRPwnfD3BtEvgHsUhTc6teV1owhVlx0FH6wOmhBCTy7BNBlq6FX3V+K3c3Q5DNTCV5x/cBUgDHm7PhXX86qBrsZ+aeRx2Bfj50QI93L8UvOsCgw6KvItXr7E2YKFnABWkKUAmVgfd9NDZYf0U6cOgqrshaAjLmbXgtUn8eNed9UlT+FYK38NzPRiJTFbiydKHavngiNLH1pycEhQsZlv9z3qagdm6vwvygNchjIxwHkNxPmpbb7v9WyxDg4HRjZ+Ubgo0OUP/8QP4Mkv8km6XJNfe579/Pa3PI7tfVhr0gqCRZbQfBlGebbE99IP/aYyXJhMaPwtF+m/XGLD8lKP+9Bqg71PRtXZBwBohBSRuqP4tae0eh/xdVE69vZM3gH9XDwImP/3LvzsmJM0pgr1Sc+PqmHgUPunl3IsMMfR5duqrpSWbkKiwWxR/q+XfT3F+Ss646ZV1XPa7KOGRNF13v30C0n9LXiKWE23NSecSA2kfRhVx0fAb/FnO8NJ7eZhu9aVHiiA9AmOy3ve6b2iAghYZejATVy9ONCfpe8AwN9WELpEXxv7yq0IPdFdFN4fNY4gXvkC6F1lQoUdgVW/LvURWei89isDm1RcKxpu3AjKeeQpBiOUKiA8iW4bz6/+5u0al/EnP7RR6t6nJO0pwL2yiok6eY+S+s1n5ldesMX25z/RDruP7U5ZB5vFoFbZffWpyhKt9feUz402e0ccXe1yHX6qbceF9Z/GflP9/OsAQUhvg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07-Dec-26 11:13 AM, Bharata B Rao wrote:
> Test results summary
> ====================
> All runs are on an AMD EPYC system with two DRAM nodes and one CXL
> node, comparing NUMAB2 on the base kernel (sync, migration in the
> hint fault) against async-mig (kmigrated, default batch of 64).
> Detailed results for each benchmark follow as separate replies.
memcached GET latency: NUMAB0 vs NUMAB2 (sync) vs async-mig b=1 / b=64
========================================================================

Machine:  AMD EPYC 9756, nodes 0/1 DRAM (with CPUs), node 2 CXL
          (memory only, lower tier).
Kernels:  7.4.0-rc3-base+      hint fault migrates the folio itself
          7.4.0-rc3-asyn-mig+  hint fault records the PFN, kmigrated2
                               promotes; kmigrated_batch_nr 1 or 64,
                               kmigrated_sleep_ms 100 (default)
          numa_balancing scan_size_mb = 4096 (default 256). All other
          NUMA balancing tunables at defaults.

Workload
--------
memcached 1.6.24 with 8 worker threads on CPUs 64-71 (node 1), memory
policy MPOL_BIND nodes 1,2 with MPOL_F_NUMA_BALANCING; -m 92160,
hashpower=26, no_lru_crawler. 62.2M items with 1 KiB values are
loaded with numa_balancing=0 (68.0 GB item bytes, 69.2 GiB anon), then
the whole process is moved to the CXL node with migratepages.
numa_balancing is set to 0 or 2 when the measurement starts. Node 1
has ~256 GB free, so every lower-tier hint fault is a promotion
candidate (no hot threshold, no demotion).

Load: memtier_benchmark 2.5.1 on CPUs 80-95 (node 1), memcache text
protocol, GET only, uniform random keys over the whole dataset,
16 connections x 6,250 req/s = 100K GET/s fixed, pipeline 1, 900 s.
memcached uses 50-60% of one CPU in total at this rate, so the server
is far from saturated.

Two pageable-memory variants:
  4K   THP=madvise, memcached without -L: 18.1M base pages
  THP  THP=always, memcached -L (one preallocated item area with
       MADV_HUGEPAGE): 35.4K 2 MiB folios (100% of anon)

Metrics and where they come from
--------------------------------
  client  memtier's own latency output (round trip over loopback).
          Whole-run p50-p99.99 and max are memtier's standard
          figures. Promotion-phase ranges are derived: 60 s windows
          built from the per-second percentiles in memtier's JSON
          time series (request-weighted mean of each second's value).
          "worst 1 s p99.9" is the highest per-second p99.9 in the
          window. memcached has no per-command latency tracking, so
          there is no server-side latency figure.
  CPU     memcached utime+stime for all threads (/proc/PID/stat)
          divided by memtier's request count. Network syscalls
          included; kmigrated2 is not (see caveats)

Fault timing comes from a separate run per config with fentry/fexit
probes on all memcached threads (handle_mm_fault,
migrate_misplaced_folio, migration_entry_wait, task_numa_work) and on
promote_misplaced_memcg_folios (kmigrated2). Async probe runs used
b=64. One run per config.

Results, 4K pages
-----------------
Whole 900 s run:

                         base     base     async    async    async
                         NUMAB0   NUMAB2   NUMAB0   b=64     b=1
  delivered GET/s        100.0K   99.92K   100.0K   99.98K   99.98K
  pages promoted         0        18.13M   0        18.13M   18.13M
  GiB in DRAM at 60 s    -        13.2     -        13.6     12.1
  GiB in DRAM at 120 s   -        37.5     -        37.1     36.8
  client p50 (us)        15       15       15       15       15
  client p99 (us)        39       39       39       31       31
  client p99.9 (us)      111      119      103      87       87
  client p99.99 (us)     159      383      135      135      135
  client max (ms)        2.9      364      2.8      218      217
  memcached CPU/GET (us) 5.68     5.89     5.42     5.21     5.20
  - last 300 s (us)      5.68     5.25     5.41     4.91     4.90

Promotion phase (0-180 s, 57-106K hint faults/s). Ranges are over
60 s windows:

                         p99 (us)   p99.9 (us)   worst 1 s p99.9 (us)
  base   NUMAB0          40-41      111-116      135-159
  base   NUMAB2          46-50      115-198      151-327
  async  NUMAB0          37-38      98-107       127-135
  async  b=64            32-36      79-85        87-119
  async  b=1             30-32      68-78        87-103

Results, THP
------------
Whole 900 s run (no NUMAB0 run on the async kernel for THP):

                              base     base     async    async
                              NUMAB0   NUMAB2   b=64     b=1
  delivered GET/s             100.0K   100.0K   100.0K   100.0K
  THP migrated                0        35,425   35,424   35,424
  GiB in DRAM at 60 s         -        39.9     69.2     68.7
  client p50 (us)             15       15       15       15
  client p99 (us)             31       39       31       31
  client p99.9 (us)           103      127      95       103
  client p99.99 (us)          143      311      135      135
  client max (us)             2831     2831     2111     2847
  memcached CPU/GET (us)      5.44     5.05     4.69     4.78
  - last 300 s (us)           5.46     4.89     4.60     4.78

Promotion phase (0-120 s; base ~320 PMD hint faults/s, ~160K
pages/s in the first 60 s; async ~585 PMD faults/s, ~294K pages/s):

                         p99 (us)   p99.9 (us)   worst 1 s p99.9 (us)
  base   NUMAB0          41         111-113      135-143
  base   NUMAB2          77-85      168-171      423-679
  async  b=64            34-35      90-104       111-135
  async  b=1             36-38      100-108      127

Fault probe runs (all memcached threads)
----------------------------------------
                                  4K                 THP
                               base     async     base     async
                               NUMAB2   b=64      NUMAB2   b=64
  handle_mm_fault calls        36.11M   18.14M    71,817   36,360
  time in page faults (s)      59.32    17.31     7.39     0.04
  mean fault (us)              1.64     0.95      102.9    1.22
  in-fault migrations          18.13M   0         36,192   0
  - time (s)                   37.31    -         7.29     -
  - mean (us)                  2.06     -         201      -
  faults >= 131 us             9,604    2         33,396   0
  migration-entry waits        8        59        1        6
  task_numa_work time (s)      2.97     3.25      0.03     0.02
  kmigrated2 batches           -        290,133   -        873
  kmigrated2 time (s)          -        22.59     -        4.95

Observations
------------
1. Promotion helps this workload. Once promoted, memcached needs 7-9%
   less CPU per GET at 4K than NUMAB0 on the same kernel and 10-16%
   less with THP (against base NUMAB0).

2. With sync promotion the promotion phase raises tail latency, and
   async-mig removes that. Async keeps the promotion phase tail latency
   at or below NUMAB0. Whole-run p99.99 is 135 us on async against
   311-383 us on base.

3. With 8 faulting threads, async also reduces the total work.
   - 4K: base spends 59.3 s in faults. Async spends 17.3 s in faults
     plus 22.6 s in kmigrated2, 39.9 s in total. Per promoted page,
     that is 2.06 us of in-fault migration against 1.25 us in
     kmigrated2.
   - THP: 201 us per 2 MiB folio in the fault against 140 us in
     kmigrated2.

4. b=1 and b=64 perform the same. At 4K, b=1 shows a slightly lower
   early p99.9 which is within run-to-run noise. Migration-entry waits
   stay negligible at b=64, so the larger unmap window of a 64-folio
   batch costs nothing measurable even with 8 threads.

Caveats
-------
- One run per config. p99.99 and max are single-run values.
- scan_size_mb=4096 is not the default. It was chosen to make the
  sync cost visible in client latency.
- Probe runs add fentry/fexit cost per fault. Absolute fault times are
  slightly high on both kernels, and latency figures are from the
  runs without probes.
- No memory pressure: node 1 never fills, so demotion, the hot
  threshold and the promotion rate limit are not exercised.

