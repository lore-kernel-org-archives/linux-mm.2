Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33A06606A331
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EESMObW4
Received: by kanga.kvack.org (Postfix)
	id 4AE6C6B05B1; Thu, 17 Dec 2026 07:03:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45E166B05B2; Thu, 17 Dec 2026 07:03:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3002C6B05B3; Thu, 17 Dec 2026 07:03:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 01FAD6B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:03:02 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6B918402D4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:03:02 +0000 (UTC)
X-FDA: 85553339004.04.7D44839
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8BF7A4000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:03:00 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EESMObW4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797508980;
	b=Jwp5Yy2fnhYMHt+u7Fvt4vjO0i4cKwf8BPdxfwi976UNHz34ANkehqWXtqytmkk4J9/D5p
	vlNQ6WFWFIEaDV4OWjuFpncGNrSDaE4yaPAp2w+1KC+3JFV70lcE29sU6dzxRlH29xkSSh
	h7GnBnuLWnEyHKl+4v2JiKNnwiJexT8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797508980;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=bK4Ma2fk195GSQG9jyuoTd4EwFc6vDkUXy4OeSSi8vU=;
	b=poWYlympSimTgQPqBRzgoqrW/Z4fEW3Zbnvpp1UGJm3+a4Xc0LZKpdVRQC9dN+VxpNcidR
	fmEl39pgkn8Pl0OuMQd5u2/9DYTlwAzBMg/7ZwTMsSNLx5oEXrP7H1wTmRXmuJPhdCjMnd
	tQQuuOnQlu40lpt4Uk/K2hGogrqh2Pc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EESMObW4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so147605a91.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508979; x=1798113779; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bK4Ma2fk195GSQG9jyuoTd4EwFc6vDkUXy4OeSSi8vU=;
        b=EESMObW4TMy97Z7cmqL5EkevTK1O4Mm5wKVmyTLsa9EeGTIPqKb0Azb8zeAGKEw9/C
         ExrZ9aa8WGxlupYi0cHZkKFpyPo1l43Cj3va7QD89Y7J30DB1dz4/c09cuSBzHpWGkAj
         mff0EtzY639M9ptoNufCu7/eML+3wr2GR/K9ijknVWHLb7OTGrE4ewrw0jjYJi7VDd5j
         b+obzRyu2hdGWShFpU91+ycd6rYC0RtGl3HtK0AQXIvpS4LqUI3e7LSp7/qUQZoclPiv
         EawKU6DO+h2tOyet5KApkCj0tr3Ej0lJK2mt35B10USuwltVgiBmQiK5OvEnr+NJ2Si7
         ac8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508979; x=1798113779;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bK4Ma2fk195GSQG9jyuoTd4EwFc6vDkUXy4OeSSi8vU=;
        b=oOaw3eIpaWjufVGC8aJIPjI9I051H7FwkcHsvrtB5dIguSZySEZpCSjIWHNvNeu9P7
         MGOCqN0+Adbbvcu1dixtBmJR4etyQMqOe8dglvhXiBBQZ0zemx9Ufahhr+WK7/cS3ZtC
         BMASnEGzLMl/SdAwoCsDZ24+M8cPWm+K7fHcQTT34pFB5UrnCOuiXB77kMr0KiIcxvNJ
         6qoApbUXU8zKB0RFX+Wv9EAIu+5tF4Nadf80+wSAAg5+F6ONKauzDHjLe/qSm5BRsAU9
         tjxElu/mLZxOdt5uFBWWEcW81Lo0Ox/pEkKVMlMd0GGblE3LhoeRY7VQhH4MvBny3Ivi
         08Ww==
X-Forwarded-Encrypted: i=1; AL+hErGuQ8EaJEwfNYiU+/Uu8srMJNCQVY3mdFWw8YDSfxkZZtji+AqSQhxigKPbx7ALvi1EOBlLejpoAA==@kvack.org
X-Gm-Message-State: AB4q+uGODyeHdS5uqGs1pC0Poo6Ozq97gURbJeSKknTC3gQu7sgM84Yi
	JNfGdn5uLrtpagSLFsP0Aie1dMLyr0n66RXaV48iX1TIR32tOX0yeuMn
