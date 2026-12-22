Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84234606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qx3soXUv
Received: by kanga.kvack.org (Postfix)
	id 58DC86B05BD; Mon, 21 Dec 2026 21:51:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 564FD6B05BE; Mon, 21 Dec 2026 21:51:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 453F66B05BF; Mon, 21 Dec 2026 21:51:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 074A56B05BD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:33 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5B94E1401A7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:33 +0000 (UTC)
X-FDA: 85570093266.25.B378AF5
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	by imf23.hostedemail.com (Postfix) with ESMTP id 869AD14000E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:31 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Qx3soXUv;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907891;
	b=TiJEqT6TChUVs7efakZgiT+uOi0V8FiAWNgkuQ/8UQ2NOx5zl0o/5wm91K/OC9bkL8Wu3s
	goCQZx2fJNGEntY0a7rmADA8rZHO1K93McyIIm0pXlJp1K0wZsbk0BE/uadkIGxAq+IuzK
	EkKVTRzzRK/97qAaS50HyyF50ugtCGw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907891;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H/pDc7G6t73XWuxGa9yXWqodW7y0WRDbnrsAJgGdk1k=;
	b=Hu67FCWVQqnJGBciqd19DF3IO8FnlGBxjB9T7vie7lAQx6OpZ+HC06wzJLLx6ojrfuZm2N
	PwvY1WrHlxC8cOGJT1Hetcj9FFp6qiH/WuChsv8ZNQs7zV/O63BTVId676oq/21OhQB9Ks
	3YBVcSRpisuYROoaqRUGEDMLMXatKbw=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Qx3soXUv;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso230530b3a.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907890; x=1798512690; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H/pDc7G6t73XWuxGa9yXWqodW7y0WRDbnrsAJgGdk1k=;
        b=Qx3soXUvtWZKwmD6YUhoxV7nZE4IiSp+8z/pBkeWm4l6z4DXewFt0UpuI0TakFQpQy
         usU1ZrO16lW5/TywpZsG/j0Byhw3I5XSzT2uSFzTs5QMsGGeO/PmBUkRJzwxbW/6SO/o
         HPOA+ZFLBZOgoKOtMzjmE69aJv5RTWqVTT5qpe+aaf/IGKlbr6eYuBySYjcmUTfxNICk
         EjJfFTveja356eOITHvHszn1XjyPVIf2PCraKl9a5LC2ylrswK+badhPU4CvDTjf+zVn
         XCIH3gKdh0UDHd1qlywM9QxbnjQwrH0PrI+m0X46sYIJQ1+zc+AUTRTPrl5nJQK+O2cP
         ZpwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907890; x=1798512690;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H/pDc7G6t73XWuxGa9yXWqodW7y0WRDbnrsAJgGdk1k=;
        b=XA8w0zMecTc3oRpbHRWaK3PHbXE92T0xKqwtG0rpxuikrMNYZWVk8t/TaC1MBeSWgs
         bc1fw1D5X9DsUi82nbyFxxGhw17Bg5CJcZ4LRl/UuanFGPb9a5pG8xBatf9iajLWRXlO
         qXqC0Q+C6FkSuWbrY8pAtOzIyNkoWyL/e/+Q78Z/8l6Wru+h1NQz3ahiubpaWethgLAq
         /p1yYgz7s6Nzgc1KhYijmRYZDD+2XuN0Ye4geffjxt8+pD+bv6h3e6y+jszLQcEw+9ro
         4RvIejg1m4gMXiGiGkdRsMveXUGKq61BUq136xjH1LLWjccxwzdXDrDBVlGoGEnWE8HO
         d8iQ==
X-Gm-Message-State: AB4q+uESTegn2aLgYRNPl9oFxUfDDmODbKs3GZp2YWAvwE1zijvaVCGo
	ko8BxXDS9O9FuQ8qbk7mqh3GjGG+Ay5gI18qm6Un4+vB5YDazLgA6CsWKltbCx9Efm4=
