Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0CFF606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 05:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAE9BMac
Received: by kanga.kvack.org (Postfix)
	id F0FE16B00EF; Sun, 13 Dec 2026 00:42:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE8976B05B1; Sun, 13 Dec 2026 00:42:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E255B6B05B2; Sun, 13 Dec 2026 00:42:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B28BC6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:42:26 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0CEEF8099E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:42:26 +0000 (UTC)
X-FDA: 85537864692.21.2A545E5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 581DF140006
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:42:23 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SAE9BMac;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797140543;
	b=0cFUuEEOEbhHk2Q9CXXR3kz05TEeOA341EFnZMaqIF34flJaBTKDb/q1hrunxOeiyfehRK
	YZ4C7Exeh6xhHSVOCR8Tf75x2Zm/J/wJ6Bd+U3fMVVa71g3dMgsiXmUgL4EGcRb4MJXBgd
	KWIuz2WFo6POmRQNvNrXC0kjKc86Ylc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797140543;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lmZHP2mts48csVGlmRHJQO0dD/+aoYMiMKvqw1nfmxU=;
	b=JfdTpZD2H0+2MI5CWzB9rQjleBKlGyOqzb2WmRhRfRR1hfnX/VP+l3H0CvYKOKxow+v++t
	ZYz/4e9Y/3PEpajXTIiPtMrt73WM2kfus3YgQVDoCdmzPVBgOWN5vzFBSVBKYoUWw9aE2+
	eMVNG9W2iURdfCCzpdADnp4eVFR/dsA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SAE9BMac;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 091C060102;
	Sun, 13 Dec 2026 05:42:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DEF81F01563;
	Sun, 13 Dec 2026 05:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140541;
	bh=lmZHP2mts48csVGlmRHJQO0dD/+aoYMiMKvqw1nfmxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SAE9BMacUg0htms5pwmQyA4B4cflsIlnH6J16Y3K9ihLPKJQcpTiNpLhRCM2oD2oi
	 eV9RmfoNFmTM7duKArQ1jmv3C0kaL81uPzfU9irz9Y/22p4yTrbgrgyWm/o9oyZQY7
	 ICWZfrCSE6y7GCVFaRu+Zgz90zuo/v8d6ER9MGHkcibfL4lzUi65CLhaIMcABSrYfo
	 6BlFE8qi8/QrXHE3SsgmIE2DfibXFc2Wul1r4r/AX5G4hXiWviY6WNUy/LHodFzsm8
	 bLkwP2Q2iVaJDVP5jE/YW2STvkbnyv/GP4CfCX29ilpmop042njc3GkvDb32jHO/SI
	 9LLokLLfpsfzg==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: sashiko-bot@kernel.org
Cc: akpm@linux-foundation.org,
	axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	harry@kernel.org,
	kasong@tencent.com,
	liam@infradead.org,
	linux-mm@kvack.org,
	mason@kernel.org,
	mhocko@suse.com,
	mkoutny@suse.com,
	muchun.song@linux.dev,
	qi.zheng@linux.dev,
	roman.gushchin@linux.dev,
	rppt@kernel.org,
	sashiko-reviews@lists.linux.dev,
	shakeel.butt@linux.dev,
	tj@kernel.org,
	vbabka@kernel.org,
	weixugc@google.com,
	yuanchu@google.com
