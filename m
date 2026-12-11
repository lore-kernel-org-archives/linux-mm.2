Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74D80606A685
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3YK1PGA
Received: by kanga.kvack.org (Postfix)
	id A05246B0692; Fri, 11 Dec 2026 04:05:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9DC8E6B0693; Fri, 11 Dec 2026 04:05:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F29B6B0694; Fri, 11 Dec 2026 04:05:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6DFC06B0692
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:05:30 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0A9D6A0A15
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:05:30 +0000 (UTC)
X-FDA: 85531118820.25.9F469F7
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	by imf13.hostedemail.com (Postfix) with ESMTP id 29FB32000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:05:28 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=w3YK1PGA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796979928;
	b=y1z2/yKXaBOKVA6FOjnlkMQE6cryr8GjB/y7ORdoYpwGR6KSNbZv6ETeiXbubyPU3NOLyl
	dVaeYtldV7rXZFv3gELbUz+jQgb3pwWLRnrXG48esvk3nNT27kCyon2GWkVVjsxGgpeiBc
	wKu7n3PWOXWB2bfT7laKvFrV0kEvNWw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796979928;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DNgtnjp8B38Quun28G5wvJlkasJwsMYLgs77DU2bRHI=;
	b=NE5CBvJlTskbTOMxGut/6BrvMhROybeWHi2Rs33VQh5dpK6lcZ3cUmcriZcQ4RqsvdnkYX
	kTmpQOjWr/VJIJuoRcPqUfsRibsTv05dUbKjiwQvboRjkX5ePG3vjopGtIDySQv0bRrzSj
	Mes6Yv9rpmuVMtVRIXAlDn4jFax/wm4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=w3YK1PGA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2efb7c0225bso1350115ad.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979927; x=1797584727; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNgtnjp8B38Quun28G5wvJlkasJwsMYLgs77DU2bRHI=;
        b=w3YK1PGAVV7mIjhpFNGkgYwDt/Php0qLkYFj33PV8tYONefGXwdTNmnncNbq3xtVb9
         GOZQp+n+y2WyMXQcInvFIKJdZDeSg6omRJzBwHu8k9zGAOIDrvC48BtiwHsqovzYTSj7
         qJpeFCaNikOu4DLY+OomdH/j2NRAWCc+x3JyKepRzScE/fvkh754z1V881Rqa9qDJ7ZS
         4oCxGj64RO/oUsUl15OYc3A9EKG+uQFA/BYZbGL7H21J7aAOsOhyvZpjAN1vLCFnCZEV
         Ck8ionijfpdEoLqkUfA0LOmLvPDDn/uS3bjdi0C9/otO26qEWgVJlHgjC7oe36Tl7EMX
         ZBkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979927; x=1797584727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DNgtnjp8B38Quun28G5wvJlkasJwsMYLgs77DU2bRHI=;
        b=iPxKC+xt1LhJn6HKT6pnbPXiEvA3Z3W3v2G+zRGxXaMrWUVVWrHDMNkzmuHpwc5guM
         hA1WNR6mrfSUGBSGn9HsZNKqco0PvmtPTvHwmoTpwC7X1pKYDQ17j633LtsYrNIpIxjA
         b9+vW8X0mwL4NiyIOumbtFfEc/uwg8AAaUyUekzzkGfp+mDo7KUtGKXA8pAsoQPhCBLw
         KKJIyb6k5EXOwItz08GBjMCYsvNN/a/sSE9azKx8++9TS50bAXjYeY3WzrwjGCOGRaow
         Ey9qnz17Ix5yEPhKaC6TRp1CqK4wLLzk5rgAwPzQabHtUAhPdo0KIQY/GRvo8XSc+3bv
         b0Vw==
X-Forwarded-Encrypted: i=1; AL+hErHVDEAA9THhiOqpCTXAzRay0YXBsrhcR+KN40akdyJTKCGEApUa9VkcEUE6BEUyalACnlv56MXjbQ==@kvack.org
X-Gm-Message-State: AB4q+uG7VXCQO0aviOjzPRDIJ56nHPgVBtCfCfKRkzO0XaP+t89Zi41E
	3iwkvDjEIOognRhmvsWuf9OOOSNNE7XbcUqwmjbfs+V8/yj0bhxZzWz5
