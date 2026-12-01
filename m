Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66B5C606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJo3faMD
Received: by kanga.kvack.org (Postfix)
	id 453296B00EF; Tue,  1 Dec 2026 08:12:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 403AE6B05B2; Tue,  1 Dec 2026 08:12:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 319D76B05B3; Tue,  1 Dec 2026 08:12:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8BF016B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:12:40 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7ED0A40E7B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:12:38 +0000 (UTC)
X-FDA: 85495453596.26.77FCC29
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf21.hostedemail.com (Postfix) with ESMTP id AC2431C0012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:12:36 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AJo3faMD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796130756;
	b=ZOeg9yIQD1YjsfJ0V7HU2hIbHXgSnzrFEbsjKm6j7F3cvc1ZPGkK/+BIpm+Bd/Fk/YpMOS
	RlE32/1JrQE4w01hMlASyQTmZ9Ph0k/P9dKgy0bGT+4zwDpyrt5qxxYdtZ1Oi7Da3eJi4L
	04xAUAHfYVMg0JdRGoL+5YZ86AMPjOE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796130756;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=J2yp0X1pujzo2Tf3ui83Lp1irJ6CQoaqvITejxDMpsg=;
	b=NblBYDp/GyQ0ZK1O3oq0G9Gh2Tsd9M2qlViNKxEYZGQD3kcqZwRB9ac5006+h4FlaOl2He
	4Ts+j50e8NpVO3hDuRXsXB4f3szrAbXf4fyhpz5L22L/fVJJ9R+83F95imtNGSIDYLoVso
	aT1l7CsafeICa2syBhECr+dEDhWSOFo=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AJo3faMD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2ed3df47bc7so14011065ad.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130755; x=1796735555; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J2yp0X1pujzo2Tf3ui83Lp1irJ6CQoaqvITejxDMpsg=;
        b=AJo3faMDSoYHOPCSKOlzc5BJ/R3xlgLXEEVcANXL45lOlZRksqeUTrs+ZmeZHLfLpd
         MgWfdwN911oqgeuk0LLAYOzmWe8do40MDEWIdQXlGFX5p6BCcv65o1NT7A9tucVpmQr6
         YVPVe5goKkWQ72ljcxrHhm1E2BchuJgNIP+lK5gLDTwEYCLG3qQZVbzVF6lmxgipWh24
         tGxtVS7yynes3eXtKjwjdnuSVxR/TYiZlc6KZevc0T7mxVWOBg4J008p8rWurHwX25oY
         cVgHCRNSoe88M4uJB7rASx+SOHcFz9Nj6UbPKkXlVuUZ4cVZGZANmfWWxR06OjRqWjav
         c44w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130755; x=1796735555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J2yp0X1pujzo2Tf3ui83Lp1irJ6CQoaqvITejxDMpsg=;
        b=lbxnPwO8vcVHDr+CqLHoIIZt7IZdkmKilkbDGossKk7/bSZB3JgXJseTpWlWtZXfyu
         PvABy3mESwKOGVR5iFXAAh+uAGw1XC06c2FaK6U26MXd25kXIU2OaXvcSWnbLkECbYPh
         2NdK93C+cBGhtMwg/tIM/lw3QsPRmkHxFpJXk5rWh48x+Z7Sqfp/X0JOcllH19hZVY6g
         7ZYkOTnp/H1uXpmNSnPIBu03acUrh2o+NjV8hZBefSlFXadvEGgLqAeB1HiYPgtMnpQm
         q0HJB7MVnbDkkOnmlj3Z/3w2TK8e2M0JabNWtL5cH267Lp+Eur3pZZ64acCAOWrWA1pC
         ZxHg==
X-Forwarded-Encrypted: i=1; AL+hErHafATaM2M9+QsIOLhCEAdm119B9IQRXGN7b46AI536XIHowU/nuNYBPFdtHi8Mpu/ChjoTbzx7qw==@kvack.org
X-Gm-Message-State: APuU4Z93aDlArD90UwIEZCy5S9pH+G2Ts9WqT7yJZnJgUFa25otCtUai
	lHDfr87KDAjAyeWTjwJ5YuFCweCTTjw2U8L59R9dkDnxMPj7eeY4TyKH
