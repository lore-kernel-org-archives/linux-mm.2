Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD758606A33C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tg83ZlEK
Received: by kanga.kvack.org (Postfix)
	id DCC3C6B05B2; Mon, 14 Dec 2026 05:00:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D56DE6B05B4; Mon, 14 Dec 2026 05:00:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C1F166B05B5; Mon, 14 Dec 2026 05:00:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4F9AF6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:00:09 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D16A9802EB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:00:08 +0000 (UTC)
X-FDA: 85542142896.23.DDC1AF2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 18EAC140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:00:06 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tg83ZlEK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797242407;
	b=vcQm9z7pLl9k1RGFg4265Lb3sfK8mwhg75j89t8jTplGcCqGNZO7mT1vdjixcz9eNP/dnq
	nN5CCM/qD/ZHSTDaA9ylsxl3g88D2ORtz9VsKbB/gg4k01RPPAd2aFbaUaCfbS/w/SnAGF
	s41jslHAUzKN/qdQpJY8HAJRqLi43mg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797242407;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NQSFsaAEV74eG8Ftm5398ehdinQYr2s5DQqANvWUDC0=;
	b=xs+Y0+urh30Zs49TA2qG0P9uvq+Bx6gq/+0aHIXt6JDcvceSqgOL5oM0yN2RqgdcGsXnXT
	C6L8HHGlxgkFU9ujmftDG6fHMB2NipDnqUojMs8yb4TV9V1unSEivaHWU1AnAygHxITwXh
	fJTclKBDdxC0IIHwDPP85ASmK7XkgLc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tg83ZlEK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0F1B74139C;
	Mon, 14 Dec 2026 10:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3FDA1F00936;
	Mon, 14 Dec 2026 10:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242405;
	bh=NQSFsaAEV74eG8Ftm5398ehdinQYr2s5DQqANvWUDC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tg83ZlEKkN+gnkW4nFV0y4olLkRhkAKY4LazgC94pzEadXSn3Jq199xIUiVxnTmli
	 xvwX03zobn+gSa1Pm5sAGhxzrF4NJFRkc3d/dI9hIhRUi+9o1z/R9DQu/GcjqyC9F+
	 dETv3KaTfcn8dhjbXWFek1orQAFSYuF++z4unWfpMsle87iMX88vsOmMzuNs2F5I5z
	 YIuLtF6HEOAhH6Bfn+G5yuVVSHc74kXFpYqvRZEqYCz9O4JL1ZyB2uCb67TeV97iFT
	 gA+jizQOo2AiV/wxa8UKGrK2r4LM5vM6L3JvXWAL213YH167VwZqdSiuN7CPiQJ3nW
	 corZKBrANKgUA==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: ryncsn@gmail.com
Cc: akpm@linux-foundation.org,
	axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	kaleshsingh@google.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	mason@kernel.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	stable@vger.kernel.org,
	weixugc@google.com,
	yuanchu@google.com,
	yuzhao@google.com
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to avoid a memory leak
Date: Mon, 14 Dec 2026 17:59:56 +0800
Message-Id: <20261214095956.75498-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
References: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4zqypqynoytce41f3ugbdgeyqqu7ro16
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 18EAC140006
X-HE-Tag: 1797242406-625587
X-HE-Meta: U2FsdGVkX19Xgaq23AieTafKA6iZ3ruk0um/uy2SxWzXAKSUYzosar6HVnfW/EZ/x+0DNhMA2sjN/EMBEcHTEYJVj0JO4vOnww1P6mvxfj/8ofnfU25/IJ0X0aOHxhaEBskLkGY3WUH/3Cu8L2wRsRz6nabnBUTCuCXIfpGaWmFmHSMCZ7NUNr++cYj2hqf7RYKucCQCaJ+sI/JWSYqoQjCTO1H3rMlc60S/8lEes/khJjaLatA8D/LO6cdpWXkCK4y2RS/f1JSKCSBr+A1bqNesb19RuqWhJcU6TeIYxk+Y6mxWdQhH9UfgANCXaOZKm8pgODNAVEiibC+/cwZSKbYjlUiGSTz9JuPab1IINKGfz9Fpm28dYIMl5EkK4Mm50a+eY1CygXm7W681b+XZcQFltjTEA+ctR/ZQOpZBiibHfMsom+bdf9G+OpX/pGwksrG631By14Iq0xK82TnZJTN6gbGyAqk78ChLEgBXktMiozkqftzxFojfLavKksqgRcNAX76N4NPsoS+YQrZoo4i9urb0MwJz7XekXdqS7nAS2aN302l4zd3j5rTWrSlxpAtLEpPM6brGccwvE4tW6/988uJEgyG2Z11Ah2NlI8/uD5KbmwJQgUTPa+Uu8znzWH5VuE1jhAEEKTWsv7RFKzAZJNzRT1j3lfjv9w/Wqhuv2EhbsglzagHBhNEohoDumEoqEubqFKmOrBxvT17g35i4Ua86APblTroXxw4AG6u3v65AzmlIIbtjm/N4XTdE8T3Lm9UMTBfiZo4VWlSnuuw8kUTkZZYUuBS0Slvz+gIBNe2djO64aP1+S6sPJIQdiklMvy2sabX94+yQ+MsRRhqv1luMAD1w5ItZixuD9mTyyFcpnohdjUj/gWNgm6nEg/iEpE7g0JhR+iRe825vTnGbFCSeGYPdGb6dzLvdhAyYnShB3qcnQ5PGIn/3evUR27D6yElf8G4QAbYAyX6
 EPsor1WB
 bDMq0YpeWCmPueBg0ZKL2LJvX6Ni1lYN1xAcBKKuqReszDQvpmags2OOIH6BVe9ePuSZW3QQzKL8PuqcAjelRtx8kEDGdKHbrCfWzZg/9hXB4rSuZ7xKG56uVbH2o59ErirUPKbU+vvstAdP7wQqwGSEnGr7iKk196h5PlopDlrD+wgt24hoEehBpDNOGi/7xsdeOjBugiH83gF8KnsNNbH5+Kgc6I7gdLlJE0vumvxVaZg24iMb+CB5BIybRayD+ZPg5T3Ew3n3OPJB+pC1F/z2IfayQe+QJvMxbFIyCG3G7uhcxVvWUIwW+dk+JCPU9iHJpuz4ra+4vOB1LFAzVixzxE0+WkqGDDzGUjk5Gv/Q4uzl0UPTYLIB3vSj0W/cU96sxS8GTa/rIsnM137+o9QQNpTHVjc6MB7ovveLJPV6fiXfcmsYH2IPbhqJR5udzVYBkcrk7dsbc/jKqI1ypo+DPrSMOVRZKhj0Td8mXWsGk6aLE9QmnUI7mMgk+Ag7zWXXhrwEpRtecJ8UbRwxT8D8y5EF7wcKJRE7Ix/7/5PETkdaYdNhLUQc7wguXF6vwy3ZN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 4:34 PM Kairui Song <ryncsn@gmail.com> wrote:
