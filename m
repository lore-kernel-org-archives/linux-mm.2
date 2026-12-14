Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99489606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUisunOq
Received: by kanga.kvack.org (Postfix)
	id 6FB636B05B2; Sun, 13 Dec 2026 22:58:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D35B6B05B3; Sun, 13 Dec 2026 22:58:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C1806B05B4; Sun, 13 Dec 2026 22:58:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 17C436B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:58:01 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 715B51C429A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:57:59 +0000 (UTC)
X-FDA: 85541230278.26.6E71A1E
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf10.hostedemail.com (Postfix) with ESMTP id 90A38C000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:57:57 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RUisunOq;
	spf=pass (imf10.hostedemail.com: domain of zhangbo0325@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=zhangbo0325@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797220677;
	b=8OSQq2Q//e3kTY81hSDK6HL5j6z9Z+549O+5dSFrmhapA1aMNo00coyHZ05yCLmUoaOaUq
	mruY5JAeLZZs7DWRcRFROF+TF36Xmz1JNQhDoiSUDv2JVhkofGGMBlGkClaP8JyTgLbGue
	BSIaa+46mwfwENg6pQ0yLDVyN+mPoY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797220677;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CVtXCuyI+MnPeO+IAOvUeMGnkrCPSxhSdw9jD2g6h0Q=;
	b=6qgGQdKe1i7LwVwOMzRWHa7zH0wVzX3+Jwx9WzRuQrSEHMHanB6gvPHNp6b9xc4i6zNllw
	/pr6Ggwb4YePYIzsu1A6nX7+m5arku2Ks7RUVWFTrOtir3AT2IUgtcnZAZr+5HQZroLwRR
	rIxBQL8pqmFLrIk+nu8HvL/iUIHxbeU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RUisunOq;
	spf=pass (imf10.hostedemail.com: domain of zhangbo0325@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=zhangbo0325@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03f3631b2so14316345ad.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797220676; x=1797825476; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CVtXCuyI+MnPeO+IAOvUeMGnkrCPSxhSdw9jD2g6h0Q=;
        b=RUisunOqsxw4jt2vJhtwFRsW83VU/XcrlqBS2lAJcEzO2Hy4v7S/EufOru7Hu7S5K0
         mMqjZD1DhawaHWM0EXPg/DOHa1YSFTzQybT3bIrqO3XkNMxO4zd/rioUBPCoAiklEz0q
         DQo/eVpyG1IEQoGmjqvexuwrMCLZWgMp+ATqP0pUWm05YWMHyxSAtDUiLIAlNlZJQvRD
         HPeyBmqivtyZmxfgLqUQ/GdC5dpoetkKBQXAUWjASqser69fhlTR0H9Uupw1FkvvTbgE
         P9Vl3buZBxz4W8yrD0n4+m/gd/ZskmG1dww+Pph8SwAjH6wlHvk1YqyTaJDF6Je9m4CZ
         fQVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220676; x=1797825476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CVtXCuyI+MnPeO+IAOvUeMGnkrCPSxhSdw9jD2g6h0Q=;
        b=tyyhK1XLejapaCCPeCtxiuvjyVOTlYyL9q+RRler7xF3nTmmt/j7iUfkcAYPUlKz+x
         Rdt3atnUZSsn92DDJBSnWQ6LbvkEV36Eha6fgEFoK0zE4K1Xi5742mPQUFNet4rccuZm
         g4yhA00fVCHGBqMaKs/4xbUoKmcgsLZgDqET772mzzLLdCWvtZlRL2PA+vwMP6CEANp7
         kicbhdr5uXA4wN0oCXZeuJrJKHc7yPSGPDranSsYaoKFk0PrwVa8ymSceWf5bMruyyt/
         K2enlHcHFAhxZMUkdusTukgvKq3Iw1BYc3o99jlddcagYHk/nDndGAswuK2BYujsM2OA
         UqTw==
X-Forwarded-Encrypted: i=1; AL+hErHi+eqfnhReVDW/TX6f+/wonmT6CA5nSUhbockBWv5J8hqV0KP/HbpFgvtnh+JBUCxIuFKYmsVTOA==@kvack.org
X-Gm-Message-State: AB4q+uGZD2tmi0H/e2jQAvcR/OhfhCCGc5oQTabsOnG1+/JfUyk93MfE
	xdfyxwqS4VNDoW2Y/eBzu0lO7UTZgSqkUxu5Cks05xyOAw3OfKOH2CIr
X-Gm-Gg: AZFdTZdO7aST/FyihE2c1wRYtskCSe7NMq4qX545W5rZ11bPTSmz4XeOPWk4JFR5W/9
	uVUrjN33eGFvRUPBU4URAdaKtO3E1m8eRYoaO//SyhUBVrUYc3W8HUlx8LMcWvRfw6FAKOkkclg
	v7xaSvMTef8xVsR0ldDtMlJv5AccX5EFqE3EDBKjb9mDCWf2jLeVB8Be9HTmEjC/lssba4j+Dll
	iWpG273Y9IRRWCsi9TI9F+J0PhLWZT/J/rbl+q/VZwVKM42uAJSld6099sCGjmByNf4jFaR1w3F
	y7nOGsbeOyj0wHAq17YxFo8QgSH12FqBDrt02xn66LuC4GTxUjt4Xh5LAJybRgPeUvaBMoMFG1G
	3PF4GHM3GRCIgjm4PQQApWg0WRWL7vfSs+/bmrBK87GvvVe6KyqPcECKMrcXrQPMGVP29Qi6BLp
	CL/yQqeS7YzgeKP3WeGU1g5VkZygh3D7syRCI/kquBOeHc70jAoe6+ZmtRBoJ/rW/b/6rfenwy4
	dvzFcpH8Tq+aSqHrs4weytKDzjDGRHiLTQBlHJl4Ps1qbYFrr08oqXVB3hg7SyN79Lyj1wzpVkb
	HgAZS/afLM2HF02jb24K+LEVWdedUQa3x6JUTXzQx9YU3pE=
X-Received: by 2002:a17:903:1aac:b0:2f3:eaae:72bd with SMTP id d9443c01a7336-2f49f577e66mr37032815ad.60.1797220676305;
        Sun, 13 Dec 2026 19:57:56 -0800 (PST)
Received: from zhangbo56-PC.mioffice.cn ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b65fsm28984505ad.20.2026.12.13.19.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:57:55 -0800 (PST)
From: Bo Zhang <zhangbo0325@gmail.com>
X-Google-Original-From: Bo Zhang <zhangbo56@xiaomi.com>
To: nzzhao.sigma@gmail.com
Cc: sashiko-reviews@lists.linux.dev,
	akpm@linux-foundation.org,
	zhaonanzhe@xiaomi.com,
	linux-mm@kvack.org,
	axboe@kernel.dk,
	senozhatsky@chromium.org,
	minchan@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	nphamcs@gmail.com,
	usama.arif@linux.dev,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	david@kernel.org,
	shakeel.butt@linux.dev,
	surenb@google.com,
	ryan.roberts@arm.com,
	kanchana.p.sridhar@intel.com,
	wajdi.k.feghali@intel.com,
	bala.seshasayee@linux.intel.com,
	terrelln@fb.com,
	baohua@kernel.org,
	zhengtangquan@oppo.com
Subject: Re: [RFC PATCH v6 2/4] zram: support compression at the granularity of multi-pages
Date: Mon, 14 Dec 2026 11:57:47 +0800
Message-Id: <20261214035747.2893227-1-zhangbo56@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-266214@kernel.org>
References: <sashiko-outbox-266214@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 90A38C000C
X-Rspam-User:
X-Stat-Signature: jp8w94gsu41kekcufmsg6ftknh7npzbz
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797220677-889890
X-HE-Meta: U2FsdGVkX19qk3q3voW7gs9GSwUEYE+np9NOgDGlnLBH9rIvE53NVoV50W7tVqSBcLH2+wrxgCT2CUyD3mvmPaY0uXqBiZdXc5WSp01G9c2tpQNxO7GYEeLAj2Ka8rlhzqTtNB5iJOyif5sFOmqboXilm4tqeRFRoVXUMilhQgV19mSbqUPJT1mPTa2XgM582bVXEL55mzq9fVLmcXufcYKVgXS/Xn4cfoVGyKipDz6nyz0bOs6WOeWhnM1bxcSVW0hd1vwnyPPEW24dP9OXn+sWKV2meoN8dbezGdv1ZJ6Ke4JRTy2Y+rHIv1u5PEaCPDFEn/HCXlzJEM73gevomo+3XOsdXPYWB15p4YgCZ93uG6CDcAgAh+BMetF8QlAg81pllmJ7tMxbePKK+UZCnZeHRogEof8oVIPP8i2HpDbzgkirmNTxQ7oRpe1z4tBRyYPZS1QDlG43/Py3+WYFzz4jWn+rGAAj1nqhz2G1bwy+GF3+Ja0AXh4C4hMSMeAXzy6zEvJtP3+Bj/hnTV7kl9KZ3pFtPHBQnzcxmdPSWnuWlgEjBXMH0KTUpDBKY/bnQUyvj7N58q87hf/df9hxlB8fdwSkSgSIY1myANImbO+d+kFzWLjr0K6mSYRmqmKFOSsXJlb78xNOCTGiYE9KPvlHl69kXkCG/pR/I3cLAypU7GjoHMSzVw11RD8l3FqFSKif+Aa+Xz3MxOwzER41Vs8vcUWk4anqdYnyvVTEQubMChY+xzWPZGZt6MumFncs2SMB3d8bieu7tHQiTK0n+0fH8jM3caCVk03E/6sOOAMZJju+qyRlE+oC66fGazR51cpULgtIFNU6O8WFE4X4wM5Lma7uzntGXt0FgC8e5YlSPyoAz6yVMLuxf5IlkJIhknaqTp4bLcHH3I9rHosdyRezlGx9g17czOwcPY5d/qMMFwU/HrJ0ANiD9DG0zDrRGA0DRhF6FssIE9p8KOa
 EF0Q84th
 4BMp2mFMvh6P2tVhdX5n6pIViG5oKYHc4nYY+y3VhcrhHjqzQUshnqYhqSTwW7d/En6OKexgH4luXiD2fEBPRI29/GffoFPfqZojF+KvWrJO3Rxu9Gugg+8xmjYBjFW2MmzmBOb4NDRTKjMFxyLGrNJOebEmpvwBHwY+Tyqzptv1EPHDK6Wp3BEjMb80mv3mkUO8L8iRKSldoNnhXIUYQsUx79XEV5R6wt1VkDQd97ApHyBOn1rfS5/HTPjgdPENdU4C+6wLITtnZtw5mVdtqQY/SexnHo+ny8ddPZfdIFO77dGkpIKx03/9iFwge/lpc64/JpeJYnJTL5gh8ReUTynzf4EKvs2xoLIge58AdP49VDPFOmdC1Wqp14H+QD8XyI2XNA5ng51lfHUnwEZxQJNALvwedWyGeN3By+8el/eF4U5c3DTEVtW8sjcXv/SoXlfvwybgE7LB7N+FlQyG3O8r3GK4pujlMsm3BhtDJQeJd8yvO8/C3ZOruYEAZObV6dh5j1eEKHiEUwHB/QETD+OqQ1nC2cqSE15ODovBFt7kdFRsL7J3xrKNlwSgw3uWmrd0L4RhAEgx8IziTi4T5dKq/0GxKTXmEdG47qkMdJDt/PQ0ZAnUuSnYLXSCyt4XPMWnAAg0elNlZevQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can a torn lockless scan in __test_multi_pages_comp() lead to a slab
> use-after-free on tmp in zs_page_migrate() or migrate_zspage()?
>
> When a group starts with only slot 3 flagged, an order-0 swapout to slot 1
> can observe 0 across the whole loop while the group stays continuously
> active:
[ ... ]
> Because __zram_write_page() does not recheck __test_multi_pages_comp() under
> slot_lock(), slot_free_group() frees table[0] (destroying slot 0's data)
> while keeping ZRAM_COMP_MULTI_PAGES on slot 0, and leaves table[1].handle
> allocated even after zram_slot_free_notify(1) later runs.
[ ... ]

Agreed, this can happen in theory. Swapout writes do not hold the cluster
lock, so the free notify for slot 3 can run while slot 1 is being written.
It needs the lockless scan to be interrupted between reading slot 2 and
slot 3, and order-0 slots allocated inside a partly freed group, so it
should be very rare.

Nanzhe, I suggest:

 1. In __zram_write_page(), when the caller does not hold the lock
    (single-page path), recheck after slot_lock():

	if (__test_multi_pages_comp(zram, index)) {
		slot_unlock(zram, index);
		if (zstrm)
			zcomp_cstrm_put(zstrm);
		return -EAGAIN;
	}

 2. In zram_bio_write(), retry the same position when the single-page path
    returns -EAGAIN, instead of treating it as a write error. iter has not
    advanced, so the next round sees the group and takes the multi-page
    partial write path:

	if (ret == -EAGAIN)
		ret = zram_bio_write_one_page(zram, bio, &iter);
	if (ret == -EAGAIN)
		continue;

 3. In write_compressed_page() and write_incompressible_page(), do not
    kfree(tmp) if the rebind cannot happen, since the new object still
    points to tmp. Check before zs_rebind_handle():

	if (WARN_ON_ONCE(zs_handle_is_allocated(&zram->table[index].handle))) {
		zs_free(zram->mem_pool, tmp);
		kfree(tmp);
		return -EINVAL;
	}

   With the recheck above this should not trigger.

> Can a concurrent free or write between the lockless check in
> zram_bio_read() and slot_lock() crash zs_obj_read_sg_begin() or leak stale
> decomp_buf bytes?
>
> A non-exclusive reader of /dev/zramN (such as blkid or udev) can race with
> swap freeing or replacing the group:
[ ... ]
> The reverse race also lacks a recheck: if a single-page read acquires
> slot_lock() after a multi-page group was installed, zram_read_page_size()
> reads an empty member slot as zeroes or fails decompression on head with
> BLK_STS_IOERR.  Both directions should recheck under slot_lock() and retry
> in zram_bio_read().

Agreed. The comment above the WARN_ON_ONCE() only holds for swapin. A
reader such as blkid or udev is not protected by the swap slot lifetime,
and since such a reader can trigger the WARN, panic_on_warn would panic.

Nanzhe, I suggest replacing the WARN with a recheck and retrying, the same
way as the write path:

 1. zram_read_page_size(): after slot_lock(), check both directions:

	if ((page_size != PAGE_SIZE) != !!__test_multi_pages_comp(zram, index)) {
		slot_unlock(zram, index);
		return -EAGAIN;
	}

 2. zram_bvec_read_multi_pages_partial(): if the group is gone, unlock and
    return -EAGAIN instead of warning;

 3. zram_bio_read(): retry the same position when the single-page path
    returns -EAGAIN:

	if (ret == -EAGAIN)
		ret = zram_bio_read_one_page(zram, bio, &iter);
	if (ret == -EAGAIN)
		continue;

> Does this add an unconditional kzalloc_obj(), double zsmalloc occupancy,
> and zs_rebind_handle() to every compressed and incompressible zram write?
[ ... ]
> In addition, __zram_write_page() now holds the per-CPU zstrm->lock until
> after slot_unlock() instead of releasing zstrm immediately after
> zs_store().  Can the replace-after-success path be limited to overwrites
> that actually need to preserve sibling slots in a multi-page group?

Agreed. Store-first is only needed for the multi-page partial write, where
the old object still holds sibling pages that are not being rewritten. For
a single-page write or a full multi-page write the old data is overwritten
anyway, so the previous "free first, store into the slot handle" order is
fine there.

Nanzhe, I suggest using the temporary handle only when called from
zram_bvec_write_multi_pages_partial() (e.g. via a flag passed down to
write_compressed_page() and write_incompressible_page()), and restoring the
original order for all other writes, including putting zstrm right after
zs_store().

> Does __zram_write_page() corrupt a newly installed multi-page group when
> entered on the single-page path?
[ ... ]
> Rechecking __test_multi_pages_comp() under slot_lock() when !locked and
> retrying through the multi-page partial write path would avoid this.

Agreed. Same root cause as the first issue (no recheck after slot_lock() on
the single-page write path), and the same fix covers it.

> Why does zram_write_page() acquire both zstrm->lock and slot_lock() before
> calling __zram_write_page() for full multi-page writes?
[ ... ]
> Moving set_slots_multi_pages() into the slot_lock() section of
> __zram_write_page() when page_size > PAGE_SIZE avoids taking either lock
> early.

Agreed. A full multi-page write does not read the old state, so only the
store needs the lock. Nanzhe, I suggest calling __zram_write_page() with
zstrm == NULL for full multi-page writes too, and calling
set_slots_multi_pages() inside its locked section when
page_size > PAGE_SIZE. If the recheck from the first issue is added there,
it should only apply to single-page writes, since a full write overwrites
the group anyway.

The partial write still needs the lock across the whole read-modify-write,
so it can stay as it is.

> Can zram_bio_discard() free live slots that lie before the discard range?
[ ... ]
> Because the loop does not check index != data_head, slot_free_group()
> destroys live slots [data_head .. index - 1].  It also subtracts a full
> page_size from n while advancing index from data_head, leaving the
> trailing (index - data_head) pages of the discard request unprocessed.

This needs a non-swap discard (e.g. blkdiscard) on a device that is in use
as swap, since groups are only created by REQ_SWAP writes and swap itself
only discards free slots. Such a discard already destroys swap data, and the
group is still freed consistently under the lock, so this is not a memory
safety issue.

Nanzhe, it can still be guarded cheaply by handling a start inside a group
in the loop, the same way as the prologue:

	if (index != data_head) {
		unsigned int skip = page_size - ((index - data_head) << PAGE_SHIFT);

		slot_unlock(zram, head);
		if (n <= skip)
			break;
		n -= skip;
		index = data_head + (page_size >> PAGE_SHIFT);
		continue;
	}

> Why does zram_read_partial_from_zspool() unconditionally use
> ZCOMP_DSTRM_EXCLUSIVE?
[ ... ]
> Using a per-request scratch buffer under
> ZCOMP_DSTRM_SHARED and falling back to ZCOMP_DSTRM_EXCLUSIVE with
> zstrm->decomp_buf on allocation failure would keep the shared fast path.

Agreed that stateless backends should not be forced into exclusive mode.
Partial reads are common, e.g. whenever a large folio swapin falls back to
order-0.

Nanzhe, I suggest choosing the mode the same way read_compressed_page()
does, without the fallback:
 - zcomp_shared_decomp() true: ZCOMP_DSTRM_SHARED, decompress into a
   temporary ZCOMP_MULTI_PAGES_SIZE buffer allocated with GFP_NOIO;
 - otherwise: ZCOMP_DSTRM_EXCLUSIVE with zstrm->decomp_buf.

Both cases then match what zcomp_decompress() already expects, so the new
mode parameter of zcomp_decompress() is not needed. If the allocation fails,
return -ENOMEM, as the partial write already does for its buffer.

> Does flush_dcache_page(bv.bv_page) leave the remaining pages of a
> multi-page bio_vec unflushed?
[ ... ]
> Every page or folio covered by bv needs to be flushed.

Agreed. Nanzhe, I suggest flushing every page covered by bv in
zram_bio_read_group():

	unsigned int i, nr = DIV_ROUND_UP(bv.bv_offset + bv.bv_len, PAGE_SIZE);

	for (i = 0; i < nr; i++)
		flush_dcache_page(bv.bv_page + i);

> Should zram_want_multi_write() check multi_pages_bvec_iter_len() instead
> of iter->bi_size?
[ ... ]
> Under memory
> pressure, that unnecessary allocation fails with -ENOMEM and fails the
> entire swapout bio with BLK_STS_IOERR even though the slot is not a
> multi-page group.

Agreed. Nanzhe, I suggest:

 - in zram_want_multi_write(), treat it as a full multi-page write only
   when the current bvec covers the whole window:

	if ((bio->bi_opf & REQ_SWAP) && !offset &&
	    multi_pages_bvec_iter_len(bio->bi_io_vec, *iter) ==
	    ZCOMP_MULTI_PAGES_SIZE)
		return true;

 - in zram_bvec_write_multi_pages_partial(), return -EAGAIN before
   allocating the buffer if __test_multi_pages_comp() is already 0, and
   keep the recheck under the lock.

> Is ZRAM_STAT_BIO_WRITE_MULTI_PAGES overcounted when
> zram_bvec_write_multi_pages() returns -EAGAIN and zram_bio_write() falls
> back to a single-page write?  zram_bio_read_group() similarly increments
> ZRAM_STAT_BIO_READ_MULTI_PAGES before checking for -EAGAIN.

Agreed. Nanzhe, please increment ZRAM_STAT_BIO_WRITE_MULTI_PAGES and
ZRAM_STAT_BIO_READ_MULTI_PAGES only after the multi-page read or write
succeeds.

> Can a single missed slot_trylock() here permanently pin a dead multi-page
> object and amplify subsequent order-0 writes to that group?
[ ... ]
> Every later order-0 write to any slot in that aligned group then sees
> __test_multi_pages_comp() >= 1 and goes through
> zram_bvec_write_multi_pages_partial(), doing an order-2/3 allocation and
> 16-32 KiB RMW while keep_flags = true preserves the stale bit.

Agreed, this is the existing miss_free behaviour, amplified by the group,
and it does not affect correctness. Nanzhe, could you share
multi_pages_miss_free vs. notify_free under a swap stress test? We can
decide on deferring missed frees based on that.

