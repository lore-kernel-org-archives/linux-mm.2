Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B643606A321
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 02:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oC/OWlFC
Received: by kanga.kvack.org (Postfix)
	id 113176B00EF; Fri, 25 Dec 2026 21:32:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C44F6B05B0; Fri, 25 Dec 2026 21:32:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF45A6B05B2; Fri, 25 Dec 2026 21:32:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B1ABB6B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 21:32:22 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 178C5A73CE
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 02:32:22 +0000 (UTC)
X-FDA: 85584560124.17.4B61D93
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf06.hostedemail.com (Postfix) with ESMTP id 53A9C180005
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 02:32:20 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="oC/OWlFC";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of farukozderim@gmail.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=farukozderim@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798252340;
	b=GbxgxnTRyYeKokJUFeXxxeewdH9cZ/Fr/+woZrTunzfHCBbYhoiF3VW9xdolKBwaLwr4wH
	20qObzj3v8UjmxtNnCjZeTXvLCHmuQTm199wyzzAtytxr4u+N5lOX5dHTfZ4e+/vr/xob6
	8ybX1s4pUmCXHsqlPMc2GJjGcIB71GI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798252340;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=k6Qfc5yGWYzxLd1PQdoNeviWJkULudyI/COU9tiWx0M=;
	b=bITEP5pVkr8b6EZFYiWTv2SOSbgCg5aDYTSX3ZjFc62WKeLFeLTRgZueXaSclW4DVuT3oj
	0+pXEthi8hRYdW7Ulf6EXlPOPV1LmU00D3h6rhPTPjc4U14scPs0nVfyzbiKdHhLl2A4YH
	QXxcaksc5E6Lx3FJ51rDCBEE4mAY0Q0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="oC/OWlFC";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of farukozderim@gmail.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=farukozderim@gmail.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so5561348eec.1
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 18:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798252339; x=1798857139; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6Qfc5yGWYzxLd1PQdoNeviWJkULudyI/COU9tiWx0M=;
        b=oC/OWlFC4/MlrYxzQnbyef4+sF9jwAv/1eQ9/4+XFcRIyz7eZ3x/nzFOZkEqLpWaJh
         T8uigixD6sECiDnGF4TQyavUGCpqV/3fDWKC7M6GAJ9JzI2uiO+eqxGlpkmNiL105CtG
         TdGNx4Gvsw+Y0lTaH4kLhU1Imt25E1PZwecy5HH/d/2nFAY32Qdb/sRMIYe5cpXu3dPi
         9YQga+jwJ2ng19nUIic8ebnFfCgPfCsqYyxzu1b3CvU+4zQVnjCRLNpqZ2KTncrbrMol
         KsxN1X9L1YSW6DjmDRapYXxh7wk8P+frzevFaf6eDM59mI87aLm+tFmsUJpvz6mjBAq9
         3hvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798252339; x=1798857139;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6Qfc5yGWYzxLd1PQdoNeviWJkULudyI/COU9tiWx0M=;
        b=sXNIFY1vdHt/i2laK3+q4jmQ9+PEcmbXNCwmjYbMChtUJKPRn0dJVAA0PeeRoSIM55
         7qNibnMvvudK99mHdop0m+QvXGiXCSq51f9kV1xZC1j8Chc6R9Ct1Jp/WKmhvGb5pOop
         XxrC8DKc7kASUr/TAbISW/2H2496tVBHXgLTKRLfwiCxGhZizGatmrWKn0z9I6y/HPMi
         0KucRXOS3HCHicHkonR8S36LZB0pOP6+CilyiDhRW0YgscUxRgt9bnw9wGpCmtd2qkQB
         8WZgnn1rAcxYjqVoTCOffT6hZ+DOhQDSyvP2RkgdMz02oswvXKmPl/ppRfHn3qcbP+u0
         fkCw==
