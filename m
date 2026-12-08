Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54EB1606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DNAIzFF
Received: by kanga.kvack.org (Postfix)
	id 610D76B05C5; Mon,  7 Dec 2026 21:50:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E8B96B05C6; Mon,  7 Dec 2026 21:50:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D81F6B05C7; Mon,  7 Dec 2026 21:50:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 28BE06B05C5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:50:45 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B78681C4653
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:50:44 +0000 (UTC)
X-FDA: 85519288008.21.8553417
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	by imf12.hostedemail.com (Postfix) with ESMTP id E5DBC4000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:50:42 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0DNAIzFF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698243;
	b=w+9REK4wefWzHY6EmuRRNvCDhJiAIB9ORmAIKvLhf8gzmbCvLnEf19w3FJiRp155zkvWJX
	Tosf6m25imlF9a6miLME/r3tCjb0aUZJdc5JbZEhETzxptWaS/ryJkWiIBHxr0zBlX3qGD
	HMvOrwXjtYnB1PJvdq65uMUQ3Eo2CnA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698243;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
	b=07u9zFGzSKo5a1TbJIjro+owsCtBOQoqOOYXQlQWClTDOq9H1Lor+rDlpTKhomb5UwBmbH
	l8dB5jcywdQduIfUveyT3bv5m7Lg7XLJLzp2QkBq3TLE1fJa2TrIj/slVXl/RiPPM1XCv/
	hNL4IMMSQd7sBw60tA0+rsUNViTpV8Y=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0DNAIzFF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so647529a91.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698242; x=1797303042; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=0DNAIzFF3UPXrXltNWGktfMGMxkvlVyS4FDVWC/CMiB4yIFaqMX/pFjoDjPO5FKAfK
         DstPgFh2QrNKw7Br8PRjs6MrBj1yOSjsU19QSxss4KNs4DB8gsO8hVxaFSWJq8o6L78S
         w8YZATaz/DfusYr1e4cexwHcyiRWpts1rEIkL5srvbxdTUWxO4csEhC+UPZB4jgzLX2K
         v/xJYwxYGmK5poluo7gdB3F4ObCA7oK46eD6t98bv1qY+af7hOhd7GjZD643NGWAPi5P
         WUFPdsEuuljVb7ONF+dNLG1rVBpkzlxy1BnreRfbvzdr9pv29jOTLmOkG0C/KKt5qszP
         gpCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698242; x=1797303042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=DaYTQgE5rIy3GC/kR1anmOjMYYs6mS5k+yRjbOK65jTKpU/3NOqWhPjyC7UH5Jj/V+
         v9Dtk91W9L2NgE+OuK4qW7oerFFhJs7SmIaD8LelJq5JzTphaxQN3ODmljhG/dOzfsbt
         wnmNiQ50NABU0TuFwy1NdPslhSQme4nDSOVXAuAZCDUqK0R7xzl3q36VEtf9vhe/2MLq
         aNzeVqQjgbRnbgZUUpLtc+VhvIGB/Z98g3tfn6OZxlY4r3CpCQJI4B+ASkUMN+f/8c/N
         fIa8BvoacmgdystPkvH1x29klOsdXr+sONp85M4VSJUW2AZ5Cc4lpVeFyFqdR7pOE0HA
         yXEA==
X-Forwarded-Encrypted: i=1; AL+hErH1DIybvHrJWIjUy9H6QOVOxRCniiw2khxCzN6kWEwE1mU6UryBcEs3lLC8UEOEl6J1hHG0CZavIQ==@kvack.org
X-Gm-Message-State: AB4q+uEJ6aGatUxRhooONnHmnFiKXntg69uZm2sXZNaCm9xyyLxSFFxK
	4ZtKgJ8hppVR4ztKgHXfuLGuR5qety4CoF368YmGDzL/zJLxb/sEyXeD
X-Gm-Gg: AZFdTZdGZ+YRdVfLlaYp85rPNhDIvbb+Rlr1CeyDTqhQgFcDmOwjI8BoLOtluu4Ch0R
	Ww/NPsHvLS0rtwVT6gQcs4awCwscYnPFGntyr4JW6+ESGiUHEQIS4kT/68to9kM0h6MTiRRj1zj
	6MxU4GAmIOTK4Sx9g8BEGdpttxX/2NbxpzbeyUBqwR0OdmUA4oIMKHdw+h9YtKzDAReBG7hJF5R
	ZUxW7hLa2HiAFnqik5hh/wXpdum6ipsNuJkdw9r4XStBCFzEoTNk97sYyPzjtCdilf2zYV1VxuP
	534MZmbjYgE3NalAq2pKFFoJomcYBfsGe+OPBdMX5bNVj6f/+JxypCq4Pg0Z7FaDfFXbE2hSpfK
	f3aq0JTbPo2GLT4nurDClf7zuFQX714mBa32iNRZ4R2+bD611uFELrPT4UZGi4r1Z6zl6YxF+Z5
	rzIhKgzBpQpqRoSnWAT4vKJUNJDSFIfu5P57Bx8UoIq9h0HV52pD8okLvhumqlRO9sydfcH88cg
	r/eq7mRiZ5cgBccMKckh17qh5L2YvKUzu+70beyokuJGOhdeYHa/AEbfKlPahQbGtZqdZRE/reN
	fcoBf4Y+CLrSY+4bAkJmpcNMlZYv3ewRRyrP50QlcQ==
