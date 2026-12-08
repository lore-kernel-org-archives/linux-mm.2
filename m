Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44421606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVR1qAz/
Received: by kanga.kvack.org (Postfix)
	id 1352B6B05B2; Tue,  8 Dec 2026 17:26:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10AF16B05B3; Tue,  8 Dec 2026 17:26:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 049A06B05B4; Tue,  8 Dec 2026 17:26:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D8E236B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:26:04 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5E2C980117
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:26:04 +0000 (UTC)
X-FDA: 85522249848.13.CA93F31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id CF38E40007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:26:02 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KVR1qAz/";
	spf=pass (imf07.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796768763;
	b=lD27mN8LU9IpfVnOwzOxXjQR/4OK67AcKFhkUERHygJKRMWdwkphzTKr8Ou0Gi4dTcHUy+
	C4KY+tkKg7R5016MJKVRdYNnOomg8APELNXgFvZ9Gg+zaKRA0mvZyIHSIsCSBYBeYQiJej
	wG5RMf1Ae8wg5NyU4TbttQJ5xA5u20I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796768763;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=hQSdqcZhlqScz8ABDXQa4Z08geWUp3eS4Q/NDocHmjg=;
	b=qPR0HRbLodQqTjgxGIUFl48LcWtox4JXMlCY5iN4knjmpLAh+wTX4N23o5Nz7s3n8OQ9B0
	Gk7F/L4F2diRUgf271YVslZMdmCiREnx0kV8jCWhAvy+bKBRcXanHdAaHxHq9Dka+bAat0
	uAq6jnbuibrJ7i6NNMVKeXQknTDwCg0=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KVR1qAz/";
	spf=pass (imf07.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 14F5E449B9;
	Tue,  8 Dec 2026 22:26:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6576D1F0092B;
	Tue,  8 Dec 2026 22:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768762;
	bh=hQSdqcZhlqScz8ABDXQa4Z08geWUp3eS4Q/NDocHmjg=;
	h=From:To:Cc:Subject:Date;
	b=KVR1qAz/f+sMfUC64cyEiao8qWzkVFma3UN4fip5jco5Lo2xxdqFX7O1EMQ8VDe52
	 loTWzUSVvnkZLTQQUmtgEuaZZ90BjM7JtCe6qOyFUgvd7VjzXTwXFU+dtGWM0x6OPM
	 DMyE5aoTWykgsXL0cfTJBaKqB572IpkwHBQRRJ1/VTNDBFecOL8KyIuaYrc3H0Vk4d
	 C7o1YJdwYX50D0hYysquJSsuCb/fKlw3rWKsm/jLQ/yTRMviPKo5WtjYN9n5oLkHGW
	 UXMmRB0AJ0e3qVB+WBwFWm+6z5jKEje1t0IHXyA+EkwjbGwMA5LQjQOHEcDN70zpYC
	 jKqw/lpPbV8hw==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 1/2] mm: zswap: Rename mem_cgroup_zswap_writeback_enabled()
Date: Tue,  8 Dec 2026 22:25:53 +0000
Message-ID: <20261208222554.1468689-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zae4336ha9zm6hwn7xmwczszy7aoccai
X-Rspam-User:
X-Rspamd-Queue-Id: CF38E40007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796768762-590609
X-HE-Meta: U2FsdGVkX19bkFdJHHeqbm8hCQdU0TgfiJBBf6M7xZGh5ZJZMUJpodcBjDmMUz7mku1Zu6UE+pnrsRWoH+HdhYFhCb3vx20NbkFbM4e9nNoay4bFQ2KkTt3Ug0SZflhIgbigeBfKP9qkS1azbBSbXbmxr7uskNMv8eBBo0KOPowaxGPpv+CQfhYjE7on43czOhG3eZbbPpIGtw+tkN+Mh5SLLIOBFWr89A7JJ7U2U/aLFWl7wqRfRyfZg6vRqlqqzv/64XegLBB3MdEe1t5V/wsE5qWPbbTT8pIi9SSIWYPpxNrDrAOKy56tORCfAFqNQjhPzpKA2KkSqUTsOXBsqD8+h6ibaNSH0BQOH6ewxcSx16AVvq+h7eQ/gZDF7Ag5J6zvwZI6l7uHF+2lYrC7PwjAxu9dXNddKsJQp9bm78wSXSEfIC703qaQ3s7FGTl3oQ92kAtsn3j8vZoGjROU+d9PvdW7Q0Sb57r5mhCl4lYLtr5JGVhQ/vw1C3esVdcFGjlC9j0ocRAunNEx1weJZc3AHCI03MEhCCmc4IXrcaDVDpvSyjM+MjGKWJLJ2bFeuRxi+H+lntq9nIHuyq4VimWgm0J3qKF5XQyvr2wj3XuxC9uy/rgslbj2jMvEwHwqvqE4U2840R83BhriyROHhlWEGK8Ww69kcMXPGTV7O0jewkZDcqzKiAN5ZEvqC9OvdeDprCbYbg+8PCGfKwvW4b+kwX1rGebJixIv5+scgEHWfSLltRw/hEr7vxVI/UdvWJemgmJn9WEt5THg73QKuQUV/I/Ev30Ee5AxZ3QtkSRHGfpVYcXyBqNSbjiP0+7Uv1VaqHyvt4QQB0OGDzkP/UxlNhyQkwu0knMQzZeZHNn5tK3M2EWUusiHl6GZbMZUmt2ZxHF3obV5/tyqSvG4OQBRK/aS9a+DjG1FyTqmb6FrpI9FY7VZOo+GDQv9i8j0tN/CJUIIkJvwB40Sa6I
 /4XJeDV6
 LKNOZLz293WEgndrqR/ZpqU7RICe3teXK7AQomFmVBFzv5eAtcJ3lDg5qinKeRdjgVFTZv+aCtnf8T6po6xbFMEdH4UpIkcSqnhI5tabBuyrovB/Kc3BR91u2pM7ML+Qoqrd8F/Ts+rjGM2ixhvKlapr7sproPPrkRxzWp9ezKpH65H6Jkp3NCkfq5cEyMK7rPb2JfZ53R9DBBWGQaY/MZ9GKYc1GvsXEJQ1fQLcBhjhFJW84qYueqOwiq2RL7h4dvw4bmyOkw/3UfP0utomWpYHquajPZ8fO5yXPklCLD5qr//2O9XqkQ4XIIaRgYpp7C0Xmlq+ct5qSmhq1xOEOql/9ivzeyeQaMi6Ksqd4Swsat5eGBZSzjyfOl3Wbx3LwjVTIGoDQFn5lMbEMDov7U5Y3x8W9lTIfdEOBfrqFza3wqffn2hJ4NRZ5UR1eQ9ppCVwNA/hLak9LzN6cvexzPAoSx0LHFiDAZMrb3fMZZFOkH926R8ELIFun02IYt8o6WxKG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation for adding a folio_*() variant, shorten the already long
name by replacing the mem_cgroup_*() prefix with memcg_*().

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 include/linux/memcontrol.h | 4 ++--
 mm/memcontrol.c            | 2 +-
 mm/page_io.c               | 2 +-
 mm/zswap.c                 | 8 ++++----
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 72a2a385b3570..fe2381f858348 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1954,7 +1954,7 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
-bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
 #else
 static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
@@ -1968,7 +1968,7 @@ static inline void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg,
 					     size_t size)
 {
 }