Subject: Re: [PATCH] mm/mglru: reparent without aging the parent memcg
Date: Sun, 13 Dec 2026 13:42:15 +0800
Message-Id: <20261213054215.61841-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <sashiko-outbox-266146@kernel.org>
References: <sashiko-outbox-266146@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: o3f6afnmhiniw4hzmfiygtmq9q73xxwi
X-Rspam-User:
X-Rspamd-Queue-Id: 581DF140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797140543-265813
X-HE-Meta: U2FsdGVkX1/n6mhgPDtsnFq/YGYBe6r0GotKraM2nVIahs/FbJYPctJw4V+65N3wjorfAX+ruTTz0FHVsgLJyZ4GFuwjMnhYggG98ysiSemKItqzvwVwgRF5kuqZA8CB2tIHD1fKu2FFf5RALgMjVr89IIW89qjZjA4lQh3y+UwDdePo5rxeVDQEcFg6K1f7fpdpz3gBpPU3imYeeaIAIvtGevuupE4SbLzi8Pesw8YlhivseEVni8a+XvRgVaEWZrP5dMn//op40gVV8DzPqYtvXC79WwICTFTt0/b9Eo3o5glnPCRR8fKeTxMKKWdYZNyH5YVudf1ZyX6qH2PXV07d0d/ufWSgZxJ4W6tBsYGEfjgCI3DXgOhwaS5YEEiSQOdhpjzKqwjYXTSXUMaI40AVCR1Hb0Do+Hp9g6qnI4QLvbf2uMOwYtWsBiIkAY7pYc7ux958SgaZ37BdFUVH7Mde2UfuUT2+GSpSgfpVjBEUYkDIEts0GpjitpL7mmUwn/JihzMghHCTZgsjVVtzRr7G/NYmsEYr2ytt5/MXFchFlUkWJ4u5UV7i0RL4iarnWOZxSYD5WSz3LNhqbEx2iyLkJNd3Eu1Roj47vJe7WjN7T5mi+M/chrYxKQRY1/Xgu1OvdHF9rmbDIS41NaGJ6oZT1RX+RDJRF+S/1qdQkdHUceyEd71Ro8cBNKHmygBrUy155BP2QEo3IeskQV1QNDlMzDYnfHxkmwfe/rUGgQs4t036tsd3ORHfMkI/mTK2O9Lw1t4o13yPJCXEwjgR4o+zQ1Zim+wDgYcyGlvJqICpQH7MVIrxPa8pGk8HbOStYt62jgKt71/N2CY48o14i1tYesrfFrjgFyZmAkDs9/NlSUq4SItusPGXzivkVK9Ul3NH0sJ54U3nWg3PIRc9pLUWRhKEBPoFAZEMFblnZC5AVhQ028FH6KR4r4ZzbYI7kikHI0PXE6jsVG8sAM+
 /RQWtema
 UB3jsQGb7h5w22IwNnSI9ThWj1kh6B6VtkPyWTDcqeg/pFMxLsEV9ZdzHiZ5zHX2m7GL1m8eEA+bheo46sISOyVWLYp3Tdif0/iJPCQD7QSeoGvTqFVwVRMK5MdAHJFA6/xm6uVOl2MUHnS9pFzx/6ds4kklf5hSqhj11Mt+8E6vJ2mOpjY+mQnCCRMSJR/AiFm2dfcHIqVWZBV6DmuT1ONt+Tiz3vaN2OAXjSDMf5qSKaJSh0zIOGblruechXkNjLntDWFu1FPhFDZKNE3aL5F2lqpGRT0/tAxmC7Q6o5zLy+K/RRWnAXR2vMWIyLOB7xYe0kJM3ox5J4blpb2v4VdP9brCfmhdmZvfuk4E0Pj1HMiyDgAbw6oZn1JWfsfjQjWAZu55KL+yBDNudKbaWjPJ+Xi5xQXf1TL11jXhsCYE+wtkOLfL9PjIU+d3sC+3fKjJM2r/Q+Hs4Gdw+OhBLSwzXa+VlfRICI69Tk0FEh5vv5HEVxM9WsdJXz3d7kZn4jSk2ueaSK25RIcP8/K/91rO6UvB3ZcRNFevmfrAMQv9477g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 8:56 AM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] mm/mglru: reparented folios stall reclaim under swappiness 1 or