X-Forwarded-Encrypted: i=1; AL+hErExzcCThsrfbONeoNyntkyhKkkSTiIkDPnWmpEnmDzTWY/ANEM8an2lYom4vQfAJNdDhKUyW+gu0A==@kvack.org
X-Gm-Message-State: AB4q+uHrJOiOg+ZlLA1ox6FyhpAi/qvKwfM7KN6pVlK4Om9a9yxW6GDF
	OW4f35DE9Wfx4xzVN96bYDDK5ep8bHNeUQXPYsms84Q6vKzNPYYmfdDW
X-Gm-Gg: AZFdTZeJOSTWrRBfcxONwV9oSKufju+vg53hH5ISRPCrgMQz7nhCRRqSRYecfqmzRr7
	lpz+lEmYR0sW038/y/SfpEC7LL1JUnj+Yfgmc4T3nlvt1iR+SrpWh5y1QbEAp6n3smfygVKIoDK
	K7w+E5HPqBBgOEEiuEQf6L+nKlc7Pa2nK/DYmtoV1bLD7jb169QiNm86GoosA26T9pj864XR5VI
	Fm+hg7qRS6IuWqA6ZKV+4lqS5caRvDRoS3pQDzlrA4+7dPNdHZ6uWgZzPEteqGNidicfIiIUgvt
	eA+VorOPxy9ApiAfeV7Mdg0uMSOw3pXFPlW8TmPgZ5LGCAmlpTmh7sUXBwG/RH8RzQJKR7BLpsS
	/IcpvdzbCPg2uxc/SU1f2Wc63LlMST+NiYCoKGTAyyiNZ2ijnrwEtlaksPjQYUzHi54F7a2Hqbt
	zJRtVklNNP7Mp/iMIF3FajjhAhxNzxiiP8siIBbK6UMZ2Y6nOZrdEHQB+VJH/zUpM1rmMKcAJEs
	Pg6iWv5eU5LwUcu0Dt6Rw6ykY+Xi0N/V0ZX5Dt2uSUUjs3hRCfzp9PYYCzXvFj0HrB6KiT0A99h
	INKalFDD+M9WMuNOpLGG7h1wiv8woy2DYVflSKEQPk0sVB74UsmRzJiUihdiBAycf7t1s2faJPr
	4BrN0mxTTTdL9rpmAhrJ2pP2KXeLj7pqNX+Pr3lRyt2C39Jz/T4/jtFAgq7zgKvryG7tKklbHM0
	OKJUtWR4S7ucTR5rhRARbU3diKpmuXyjBieR+zTEZrWNSoApVBMucwmTHrhQtErw==
X-Received: by 2002:a05:7300:fd13:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38b27aa251fmr16204317eec.25.1798252338821;
        Fri, 25 Dec 2026 18:32:18 -0800 (PST)
Received: from ubuntu ([149.50.212.226])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm3184709eec.26.2026.12.25.18.32.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:32:18 -0800 (PST)
From: Omer Oz <farukozderim@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org
Cc: OmerOz007 <44067394+OmerOz007@users.noreply.github.com>,
	Jeff Layton <jlayton@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Alejandro Colomar <alx@kernel.org>,
	linux-mm@kvack.org,
	linux-api@vger.kernel.org,
	linux-man@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] fs: add RWF_WRITEBACK for early writeback without eviction
