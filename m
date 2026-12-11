Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B1C6606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VE+kDbC0
Received: by kanga.kvack.org (Postfix)
	id 59D006B0617; Fri, 11 Dec 2026 11:40:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 54EAF6B061A; Fri, 11 Dec 2026 11:40:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 45FC16B0617; Fri, 11 Dec 2026 11:40:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1CBA16B0617
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:40:06 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9413880AED
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:05 +0000 (UTC)
X-FDA: 85532264370.18.CF80C61
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id E17F514000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VE+kDbC0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007204;
	b=gGmvNd2XeETAtRQqhFPelbuDZDDsvw2rTclZsu6zaa0JIQzgT0gef3ivc6uoQBRogDmcBz
	dauryGhhcEf6JjtNa+ubvZxEoJZG81IML+SoPPZEoVBb39CI3Z4XupZp3DlD5DlaSXcCLQ
	g+9A7AshAQp3jwHUhp2TT5sCgA5ldkg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007204;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/P0NOtsnE0H5Q1N0pGbwSq4tngYdAVUKiMHCrnTFkQ0=;
	b=avHcOZp2Jz1AafRTJaRzXpcLBh915Q9OWpJ+emWhc75LKlEIHRfsMnYD81BeHe0gbdd+oY
	7Mo0YiJnTZ9t/2B36FLYbsA9v4EALnVdp2hD7FW/5X79pbeIvXvSp5w0gIbcOCLywEf/OX
	n2h/U3J7x5ugoSg0ewSldrMO4sJShq4=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VE+kDbC0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 34D99419AD;
	Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF851F01568;
	Fri, 11 Dec 2026 16:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007203;
	bh=/P0NOtsnE0H5Q1N0pGbwSq4tngYdAVUKiMHCrnTFkQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VE+kDbC0QXfkg2+XE1vBEldfUJC4rXE6GaBRwvMWoJ1I86ECCrKhRYWh/TMUNZmQE
	 zKu3oBrIAmHz1Piv9TGC7XVsOqMD1tdbLKV+Tq0fDApRJuYFXBLJMkLHIk3hWk4nsl
	 bEtXGc8rHE0HR1236dIdDeJrSJMdY5Sy9BbpOgZ4aEkyE81PJ/LaT4jmpwzvzH/kjr
	 +TLC/1V8KEibwH5SSyFp4PFMQPuDCX6JIMdmJATc41/EoGZf0MUWHcmtU9egRogYIQ
	 ErPXsdBr6G361EMQjDQOl1xzQBCZ6l18eM4Z4rt+QYi7hm/LuJnNG3HLtg2lNKFnYb
	 aHVkp1nluPBGQ==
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
Subject: [RFC PATCH 03/10] mm: zswap: batch LRU deletion when freeing entries
Date: Fri, 11 Dec 2026 16:39:47 +0000
Message-ID: <20261211163954.2782889-4-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zfsgumsuxhoa7ns7g1mpsqqmbz9xospp
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E17F514000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797007203-920357
X-HE-Meta: U2FsdGVkX1/XNDf3v+jYrI3dFSS2JfyGN3X1LsuG1yKRN5jas8U3mTklro1hnfNN4p5nh8Epa3rmpVF6juENbjE1Gc/o6uhRdBtQapCVDIesW7ytf6EH8Puyoh/8acajhV0Qk4M0eV6ErwGMINN0O8TduFQ+OAnoH7DelNgG6GAUwOj8g3lxRZ+dQcxbVKE11s16y7742431bLMhVthmAXxBfXzsY2VYxpeLsIL/Prp0rMHSrOpM+whZY24sUTWLJssIm/49bL2XqZTXfO0gWSnh4FoevrcjEoPbNgtwqYI3yXWkmtJFstG9HIcSkRBUz0SLbXcdgBPLRXK+ECiFV4QAUzfr51wk2+bYCSp5445Ox5nzD7raix8h7aqt+J1b36lD7kCFbk9SsWvkWDKcKmSn+6uJihFALj3TrzrPuQ2ZmwTyGeKVqv1vC8bb36mB1SGYqi3eyX2FeNOX12QYBHf/2l4zYnKAPgf0bEZZMzFxZlme9Qv3MHooXCDNxlxfN0pt136YICFC7T2CZKeQHaWBGJgl1aE9nUkiRkqK4MqDREwWa8C4kxgrVP2EZbwRqfpW1kidQdDnJEIshoQEkkhyJv6kDRSqpE2AzEbGaqBp4DCCMpsm2nedMEp4d+cOJNDYEh9SN3xAyDSqOb5h4AQsLZC7Y4nIJe89N+mIpS5AZKZqr5k/ch3r4Eg4kiNaSL3gzlvkbziuIh4fOmL9QQ661HBcoItlXJLJBJWvS/hEK/APSH9RSg7x/mhcLa45gvs+6QeBPLI6dfijlUjxARVyjXqy0193jKPISUtv/oVM8dQJgSZQPQ8FSVUT8/6tWJhT4H4HLvZ7tIP2Z8Qnl6MCGzxVuNPre6LyQKVSRbCTS2YvfvRjJD4WZHxtOpWd6Y0qZBnDwIimmDYpNhKKCUUQIq2S0iWabToeibgc7h0D45yiZThKlwD4IFEoVDxydIurAStHNwNUWR/sKFk
 xW1iN88+
 3wwJX9Q6uUi1RkvROFANRMvvpB6osbqcwQGOgEXus6NWT9r2tmLy/uM/M7THG/+ksz92WgPISjs6rl597bCaYfXv83bSYthTx1G4XdDd9dpawg84/SR5FhGm15ZW0EnGhreTcTJgX287N5Wh/PDXabKwBuyABMOrmJSsLgJqOyU/bR5boVbPpXjacB7t2bpHrQGZj+IfCahWwTnASPmXI+QcduEmyC64Ii3qRIv3X+eXt1JizczqGUGUZ8yUWpN0y/1TQTn6hIB4Bwmqi7iXK2PaStUVc+PfSXUfwbhsMbyuZYUGCWSAFQmjf1N5Um0TOfMuBbBG8C2MnozY01Wy+4Q5vHnvHmK7XUxrPKo6DkIgrSeOOb2NlEu8fEJklJaEOiwg4MBADvFvl6N/gG3AZAlZJY72Lck+2QxUC6du+O6K52ey+Hsto5IfOd+6Qi9cVKfGcXyidVO6K2gQYnH1VxfORSZ+no4mLNAw/bhofJwfFKnj5Rnhu9l06f9nkbbkNqtHZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update zswap_lru_del() to take an array of handles and remove contiguous
