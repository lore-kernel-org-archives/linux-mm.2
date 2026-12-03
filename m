Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B708606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cehvMc4y
Received: by kanga.kvack.org (Postfix)
	id 17F0A6B05E8; Thu,  3 Dec 2026 13:16:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1097D6B05E9; Thu,  3 Dec 2026 13:16:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F38276B05EA; Thu,  3 Dec 2026 13:16:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B326A6B05E8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:16:53 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4FE034073E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:53 +0000 (UTC)
X-FDA: 85503477906.21.E20A0BC
Received: from mta0.migadu.com (out-150.mta0.migadu.com [91.218.175.150])
	by imf10.hostedemail.com (Postfix) with ESMTP id 485B6C0013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:51 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cehvMc4y;
	spf=pass (imf10.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.150 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321811;
	b=6C4kHE/wGqBdUfIQO7McHCezk1p9qPYOLMb//mHSK867CnepOU1EOamLFjwF0khs14ro54
	qTNHCqGU+03Pd17nDcexLWNZjT9F82uP5FIYg30qLOMhxpIQo+kIvFzEgpf13qolxBh82T
	KVJgmsX9dWTwEA60P2aWYTExM+KJfXs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321811;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=72Z71aimRCTOVdzo0TcWWeFa8sful3aJ5rvP5n13Q30=;
	b=xE4DMyTkGhg5+boSLAQ51yqMw5ibWF9tAaiewetjVrg3m5C08mJsfz1AZt7H27UcCL4waB
	Gcpwor8sY+7pUUcKxspRVU3lRElIS6Pp9Awmxlm2txM/VmKtYki44GsOGguiQuGjlveEVt
	K2+ktv5cH+zy5ZltMT0Nr5gA/99lIVU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cehvMc4y;
	spf=pass (imf10.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.150 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Liv7CDWGz5i9UJQq4pTXvQOoC4GNB05eOX4++HI0uQ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321809; v=1; x=1796926609;
 b=cehvMc4yycnFDWE7IimZE5Bn/wVn2YeDqAQy+7BP7V9EATAZRJrLfdepO70DkY2hzhyaHnXR
 DhHwTPsx8VSx+wfAmNg4PW1JvzpcUCUS68lWjOjG1hvWx3pju4o+i0zfHdQYI5BUXg9IxVy/a1i
 redQwML0J36LyDX38lylL+SM=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 77f441d942c2d446;
	Thu, 03 Dec 2026 18:16:49 +0000
X-Mizu-Trace-ID: 77f441d942c2d446
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	yosry@kernel.org,
	nphamcs@gmail.com,
	muchun.song@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	hughd@google.com,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v2 32/32] mm, swap: only run the xswap backend hooks on xswap devices
Date: Fri,  4 Dec 2026 02:13:19 +0800
Message-ID: <20261203181319.901844-33-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: yx3rsbzkw7ec8ftx79nbnjds3zmurafq
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 485B6C0013
X-Rspam-User:
X-HE-Tag: 1796321811-408428
X-HE-Meta: U2FsdGVkX1+Jaq5EqCBpV4/ozl5FIoYaINj1g/DAcJ4XJpN+Jz0/3YGQ63i55dk32Eknx+hszNMqDuXQNf3HCsnRXwYQJqm5JB5rEo5yQtCWyXLwJElDQV8vkRPnt1/uGcBH7RHqeEE6G1BJmMHNHPJdb9C2YQn+j3WwiTmYKsKQm0YtEuo9nsPWexUESObIVhqUIEK2JgmO/usQNhX5Z89ohQkcopISw/cIyFxOlLWumo8IuDuDvq9vw9At02lV8xixGymVRO3WBKXgHZTB5DaW0RLwshaSjSfVlg7Uk8ynaw8XT47NwD2S+YXTyAIQCCL0htFQSkrIGtjOJUI5Y1IxeAHZyo/jxDo6opldHaKFhM4frHKAErbLDQvyYq495KabSvjoAgNW3SpNVdoOcLM8wzZnsNDno/+/u5IvgAGmk5ObFyGKm4ST2rhhMwVO8YZTUjqLC88tk3yTuVHCnyrA1lUW20cv8QvS8/D85pNQlJ3pY0lgBJvzrTeIUnU1ABJabUq8WdswsvMg88i5ZxZBnK/TSVrIeg/xAR8pdjXp0FkDLiARoGhhd1/ZBJ4io60xHVBvCzaj9SK6L8N850mIzIX1fw/QaG8wb2L77dfb+/znnc+dxHVQOZWCwKGwdmbtGTOCjzKNky0c7dig3zqteP/fjMznNzY1LJ1sfeyOMiRiY4c++FLTZE3dzmF2zn8uWoIY1LmShjMBNlU074zdOO3nNkDm0kyM2Il8k2z7ElcIaFpEkVLHt6Tazzd8nmGQCVbpRcZyTWjFTYp2FeiwMdp22vRQ18o59XRnfswgpaDXfYtQOW78Z7SDczZgJgOm1Y/pWT3Lq3qIoPHY6xBWvJ/7E0xS06MPd/XNPTnssfZTHwmQN8lcdsCfwf0b9340jO3Mwb/EgrNbajVbpsNT4uqxfontRrkYCbd7fWW3jVKysWK9sCOK70r3+jMNBxhO+MSGggnxyHWnC0q
 SXPhIQ50
 FRkoQrgtPz28egQ0xGSx7yNwBrcRoEvLGgin2Zbp9l1ie0haGi4e54Ypco078sK0XfsbJDp2tyeBoMxhEFe+NYhJRqcKEuJuMMJhmbq+UQQNn6ctOfo8xPgNaN+1y5YsIz6b7yfRZND9xyXUP46GoOth+cpq9OO+ag6bik1k5yaVxmq5nPDPhYg0t5BzytXuWygDiDK/46qXTHUhl8gxoxl6Z1AxIOEmv1rIlhdaZcniONJJlt5eK21MEnGHdUI6wg5TUfS4LZ7DnaLaZJIjBFwsp2I/XDr6pBd9aNdw60Xa87YMsn8n+R4slkON+wZ+npnPrI3qj0D+koeZv6a8nNu7ts2r3EKz0oxJOdDgfTJstY4/il8AsQshOAQcBl4v+tTk0OJiuZDUtSH+57FLd/0yZF/pkZl8OhOBoLLAs/w9q+E6hY88pyNRDJZXcaiFVu4St
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

The backend table used to exist only on xswap devices, so the xswap
hooks in the slot free and swapout paths tested for the table.  zswap
now records its entries there too, so a table no longer tells whether
the device can own a physical backend.

Test the device type instead.  The table pointer is resolved once per
range, and a slot that still holds a zswap entry skips the backend
release without the out-of-line call.  The teardown path that drops a
cluster's table does the same: an untagged handle on a non-xswap device
is reported instead of being handed to the xswap release.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 48 ++++++++++++++++++++++++++++++++++++------------
 1 file changed, 36 insertions(+), 12 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 3098a4086cdb..a55f96623037 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -111,6 +111,18 @@ static inline bool swap_backend_is_zswap(unsigned long val)
 static void swap_backend_table_free(struct swap_info_struct *si,
 				    struct swap_cluster_info *ci);
 
+#ifndef CONFIG_XSWAP
+static inline void xswap_mark_cache_only(struct swap_info_struct *si,
+					 struct swap_cluster_info *ci,
+					 unsigned int slot) { }
+static inline void xswap_clear_cache_only(struct swap_info_struct *si,
+					  struct swap_cluster_info *ci,
+					  unsigned int start, unsigned int nr) { }
+static inline void xswap_release_slot_backend(struct swap_info_struct *si,
+					      struct swap_cluster_info *ci,
+					      unsigned int slot) { }
+#endif
+
 #ifdef CONFIG_XSWAP
 /*
  * Clusters mapped per grow: one page worth of cluster_info, so the
@@ -2027,8 +2039,12 @@ static void swap_put_entries_cluster(struct swap_info_struct *si,
 	unsigned int nr_reclaimed;
 	unsigned long swp_tb;
 	int ci_batch = -1;
+	unsigned long *backend_tbl = NULL;
 
 	ci = swap_cluster_lock(si, offset);
+	/* Only an xswap slot can own a physical backend. */
+	if (IS_ENABLED(CONFIG_XSWAP) && (si->flags & SWP_XSWAP))
+		backend_tbl = ci->backend_table;
 	ci_off = offset % SWAPFILE_CLUSTER;
 	ci_end = ci_off + nr;
 	do {
@@ -2042,10 +2058,8 @@ static void swap_put_entries_cluster(struct swap_info_struct *si,
 			}
 			/* count will be 0 after put, slot can be reclaimed */
 			need_reclaim = true;
-#ifdef CONFIG_XSWAP
-			if (ci->backend_table)
+			if (backend_tbl)
 				xswap_mark_cache_only(si, ci, ci_off);
-#endif
 		}
 		/*
 		 * A count != 1 or cached slot can't be freed. Put its swap
@@ -2152,10 +2166,9 @@ static int swap_dup_entries_cluster(struct swap_info_struct *si,
 			goto failed;
 		}
 	} while (++ci_off < ci_end);
-#ifdef CONFIG_XSWAP
-	if (ci->backend_table)
+	if (IS_ENABLED(CONFIG_XSWAP) && (si->flags & SWP_XSWAP) &&
+	    ci->backend_table)
 		xswap_clear_cache_only(si, ci, ci_start, nr);
-#endif
 	swap_cluster_unlock(ci);
 	return 0;
 failed:
@@ -2496,6 +2509,10 @@ void __swap_cluster_free_entries(struct swap_info_struct *si,
 	unsigned long ci_head = cluster_offset(si, ci);
 	unsigned int batch_off = ci_off;
 	bool is_xswap = si->flags & SWP_XSWAP;
+	unsigned long *backend_tbl = NULL;
+
+	if (IS_ENABLED(CONFIG_XSWAP) && is_xswap)
+		backend_tbl = ci->backend_table;
 
 	VM_WARN_ON(ci->count < nr_pages);
 
@@ -2510,10 +2527,12 @@ void __swap_cluster_free_entries(struct swap_info_struct *si,
 		VM_WARN_ON(!swp_tb_is_hibernation(old_tb) &&
 			   (!swp_tb_is_shadow(old_tb) || __swp_tb_get_count(old_tb) > 1));
 
-#ifdef CONFIG_XSWAP
-		if (ci->backend_table && ci->backend_table[ci_off])
-			xswap_release_slot_backend(si, ci, ci_off);
-#endif
+		if (backend_tbl) {
+			unsigned long val = READ_ONCE(backend_tbl[ci_off]);
+
+			if (val && !swap_backend_is_zswap(val))
+				xswap_release_slot_backend(si, ci, ci_off);
+		}
 
 		/* Resetting the slot to NULL also clears the inline flags. */
 		__swap_table_set(ci, ci_off, null_to_swp_tb());
@@ -4938,8 +4957,13 @@ static void swap_backend_table_free(struct swap_info_struct *si,
 			continue;
 		}
 #ifdef CONFIG_XSWAP
-		if (val)
-			xswap_release_slot_backend(si, ci, slot);
+		if (!val)
+			continue;
+		if (!(si->flags & SWP_XSWAP)) {
+			VM_WARN_ON_ONCE(1);
+			continue;
+		}
+		xswap_release_slot_backend(si, ci, slot);
 #else
 		VM_WARN_ON_ONCE(val);
 #endif
-- 
2.54.0