Date: Fri, 25 Dec 2026 18:29:49 -0800
Message-ID: <20261226023008.542985-1-farukozderim@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: umcaubusgmxw1msrbame9ae7koii1se8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 53A9C180005
X-Rspamd-Server: rspam07
X-HE-Tag: 1798252340-791610
X-HE-Meta: U2FsdGVkX19lb0a6W/vdnTIWq3kVsANW0Wl1S4CYel7LImjEnOwXtJhVN+wKmnelnuUTvnrkdNXK0KHdOD61WfQEcjpn6JO0Q0NcNhXpkAY6j88VYrasJXdyavoGjxlX+vZ8vk/uDjRkSqD2PAHmKKDEMNt4oCaPK18omf/b3w7s43vzBwN5Hn5II/qLlCzgq2GKrcQEnQtN3P/8JptlyGLUDA2rx9SwrKeJjpxF9pFpxyCrhQZ01S96tBHuTd5p/X2ftjUFx1LWT1bMXNbJvM0KIj7Q32qC+o1eLS5vsFmSoKxZEtNJ+8gk0ZpWPfISZroBNdTDUhxBD82+YTGfbiFDkVroBmlPPs+GbJCyTgM/DuON/XQuBlLpwWfapH4y32BbA2DIyVDHv5E6YcyrZPcVMSwsPbAhvMt99l8/xRddOkoZGJxNDlwkblce7krs6yTL6lKB6SmK1Pz825yd8B8gtqoh3ncC7gg7sJhEb62yfHcrMUWSMQGihsg9nZauL8rUPN2APzbU6revqCtdX7nYgVdbSAjAe9pYAiQOshd7a5EJloDz1yZUkVW3chEnEWyqo5I8ndsujKe7Q+B2L5TmM79t/Y+NNK0DoiqyQz2SFxfL8IVb/fCHyY2OKbLjCrjHs8pwTJIRsAJ4vdbqaE5ysZlSqdzUtNpfOBNOQsjgBE6W3cM0hXcaoNkTRgvGQwJGu3Z/5YzoieZD/2YsmSbA428bAdSKlA+9j0oKV1GIdgy1mUGAbiojVQgtxKkwq8/moaJmL6rZW3mzcbcgOu8piJCnQR1oXMyZKgoaCqlE69H5zbl4XFKvLkGffGjTZn3lwXM6INf0lCDFWUm5G6f3DT2j45QKhEr5m/YtWy+fmAPIo8Nvt/4qlibZSiPZ7kwYzIXVT+tQQE9xzzIytoJeJKMJ69x6Snj/W7+2vsrL+5ZqgMEAtvGHwMk524NiX9a+YaQHmUrV/tK7pUX
 rgpU8ec4
 ObJG4SdcSsIPOUwgsDM/M61UD/Kt4fAX9JUxoef6Hz7QBgGx+VPsVTdFI888MqRcnM5cxkVTTzUc1+p0sibVcDR+OkHlgAb5PR6bW77yGPyatxxAbT5pjGr1N2wcs2634Pk1HFZr4kDDqm5ITVL5MD0SKm6r5oc6sn9YAjvWCmxXeKIQ5OUhMFF2LfEDe8EI9rPXciUkLe8ZYotK0dBHQvRWYDxGphtEism6ALFvVf+GPSoNz9OCSg2wigNsa7FdfTneNT1IrfMxGlMWXdGMJ1CclI5FZnknTv0mQUKedgHeuuUZhpAmy/9XGDnbpkTMk4ecbGin4TC+4XsESu61Cda9Yab5EmWS4YBvnkk/YN095PRbppxLe2h3N1UJ1/OCRsTJxv8w543uBSjlApQnk5eZm7KVXdFdWZT+lUkVAoftx1Yggb3C/hPrmFKUecYBeT152eSLhsylohR5LOZwPb/Is9XjiZLshjP+4758GrjlP0ND0SG1qF+xIIISTLFlmsj40kkMaVITsgWdfKDgAffnYqmMQPDwz2XBBCzBqcnQDDalHTPZMNSPdDU6wVJTccaE6hu5alB04G6SeF41MV7wrW633NFlUw63t0lrQY4fwix8x6wSFMT7DBTofi3V34JIrhlqN4WICZi+9jBCH9UfgMf2Z/xY006OceBYmedYCgpB5g+Xo1Mt3XpL6/EhfA/kUCnSS2x43T0MSY5r/YkxXrT/QaVsccBkF9nahx/MtnAJyBdpgm/XZrqT4nHo/6OUYlO0Zk57oJNZlt4AvhIgk1ikVtlIFCMhRWdIrzOAF+ALB8iea5Q2v77dqHWQsiY4EQ0iGxW3x+HSxzz4s1KsMkpzjbpdEGDJYvH9jygDeGQgPGfxp3WtmDw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: OmerOz007 <44067394+OmerOz007@users.noreply.github.com>

RWF_DONTCACHE couples early writeback with dropbehind. When readers
follow closely behind a writer, dropping newly cached folios can force
them to reread data from disk. The alternative, sync_file_range(),
requires a separate syscall and submits I/O in the writer's context.