>
[...]
> Hmm, the problem is, we will be allocating under mm_list->lock.
>
> We will have:
> mm_list->lock -> bitmap_zalloc() -> kmalloc_array() ->
> __alloc_pages_slowpath() -> read_mems_allowed_begin() ->
> __read_seqcount_begin() -> seqprop_sequence()
>
> Here mems_allowed_seq is inited as:
> seqcount_spinlock_init(&p->mems_allowed_seq, &p->alloc_lock)
>
> And we have: SEQCOUNT_LOCKNAME(spinlock,     spinlock_t,      __SEQ_RT, spin).
>
> So it may grab alloc_lock, on RT I think.
>
> However, we have alloc_lock -> mm_list->lock in:
> mem_cgroup_lru_gen_attach() -> task_lock(task) -> lru_gen_migrate_mm()
> -> lru_gen_del_mm() -> spin_lock(&mm_list->lock)
>
> Or in kernel_clone().
>
> So, a deadlock. Maybe keep reset_bloom_filter() outside the lock and
> use cmpxchg() + bitmap_free() for the race instead?

I actually went back and forth for a while before sending the patch,
wondering whether to stick with the original code (allocation under
the lock) or use cmpxchg(). I eventually concluded that `mm && first`
is rarely true, so the additional spinlock contention should be
negligible in practice.

However, the PREEMPT_RT case does seem to be a valid concern.

So this?

From 8a03c2d733abc95a8e9dec2f89506c31b9c260af Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Wed, 9 Dec 2026 12:35:13 +0100
Subject: [PATCH v2] mm/mglru: Fix a potential memory leak in
 reset_bloom_filter()

reset_bloom_filter() leaks a Bloom filter if two page table walkers race
to allocate it for the same lruvec.

iterate_mm_list() picks the first walker of an iteration under
mm_list->lock, but that walker calls reset_bloom_filter() after dropping
the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
in between, which makes the next walker the first one too:

    walker 1                          walker 2
    ========                          ========
    iterate_mm_list()
      spin_lock(&mm_list->lock)
      first = true
      spin_unlock(&mm_list->lock)
      reset_bloom_filter()
        filters[gen] == NULL
                                      iterate_mm_list()
                                        first = true
                                        reset_bloom_filter()
                                          filters[gen] == NULL
                                          filters[gen] = bitmap_zalloc()
        filters[gen] = bitmap_zalloc()

Nothing points to walker 2's filter after that, so it is never freed.

Fix the race by using cmpxchg() to install the newly allocated Bloom
filter and bitmap_free() to free it if another walker has already
installed one.

Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Suggested-by: Kairui Song <ryncsn@gmail.com>
[baohua@kernel.org: Changed the title and implemented Kairui's suggested
 fix using cmpxchg() and bitmap_free()]
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 The patch was originally proposed by Chris and passed on to
 Kairui and Barry by David.

 v1 -> v2:
 - Use cmpxchg() and bitmap_free() instead of moving
   reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
   This avoids a potential lock ordering inversion on PREEMPT_RT.

 mm/vmscan.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5f95176f7969..e4847142b566 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3180,7 +3180,7 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
 	unsigned long *filter;
 	int gen = filter_gen_from_seq(seq);
 
-	filter = mm_state->filters[gen];
+	filter = READ_ONCE(mm_state->filters[gen]);
 	if (filter) {
 		bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
 		return;
@@ -3188,7 +3188,8 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
 
 	filter = bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
 			       __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
-	WRITE_ONCE(mm_state->filters[gen], filter);
+	if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
+		bitmap_free(filter);
 }
 
 /******************************************************************************
-- 
2.39.3 (Apple Git-146)