entries sharing the same (nid, memcg) from zswap_list_lru under a single
list_lru lock acquisition.

Keep @memcg separate from the in/out @locked_memcg passed to
list_lru_lock() so that if @memcg was already reparented, subsequent
entries still referencing @memcg stay in the same locked batch. This is
race-free because reparenting moves all of @memcg's entries atomically
under the list_lru locks, and holding l->lock prevents @l itself from
being reparented.

Measured incrementally on top of batched zswap entry freeing on a
48-vCPU Sapphire Rapids VM (2 MiB THP, zstd):

- 16-class munmap microbenchmark [1] (256 MiB/proc), plus a modified
  variant placing each process in a separate memcg:
  - shared memcg (48 procs):
    - wall time: -75.2% (1216.5 -> 301.9 ms)
    - sys time: -75.8% (55.21 -> 13.36 s)
  - per-process memcgs (16 procs):
    - wall time: -17.6% (99.2 -> 81.7 ms)
    - sys time: -14.8% (1.30 -> 1.10 s)
  - per-process memcgs (48 procs):
    - wall time: 0.0% (226.2 -> 226.2 ms)
    - sys time: +1.3% (9.91 -> 10.04 s)

- vm-scalability usemem with the Silesia corpus [2] (shared memcg):
  - free time: -80.3% (6.78 -> 1.34 s)
  - sys time: -25.2% (632.8 -> 473.4 s)
  - wall time: -15.9% (34.15 -> 28.72 s)

- 30-process vm-scalability usemem [3] (10 GiB/proc, shared memcg;
  bottlenecked by zsmalloc class->lock):
  - free time: +3.1% (22.08 -> 22.76 s)
  - sys time: +1.0% (1694.4 -> 1710.8 s)
  - wall time: +0.2% (70.62 -> 70.77 s)

Write throughput in both usemem variants is unchanged (usemem only
measures throughput during the write phase, before munmap).

[1] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengchen@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNphUQnE9Bse-P5tHpQ@mail.gmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.git

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zswap.c | 38 ++++++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index e7394232ac774..246296c5baec6 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -719,15 +719,38 @@ static void zswap_lru_add(struct zswap_entry *entry)
 	rcu_read_unlock();
 }
 
-static void zswap_lru_del(struct zswap_entry *entry)
+static void zswap_lru_del(struct zs_handle **handles, unsigned int nr)
 {
-	int nid = entry_to_nid(entry);
-	struct mem_cgroup *memcg;
+	struct mem_cgroup *memcg, *locked_memcg;
+	struct zswap_entry *entry;
+	struct list_lru_one *l;
+	unsigned int i = 0;
+	int nid;
 
 	rcu_read_lock();
-	memcg = obj_cgroup_memcg(entry->objcg);
-	/* will always succeed */
-	list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
+	while (i < nr) {
+		entry = zswap_entry_from_handle(handles[i]);
+		memcg = obj_cgroup_memcg(entry->objcg);
+		locked_memcg = memcg;
+		nid = entry_to_nid(entry);
+
+		/*
+		 * Keep @memcg separate from @locked_memcg so entries still
+		 * referencing a reparented @memcg stay in this batch. This is
+		 * race-free as reparenting moves all of @memcg's entries under
+		 * the list_lru locks, and l->lock prevents @l from being
+		 * reparented.
+		 */
+		l = list_lru_lock(&zswap_list_lru, nid, &locked_memcg);
+		do {
+			__list_lru_del(&zswap_list_lru, l, &entry->lru, nid);
+			if (++i == nr)
+				break;
+			entry = zswap_entry_from_handle(handles[i]);
+		} while (entry_to_nid(entry) == nid &&
+			 obj_cgroup_memcg(entry->objcg) == memcg);
+		list_lru_unlock(l);
+	}
 	rcu_read_unlock();
 }
 
@@ -802,8 +825,7 @@ static void __zswap_entry_free(struct zswap_pool *pool,
 	unsigned long nr_incomp = 0;
 	unsigned int i;
 
-	for (i = 0; i < nr; i++)
-		zswap_lru_del(zswap_entry_from_handle(handles[i]));
+	zswap_lru_del(handles, nr);
 
 	/*
 	 * Entries are unlinked from LRU, but leaked: zsmalloc may still
-- 
2.56.1.987.g2ec0ab4260-goog


