Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 223BF606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 08:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7bxH41e
Received: by kanga.kvack.org (Postfix)
	id 96D0A6B00EF; Sun, 13 Dec 2026 03:44:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91E506B05B1; Sun, 13 Dec 2026 03:44:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80E0A6B05B2; Sun, 13 Dec 2026 03:44:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 56F326B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 03:44:28 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B9B55120D85
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:44:27 +0000 (UTC)
X-FDA: 85538323374.16.7EC4588
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 385F1C0002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:44:26 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B7bxH41e;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797151466;
	b=JLWesQm55ZAmGnznjTrqSSUA/MFONVsi6N7KJ0Ogd1HXTwFH7fAq24Zn6CmBDCOc8M+35+
	AQZ5+18vqdMC2qBHkM44ySgFs/Z/rrb9HQMxMncg8dxMsWJledsHQJOXe8+eeTadRX2NyA
	M+Fm9N0ZncBeCxlLkzO++adBBuuLq/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797151466;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=fhaulEO4wBplOGhvEz7SbdmVM1AvUt/FtfiMdj+B1/A=;
	b=qGTO/P7QRNPfvAS6ss0VTIItaKE3lBgkvoMP3DXpQ+IBJKWllEgTEvl9FzJgzyUtl019Ey
	uo2BRyR9yTJ6398kXIuuuiFOMpG8+opd39VSKbnlW5Tww8GGwgRyVUBZaMPSm75Yk0cswj
	wqWcdNp5gKQHeGgi82JekOqeAogoJI8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B7bxH41e;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 54A7D611C4;
	Sun, 13 Dec 2026 08:44:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0DC1F00936;
	Sun, 13 Dec 2026 08:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151464;
	bh=fhaulEO4wBplOGhvEz7SbdmVM1AvUt/FtfiMdj+B1/A=;
	h=From:To:Cc:Subject:Date;
	b=B7bxH41edblF2nFiy0efS0TI41kaczWDpQ8dDW+eBcm9FqTs2wCi6Sn0PD+txZFdg
	 J6qGMSayio68X4Luyhue4nCFhCHTp/Ivv50e/KFMzQ0hmL1gkk4UpmtidedkiUu4BQ
	 uSAAlM/H+quf44o5n/GY/ISsVQHr8lG4RMvtbTYMj3afB32NMl3YyICMSNWxVdD9q7
	 dOV038FoDc4eO/RciYMnjdT1AXOu0dt2zmtGnlJ3GPSjOFVjnAe4UowaMaU2IjviwF
	 IqFAbuYlDL99QVDzRCy+Hndhly8yX4BL8S4FzUp/sDyazJzJh2uogF6WG8HLjQGoXO
	 UzoszeOaaUbKA==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	alexghiti@meta.com,
	cascardo@igalia.com,
	david@kernel.org,
	nphamcs@gmail.com
Cc: baohua@kernel.org,
	baoquan.he@linux.dev,
	chrisl@kernel.org,
	kasong@tencent.com,
	kernel-dev@igalia.com,
	liam@infradead.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	rppt@kernel.org,
	hanchuanhua802@gmail.com,
	vbabka@kernel.org,
	youngjun.park@lge.com