X-Gm-Gg: AZFdTZf1g8toC0WrCmCIRwV3L/J8X4oxC6LKLPVgquySkA7GxqdNbaBSLXVjY3DtTbG
	rxAtOipxR9DZO1Yv80znONmY5R7taUb/N3ZbuptUsPWSfMemUDZKR1P6NZHgnJUYRkagEN5OgKk
	B9I7qFT7yP1vsO2imtBoTiP2J0GQ7UZq38UzE1owNa0BAh/DblGfEVtWoKDZdPxp/MiUJeSGrdh
	nofotK40fQvMrmu+t5aQC5RCGlyE7rd55I+PxVt+cvOh5HW2DKF8fVuyiSgPuEwLkdM1MdEJAJB
	OD/oZGsJl7jb7BIez/OD5lj3C3bXkQOW4N+LCqrVmRat5rzXOqSYvf23/o/b0S11aoyPvjJrJTQ
	1OSPp4nRtmFffxAXanpUIqTihtSX6XO63CH0dS4Pi6KJCJFJyl/BMbZYTIPFnjxWIqkyouPZ1aF
	DIlXGuvV1SY3vThuhRLtmbypXXfQNW3HsGBHYIAaV1Z/aaOwSz2xT+ItczeJZIwBarpKG99xfxJ
	E7Ka1ZRqkvSNbpaGi7SAjKy9VO3mtXG3BStTZhgo2FhQHA8NmnFZdDXK5M2hbP546pFkH5horLK
	nnB5TqweguyUCDm5wY86c0bGgHTywYnQR/HoLUW8RoylNe6KkStP4CRWqTdZDMDBEFIcmM5Pi0p
	NGF3nhhyD