X-Gm-Gg: AZFdTZdCBv2mtK4HR55Yq05GD+hDbEFYtSqpY1bazezCzsLdT4wpnbiKQExN6v6dIv1
	OT9bqV1WCYcOeQ36N9/T4XCQjOQOFXiSGfxzMSYTDSEMfcY1Ma2Sjn4f7QwXs1/yQnMtr7fjCg1
	f5fEmHqw3sW2tpaByvgKuS+goqF5ZrqETyJjdMqHJKfMCBL8ccyxhRaA7DiH+nR4fVZtZT1boDy
	wxCTymxtIbonzsnwEXJ0lRHAhAiz2W5506EuwWeXOkNF/an/aIe8LLavatU0sXWVJbReeQ5w+2j
	jPSo5ADRx03vornqUcRB0SpZMAfbMmEjH8IEWw2qSdwTrchWNxJVz2E2JqZ7D/3BXHlYvzInV1U
	wy1D1OfWEij6apA2bpoJmo5GIbvoEoViAf/Mqm579GvVJtQgb872z36y6S9Jq+j2DA3ifakDGlM
	Bkg3Qbc4F0rUQ01RAoDiP/hE4FhRlsCJPzlieijcvKdoZ7ZcVpfv3mf3gOp8EXjVe8aUAjL6/Bq
	xNbZzA8b25Dm5SgfIODfmkzTKIgnznQ289IbZuofKtAA+qBk3FO30zt+jKY2+AA8XuF9Mwefffh
	am3OAQRfbQAS9MlVDMTBfh3deL5w8HpAVfY3OmmiMVXmZBw=
X-Received: by 2002:a17:902:d2cf:b0:2ef:da10:beaa with SMTP id d9443c01a7336-2f03ef6f937mr567044945ad.1.1796130754871;
        Tue, 01 Dec 2026 05:12:34 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.243])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm84313995ad.54.2026.12.01.05.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:34 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
