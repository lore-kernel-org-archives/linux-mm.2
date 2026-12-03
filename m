Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8465606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qnSEJeKA
Received: by kanga.kvack.org (Postfix)
	id D3C3F6B05DC; Thu,  3 Dec 2026 13:16:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CED6A6B05DD; Thu,  3 Dec 2026 13:16:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDC5F6B05DE; Thu,  3 Dec 2026 13:16:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 97E1B6B05DC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:16:03 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 34BA21A0381
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:03 +0000 (UTC)
X-FDA: 85503475806.29.02D413D
Received: from mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
	by imf23.hostedemail.com (Postfix) with ESMTP id 221E8140007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:00 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qnSEJeKA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.106 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321761;
	b=BCJyxFJE6XKBNCxAIRQ5abyOAW9HQi1IAwj2KpsYI7GMOi3O7D5eDRXMM7Rg+p63zez2sw
	rALpHysO5obuoKfH6Wcwb1sMJIv6aKXnU0uGmvsMVx3IzCOJNVcX/aa1HZ0oLOzYpMMyCR
	4Xt8UhVUtmUl6UMEWaYr6pBq21YeP8s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321761;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v0p3oGayeEeLTloJjXJK1u/IpSuqK9tW8posy9xF/XA=;
	b=a2EtpAu87e9Hs7sTr1pMRgq4jHAT6Us6KFnOoPLdP0DUX3Cni5uZhO/FGqQ/k1HGHKAeQv
	O6pKvMr91qCT6zsHZVTsOSthwtaUipPlWZFsei7K+5AfbyJG9kWH3HjUmJoAhnuw+N+bSO
	V3eK067AxuK0E6QeE7FLnS+VlJFL99o=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qnSEJeKA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.106 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fDjTfeACBN6Ww3bRn7FEHG4fCjsGDCmADB3uwQWtt5s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321759; v=1; x=1796926559;
 b=qnSEJeKApSMgU6Wq8oKTZwQdF0xaXQjUaQ+he3m0Oordruh7xFoFeIZFZoIU074XOIF1GkT4
 E+wQd+048JztKg7pvhxevUK5+KfhPG6//VldopUl2WVmjUHp5Ks75iayCr8F1J8myqxgBAMaXhw
 feWI6nMzAACsXuddV8E7ptNA=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 5680c7ad95cdb85a;
	Thu, 03 Dec 2026 18:15:59 +0000
