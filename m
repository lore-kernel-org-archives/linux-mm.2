Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A2D8606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xe1zFS2J
Received: by kanga.kvack.org (Postfix)
	id B36896B061C; Wed,  2 Dec 2026 04:12:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0DE16B0634; Wed,  2 Dec 2026 04:12:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FCD76B0635; Wed,  2 Dec 2026 04:12:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1AEE06B0634
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:12:58 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B15EDA023E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:12:57 +0000 (UTC)
X-FDA: 85498478394.11.E734B9C
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	by imf01.hostedemail.com (Postfix) with ESMTP id EAB8540008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:12:55 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Xe1zFS2J;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202776;
	b=TMUZCeRp5EH07iuo+DKEgTLtGjAMxcLksXsDT1xtS0v5nEoqAwPpA/ty9Xl3zVxmrvJ6s6
	0uwo3+wPdeC1cjaPLfBlGaF5F1+wgQnHsZDxT4I+Yr5W8mAW2kL3gDLoI+XQOKaN2AGI7l
	blYGC6B8pb6ZIStRjuv/QZSIZp2wXwE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202776;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Sv/1u0rLXnuGCp/mNtZ9uCXcYa3xj6fYgaFI1LF9jlY=;
	b=t2WfnJ03b9JfH8SiQJE5m8DkWda7ksvqab96CVG7lkSXClke/E46OCEZPlSYFuaF53uxJm
	BRWt6UuEwrmVacYCrNTCDOb8t/CO/gtxBBWtbsTTqupSZeZ8MPKRlvDjMqeNuBSbqlzjQO
	Hc/n1bRbhaZpfk0RqCXhr4PIUtkFZWA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Xe1zFS2J;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0464dd6b6so78292455ad.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202775; x=1796807575; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sv/1u0rLXnuGCp/mNtZ9uCXcYa3xj6fYgaFI1LF9jlY=;
        b=Xe1zFS2J4tQ50VhcLmF3IUn59Xpx+FSCjHXLBISJcl+HakCZhD/IJXDB0s1VlaCQx7
         xg/4xpSRLD+m2fU2VaKkTjRc/3dr8bs0VvXMFQHsHiNznvSRcczFUqQM/8XdSdmoxYTg
         yaY/9yv0t6HWbioKKHl+Jl35nt2GGTR0l4Phhxgx1jNAdnn2tLwjfs7HCq4EKyVzTgKp
         3tTKADrdmHJHDbWp9ze2bwbgVTHXcdhQsJfEuiGxeejkNQfGAr6mGJD8YXK1nGVi4S1I
         3blq/jFXh0FBsLSTkm5fIbVB2On9JaPIHqHJh8O/C2ajQ4i4mJ125X2HoYE0Hr7w1Xr9
         BFgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202775; x=1796807575;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sv/1u0rLXnuGCp/mNtZ9uCXcYa3xj6fYgaFI1LF9jlY=;
        b=LDprqbTddmgbGDJIe17JWb0fb+4Nv72OVJf0/yGdO9Y1AL2x6WuxCOmUqCqtxh/0hK
         6bej7tBTqhboKSPcve2mG6FhqUn3oPCQnFX/ApxU5C1+fmqPH5VpXx+1M5uYYWE600pc
         NvZl80X6e2fISJNbk1dpKuWk+as34y/o4XCUv7HLllGzYYKxswWfb6o7SJwdVcFS2wj4
         EG1/DxhEiHPhpaIcPXcM6qEI1cs+jaLb9bkNMXvr/9ZTsHJIPW6KIsw//uyS+ADks8Cl
         Yy2Bg1betQNe/Ln5M1A1QlE65SXzX/YVapRvBLk5msKaMj2sFknmgD/44FsoM6Fx5bBj
         +DHw==
X-Forwarded-Encrypted: i=1; AL+hErHkTYLav0DEjiuEO+o2H9MER31DLqbxovxjfbnjP1fph3l1t6Uz12kJaLFoS/iMSe3paFhM9R5/jg==@kvack.org
X-Gm-Message-State: APuU4Z8hOZCZMhKBN837oTVCzUMmkWr7u3mwgXYSkiKzdA1zCRw8+0RR
	E8yk4dNAF2qMIbyD6c4+dHB5No7t2snmX1agAaaJ0tQP71YwIDVzlwc3
