Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECCDB606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FP9ocAQo
Received: by kanga.kvack.org (Postfix)
	id EC1196B05B3; Thu, 17 Dec 2026 07:03:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E49D76B05B4; Thu, 17 Dec 2026 07:03:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D130C6B05B5; Thu, 17 Dec 2026 07:03:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A9F6E6B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:03:22 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id AFC74A02AF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:03:21 +0000 (UTC)
X-FDA: 85553339802.11.F1C1C71
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9DFCC2000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:03:19 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FP9ocAQo;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797508999;
	b=CFaM+dTdvELbMhGfm3sF11vxcyM4LkL4cC9z7Q9fxIDAtTedXCjSauY3+/chDNJXpD0UB4
	h5AIvOFFs7wEW/hPbRxy2TPquWQAc/aO8kCbPMP/xMsRWOWIahiXsRbh2uZGT4Kr4xTRK2
	aR2UUYfYWCCEBlOw8lqDMrFDa++KLsw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797508999;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LeuteeSf9AgPmNUOQxYxIU1fRrMe7bp8CdHUtbBfv4w=;
	b=1hp9/kqMA4qPloWJ3wVvVnriwYrgelDErgdnKbheM2gZziJ7EtmhQsre2g+0VX5ylDtaMC
	MrxDcoI/ksIjbQ56jVONudmhgH5NNaEX60ZifD+4omCr3Qd+lhAY2EaUowilYvSumw2TsX
	Gt8GOVtJQmSLfZONcVVdzhG3rKRmYy0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FP9ocAQo;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e154139479so59105b3a.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508998; x=1798113798; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LeuteeSf9AgPmNUOQxYxIU1fRrMe7bp8CdHUtbBfv4w=;
        b=FP9ocAQoSG5bK9GsgLLMxbTdxONpa+S+hS7a7obd3mo73WMXYkINRh86cVeMiP+ErH
         WJqTJX4cgHG1Bn94UHg/gN/LmMiKA8PcL4sdE03UBfFYJ1OOUAhTpMwQXR0Ivwc2bl47
         TCPhBXg4D0vhJXyGb+57A9tCdxXNvMS00hDsTJtXh82lXSjdeE3sjcE7y/zn03y6t3I7
         VgG/pCz6N816QHoeEIxWQcRCLjSmkgh+DlAwzvxhzVNteCuJbIWcax/40z1U+XIIM8jf
         zgkfA6LpR9gJ8zS9iBdsocbLTInr/Wu0vEcbgUne5yrapG42sq7/9wnZ9wnzyxPy+eTO
         1xOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508998; x=1798113798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LeuteeSf9AgPmNUOQxYxIU1fRrMe7bp8CdHUtbBfv4w=;
        b=K7h8Ghnhz6hP/TWtwTo25L9OaMsUuqxkLJ9w0xZrQRPjgne0SR3+P0sQ2FIku2gbmi
         cdlDYpn4TaZ8HRTucPlKe8bnmPn8O6YJpv/n3joFF99pxrFYSY0MJHwCX3winOwAxbNN
         xd28mf1KmgC0E+485jW/jmtqYheAxpZ5vl1uKTaaOVXLVw8DxNIMsEhNjPB9GBClVldq
         EDh4lfqmg3jR6xtUAQRmr5HldPGeo4FXV4n7AwB7YNmYgi53vdW7QGXLxU+rlRzeBnEb
         HQaugwTIF3RraCjwA7/z1Kab3iDNkGh73UIbr9lt2TBG0/y7DRpUddi4+1VWgJU1b1WP
         JSYA==
X-Forwarded-Encrypted: i=1; AL+hErHu1vHFGGLZ0pZHM3AsxVXCIYKIUMekXJi/cFTVwXs8ee7uDf444HI0g31bNwK8X4ckIbvRo2IuNQ==@kvack.org
X-Gm-Message-State: AB4q+uFAnyWMHvLYYRVkOEjImNAah0KdHi6RjGJwwaqxQ5BiYkmNlmXJ
	x5wfZcaET1Yd1t0lr1uZ6h5fMLx2M40E9o6atRX3pBDGgLvwCpwqeA5p
