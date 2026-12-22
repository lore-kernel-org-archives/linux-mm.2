Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99B0A606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hd6wBuE0
Received: by kanga.kvack.org (Postfix)
	id 281CE6B05CA; Mon, 21 Dec 2026 21:52:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 25A766B05CB; Mon, 21 Dec 2026 21:52:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 148916B05CC; Mon, 21 Dec 2026 21:52:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C6E486B05CA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:52:22 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3DB00A16F7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:22 +0000 (UTC)
X-FDA: 85570095324.25.025C65C
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	by imf24.hostedemail.com (Postfix) with ESMTP id 6EB55180013
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:20 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Hd6wBuE0;
	spf=pass (imf24.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907940;
	b=gcCKX85QRaLRriX0S1pLO3uGw2T3Xqt0Tm3G603Lcvm8O0WnNI23CWJ9FfiThUolyYSED3
	ov9GuI/+TBL7CTAZpLxG+kn/lmty2vK1hxcTpHnUj7WDOwzqRK2NfpAeuYvFXZb6a0/HvU
	1hEKlVXimj7zkL2NynkG2LZ43SHAYFw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907940;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=daU2CpvIjObdoDvOwGUGbM6hYN9LHTabuYoW53lblN4=;
	b=2xo1TGoXaRSo76Ni0C1NgmNSiUVobuPtd5zCkhcT2DuDDXji9pPdDXPYPtzO+PEIhriOvu
	Qfq/fMkfigAFgbRRC//IHtcwNV7WwwsQzvfrNmIoj4887+qq4rX/AoU89E7aajiMoWpqbU
	SbzM9rREApi6YHGRQYaCmbGNBmityRk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Hd6wBuE0;
	spf=pass (imf24.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so186054a91.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907939; x=1798512739; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=daU2CpvIjObdoDvOwGUGbM6hYN9LHTabuYoW53lblN4=;
        b=Hd6wBuE0gsikoCskhitAEZuHD2buXjBCqrz/UUZ7fQr3GtCY4BFJJ9Ey5TKj0aYZW+
         RwhA3ueBguANDu8EreiVHi7ReuV5q/BdT8I60rHHpzFTaeQSRwpsI9H0aJXOiRYhQES/
         Gj3n8UjDOGJn0s6ApMlosN1aBdaMdkSigZXIAvL7OKqhjO+Xvdmr9Tqt2wkdEXVFd+Qn
         7Z4cbEXmRZAQ2gADrFeNh7A0gCFlNWLeZgvYrnLBCjuhpqhluuiBvPqRZ1OCtEFHDmBf
         qhrIN/T1RzycCwKJuKuqV+X3nDgBelz6gusRIPtx3Bl3KTSQSTYpIP9zXfZy6iXWAWJm
         Li3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907939; x=1798512739;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=daU2CpvIjObdoDvOwGUGbM6hYN9LHTabuYoW53lblN4=;
        b=Z61OQqZilsfbQV7jsZVvJofUME+IZuY9udcfA4j05ZbwjfUeC+mfiYvj2IEgGFDTLU
         4bl4pJ4PrxCSpeqZoII1Wg/lPP8LWxUcnvj7biO9+l2SrhbDYV/s9tbCbgC35v2BTL8N
         Zrm1Qbo6503OnXi2vgMTYrqd0bUaDF4DyKfmzD7gtCuH+vAgdhJZiFVWxxn5Isg25cu0
         4agpUJWEXCsWWb3mihVs+SwKCfMTnYwZzFXg5BX++StlB+lGzLEYORCagxI/a68a/drc
         EYI5tUsI/WcmryU6wrg+xAKbQV7XEO4Jussdg6XyIL1XdkP6paEvjhbyRhOf/TWk60np
         CgiQ==
X-Gm-Message-State: AB4q+uGN2THyMiOBSk/1PD4gsjRurAj/FEU14/cMka2Avh6Rf26F2NsU
	jxkkF/n7gGfT9Ea4nkw19mhM3Ur+d2RxqtmILRKQX2FJbS8fSb47yCiPpDmT/q0aWuw=
X-Gm-Gg: AZFdTZcdKKK0tyHe+5ti0BnuHo4lSIJbaX4OGV/iW6gtaDrRDWpmht7N8C2a5jVrYV8
	jOPbGMWQwBBh4v92N9ekWOrKFXChyvWeVWQQK3BeBJtVm0J/IO9oNuk675CXDEehzZLDMaNx5wk
	j7xI1x3GCVbv8XgKCAViibz/PVER+57XC0tbsr2IiSHAp5t0o9sz7E9q4TcSQbg4H65Pi4xCzoS
	x/91CPx1/HSRyx5p9IjruAisCM9qX88xAl6tjpk8kvMBNM9wSnLtYtlq3BmSZQxHXnbhiXTVFVr
	F0+M4F2cZjrR+DNTgEJ2JInNkvsuZqr7lD8EtZEf9h0/63pKl/YKOhlooLHu7G4Tv82UAAj1Eon
	10w5nQgWAwq3os+IsckhgtHFIpJYGk3Oc7I/rYZSy6cGy/VzyUjiPl/+gYyrhzrKzdELD4mAjZe
	9qg0wLLLBrv+2KSmctGc1tjuk8xNSrAuFI4i2tGIdgnB8l3ta131damhQY9XW99YSPOd4x113te
	emeQ4qVs5kOsQHiTKtcCv8oK7vjdb5aUMn08Y5F1yhYLdG06x1EybjB39BoaPlvSsvIzElRFrmW
	Wu3JM7wyD3d33IMDhVzood1r/HPVj52oBqUPZUSq1Glii+apwPaNFuKoChg9+FJIiS8EimN8wA9
	H9INveVk=
X-Received: by 2002:a17:90b:4a46:b0:3b3:fe38:d8e1 with SMTP id 98e67ed59e1d1-3bbadc41f40mr1193167a91.46.1797907939176;
        Mon, 21 Dec 2026 18:52:19 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:18 -0800 (PST)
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
Subject: [PATCH v6 12/15] mm/swap: remove available list
Date: Tue, 22 Dec 2026 10:50:52 +0800
Message-ID: <20261222102026.16f384397572-13-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6EB55180013
X-Rspam-User:
X-Stat-Signature: 13x1s4ftsm43g9qiq1yib5m8dkus77kp
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797907940-209493
X-HE-Meta: U2FsdGVkX1/Uqlp2uwT2umuei7piufQYoaKxN3SJfU/eHbrnQsPGC25QgCmBcvQFXgPdMyjtMbwZ1tYR/AAL9lTDfWyWevN7swywZkognHoANXIU/mE2YAV/f37xH5c51syUh2FTAmkreOLVX57YyM9aamky3z0lWlQJ1wsE35gQb2q0QpjOb/tiNcpqlTMC+gnqr0LKVPjmFPjU3/FZol+m5kO4Usf9UBzPIv2yeeL2kGjOIq+LawaZREK17FX9MP4ITBNq0N6OF10uWel8wk8P78++HnJ7BVVUP78jxnbs5XjSbf4W4r04kj63zKsaI9nhX8WP7sUaIp2M7x6RAvgbZ/qMEEQyAeOVNFq3XQOFOO5gT+Dex0l7gKcoGvXiflE2Un38IHUilE8BlcTbhepElDXvlYxV1z0gbc6WAjkFJnv5K6L8WHz00gfDW47t+AeeoIfEh7+D9lQd3RnkaAC3jNZr1k8YU0GgxzcmfFNOuf/i35tzotKuK09hGCuUz81tc62cOkIwzLTYH3RvgOdidk5z2aMDdO/Hz3lItgnZuherJRZlyeI80z2gP5fNkaI3OiWJ/+A9QtGfYJkGS0Y6CQG9bX1LlS0uRqPwab6Pg/nFzryOH+GOsBJNV4OGhGZ7+DP7SKa18glZCvzyDoPTLQis5O8DmIdDpyXRtZRUx3xVf/IuQ9GE7SjcmoURFaxzelqYuBz9Jx60APbIBPdjw42Nal4hDSJHlHaUSJma84b0OrsXUq9pVnE1BAVGhLDPvDQ3Tdu9qf+gyEsrQF54CazsBqwUpolgGC1uLGCyuF+GC2hxvlotgmmExFQD/8fWVhA+Vr+ijUmUqrTGKTFxxVdooh1T9QFqoAWDfW/S5EVs7Wcy3fRY+8Lqnv3Rd2BXtuX/N75abJjlqOdOya+Chqsa/L0YyDND/nLnJw+RhNTawL05WZqb1XK879iSW8OJ6+a4HMH/2NzOo3u
 bGb+Zw1V
 VzxfL6dvqiBc4s7OWljsvRhEypq7h8noibz05MAadedh3fTKwI1H+fJNkcfKe1Ga5A1TVwUJDlHcyK9NQOvXJf8jZPyXFS5IvjKDn23om92i4TFbhWkK8cEJlV47sdbVIdxM1f7ymfOo4ECmoHg9/epQn7L+PX4ssOGjTNtO8KUsAUP2HZ7OqYC7avbRBFCVLlB3IX150QvV/i5rdj+KMrMEt/DIuBb8pdlx9sTZT/HW8k7vaCgT497MW99nlAUYzXcUt4UYVG2MntM3LtgwDlS2CACEpSdL1j/YBPhgWW9ph11e0Qq44ScytE6gzbTEDnZMXPFpgLisE8VIZ5mAOtSt+zqDgqicKjgGXeSWWojMyxp7rKMTGoDKh/PUP80zcqUrENnihtdbgBBoMRM9noox8mUd4N0EAyZtMjz+BYEuyPwNxOAiOtAExRZlNHiIyZikMWPHv4ql1j65M005ZySQ/IKpl7A8NM/ZWcTv1mNsjWiVodAUF0eu3RUhMwSHHimZUzDsbFsvRClhsoRnpihjzQMPy0KO4rL7oI7t72U5FcV57GRdh1tUk5HHvu9SI87ppTgD6tRtXZp595pPIDCqTxC8wyPO6fw7Ndr7Drp90FsFzlJK3fDHLTa9CKia6ryFyVpOhpUt+63DacMTS+xcYVXoNe2/zRokd6xWcFz6Pwp05FBmAQiDVzgmteJKFidHqOIrKp2ehP1zL0h6nPDVVWtVka9jds6QgNtiT4GKXHfZE08jyFOhihk0YFOAkrf/6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

The allocator now selects devices from the flat swap queue. Move the
last reader of swap_avail_head, __folio_throttle_swaprate(), to the
priority-ordered swap_active_head. Skip unavailable devices and
devices without a backing block device. Use a read trylock on
swapon_rwsem so callers such as GFP_TRANSHUGE_LIGHT can avoid
waiting for a swapon or swapoff writer.

Remove swap_avail_head, si->avail_list and their plist maintenance.
Keep swap_avail_lock to serialize changes to the device state and
its bit in swap_queue.avail_mask. SWP_WRITEOK transitions also hold
the swapon_rwsem writer and si->lock.

Name the state bit SWAP_USAGE_UNAVAIL_BIT since both full and disabled
devices are ineligible. Distinguish swap_device_mark_available() and
swap_device_mark_unavailable(), which check and update device state,
from the queue helpers that only set or clear the availability bit.

Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 include/linux/swap.h |   1 -
 mm/swapfile.c        | 126 ++++++++++++++++---------------------------
 2 files changed, 45 insertions(+), 82 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index fdd53d35e59c..f9d60601d609 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -281,7 +281,6 @@ struct swap_info_struct {
 	struct work_struct discard_work; /* discard worker */
 	struct work_struct reclaim_work; /* reclaim worker */
 	struct list_head discard_clusters; /* discard clusters list */
-	struct plist_node avail_list;   /* entry in swap_avail_head */
 	const struct swap_ops *ops;
 };
 
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 36e1359b446c..f809799f0866 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -89,18 +89,12 @@ static const char Bad_offset[] = "Bad swap offset entry ";
 static PLIST_HEAD(swap_active_head);
 
 /*
- * all available (active, not full) swap_info_structs
- * protected with swap_avail_lock, ordered by priority.
- * This is used by folio_alloc_swap() instead of swap_active_head
- * because swap_active_head includes all swap_info_structs,
- * but folio_alloc_swap() doesn't need to look at full ones.
- * This uses its own lock instead of swapon_rwsem because when a
- * swap_info_struct changes between not-full/full, it needs to
- * add/remove itself to/from this list, but the swap_info_struct->lock
- * is held and the locking order requires swapon_rwsem to be taken
- * before any swap_info_struct->lock.
+ * Protects swap_queue.avail_mask and SWAP_USAGE_UNAVAIL_BIT transitions
+ * (and is held alongside swapon_rwsem and si->lock for SWP_WRITEOK
+ * transitions). This uses its own spinlock instead of swapon_rwsem because
+ * full/non-full transitions occur under si->lock / ci->lock, and the lock
+ * order requires swapon_rwsem before si->lock.
  */
-static PLIST_HEAD(swap_avail_head);
 static DEFINE_SPINLOCK(swap_avail_lock);
 
 struct swap_info_struct *swap_info[MAX_SWAPFILES];
@@ -163,20 +157,13 @@ static struct swap_info_struct *swap_entry_to_info(swp_entry_t entry)
 }
 
 /*
- * Use the second highest bit of inuse_pages counter as the indicator
- * if one swap device is on the available plist, so the atomic can
- * still be updated arithmetically while having special data embedded.
- *
- * inuse_pages counter is the only thing indicating if a device should
- * be on avail_lists or not (except swapon / swapoff). By embedding the
- * off-list bit in the atomic counter, updates no longer need any lock
- * to check the list status.
- *
- * This bit will be set if the device is not on the plist and not
- * usable, will be cleared if the device is on the plist.
+ * A full or disabled device has the unavailable bit set in inuse_pages.
+ * This lets the slot accounting paths detect availability transitions
+ * with the same atomic operation that updates the count. Serialize the
+ * transition and the corresponding queue bit with swap_avail_lock.
  */
-#define SWAP_USAGE_OFFLIST_BIT (1UL << (BITS_PER_TYPE(atomic_long_t) - 2))
-#define SWAP_USAGE_COUNTER_MASK (~SWAP_USAGE_OFFLIST_BIT)
+#define SWAP_USAGE_UNAVAIL_BIT	BIT(BITS_PER_LONG - 2)
+#define SWAP_USAGE_COUNTER_MASK	(~SWAP_USAGE_UNAVAIL_BIT)
 static long swap_usage_in_pages(struct swap_info_struct *si)
 {
 	return atomic_long_read(&si->inuse_pages) & SWAP_USAGE_COUNTER_MASK;
@@ -267,7 +254,7 @@ static void swap_queue_rebuild(void)
 		swap_queue.dev_group[nr_devs] = nr_groups - 1;
 		si->queue_idx = nr_devs;
 		if (!(atomic_long_read(&si->inuse_pages) &
-		      SWAP_USAGE_OFFLIST_BIT))
+		      SWAP_USAGE_UNAVAIL_BIT))
 			avail_mask |= BIT(nr_devs);
 		nr_devs++;
 	}
