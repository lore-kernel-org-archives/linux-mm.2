Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 236E3606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjRN10XG
Received: by kanga.kvack.org (Postfix)
	id 74B256B0625; Fri, 11 Dec 2026 11:40:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D4D76B0627; Fri, 11 Dec 2026 11:40:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 612076B0628; Fri, 11 Dec 2026 11:40:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 363716B0625
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:40:10 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BE8E9A0B32
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:09 +0000 (UTC)
X-FDA: 85532264538.25.C940686
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 103B610000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:07 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gjRN10XG;
	spf=pass (imf05.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007208;
	b=DWJXY6e5pmSwijnw674KWWKWwB5iNVLvUnglFbxww8Y1SWmEL51wg0cTkyNirUViifSe9m
	8wZjXjiPmu+R/xkSR05Hv3/eox4tKeM76U4w9oGgiqbCRjeuB/FzyKvg2ekmw+CQpdXys8
	2Et2nD97GULTUo4KHW8UfV9bWsiwgDw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007208;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ksSaCi4N79LU5Wtb0C+46bClFoE6zeUcrdlh/4/FpYU=;
	b=h/A1GTPE8r1lxo38gji4mYWJWyqLIcqiTInb+CEH6P+lHmlXa9HynNmJrFsTckOr013MgC
	gblAc7hlaV8RflEwqqxsd+ARrx84O0ywgyn7XchZWlz/zyskup6WNzvth+uOl8FkhhCj+F
	vg2zHg23AnCKf0wkff+Cp4XqqyjHP98=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gjRN10XG;
	spf=pass (imf05.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A36386373A;
	Fri, 11 Dec 2026 16:40:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07A31F0156F;
	Fri, 11 Dec 2026 16:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007207;
	bh=ksSaCi4N79LU5Wtb0C+46bClFoE6zeUcrdlh/4/FpYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gjRN10XGGHGundutiEb+1bLxwaJKbwInvxN3Dh309+tJwawEMCg79AXSnCEyHBVzq
	 ME6grktw2+E85D+U/2XaPv1yvwgk8QZsDjD9MUcowMOL/auC17xdQSshwgVglMGsk5
	 H26Jyfy8LE/mU2OeLzhsLF65PBc2+czvshhlKcb2JMbDprb3+BxKaGWdNzFfm7xEwM
	 jiEr2ffD8VxB/yXpqbrVjjaErX/gu7nPLUGJ0ZfXoO++E2EEVZH6Czfon79fmT7NJY
	 8F0dX3GeBWLAwMHPF4laKfu34enRVYNweBWgXoCgZifInJFcJBbOxPdW76XGoK/8b3
	 VEBlx28XJv1QQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 10/10] mm: zswap: batch zsmalloc frees when freeing entries
Date: Fri, 11 Dec 2026 16:39:54 +0000
Message-ID: <20261211163954.2782889-11-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 103B610000B
X-Stat-Signature: b5mst7tg39f13yub4tf13w5px55cbn9p
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797007207-206875
X-HE-Meta: U2FsdGVkX1+VQzMcERZuonlSxOQ2BUiCXT6fCtDbR6lcXHWbboMIAniCGpOOcXXptplR00wMlAqKWtk3Wh6Z1IdzeC56HXRypvunb/JBHSAaZowYFNOMiuuDMlmTLlf2AF+lX+UcPpZfLoaCbf0/GLAOaTUrqqCQj66+11qq5idJ9OZEbFf+AeMFiy/Z7nv4/xIlFo1rYAxTshOBHWpYHqNMVg48g/MMspxJzCnyPDpz1zsXIz33aG/q0wshYlOxQLjdsnalJvH7NcZ3vMNThuLEynrrO7386yDBC4URpD8vo9EOyoH3GuhfcL6Io5rPJbw7GK+dIT8GGGPIQN7VqHAhITXvrCgsvaK8dXHQnFY9ML7QSmx8rXnmCABgTpUqWtJeXJ0Y2nZQyEfUl9XfK2MswHIZ0S+Gpwejn9qziVkNdQUoK++7bP2CHEzLnfCIadVcj0BTttUJwXOqjQS4lRomP8mPv0nVn/m6tUwgj5h7+rSPfgpjW+aS3DuePTomjbOQ2AVE0GEMbm51ASMl7C4w7UI6dP9GwwJ06Yk1UfKmyMUZt+ifGU+2t17suXewAnDHlRUERzvpVIwTGQGury/NLCHUq2ZHY4zHHtwd05zaZXTFDfT6+fhYZDdHFDuXVWR/Hf2c1DnGhvKArsX9u5eEm+DkPSSJazzKjr10FTR6z0oMZYvSF/LWSMJB5KuPs7hJJEyMhvo4i2XqSY59Ywmj+wmhNfJk0D/aUqTJ86JG4sJRPsSKkGO8JNIaQtciRudkQ5SQkbvhN7WRzj4T6NJQ3Lpt8LlJ1ufOva+ikDyDf+ZXXTHd5/TW8m6Wed124lIQovBYpJ9a5zb9jyAsaUGkAY5ULC1UcPcGHZq42aTF6b6Qom+AN36WJCw6yKv3Bfm5d5pz2iZbVKmVknHuWzHlUvoCDkYrqCi0R1li0NsyoVzGvfbk5e/HiWD1HBo0LhaaoR73bIAPb6vem3o
 qMf2YuvO
 +oVxfADOGLPgilvD57o9KdlIloHeorAWu/THUEU0GSDp/+A6lg6RJn2iWxvq6XEPjpJWo/SkuysKceHi2Hw2ygyhl0LN5AVj1HyjcfuM7vztMJWJmXucX9VrEpcaqPA+2B1TNqH819dp5XXxZoZiqBQQQD4/ku+H39eYmiWiUnDnDBIscO4gs2xqDMl7ux+ZVN6HAy/O4hiamkCstxOBuOfz2Q1tXB6t3piheajAB3Tf4CLZkWSCXgzQu/ym6VdFk+2QMzXxbDJ1jLyn5uxyKrWdZhMYbMsolaKGY/NTqCsJ5lKGJ4mJvZG8ZCnMxk8C4q9IuJppR41gQS9FS5UUR1QMRmgdGXk2L9FzgWg52AuGMk//UQ42qAbOMOFEfH3aDHoQKcHpoGbShVysmYqrotbQgeVS7C+R8MVuqRCaV96DVK6xJmkDJAbYjnsi+0TVh2t6VWX5zPUCbCrVEmOuQI5w/UlUHQMn9OSI4LlmSC2fI0Nm75WKkoV/iUcsVItbfEcKm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the per-entry zs_free() loop in __zswap_entry_free() with a
single batched zs_free() call before uncharging and freeing the zswap
entries.

This activates batched zspage freeing, batched pages_allocated updates,
and size-class lock batching in zsmalloc for zswap invalidation.
Measured incrementally on top of batched LRU deletion on a 48-vCPU
Sapphire Rapids VM (2 MiB THP, zstd), the combined net improvements are:

- 16-class munmap microbenchmark [1] (256 MiB/proc):
  - shared memcg (1 proc):
    - wall time: -19.4% (18.36 -> 14.80 ms)
  - per-process memcgs (1 proc):
    - wall time: -21.7% (20.10 -> 15.75 ms)
  - per-process memcgs (48 procs):
    - wall time: -39.5% (230.71 -> 139.53 ms)
    - sys time: -45.2% (10.26 -> 5.62 s)

- vm-scalability usemem with the Silesia corpus [2] (shared memcg):
  - free time: -2.2% (1.35 -> 1.32 s)
  - sys time: -0.3% (474.7 -> 473.4 s)
  - wall time: -0.3% (28.69 -> 28.61 s)

- 30-process vm-scalability usemem [3] (10 GiB/proc, shared memcg):
  - free time: -87.7% (22.21 -> 2.73 s)
  - sys time: -34.3% (1691.7 -> 1111.6 s)
  - wall time: -27.8% (70.44 -> 50.85 s)

[1] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengchen@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNphUQnE9Bse-P5tHpQ@mail.gmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.git

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zswap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index aeca5af0ef5a2..26be27b5113a4 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -834,10 +834,11 @@ static void __zswap_entry_free(struct zswap_pool *pool,
 	if (WARN_ON_ONCE(!pool))
 		return;
 
+	zs_free(pool->zs_pool, handles, nr);
+
 	for (i = 0; i < nr; i++) {
 		entry = zswap_entry_from_handle(handles[i]);
 
-		zs_free(pool->zs_pool, &handles[i], 1);
 		if (entry->objcg) {
 			obj_cgroup_uncharge_zswap(entry->objcg, entry->length);
 			obj_cgroup_put(entry->objcg);
-- 
2.56.1.987.g2ec0ab4260-goog


