Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D88D3606A682
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqx8qgH5
Received: by kanga.kvack.org (Postfix)
	id F3B3E6B061D; Fri, 11 Dec 2026 11:40:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E76126B061F; Fri, 11 Dec 2026 11:40:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3C516B061E; Fri, 11 Dec 2026 11:40:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B6E196B061B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:40:07 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4FDCF1C452A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:07 +0000 (UTC)
X-FDA: 85532264454.08.90BA32C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id B406BA001B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:05 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aqx8qgH5;
	spf=pass (imf15.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007205;
	b=Moqc0OCKuy6zqr/nkDBmrbj9P7CG9pNvBDIyZjITlrqh62/CYgWX5SD2cyP+lmioEVgqVG
	R8x62LSeG1xKXBoYWcYCuPktX8AzjDVqn5hiBamKLLbhpwzAOlRYh1eFtD5VEB+YqMK9JB
	cO3EpAuL0+fT4z7KH8WxBFx5vjLQeXU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007205;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nc97TWqWwnCpX4fAWoI1DUwi6ytsNUkD7GDL6D2yOp4=;
	b=WIg8CsKNKMOb4f5Bg3Ow8dmqDdpu/Juwwqcp1VY1jHxLhxHayMuUHexd3nDwyb6sLHNdNc
	oRfnCuuXW5KRGhklfnWpGo2C00FHbdaL8VCNsgQ/s+Rj5/BRv1T0l8fi5pYZyqIn4nXBl+
	PIrgTo8lJxRpLd+3RhvRf6vVRPrdY1k=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aqx8qgH5;
	spf=pass (imf15.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 08041468DD;
	Fri, 11 Dec 2026 16:40:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75EE31F0156B;
	Fri, 11 Dec 2026 16:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007204;
	bh=nc97TWqWwnCpX4fAWoI1DUwi6ytsNUkD7GDL6D2yOp4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aqx8qgH5PpcW5RuylOQ9fhEH2+ccZ0znM+Z7/8NvY7YGhimYtUO5W3n0hI4kveDcA
	 MrC0btfkjc8R0vvhuLL/p4pL1k3W94bEVrDgyNRkCpbSZA1u3NFbjFciEoSbdStwOJ
	 LcHJQC5V1L3Or5eoj5Qzg3I+HoWTd0QWKuThU5X59LPvh8Ow5yqe/Nu7SGqx3M5hrx
	 +uhOEQBEKUCYJN9QOXr+GsU9Ww/3M+gDt0BF5dJDQvZFTM40/nOFc53bFOh9R8bzp+
	 KMSj2jaoGTVmqd6u205u887+JCQih4IolXBwg2k/dmhx24YY1HUZCBUX6l5casArSy
	 LDd0Mw3dsudDQ==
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
Subject: [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution helper
Date: Fri, 11 Dec 2026 16:39:50 +0000
Message-ID: <20261211163954.2782889-7-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B406BA001B
X-Stat-Signature: 9p4roge9mhxihdzbcxi5n6498f7jxkt3
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797007205-871647
X-HE-Meta: U2FsdGVkX19zwjRlIZux2HKVieds3EuqrZgom7bHV7xyfHu+wUrAwPU/gFQsIZbvlERgMH5KyK17QW0gGw7vIWFS5FJm0GAnYiuc4bCsacCVl4Xcdl/fi/5DF/xSz4X05v8j1EHoJQvU2jL+hzg8/gfSyWxIY43Tig3vEr8n99yiqIjjlsqkBO/0P3UshUOCZ6vg65l2cY1+B4Mf/qx8IBzkDu+SKBh+1R0DC5ZyJeo3qbRjzYCSzKgXIzZ6LZuRQUjYatIXWdSoeWxDkOLY64565NRjDRQXMXn/I+33jSgtDF5Um3isR1CeaVZ85VqS7frq8d5AhDSk3iHPhSCygIe5p9zThgDuDqeepPFOURPPhrs1haOCdQ/YJUYljqjO+gdgqGCsU/ms5J+a5+JyE6KDM2uFhZjB4HV0nczL9q6iBczma7z/kfpQbe0SZA8MOMSwVZ/HC6+Va2K0y/nPbzTGhrUUatbmSJijsWVscoy7/f/BQ7FSW8VQenNdmA/c/dUPj36dlBYJ5CZbtBaObvIvnmXjWQRzDa2uDJ7VEuIEy8YXQMWtUmqO/1NR9HcG9xSVMp6HD9NIFNT96N7oM9H2FieH9WEpAMNLxwzVTcWvtYUxHt/9G7PWWs2JFhWZgwrD1NEJKVZT/spzXxQs+uChFYS+ORySEEdJSPWp/dmJjgelAQYbC0dBG6cGAP+alXyJVZPMUQuqKCq44uw8vK9oXW2JPDJ2pC7GpGh1DhMhF7EC9GCil5gPv+qevNkHpJO+mzKIk4hhywyFY5BJKmjZfsWR3CV0SO5WDch3lo6ia0bXwxfGyUJJYFT/DYXxGIkGigBT7nN+8vF46T5LsHCNNmXSEVEyr5VLklKN55C2kPWmqX9fIC0tDWxzSe98uaRVIhyZWh0cprhiU6eLrXw8D4KEe9j3aRfVaMFrxmokxzrVDZ2koCchRguwIZadgaZXjiUB8dTF6lrFESD
 BBPPZ7tI
 8sxPdkX+yCQJPizLCOIrsE74W9y1tf2LOAS5wsJSYtq9VQcYaHBnmVHwcBdyKV3Clh093by34G2QWkh2yECcsr73YUBNJnUwsFUCmNKi8hkN9R3kWm9Y3PPpzziDqMEkzd8MK1j9nQHqqyDee3+AzvPMYOxYDGl8ejE4CGXa5KXXy3nSYE+3crM3WGxChydJDV10MO7zy8KngafqRfXuxHDzpk7KKvqKzKpkb2NFWnFUxvLZlNRM/25oSyk9JGrXpsCNT5o+QWWST44U2hYLQOFKl7Af43BgbHw50lTYhI88nqQDwSoN3iDR76heRvP0VdBL0+eQvmi2RTBcd/g/qsFIdgzvB9JsaaPashnVQ9z/b+qkvUkQtr3SfQ05nRM4Tz4C3YxD+X56dCo67c5B+axchPQi1GK0CmceMROpsTcSBaHB7kwlx3qt9ZC5Dg/Auagmvssiqse7cA7AGUCI3OEUMVQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Factor resolving a handle to its obj and zspage under class->lock out of
obj_class_get_and_lock() into obj_get_locked(). Add lockdep and
VM_WARN_ON_ONCE() assertions that class->lock is held and the resolved
zspage belongs to @class.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zsmalloc.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 6dd84aa7d2735..4f5fd805e2771 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -1443,6 +1443,28 @@ static inline unsigned int zs_obj_class_idx(unsigned long obj)
 }
 #endif
 
+/*
+ * Resolve @handle to its encoded obj value and zspage under class->lock.
+ * Holding class->lock blocks compaction and migration, so the PFN is stable.
+ */
+static inline void obj_get_locked(struct zs_pool *pool,
+				  struct size_class *class,
+				  const struct zs_handle *handle,
+				  unsigned long *objp,
+				  struct zspage **zspagep)
+{
+	struct zpdesc *f_zpdesc;
+	unsigned long obj;
+
+	lockdep_assert_held(&class->lock);
+
+	obj = handle_to_obj(handle);
+	obj_to_zpdesc(obj, &f_zpdesc);
+	*zspagep = get_zspage(f_zpdesc);
+	VM_WARN_ON_ONCE(zspage_class(pool, *zspagep) != class);
+	*objp = obj;
+}
+
 /*
  * Resolve @handle to its zspage / size_class and acquire class->lock.
  *
@@ -1457,7 +1479,6 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 					  struct size_class **classp)
 	__acquires(&(*classp)->lock)
 {
-	struct zpdesc *f_zpdesc;
 	unsigned long obj;
 
 	zs_class_lookup_lock(pool);
@@ -1466,11 +1487,7 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 	zs_class_lookup_unlock(pool);
 
 	spin_lock(&(*classp)->lock);
-	/* Re-read under class->lock: PFN is now stable vs migration. */
-	obj = handle_to_obj(handle);
-	obj_to_zpdesc(obj, &f_zpdesc);
-	*zspagep = get_zspage(f_zpdesc);
-	*objp = obj;
+	obj_get_locked(pool, *classp, handle, objp, zspagep);
 }
 
 void zs_free(struct zs_pool *pool, struct zs_handle *handle)
-- 
2.56.1.987.g2ec0ab4260-goog