X-Received: by 2002:a17:90b:4c86:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b5e066eeb5mr11000903a91.37.1796698241732;
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 4/8] crash_core: replace for_each_mem_range() with for_each_mem_region()
Date: Tue,  8 Dec 2026 10:49:28 +0800
Message-ID: <20261208024932.2843062-5-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kzhpc3k4kqbk4m6amqnbhfi5oj73hmpp
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E5DBC4000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796698242-439678
X-HE-Meta: U2FsdGVkX18Pac+dj0CZyzcRZQvkk6GFwHV5yXO4JUM917lu3fS4Q+d2IYzptvbpEHPjdSFIFdXU0UHFAX3ceis32aza0tgMUaNz5dRuxRDAgLsew2tuWsOOC5k1EhSU033Q93IZvrcIXAtm+Rbnev3/8SGO5kBc47kT2mxez8lHcW3EjA7Tutx1j1n1D8CpqDHkm24uW2I5YCuGkziIGkGh9zjxd/NhGkCAX2Iqt6oLbXA2bPdQ9ny2z7esxO2lDwcne2i5SBZNEhbMt5XipsWXpxqFt4JZKYquD60r/hEntVxmULhiHNP/OHIE4zVOAQry7VqR8Ep/3DN/M18lN8oT86nk4+ZoRBpeqyxehN1mXRYJ+bm85jU5ZB/6grfnocaMPNPWajhz7Wh6BGTlwNHxQCg3QHOg9RMCwvRacOd8gFLnaWdmMDc+uTf/vnpkeWsEsxbf7o6TiPvTBgHJyH0prn1WMjBiqXcbiFM9YSZ4PVKBOx+znqO9kNIFPeovEfMxVw1xDHV5LcUhzYD5kdZv/F/5npnba1GuFvUMMVWPfishWViZOAvon1L9j9aDiJ+QRObQD2FW/gBAqMFL+/XAXBgbWwbVS+B12e7Yr6BIEohhwjjKaiefoogdjNNin3gu5wmx9ReJsD4c7NItQI9NHPyvJbO1v9MzCsrojRI3kvIQkybGxnRI8GtJNQkWmsvlJiBy2VvZ4pKcGRVxaSjtoJLiwoVTKwTK6kLIe/6QI1TQjYs8gRDhClaIaDX0qWDq8BH65XlEyBtxvZVdtPnyhOyUg1pIMDWoRs1Hbj9VockERfexyzi4aMoHBATR19GOYKkWVMJaI3iRvdYaRnTDpObrnKSSjbYwPgJiTLU9kdvhBvuTivnwKpNKD5Wu7z52uiQZ3wmPL2Pvm+0gvU8zDdFybpdUGFU0r7J41Hkrs64O9Yj4RFE0XYaJb98tiQIe3HUv2Kf5dnarhKb
 dCEXVoXX
 M8WphmPb24oLwlLDW2iv02jCjZicntrnTxuWq8sjxww+9rxXGgBWbNcfzTdJWmakRyG/DdEMq2IknZFaC06pcWktphbzaJFEk5mCqV1d8aJzZhmYYzltLOAelfHvYYdR7GeeNKiNEPJ9GglMIMQ3qQmfrtSs4leh5KIoOuLfPEWYU4uPqUR/yFXfg4FlHBzl8Xrvgf+LmQ7gdn5bAIkrPQTz8uf74CmA8+4y4H1EVN8mz8PRMvgfnCudBZsmp1sq8uOOC0kyU4d1R8Hhj2sVGuoydRaCwk4PtF1ceLJ+Mnz0c4Eu5UTGd9OoWW4Zk6LYzj9n+eh127Zj8Us6StKZ/sqY1VIQIzPwTh18HrWZbfxlCST/NTLEO3QKphn+SDcOi/JrWgV7Y/M/9wTNeAy50kN2TXHNUj9YpQqgxCZBlmqYKw3EsGBI0ZK7EghEocwFznBBQUkjIorw8wDC4Hd09gv73Mn1pSMlVJoABwFwkgg5t8u5JUqWX1VVGqiIeQOcjErn+XRZC4w8gmwsQgwvLM1/pdSZbwGMMnfFTG8xz1We/yUBifQn7CE3Lwzva40ZKjrmkTfFNBJtxYEquoCkp5C0vGWF51Jc5v1OSDTDCQ/A2bCGlsixr1vaVBnZbNPb6ORqBNIMqUQf2j5gWIMFWp7jB/u6fuCqvHZAxJ9v03T7W99umLUpZ2HF7GqXdAaSlpAv5ofnc5ZhF1csPxCwDIoIVytJ1WolVh4ZCjGRFwT1WOuk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

for_each_mem_range() skips MEMBLOCK_NOMAP regions implicitly. Switch the
weak defaults to for_each_mem_region(), which exposes struct
memblock_region and per-region flags, and filter NOMAP regions explicitly
via the new crash_should_skip_region() helper. This prepares for a
subsequent patch to extend the skip filter.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 kernel/crash_core.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 43c0bb0ddc8f..394a0bbcd01e 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,25 +283,34 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+/* Exclude NOMAP regions from the vmcore. */
+static bool crash_should_skip_region(struct memblock_region *reg)
+{
+	return memblock_is_nomap(reg);
+}
+
 unsigned int __weak arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end)
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
 		nr_ranges++;
+	}
 	return nr_ranges;
 }
 
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
+		cmem->ranges[cmem->nr_ranges].start = reg->base;
+		cmem->ranges[cmem->nr_ranges].end = reg->base + reg->size - 1;
 		cmem->nr_ranges++;
 	}
 	return 0;
-- 
2.43.0