X-Google-Original-From: Chuanhua Han <hanchuanhua@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	Michal Hocko <mhocko@kernel.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	linux-kernel@vger.kernel.org,
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
Date: Tue,  1 Dec 2026 21:11:30 +0800
Message-Id: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: AC2431C0012
X-Stat-Signature: z76613wkctcxwrkrza5f97zzn97f519j
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796130756-190817
X-HE-Meta: U2FsdGVkX1++PgGAar7nvXhiRgAQb/B3tLECAahg0M49DE8JM5MkXfn65tRcM++oHGeynzj+nG/nn5U3wz1KWl5q5rSnca77XsXGKcPkiuY0FqHClfk2nLkHOogiIyY4Efz+yCdmKz0Rtz+FzoLqpKbJUltzYUv9UVx084V1QVCq1L9dWcq/7xLQiEDGznFo0cI0lOLWt6uth6LOoh41+W/ErudsK/rXXJjqAiqcaIv1lWaiYDvFremLwrmcfT0zqNOMHYGiN7VME7ghtPat1hgUmplK0sdJOWhCwyElPZAT7c29Ofwj75Em2S3iabj8nLjmbe08OByeMSkpFOOqdZN0tiXd6YMnuyN6JtfX5Uc/n+5fx+3OE7fEcec7s34ChdyaKON+JtF097SJru4d9+VcOmx7RlrbvGrfdL5GSYmg9eRnDcIfKBJWtBKkzbG1KrkhT+sToj5mjXS8T/IJL34BP83MzQvM152gZYjKZLKR0Wk4UUuZevd/AYgD58YvZq2AwdsMnuSX2ByapGQycI2cNOLWn0Y+BfMBD/O3e2LdCZAwJneE3X5VL3S9Hso5DgaRPFuNiRSliWUT3eblvO+f0+B8Edr45wJjngBQI4rB9q/3eC+nNYB/GJgKjtfq6aDIE6dhG4lOEpAyEOoDHtkjtqhK94jG8ekyKfr9VV3v7qSkkqOo3rxVnzVmSajTQ+pW0rEzAJmE5OhZrfYxgacmJHp0XRInY+vfrypZHttx3g99Z95tE4OXpjJBlM1z9Kj1iJEpFlPBk/uN1GZsPRnbfuL5TpF9EobMzzBPEBN36JoLG9+KcOi+n/CZzPlg9dQyxztt5a8+1FO6JolKxdSr0H2Q5EFDkAZjeTcofLuJlFiy5+ZZtcgt6hSnm5WK8MeaLdnKuHNEWz2tRjqAroblG553E/MziJfE58DyOqjNfkWiaJJenEc+7ulpbWi0dDBT34O82Gfe1/Fk5Vr
 dn1g0Jeu
 XaBTHvpVW6PMe8x9b24oL+uvcSclgTP960v06BuHqaXk7AG7TjcaJAex/qwKKcvUyz/ryEQ6DEHZAOjA3HOKAHCKiaitPYwpGRI9PpHXUysNXJnVaL09m2MoKMYq/cxsC8WmpmSe1wdUI9kjzOnc8mjoC3c5/f1/IlMqB3cwBpNEbOTyQdvbhCI4DzwjTyt9hH2uJ9xpQUCfk2D5BLGzU58acOT2rpsIwS2OvN33gV31idUU2eKfzoVDebfPbBkHTf21/wTjYnNSiHuuuBtfjbD+hsuu/QifG9RJve+ViFKQn76T8DwIMTAa4NYWO2W/VRZTK7lCNqvbnfua/h9ng6oydV47RMLXEk+fSL43VSPOkM2IDBkm5v+BiA5AvBRYz/r1nJG0rVs+GF36SNlXJQ2PRrVQS7GgZG/J/S2NidtNQbzCrEfWUrnzM3rEdM780dVZ0dKF69CAFRPN3nulXyCw/CXkTDHdS3t2EWg6xaUkpdlbQiARIztfGcOpYJ98cdkYl1qhW8VOPbWns5Bi1oDFy7kBZT9Vd/x7xn4w7lrxkRYVE6EoSUCiQ23PGe795Y3CzSg0mZKReoU3QY4YRN6mUSR/iT2i1tfZ30RF1neELStK8MoFZWCsraIdbQ+ZN1EUk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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

On Android, these waits make the foreground app drop frames. kswapd
often ages the mm of the foreground app, because the walk visits only
the mms whose tasks have run since the last walk, and the app keeps
running and mapping memory while it scrolls. On a Pixel 6 running a
daily-use script, the main thread or render thread of the foreground
app waited 9-30 ms for the walk in frames that missed their deadline.
With this series, the walk takes no mmap_lock, and in a
microbenchmark, mprotect() drops from 41.2 ms to 0.14 ms on average.

How the walk works
==================

Before this series, walk_mm() holds mmap_lock from the start of a
round until a PUD boundary where need_resched() is true or the batch
is full, or until the end of the mm. Within a PTE, PMD or PUD table,
get_next_vma() moves to the next VMA without walking down from the
PGD again. A writer waits until the round ends.

With this series, each round finds the next VMA under RCU, skips it if
its flags rule it out, tries to read-lock it, and walks it with
walk_page_range_vma(). No lock is held between rounds. Within a table,
the walk hands the VMA lock off to the next VMA in the same table: it
locks the next one, then unlocks the current one:

  walk        |---- VMA A ----|---- VMA B ----|---- VMA C ----|
  A locked    [===============]
  B locked                 [===================]
  C locked                                  [==================]
  writer to C                                     ^ waits for C
  writer to A                         ^ no wait

