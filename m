Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72A18606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 19:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5BU6Doi
Received: by kanga.kvack.org (Postfix)
	id 1EBDD6B00EF; Sun, 27 Dec 2026 14:24:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 176426B05B0; Sun, 27 Dec 2026 14:24:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03CD36B05B2; Sun, 27 Dec 2026 14:24:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C280C6B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 14:24:00 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 27E24A8014
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:24:00 +0000 (UTC)
X-FDA: 85590738240.22.FF733BC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 3CCD8A0004
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:23:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X5BU6Doi;
	spf=pass (imf25.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798399437;
	b=RJORGznY4M7lQT6T+quF7wpwpyKQG/Mvum1vyMl7yuDkqQCq9eLnN277V8nA21vTyQvhSV
	9/BpiIoheZuLo03NNA3KoQPmxPjRDN2uy/bV5pqoTs5/StDQsmMBD+8iDCKJ8Eh9xLMVEz
	nBUMf3meeocLpJ8yXVTsELSXZYHlEcw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798399437;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IKwJijNtxw3pEha+5CDvFNEvJ25gnPaHhdzZ9bpZQas=;
	b=eTtl7gjamPF5rEzIsZNGKxmw8v8oDPobylk/OOPn0RD8ab3H6L4AIuYNj+KtpYKbb9Q989
	3SPdwn7yrEiEDsvPxYFq7wV8Lmmn47tsPBPJDCuRK1yjMzoRr/cJNe6vrJ49RshcB/F3VX
	+sEynEnAukxPZr8sNmJQHqECagqw5gE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X5BU6Doi;
	spf=pass (imf25.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A75B260D22
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:23:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601391F000E4
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798399436;
	bh=IKwJijNtxw3pEha+5CDvFNEvJ25gnPaHhdzZ9bpZQas=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=X5BU6DoiDHP91t3+3fKs29mqIqr4p9rmjqzAp30SK+9aLnmKrxMsD43UCnzLRhYbQ
	 tJiV47Y8DPfJdJQ1WbnlwNjA3d78fmBwxDwUTLTtu7B28yEjf0yYaVDsCfrgYvJmxT
	 wOB+/Tm5jXZPjBmdWBnmED0k/1yzg+GSYN/h0cQ4ri7MOpbNdIYBW8kK/zNkqzHH6e
	 q8unjWSl+aDcNlqcqyguwK8DpOPYdHxgWaFKftRP8maMFx8FQP4x9kjuaRF3LPoigr
	 vCkAQLB50GNPxk0yC5t4VYMZafo55YatPyeJMewLHyhbJSq9CtNnjwuRQw7aAUIbA/
	 BmtuFH15NhOVQ==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-95157d59e0cso528599285a.2
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:23:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFEMpeIFKIRDGVFcxcEyEP6hjWiOiTJkOi3+mNIZIabeStZBuN0hrHowwX9HkRokoE8Z16tUKzkNA==@kvack.org
X-Gm-Message-State: AB4q+uE8uMamdSwSoj/j14E9AvF/jHDMNHfvV5GvPukM+ItNeY99gH7Q
	P1jxHiEQxv649LjaedV4V6Y2KORB6DXHL2aGPMUv18eAEbgh878kK0/cd3w45SBKBVPT4pM/dW1
	BWlr9AmrYv71rXJaTSWEJ9j4GyQqyjoU=
X-Received: by 2002:a05:620a:28c8:b0:94c:ab02:5af0 with SMTP id
 af79cd13be357-9562be12260mr3338731885a.49.1798399435686; Sun, 27 Dec 2026
 11:23:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
In-Reply-To: <20261227101357.990838-1-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 28 Dec 2026 03:23:44 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com>
X-Gm-Features: Aa3M54qbnFspE1o9dZTBG5DnZYmvjcxtSipKQ9jI_x6GsZltCIDTgjWbFoLyAkg
Message-ID: <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Ridong Chen <ridong.chen@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3CCD8A0004
X-Rspam-User:
X-Stat-Signature: u1yynqyo3o1utt33mixqxbqt4di6xum3
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798399437-137996
X-HE-Meta: U2FsdGVkX18aTCst41Et/qWffWH5QxWh3k2R8A82nJogKQ8b1dWhb1qhmooqLZJBDNmoP3/dTB1ywayu9KU2DIL4Qoca//6U9YFQUdG5Eb9/rW9OLX9y0IAMy9EOOOEAx40rMMYjAfW6LyaYWhdC1+WXPdoHVyGrJ+Va7S8ysRxKozXx2onL+ik3xz19nUPTBNa1K8qtRkTQSCM6/TfjkpfFMJieS7WVQCAjXOYVWcRk8w7LMsMMuXDsb55N7Vrvg7CefGZwAgNJSfcYkX2RgbDIulD1pgjANsZXyR0hY2UZsgXEvEqgk3I0kxmNohy0PoKJcWG5a+AAWPLaPqljkfvXViBi1jk77uJM3S/r5vYETQq9Y7UN1UGZZalGOkktPVWXe7BLYo6IAGYipqRj21FS5l9wpwx4MK6cUq6bOPtgMVLntlbcLDyq2572JSg7QNX833RTcZ/ExcuAqF/pIR4GMItXzQ4aikgHNUTAVtVRE9bX0+CqrSTDVOPz8+utviQygQlb1KVlmmwmMWEvh+r9wDlAG3DqxL2hG4lBLegdBbCTk4TDvnnDX8BJsgUMjRrgm3BpA9EW+FThGhDRAf3/0QaVkg7YFPzd6BKt6wjL+97L48gKD9G/WwTtrsrrW0gRnef45wcg6LL2xZK0BfHqvRmu0diT2Q1pGzmKM3bSo4zRUki8g/FyC4lWhlKtjnOjUp6VJdI9TWWcqfbrwdAlUN14g91yfupd4I2iV7FLkHUXBXo3AlixUlTbabgJ58l+mEw6Iw+N/hM0YXFZmJrEf91fz+P/Goo5T5P2GckKNldO0XIfl1PnmtbWv7HMp715WAWsv5QMTppYOFVuMjE+cZF9xEfoMouFNA34fDEpfd81ViMV4ZD2VFfkjkucHpVKgi1CGTMugHOk5Jt3UPAPqlRZ9nV0oJSYPs/u52uSAx/YZpo0NtkOuhcPX6OFbC9pWZxWSIqHXNo1bDJ
 pXcm9q1q
 QZljvqRPH8kLhHducJrsdmR6NJnbhDhGtUPNZsHJFw65OkboqU4LZkrQH0en2fgbxwYxJrXYjxfQj6cqoYjX9CuTDvOsI8ZB2ZYauQqi1lwucCQJmrpElQpwIEbzijm7S/Kd7lK1GuHIUbbYZaHE7s7x8hXZkEWCfidjYPFc/qT1OXnH9q4AkdXQ/DDYb0KUjqlTiDkhmOB1OwIktiQOQK1UliioduBRPchChfH0WytRXshnK7cXPZR2e3NzbMlZXMF4X0YWzqt8suyubZkBSGEWQf/yPY0t291ZPJJXC0iNYx6CNdfSgYUBdrwOWmZI0ULfDpWmoetChR5YeTX+6Lc3mXkSpZB+9LT3pol/k4v8FnamEZXjTO2W2vfX78s6pykZOvf1Zf+SbqL+Aydd7k3UAwENO3qHTlE1A9rqbXpqr0I6BP9gdWPCEFwyL7A0PbFDz4e7Ow4+72o7vNWC8L6D/w4xZ8YALdG14Vwv7FuS5cbDAjaJZcnX6QI3F5QIuDXCA2bfEW+5DPozuALq59C/Ic6YjROVGiG3xtS581RdOv3I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 6:14=E2=80=AFPM Xiang Liu <liuxiang.277@bytedance.c=
om> wrote:
>
> Commit 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU
> tail") restores tail placement for folios that may have missed
> folio_rotate_reclaimable() while isolated: when do_rotate is set,
> move_folios_to_lru() adds a folio to the LRU tail if it is inactive,
> unmapped, clean, not under writeback, unreferenced, and has no
> unexpected extra references.
>
> However, move_folios_to_lru() does not check folio_test_locked(folio),
> unlike folio_rotate_reclaimable() which explicitly skips locked folios.
> This was noticed while testing that commit under asynchronous I/O
> workloads (concurrent async swap and file reads), where
> move_folios_to_lru() placed orders of magnitude more folios at the LRU
> tail than had actually missed folio_rotate_reclaimable().
>
> Specifically, both file readahead (readahead_folio()) and swap-in
> readahead (swap_cluster_readahead() and swap_vma_readahead()) drop
> their temporary folio reference after queuing asynchronous read I/O
> while keeping the folio locked until I/O completes.  Such an in-flight
> folio is inactive, unmapped, clean, not under writeback, unreferenced,
> and satisfies folio_ref_count(folio) =3D=3D folio_expected_ref_count(foli=
o).
>
> When shrink_folio_list() encounters such a folio, folio_trylock() fails
> and leaves it on the put-back list.  move_folios_to_lru() then puts the
> still-locked folio back at the tail of the inactive LRU list instead of
> the head, so subsequent reclaim scans immediately re-isolate the same
> locked folio and repeatedly fail folio_trylock() until the read I/O
> completes.  Just like a folio with an unexpected reference, a locked
> folio cannot be reclaimed yet anyway.
>
> Skip tail rotation when folio_test_locked(folio) is true in
> move_folios_to_lru(), matching folio_rotate_reclaimable().
>
> Verified in an 8-vCPU / 12 GiB KVM guest (traditional LRU, MGLRU
> disabled) under cgroup v2 memory pressure:
>
> 1. Root-cause instrumentation (sampling PG_locked and PG_uptodate right
>    before lruvec_add_folio_tail() in move_folios_to_lru()):
>
>    - Mixed anonymous swap + concurrent ext4 file reads (128 MiB memcg,
>      NVMe via virtio-blk): locked tail placements dropped from
>      7,162,589 to 0 (100% were !uptodate file cache folios).
>    - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
>      null_blk 20us): locked tail placements dropped from 548,649 to 0
>      (100% were !uptodate file cache folios).
>    - Pure swap-in readahead (256 MiB memcg, null_blk 200us, no file
>      reads): locked tail placements dropped from 108 to 0 (100% were
>      !uptodate swapcache folios).
>
> 2. Uninstrumented 5-round alternating runs (before vs after):
>
>    - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
>      NVMe): median pgrotate_file dropped by 21.7% (5,407,206 ->
>      4,233,755).
>    - Pure anonymous streaming swap-out (512 MiB memcg, NVMe, regression
>      check for the original fix): median pgscan_anon (-0.002%),
>      pswpout (+0.002%), and steady-state SwapUsed (-0.004%) were
>      unchanged, with SwapCached staying low (~500 KiB), confirming
>      that the original writeback tail rotation is preserved.
>
> Compiled with W=3D1 for both CONFIG_LRU_GEN=3Dy and CONFIG_LRU_GEN=3Dn, a=
nd
> tested under CONFIG_DEBUG_VM with zero warnings.
>
> Fixes: 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU t=
ail")
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>

Does MGLRU have a similar issue, although less severe since it only
retries once? Could you investigate this further?

evict_folios():

                /* retry folios that may have missed
folio_rotate_reclaimable() */
                if (!skip_retry && !folio_test_active(folio) &&
!folio_mapped(folio) &&
                    !folio_test_dirty(folio) && !folio_test_writeback(folio=
)) {
                        list_move(&folio->lru, &clean);
                        continue;
                }

If MGLRU has the similar issue, namely an unnecessary retry for folios
undergoing readahead, could you send a separate patch to fix MGLRU?

Thanks,
Barry