X-Gm-Gg: AZFdTZfU37r+elUg4TpM1NJjm+Z/2qNdpffMbLZRxl1t8a1+TlJK+dHqdJvr6U+I8th
	wFeFJgT9WlYQqb9Ee/tjQKZY21RGDffrIcZ5kShuKwYkF53JBBwyVxFknTgzeRWSCPEtoWO2Bmb
	ZutJn7ILNacf4QKWXisUPAywVNbSsJd8By3V2Zg1cHe0B4PBM/ntSGxjFle+Xz40KqkRBNClYA/
	Ak1S36yDvnonSHcEB06W/DBWq18arZfrkWGIwGhWXZQxkSaAfk91bzxO7iunigP3ZtREwLT2G8a
	kFxjMdtFy3i/5LQmQmfIu32ax2g+aHMc9iinow4tCfKxkq3QUC1anzktCp+MZWE2rydvoNvpyDi
	yA7+Fi2Gv6z5Mwo1UGhJ2krBREi220pjJmbg/Gzyd/SVUs2+8yfP28lnrZc/Chev83/7d+Y2zSW
	mMnraq0HdOku/YKYP5aBVIeWtz6XXLR/lP++yc07zDp2kSCn4GBXf85HGHwO+v+9jiH/6bd2z0z
	31i8StoxvoFgvFzztPnwexC71xwhEi75eD9YmR8R3lqviMQE7zA9lmN9iZKPSlOXNhrgZL29+fJ
	HjNJODs3FCwnVIe2KFU0pgCY+WJggzeXkwZ/A+WWKUIJpoteHons6eUy2WSdE2SzcFbgqWVkqQS
	ra28otAi+J7wHIncndPtNgrrCG483bw==
X-Received: by 2002:a17:90b:1843:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b96fbfe5f7mr2309356a91.2.1797508997834;
        Thu, 17 Dec 2026 04:03:17 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm15400537a91.0.2026.12.17.04.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:03:15 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Zicheng Wang <wangzicheng@honor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 2/4] mm/mglru: walk page tables under per-VMA locks
Date: Thu, 17 Dec 2026 20:02:19 +0800
Message-Id: <20261217120221.4124777-3-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9DFCC2000F
X-Stat-Signature: gkcsehbwc3ewrng4kmhjrairj3apd1iq
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797508999-874244
X-HE-Meta: U2FsdGVkX1+v2ryOTJQ1r9efJdnZDUVbrFYJlO6mRxe+N3jeA1hXOI28YOBz0pL10ViuvlW/3ngS69Jd2Ba7BQv/RcZ3Q5pvZt4CKxw/XorTVvi3+y/S/3kc70emOVV1kJp5H04wSBvT5/z0QW1C491M3CCqCHUdHKtNH13dXA/WOBIwbr/vjLurgeLpyN1hc2ILLZH/wUfBk4zpXf/AcI9q/VgKih5WVLcuIVEbzXP4r4Mg9Gqkpm9cpzOc4pzdgUMi1vA4z/wlkBnSZp2oWk8v27ftGcCkTJE1pMpGxwLSuQJOGrwf5ZYEohoJQlavpVYlSqmjt6GIjsUyvMlkpcIBVknlJCvB96zvwtKHVMhTaqH1iV1ki60FT3qy/hnCqOrHxf1poiOyxDHcmO1FW8gS4O9M5kUrPwMulwaKxnzFrsvePP7UoVza9srMdYBU7O4GcrSMa6yPzYLkJqyf0N/1Nv/Ii9E6z3ONZakdQAJrW97tHgPsDMV1WTmNdYwtmtfNSddANP+dlfF6xl4Wrc7RdJsRAFCBhJlUkM7oZNijQUjpBgZsjQF/EUPPRUOXhEJJP0pSWuuHubbgavG9V2lHX45RakDXAAEY7aOJT4nMKAS7qlnuMVYIWLg5Acy9BX4hrqL7ZXeZxRbFrjcuVWOz7wtUUwPCApdUpeKF4oTy2tud0ZJh9UB23O9zFeG2LDAWFKP6X2H0BR7uz+BbKWKWTlZH0U7jPECe+2+E/lnF0wfoYj0Zhd4Mvi7WLrhpBOwoMVVE0WjYz0V6Qnqlkl6ISZ8LnVklLfT7cxIwqwhjO8Z5hNZIBw9xvr/26xLv24nwGOiRSCwafPb6xbjaSDYetWAs82hSr7hsmTsgydd8cz2QbHXcCtNxlmvRbj+Y+asFozmGQcZjlPKWJpZclkUYvovltM4HwEU9cZvQgKXw/u20q/2Z49QA/IWxFbv8Rq+qoA4fXTg0ebB1DO9
 V//bMrAS
 +6B1OtSrrtZ+TvJktkwlFDR6jqUTctY9A+74DgIYPG6ROS1pIeT8luGOgBgujJQouJa8J/Q/8LFZJI9v3d0RYmnvL9Bi4S3AzqdhLo1auEH53ZfMg46M5m7sR4SS15aKeg/47WscpbqqXtBJ4mZRN8XXJAXlpSnzb+6CUEc48uf/1HcDEtVH/1z3fHQ2RxgL7dygbTTMkFT8X8yokildx6Lhxdb7eSFqoHaiCNOEPuvqMkgNPhui93nDSowl8ZVGPBt1wZ647M4y7kJqjUR6zZtjTsv6mu4flBJ7f38sbGfTTUdBiy/62rpMMaiL+jWSouEjROpCfWlTNFZv8/AGPx4AnCdhbjUTTHCjFAriW4nP0KCaMMPdWqxDz5U6DVaJMT9b8SV00JwofjDYHuyan/Iwu4z0Bq199JoJR9Ts0STNK/3VXfeP4kZ93yhdlFDdY+X29sAoWT5JjV/Nqqa6G52LNaWxdhUP74HkNmSYhGmVGij/PasOCwJEpQ8wF4Dou6nm7s7YxgHYxNuxmSjiP2iBClRTmdnUqSI/0SbXWe0WskJw4lnDTepG/tesBgh0y3EE41QonVjNkNDvoBIi1fD8ACJWdhaemRK2X+GH6946zK+hVEKB3l8N42YXqhCBjNsnTvod62rPyCWD1Yfc8eUWL/xWRH6ag0ECcavLgwIIbELG+dJq000irJM9awwS69cbx3vc8Xk0HtgFhceNyJmvrR3Eud4kHpqmDT0Z9tsut/5zJePPO0lws4w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chuanhua Han <hanchuanhua@xiaomi.com>