@@ -281,13 +268,13 @@ static void swap_queue_rebuild(void)
 	swap_queue_reset_rr_heads(nr_groups);
 }
 
-static inline void swap_queue_clear_avail(struct swap_info_struct *si)
+static inline void swap_queue_clear_avail_bit(struct swap_info_struct *si)
 {
 	lockdep_assert_held(&swap_avail_lock);
 	clear_bit(si->queue_idx, &swap_queue.avail_mask);
 }
 
-static inline void swap_queue_set_avail(struct swap_info_struct *si)
+static inline void swap_queue_set_avail_bit(struct swap_info_struct *si)
 {
 	lockdep_assert_held(&swap_avail_lock);
 	set_bit(si->queue_idx, &swap_queue.avail_mask);
@@ -1441,8 +1428,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	return found;
 }
 
-/* SWAP_USAGE_OFFLIST_BIT can only be set by this helper. */
-static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
+/* Stop allocation on swapoff, or if the device is still full. */
+static void swap_device_mark_unavailable(struct swap_info_struct *si, bool swapoff)
 {
 	unsigned long pages;
 
@@ -1450,73 +1437,56 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 
 	if (swapoff) {
 		/*
-		 * Forcefully remove it. Clear SWP_WRITEOK for swapoff under
-		 * swapon_rwsem (write), si->lock, and swap_avail_lock so the
-		 * update is visible to add_to_avail_list() and
-		 * isolate_lock_cluster().
+		 * Serialize the WRITEOK change with re-enabling allocation
+		 * after a slot is freed and with isolate_lock_cluster().
 		 */
 		lockdep_assert_held_write(&swapon_rwsem);
 		lockdep_assert_held(&si->lock);
 		si->flags &= ~SWP_WRITEOK;
-		atomic_long_or(SWAP_USAGE_OFFLIST_BIT, &si->inuse_pages);
+		atomic_long_or(SWAP_USAGE_UNAVAIL_BIT, &si->inuse_pages);
 	} else {
-		/*
-		 * If not called by swapoff, take it off-list only if it's
-		 * full and SWAP_USAGE_OFFLIST_BIT is not set (strictly
-		 * si->inuse_pages == pages), any concurrent slot freeing,
-		 * or device already removed from plist by someone else
-		 * will make this return false.
-		 */
+		/* A concurrent free or an earlier transition aborts the update. */
 		pages = si->pages;
 		if (!atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
-					     pages | SWAP_USAGE_OFFLIST_BIT))
+					     pages | SWAP_USAGE_UNAVAIL_BIT))
 			goto skip;
 	}
 