Add RWF_WRITEBACK to reuse the RWF_DONTCACHE flusher wakeup at buffered
write completion without marking folios for eviction. The hint neither
targets a specific range nor changes durability guarantees.

These writes do not contribute to WB_DONTCACHE_DIRTY, so estimate their
share of the per-wb writeback budget from the number of bytes written.
Cap the combined budget at WB_RECLAIMABLE when adding this estimate.

Link: https://lwn.net/ml/all/20260511-dontcache-v7-3-2848ddce8090@kernel.org/
---
Repeated overwrites can inflate the estimate and trigger writeback of
unrelated inodes on the same wb. Should the hint be scoped to the inode
instead?

Testing: arm64 build only. Runtime tests on ext4 under QEMU covered an
earlier prototype without the cap.

An AI coding assistant drafted the patch, changelog and tests, and ran
the prototype tests.

 fs/fs-writeback.c                | 46 +++++++++++++++++++++-----------
 include/linux/backing-dev-defs.h |  5 ++--
 include/linux/fs.h               | 18 ++++++++++---
 include/trace/events/writeback.h |  2 +-
 include/uapi/linux/fs.h          |  5 +++-
 5 files changed, 53 insertions(+), 23 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index e94a4f8..25a6289 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -2545,20 +2545,30 @@ static long wb_check_start_all(struct bdi_writeback *wb)
 	return nr_pages;
 }
 
