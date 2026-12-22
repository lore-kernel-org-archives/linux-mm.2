Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5D19606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBV/Wr0U
Received: by kanga.kvack.org (Postfix)
	id 25AB96B05C5; Mon, 21 Dec 2026 21:52:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 232B76B05C6; Mon, 21 Dec 2026 21:52:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F9726B05C7; Mon, 21 Dec 2026 21:52:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B60046B05C5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:52:04 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2C5EDC01BB
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:04 +0000 (UTC)
X-FDA: 85570094568.25.6421F5A
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	by imf20.hostedemail.com (Postfix) with ESMTP id 45FD91C0017
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:02 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="kBV/Wr0U";
	spf=pass (imf20.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.173 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907922;
	b=of2fJT31MtNDKRsZ7cFtLXV2Y1KKZS2YaHdI1e+U69bPCCBNPiMPmuTDIH4TFG8Z39QiNT
	kMqPk8ydmOZCuaynxKdjBJwZpsJwqONEA8Q4C8mk2xzJrqucXxn6vCZSSikN2UPZBIGl/1
	4QWwcRpwWXu1qTKCQlsOXDp6VMf/guA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JbZz6Ogb5V0nrEmlsf64E6gceD7IIF5yMF0jetai+Yw=;
	b=VmrNtWlc8T1I4TbqiI9ufCCnGhSDwrQovbw8q7MiTZE1jQVUY8fJbRaKVUhCaj0DCIpMpq
	vcYvLyl2F8NOGc/T0L7rirtbDbyec01+SUzybw/1wGOOhsg4A58iUigMkAcbJmo9zK6ITR
	5fT7QYOZ4fvfCUob9TFkA/5TpmdG0sE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="kBV/Wr0U";
	spf=pass (imf20.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.173 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b271e573adso154133b3a.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907921; x=1798512721; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JbZz6Ogb5V0nrEmlsf64E6gceD7IIF5yMF0jetai+Yw=;
        b=kBV/Wr0UWBmjfwhaeUFKZgFa7fie961Kt9G5BXAvQMH8yrEYzRU0l7vH6qLqkjWMaF
         vCkhekttJ0jCK9VReFTiB2FKF9uCsdNyZbqutAqQd69YJQQCbY77Mzm5K/QaUObGE0pH
         q+29WrBEY6vEktM+72FeNfrCKc0pGzLAXjZk45q75I04t4lvIObST+PLckbcCy3EfH6c
         3nk54pGpvFgrKbYsIwnc3N/CqPeqaPzV00egqKhYRvQ2Usfmt7EBHy2rHrKWlT1tbO5G
         E9SAIkksWf7VwypFppgzuSaQ2DSxGgfz5cqUEzGiIKa0b+DSls66xABsOIbkmLkHDUHp
         v1dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907921; x=1798512721;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbZz6Ogb5V0nrEmlsf64E6gceD7IIF5yMF0jetai+Yw=;
        b=hKu7yKjBFqXJDj3Df6dHsUxLnFpqdQM646y09JaafAoFZHdog+f5xwL941IU4ebGX5
         HPhc2c8CPvxSaEr7R4GnnmK2kEu5+7V6BZkyalW4kWUgYMOX2tYYVFliubMp5QFV/IIc
         uV7/9BMSFEMXQ48/grrdGoG45m5uZZVjUgqs6BxCpEHzA+WvtEsCFJgROHtsANdKaiUQ
         +LzPpGpSNHyGGWUPenftekPl6JPebIPSUfEn0kBmcGCwdiH8UkqCiGo1QQP/qdRab+Cy
         yXRKrOrvwvif22Z7gjCWPuB5i7X0o8KWOLNsIp8RpHdE58iqTT/jD/13++Srj2rbYsgQ
         gWGQ==
X-Gm-Message-State: AB4q+uGxTx3Xi+6KoDrRL1OkoE70uxab7sxWexZ6g4tfN63sn4Y+jO58
	bSXNLLaWiUwpuuVqxBRrQRHGOl9kqLa+WgbG4GccLy9ebPfNO+tBezuPHl6XMdAVNIA=
X-Gm-Gg: AZFdTZf4+REM5QQ2nTRGF5FqLH+bUrnA8fyxfX+U5FC2pz8VjmpmCVfZdQTqAhhca2e
	8ov/GBbIb7J8c2lJiiw0M2+7QOtSI/9JlXZ6/pfPo6oTOVOU3gYupwZbWPnPeLDG9Yt5XRUmpHE
	Afeyweyk2ZkBOqh53yYcs+qhBIROYBFlEFaXmGFZzDluiOiuwDvI3TQgcFA27WlOfYjywaaIRM8
	sWCsA53cDEzrDgm9z7+k2FO8ukxEr3Oxmg2XRUIMu3iHYnHReBaXtQ8080D3lhp8YpMY21bH88P
	t82KZq4P24jfWu8r57+ND72svS7//xH5enBeHGFlrAtt41f99C55/DpCSL2CNIKHRnR3lB21CNg
	Ki5yJQtshYYqSSpRwn90ypLVzikH4bCUoyy/TfXQY2fiAGVSuSrSMhnuYuDeuNGjTwMZe7SG80Q
	uyW65Rilrkxg2KeCTsxqyytX9T4VWbF8aosU8FFZ6KaoP839q9RrhJXZTM/i+ZbsAie1q1zskr8
	9I7WXn9r2QMZedvUIUohItJLdxyXFlzdHbdXmjb38XcadX59ddnf5US8vF4SFTxyQcGNrAVrQ8f
	bS9iSiL7DYMfoPnjvro1AU45dNSxuoCQiW/8j+WO25Am261EUoEWaeh39eLgUG4hxImBUElMh9v
	8E/q223s=
X-Received: by 2002:a05:6a00:94f2:b0:8f2:2bc5:3ec9 with SMTP id d2e1a72fcca58-8f274c64f74mr556833b3a.15.1797907920858;
        Mon, 21 Dec 2026 18:52:00 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:00 -0800 (PST)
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
Subject: [PATCH v6 09/15] mm/swap: change back to use each swap device's percpu cluster
Date: Tue, 22 Dec 2026 10:50:49 +0800
Message-ID: <20261222102026.16f384397572-10-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 45FD91C0017
X-Rspam-User:
X-Stat-Signature: 7qsbeki8e35ckbtncprmn59m3caghikt
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797907922-73257
X-HE-Meta: U2FsdGVkX19q99QOCIYrEin6AMv0rdVWb7qehNq2ueEU3aOA6zFmgDsLIFFwpNPvgQolLgjII8OXTF0i82tgJo18sUF0tqIwnJmc1pwjl00z3hPrRP8AjPomdEp/hCQt22EBEtP9Tbj7PK5eiR8OzenJrj37vS80FfvY836Gti+x4iidpTAuFsrY00K0tHhPP2zbMcCQt3tNM4HbpGQr/ddFsdh4M4zQE+2P35KVNPSSpJSPFOppsnvBdiz1IGbE5+O3Bo+BRtyD2l3nooRKXiNRq9+06uYezG8HbKfSn42U1hv7NlJN+oKOQWpaKOvY/xxmU8EbYL/ubY5B53sb0JSz0jJ4P5a4+xH+LxksKvLO0SpB+U7T0XFr+E/iMYw0+euA9PA42alGzAhnGpOOdCayFnJVt8BipbTDG70coPzCGsbnQph/21SUjUbc8WIVfeTK4Qw/uiwkoOm7VbdsJ672uOo/E4vaQC7HUPy146/b1HIJg8AJncaJbL9ezhZZMFM/TBMAj1QiWg4aovFypNatetG2m18xIJmXcLy7XLjbPfaf5UNewAEUeHQnNRsUqCP3wjPQO8QzoeAIOMAJFs9OVhoHkhOIW6ZP+1ihbEE4jOMm4afCV/Bzu+qHKNM9i7DO6Uf8rcEQ2MWF3latZCfdRqdSGU/OjhPuyRk/VYoDy38BNOTBIOPgR0sQY/pzz5EyE8Iv/24SwqVetbsnJKuQh+3SlozcdIgw37oavkirPLMfbRE5CsK9oOZ8DM2ZgTXAbAOh3B6F2r0hkF2x8lQMkei0cQbhHZWKaZuFP6yAr/rtDe8wj/nCrgnJ5Duddp7mzXLIa50/MESdXPhwdONsVZNpJzNI1JQ+StzulX+cq1z6MVlbeDinvjCpHEIuUNui7Huz1nsL724sGRachUT6yol6x/imemBnOm5PZPXCWBK5Rs1aJmiPTA36Q+IWH+Stnsy3bgRIMgoCeGa
 hNz9g9ce
 fdvD+lnbiyZUEYV8ZoQ4bEMuJImhAX81JSEPFykUHleuzeLkc7qdCxwVsfRGHIhPAZAjScnGVxXkVx3Wbq4wrPmWQzG8lE8ZGRUZ0vvqjF4aFEJnxNRqOFkGC1iC6gyOt0FbkUUWQTxPn1fUkgZtCNc6fe9bceE2mRMtW6W5zPsx83Ts1XT5tfdfuRGi7abvGHYsAx9cFE5F+sf2DVTj+63zjyu/kCKkMHDKleYrBadW8vJtl6DLe476Mht4YtFmzVvFQ7e5wJb5pjuNTxv8YOak93+h7ii2ORSGN3PBOYow/F4hyJUvTng+U1AFgxetaedQ6K0GJ866GvRmmXENs1IyxTlgjK5SmUJHAmKsxwWuLJ13z/F5o8INgvFD+lEHw9BTe4He1NXTE3sGOgm2bz7n+oC71V3wMGs+P3lLktzSE40W6Zc81gmuAPbbpTwyc//P7gGQNQhq2sFffVrXSvNf2Pj0ku3xIvqXcxTkiDq0f1QnlnhQ1PC8bC/UjLwzWQ6gyY0zkrYD2TcrtdIS4vMrZtW5R7cvZjYHqfsIHCXJkHTlLvco1m5KERVlt+xkxOlfbNADc9pqoQQ/2xWG6oJvvrLSg6uBEhf8Zhuw45Uk9EdkioPKr1sIuamO0O8N5T8nFxmoE4nuE3jGKJ/Xr8ScXnGvmYkbp0brC5hyiXsYLoTMvycJaXar+NsvzgqjciFk67R7xnrRvOooU3XvK7YglvOc+9E+oRZEvKqI05lesfdaKjbirnmnEm3WbkcJ7rbqrBZaCSsAJ9ijDZWCZ5iWyvnmviJrRMqKkVmLwl0nIg1S4CbDPcXowPQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Youngjun Park <youngjun.park@lge.com>

This reverts commit 1b7e90020eb7 ("mm, swap: use percpu cluster as
allocation fast path").

The global percpu cluster causes several issues:

1) It prevents efficient swap allocation for users that do not want
   the default swap device policy.  Because the cluster cache sits
   above device selection, users that need a different policy must
   bypass or replace the cache. This complicates incoming ideas like
   swap tiering.

2) It can bypass a caller's preferred device policy. Consider a future
   policy with per-memcg device restrictions: memcg1 can access devices
   A and B, where A has higher priority; memcg2 can only access B. Memcg2
   can write the global percpu cluster with device B, then memcg1 takes B
   in the fast path even though higher-priority device A is not exhausted.

3) The fast-path / slow-path design bundled with the global per-CPU
   cache is problematic: only the fast path uses the global cache,
   and the slow path is forced to rotate the allocation list.  This
   complicates consumers like discard.