X-Gm-Gg: AZFdTZfgQ4TFhkCnSQtBKV7DAZL+S44jok0TB9L4G8KQE1HicF06O89oyugHP8tOPg8
	g5IwQrsgSFly4eOln5ocImBDfKody64pUlgqMmydoLH/cSuFigPKZjVLanwvfkvqpEMq2flMelg
	INqfXk6lAguIGJtAC9Uo0+7Bd7u4em0zSCKZcSRZa5UzzQOVXeNdoKuJ74mkRX7KCu6ORTpPcLJ
	AKWNQ9uXeaFirOwsRJeu26XFF+zQ5W0oRyHiNBqr2WuZdshjjGQV8UQCAXNZjGSxAzAX117+SNi
	++XRMiLkMwUsOTf6zJ+/BetPYxR0ku0OhwV/IBEA/At7bf6dEXgxydktONgYaYddFCNms5iVY7G
	8kn3I8cIBiUO21beE2aI7Eh67v4rausV8vzIBWOREizqk7lTPTG/IfGozjm8rqntMGAcSMbaaSp
	pC1vEHhwARvw7iJ/SSLB49Gnt94TO2odCJ/ctXptt9+cMq1LS4/mDeG3dr/pVia2FNydRaRWkFM
	TeehMfPnM/dVJ+poVEpFqJ4C0E46F/2CaSt1NtQd1OHZ3Kp4oWijhR+sQjjfDl0bnMNWbs2Vj9W
	H8IV1rFGC8JmhaM1BYnKH/o45oVqm/iGxoEikyB4n3b1LMI0KbKeenXl/jhw0uifrZwYgaP4OC2
	7sENl
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b4fcba964fmr23185935a91.20.1796202774703;
        Wed, 02 Dec 2026 01:12:54 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:12:54 -0800 (PST)
From: Wen Jiang <jiangwenxiaomi@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org
Cc: Barry Song <baohua@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wen Jiang <jiangwen6@xiaomi.com>
Subject: [RFC PATCH 0/4] mm/vmalloc: Reduce memory usage and speed up huge vmalloc
Date: Wed,  2 Dec 2026 17:12:08 +0800
Message-Id: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4nn5oc8eyxi179xbjucm5oucn8jm4z9e
X-Rspamd-Queue-Id: EAB8540008
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796202775-294334
X-HE-Meta: U2FsdGVkX1+0XX7e9UaRRsJRxKaVPVNd907lvMclUUWkOaeFXzhX6uwXRU71wjpj4BUirdQhsjVwopefINatji4x0/LhelK7GNAezuvE5RhyMvQG/aWwqbw+vryY1a7z0zCJYMMIZ7lS75dHJ8JF3yuvcZSOdcmnf1jtKNa4/zpZu6BLoe8TQRAAOBWEqeY0ZP2T36JeDIa8c1wkNJ4gcmhebRz5x+oXJfCSxfH9go0bST40qHcaXYT34nSaBWLqpkHZJ1t8kwbF+MUDzli5tzHFIj9cTrFYZhYssufoqkCsZnPArgijMmK2HvbntAjR3YpUfUQjB/OTz0n/nVbNyZInKSWv2dOVCsFRt1OnzWtGPZomHgBeOLfDgJmdUJeHL7zUPh/7gQ/N+vW0F+vm2knby1PhmSy/nwjIk3yjUiD2TqahPn9eqtI08F2QTiP9fJdkKIE+5tJH2zrAsPQcq2Gjna3JF0ItkQxo02CHP4hZpb7d7wrupgj8JrlUsbTLHQD+6jq1xig5hub5rYJy1X6MgKF0j/v0U/DPeIZzcSv1vQdIIzraPh9LOET8Znmi6/eH1hoJmfCuyvMbp1j9N2lcAbXBmfF7H+cb4kKuEZaCR1dCJRW1FSi5QrbsuquTzZVvNEk5+PN9wjOK3TrKTC3cNc3IEGIbTtR0E40iuIBeWL/PZliGgbLk96Kc8VphY8D87eXqHz/tuWAveHjrIsb9Yke6+gDnkoZzhlS6cN41Em4xhNaONHVR1YNpDCjNI5IKaWd9GxP4N7Wq8EGgabwt7PY5RvR43S94X/A8Lx04VUwxLwAjv/42A4OQPI47pMUOWplTzotoFflS9OLtH/bbQPeqYtxuaYgja1GzZ8+uslSz6Q1E77aRFCZVG0e74f7lTPT161LVVaSHzF7W0WoS8xC90TXwxT1nDASvsUzLTlOCh7ATvpEbh5R8lbWZUgDiQCQH4KWvYQnLxF2
 i+4wJCaz
 8M2A3rhpucz3GXBo8YANTYHVSwqwwPe/skZuK4XEkvGrEPWn1uqZ+iCc29R5CW3jG9h9neobkrY0rdONtmz+omiE8y37KxEAV61nP9bf255SxsxYBIHA9fF2viq7wlH1dDdv2P+qVMlAaDU+BEfaEjDChBSkPuRHSaDBIWm9rcdcwmwGEem1pdQB+hSPVa/Tq+zSwCZexdvcmWdaGKl1mSq0M6bZm46rkygqjiChdg+OBBXJT/Spqmxx2z8q9vdbwMeJosg3tmvQlYkA2tItnBUdaOiTwGnXRcnk6Pci4uU2dmYqFm84FUBl/DOM3CGzuFH4gcHTOD4mPCxXFygi9+v+Qf1nejWGHiqCNJg5O9TtlwZY556ZY2BMJ2KudMO9hpAsVORkUFUAV1Yo8jIceW/2K6zdLq5gGc8bWHbZikVHSJXKC+Q0ipIlnA7ZDWSgeJtvr6Y/fuDJ5V1lhEGLXbeO0A1Fb1X1f0Mffi8wqsmstQznwqVOcz80yQtHfwosekytdVAIf+OsX35cJixhwW9Aq6/YmGR9WI42Qq74VLu/q90iu4lr3ijFqmM4aNdviE2KvUYVPOaD6mYRbWsXreEaj6tvrcWfa1pT5LtB/1qhqB9Fa9Ow13uTUCrnlQfKX050IlHfk+GUsj4q24i4+t+svuVKDhPRzdk+dsrWFab9stKSWhc7SZ8TExQV/Xg8m4+e8XDUemcpEyIxeu/KCIXvWDpmdObPBjieoTUUcU2/COGgOhhF4XU5k6FfWFPS74jSN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wen Jiang <jiangwen6@xiaomi.com>