-static inline bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
+static inline bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 {
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	return true;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074ac..17b33f8a14465 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6431,7 +6431,7 @@ void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size)
 	rcu_read_unlock();
 }
 
-bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
+bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 {
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	if (!zswap_is_enabled())
diff --git a/mm/page_io.c b/mm/page_io.c
index 12deab296718d..0d2bc0037b96a 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -252,7 +252,7 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 	}
 
 	rcu_read_lock();
-	if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
+	if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
 		rcu_read_unlock();
 		folio_mark_dirty(folio);
 		return AOP_WRITEPAGE_ACTIVATE;
diff --git a/mm/zswap.c b/mm/zswap.c
index 811e240d71c8e..19aea0d90fd2f 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -938,7 +938,7 @@ static bool zswap_compress(struct folio *folio, long index,
 	 */
 	if (comp_ret) {
 		rcu_read_lock();
-		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
+		if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
 			rcu_read_unlock();
 			goto unlock;
 		}
@@ -1285,7 +1285,7 @@ static unsigned long zswap_shrinker_scan(struct shrinker *shrinker,
 	struct blk_plug plug;
 
 	if (!zswap_shrinker_enabled ||
-			!mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
+			!memcg_zswap_writeback_enabled(sc->memcg)) {
 		sc->nr_scanned = 0;
 		return SHRINK_STOP;
 	}
@@ -1313,7 +1313,7 @@ static unsigned long zswap_shrinker_count(struct shrinker *shrinker,
 	unsigned long nr_backing, nr_stored, nr_freeable, nr_disk_swapins_cur,
 		nr_remain;
 
-	if (!zswap_shrinker_enabled || !mem_cgroup_zswap_writeback_enabled(memcg))
+	if (!zswap_shrinker_enabled || !memcg_zswap_writeback_enabled(memcg))
 		return 0;
 
 	/*
@@ -1405,7 +1405,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 	int nid, shrunk = 0, scanned = 0;
 	struct blk_plug plug;
 
-	if (!mem_cgroup_zswap_writeback_enabled(memcg))
+	if (!memcg_zswap_writeback_enabled(memcg))
 		return -ENOENT;
 
 	/*

base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1.987.g2ec0ab4260-goog