X-Gm-Gg: AZFdTZe2Gv+Rz2wx27pUIOIu8PcWsDdqyeI+n1JJ334SpjkSopjZwXUYqDOaEd0o7Q/
	U1D57OIJQvrtvscrgcJYzuc4xkuEJ6XrPkvwtN9o5Pe3nzJiT4cGlWzfBRkbjAEVkuJb0uI5p3L
	IHWO/phkSchcha3IhLmk7aVkt3hW7d3QanA91Cy2e3YafjOG54eEP45v4tco/PcVx/LdqTqJeZ2
	c7t4TAMknLd7wGWF2n6KfoXAyawu/47CluvL7hEw7NMoYBj1AT10pTW9y94jPwcE1c6A6I3NxWM
	xhLSnKO7BFYzeW8ygOj2rBgz7GvfKp/N3Q4VyiZnI11JkbOW8Fz601OjsmeyEdGo/ap2RUgdJAU
	FJSCNK7wDY/iatl0okT5bdtLdke3kXvvSnYOE5nwiXuL1ackmPQj/ozlQa9ye9O6L66VQ8DRfv7
	a2QhwgD0LhfNb0Xj3Bf4oUOeHe5TT7i2RBf6PgCh4vFegtKPmRMf3PvIS0HDqOz476cHqWjAhro
	KP/iZGqTVwiKDVb8G9edWOL1JZUQo1VEU0UoBHk6Pq3bOAFLceJpcVhHrpx3wIIl1m2PpT8qx4w
	66NjHPz1yBqewPcL2HIPr9iROM/7CFzUJSAsGkLCO4/gqtN09cU7DECRsjDhRxQHNek=
X-Received: by 2002:a17:90a:74f:b0:3b8:b72a:f171 with SMTP id 98e67ed59e1d1-3b8c2f673ddmr405698a91.16.1796979926787;
        Fri, 11 Dec 2026 01:05:26 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm2600469a91.15.2026.12.11.01.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:05:26 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
X-Google-Original-From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
To: sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Ying Huang <ying.huang@intel.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: Re: [RESEND RFC PATCH v5 2/4] zram: support compression at the granularity of multi-pages
Date: Fri, 11 Dec 2026 17:05:13 +0800
Message-ID: <20261211090515.771622-1-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205023024.3718932-3-zhaonanzhe@xiaomi.com>
References: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com> <20261205023024.3718932-3-zhaonanzhe@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9oqo81hjhwucsm55heq1dkj5ydrpy4i4
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 29FB32000A
X-HE-Tag: 1796979928-440566
X-HE-Meta: U2FsdGVkX1/iR9V+64u41xXygY3fHvaf9gKXalbwGuaqAu/KpbX6+hdrtzO4vM31zEZ4LkD6YfwZbNyViZhlLSJjl9b5LyfNepEMB/AQ9sHMtJE4nZq03mfd3QjDW5/5M9xrET8KuuqZPBo+u8F6nvXuehOTN3EC5bGlf7BzEBNUe4laDAdaiqcqlSb/fp941MUATJYIryhLy1az9v2qjmssHHbCmaKWus1I21YWKm/h5d8zICAKi1pBL4JngMhFIkXQBtMN/gpqmroU7dLebzX6JXZ9mSEEVvl+QNHH1SqN+b5nlJyqSJGxN8Ah07XqVd5G1RNRf4VomjJThazDxGkahsIHlIzNglMaplYtuqW+LNSRAZX7GHRebpzIrt8CLaR0JHKnBZIX9FwFX+lCLEb6+bKA/s6CfoqWbq9uW/w+xHmBcZ9Mz9/EjvgvvSrsoRhqHHqUDswxlj5gk9BGx6onb0cWSnC/F0bJq9xRbfdNOx6Vo9a5nCDDcaQYvXiWioPOK38nEUL2K/IdKpI68Hd7lUCAfeqluGND1sVUqNXyQIRJu6umLteIGh0iIM0pYQEEcLUwXSPM9dl7bKkuA3DkcwU/KSQavXLG8/T22M4lrQEiPPx12yqZgA0IUgaTrkFjPHLnkDQ5J8LrdY00MT3rFGfjyjJj/8UN5qcWC15+bt2iz9V6tWdrkqeVOLJytTiN9WisbcTccPA0Iu/KaYzipHrduaZl+0KfveBk0ZIGUTlZlTu2IqQ1Q51UKANPCWi3G4QSV7fduGTGhMxh6K76L19Bhg1yfK6+/arPEEyxGD04ZTGWFDliPfrMpWINuz2JNIKeku2H5QVTlDgFMAExMqegQ2B2TaO0WSOUmyYlZJMhBK9SXgdLREHCtFDKI2bclC00s7lSjaIQBU0nD+17A1DYJf03CQObZjefJ/0QggaV1cMf0YhbVpA44Rq7h0KKzkA+o0fAqFfijFf
 N5FejADF
 Cy1iRH3vLUe/O7SUsmNSK0YFg2mEHY3JhyS0b1HF3qsM8BFFYBzWT4vJrQ/FpCeHAchuqyc48LsxL/IYWLdhu7eyvGWOeyVx3MB0xQ0cOHuT1Xy9BHtmkzXvzc5HiwQaVzLTFxiGxyPW0BsJe9GuEmPwayOUJxERehvKzVfvOBZMa4BU7jVi9wAN8Q81g+jRDKin5C80U+MZKe0IeRcLC5F7dEMiQD7oljlmm2VtcgwaU4OmJEZJhCTEmFtd5Dpc9o5dVVeilHIrBFVSMoHKXSCVg/SxV8GcS+noE718hhpDZWgPl5k++P/I1qkAk6oMZOey/RV75EwtnEOwy/92FKQz/6IcCxZf1dst4WiQOcw3kn4kg9SsFdG0NSYMnYyhjy1onmBgxy3H5O8pBDsW2Goz5bWYaCGQU2QFK8fDI1QN1dyrPT6x905iBYt8gdMZo4xqvY5knnfYtr/Zr/u+xKJ0QWGh8A0JorXCzx8OPiHcwUzXe8Bks1a3AxShZwUfY9+Bd4oMXRYHLpTu4zqgJAJ1BZ8wllsUeJghOf09LQhSTm9T+r2cWs//70fc8kVQ9+BK9Xu28//5wqyfk3MoBlcgUvsvlNVuyOm4o
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replying to the Sashiko review of this patch, which did not reach the
list.  The quoted text below is from that review.