Huge vmalloc (VM_ALLOW_HUGE_VMAP, used by kvmalloc() and vmalloc_huge())
has two problems:

1. The size is rounded up to the mapping size. On arm64 a 2.1MB
   kvmalloc() backs 4MB, and an 8.1MB one backs 10MB. Besides the wasted
   memory, every extra page has to be zeroed on allocation (with
   init_on_alloc or __GFP_ZERO) and freed again by vfree(), so
   allocation and vfree() are also slower.

2. If a huge page allocation fails halfway, e.g. the first 2MB block
   succeeds but the second does not, everything obtained so far is
   freed and the whole area is allocated again with base pages. The
   time spent on the first block is wasted, and smaller block sizes
   such as arm64 CONT_PTE are never tried.

This series allocates and maps an area level by level, e.g.
PMD -> CONT_PTE -> PAGE on arm64, keeping what was already obtained,
and stops rounding the size up, so an area can mix block sizes:

  2.1MB area on arm64 (not to scale):

  baseline, 2MB blocks available: 4MB used, 2 TLB entries
  +--------------------------+--------------------------+
  |         2MB PMD          |  2MB PMD, 1.9MB unused   |
  +--------------------------+--------------------------+

  baseline, 2MB blocks not available: 537 TLB entries
  +-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
  | | | | | | | | | | | | | | | | | | | | | | | | | | |
  +-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
                    537 x 4KB PTE

  this series: 2.1MB used, 11 TLB entries
  +--------------------------+------+-+-+-+-+-+-+-+-+-+
  |         2MB PMD          | 64KB | | | | | | | | | |
  +--------------------------+------+-+-+-+-+-+-+-+-+-+
                              CONT_PTE  9 x 4KB PTE

Patch 1 extracts the mapping into vmalloc_area_map_range(), so that
an area can be mapped in several runs.

Patch 2 adds an internal VM_HAS_HUGE_VMAP flag. A mixed area has a
page_order of 0, so vrealloc() and is_vm_area_hugepages() use the flag
to tell whether the area has any block mappings.

Patch 3 falls back level by level. Each level takes as many whole
blocks as fit the remainder, and since the level only goes down, every
run stays aligned for its shift. It builds on the vmalloc batched
mapping series [1].