-static long wb_check_start_dontcache(struct bdi_writeback *wb)
+static long wb_check_early_writeback(struct bdi_writeback *wb)
 {
 	long nr_pages;
+	u64 bytes;
 
-	if (!test_and_clear_bit(WB_start_dontcache, &wb->state))
+	if (!test_and_clear_bit(WB_start_early_writeback, &wb->state))
 		return 0;
 
 	nr_pages = wb_stat_sum(wb, WB_DONTCACHE_DIRTY);
+	/*
+	 * WB_DONTCACHE_DIRTY counts pages in dirty folios marked for
+	 * eviction. RWF_WRITEBACK doesn't set that mark, so estimate
+	 * how many pages to write back from the bytes written instead.
+	 */
+	bytes = atomic64_xchg(&wb->writeback_hint_bytes, 0);
+	if (bytes)
+		nr_pages = min_t(u64, nr_pages + DIV_ROUND_UP_ULL(bytes, PAGE_SIZE),
+				 wb_stat_sum(wb, WB_RECLAIMABLE));
 	if (nr_pages) {
 		struct wb_writeback_work work = {
 			.nr_pages	= nr_pages,
 			.sync_mode	= WB_SYNC_NONE,
 			.range_cyclic	= 1,
-			.reason		= WB_REASON_DONTCACHE,
+			.reason		= WB_REASON_EARLY_WRITEBACK,
 		};
 
 		nr_pages = wb_writeback(wb, &work);
@@ -2587,10 +2597,8 @@ static long wb_do_writeback(struct bdi_writeback *wb)
 	 */
 	wrote += wb_check_start_all(wb);
 
-	/*
-	 * Check for dontcache writeback request
-	 */
-	wrote += wb_check_start_dontcache(wb);
+	/* RWF_DONTCACHE and RWF_WRITEBACK share the same flusher. */
+	wrote += wb_check_early_writeback(wb);
 
 	/*
 	 * Check for periodic writeback, kupdated() style
@@ -2667,8 +2675,9 @@ static void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
 }
 
 /**
- * filemap_dontcache_kick_writeback - kick flusher for IOCB_DONTCACHE writes
+ * filemap_kick_early_writeback - request early buffered writeback
  * @mapping:	address_space that was just written to
+ * @cached_bytes: bytes written with RWF_WRITEBACK, zero for RWF_DONTCACHE
  *
  * Kick the writeback flusher thread to expedite writeback of dontcache dirty
  * pages. Queue writeback for the inode's wb for as many pages as there are
@@ -2679,8 +2688,12 @@ static void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
  * writeback and reclaim of dontcache pages, it keeps the amount of dirty pages
  * in check. Over longer term dontcache pages get written and reclaimed by
  * background writeback even with this rough heuristic.
+ *
+ * RWF_WRITEBACK adds to the same writeback budget based on @cached_bytes
+ * without marking the written pages for eviction.
  */
-void filemap_dontcache_kick_writeback(struct address_space *mapping)
+void filemap_kick_early_writeback(struct address_space *mapping,
+				  size_t cached_bytes)
 {
 	struct inode *inode = mapping->host;
 	struct bdi_writeback *wb;
@@ -2689,11 +2702,14 @@ void filemap_dontcache_kick_writeback(struct address_space *mapping)
 
 	/* An inode which was never dirtied has no wb and nothing to flush. */
 	wb = unlocked_inode_to_wb_begin(inode, &cookie);
-	if (wb && wb_has_dirty_io(wb) &&
-	    !test_bit(WB_start_dontcache, &wb->state) &&
-	    !test_and_set_bit(WB_start_dontcache, &wb->state)) {
-		wb_get(wb);
-		need_wakeup = true;
+	if (wb && wb_has_dirty_io(wb)) {
+		if (cached_bytes)
+			atomic64_add(cached_bytes, &wb->writeback_hint_bytes);
+
+		if (!test_and_set_bit(WB_start_early_writeback, &wb->state)) {
+			wb_get(wb);
+			need_wakeup = true;
+		}
 	}
 	unlocked_inode_to_wb_end(inode, &cookie);
 
@@ -2702,7 +2718,7 @@ void filemap_dontcache_kick_writeback(struct address_space *mapping)
 		wb_put(wb);
 	}
 }
-EXPORT_SYMBOL_GPL(filemap_dontcache_kick_writeback);
+EXPORT_SYMBOL_GPL(filemap_kick_early_writeback);
 
 /*
  * Wakeup the flusher threads to start writeback of all currently dirty pages
diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
index 7713fd6..1f308b3 100644
--- a/include/linux/backing-dev-defs.h
+++ b/include/linux/backing-dev-defs.h
@@ -26,7 +26,7 @@ enum wb_state {
 	WB_writeback_running,	/* Writeback is in progress */
 	WB_has_dirty_io,	/* Dirty inodes on ->b_{dirty|io|more_io} */
 	WB_start_all,		/* nr_pages == 0 (all) work pending */
-	WB_start_dontcache,	/* dontcache writeback pending */
+	WB_start_early_writeback, /* early writeback pending */
 };
 
 enum wb_stat_item {
@@ -57,7 +57,7 @@ enum wb_reason {
 	 */
 	WB_REASON_FORKER_THREAD,
 	WB_REASON_FOREIGN_FLUSH,
-	WB_REASON_DONTCACHE,
+	WB_REASON_EARLY_WRITEBACK,
 
 	WB_REASON_MAX,
 };
@@ -121,6 +121,7 @@ struct bdi_writeback {
 	spinlock_t list_lock;		/* protects the b_* lists */
 
 	atomic_t writeback_inodes;	/* number of inodes under writeback */
+	atomic64_t writeback_hint_bytes;	/* RWF_WRITEBACK bytes since last kick */
 	struct percpu_counter stat[NR_WB_STAT_ITEMS];
 
 	unsigned long bw_time_stamp;	/* last time write bw is updated */
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5fe20b3..bab1fec 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -347,6 +347,7 @@ struct readahead_control;
 #define IOCB_ATOMIC		(__force int) RWF_ATOMIC
 #define IOCB_DONTCACHE		(__force int) RWF_DONTCACHE
 #define IOCB_NOSIGNAL		(__force int) RWF_NOSIGNAL
+#define IOCB_WRITEBACK		((__force int)RWF_WRITEBACK)
 
 /* non-RWF related bits - start at 16 */
 #define IOCB_EVENTFD		(1 << 16)
@@ -370,6 +371,7 @@ struct readahead_control;
 	{ IOCB_APPEND,		"APPEND" }, \
 	{ IOCB_ATOMIC,		"ATOMIC" }, \
 	{ IOCB_DONTCACHE,	"DONTCACHE" }, \
+	{ IOCB_WRITEBACK,	"WRITEBACK" }, \
 	{ IOCB_EVENTFD,		"EVENTFD"}, \
 	{ IOCB_DIRECT,		"DIRECT" }, \
 	{ IOCB_WRITE,		"WRITE" }, \
@@ -2702,7 +2704,8 @@ extern int __must_check file_write_and_wait_range(struct file *file,
 						loff_t start, loff_t end);
 int filemap_flush_range(struct address_space *mapping, loff_t start,
 		loff_t end);
-void filemap_dontcache_kick_writeback(struct address_space *mapping);
+void filemap_kick_early_writeback(struct address_space *mapping,
+				  size_t cached_bytes);
 
 static inline int file_write_and_wait(struct file *file)
 {
@@ -2735,8 +2738,9 @@ static inline ssize_t generic_write_sync(struct kiocb *iocb, ssize_t count)
 				(iocb->ki_flags & IOCB_SYNC) ? 0 : 1);
 		if (ret)
 			return ret;
-	} else if (iocb->ki_flags & IOCB_DONTCACHE) {
-		filemap_dontcache_kick_writeback(iocb->ki_filp->f_mapping);
+	} else if (iocb->ki_flags & (IOCB_DONTCACHE | IOCB_WRITEBACK)) {
+		filemap_kick_early_writeback(iocb->ki_filp->f_mapping,
+				(iocb->ki_flags & IOCB_WRITEBACK) ? count : 0);
 	}
 
 	return count;
@@ -3592,7 +3596,13 @@ static inline int kiocb_set_rw_flags(struct kiocb *ki, rwf_t flags,
 		if (!(ki->ki_filp->f_mode & FMODE_CAN_ATOMIC_WRITE))
 			return -EOPNOTSUPP;
 	}
-	if (flags & RWF_DONTCACHE) {
+	if (flags & RWF_WRITEBACK) {
+		if (flags & RWF_DONTCACHE)
+			return -EINVAL;
+		if (rw_type != WRITE || (ki->ki_flags & IOCB_DIRECT))
+			return -EOPNOTSUPP;
+	}
+	if (flags & (RWF_DONTCACHE | RWF_WRITEBACK)) {
 		/* file system must support it */
 		if (!(ki->ki_filp->f_op->fop_flags & FOP_DONTCACHE))
 			return -EOPNOTSUPP;
diff --git a/include/trace/events/writeback.h b/include/trace/events/writeback.h
index b7dfc9f..a2b93b3 100644
--- a/include/trace/events/writeback.h
+++ b/include/trace/events/writeback.h
@@ -45,7 +45,7 @@
 	EM( WB_REASON_FS_FREE_SPACE,		"fs_free_space")	\
 	EM( WB_REASON_FORKER_THREAD,		"forker_thread")	\
 	EM( WB_REASON_FOREIGN_FLUSH,		"foreign_flush")	\
-	EMe(WB_REASON_DONTCACHE,		"dontcache")
+	EMe(WB_REASON_EARLY_WRITEBACK,		"early_writeback")
 
 WB_WORK_REASON
 
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index a79c44f..14cad78 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -461,10 +461,13 @@ typedef int __bitwise __kernel_rwf_t;
 /* prevent pipe and socket writes from raising SIGPIPE */
 #define RWF_NOSIGNAL	((__force __kernel_rwf_t)0x00000100)
 
+/* Request early buffered writeback without asking for cache eviction. */
+#define RWF_WRITEBACK	((__force __kernel_rwf_t)0x00000200)
+
 /* mask of flags supported by the kernel */
 #define RWF_SUPPORTED	(RWF_HIPRI | RWF_DSYNC | RWF_SYNC | RWF_NOWAIT |\
 			 RWF_APPEND | RWF_NOAPPEND | RWF_ATOMIC |\
-			 RWF_DONTCACHE | RWF_NOSIGNAL)
+			 RWF_DONTCACHE | RWF_NOSIGNAL | RWF_WRITEBACK)
 
 #define PROCFS_IOCTL_MAGIC 'f'
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