Revert to per-device percpu clusters first.  A later patch will
introduce new infrastructure for a high-performance global
allocation path.

Suggested-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Baoquan He <bhe@redhat.com>
Signed-off-by: Baoquan He <bhe@redhat.com>
Signed-off-by: Youngjun Park <youngjun.park@lge.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 include/linux/swap.h |  13 +++-
 mm/swapfile.c        | 171 ++++++++++++++-----------------------------
 2 files changed, 63 insertions(+), 121 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index 2aa48afa5ae3..d1dd28a84341 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -237,10 +237,17 @@ enum {
 #endif
 
 /*
- * We keep using same cluster for rotational device so IO will be sequential.
- * The purpose is to optimize SWAP throughput on these device.
+ * We assign a cluster to each CPU, so each CPU can allocate swap entry from
+ * its own cluster and swapout sequentially. The purpose is to optimize swapout
+ * throughput.
  */
+struct percpu_cluster {
+	local_lock_t lock; /* Protect the percpu_cluster above */
+	unsigned int next[SWAP_NR_ORDERS]; /* Likely next allocation offset */
+};
+
 struct swap_sequential_cluster {
+	spinlock_t lock; /* Serialize usage of global cluster */
 	unsigned int next[SWAP_NR_ORDERS]; /* Likely next allocation offset */
 };
 
@@ -263,8 +270,8 @@ struct swap_info_struct {
 					/* list of cluster that are fragmented or contented */
 	unsigned int pages;		/* total of usable pages of swap */
 	atomic_long_t inuse_pages;	/* number of those currently in use */
+	struct percpu_cluster	__percpu *percpu_cluster; /* per cpu's swap location */
 	struct swap_sequential_cluster *global_cluster; /* Use one global cluster for rotating device */
-	spinlock_t global_cluster_lock;	/* Serialize usage of global cluster */
 	struct rb_root swap_extent_root;/* root of the swap extent rbtree */
 	struct block_device *bdev;	/* swap device or bdev of swap file */
 	struct file *swap_file;		/* seldom referenced */
diff --git a/mm/swapfile.c b/mm/swapfile.c
index d1992a2456f7..4eb0adc6522e 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -148,18 +148,6 @@ static atomic_t proc_poll_event = ATOMIC_INIT(0);
 
 atomic_t nr_rotate_swap = ATOMIC_INIT(0);
 
-struct percpu_swap_cluster {
-	struct swap_info_struct *si[SWAP_NR_ORDERS];
-	unsigned long offset[SWAP_NR_ORDERS];
-	local_lock_t lock;
-};
-
-static DEFINE_PER_CPU(struct percpu_swap_cluster, percpu_swap_cluster) = {
-	.si = { NULL },
-	.offset = { SWAP_ENTRY_INVALID },
-	.lock = INIT_LOCAL_LOCK(),
-};
-
 /* May return NULL on invalid type, caller must check for NULL return */
 static struct swap_info_struct *swap_type_to_info(int type)
 {
@@ -526,9 +514,10 @@ static int swap_cluster_alloc_table(struct swap_info_struct *si,
 lock:
 	if (!locked) {
 		if (si) {
-			local_lock(&percpu_swap_cluster.lock);
-			if (!(si->flags & SWP_SOLIDSTATE))
-				spin_lock(&si->global_cluster_lock);
+			if (si->flags & SWP_SOLIDSTATE)
+				local_lock(&si->percpu_cluster->lock);
+			else
+				spin_lock(&si->global_cluster->lock);
 		}
 		spin_lock(&ci->lock);
 	}
@@ -613,9 +602,10 @@ swap_cluster_populate(struct swap_info_struct *si,
 	 * Only cluster isolation from the allocator does table allocation.
 	 * Swap allocator uses percpu clusters and holds the local lock.
 	 */
-	lockdep_assert_held(&this_cpu_ptr(&percpu_swap_cluster)->lock);
-	if (!(si->flags & SWP_SOLIDSTATE))
-		lockdep_assert_held(&si->global_cluster_lock);
+	if (si->flags & SWP_SOLIDSTATE)
+		lockdep_assert_held(this_cpu_ptr(&si->percpu_cluster->lock));
+	else
+		lockdep_assert_held(&si->global_cluster->lock);
 	lockdep_assert_held(&ci->lock);
 
 	if (!swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
@@ -628,9 +618,10 @@ swap_cluster_populate(struct swap_info_struct *si,
 	 * the potential recursive allocation is limited.
 	 */
 	spin_unlock(&ci->lock);
-	if (!(si->flags & SWP_SOLIDSTATE))
-		spin_unlock(&si->global_cluster_lock);
-	local_unlock(&percpu_swap_cluster.lock);
+	if (si->flags & SWP_SOLIDSTATE)
+		local_unlock(&si->percpu_cluster->lock);
+	else
+		spin_unlock(&si->global_cluster->lock);
 
 	ret = swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
 					     GFP_KERNEL, false);
@@ -752,7 +743,7 @@ static bool swap_do_scheduled_discard(struct swap_info_struct *si)
 		ci = list_first_entry(&si->discard_clusters, struct swap_cluster_info, list);
 		/*
 		 * Delete the cluster from list to prepare for discard, but keep
-		 * the CLUSTER_FLAG_DISCARD flag, percpu_swap_cluster could be
+		 * the CLUSTER_FLAG_DISCARD flag, there could be percpu_cluster
 		 * pointing to it, or ran into by relocate_cluster.
 		 */
 		list_del(&ci->list);
@@ -1107,12 +1098,10 @@ static unsigned int alloc_swap_scan_cluster(struct swap_info_struct *si,
 out:
 	relocate_cluster(si, ci);
 	swap_cluster_unlock(ci);
-	if (si->flags & SWP_SOLIDSTATE) {
-		this_cpu_write(percpu_swap_cluster.offset[order], next);
-		this_cpu_write(percpu_swap_cluster.si[order], si);
-	} else {
+	if (si->flags & SWP_SOLIDSTATE)
+		this_cpu_write(si->percpu_cluster->next[order], next);
+	else
 		si->global_cluster->next[order] = next;
-	}
 	return found;
 }
 
@@ -1213,13 +1202,17 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	if (order && !(si->flags & SWP_BLKDEV))
 		return 0;
 
-	if (!(si->flags & SWP_SOLIDSTATE)) {
+	if (si->flags & SWP_SOLIDSTATE) {
+		/* Fast path using per CPU cluster */
+		local_lock(&si->percpu_cluster->lock);
+		offset = __this_cpu_read(si->percpu_cluster->next[order]);
+	} else {
 		/* Serialize HDD SWAP allocation for each device. */
-		spin_lock(&si->global_cluster_lock);
+		spin_lock(&si->global_cluster->lock);
 		offset = si->global_cluster->next[order];
-		if (offset == SWAP_ENTRY_INVALID)
-			goto new_cluster;
+	}
 
+	if (offset != SWAP_ENTRY_INVALID) {
 		ci = swap_cluster_lock(si, offset);
 		/* Cluster could have been used by another order */
 		if (cluster_is_usable(ci, order)) {
@@ -1233,7 +1226,6 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 			goto done;
 	}
 
-new_cluster:
 	if (swap_prefer_free_cluster(si)) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
@@ -1286,8 +1278,10 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 			goto done;
 	}
 done:
-	if (!(si->flags & SWP_SOLIDSTATE))
-		spin_unlock(&si->global_cluster_lock);
+	if (si->flags & SWP_SOLIDSTATE)
+		local_unlock(&si->percpu_cluster->lock);
+	else
+		spin_unlock(&si->global_cluster->lock);
 
 	return found;
 }
@@ -1440,41 +1434,8 @@ static bool get_swap_device_info(struct swap_info_struct *si)
 	return true;
 }
 
-/*
- * Fast path try to get swap entries with specified order from current
- * CPU's swap entry pool (a cluster).
- */
-static bool swap_alloc_fast(struct folio *folio)
-{
-	unsigned int order = folio_order(folio);
-	struct swap_cluster_info *ci;
-	struct swap_info_struct *si;
-	unsigned int offset;
-
-	/*
-	 * Once allocated, swap_info_struct will never be completely freed,
-	 * so checking it's liveness by get_swap_device_info is enough.
-	 */
-	si = this_cpu_read(percpu_swap_cluster.si[order]);
-	offset = this_cpu_read(percpu_swap_cluster.offset[order]);
-	if (!si || !offset || !get_swap_device_info(si))
-		return false;
-
-	ci = swap_cluster_lock(si, offset);
-	if (cluster_is_usable(ci, order)) {
-		if (cluster_is_empty(ci))
-			offset = cluster_offset(si, ci);
-		alloc_swap_scan_cluster(si, ci, folio, offset);
-	} else {
-		swap_cluster_unlock(ci);
-	}
-
-	put_swap_device(si);
-	return folio_test_swapcache(folio);
-}
-
 /* Rotate the device and switch to a new cluster */
-static void swap_alloc_slow(struct folio *folio)
+static void swap_alloc_entry(struct folio *folio)
 {
 	struct swap_info_struct *si, *next;
 
@@ -1843,10 +1804,7 @@ int folio_alloc_swap(struct folio *folio)
 	}
 
 again:
-	local_lock(&percpu_swap_cluster.lock);
-	if (!swap_alloc_fast(folio))
-		swap_alloc_slow(folio);
-	local_unlock(&percpu_swap_cluster.lock);
+	swap_alloc_entry(folio);
 
 	if (!order && unlikely(!folio_test_swapcache(folio))) {
 		if (swap_sync_discard())
@@ -2252,31 +2210,14 @@ void swap_put_entries_direct(swp_entry_t entry, int nr)
  */
 swp_entry_t swap_alloc_hibernation_slot(int type)
 {
-	struct swap_info_struct *pcp_si, *si = swap_type_to_info(type);
-	unsigned long pcp_offset, offset = SWAP_ENTRY_INVALID;
-	struct swap_cluster_info *ci;
+	struct swap_info_struct *si = swap_type_to_info(type);
+	unsigned long offset = SWAP_ENTRY_INVALID;
 	swp_entry_t entry = {0};
 
 	if (!si)
 		goto fail;
 
-	/*
-	 * Try the local cluster first if it matches the device. If
-	 * not, try grab a new cluster and override local cluster.
-	 */
-	local_lock(&percpu_swap_cluster.lock);
-	pcp_si = this_cpu_read(percpu_swap_cluster.si[0]);
-	pcp_offset = this_cpu_read(percpu_swap_cluster.offset[0]);
-	if (pcp_si == si && pcp_offset) {
-		ci = swap_cluster_lock(si, pcp_offset);
-		if (cluster_is_usable(ci, 0))
-			offset = alloc_swap_scan_cluster(si, ci, NULL, pcp_offset);
-		else
-			swap_cluster_unlock(ci);
-	}
-	if (!offset)
-		offset = cluster_alloc_swap_entry(si, NULL);
-	local_unlock(&percpu_swap_cluster.lock);
+	offset = cluster_alloc_swap_entry(si, NULL);
 	if (offset)
 		entry = swp_entry(si->type, offset);
 
@@ -3252,28 +3193,6 @@ static void free_swap_cluster_info(struct swap_cluster_info *cluster_info,
 	kvfree(cluster_info);
 }
 
-/*
- * Called after swap device's reference count is dead, so
- * neither scan nor allocation will use it.
- */
-static void flush_percpu_swap_cluster(struct swap_info_struct *si)
-{
-	int cpu, i;
-	struct swap_info_struct **pcp_si;
-
-	for_each_possible_cpu(cpu) {
-		pcp_si = per_cpu_ptr(percpu_swap_cluster.si, cpu);
-		/*
-		 * Invalidate the percpu swap cluster cache, si->users
-		 * is dead, so no new user will point to it, just flush
-		 * any existing user.
-		 */
-		for (i = 0; i < SWAP_NR_ORDERS; i++)
-			cmpxchg(&pcp_si[i], si, NULL);
-	}
-}
-
-
 SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 {
 	struct swap_info_struct *p = NULL;
@@ -3323,7 +3242,6 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 
 	flush_work(&p->discard_work);
 	flush_work(&p->reclaim_work);
-	flush_percpu_swap_cluster(p);
 
 	destroy_swap_extents(p, p->swap_file);
 
@@ -3344,6 +3262,8 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	percpu_up_write(&swapon_rwsem);
 	arch_swap_invalidate_area(p->type);
 	zswap_swapoff(p->type);
+	free_percpu(p->percpu_cluster);
+	p->percpu_cluster = NULL;
 	kfree(p->global_cluster);
 	p->global_cluster = NULL;
 	free_swap_cluster_info(cluster_info, maxpages);
@@ -3691,7 +3611,7 @@ static int setup_swap_clusters_info(struct swap_info_struct *si,
 {
 	unsigned long nr_clusters = DIV_ROUND_UP(maxpages, SWAPFILE_CLUSTER);
 	struct swap_cluster_info *cluster_info;
-	int err = -ENOMEM;
+	int cpu, err = -ENOMEM;
 	unsigned long i;
 
 	cluster_info = kvzalloc_objs(*cluster_info, nr_clusters);
@@ -3701,13 +3621,26 @@ static int setup_swap_clusters_info(struct swap_info_struct *si,
 	for (i = 0; i < nr_clusters; i++)
 		spin_lock_init(&cluster_info[i].lock);
 
-	if (!(si->flags & SWP_SOLIDSTATE)) {
+	if (si->flags & SWP_SOLIDSTATE) {
+		si->percpu_cluster = alloc_percpu(struct percpu_cluster);
+		if (!si->percpu_cluster)
+			goto err;
+
+		for_each_possible_cpu(cpu) {
+			struct percpu_cluster *cluster;
+
+			cluster = per_cpu_ptr(si->percpu_cluster, cpu);
+			for (i = 0; i < SWAP_NR_ORDERS; i++)
+				cluster->next[i] = SWAP_ENTRY_INVALID;
+			local_lock_init(&cluster->lock);
+		}
+	} else {
 		si->global_cluster = kmalloc_obj(*si->global_cluster);
 		if (!si->global_cluster)
 			goto err;
 		for (i = 0; i < SWAP_NR_ORDERS; i++)
 			si->global_cluster->next[i] = SWAP_ENTRY_INVALID;
-		spin_lock_init(&si->global_cluster_lock);
+		spin_lock_init(&si->global_cluster->lock);
 	}
 
 	/*
@@ -3980,6 +3913,8 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 bad_swap_unlock_inode:
 	inode_unlock(inode);
 bad_swap:
+	free_percpu(si->percpu_cluster);
+	si->percpu_cluster = NULL;
 	kfree(si->global_cluster);
 	si->global_cluster = NULL;
 	inode = NULL;