-	swap_queue_clear_avail(si);
-	plist_del(&si->avail_list, &swap_avail_head);
+	swap_queue_clear_avail_bit(si);
 
 skip:
 	spin_unlock(&swap_avail_lock);
 }
 
-/* SWAP_USAGE_OFFLIST_BIT can only be cleared by this helper. */
-static void add_to_avail_list(struct swap_info_struct *si)
+/* Restore eligibility only if the device is writable and has space. */
+static void swap_device_mark_available(struct swap_info_struct *si)
 {
 	long val;
 	unsigned long pages;
 
 	spin_lock(&swap_avail_lock);
 
-	/*
-	 * Add the device to the avail list if SWP_WRITEOK is set and
-	 * SWAP_USAGE_OFFLIST_BIT is still set. Swapoff clears
-	 * SWP_WRITEOK first, so the device won't be re-added after
-	 * swapoff starts unless swap_device_enable() re-enables it.
-	 */
+	/* A concurrent slot free must respect the swapoff transition. */
 	if (!(READ_ONCE(si->flags) & SWP_WRITEOK))
 		goto skip;
 
-	if (!(atomic_long_read(&si->inuse_pages) & SWAP_USAGE_OFFLIST_BIT))
+	if (!(atomic_long_read(&si->inuse_pages) & SWAP_USAGE_UNAVAIL_BIT))
 		goto skip;
 
-	val = atomic_long_fetch_and_relaxed(~SWAP_USAGE_OFFLIST_BIT, &si->inuse_pages);
+	val = atomic_long_fetch_and_relaxed(~SWAP_USAGE_UNAVAIL_BIT, &si->inuse_pages);
 
 	/*
-	 * When device is full and device is on the plist, only one updater will
-	 * see (inuse_pages == si->pages) and will call del_from_avail_list. If
-	 * that updater happen to be here, just skip adding.
+	 * A concurrent allocation may have filled the device while the
+	 * bit was set. Restore it unless a slot was freed in the meantime.
 	 */
 	pages = si->pages;
 	if ((val & SWAP_USAGE_COUNTER_MASK) == pages) {
-		/* Just like the cmpxchg in del_from_avail_list */
 		if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
-					    pages | SWAP_USAGE_OFFLIST_BIT))
+					    pages | SWAP_USAGE_UNAVAIL_BIT))
 			goto skip;
 	}
 