Design
======

 - Page table lifetime. As long as a locked VMA maps part of a PUD or
   PMD table, free_pgtables() keeps that table, so the handoff locks
   the next VMA before releasing the current one, and looks for it
   only within the current table. Patch 3 shows the race with munmap()
   this prevents. PTE tables can be freed without a VMA write lock, so
   patch 3 maps them again and revalidates them after a handoff, and
   patch 4 keeps the PTE lock across it instead.

 - mm lifetime. exit_mmap() frees the VMA tree without waiting for RCU,
   so the walk pins mm_users with mmget_not_zero() and drops it with
   mmput_async(). It stops before the next PTE table once it holds the
   last reference. See question 4.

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
    /proc/PID/maps does. Aging does not need to scan every VMA in every
    walk, and it would make reclaim wait for writers again, which this
    series avoids.

Series layout
=============

 1-2. Preparation, no functional change. Patch 1 adds
      vma_start_read_rcu(), which, unlike vma_start_read(), stays in
      the RCU read side critical section and does not mmdrop() when it
      fails. Patch 2 splits out the VMA flag checks that can be done
      before the VMA is locked.

 3.   Walk each mm under per-VMA locks instead of mmap_lock.

 4.   Keep the PTE lock across a handoff at the PTE level. This is an
      optimization: patches 1-3 are complete without it.

 5.   Update the MGLRU design doc and admin guide.