>   200
> - [Medium] mm/mglru: inc_max_seq() resets reparented gen timestamps,
>   risking OOM
> - [Low] mm: stale MAX_NR_GENS parent comment above
>   __lru_gen_reparent_memcg()
> - [Low] mm: lru_gen_seq_show() hides reparented folios outside [min_seq,
>   max_seq]
> --
>
> commit f9588881e71228b0df8c94ddec850a75b8979fe6
> Author: Chris Mason <mason@kernel.org>
>
> mm/mglru: reparent without aging the parent memcg
>
> This patch removes max_lru_gen_memcg(), recheck_lru_gen_max_memcg(), and
> the retry loop in memcg_reparent_objcgs() so child folios are spliced into
> the parent without first aging the parent to MAX_NR_GENS generations.
>
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index bb6d5e27d0e6d..f077e59a339fb 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -297,18 +297,9 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
> >       int nid;
> >
> >       for_each_node(nid) {
> > -retry:
> > -             if (lru_gen_enabled())
> > -                     max_lru_gen_memcg(parent, nid);
> > -
> >               reparent_locks(memcg, parent, nid);
> >
> >               if (lru_gen_enabled()) {
> > -                     if (!recheck_lru_gen_max_memcg(parent, nid)) {
> > -                             reparent_unlocks(memcg, parent, nid);
> > -                             cond_resched();
> > -                             goto retry;
> > -                     }
> >                       lru_gen_reparent_memcg(memcg, parent, nid);
> >               } else {
> >                       lru_reparent_memcg(memcg, parent, nid);
>
> [Severity: High]
> Can skipping parent aging stall reclaim or cause premature OOM when
> swappiness is 1 or 200?
>
> Under swappiness 1, steady file reclaim leaves the parent with 4 anon
> generations and 3 file generations (min_seq[ANON] = max_seq - 3,
> min_seq[FILE] = max_seq - 2).  Reparenting a child then splices file
> folios into the max_seq + 1 slot, outside [min_seq[FILE], max_seq].
>
> In try_to_shrink_lruvec(), allow_drained_age is false for swappiness 1
> and 200.  Once the in-range file generations drain, should_run_aging()
> sees evictable_min_seq() pinned at max_seq - 3 by anon and calls
> lru_gen_imbalanced(), which only checks [min_seq[type], max_seq].
>
> Because youngest and old are both 0, max_seq never advances.  Reclaim
> stalls down to AGING_PRIORITY while running shrink_slab() and then swaps
> anon pages despite clean reparented file cache.
>
> Under GFP_NOIO with low swapcache, can_reclaim_anon_pages() is false so
> the lagging anon generation is never drained even at priority 0, risking
> reclaim failure or premature OOM.  Swappiness 200 hits the symmetric
> problem for anon folios.


Seems reasonable for this extreme corner case. I guess we could slightly
adjust lru_gen_imbalanced() to account for folios beyond max_seq as part
of the youngest generation, allowing reclaim to trigger aging when
necessary.

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 41777583a353..2b112969b7ac 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5392,13 +5392,18 @@ static bool lru_gen_imbalanced(struct lruvec *lruvec, struct scan_control *sc,
                swappiness = MAX_SWAPPINESS + 1;
 
        for_each_evictable_type(type, swappiness) {
-               unsigned long seq;
+               unsigned long seq = min_seq[type], end = seq + MAX_NR_GENS;
+
+               /* Reparenting may leave folios in generations beyond max_seq */
+               for (; seq < end; seq++) {
+                       long size = lruvec_gen_size(lrugen, type, seq,
+                                       sc->reclaim_idx + 1);
 
-               youngest += lruvec_gen_size(lrugen, type, max_seq,
-                                           sc->reclaim_idx + 1);
-               for (seq = min_seq[type]; seq < max_seq; seq++)
-                       old += lruvec_gen_size(lrugen, type, seq,
-                                              sc->reclaim_idx + 1);
+                       if (seq < max_seq)
+                               old += size;
+                       else
+                               youngest += size;
+               }
        }
 
        /* the vast majority of pages sit in the youngest gen */


>
> [Severity: Medium]
> When min_ttl_ms is enabled, can deferring parent aging reset the
> timestamp of old reparented folios and trigger premature OOM?
>
> Previously, max_lru_gen_memcg() stamped lrugen->timestamps[next] at
> cgroup offline time.  Without it, reparented folios sit in the
> max_seq + 1 slot until later reclaim calls inc_max_seq(), which
> unconditionally overwrites timestamps[next] with current jiffies.
>
> Once kswapd advances min_seq to that generation, lruvec_is_reclaimable()
> reads the freshly reset timestamp and treats old reparented cache as
> younger than min_ttl.  If no other memcg on the node passes the min_ttl
> check, lru_gen_age_node() calls out_of_memory() despite old clean
> reparented cache being available.

This is not entirely new. Even without this patch,
max_lru_gen_memcg() resets the generation timestamp at reparenting
time, regardless of the actual age of the reparented folios.

The current min_ttl protection already has rather coarse-grained
semantics and does not strictly respect the age of individual memcgs.

To better account for the age of both parent and child, we would
have to adjust the parent's generation timestamps to take the older
timestamps of the child into account. This seems rather ugly, and
I don't think we want to introduce that additional complexity.

>
> [Severity: Low]
> Does lru_gen_seq_show() now hide or mislabel reparented folios that land
> outside [min_seq, max_seq]?
>
> For /sys/kernel/debug/lru_gen, lru_gen_seq_show() only iterates from
> evictable_min_seq() to max_seq, omitting reparented pages in other slots
> until aging catches up.  For /sys/kernel/debug/lru_gen_full, those live
> generations have seq < min_seq[type] and are marked with the 'x' suffix.

I don't think /sys/kernel/debug/lru_gen needs to reflect the exact
state of the LRU generations at any given instant. This debug interface
is inherently subject to accounting delays and transient inconsistencies.

We already have this issue with reparenting. Even without this patch,
nr_pages can be non-zero in generations outside [min_seq, max_seq].

>
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index e504acfed3f68..490d11418098b 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -4852,68 +4852,6 @@ void lru_gen_release_memcg(struct mem_cgroup *memcg)
> >       }
> >  }
> >
> [ ... ]
> > -void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
> > -{
> > -     struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
> > -     int type;
> > -
> > -     for (type = 0; type < ANON_AND_FILE; type++) {
> > -             while (get_nr_gens(lruvec, type) < MAX_NR_GENS) {
> > -                     try_to_inc_max_seq_nowalk(memcg, lruvec);
> > -                     cond_resched();
> > -             }
> > -     }
> > -}
> > -
> >  /*
> >   * Compared to traditional LRU, MGLRU faces the following challenges:
> >   *
>
> [Severity: Low]
> The comment above __lru_gen_reparent_memcg() still says "The parent has
> MAX_NR_GENS gens here, so every index is valid in it."  Should it be
> updated now that the parent is no longer forced to MAX_NR_GENS?

Sure, I can drop the following sentence:

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 41777583a353..9ead5f8dad32 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4895,7 +4895,7 @@ void lru_gen_release_memcg(struct mem_cgroup *memcg)
  * it is on. Once min_seq passes that gen, sort_folio() puts the folio on the
  * list for max_seq + 1, where it stays until the next aging. If that list
  * were skipped, the folio would stay behind on a memcg that is about to be
- * freed. The parent has MAX_NR_GENS gens here, so every index is valid in it.
+ * freed.
  */
 static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
                                     int zone, int type)

>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261213002133.71858-1-baohua@kernel.org?part=1

Thanks,
Barry