Since commit bd74fdaea146 ("mm: multi-gen LRU: support page table
walks"), the aging path of MGLRU walks the page tables of each mm on
the mm list with mmap_lock held for read. walk_mm() takes the lock
with mmap_read_trylock() and keeps it until the walk finishes, or
until a PUD boundary where it needs to reschedule or the batch is
full. This causes two problems:

 - A writer such as mmap(), munmap() or mprotect() that arrives during
   a walk waits until the walk drops the lock, and page faults that
   fall back to mmap_lock queue behind that writer.

 - When the trylock fails because a writer holds or waits for the lock,
   the whole mm is skipped for this walk, even if only one VMA is being
   modified.

On Android, this makes the foreground app drop frames: its main or
render thread waits for an aging walk of the same mm in kswapd, either
for the write lock in mmap(), or for the read lock behind such a
writer. On a Pixel 6 running a daily-use script, these threads waited
9-30 ms for the walk in frames that missed their deadline. In a
microbenchmark on x86_64, mprotect() on one VMA waits 15.3 ms on
average for an aging walk that also covers two 512 MB VMAs. With this
change, the walk takes no mmap_lock, and mprotect() takes 0.13 ms on
average.

Walk the page tables under per-VMA read locks instead:

 - walk_mm_per_vma() read-locks the next VMA with trylock_next_vma(),
   checks it with should_skip_vma(), and walks it with
   walk_page_range_vma(). trylock_next_vma() only tries the lock, and
   the walk never falls back to mmap_lock: a VMA that cannot be locked
   is skipped, and the rest of the mm is still walked. If the VMA tree
   changes under the lookup, trylock_next_vma() returns -EAGAIN, and the
   walk looks the range up again.

 - Within a page table, the walk hands the VMA lock off to the next
   walkable VMA in the same table, instead of walking down from the
   PGD for each small VMA, as get_next_vma() did under mmap_lock.

 - No lock is held between two rounds, which is where batches are
   flushed and cond_resched() is called. walk_pmd_range_locked() ages
   the PMD entries recorded in a bitmap using the VMA they were found
   in. A handoff in the last PTE table of the range may release that
   VMA, so the bitmap is flushed before walking that table.

 - The walk pins mm_users with mmget_not_zero() only while it looks up
   the first VMA of a round. Commit d14514c66cb9 ("mm/vmscan: prevent
   MGLRU reclaim from pinning address space") had replaced the pin with
   mmgrab(), which does not keep the maple tree nodes that exit_mmap()
   frees without RCU. exit_mmap() write-locks every VMA before it frees
   the tree, so a locked VMA keeps the tree, and the walk then drops the
   pin with mmput_async(). A walker preempted within a round therefore
   does not hold off exit_mmap() of a killed process.

walk_pmd_range() and walk_pud_range() compute the table pointer once,
and keep using it after get_next_vma() moves on to the next VMA in
the same table. free_pgtables() frees a table only when no remaining
VMA maps any part of it, so the table stays valid as long as the walk
holds the lock of a VMA inside it. If the walk released the current
VMA before locking the next one, munmap() could free the table in
between:

  CPU 0 (aging)                     CPU 1
  walk_pmd_range()
    holds A, pmd points into T
    get_next_vma()
      unlock A
                                    munmap() of all VMAs in T
                                      free_pgtables() frees T
                                    mmap(MAP_FIXED) of C
                                      maps C in a new table T'
      lock C
    goto restart
    pmdp_get_lockless(pmd + i)
      use-after-free of T

So the handoff follows two rules:

 - walk_trylock_next_vma() locks the next VMA before it releases the
   current one, so no VMA in the table is unlocked in between.

 - get_next_vma() looks for the next VMA only up to the end of the
   current table, so the VMA locked still maps part of the table.

With both, munmap() waits for the walk, and then keeps the table:

  CPU 0 (aging)                     CPU 1
  walk_pmd_range()
    holds A, pmd points into T
                                    munmap(A)
                                      vma_start_write(A) waits
    get_next_vma()
      lock B, which is in T
      unlock A
                                      free_pgtables(): T is kept,
                                      B still maps part of it
    goto restart
    pmdp_get_lockless(pmd + i)

If B is unmapped as well, the writer waits for B until the walk is
done with T.

The same applies to the PUD table in walk_pud_range(), where the
handoff is bounded by the P4D entry. A VMA within the current table
also lies within every table above it, so those stay valid too. The
walk does not hold rcu_read_lock() while it uses these pointers, so
freeing page tables after an RCU grace period would not cover it.

PTE tables are different: retract_page_tables(), since
commit 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap
or vma lock"), and MADV_DONTNEED with CONFIG_PT_RECLAIM, since
commit 6375e95f381e ("mm: pgtable: reclaim empty PTE page in
madvise(MADV_DONTNEED)"), can free them without any VMA write lock,
after an RCU grace period. So at the PTE level the walk drops the PTE
lock, hands the VMA lock off, and maps the table again. As for any PTE
table walk, pte_offset_map_rw_nolock() maps it under RCU, and
walk_pte_range() rechecks the PMD entry with pmd_same() once it holds
the PTE lock.

This trades one mmap_lock acquisition per round for one VMA lock per
VMA walked, so a writer waits at most for the walk of the VMA it
modifies, not of the whole mm. The extra locking shows only where the
walk does little but move from one VMA to the next, a worst case built
for this. On x86_64, with 512 one-page VMAs, one per PTE table, it
costs about 60 ns per VMA boundary at the PMD level, and 65 ns at the
PUD level. A VMA must also be locked before should_skip_vma() can
check it, which costs about 17 ns per VMA skipped by its flags, such
as a PROT_NONE guard region. With the next patch, aging one 512 MB
VMA, 512 x 2 MB VMAs or 5000 app-like VMAs takes as long as before,
within run-to-run variation. At the PTE level, this patch also drops
and retakes the PTE lock at each handoff, which the next patch avoids.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 include/linux/mmzone.h |   3 +
 mm/vmscan.c            | 251 +++++++++++++++++++++++++++++++++--------
 2 files changed, 210 insertions(+), 44 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index d65c75f46562..3f79906ae48c 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -559,6 +559,7 @@ enum lruvec_flags {
 
 struct lruvec;
 struct page_vma_mapped_walk;
+struct vm_area_struct;
 
 #ifdef CONFIG_LRU_GEN
 
@@ -669,6 +670,8 @@ struct lru_gen_mm_walk {
 	int batched;
 	int swappiness;
 	bool force_scan;
+	/* the VMA read-locked by the walk, which may change mid-walk */
+	struct vm_area_struct *locked_vma;
 };
 
 /*
diff --git a/mm/vmscan.c b/mm/vmscan.c
index fbd087f664e6..11781fb1eb6d 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3717,41 +3717,137 @@ static bool should_skip_vma(struct vm_area_struct *vma,
 	return !mapping->a_ops->read_folio;
 }
 
-static int test_walk_skip_vma(unsigned long start, unsigned long end,
-			      struct mm_walk *args)
-{
-	return should_skip_vma(args->vma, args->private);
+/*
+ * Lock the first walkable VMA in [@addr, @limit) (0: no limit), or return NULL.
+ *
+ * Each VMA locked takes over walk->locked_vma, locked before the previous one
+ * is released. With @limit set, it lies in the page table bounded by @limit,
+ * so the table stays pinned. On return walk->locked_vma may be a skipped VMA.
+ *
+ * VMAs which cannot be locked are skipped. The lookup is repeated if the
+ * address space changed under it.
+ *
+ * exit_mmap() frees the nodes of the VMA tree without RCU, but only after it
+ * write-locks every VMA. So a locked VMA keeps the tree, and with no VMA locked
+ * yet, mm_users is pinned until one is.
+ *
+ * Context: no page table lock held, outside any RCU read side critical section.
+ */
+static struct vm_area_struct *walk_trylock_next_vma(struct mm_struct *mm,
+						    struct lru_gen_mm_walk *walk,
+						    unsigned long addr,
+						    unsigned long limit)
+{
+	unsigned long end = limit ? limit : ULONG_MAX;
+	bool pinned = !walk->locked_vma;
+	struct vm_area_struct *vma = NULL;
+	struct vma_rcu_iter rvmi;
+	struct vma_iterator vmi;
+
+	/* all users are gone */
+	if (pinned && !mmget_not_zero(mm))
+		return NULL;
+
+	rcu_read_lock();
+	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
+	while (addr < end) {
+		vma = trylock_next_vma(&rvmi, addr);
+		if (IS_ERR(vma)) {
+			if (PTR_ERR(vma) == -EAGAIN) {
+				/*
+				 * The tree changed under the lookup: look again.
+				 * This repeats only while VMAs in the range keep
+				 * changing. RCU only covers the lookup, so let it
+				 * go between tries, and start again from the root,
+				 * as the maple state may point to freed nodes.
+				 */
+				rcu_read_unlock();
+				rcu_read_lock();
+				vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
+			} else {
+				/* skip a VMA which cannot be locked */
+				addr = vma_rcu_iter_last_end(&rvmi);
+			}
+			vma = NULL;
+			continue;
+		}
+
+		if (!vma)
+			break;
+
+		if (vma->vm_start >= end) {
+			vma_end_read(vma);
+			vma = NULL;
+			break;
+		}
+
+		if (walk->locked_vma)
+			vma_end_read(walk->locked_vma);
+		walk->locked_vma = vma;
+
+		/* might be the last user: don't run exit_mmap() in reclaim */
+		if (pinned) {
+			mmput_async(mm);
+			pinned = false;
+		}
+
+		if (!should_skip_vma(vma, walk))
+			break;
+
+		addr = vma->vm_end;
+		vma = NULL;
+	}
+	rcu_read_unlock();
+
+	if (pinned)
+		mmput_async(mm);
+
+	return vma;
 }
 
 /*
- * Some userspace memory allocators map many single-page VMAs. Instead of
- * returning back to the PGD table for each of such VMAs, finish an entire PMD
- * table to reduce zigzags and improve cache performance.
+ * Hand the VMA lock off to the next walkable VMA in the page table containing
+ * *vm_start, bounded by @mask, without walking down from the PGD again.
+ *
+ * Upper level tables stay valid: they are freed only once no VMA maps them, and
+ * the VMA held lies within them. retract_page_tables() may free PTE tables
+ * without any VMA lock, so walk_pte_range() revalidates the PMD entry.
+ *
+ * Return true with walk->locked_vma and args->vma set to the next VMA and
+ * *vm_start, *vm_end set to its range here. Otherwise return false, with them
+ * set to the VMA still held.
  */
-static bool get_next_vma(unsigned long mask, unsigned long size, struct mm_walk *args,
-			 unsigned long *vm_start, unsigned long *vm_end)
+static bool get_next_vma(unsigned long mask, unsigned long size,
+			 struct mm_walk *args, unsigned long *vm_start,
+			 unsigned long *vm_end)
 {
+	struct lru_gen_mm_walk *walk = args->private;
+	struct vm_area_struct *next = walk->locked_vma;
 	unsigned long start = round_up(*vm_end, size);
-	unsigned long end = (start | ~mask) + 1;
-	VMA_ITERATOR(vmi, args->mm, start);
+	unsigned long end = (*vm_start | ~mask) + 1;
 
 	VM_WARN_ON_ONCE(mask & size);
-	VM_WARN_ON_ONCE((start & mask) != (*vm_start & mask));
+	VM_WARN_ON_ONCE(!next || next != args->vma);
 
-	for_each_vma(vmi, args->vma) {
-		if (end && end <= args->vma->vm_start)
-			return false;
-
-		if (should_skip_vma(args->vma, args->private))
-			continue;
+	/* this page table is already fully covered */
+	if (end && start >= end)
+		return false;
 
-		*vm_start = max(start, args->vma->vm_start);
-		*vm_end = min(end - 1, args->vma->vm_end - 1) + 1;
+	VM_WARN_ON_ONCE((start & mask) != (*vm_start & mask));
 
-		return true;
+	/* keep walking a VMA left locked below, unless it was skipped */
+	if (next->vm_end <= start || should_skip_vma(next, walk)) {
+		next = walk_trylock_next_vma(args->mm, walk,
+					     max(start, next->vm_end), end);
+		args->vma = walk->locked_vma;
+		if (!next)
+			return false;
 	}
 
-	return false;
+	*vm_start = max(start, next->vm_start);
+	*vm_end = min(end - 1, next->vm_end - 1) + 1;
+
+	return true;
 }
 
 static unsigned long get_pte_pfn(pte_t pte, struct vm_area_struct *vma, unsigned long addr,
@@ -3872,6 +3968,7 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	unsigned int nr;
 	pmd_t pmdval;
 
+remap:
 	pte = pte_offset_map_rw_nolock(args->mm, pmd, start & PMD_MASK, &pmdval, &ptl);
 	if (!pte)
 		return false;
@@ -3887,7 +3984,6 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	}
 
 	lazy_mmu_mode_enable();
-restart:
 	for (i = pte_index(start), addr = start; addr != end; i += nr, addr += nr * PAGE_SIZE) {
 		unsigned long pfn;
 		struct folio *folio;
@@ -3935,12 +4031,17 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
 	last = NULL;
 
-	if (i < PTRS_PER_PTE && get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
-		goto restart;
-
 	lazy_mmu_mode_disable();
 	pte_unmap_unlock(pte, ptl);
 
+	/*
+	 * Hand the VMA lock off to the next VMA in this PTE table. The table
+	 * may be retracted while the PTE lock is not held: map it again.
+	 */
+	if (i < PTRS_PER_PTE &&
+	    get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
+		goto remap;
+
 	return suitable_to_scan(total, young);
 }
 
@@ -4052,7 +4153,7 @@ static void walk_pmd_range(pud_t *pud, unsigned long start, unsigned long end,
 	 */
 	pmd = pmd_offset(pud, start & PUD_MASK);
 restart:
-	/* walk_pte_range() may call get_next_vma() */
+	/* walk_pte_range() may hand args->vma off to a later VMA */
 	vma = args->vma;
 	for (i = pmd_index(start), addr = start; addr != end; i++, addr = next) {
 		pmd_t val = pmdp_get_lockless(pmd + i);
@@ -4088,6 +4189,13 @@ static void walk_pmd_range(pud_t *pud, unsigned long start, unsigned long end,
 
 		walk->mm_stats[MM_NONLEAF_FOUND]++;
 
+		/*
+		 * walk_pte_range() may release @vma on its last entry: flush
+		 * the PMD batch, which uses @vma, first.
+		 */
+		if (next == end)
+			walk_pmd_range_locked(pud, -1, vma, args, bitmap, &first);
+
 		if (!walk_pte_range(pmd + i, addr, next, args))
 			continue;
 
@@ -4097,6 +4205,10 @@ static void walk_pmd_range(pud_t *pud, unsigned long start, unsigned long end,
 		update_bloom_filter(mm_state, walk->seq + 1, pmd + i);
 	}
 
+	/*
+	 * Flush the rest. If the last walk_pte_range() handed @vma off, the
+	 * batch was flushed before it, so @vma is not used.
+	 */
 	walk_pmd_range_locked(pud, -1, vma, args, bitmap, &first);
 
 	if (i < PTRS_PER_PMD && get_next_vma(PUD_MASK, PMD_SIZE, args, &start, &end))
@@ -4145,39 +4257,90 @@ static int walk_pud_range(p4d_t *p4d, unsigned long start, unsigned long end,
 	return -EAGAIN;
 }
 
-static void walk_mm(struct mm_struct *mm, struct lru_gen_mm_walk *walk)
+static const struct mm_walk_ops vma_walk_ops = {
+	.p4d_entry = walk_pud_range,
+	.walk_lock = PGWALK_VMA_RDLOCK_VERIFY,
+};
+
+static void walk_unlock_vma(struct lru_gen_mm_walk *walk)
+{
+	if (walk->locked_vma) {
+		vma_end_read(walk->locked_vma);
+		walk->locked_vma = NULL;
+	}
+}
+
+/*
+ * Walk @mm under per-VMA locks. Each round starts from one locked VMA and may
+ * hand the lock off to later VMAs sharing a page table with it. VMAs that
+ * cannot be locked are skipped. No lock is held between rounds, which is where
+ * cond_resched() and batch flushes happen.
+ *
+ * mm_users is pinned only until the first VMA of a round is locked, see
+ * walk_trylock_next_vma(), so a walker preempted in a round does not hold off
+ * exit_mmap(), which frees the pages before it write-locks the VMAs.
+ */
+static void walk_mm_per_vma(struct mm_struct *mm, struct lru_gen_mm_walk *walk)
 {
-	static const struct mm_walk_ops mm_walk_ops = {
-		.test_walk = test_walk_skip_vma,
-		.p4d_entry = walk_pud_range,
-		.walk_lock = PGWALK_RDLOCK,
-	};
-	int err;
 	struct lruvec *lruvec = walk->lruvec;
+	unsigned long addr = walk->next_addr;
+	struct vm_area_struct *vma;
 
-	walk->next_addr = FIRST_USER_ADDRESS;
+	VM_WARN_ON_ONCE(walk->locked_vma);
 
-	do {
-		DEFINE_MAX_SEQ(lruvec);
+	while (addr < ULONG_MAX) {
+		unsigned long start;
+		int err;
 
-		err = -EBUSY;
+		DEFINE_MAX_SEQ(lruvec);
 
 		/* another thread might have called inc_max_seq() */
 		if (walk->seq != max_seq)
 			break;
 
-		/* the caller might be holding the lock for write */
-		if (mmap_read_trylock(mm)) {
-			err = walk_page_range(mm, walk->next_addr, ULONG_MAX, &mm_walk_ops, walk);
-
-			mmap_read_unlock(mm);
+		vma = walk_trylock_next_vma(mm, walk, addr, 0);
+		if (!vma) {
+			/* the lock may have been handed off to a skipped VMA */
+			walk_unlock_vma(walk);
+			break;
 		}
 
+		start = max(addr, vma->vm_start);
+		walk->next_addr = start;
+
+		err = walk_page_range_vma(vma, start, vma->vm_end,
+					  &vma_walk_ops, walk);
+
+		/*
+		 * Resume where a round cut short stopped, else past the last VMA
+		 * walked, to which the lock may have been handed off.
+		 */
+		if (err == -EAGAIN && walk->next_addr > start)
+			addr = walk->next_addr;
+		else
+			addr = walk->locked_vma->vm_end;
+
+		/* a writer waiting for this lock holds mmap_lock for write */
+		walk_unlock_vma(walk);
+
+		/* flush after each page table walk */
 		if (walk->batched)
 			reset_batch_size(walk);
 
 		cond_resched();
-	} while (err == -EAGAIN);
+	}
+}
+
+static void walk_mm(struct mm_struct *mm, struct lru_gen_mm_walk *walk)
+{
+	DEFINE_MAX_SEQ(walk->lruvec);
+
+	if (walk->seq != max_seq)
+		return;
+
+	walk->next_addr = FIRST_USER_ADDRESS;
+
+	walk_mm_per_vma(mm, walk);
 }
 
 static struct lru_gen_mm_walk *set_mm_walk(struct pglist_data *pgdat, bool force_alloc)
-- 
2.34.1