X-Received: by 2002:a17:90b:2d8e:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b96f5b7220mr2208028a91.2.1797508978806;
        Thu, 17 Dec 2026 04:02:58 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm15400537a91.0.2026.12.17.04.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:02:58 -0800 (PST)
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
Subject: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
Date: Thu, 17 Dec 2026 20:02:17 +0800
Message-Id: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: bgq3b55xa8zp4ukcu795nksrbfscqef9
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8BF7A4000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797508980-183901
X-HE-Meta: U2FsdGVkX18wqtRcwYi8fM29G6/3M643+e2yPTHJOUXLSn8tBQgz+FG7X3/YBbsE60xpF8DAgE7vwU9ARLUO0qnk0oSTLyc1rwkoQR3FQhcHEeGpf/Rw0jC+iZzP+XxwSW6XdcwVKFuopvl2tVM1Hr7F8Z0Zld89/61EeYBK79l6IlStGRYkruP5EXTYBB4VD2Zl/6ZqqG/JiDDvB02D6psKvgpLZanZEK32WWbHqgUIAWBcfxq5XCqb6wzzuA84d/ED/m89a1teU9fS0atHjt4WF3F13GwsW9urlcySozohDz+RGBPGL77kBW4Krn2vCnKJpUA9mBI4DmS9BVqRdNMIeupU6sHg5txI0Mltal21vCYzWq3Jql5FZu1y9U7LjHRu3qrUNByvEbx3N4c9ydHH2NEhqOsSdQH+zWjAIOdVRC/fmw87dJeBhtTKkbJ5IOwRekPZ14K1mE6KMj6Evozy/w2s7KrH69RUUJY2C2FlEDO+GsbyHvLikyV7ZG09DlnyoTySQQ8xGA+TslvKzp/xd5FQbS0S5z+8c+bwOA+P8PMXya6cMGdBrqb1GQEl7FtW0LfY39z1ar301AidJLYfn5A80pxiPWUONX4YC6HSJD4bYc1OXHl2C3eJQe7iGKwq74Atcc0n/zTk6LdHItN+uOMfP2761ihk0YwoWg56qxrXqKihWHmuQ4u6mxjhpEUxIACkNdqrpEmyAobFQEv5chqV+0R703N8VCHzyhtX7xFBh+MOWdmjRdcBxxOIk5uj9Y37b2EBxiwNE88sxmPMyZozIkx+EDWV6aet0iQXycGwLd7aB5SFiscSpw9OcGaCHh15f75Chfoco0SOpOa2SmV7/QTtDVtmFpJGGM1uXwJd6rOPRYY9dARgxnQ2WPvyYLMEUpJbl17MrDshtkAGXF91nvzKKvrfQPH0ArdRHmuMt5L7ij51EgxotuKj0yT8Pl7cw4SC/fMGVb/
 mi0wcze6
 NVf4tHW+yBIBiDETLV7n1urxdefzMMw52MldmhJ4h+Mk5Ig7R6ROwgHSN/2kZY0QEFrIjACxcTVNU+20ZMWfYbWyGeBZEG8djf6kt2zmloh+WItEZokKI5b84ZolcTOZ8wyCntO2q9JBzoplUBlf8f25H2IrAMCYXC09iV0qfv7vNzYDpf6uMZWA4fBMIx78Uf5SbYv6WQgDwInCn9Y5SNh+x2rIahgiZzMf8oJ8xi/MHjiOJ6wZoLDzsPHhCIYy8LFlprYkyoNBLEfaubc6B2c3Y3/Z1C0hCo1eO76V9+oBrnAnhy+UoeokxcPE6hQylArJkfNaMqzOaNhTez9wqWuzi7tBh+NfE+3yo+KEd7MWyyoNIFzbqc52cbXSwuOs+EJaLo5JDz43AlSaC01wI2aMUERyRJGzB/Rt/x4pVTkv1TtL6StBwYSmbCNd4p2Ao0bg0WiH5U7H8GFrCx2szd8tFZC0vH1vEuz+pEBk1Z+f+5/TCSQjBAv0EotqHggLjC0DYtY80MYBB8KJnI6ehtAMN33+Hww/BK9U1xw8wzdDrb256/XaAs3Dk/HVSwrl3WHVlBF8NaelCRlRqylPT/a3cClR68UD0gbPGkJR5SKyaBqi+kqEsyuOtCYTmhEjuQbGaLbp/uUGVeS4hz1rYErTXVMn/3k4cUvzcs4cXB7Sqg1pV4aowI0OLWH9L7XM7b4dVqn8uk1wIev/zl7+TH2PAcs7nlXSjU7c4byP/8YvXDbv8sIn4M1TNp156RKJ8JpaSEzv4RDCT6rYrjHvX+6q+dLssLqVvpbxECiY+QJVM9VFWRCrkh3pJkbKAgmc+8U3QmSRimVJnPWlHuBP5pZA2CQNmuNYiCmZoSCSJiCDf7J7Fb2LbfnlYYt7bNrjtYZCpdshujdARqJQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chuanhua Han <hanchuanhua@xiaomi.com>

The MGLRU aging walk holds mmap_lock for read while it walks the page
tables of an mm. A writer to that mm, such as mmap() or mprotect(),
waits for the walk, and page faults that fall back to mmap_lock queue
behind the writer. When mmap_read_trylock() fails, the walk skips the
whole mm. The admin guide already warns that the page table walk "can
theoretically worsen lock contention (mmap_lock)".

This series walks the page tables under per-VMA read locks instead. A
writer then waits only while the walk holds the lock of the VMA it
modifies, and a VMA that cannot be locked is skipped on its own rather
than with the rest of the mm.

This version is based on Suren's "VMA locking API cleanup" [1], and
uses trylock_next_vma() from it, as suggested in the review of v1 [2].
It adds no VMA locking API of its own and only changes MGLRU.

On Android, these waits make the foreground app drop frames. kswapd
often ages the mm of the foreground app, because the walk visits only
the mms whose tasks have run since the last walk, and the app keeps
running and mapping memory while it scrolls. On a Pixel 6 in daily
use, the main and render threads of apps wait for the walk 6.6 times
an hour for 8 ms or more, up to 34 ms. With this series, they do not
wait for it for 8 ms or more at all.

Zicheng Wang reported the same stalls on their phones in the review
of v1 [3]: mmap(), munmap() and mprotect() in SurfaceFlinger and the
launcher waited 140-250 ms. In 3 dogfood traces with janky frames
over 500 ms, a direct reclaim task doing the aging walk held
mmap_lock for 140-250 ms, over 99% of it runnable but not running.
With this series, a preempted walk holds the lock of one VMA only, so
only a writer to that VMA waits for it.