Patch 4 stops rounding the size up, except for VM_REQUIRE_HUGE_VMAP.

Results
=======

On RK3588 (Cortex-A76), pinned to one core with the performance
governor. vmalloc_huge() and vfree() are timed separately; each number
is the median of 2000 calls.

* Memory: a 2.1MB area uses 2.1MB instead of 4MB.
* vmalloc_huge() + vfree() is up to 1.9x faster, in proportion to the
  pages no longer allocated.
* With simulated fragmentation, where the second 2MB block cannot be
  obtained, vmalloc_huge() + vfree() is 1.4x-1.7x faster and the area
  keeps its PMD and CONT_PTE mappings.

1. Rounding up the size

Memory backing the area, with the mapping in 4K pages:

  size    baseline            this series
  2.1MB   4MB   (PMD 1024)    2.1MB  (PMD 512 + CONT 16 + PTE 9)
  3MB     4MB   (PMD 1024)    3MB    (PMD 512 + CONT 256)
  8.1MB   10MB  (PMD 2560)    8.1MB  (PMD 2048 + CONT 16 + PTE 9)

Time per call in us with init_on_alloc=1, lower is better. total is
vmalloc_huge() plus vfree(), from the same run:

                  baseline              this series
  size      alloc  vfree  total    alloc  vfree  total   speedup
  2.1MB       143     43    186       76     23     99     1.88x
  3MB         145     43    188      110     34    144     1.31x
  8.1MB       376    107    483      304     88    392     1.23x
  4MB         146     43    189      146     43    189     1.00x
  8MB         295     86    381      297     86    383     0.99x

4MB and 8MB are mapped the same way on both kernels and take the same
time, so splitting an area into several runs adds no measurable cost.

Time of vmalloc_huge() alone in us. zeroing is init_on_alloc=1 minus
init_on_alloc=0:

              init_on_alloc=1    init_on_alloc=0        zeroing
  size      baseline  series   baseline  series   baseline  series
  2.1MB        143      76        3.8      3.2       139       73
  3MB          145     110        3.8      3.8       141      106
  8.1MB        376     304        9.0      8.2       367      296
  4MB          146     146        3.8      3.8       142      142
  8MB          295     297        7.3      7.3       288      290

Without zeroing, vmalloc_huge() takes 3-9us on both kernels. Zeroing
costs about 0.14us per 4K page on both, so the alloc gain comes from
zeroing fewer pages. vfree() does not zero; it costs about 0.042us per
4K page on both kernels, so its gain also comes from freeing fewer
pages.

2. Only the first 2MB block succeeds

A test hook lets each vmalloc_huge() call get only one 2MB block: the
first order-9 allocation succeeds, and every later order-9 or larger
allocation fails without calling the page allocator. The baseline
gets the first 2MB block, frees it and allocates the whole area again
with base pages. This series keeps the block and continues with
CONT_PTE.

Mapping of the area, in 4K pages:

  size   baseline     this series
  4MB    PTE 1024     PMD 512 + CONT 512
  8MB    PTE 2048     PMD 512 + CONT 1536

Time per call in us with init_on_alloc=1, lower is better:

                  baseline              this series
  size      alloc  vfree  total    alloc  vfree  total   speedup
  4MB         279     52    331      150     48    198     1.67x
  8MB         468    102    570      309     97    406     1.40x

Without the hook, the same sizes take 189us and 381us in total (table
above). The baseline fallback costs another 142us and 189us: the first
block is allocated, zeroed and thrown away, and the whole area is
allocated again from base pages. This series stays close to the
no-failure time.

Testing on other machines and with real workloads would be very
welcome.

lib/test_vmalloc.ko passes, and a vrealloc() shrink test shows that
only areas without block mappings free their tail pages.

This series is based on mm-new.

[1] https://lore.kernel.org/all/20261107134953.748622-1-jiangwenxiaomi@gmail.com/

Wen Jiang (4):
  mm/vmalloc: extract vmalloc_area_map_range()
  mm/vmalloc: add VM_HAS_HUGE_VMAP
  mm/vmalloc: try smaller block sizes before base pages
  mm/vmalloc: page align huge vmalloc sizes

 include/linux/vmalloc.h            |   7 +-
 kernel/liveupdate/kexec_handover.c |   3 +-
 mm/vmalloc.c                       | 124 ++++++++++++++++++-----------
 3 files changed, 85 insertions(+), 49 deletions(-)

-- 
2.34.1