X-Gm-Gg: AZFdTZcKF4jPo/qPl57pBdSyFt1VUDGDD0PGLx7YrWBF0o91dWf4YkXyZWpPVeRb9fL
	yqCLWUvxXNHpM0hpmuXF2ZZU+Enfy+zLvRzpAuOW5pq7ARnaO1xq0hkVRrJAlqPJawy8cb1Ra0j
	R74Zm4xvxOg47WuOKDXydf3UQHGoZW6QpXvMyyxn7T10XwIK9sW0+xfeFhiPhTw/+rhyvdhjmq/
	+NabsZjhMcXJ9byEuFIwOIdrZxBlwxoQ0oJN9yAjNOObFSUlv6ohCCDf9ccvb9JIDBTLyo4bVVj
	iJNAu/9JJnNZCiNrAl26wRY35lmo1yNtpVPODRa54XE4QhWsKwGrX7dAQ81dkjln03+ABUT0Qra
	0pgbrqAYUOw9SvLcfgKnpnXo5G6aT/HmxUvMYg2CW3SIod7Uc/hi49RMuvY4/N1gOVDhj/Mgn8d
	9cRJcrp/f5tUSHSjq50dYOCmxXU3SvVPdf9mb439f+luspn8DKnmYtbUAl353IK2CoOX6L/b0ST
	gIZHZvS0Y5TSudCJqXTdituCzyC5eVzWoCzDJms5vWY35svX7pbRoN7wdZxUhAu75YhNT2/huOh
	bS3XncfV9xFXhbFfZpj6A9QO4qb/UYAIRhyNXdcDbL+BBUm3wq+KF39qjTnI1VNde/T9i9s1R2q
	+8Pi2ywg=
X-Received: by 2002:a05:6a00:844:b0:8f2:3d03:83e5 with SMTP id d2e1a72fcca58-8f274df6e7dmr553335b3a.58.1797907890370;
        Mon, 21 Dec 2026 18:51:30 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:30 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 04/15] mm/swap: clean up and document swap device availability flag locking
Date: Tue, 22 Dec 2026 10:50:44 +0800
Message-ID: <20261222102026.16f384397572-5-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: zq73t7q8zc1rdejs34peteihq6ms716i
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 869AD14000E
X-HE-Tag: 1797907891-633289
X-HE-Meta: U2FsdGVkX1/7Wx5LfpBsH6EEouTgDrnWTSsrAdWd06Iyz/OUAAlzMg/Cb8nccLD15xaVrB9I6X5OH9dJQh4w8gaX0pJGQ6UvJHD1oRV+zVzB0qhsUtk//pLiByaJ3ePo9g/xpzepVmPxsuwgFrmj9KiD85jBc+ib3y2MVFG93flAdkUE62Rmane+29UfESrx5Aui4q+q0fHkq69iZmGZhYof9N+R+aydjef8pCbJOO4w5DnpKMLDubeH6BSIfhm4I1XqctSix14wrBsnpfCORK+fyh/cqr/YaEtEeK/LQIW+OJ8hELL+GOQbtKFIB15R55mccD7/WKLghO6abHdI61cYkoPMDjskp+ipsFRlskVUKDdKJCGThHioRbnvsna9YSJVxMKYCo82MTbQ8i/LNfEF8vqOABARnNrwk6AhkHJEbnUiLIojafrAgdYeXHgyfuhvaqaJ6miAjWV1AE8p0KO2lTqaToSs2ipmBpIJRUI58Tyh/m8G06N0v7oEn7iCYbSoZ8f8T0bkfhcprc93v0Pqr71ay0baM9lvEl/qFY4yTWQuETcmuo3Et4c69j3BpVrqgJniTULBIfOdftzothPofWV8W6/hg5H4ebTIkzjL/CZQJmRTOVmrAO4t0JVPgjwm5OH5ceOlVLee3AJzl0priuxu7DIS5FkO2fggCSPh89DfR42m5bykg62PB1VJtwFhUX4iPAnSadgsKpbPXfBtKrlcA08BnXO6UW/THBubMD2/POF4M1m6eW1IpY7n96uIjM5UW9Od1uHu6cO6CNT85gsvg8AdCQI0XlEBsMu7rm+4ZxQ7ia856p/ig1F41EFf2mnqYE0C+7GucexToxVYBHe9YQPzkH4LRoWAU/BjijN4tulHJ+MvGgGuQMBe22mkNstmuYqS56IFjTNOxGyxDjN7qxO6rSsrBZgopeiZxSTWggR3p1o2n6o+/6lCV+tlwcCFbInr+wzyfjf
 zpAyZHE2
 SKwyqjSc9n28McOjzY7rFR07BwyeVoVgbZ5NftaBhdg5iBICgSpbnK5gYzBV6anMZuVxHqFOapYOf1BaxEB8VJjhEDokhtZFMFVFcIWbhIE/vz7gqD6j7vIKJAW1UbTL8CMuVlZDPR+tr32vdi3md4xtpjbx4nsK/LCmcWlsnXuqO+Yy9++yVZjKP0tgqbsh2BrOilLkrTomAyIqDTci6W3MyzJIqaBnU6VWf1uLmuu5Opvr3Q60vR0tnmXla9N3N9qnzAnN99SzgX+epyNOGcIbpcidxrdi4YBQJF93YtVPutbT0rAU44dooxE5T/6Hi5YhLk2fXcINBlmRnwQ4P+Pa9AzVEQDWOjRjmVXjtvnV+2xSKRAuYRBMLn6X9RYBXc5coPZLLE8dGcB7aM+kZlOJbx/PpVrbKCYkLRIci8JiDzjCbgOD+zI4J91VhrSg9OERVV2wCZoYnrrmS6vZB/UeWTyfZvr83vJ0ZgjYg1lBcprNPBZ14v4Yf85jehg+Wpba4f/TD6Ii1gqDt5J5nNYCh7mkYp0lZJoQQPosf2lZJSnllUswf0HDZH79pdrX6RNR9wWh677y0xi62wafaMjJN+laU4PvG0SLIXb8voCcx0HtlqBwa2ZPoaz2k5tBZv5TLNN55FKbNBgEeIYP92uMjXkdCj2s0e5mMM9zoG73HZTSYf+K57A6VItgIhMXD4uKjxtmJBGm8dChFWSPYgnWlWB/u667RJqMkikVUZkEsI1qBdLVBQ0eWG9K/lUfdAsPS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Narrow the lock scopes in swap_device_enable() and swap_device_disable(),