How the walk works
==================

Before this series, walk_mm() holds mmap_lock from the start of a
round until a PUD boundary where need_resched() is true or the batch
is full, or until the end of the mm. Within a PTE, PMD or PUD table,
get_next_vma() moves to the next VMA without walking down from the
PGD again. A writer waits until the round ends.

With this series, each round read-locks the next VMA with
trylock_next_vma(), skips it if should_skip_vma() rules it out, and
walks it with walk_page_range_vma(). No lock is held between rounds.
Within a table, the walk hands the VMA lock off to the next VMA in the
same table: it locks the next one, then unlocks the current one:

  walk        |---- VMA A ----|---- VMA B ----|---- VMA C ----|
  A locked    [===============]
  B locked                 [===================]
  C locked                                  [==================]
  writer to C                                     ^ waits for C
  writer to A                         ^ no wait

Concurrent VMA changes
======================

The walk holds no mmap_lock, so the VMAs around the one it holds may
change at any time. This is what it sees and how it handles it:

 - A VMA being modified is write-locked, or has too many readers.
   trylock_next_vma() returns -EBUSY or -EOVERFLOW, and the walk skips
   the VMA, continuing from the end of its range in the VMA tree. It
   never waits for a VMA lock, so it cannot deadlock with a writer
   such as mprotect(), which takes the PTE lock after the VMA write
   lock (patch 3).

 - The tree changes during the lookup, for example by a split, merge
   or unmap, so a VMA might have been missed. trylock_next_vma()
   returns -EAGAIN, and the walk looks the range up again from the
   root, after letting go of RCU. Under the PTE lock, the walk instead
   stops handing off within that PTE table (patch 3).

 - The VMA found was detached or reused for another mm, as
   vm_area_cachep is SLAB_TYPESAFE_BY_RCU. vma_start_read() rejects it.

 - While the walk holds the read lock of a VMA, no one can change
   that VMA, so the walk can trust its range and flags. If the
   lookup in a page table returns a VMA that starts past the end of
   that table, the walk unlocks it, and comes back to it later.

 - munmap() frees a PMD or PUD table once no VMA maps it. The walk
   keeps using its pointers into the current table, so it locks the
   next VMA before it unlocks the current one, and looks for it only
   within the current table (patch 2).

 - PTE tables can be freed without any VMA lock, by
   retract_page_tables() and by MADV_DONTNEED with CONFIG_PT_RECLAIM.
   The walk maps them under RCU and rechecks the PMD entry under the
   PTE lock, as any PTE table walk does (patches 2 and 3).

 - exit_mmap() frees the VMA tree without waiting for RCU, but only
   after it write-locks every VMA. The walk pins mm_users only until it
   has locked the first VMA of a round, so a walk preempted in a round
   does not keep exit_mmap() from freeing the memory: at worst,
   free_pgtables() waits for the VMA lock after unmap_vmas() (patch 2).

