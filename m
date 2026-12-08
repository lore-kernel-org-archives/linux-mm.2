Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72646606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlUwCi5H
Received: by kanga.kvack.org (Postfix)
	id 37C3D6B05B3; Tue,  8 Dec 2026 17:26:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 353626B05B4; Tue,  8 Dec 2026 17:26:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 291136B05B5; Tue,  8 Dec 2026 17:26:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F11906B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:26:06 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 70512120244
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:26:06 +0000 (UTC)
X-FDA: 85522249932.10.5748BB3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id C0B0DC001B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:26:04 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JlUwCi5H;
	spf=pass (imf10.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796768764;
	b=lzI++YQyBtyd4oGytTBipGeZuq/0OaQOc2LK4PZoFkwP7ktYEyiLyDnyc95ClYqIXgspJy
	ql8hSiakKaTQ/dDDH3gK//y9PiAkEoog/uG69g2zt+SH5d90cWcItbVpVH+UMPuTyjyLHc
	Z/Ckdjw+pxlUS+LvWeCUsbN3WnSMtJY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796768764;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4XEKHZgawJKoXVJNRTUcZJ2b9LEJKKjfdCS4p9DZOKQ=;
	b=humWBr1jWtg4PUqFRCG3/7uGC8GnQGW/QIH+XqLiVNJXu9qObuQ9erDm2YJ2PFNTmJvSnS
	/KLa2AqQiA9xHW1WHlkDwrGjaR7baGx0X15dVk3AEO1yWKxJ0bZJaJNAn3gCDaqIAzX+Cg
	Amljg5kifOPLsFt/8PPy5gHf6ExqrLY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JlUwCi5H;
	spf=pass (imf10.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EB412611FA;
	Tue,  8 Dec 2026 22:26:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 206B21F00936;
	Tue,  8 Dec 2026 22:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768762;
	bh=4XEKHZgawJKoXVJNRTUcZJ2b9LEJKKjfdCS4p9DZOKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JlUwCi5H7/z+r73S8vT6g1s3MgL4HXdRgRzJgMPFKQ7gGXHWBxIZES7hEvhohZT4w
	 fkHcoY/Wzt/J1LgzEPfMWVI866XuacYSxl+eN13djnNiVf+KOxFpbFfGIm1PUvnHdO
	 IUdHfk9zyJDjZeGQwVX991h/2bEs21WLKrMtjA7GZ9UxqoPrfzRm33L1RYba5snxyG
	 4m0+XtWiUry71Ox/f0iLP11YnFMQDYGnNgGtZE1Qhtmf41sI1at0+UMypDN3eH9dxz
	 WV+1+gNJ78CqYZvrJ4ic5CAgfpmmlaibYr+TPJCwOg6COpu3+VNog7kx/rQVElJXDu
	 sUSsGKAtRbzKw==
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
Subject: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
Date: Tue,  8 Dec 2026 22:25:54 +0000
Message-ID: <20261208222554.1468689-2-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
References: <20261208222554.1468689-1-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C0B0DC001B
X-Rspam-User:
X-Stat-Signature: kz3gweq4koy1poinai1z4bazyxfswbys
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796768764-516826
X-HE-Meta: U2FsdGVkX19lVAllMTM6lnZqTjT1z25KqWE0T2+QVEyb3NTVPGtWuMgxN511PTwoafBe11/8EVx7uTeXr0VGH1hi94512FKySPp+j6shIPt4pUtsY8TEk72pfd29cHUEWvQzJQeT9lS2xWpftQp60iG1GEg2K0LbLObUz2rI17YcV4a9jofTehTt/HgYFl08jPQz1TGhB8JEOG+uTM/85JcezSMynkRWyFGueXV4Wx+k5hsT8+/fguYqHM00JR6AoungaVaC+h3w7oMEk+YDcRBEd6npIdaU0q4W/th9NU2fqH1INKPjhdrGKBuPC1cTnW32Ys0LKFu2rNqrcilIiUCRR0URH/19iS69/Au+Df9Awrf5Ea75Ex0dJY7mSSDYE7jaF3qBld6ttgcbbdcQVvyOTCC/oHnw9oLcpuMjOsew3G9ofvNYH9KXy1zR9aIDAp23dkB7ScWTbeMdJf05uD1dwOL0DypuZyLVWd0U/lOTMgB1JB0rg+Z9wuQ2Fj2368LiS0AZuK6pW+kq6CDW2wtCAH/POejjGExgfyv94Pl2SnkT5MNDwTtEJzN+3ViMsO7v7aH2A4B6YgbnUdTqS7bnhktFc5Q10btUezKC3uAbnm5MagKubZ57rVI8tJrP9tqSb/V/chPcaN+nMzYN1bKMQzGaO45yRpYsIvw9R/T+UhLBHiXfcy9fZDdcfdhZZ6CsVjY69YyAjZjOZrBLH7R3YCmxOj6+VRTK7m9XhQAZx+jJU9+uYx46ONwmKC3Nq2l5/QeDMg+fh7jQiySHPI/5db8OFoLiF7ZUxIcSelJYAQDwAaM2/UdCJHi5QMnxKBcwLtaUcZcRqo7mA0Uo97YcaTr4dca6WgNTr4gbCaK59P099ieNaxpneWF9z4M2ukxmjyCsdNhtRyJpcu1waVVIIZaiN0zDR7dRBnDLGNRcSTGooEX6jnwbWe3GQYfyxh4+uSCd7JYRpeUgMfG
 PgUNDpAF
 Esv6gSc4fZxpcgGQPpBKfdl/Ac2LTAFF0z42bx8s9M3NEVyfQoFNHSpHhjpVUUhf06LHkESw10v4WlEPoh6fVr3afE+aVZGr4udJhkxNQ0XhkstHfpZnIWZQry/aAyFkrtqWUP6aw69rho6N2Q5NsJ78udN64Rumnb5on2EVlaINF1t2KYB1aYQKVpDhlcReprBimdE8+CL3JpJHG4bzGDBUCeO8aDHsjAnsmsPCwhgKIJLoXtOilX+fa+o52v0bLrOSnpu5czY9CSKedKrr1ZxRKq7F+HJ6s0uigyMgrkJ8BEZDbam+ZQXihIlxzYynrYv03YAhpPBUvK0ChIbWnbSsw5lQXPeVEgdkuJ/KxOyFjTqjSBr9VdTEZIzmtaSd0k6OiUWoERPKMxmjZjicJ9NanG/d+xHUQ2UOQiWnTRqeTa3OiPit31HWjxPgiDAQb+OLezMouHkdFOLu0xKSvOWBGQ+46ghow1s00JvLI00dAAIUmJ366pRmINE6mEDncH0qf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
lock only across the call just to pass in folio_memcg() safely, which
leads to annoying to read error paths.

Add a folio_*() helper that takes in a folio and takes care of holding
the RCU read lock.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 include/linux/memcontrol.h | 11 +++++++++++
 mm/page_io.c               |  5 +----
 mm/zswap.c                 |  7 ++-----
 3 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index fe2381f858348..c0833d853da1d 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1955,6 +1955,12 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+
+static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
+{
+	guard(rcu)();
+	return memcg_zswap_writeback_enabled(folio_memcg(folio));
+}
 #else
 static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
@@ -1973,6 +1979,11 @@ static inline bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	return true;
 }
+
+static inline bool folio_memcg_zswap_writeback_enabled(const struct folio *folio)
+{
+	return true;
+}
 #endif
 
 
diff --git a/mm/page_io.c b/mm/page_io.c
index 0d2bc0037b96a..065043fc48b2f 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -251,13 +251,10 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 		goto out_unlock;
 	}
 
-	rcu_read_lock();
-	if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
-		rcu_read_unlock();
+	if (!folio_memcg_zswap_writeback_enabled(folio)) {
 		folio_mark_dirty(folio);
 		return AOP_WRITEPAGE_ACTIVATE;
 	}
-	rcu_read_unlock();
 
 	__swap_writeout(ctx, folio);
 	return 0;
diff --git a/mm/zswap.c b/mm/zswap.c
index 19aea0d90fd2f..7e580cd9c812d 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -937,12 +937,9 @@ static bool zswap_compress(struct folio *folio, long index,
 	 * to the active LRU list in the case.
 	 */
 	if (comp_ret) {
-		rcu_read_lock();
-		if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
-			rcu_read_unlock();
+		if (!folio_memcg_zswap_writeback_enabled(folio))
 			goto unlock;
-		}
-		rcu_read_unlock();
+
 		comp_ret = 0;
 		dlen = PAGE_SIZE;
 		dst = kmap_local_folio(folio, index * PAGE_SIZE);
-- 
2.56.1.987.g2ec0ab4260-goog