X-Mizu-Trace-ID: 5680c7ad95cdb85a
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
Subject: [PATCH v2 24/32] mm, swap: account xswap backends for cgroup v1
Date: Fri,  4 Dec 2026 02:13:11 +0800
Message-ID: <20261203181319.901844-25-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 221E8140007
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: wtgzrajo8hx9wmhh73aigi8ww733gwij
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796321760-218809
X-HE-Meta: U2FsdGVkX187kRbbgC97HWvgJ8YcG9SnSXCJUS5W3Y9cu6Xg62lSCuodg7/iOmfSsKEio2Ldddo5TmavPx7pLsuzU8+375yCDge64WNevSjSGeve8oZBNoBh6448WzEYZ0n6G3QEmG9Zf13NB2t8sMqrcjJH4OCRfw/ReJ8DkPXCwlQZGWEPsuG5HfTealDfYdI4XNviDSDnt6BGcoH1g6t4+2JJ1jZc2/Ohx91hIB6MdifgTHd2mEbOsIFZEAy2ABGSlACfjyMbEFB+Egw53t0LCt6pkZEM9RyfUv6GoLB6VpkEqXxtMGyPyjtc3R7ttYspmhUg6yYyUzRDNraR6geF0U0FuuQySk0Xz4vGUMSmqmpWxBK0+CqPHmsagjJM5v60ytDaKCHx37677hxV+K/vWW0NtohLZX+xatjwALg9/o0tpgs5QDZzz+fJ/+YlfxGgC2HVDv0qWbNm9dPpQqTXK+jDwru+oDiaxLMQ+ZEI4Adt6F47UTFWyV5GAPFWu8X7CN+U1JSbNx29Matx/NUvhc42wrIZ0jT9JtlHOZIztsQQWcmytVpiVbOquQ0L1aVAoVHVVHhJAlV2TXOE0XrfxSiWpbs1CE1LM7O1KuwNT3Vvhs1Zgek8nm/s4CrczOEuPNj72yq0p/wAkOuw+8tYw+NP143i9ry7xQRQS188KJ9NFIUopo4FfuTpNRxjnOj/23Yksg7Yxoco64m7+dOhcAlvvg7Hl6MoU3tyiZ9qn4f5n5mi9E95KiyChx17WBUKiI2H43i9z8gRsdLJL6YAdABdHdvXX3uo4Op1EKqwgXzNx39Zc6j4TqEsXCtnBE1I2oj27LmlItd4WOED2pnyMaJv3zaBfK7eZRq8SQMdJ3IlxHKXStWetmeR7cKfr/mm5s+Z5c8w4N6UVQqK15zBoOZRpalZ34IveCEbS86iXinhRkNQ1JiXYw86KVfEQvhZiHg4GquCDYbTqZt
 +zabJB58
 wBj9hBIleYn/ejdM1erDfPAWkK/Qys0un7Dq6CsXzf3P1Aq+FQV+9ZNeoBlCvP+ojwg8FbE/bOSIkN905sD7aw6S7iYdxuNgb5LXikXLjdDjpyKegWn+fzGGLtQaW6iStU95dztsrG9KLJnndnHkaDtd7s3IcrPFrfd9J6tcGcs6BLArVm58AQRlKhqAbKL14Sh02e9nUzd3HOjJBQbBa/HE+9Z/mZAAngnddEEOz5//9WYo2ap2n+eotqUt1XGkOUuixXnNoFrNA31mHZmAK3zwP9AfoDSyYGiINY+3ajIdQA82iRglqWZErV8UmQ5OdHD/lWdDNYuL/EZpkqoroxfkyNgu+jJ2z/GZK5eaKACnhYM5mLjVV9+tPGA9VWDP/afyy5Yas9XdrdB3rB6Wl5oekbVB34FLKSsdMBRlIpJ3KWQ3kliUR7ZlBilNfTiqSHc1N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

Cgroup v1 keeps the memsw charge on the swap slot, while v2 charges the
physical backing.  xswap uncharges the backing in several paths, so it
must not touch memsw in v1 mode:

- memcg_swap_free() skipped the uncharge for every xswap slot, so a
  zswap-only xswap slot leaked its memsw charge;
- the physical release paths uncharged memsw early, and swapin or slot
  free then uncharged it again.