Questions for reviewers
=======================

 1. Skipping VMAs that cannot be locked. A VMA that is modified often
    may be skipped by several consecutive walks, while the base kernel
    skips the whole mm only when mmap_read_trylock() fails. The walk
    could retry the skipped VMAs once at its end. Is skipping acceptable
    for aging?

 2. Patch 4 searches the VMA tree and tries to lock the next VMA while
    holding the PTE lock. Is its gain worth the extra locking
    complexity, or should the series keep the handoff of patch 3?

 3. vma_start_read_rcu() returns the mm of a recycled VMA through
    @drop_mm, for the caller to mmdrop() outside RCU. Is an out
    parameter acceptable?

 4. Pinning mm_users. Commit d14514c66cb9 ("mm/vmscan: prevent MGLRU
    reclaim from pinning address space") stopped the walk from pinning
    mm_users, so that reclaim would not delay the freeing of an exiting
    process's memory. This series pins it again for the whole walk of
    each mm, across the cond_resched() between rounds, and stops before
    the next PTE table once the process exits. Until that walk ends, the
    OOM reaper and process_mrelease() still see the elevated mm_users
    and skip the mm. Two alternatives avoid the pin:

     a. Take mmap_read_trylock() around each lookup of the next VMA,
        and drop it once the VMA is locked.

     b. Keep one VMA locked from the end of one round to the start of
        the next, so that only the first lookup in each mm needs
        mmap_read_trylock() or a pin.

Testing
=======

Unless noted otherwise, all tests ran on a Pixel 6 (Google Tensor,
arm64, 39-bit VA, 8 CPUs, 8 GB of memory, 90 Hz display) with an
Android mainline kernel based on v7.2, comparing it with and without
this series backported.

 - Daily-use script: 30 apps launched cold and scrolled, the camera
   every 5 apps, and 2 games, about 10 minutes per run. Lock waits
   were traced with the mmap_lock tracepoints in 18 runs on the base
   kernel.

   The app must finish each frame within 16.6 ms of its start, longer
   than the 11.1 ms refresh period at 90 Hz because frames are
   pipelined. A frame finished later is shown late, and the user sees
   a stutter. In 5 of the 18 runs, 6 frames, all during scrolling,
   were late mainly because the main thread or render thread of the
   foreground app waited for the walk, for at least half of the time by
   which the frame was late:

     thread  lock   wait   missed by   missed by      walk held
                    (ms)   (ms)        without wait   (ms)
     main    read   14.0   13.3        on time        14.8
     main    read   20.7   12.0        on time        32.6
     main    read   21.5   14.2        on time        34.3
     render  write  29.9   35.3        5.4 ms         36.5
     render  write   8.9   10.6        1.7 ms         26.9
     main    write  17.1   34.0        16.9 ms        33.9

   The render threads waited in mmap() while drawing. Each main thread
   that waited for the read lock queued behind a writer in the same
   process. These frames normally took 5-11 ms, so a wait first used
   up the slack, which is why a wait can be longer than the miss.

   Preemption makes the waits longer: on the loaded phone, kswapd spent
   about as much time waiting for a CPU as running, and it keeps
   holding mmap_lock while it waits. In one case it held mmap_lock for
   39.1 ms, 22.9 ms of it runnable but not running.

   With this series, the walk takes no mmap_lock, so none of these
   waits remain, and a preempted walk holds the lock of one VMA only.

 - Lock contention microbenchmark, with the CPU governor at
   performance. The benchmark maps two adjacent 512 MB anonymous VMAs
   that fill one PUD-aligned 1 GB range, and a separate 10 MB VMA, C.
   In each of 100 iterations, it reads every page of the three VMAs,
   then one thread ages the memcg, and 1 ms later another thread calls
   mprotect() on C:

                              base       patched
     mprotect() avg (ms)      41.2       0.14
     mprotect() max (ms)      50.8       0.18

   On the base kernel, the walk drops mmap_lock only at a PUD
   boundary, after it has walked both 512 MB VMAs. The aging time is
   about the same on both kernels.

 - Aging cost, with the CPU governor at performance. Each case maps a
   fixed VMA layout in its own memcg, reads all of its pages, and times
   one write of "+ memcg 0 max_seq" to /sys/kernel/debug/lru_gen.
   Each kernel was booted 3 times, alternating, with 4 sets of 30
   agings per case on each boot.

   Some sets ran slower, on both kernels and also with the memory
   controller frequency pinned.

     mean of 12 sets                    base  patched
     Typical layouts:
     5000 VMAs, mixed, app-like      16.9 ms  18.2 ms
     one 512 MB VMA                  18.7 ms  20.4 ms
     Worst case, one PTE walked per VMA boundary:
     512 x 4 KB VMAs, one PTE table   137 us   151 us
     512 x 4 KB VMAs, one per PMD     249 us   297 us

   For the typical layouts, the change is within the run-to-run
   variation, which the slow sets make large: the 90% confidence
   intervals of the difference include zero. The single 512 MB VMA has
   no VMA boundary, so the page table walk itself is not measurably
   slower.

   The worst cases consist of single-page VMAs, so the walk does
   little but hand off, and they bound the cost of the per-VMA lock:
   about 25 ns per VMA boundary at the PTE level and 90 ns at the PMD
   level. The PTE level costs less because its handoff continues the
   VMA iterator, instead of searching the tree from the root for each
   boundary as the base kernel does. On x86_64 (i7-14700, v7.4-rc3),
   the PTE level shows no measurable cost, the PMD level about 70 ns,
   and the PUD level, which is folded on the Pixel 6, about 80 ns. With
   5000 app-like VMAs, this would add at most 0.5 ms to a 16.9 ms walk.

Chuanhua Han (5):
  mm/mmap_lock: add vma_start_read_rcu() helper
  mm/mglru: split the VMA flag checks out of should_skip_vma()
  mm/mglru: walk page tables under per-VMA locks
  mm/mglru: hand off VMA locks without dropping the PTE lock
  mm/mglru: update the docs for the per-VMA lock walk

 Documentation/admin-guide/mm/multigen_lru.rst |   3 +-
 Documentation/mm/multigen_lru.rst             |  22 +-
 include/linux/mmap_lock.h                     |   3 +
 include/linux/mmzone.h                        |   3 +
 mm/mmap_lock.c                                |  75 +++-
 mm/vmscan.c                                   | 373 +++++++++++++++---
 6 files changed, 405 insertions(+), 74 deletions(-)


base-commit: 7d1a16abe4cc5dccd21e3d6262e44433a5885d27
-- 
2.34.1