Subject: [PATCH] tools/mm/thp_swap_allocator_test: Also print swapin counters
Date: Sun, 13 Dec 2026 16:44:17 +0800
Message-Id: <20261213084417.36803-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 385F1C0002
X-Stat-Signature: axo3wzxhs4xj9xqo71frqdr1i49rs83i
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797151466-272488
X-HE-Meta: U2FsdGVkX18aFwNMDjD3w1WigK/PtAHnjWJfSCcG8nteTQdPlAHC5CGyZgwcuKp6OOxhek609v1Y/NK1y3fjXVcQJnZr4YohutZImAEtMRG3lUjlJbFy1pCGn4pLfG7RfFTA+DZIblzrUtRmrIuSb3fgN+PPQ1kpoO9TdAEObI1DHXDGqCSB5/JPpw+rUqqD/iAk/La4ymGlDKX+ft6SNOE/ewAvGqJPrYhE3mMjOJT6jVcrFpJ6nSjtIAOi3RKfdS8f/zamvTh7cwcVCbp/TB/RKNWq09xj6moksHKu9Ibzto8rc0GrigehUHthZE5Bg9fcHqWXgR0VcIRgAi0HtAjE4tKCFBfQC8rHXBRX6HZWBjGt6hKtQ2TesFX/SjJAWmc95069BMNH0sUyC01GhMzaC+C18WRa82MqSsPuCanuUslqe9PMtnxd7M0jVHEL8LfvvHnnuArHbRFRM+xftvG7MgDhnKidoh4LjWnXFP8q4KTTOZqppv7eNSuwPFpsWiUZWI03fweQoPwdXGrQyEWoXzw3PdzYTdpaCBqT4b9tHnCpzaByZ/bOfSjkghqEpREa89aefgiBbeJyTm1M/jelXct5zzpM5yQd+SqrzEXlj6e+svuQe+QOz9+gHW/HcOE7FQ4OX40CDE6PyY+o19sQK1TKIGS5p5tdyMlFe0C/VkjoFg5k0lhaggfaDc60DKKagJ87X1msjHmtxgFt7YXYS43UUu2M36LJClo3BXDDmRrDMwtIVbgq7reSEiknhw/1zZZGDjZH7KPSJzhByxmZCO0AA01tXz5GBVaAsNqfv+kZyXy+scgQhuk30SFAk1yCo0GXrvoQeCLMXFP75xUYH9W08SBRTDy4ekEHFhNyFruZmM3zH6/qURbRVAgaN3eyj81nTwIb1UXTUcIFP/CcEsiSYv6rHWVbV5LUwAoHc+PIqM2SxM7BXjyRk3L0/Xm/seQ0h4kDU4Jo1VD
 JJlk1e9T
 o6NoXK7VRhzgkj1//sKBo99yECibtpVH1VGd1dGSbTWggna06lLRIh8UjE5Cy8WgAg8IlzmohuTLr2u/NjdCmUDhMlVG4dHO+Iq1fBj/3KIZwRgzmS9PzW42TrBiruB6eCsQuH7NGlxl9N/+R0UCWMuYd3RfGtJMEbJxg7hMkB5ovAI8kEhc8GsXZk8hApra6G5hIZAs/9AzOuNvbWdEV+1ChzqLhlC4DuYZw6u0o9Dr2ThN1GiP4qXub+J6E+YsFw1kJVaTwQXHP6fcFPSBWH3HaT1JF0FVqOj1gpGj+1vqMNC4Jl2JnT2dPCKMdK47yMyuKHfSKJKPRoxllXL1dw71xBv/gTLAMWRMUuqgJoIet5Xf8U57VwK3tTHcwwCWshoqpEFHnNoa/DPDi5w2ACOFhjXyRTTlBOLJ3QDru2Pkg1SJemsTXLaVgLfSKptDEGJ8XzkgfCsbNzBwkrO8HtFcX2OFvIqkAn/3uYBLF6rf91nD02Rn9fcLrfX1YoLDOVp1a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A major benefit of thp_swap_allocator_test is that it can generate
swap fragmentation in a very short time, whereas a real system might
take an hour or more to reach a similar state. This makes it useful
for quickly investigating swap-related issues.

We recently encountered such an issue [1], and I used this tool to
quickly verify whether large folio swap-in could still succeed with
THP_SWAP disabled.

Print swap-in counters as well to help debug such issues. To keep
the code compact, also simplify the existing swap-out accounting
by removing unnecessary intermediate variables.

Also explicitly check that the system page size is 4KB, since the
test assumes a 4KB base page size.

[1] https://lore.kernel.org/all/20261212035142.88062-1-baohua@kernel.org/
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 tools/mm/thp_swap_allocator_test.c | 62 +++++++++++++++++++++---------
 1 file changed, 44 insertions(+), 18 deletions(-)