> Can zram_bio_discard() free slots without holding their lock or destroy
> live slots preceding the discard range?
> 
> In the prologue, if index is unaligned and the window upgrades from
> single-page to multi-page before slot_lock(zram, head), head remains equal
> to index while page_size becomes ZCOMP_MULTI_PAGES_SIZE, computing a wrong
> offset and advancing index across the next window.  In the main while loop,
> head is computed locklessly and never revalidated after slot_lock(zram,
> head):
> 
> CPU0 (discard at index=2)         CPU1
> head = zram_slot_head_index(2)
>   /* multi-page -> head = 0 */
>                                   slot_free(0)
>                                   zram_write_page(2, PAGE_SIZE)
> slot_lock(0)
> page_size = PAGE_SIZE
> slot_free(2)                      zram_read_page(2)  <-- unlocked free
> index = 0 + 1  /* moves back */
> 
> If the window instead upgrades from single-page to multi-page before
> slot_lock(2), slot_free(2) frees table[0].handle without holding
> slot_lock(0) and destroys live slots 0..1 before the discard start.

In the next version, I will change the locking scheme so that all slot
operations unconditionally serialize on the naturally aligned head index:
index & ~(ZCOMP_MULTI_PAGES_NR - 1).

But I want to clarify the scenario described above cannot occur under the
swap subsystem.

First, a swap discard is only scheduled when a cluster becomes completely
empty, and setting CLUSTER_FLAG_DISCARD happens atomically under ci->lock:

mm/swapfile.c:
free_cluster(si, ci) {
    VM_BUG_ON(ci->count != 0);
    ...
    swap_cluster_schedule_discard(si, ci);
}

While discard is scheduled or running, any allocation in this cluster
must also acquire ci->lock and is strictly rejected:

static inline bool cluster_is_usable(struct swap_cluster_info *ci, int order)
{
    if (unlikely(ci->flags > CLUSTER_FLAG_USABLE))
        return false;
    ...
}

Under ci->lock, if allocation runs first, ci->count > 0 prevents
free_cluster() from being called (moving the cluster to nonfull instead).
If free_cluster() runs first, the cluster is marked DISCARD and cannot be
allocated.  Therefore, a zram write (which requires an allocated slot)
and a discard on the same cluster can never run concurrently.

Moreover, swap discards are issued by discard_swap_cluster() in
SWAPFILE_CLUSTER units.  The start offset is always aligned to
SWAPFILE_CLUSTER, which is a multiple of ZCOMP_MULTI_PAGES_NR.  A
swap-driven discard never starts at an unaligned tail slot like index=2.

I understand this race sequence was constructed by treating zram as an
arbitrary raw block device.  However, the call stacks provided were
incomplete, and the prerequisites were omitted.  Please provide complete
concurrent call stacks in future reviews, as kernel developers always do.

Furthermore, zram is almost exclusively used as a swap backend.  In the
next revision, we will also explicitly guard multi-page writes with
REQ_SWAP.  Please consider the swap subsystem framework comprehensively
when providing review comments, rather than analyzing zram in isolation as
a generic block device or a filesystem mount target, which is rarely done
in real-world scenarios.

Thanks,
Nanzhe