drop the swapon boolean from add_to_avail_list(), and document the flag
lifetime and locking rules in include/linux/swap.h.

Before:
- swap_device_enable() held swap_lock and si->lock across nr_swap_pages,
  total_swap_pages, swap_active_head, setting SWP_WRITEOK, and
  add_to_avail_list(si, true).
- swap_device_disable() held swap_lock and si->lock across
  del_from_avail_list(si, true), swap_active_head removal, nr_swap_pages,
  and total_swap_pages.

After:
- Setting or clearing SWP_WRITEOK still holds all three locks in order:
  swap_lock, si->lock, and swap_avail_lock. Any reader holding any one of
  those locks remains serialized with SWP_WRITEOK transitions. After
  clearing SWP_WRITEOK, swapoff takes and releases each cluster lock to
  drain operations that may have seen the flag set.
- swap_active_head, total_swap_pages, and nr_swap_pages updates stay
  under swap_lock, while si->lock is released right after the SWP_WRITEOK
  transition because si->lock only protects per-device cluster lists and
  SWP_WRITEOK checks in isolate_lock_cluster().
- add_to_avail_list() runs outside swap_lock under swap_avail_lock and
  rechecks SWP_WRITEOK and SWAP_USAGE_OFFLIST_BIT. If a concurrent
  swapoff clears SWP_WRITEOK first, add_to_avail_list() skips adding; if
  add_to_avail_list() runs first, swapoff removes the entry under
  swap_avail_lock.