diff --git a/tools/mm/thp_swap_allocator_test.c b/tools/mm/thp_swap_allocator_test.c
index d4434df3dcff..d102d6d3debb 100644
--- a/tools/mm/thp_swap_allocator_test.c
+++ b/tools/mm/thp_swap_allocator_test.c
@@ -44,6 +44,8 @@
 	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpout"
 #define SWPOUT_FALLBACK_PATH \
 	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpout_fallback"
+#define SWPIN_PATH \
+	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpin"
 
 static void *aligned_alloc_mem(size_t size, size_t alignment)
 {
@@ -116,12 +118,39 @@ static unsigned long read_stat(const char *path)
 	return value;
 }
 
+static unsigned long read_vmstat(const char *stat)
+{
+	char name[128];
+	unsigned long value, ret = 0;
+	FILE *file = fopen("/proc/vmstat", "r");
+
+	if (!file) {
+		perror("fopen");
+		return 0;
+	}
+
+	while (fscanf(file, "%127s %lu", name, &value) == 2) {
+		if (!strcmp(name, stat)) {
+			ret = value;
+			break;
+		}
+	}
+
+	fclose(file);
+	return ret;
+}
+
 int main(int argc, char *argv[])
 {
 	int use_small_folio = 0, aligned_swapin = 0;
 	void *mem1 = NULL, *mem2 = NULL;
 	int i;
 
+	if (sysconf(_SC_PAGESIZE) != ALIGNMENT_SMALLFOLIO) {
+		fprintf(stderr, "Only 4KB page size is supported\n");
+		return EXIT_FAILURE;
+	}
+
 	for (i = 1; i < argc; ++i) {
 		if (strcmp(argv[i], "-s") == 0)
 			use_small_folio = 1;
@@ -167,16 +196,14 @@ int main(int argc, char *argv[])
 
 	/* iterations with newly created mTHP, swap-in, and swap-out */
 	for (i = 0; i < 100; ++i) {
-		unsigned long initial_swpout;
-		unsigned long initial_swpout_fallback;
-		unsigned long final_swpout;
-		unsigned long final_swpout_fallback;
-		unsigned long swpout_inc;
-		unsigned long swpout_fallback_inc;
+		unsigned long swpout, swpout_fallback, swpin, pswpin;
+		long swpin_4k;
 		double fallback_percentage;
 
-		initial_swpout = read_stat(SWPOUT_PATH);
-		initial_swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
+		swpout = read_stat(SWPOUT_PATH);
+		swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
+		swpin = read_stat(SWPIN_PATH);
+		pswpin = read_vmstat("pswpin");
 
 		/*
 		 * The following setup creates a 1:1 ratio of mTHP to small folios
@@ -213,17 +240,16 @@ int main(int argc, char *argv[])
 			}
 		}
 
-		final_swpout = read_stat(SWPOUT_PATH);
-		final_swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
-
-		swpout_inc = final_swpout - initial_swpout;
-		swpout_fallback_inc = final_swpout_fallback - initial_swpout_fallback;
-
-		fallback_percentage = (double)swpout_fallback_inc /
-			(swpout_fallback_inc + swpout_inc) * 100;
+		swpout = read_stat(SWPOUT_PATH) - swpout;
+		swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH) - swpout_fallback;
+		swpin = read_stat(SWPIN_PATH) - swpin;
+		pswpin = read_vmstat("pswpin") - pswpin;
+		/* Estimate 4KB swap-ins assuming no other mTHP sizes are used */
+		swpin_4k = (long)pswpin - (long)swpin * (MTHP_FOLIO_SIZE / ALIGNMENT_SMALLFOLIO);
+		fallback_percentage = (double)swpout_fallback / (swpout_fallback + swpout) * 100;
 
-		printf("Iteration %d: swpout inc: %lu, swpout fallback inc: %lu, Fallback percentage: %.2f%%\n",
-				i + 1, swpout_inc, swpout_fallback_inc, fallback_percentage);
+		printf("Iter %d: swpout(64K) %lu, fallback %lu (%.2f%%), swpin(64K/4K) %lu/%ld\n",
+		       i + 1, swpout, swpout_fallback, fallback_percentage, swpin, swpin_4k);
 	}
 
 	free(mem1);
-- 
2.39.3 (Apple Git-146)


