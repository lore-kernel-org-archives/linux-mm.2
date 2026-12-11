Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6B0E606A688
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRN2vvFt
Received: by kanga.kvack.org (Postfix)
	id 1CD4A6B061B; Fri, 11 Dec 2026 11:40:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A3916B061F; Fri, 11 Dec 2026 11:40:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BCA56B0620; Fri, 11 Dec 2026 11:40:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D4BCD6B061B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:40:07 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2E02D120AC0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:07 +0000 (UTC)
X-FDA: 85532264454.17.88CADF0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 69CAF80011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:05 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QRN2vvFt;
	spf=pass (imf30.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007205;
	b=hq+26FmFG2kVx+nPqeo9HdNoyC5HrXm96++0HtAf4SMFUV6x9VluhRkPMUcENffkIJD+Jd
	vscnxIbeGQQfB3JSdHuyOr90ePd0jZ/s0ZHEYzoeWXYf0ICA1Zqvk88u24Ui9qh7aQ8XLk
	5q+SGKEvWY33YfU1fY/F/Jt4n1PHofM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007205;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bdKXjDQWGYunhbY8VMW8W+GxglVXHbM8oRn8mdhQVfM=;
	b=3EHmWd5VV1Kg0w/u1N1DFwKJHW/LUVMQtVCsjEOgXJrBFFWjQcUOFFUaieo0kdCESBUwo+
	ys9AbOvakhOmymhhTSwhu5nX80DnW78m8UrXGCdBbIlceuNw4qb1I1jj5rWY2Ms+oriu1V
	+xXR9J3IkjQuEP/5IhZXR/vKdPL3NkI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QRN2vvFt;
	spf=pass (imf30.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6723B447A7;
	Fri, 11 Dec 2026 16:40:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51BF1F01568;
	Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007204;
	bh=bdKXjDQWGYunhbY8VMW8W+GxglVXHbM8oRn8mdhQVfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QRN2vvFt6JgvY4juXIsS6KALTo/LB2plh3/gHf/ziKYcsRoiM86pHL+tLGN/Hcs3R
	 AdDdiVOcIQB7gQhWpsJCdMXRtGq33ifnkRpGu++cJaAknXD6TyZ5P6XFs5cqkYD4Io
	 j0c4VwjzByv6ps6eCZ9y9v+7X3EwQWuVJqHPpespiXc76GBiKg6ooq4PwFNyEm2pLY
	 YegA8hun6lFwotCw7ji0YnuV4kwP8/aYh2nAlPt8hIdO0DilQQ2jtNnCpo+SuLkrNh
	 RaWKzspM5p6rqLudrme9IeiLML9xy7us2T849gUTfbxxPRRBEx9JuWLVwgp8x/z29E
	 KGVpiaQN7s88A==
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
Subject: [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
Date: Fri, 11 Dec 2026 16:39:49 +0000
Message-ID: <20261211163954.2782889-6-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 14fbg6ner8jnt1oqk9j76on7o36cse7s
X-Rspam-User:
X-Rspamd-Queue-Id: 69CAF80011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797007205-823843
X-HE-Meta: U2FsdGVkX1+3Jblr2R7rUc5LRZ9BiNYN3gEJsaRpQPNW3TOKDi9cQQC50ZmuN8NhR5k2ezzkeGXzid+14WM1FcPY0zGRJ1W7HIJcbKPUf7+cVFhCd0wqJJLt3SBbJTIbaILAiLJjpLYupogCHw8nvMgn7PJ66I7487BCrsgzKZPL24Xr/ANywa6SKGxnQLv7cbSKqZAOovNFwsktrEq7usN8UXiv3PhVPhpu4baOLZ8q8KgLtzIDVtz33bSeDJ5y87o5F0cw+zSBQZam+PxScEKRxrCDA3vk7/XG4RdkwVDGE5VHySYaNnST3WHQAYwzjcPtF8y5YLisR6WS7MTWtY16d+KcIgwyXgB4LZemuGrTB4RneVqSp0w0BPddRk7/FyYlIDoL2RwhKUELggNlkxJHh4bHzClMFMXC/fCy9YzmMK1/Sta2xo2FiKhJdDW12JZawUEUv+eZoLIt/qFf8IqcoyJR0ZR1l6RDhJyojkOfC3jKZcrfe4XDcKQvZemnDs8ndlP1yycmGMMFU9ueDR8qJok8yNe2g1PYuh98Dg4IMJbn+xbdqqibatedxSyTQLBruudUrMdwVT0Dg5LRmWdh/FEjxB0V7A7ySwHlXbjRfSFYyNATcRTFbpkkGTj4UzrYZ4Oyvw3u+ZkQkcrLhHFsv7Es/jMsijMyV7f3lvvzvsP8++YyDTCbJvEzQEdZ2kDI0tkqK/5SsCM8juO1bBxodx6rNGjZGMeDTXduAqiSgIEy8Tvkc0c7IxI1jdmxSCwsWeDji77ZIkoMcjN4JaUN+m6dFfNeyA57TPkxqWA6nxhIp8H43ZMmCOonA7+8gQ66xMyQ1lK8SxhDtQcuNQzNfNiijS5gv0dGizP/p07eSp1L9vIttN7bf6wPSJSiTZhB8CR+rDBdCbNikUMZ1BwffP0DD8luwb2BsQct96CrdT28r3F8zbxTRTyIkQLNLgJA/p175oJ0KrbwOrj
 x5+6H+Vi
 lWSqDHCN0C6WcBkOsk2aovG0vjjvsuSc4XIXr3WOocK1xe5Lg4/bJl16o0nFb38aKJFHTxDT9lUfmgDRcIsXM3juenTZ1jr46uMwa/SmSThQV2tzVyTQNFqvvMIEh6X7qjcRdu1INE6EAT0vQNcL0C1dvlmoWrorm695cF7XSJ4ic4cdgVJBQQkHhb+zWhhm1pAWgTy+ilx+Zr70vY4awaG6AnYZG6eMpvVjVzfmG6GXa1j9jMafROskM3ax8aT1bUyAx3Yt2xOzjPKp/R6O2thXRgrGRSkv/Z3PP/jC5qgmBPqyf+e+u3WuhJRmy/P3fVG2QGqQ8b7r6Ao6GPyLjWF6raQZp4P/44nk4pcOzfcj5BIsNVPQU6yp3tKxG8W/QBkQkglAuEWucaOkMpGSr5UGCgxjv97yMRhSRGD18H83glaCglvWE7CyliyJ2DZT/Xr+8Ug+82xwZH1v3fyEYX5FYXg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that the ZS_OBJ_CLASS_BITS and !ZS_OBJ_CLASS_BITS implementations of
obj_class_get_and_lock() have the same structure, factor the class-index
lookup locking and resolution into helpers and unify
obj_class_get_and_lock() into a single implementation.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zsmalloc.c | 67 +++++++++++++++++++++++++++++----------------------
 1 file changed, 38 insertions(+), 29 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 3abfd5947ead3..6dd84aa7d2735 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -1408,37 +1408,48 @@ static unsigned int obj_to_class_idx(unsigned long obj)
 #endif
 
 /*
- * Resolve @handle to its zspage / size_class and acquire class->lock.
- *
- * When class_idx is encoded in obj (ZS_OBJ_CLASS_BITS > 0), it is
- * invariant under page migration, so the handle can be read locklessly
- * to pick the size_class.  Once class->lock is held migration is
- * blocked and the handle is re-read to obtain a stable PFN.
- *
- * Otherwise (32-bit, or 64-bit fallback paths like UML where the
- * encoding is disabled), fall back to pool->lock for the lookup.
+ * Resolve an object's immutable size class index.  When class_idx is
+ * encoded in obj, this is lockless; otherwise pool->lock must be held
+ * across the lookup so page migration/compaction cannot move the zpdesc.
  */
 #if ZS_OBJ_CLASS_BITS > 0
-static inline void obj_class_get_and_lock(struct zs_pool *pool,
-					  const struct zs_handle *handle,
-					  unsigned long *objp,
-					  struct zspage **zspagep,
-					  struct size_class **classp)
-	__acquires(&(*classp)->lock)
+static inline void zs_class_lookup_lock(struct zs_pool *pool) {}
+
+static inline void zs_class_lookup_unlock(struct zs_pool *pool) {}
+
+static inline unsigned int zs_obj_class_idx(unsigned long obj)
+{
+	return obj_to_class_idx(obj);
+}
+#else
+static inline void zs_class_lookup_lock(struct zs_pool *pool)
+	__acquires_shared(&pool->lock)
+{
+	read_lock(&pool->lock);
+}
+
+static inline void zs_class_lookup_unlock(struct zs_pool *pool)
+	__releases_shared(&pool->lock)
+{
+	read_unlock(&pool->lock);
+}
+
+static inline unsigned int zs_obj_class_idx(unsigned long obj)
 {
 	struct zpdesc *f_zpdesc;
-	unsigned long obj;
 
-	obj = handle_to_obj(handle);
-	*classp = pool->size_class[obj_to_class_idx(obj)];
-	spin_lock(&(*classp)->lock);
-	/* Re-read under class->lock: PFN is now stable vs migration. */
-	obj = handle_to_obj(handle);
 	obj_to_zpdesc(obj, &f_zpdesc);
-	*zspagep = get_zspage(f_zpdesc);
-	*objp = obj;
+	return get_zspage(f_zpdesc)->class;
 }
-#else
+#endif
+
+/*
+ * Resolve @handle to its zspage / size_class and acquire class->lock.
+ *
+ * class_idx is invariant across compaction and page migration, so once
+ * it is resolved we can acquire class->lock and re-read @handle to
+ * obtain a stable PFN and zspage.
+ */
 static inline void obj_class_get_and_lock(struct zs_pool *pool,
 					  const struct zs_handle *handle,
 					  unsigned long *objp,
@@ -1449,11 +1460,10 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 	struct zpdesc *f_zpdesc;
 	unsigned long obj;
 
-	read_lock(&pool->lock);
+	zs_class_lookup_lock(pool);
 	obj = handle_to_obj(handle);
-	obj_to_zpdesc(obj, &f_zpdesc);
-	*classp = zspage_class(pool, get_zspage(f_zpdesc));
-	read_unlock(&pool->lock);
+	*classp = pool->size_class[zs_obj_class_idx(obj)];
+	zs_class_lookup_unlock(pool);
 
 	spin_lock(&(*classp)->lock);
 	/* Re-read under class->lock: PFN is now stable vs migration. */
@@ -1462,7 +1472,6 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 	*zspagep = get_zspage(f_zpdesc);
 	*objp = obj;
 }
-#endif
 
 void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 {
-- 
2.56.1.987.g2ec0ab4260-goog


