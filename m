Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2875606A690
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 16:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=mg/nyDTm
Received: by kanga.kvack.org (Postfix)
	id C30CA6B05B0; Wed, 30 Dec 2026 11:42:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE32E6B05B1; Wed, 30 Dec 2026 11:42:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF9BF6B05B2; Wed, 30 Dec 2026 11:42:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 840136B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:42:58 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0D4AA160A73
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:42:58 +0000 (UTC)
X-FDA: 85601218836.16.7595FC5
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	by imf16.hostedemail.com (Postfix) with ESMTP id BE7B418000D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:42:55 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="mg/nyDTm";
	spf=pass (imf16.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798648976;
	b=qlaJByauTI+FSuDCQyYk5g/LuF3R1Eluye+RFJPk9eZaeyX6ubznfaFiaL421Vvc0poH64
	Ct7zQNSZer+E+Y9SEMHFd5q9gxr9LHfWaGgcW/76ka3AlIMCr7Hyns/i54S2PbvE8E1VP5
	21xu2s5EAQ20tTsmdqiQ4m71RPBCZa8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798648976;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7HSmMBHpGYjfk5V8u1j3dDygyz5qLoq0QpZ5xH+98yA=;
	b=FYNyc3YOu6AGPdRJrW4hcIkXF2XdojTYiSU8D/9m5zb8fAsRLkPmnmwIMuymSXO8U50Hzl
	VG5l6ZajbPLo3BaS+mNgBznP4DVc6fOrsBcIFRGbqTcZPXQH3LDWeJCj8tXqX/Ig30OAtZ
	Nr5CMiZTA1C2prbDN5xA0NGJR4pijlA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="mg/nyDTm";
	spf=pass (imf16.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798648970; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=7HSmMBHpGYjfk5V8u1j3dDygyz5qLoq0QpZ5xH+98yA=;
 b=mg/nyDTm24OkWj/SP34TsgMLtn7+wu/ssgUcx5TK4RAxOFjEbff0kKsW0U+2LoG7QNDb4D
 Quw9JrE8j/zDDtspVF8nzkibppbAVB8xjXPfkZdDWZdpfGaGx21AtGPBJouIhermR4bTnn
 3ec3PCkKLTgRoWIazhnlyAzJR5rQoQnXy/IYiTdev5YZVweBnQPkzN6Vbu6N1GXBqViJcJ
 Uyg+dAPRyKyew6aZqnd5khBbzhmffMb0s1q4MrHucXaSitIdc44jRuNm0hwMzU9NS5ZjE5
 7I2dbOzy64zatHK9d8kYxwVw08X8dqZpfsQTe4GOdXn4eugJjIMb6aAerhPUBg==
Date: Thu, 31 Dec 2026 00:42:23 +0800
In-Reply-To: <CAGsJ_4zTM_c4y8y0GwFLtMbo1-gGu7DBJM5QuMLp_1DtGSeRjA@mail.gmail.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com> <20261229165735.1336595-1-liuxiang.277@bytedance.com> <CAGsJ_4zTM_c4y8y0GwFLtMbo1-gGu7DBJM5QuMLp_1DtGSeRjA@mail.gmail.com>
X-Mailer: git-send-email 2.20.1
Message-Id: <20261230164223.528314-1-liuxiang.277@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Cc: "Xiang Liu" <liuxiang.277@bytedance.com>, 
	"Andrew Morton" <akpm@linux-foundation.org>, 
	"Ridong Chen" <ridong.chen@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"David Hildenbrand" <david@kernel.org>, 
	"Lorenzo Stoakes" <ljs@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b353488+e25964+kvack.org+liuxiang.277@bytedance.com>
To: "Barry Song" <baohua@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: BE7B418000D
X-Rspamd-Server: rspam03
X-Stat-Signature: 7bw9znxxiz6hwinrdf4j91wd8pdrnjgr
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798648975-593036
X-HE-Meta: U2FsdGVkX1+gVSyTo0w5xkrNnZXozvyKKtK7KfjPeUiucp7NxYxanN/qyg9Qpea8DPa4I7O6g0SbxVNT47xc/+Tqpmrk+BHGEdMhye+0tT/ZNa6s5/WpoSmisaNhN7Qer6nvhdw16SVoFx4ieRVpC/VlMmTjHaXzoJd3NF6pyhUarZcHtlXC84XQQZXMXMOeRXbeRTTfgdy5XPaAeXiLVOqpYuoo2FP+RA9j8AcA0Nc73hCQEm/lefnYbnAvZvSh/ZgCv+HGhPVRNp8uzJ9QCtXCfYEBEyj9ccH8dobDszF88K5Vy+yxhMlA1t+2FC9SmpNr6ZbjpwF2AxcSQx/eOasSSme4uTkPoRMvYeH1854LndCugGR1oWU2rcBEz+66gZlV4kId3+/pn/sQlTQVazrzOI75YcuHE89Kpxh5VNuwmQefkzizLnlLHSFIKiY6WK1hhbO8/s2fVoe432InBYG5kgVxfENIzNlw2PAEGAEfyYU3wyzwWNmPuwKawPdVlP8UA4OrttjBVI1jIzhtDFBD7WdUl/63hd+KRlMbsEllHuibJFNwzU46YWV5wBNizQZvdwkNZ6EEBrzP3BhmWOcLf7BFRQsN6SfrnUhLDJDC3qwXTEoA1B3re7e2LH5vFTAnBhvpzGqEy0OMIBr8toIHfb2jMg7EwPMLHE8x5hCuxoTFvcgaqOpLecKR4EcEPHtW+w4piMXuU+EC2oYzs8ExzE/KoaoGxa6es1lpQ3Zy0fLlBO7/zwWjJSVfj1oLzQ5HQTqrNvUAc1ui59j7NmooYNE2Ag7ebL5N2csbHa+njHgaY5WskLOoXSFAdCBMKjxOsDhU5dsS/yke5aK6snLMuu4YDi/FuQiS0yOQZOdlfKfmQRl9810KJp842Oc609u+TgMrD8y8YJPF8wUowDs0fngj5cRuAigvBKxnKzBi6pPHuoA4ls3m/KzkhlOuVP3Q33taI2NWcrqcqT9
 JmM7k9C4
 dVM9JEv2hSWZRMW9X4kWwnVZBJq1enjo07uYh9iVA++E7ghK/bhFh8E6cjYRRYjjefOFQ2E630AGoZ+Jur0bgUTgAXUxXJebQd8OKvc2gfmB/jOQfGz3BviTHHTNQd3onLNWVKR7qMOXNBsfi88C9HRnZP/webwsPJxWBGXrX+SdsOeHTSaXTYaM3dh8MEOkdnEz8hiiPksHA1yRAnqCQ5HKkyqhd+e8BP6y6hmgi5PO/Frh3x6UgELayGooaqNFvxmz5hca39z2ktLbYGi5nv2Pom/jQMH5X4unoE/hbIq5O0ywd9iqjd4S8K2Z3+2h5yFBr63rlobh3/hYzBEB9n6qyDHegyfnW2ZSCWyxXAlNwv5tVDbPJlgo2xXZp9U7j8SnM51cNKpRDzsEIGvwo+ShSZBvt8WgB7b+2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 05:52:24 +0800 Barry Song <baohua@kernel.org> wrote:

> I agree that it would be good to address the locked-folio case
> first and look into the extra-reference cases separately.
>
> There might be another related case as well. I posted an RFC
> patch a while ago:
>
> https://lore.kernel.org/linux-mm/20261003054216.9155-1-baohua@kernel.org/
>
> I ran out of time and didn't get a chance to follow up on it.
> Perhaps we could revive it together if you're interested.

Hi Barry,

I'd definitely be interested in working on this together.

I looked at your RFC and noticed one catch on current mm-unstable: now
that MGLRU-FG has merged, PG_referenced is bit 0 of folio_lru_refs(),
and lru_gen_eviction() uses the full refs value for tier eviction
accounting and refault shadow entries.  So clearing PG_referenced in
folio_check_references() and testing !folio_test_referenced() in
evict_folios() is no longer safe.

Looking more closely at the retry path in evict_folios(), it was only
meant for folios that finished fast async writeback while isolated and
missed folio_rotate_reclaimable().  Because the check currently only
filters out active/mapped/dirty/writeback folios, several unrelated
cases can slip onto the clean list -- e.g. locked readahead folios,
extra-referenced folios (from concurrent filemap_read(), splice(), or
do_swap_page()), the FOLIOREF_KEEP + concurrent munmap case from your
RFC, concurrently truncated (!mapping) folios, and swap-in readahead
folios that happen to unlock right before the retry check.

Given all of those, my first thought was to track async writeback folios
explicitly (e.g. via an extra output list from shrink_folio_list())
instead of chasing them one by one.  However, adding another parameter
and branch to shrink_folio_list() just for MGLRU retry felt too
invasive.  So I started thinking whether we could cover most of these
cases purely inside evict_folios() by tightening the retry check with
existing invariants, without touching shrink_folio_list() or
PG_referenced.  A rough sketch of what I have in mind is something like:

	bool skip_retry = !IS_ENABLED(CONFIG_SWAP) || type != LRU_GEN_ANON;
	...
	if (!skip_retry && folio_test_swapcache(folio) &&
	    !folio_test_active(folio) && !folio_test_dirty(folio) &&
	    !folio_test_writeback(folio) && !folio_test_locked(folio) &&
	    !folio_test_readahead(folio) && !folio_mapped(folio) &&
	    folio_ref_count(folio) == folio_expected_ref_count(folio) + 1) {
		list_move(&folio->lru, &clean);
		continue;
	}

The rough rationale behind each check:

  - type != LRU_GEN_ANON: reclaim only queues async pageout() for
    swap-backed folios (anon and shmem both sit on LRU_GEN_ANON; dirty
    or writeback file folios go through activate_locked).  This skips
    retry completely for file batches (e.g. filemap_read()/splice()
    extra-ref, locked file readahead, truncated !mapping, and file
    FOLIOREF_KEEP).

  - folio_test_swapcache(): excludes non-swapcache anon folios, freed
    swapcache folios, and mapped shmem folios (shmem_swapin_folio()
    deletes them from swapcache before mapping).  That covers the
    meaningful FOLIOREF_KEEP + munmap cases (file and shmem) without
    touching PG_referenced; for a swapcache anon folio unmapped by its
    last user, reclaiming it is fine anyway.

  - !folio_test_readahead(): async writeback completion clears
    PG_reclaim (aliased with PG_readahead) before clearing PG_writeback
    in folio_end_writeback_no_dropbehind(), whereas unconsumed swap-in
    readahead folios keep PG_readahead even if I/O finishes and unlocks
    before the retry check.

  - folio_ref_count() == folio_expected_ref_count() + 1: skips swapcache
    folios holding an extra reference (e.g. concurrent do_swap_page()
    via swap_cache_get_folio()), with +1 for the isolation reference
    still held before move_folios_to_lru().

Of course, this is still just a rough idea -- tightening the check like
this may not catch every possible path, and I still need to double-check
the edge cases and test it properly to make sure nothing regresses.

What do you think of this direction?  If it sounds reasonable, we can
still land the minimal !folio_test_locked() fix first, and then look
more closely at the rest together.

Thanks,
Xiang