Alternatives considered
=======================

 1. Turning off the page table walk, LRU_GEN_MM_WALK in
    /sys/kernel/mm/lru_gen/enabled. Aging then finds young PTEs only
    through the rmap, which commit bd74fdaea146 ("mm: multi-gen LRU:
    support page table walks") found more costly.

 2. Yielding mmap_lock when it is contended. A writer would still wait
    until the walk reaches its next check, the walk would compete with
    writers for mmap_lock again, and an mm whose trylock fails would
    still be skipped whole.

 3. Falling back to mmap_lock for a VMA that cannot be locked, as
    lock_next_vma() does. Aging does not need to scan every VMA in
    every walk, and it would make reclaim wait for writers again, which
    this series avoids.

 4. Disabling preemption while the walk holds mmap_lock, proposed in
    the discussion of v1 [3]. Even 1 ms without preemption is too
    long, as Barry noted there, and Lorenzo suggested the VMA lock
    instead.

Series layout
=============

 1.   Preparation, no functional change: should_skip_vma() takes the
      VMA and the walk, so that the new walk can call it directly.

 2.   Walk each mm under per-VMA locks instead of mmap_lock.

 3.   Keep the PTE lock across a handoff at the PTE level, instead of
      dropping and retaking it for each VMA in the table.

 4.   Update the MGLRU design doc and admin guide.

Questions for reviewers
=======================

 1. Skipping VMAs that cannot be locked. A VMA that is modified often
    may be skipped by several consecutive walks, while the base kernel
    skips the whole mm only when mmap_read_trylock() fails. The walk
    could retry the skipped VMAs once at its end. Is skipping
    acceptable for aging? The kernel build below shows no change in
    refaults.

 2. Patch 3 searches the VMA tree and tries to lock the next VMA while
    holding the PTE lock. On x86_64, it cuts the time to age 512
    one-page VMAs in one PTE table from 88 to 48 us, and to age 5000
    app-like VMAs by about 5%, compared with patches 1-2 alone. Its
    commit message lists the paths that can free a PTE table and why
    none of them can free it during the handoff. Is any path missing?

Testing
=======

Two machines, each comparing a kernel with and without this series,
built from the same config and booted alternately (ABBA):

 - Pixel 6 (Google Tensor, arm64, 39-bit VA, 8 CPUs, 8 GB of memory),
   Android 17, with an Android mainline kernel based on v7.2. Unless
   noted otherwise, the base kernel is plain v7.2. The patched kernel
   adds this series, patches 1-3 of Suren's series [1], and five mm
   commits already in mm-unstable that they need on v7.2. The walk
   functions are the same as in this posting.

 - x86_64: Intel Core i7-14700 (28 threads, 30 GB of memory, swap on
   NVMe), mm-unstable 13d1ec07c560 with Suren's series [1], 8 boots per
   kernel.

Unless noted otherwise, each boot is one sample: the median within the
boot, then the median over boots. Intervals are 95% bootstrap
confidence intervals.

 - mmap_lock waits in daily use (Pixel 6). Two scripted scenarios: 30
   apps launched and scrolled, with the camera every 5 apps and 2
   games; and 10 feed, video and shopping apps, each scrolled with fast
   flings for about 15 s, twice. Memory pressure comes from the apps
   themselves. 4 runs of each per kernel, 54 and 55 minutes in all,
   traced with the same bpftrace script on both kernels.

   A wait counts if the waiter was woken up when the aging walk
   released the lock. On the base kernel this is mmap_lock. With this
   series, it is a VMA lock, or mmap_lock behind a writer that waited
   for a VMA lock. Main and render threads are those of an app that
   drew a frame within 1 s:

     waits for the aging walk, per hour         base   patched
       >= 4 ms, all threads                    164.6       1.1
       >= 8 ms, all threads                     77.3       0
       >= 16 ms, all threads                    25.4       0
       >= 8 ms, main and render threads          6.6       0
     longest wait (ms)
       main and render threads                  34.4       1.5
       all threads                              43.0       7.6

   On the base kernel, in 18 traced runs of the first scenario (from
   v1), 6 frames, all during scrolling, were late mainly because the
   main or render thread of the foreground app waited for the walk,
   for at least half of the time by which the frame was late. The
   deadline is 16.6 ms from the start of the frame:

     thread  lock   wait   missed by   missed by      walk held
                    (ms)   (ms)        without wait   (ms)
     main    read   14.0   13.3        on time        14.8
     main    read   20.7   12.0        on time        32.6
     main    read   21.5   14.2        on time        34.3
     render  write  29.9   35.3        5.4 ms         36.5
     render  write   8.9   10.6        1.7 ms         26.9
     main    write  17.1   34.0        16.9 ms        33.9

   Each main thread that waited for the read lock queued behind a
   writer in the same process; the render threads waited in mmap().

 - Aging an app in the foreground (Pixel 6). Here both kernels have
   patches 1-3 of Suren's series and the five mm commits, so they
   differ only by this series. For each of 29 popular apps, not
   logged in: start it cold, keep it in the foreground for 10 s, then
   age its memcg 3 times through /sys/kernel/debug/lru_gen. Each app
   is run twice per boot, 4 boots per kernel. The apps have a median
   of 6,200 VMAs and 770 MB of RSS. CPU time per aging, geometric
   mean over the apps; the interval comes from resampling both boots
   and apps:

                          base    patched   patched / base
     1st aging (ms)       31.1      40.6    1.31 [1.18, 1.49]
     2nd aging (ms)       27.8      25.6    0.92 [0.87, 0.98]
     3rd aging (ms)       31.0      30.6    0.99 [0.95, 1.04]

   The 1st aging takes longer because the base kernel does less work.
   While the app is busy, mmap_read_trylock() fails 0.48 times per
   aging on the base kernel, and the walk skips that mm, so the
   patched kernel walks 1.57 times as many PTEs. Counting only the
   agings in which the base kernel did not fail, the 1st aging takes
   0.96 [0.90, 1.05] of the time.

   Then the apps are launched one after another, twice per boot,
   with no forced aging. No counter in /proc/vmstat or memory PSI
   differs by more than the variation between boots, and launch
   times are the same (0.98 [0.92, 1.04]).

 - Lock contention microbenchmark. Two adjacent 512 MB anonymous VMAs
   fill one PUD-aligned 1 GB range, and a separate 10 MB VMA, C, is
   mapped elsewhere. In each iteration, the benchmark reads every page,
   one thread ages the memcg, and 1 ms later another thread calls
   mprotect() on C. mprotect() takes mmap_lock for write, and then
   write-locks C. On the base kernel, it waits for the walk to drop
   mmap_lock, while the walk is still in the 512 MB VMAs. With this
   series, the walk takes no mmap_lock, and mprotect() waits only if
   the walk holds the lock of C. On x86_64, 4 x 100 iterations per
   boot:

                                     base   patched   change
     mprotect() avg (ms)           15.309     0.127   -99.2%
     mprotect() max (ms)           16.873     0.202   -98.8%
     mprotect() > 8 ms            100/100     0/100
     aging avg (ms)                18.375    18.834   +2.5% [-5.0, +3.8]

   On the Pixel 6, the longest mprotect() drops from 52.4 to 0.26 ms.

 - Kernel build under memory pressure (x86_64). Each run cross-compiles
   an arm64 vmlinux with -j28 in a memcg limited to 1536 MB, with one
   warm-up and 5 measured builds per boot at swappiness 35, 70, 105,
   140 and 175 in rotating order. All 80 measured builds succeeded,
   with no OOM kill and no CPU throttling. Each boot contributes the
   mean of its 5 builds; counters are per build:

                                  base   patched  change  95% CI
     real (s)                   139.56    138.45  -0.79%  [-0.98, +0.25]
     sys (s)                    422.98    424.72  +0.41%  [-0.43, +0.81]
     pswpin                    2283614   2276133  -0.33%  [-1.13, +1.28]
     workingset_refault_anon   2331672   2324333  -0.31%  [-1.14, +1.26]
     workingset_refault_file    348477    348710  +0.07%  [-1.76, +1.62]
     pgscan_anon              25154624  24963070  -0.76%  [-1.47, +0.29]
     memory PSI some (s)          9.90      9.92  +0.23%  [-0.80, +1.27]

   No regression: no counter in /proc/vmstat or memory.stat gets
   worse.

 - Freeing the memory of a killed process (x86_64). A process with
   2 GB of anonymous memory in 1024 VMAs and 8 threads runs in a memcg
   that another thread ages. It is killed with SIGKILL, or SIGKILL and
   process_mrelease() as lmkd does, 50-80 ms after aging starts, and
   the time until memory.current drops by 90% of its size is measured,
   40 kills per mode and boot. The aging thread is preempted after the
   kill (nice 19 or SCHED_IDLE, with a busy thread at nice 0 on its
   CPU), the case of commit d14514c66cb9 ("mm/vmscan: prevent MGLRU
   reclaim from pinning address space"):

     kill to 90% freed, p50 (ms)                 base   patched   change
     no aging                     SIGKILL       95.52     96.78    +1.3%
     aging thread at nice 19      SIGKILL       95.04     95.27    +0.2%
                                  + mrelease   106.46    106.91    +0.4%
     aging thread SCHED_IDLE      SIGKILL       95.21     95.17     0.0%
                                  + mrelease   106.12    105.38    -0.7%

   With no aging, or with the aging thread preempted as in that
   commit, freeing is not slower than on the base kernel: the
   difference is within 1.3%. The walk held the mm when the process
   exited in none of 3840 kills on x86_64, and in 1 of 720 on the
   Pixel 6.

 - Stability. On x86_64, a debug kernel with KASAN, lockdep,
   PROVE_RCU, DEBUG_VM and PAGE_TABLE_CHECK ran 3.5 hours of VMA
   churn with concurrent aging and reclaim under each preemption
   mode, the kill test, memcg OOM kills and the mm selftests. On the
   Pixel 6, a kernel with DEBUG_VM and PAGE_TABLE_CHECK ran the same
   churn and 900 kills. No warning came from this series, and no data
   was corrupted.

This series was developed with the help of an LLM coding assistant
(Claude Opus 5.5). I have reviewed all of it and take full
responsibility for it.

[1] https://lore.kernel.org/linux-mm/20261214022125.150073-1-surenb@google.com/
[2] https://lore.kernel.org/linux-mm/20261201131135.2914944-1-hanchuanhua@xiaomi.com/
[3] https://lore.kernel.org/linux-mm/20261204103856.71027-1-wangzicheng@honor.com/

Changes in v2:
- v1 patches 2-5 are now patches 1-4.
- Drop vma_start_read_rcu() (v1 patch 1), and use trylock_next_vma()
  from Suren's series [1] instead, both in the walk and in the handoff
  under the PTE lock, as suggested by Suren and Lorenzo:
  https://lore.kernel.org/linux-mm/aw_fpcuaRgHvMhpW@gremlin/
- Drop the flag checks under RCU before locking (v1 patch 2), which
  read the flags of an unlocked VMA. Patch 1 now only changes the
  arguments of should_skip_vma().
- Pin mm_users only until the first VMA of a round is locked, instead
  of for the whole walk of the mm, and drop the checks that stopped
  the walk once it held the last reference. This answers question 4
  of v1: the walk no longer delays exit_mmap(), the OOM reaper or
  process_mrelease().
- Under the PTE lock, drop the fallback that dropped the PTE lock to
  mmdrop() the mm of a VMA reused for another mm, as vma_start_read()
  now defers it. If the tree changed under the lookup, stop the
  handoff for this PTE table.
- Add the section on concurrent VMA changes. Lorenzo pointed out in
  the review of v1 that other VMAs can change during the walk:
  https://lore.kernel.org/linux-mm/axKhUdzhlqgs4DNY@gremlin/
- Rerun the tests of v1 on this version, on the Pixel 6 and on
  x86_64, and add tests of aging apps in the foreground, of a kernel
  build under memory pressure (question 1 of v1), and of freeing the
  memory of a killed process (question 4 of v1).
- Measure the cost per VMA boundary on x86_64 with turbo off, and
  give it in the commit messages of patches 2 and 3 instead of the
  cover letter.
- Link to v1: https://patch.msgid.link/20261201131135.2914944-1-hanchuanhua@xiaomi.com

Chuanhua Han (4):
  mm/mglru: make should_skip_vma() take the VMA and the walk
  mm/mglru: walk page tables under per-VMA locks
  mm/mglru: hand off VMA locks without dropping the PTE lock
  mm/mglru: update the docs for the per-VMA lock walk

 Documentation/admin-guide/mm/multigen_lru.rst |   2 +-
 Documentation/mm/multigen_lru.rst             |  22 +-
 include/linux/mmzone.h                        |   3 +
 mm/vmscan.c                                   | 314 ++++++++++++++++--
 4 files changed, 297 insertions(+), 44 deletions(-)


base-commit: 13d1ec07c560cdef6875b6c91d6bee45a0f958f6
prerequisite-patch-id: 8f5bd98545997283f65085ea13964022b669b40d
prerequisite-patch-id: 60ce8741455be97560b7c95a5e26ce4af6b1eda7
prerequisite-patch-id: 87d005bdb3188b9f5137d5e98eaf935c026824df
prerequisite-patch-id: b2903c7d71d2ea9f4c9542da6e594f999e1f76e6
--
2.34.1