Suggested-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 include/linux/swap.h | 25 +++++++++++++---------
 mm/swapfile.c        | 51 +++++++++++++++++++++++++-------------------
 2 files changed, 44 insertions(+), 32 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index a3a98dc474c3..e1589b995bd2 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -188,6 +188,20 @@ struct swap_extent {
 	((offsetof(union swap_header, magic.magic) - \
 	  offsetof(union swap_header, info.badpages)) / sizeof(int))
 
+/*
+ * Most flags are immutable while the device is active. Teardown clears
+ * SWP_ACTIVATED after draining allocations and live references.
+ *
+ * - SWP_USED reserves the descriptor under swap_lock. A failed swapon
+ *   or a completed swapoff clears it so the descriptor can be reused.
+ * - SWP_WRITEOK updates take swap_lock, si->lock and
+ *   swap_avail_lock, in that order. Readers holding any one of these
+ *   locks serialize with the update.
+ *   Cluster locks are taken separately. After clearing SWP_WRITEOK,
+ *   swapoff takes and releases each cluster lock to wait for users
+ *   that may have seen the flag set. This does not wait for pending I/O.
+ * - SWP_HIBERNATION pins the device under swap_lock.
+ */
 enum {
 	SWP_USED	= (1 << 0),	/* is slot in swap_info[] used? */
 	SWP_WRITEOK	= (1 << 1),	/* ok to write to this swap?	*/
@@ -255,16 +269,7 @@ struct swap_info_struct {
 	struct block_device *bdev;	/* swap device or bdev of swap file */
 	struct file *swap_file;		/* seldom referenced */
 	struct completion comp;		/* seldom referenced */
-	spinlock_t lock;		/*
-					 * protect map scan related fields like
-					 * inuse_pages and all cluster lists.
-					 * Other fields are only changed
-					 * at swapon/swapoff, so are protected
-					 * by swap_lock. changing flags need
-					 * hold this lock and swap_lock. If
-					 * both locks need hold, hold swap_lock
-					 * first.
-					 */
+	spinlock_t lock;		/* Protects cluster lists and SWP_WRITEOK */
 	struct work_struct discard_work; /* discard worker */
 	struct work_struct reclaim_work; /* reclaim worker */
 	struct list_head discard_clusters; /* discard clusters list */
diff --git a/mm/swapfile.c b/mm/swapfile.c
index ad694890359c..46f7eebfce2d 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1270,11 +1270,11 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 
 	if (swapoff) {
 		/*
-		 * Forcefully remove it. Clear the SWP_WRITEOK flags for
-		 * swapoff here so it's synchronized by both si->lock and
-		 * swap_avail_lock, to ensure the result can be seen by
-		 * add_to_avail_list.
+		 * Forcefully remove it. Clear SWP_WRITEOK for swapoff under
+		 * swap_lock, si->lock, and swap_avail_lock so the update is
+		 * visible to add_to_avail_list() and isolate_lock_cluster().
 		 */
+		lockdep_assert_held(&swap_lock);
 		lockdep_assert_held(&si->lock);
 		si->flags &= ~SWP_WRITEOK;
 		atomic_long_or(SWAP_USAGE_OFFLIST_BIT, &si->inuse_pages);
@@ -1299,21 +1299,21 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 }
 
 /* SWAP_USAGE_OFFLIST_BIT can only be cleared by this helper. */
-static void add_to_avail_list(struct swap_info_struct *si, bool swapon)
+static void add_to_avail_list(struct swap_info_struct *si)
 {
 	long val;
 	unsigned long pages;
 
 	spin_lock(&swap_avail_lock);
 
-	/* Corresponding to SWP_WRITEOK clearing in del_from_avail_list */
-	if (swapon) {
-		lockdep_assert_held(&si->lock);
-		si->flags |= SWP_WRITEOK;
-	} else {
-		if (!(READ_ONCE(si->flags) & SWP_WRITEOK))
-			goto skip;
-	}
+	/*
+	 * Add the device to the avail list if SWP_WRITEOK is set and
+	 * SWAP_USAGE_OFFLIST_BIT is still set. Swapoff clears
+	 * SWP_WRITEOK first, so the device won't be re-added after
+	 * swapoff starts unless swap_device_enable() re-enables it.
+	 */
+	if (!(READ_ONCE(si->flags) & SWP_WRITEOK))
+		goto skip;
 
 	if (!(atomic_long_read(&si->inuse_pages) & SWAP_USAGE_OFFLIST_BIT))
 		goto skip;
@@ -1369,7 +1369,7 @@ static void swap_usage_sub(struct swap_info_struct *si, unsigned int nr_entries)
 	 * add it to the plist.
 	 */
 	if (unlikely(val & SWAP_USAGE_OFFLIST_BIT))
-		add_to_avail_list(si, false);
+		add_to_avail_list(si);
 }
 
 static void swap_range_alloc(struct swap_info_struct *si,
@@ -3141,14 +3141,19 @@ static int setup_swap_extents(struct swap_info_struct *sis,
 static void swap_device_enable(struct swap_info_struct *si)
 {
 	spin_lock(&swap_lock);
+
 	spin_lock(&si->lock);
+	spin_lock(&swap_avail_lock);
+	si->flags |= SWP_WRITEOK;
+	spin_unlock(&swap_avail_lock);
+	spin_unlock(&si->lock);
+
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
 	plist_add(&si->list, &swap_active_head);
-	/* Add back to available list */
-	add_to_avail_list(si, true);
-	spin_unlock(&si->lock);
 	spin_unlock(&swap_lock);
+
+	add_to_avail_list(si);
 }
 
 static int swap_device_disable(struct address_space *mapping,
@@ -3182,12 +3187,14 @@ static int swap_device_disable(struct address_space *mapping,
 	}
 	vm_unacct_memory(si->pages);
 
+	/* Serialize with the WRITEOK check in isolate_lock_cluster(). */
 	spin_lock(&si->lock);
 	del_from_avail_list(si, true);
+	spin_unlock(&si->lock);
+
 	plist_del(&si->list, &swap_active_head);
-	atomic_long_sub(si->pages, &nr_swap_pages);
 	total_swap_pages -= si->pages;
-	spin_unlock(&si->lock);
+	atomic_long_sub(si->pages, &nr_swap_pages);
 
 	end = ALIGN(si->max, SWAPFILE_CLUSTER);
 unlock:
@@ -3196,10 +3203,10 @@ static int swap_device_disable(struct address_space *mapping,
 		return err;
 
 	/*
-	 * Called after clearing SWP_WRITEOK, ensures cluster_alloc_range
-	 * sees the updated flags, so there will be no more allocations.
+	 * The swap allocator doesn't take swap_lock. Looping through every
+	 * cluster lock after clearing SWP_WRITEOK ensures that allocators see
+	 * the updated flag and that no allocation remains in flight.
 	 */
-	BUG_ON(si->flags & SWP_WRITEOK);
 	for (offset = 0; offset < end; offset += SWAPFILE_CLUSTER) {
 		ci = swap_cluster_lock(si, offset);
 		swap_cluster_unlock(ci);