Add mem_cgroup_swap_memsw_accounted() so the swap code can tell the two
modes apart.  In v1, leave memsw to the slot free/swapin path; in v2,
keep uncharging the physical backing when it is released.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 include/linux/swap.h |  6 ++++++
 mm/memcontrol.c      |  6 ++++++
 mm/swapfile.c        | 26 ++++++++++++++------------
 3 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index 43c2e258a5df..749fbd363eee 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -581,6 +581,7 @@ static inline void mem_cgroup_swap_put(unsigned short id,
 long mem_cgroup_get_folio_swap_margin(const struct folio *folio);
 long mem_cgroup_get_nr_swap_pages(const struct mem_cgroup *memcg);
 bool mem_cgroup_swap_full(const struct folio *folio);
+bool mem_cgroup_swap_memsw_accounted(void);
 #else
 static inline bool mem_cgroup_swap_get(struct folio *folio, unsigned short *id)
 {
@@ -622,6 +623,11 @@ static inline bool mem_cgroup_swap_full(const struct folio *folio)
 {
 	return vm_swap_full();
 }
+
+static inline bool mem_cgroup_swap_memsw_accounted(void)
+{
+	return false;
+}
 #endif
 
 /* for_each_managed_zone_pgdat - helper macro to iterate over all managed zones in a pgdat up to
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 9091af061ff8..583aef97e4d8 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6207,6 +6207,12 @@ void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages)
 	rcu_read_unlock();
 }
 
+/* Cgroup v1 keeps the swap charge on the slot; v2 keeps it on the backing. */
+bool mem_cgroup_swap_memsw_accounted(void)
+{
+	return do_memsw_account();
+}
+
 long mem_cgroup_get_nr_swap_pages(const struct mem_cgroup *memcg)
 {
 	long nr_swap_pages;
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 5de905970668..d8f09f46123a 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2417,13 +2417,12 @@ struct swap_info_struct *get_swap_device(swp_entry_t entry)
 }
 
 /*
- * An xswap entry was not charged at allocation, so there is nothing to
- * uncharge here and only the owner refs go.  Its backing, if any, was
- * uncharged when it was released.
+ * v2 charges the physical backing, not the xswap slot, so the backing
+ * release uncharged it. v1 keeps the memsw charge on the slot.
  */
 static void memcg_swap_free(unsigned short id, unsigned int nr, bool is_xswap)
 {
-	if (!is_xswap)
+	if (!is_xswap || mem_cgroup_swap_memsw_accounted())
 		mem_cgroup_swap_uncharge(id, nr);
 	mem_cgroup_swap_put(id, nr);
 }
@@ -3445,8 +3444,11 @@ static void xswap_release_slot_backend(struct swap_info_struct *si,
 	if (psi)
 		xswap_free_phys_slot(psi, entry, phys);
 
-	/* ci->lock is held here, so read the owner out of the swap table directly. */
-	if (id)
+	/*
+	 * ci->lock is held here, so read the owner out of the swap table
+	 * directly. v1 keeps the charge on the slot, so do not uncharge here.
+	 */
+	if (id && !mem_cgroup_swap_memsw_accounted())
 		mem_cgroup_swap_uncharge(id, 1);
 }
 
@@ -3678,10 +3680,10 @@ static int xswap_unuse_rmap(struct swap_info_struct *si, unsigned long offset)
 	folio_put(folio);
 
 	/*
-	 * Clear the record and uncharge under one lock. A concurrent slot
-	 * free then cannot uncharge twice or clear the id before we read it.
-	 * The mapped range cannot shrink while the device is pinned, so
-	 * @xoff still has a cluster here whenever @drop is set.
+	 * Clear the record and uncharge (v2) under one lock. A concurrent
+	 * slot free then cannot uncharge twice or clear the id before we
+	 * read it. The mapped range cannot shrink while the device is
+	 * pinned, so @xoff still has a cluster here whenever @drop is set.
 	 */
 	if (drop) {
 		xci = swap_cluster_lock(xsi, xoff);
@@ -3692,7 +3694,7 @@ static int xswap_unuse_rmap(struct swap_info_struct *si, unsigned long offset)
 			if (xswap_slot_backend(xci, slot).val == phys.val) {
 				id = xswap_entry_id(xci, slot);
 				WRITE_ONCE(xci->xs_table[slot], 0);
-				if (id)
+				if (id && !mem_cgroup_swap_memsw_accounted())
 					mem_cgroup_swap_uncharge(id, 1);
 			}
 			swap_cluster_unlock(xci);
@@ -5020,7 +5022,7 @@ static void __xswap_backend_unlink(swp_entry_t entry, swp_entry_t phys,
 				unsigned short id = xswap_entry_id(ci, slot);
 
 				WRITE_ONCE(xs[slot], 0);
-				if (id)
+				if (id && !mem_cgroup_swap_memsw_accounted())
 					mem_cgroup_swap_uncharge(id, 1);
 			}
 			swap_cluster_unlock(ci);
-- 
2.54.0