-	swap_queue_set_avail(si);
-	plist_add(&si->avail_list, &swap_avail_head);
+	swap_queue_set_avail_bit(si);
 
 skip:
 	spin_unlock(&swap_avail_lock);
@@ -1531,13 +1501,10 @@ static void swap_device_inuse_add(struct swap_info_struct *si,
 {
 	long inuse_pages;
 
-	/*
-	 * If device is full, and SWAP_USAGE_OFFLIST_BIT is not set,
-	 * remove it from the plist.
-	 */
+	/* Only the transition to full needs to update the queue. */
 	inuse_pages = atomic_long_add_return_relaxed(nr_entries, &si->inuse_pages);
 	if (unlikely(inuse_pages == si->pages)) {
-		del_from_avail_list(si, false);
+		swap_device_mark_unavailable(si, false);
 		if (vm_swap_full())
 			schedule_work(&si->reclaim_work);
 	}
@@ -1573,13 +1540,10 @@ static void swap_device_inuse_sub(struct swap_info_struct *si, unsigned long off
 	smp_wmb();
 	atomic_long_add(nr_entries, &nr_swap_pages);
 
-	/*
-	 * If device is not full, and SWAP_USAGE_OFFLIST_BIT is set,
-	 * add it back to the plist.
-	 */
+	/* A freed slot may make this device available again. */
 	inuse_pages = atomic_long_sub_return_relaxed(nr_entries, &si->inuse_pages);
-	if (unlikely(inuse_pages & SWAP_USAGE_OFFLIST_BIT))
-		add_to_avail_list(si);
+	if (unlikely(inuse_pages & SWAP_USAGE_UNAVAIL_BIT))
+		swap_device_mark_available(si);
 }
 
 static bool get_swap_device_info(struct swap_info_struct *si)
@@ -3257,7 +3221,7 @@ static void __swap_device_enable_locked(struct swap_info_struct *si)
 
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
-	add_to_avail_list(si);
+	swap_device_mark_available(si);
 }
 
 static void swap_device_enable(struct swap_info_struct *si)
@@ -3300,7 +3264,7 @@ static int swap_device_disable(struct address_space *mapping,
 
 	/* Serialize with the WRITEOK check in isolate_lock_cluster(). */
 	spin_lock(&si->lock);
-	del_from_avail_list(si, true);
+	swap_device_mark_unavailable(si, true);
 	spin_unlock(&si->lock);
 
 	plist_del(&si->list, &swap_active_head);
@@ -3627,7 +3591,6 @@ static struct swap_info_struct *alloc_swap_info(void)
 	}
 	p->swap_extent_root = RB_ROOT;
 	plist_node_init(&p->list, 0);
-	plist_node_init(&p->avail_list, 0);
 	p->flags = SWP_USED;
 	percpu_up_write(&swapon_rwsem);
 	if (defer) {
@@ -3635,7 +3598,7 @@ static struct swap_info_struct *alloc_swap_info(void)
 		kvfree(defer);
 	}
 	spin_lock_init(&p->lock);
-	atomic_long_set(&p->inuse_pages, SWAP_USAGE_OFFLIST_BIT);
+	atomic_long_set(&p->inuse_pages, SWAP_USAGE_UNAVAIL_BIT);
 	init_completion(&p->comp);
 
 	return p;
@@ -4040,7 +4003,6 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	 */
 	si->prio = prio;
 	si->list.prio = -si->prio;
-	si->avail_list.prio = -si->prio;
 	/* Publish the file, live reference and writable state together. */
 	percpu_down_write(&swapon_rwsem);
 	si->swap_file = swap_file;
@@ -4172,14 +4134,16 @@ void __folio_throttle_swaprate(struct folio *folio, gfp_t gfp)
 	if (current->throttle_disk)
 		return;
 
-	spin_lock(&swap_avail_lock);
-	plist_for_each_entry(si, &swap_avail_head, avail_list) {
-		if (si->bdev) {
+	if (!percpu_down_read_trylock(&swapon_rwsem))
+		return;
+	plist_for_each_entry(si, &swap_active_head, list) {
+		if (!(atomic_long_read(&si->inuse_pages) &
+		      SWAP_USAGE_UNAVAIL_BIT) && si->bdev) {
 			blkcg_schedule_throttle(si->bdev->bd_disk, true);
 			break;
 		}
 	}
-	spin_unlock(&swap_avail_lock);
+	percpu_up_read(&swapon_rwsem);
 }
 #endif
 


