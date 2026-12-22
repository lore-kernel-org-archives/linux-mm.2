Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24F23606A684
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 23:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYg7yCAH
Received: by kanga.kvack.org (Postfix)
	id 3CD946B00EF; Tue, 22 Dec 2026 18:17:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37E396B05B3; Tue, 22 Dec 2026 18:17:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C1966B00EF; Tue, 22 Dec 2026 18:17:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E7F606B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:17:26 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B0F3D1404BD
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:17:24 +0000 (UTC)
X-FDA: 85573182408.29.F9D7493
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by imf05.hostedemail.com (Postfix) with ESMTP id E5C95100005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:17:22 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QYg7yCAH;
	spf=pass (imf05.hostedemail.com: domain of colinwsnm@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=colinwsnm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797981443;
	b=TOObY6uJ+kL47BlUGqBzfyOfwXpKKBzet+9Vh0UrnsMXbFaCHBqcStXQ+2zY7DjUcKOAcs
	0hly4RTtsk39uWcPOzqpL434sl3HKbc2DE72Kd0I1r63lBQxuB4DtoJNE0z/x9S4YmSnkP
	QyvhME7xBprNoj2QQrEgMMHCejwiFXI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797981443;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=mQwWjZKVQRg0qNNwM3lUvO+OgMzc6bKi6ZB+CTkiHGs=;
	b=PyYQuxoar2LX86MsqKQ0m7MYKapvZcKDy5coHKFpMz1DM64QMudB2npYMrE6n2Q0fXN8gM
	gBmYzjahG14m3vP0Xb6tRE15jZ2ltbpkHWjRl1AQbQ/RrwQIhZTQzLQMBYzKO2ur3754Zx
	Dfkc/29IN/PYkc3Oa+BjNL2vsY6ATeI=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QYg7yCAH;
	spf=pass (imf05.hostedemail.com: domain of colinwsnm@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=colinwsnm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so781167f8f.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981442; x=1798586242; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQwWjZKVQRg0qNNwM3lUvO+OgMzc6bKi6ZB+CTkiHGs=;
        b=QYg7yCAHxae94kmyQ+RElWinsLxxJ6JpxJ0KOmC2e9qwz3J6ZzReunVdjg9Z9Kxiki
         QCqRA7u4P9Z8S4SvjHjVLRj52G/SEkEsTB/hr96vyXRKaHSGhG6US4UQYk/07YS3JpPP
         X54qNAMo2LKRi/hiPJ2l0VDDm/f00SUxaV8NpfpDtAtsjv8an0k29p36869GkZQjaK3n
         QT0hFMZv60AttYQrU/5KzA09ftg5R5u6r35r2TqFNMxziFPxJ0h0paD6RIZZXaZkeWEF
         z0bO++1mfJfuHSPvcoEkJid44m4F6zbVUEyq9gERFFkGtwgBoymRQn3XTLmAFIxOmzlB
         TtTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981442; x=1798586242;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQwWjZKVQRg0qNNwM3lUvO+OgMzc6bKi6ZB+CTkiHGs=;
        b=X62qnsE8MLvIIzyqjkPoFr7oVEsiirIG+u0vo3gyhqmV3Fh3aEmf4rvOc2jyVN1KdZ
         Momrmc7GBapecRRN2YpQxt15h3TIE9/bEyh1HRQ7jeEgqQbMwT6trEbvnubecrJYp2Ay
         jjFeKiwoDvCp1dVpsnh7g19CPNvPLseSFTyuGVME95k4eINnkgS7TNLqzSdsM5K21wLT
         sdqmLCRehHrgmtnfTZM8j9SBNjccP/TVFzGg5Sg4pAGTlxJsyXk4k8szFDTajfdpO0Jp
         7hKlEL+2qxz89Lc85TNKCyB4XIKqPq8tnJdxb7hL9CK7i9iYoZ1FFyXxuuCT0H4MvUd/
         94Cg==
X-Forwarded-Encrypted: i=1; AL+hErFA7nXu/zeycGhMtvvjxrXbNhQLqj/lPedjtftNCbNrCDtyTYeuaBmjBJa7NJWhSDJJQzY1ey77kA==@kvack.org
X-Gm-Message-State: AB4q+uFgey+tINt4jgpc4sg/RCsqnwphsqcJN4jF+NN5SsMn9qIdMrZD
	SU+0FvyYF9Qf/7BCF7XBOIaN/AO9BBOBZHsyp0cfGGxfPlup87X6lwj7dqTTlIFZ
X-Gm-Gg: AZFdTZequiZKrjDy1bYFWl8if9jSd0ZSQ/5C0VxZmlqTJCvE1SclW+EAw1efUL2NFBH
	cEL04XMJyyScSoxRMq+bUpX/Z1o39C2VRBUqo3PEMDyLnKRQJoSiDHlxa/xVXo/UpE8b5leVFuE
	tTXppNKKIMG1rrenF4qKiOug6fPd3RQ2rGsvWLhm55SmLV/p9axwOkizaKD5GM8jXIu7//xVOPC
	/cNziL1IfLZnADFQzJkhfVl15c5B9Va1SM6yuFm99BdowG6GsDRH1wZ9Ul40vmx6dhr3RVXrKPi
	qRMI7XcGiCQFzAMdShVzo18otMKOHIN3fI7T7GsArBewL0ncMion4YpPD0sjjEMHcFbkG7BjvJJ
	HrlL4JqVLcL1mn3jmD052bS6fVWs67hAJL9DxyjPMRWfeT3nzlHxMj+es5xThZPUCvHqFh4aMEz
	LTEZH7VyPPk7AdRLxOOv4+m2AltlmDzv2Y27YzIhVE1UvDac0ldL5brI4V5fA2BrOwSM6nC7Y0t
	YEbRsU/gDMl/Y21cDM3OIuxALqKxaA7eYIp50l228LxatW3/svyyhr6eYwmpmfeFdpoJ74Gwz4R
	8Dy0R7Pl2FNLSPPgYj/lM/+P9Z4LAnpVBkhELLMK16/ZCiNNyFHEC9CNwPS9lxIRslW5D0aOHXW
	oUICtEVWzDNEkWSxWFFN0NJ3yDymqm6Ww3K/nq0uZE/SHJiAbWyJ11hhjZjmgCj01yQY1S6j1zx
	kcsr81zoGaI+RGPj6azQ9JxeIoaYqjDc7N+i7aafyZvzOKfXkPWpxH/4tUvUqZuA==
X-Received: by 2002:a5d:5d0b:0:b0:4ef:f2ca:9793 with SMTP id ffacd0b85a97d-4effe8bf85amr6359705f8f.14.1797981441554;
        Tue, 22 Dec 2026 15:17:21 -0800 (PST)
Received: from fedora.fritz.box (p200300c58f494d002acd6003b0229372.dip0.t-ipconnect.de. [2003:c5:8f49:4d00:2acd:6003:b022:9372])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm18771863f8f.37.2026.12.22.15.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:17:20 -0800 (PST)
From: =?UTF-8?q?Colin=20Sch=C3=A4fer?= <colinwsnm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] fs/proc/task_mmu: reduce per-PTE and THP overhead in smaps
Date: Wed, 23 Dec 2026 00:17:07 +0100
Message-ID: <20261222231710.319374-1-colinwsnm@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: E5C95100005
X-Rspamd-Server: rspam03
X-Stat-Signature: 75rz44aku84gqiy6adeoiwe94kyn8irt
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797981442-826272
X-HE-Meta: U2FsdGVkX1/v+4Ennjn1UmBWes9vqDOEBOGH7rDxmRVkK2q6CtwdFD5CIR/xkOa4qkZ/+sUZLXZOgGVn3WTp5e6nlhvVk1tZ9qH+IdOiFjOQr/zZVK8sWMvcZKWtNJYxRlcF/zoimwVS8C2HorAv5X1z1xMwD5Jf9xsI3WNsZMzhSYuZt3rYYjGkpGUJcKBinCZHb0A8nnA6k3jujL3VH0OJZFbfkZpqiimt1ND1c/yW8pEg/z+w/QGftlrWTd8uoNhd4fO8AE1zthezhGv79HgDr6tWyxYBob9le+z8honiVolYCA2R1uBIqy0K7UHyj8wv+rQ141hnkFLfV6jMJb29u6J4AbsVkQe7Y+xG+1z17RRzdWCrWF2M11AovmdQlb2l+wE8UMyjueqIt91qtP229O67jgo7GtuhWBu3oP/dD48gAhh2QPMBMjHvtOTfTq3cs+XFHifoeDF8ZA52gNbjquDoCWyCIV0xPCAlTJvnmNY5l8oqNm25SBY+nn0HOs8EMO6SPhTQ0K7FBeGzYaPzJ44Dgzb4gkRgpx4rE89B92x/TnqDvxmDDacPzvtxgN3tYDUxX8XDL7XHpirhO5gFcQfv6/sff7XtBuZ7G22CAJm5d7IxazZmOSkJwmbc+W4Re8b2a7zElPR6MFC8YmDyyyPi76tJv+cZKoMdvjRyQ3UUcZScXxG160I2c4h7kAyZeODyG8cqSX+euQr2k5vWG4vxnEHrgzbz+6dcICNuRvTVJ5UxVWmV22OrkuoH6gGsHsiyhKanZI1D3X3ZSTV4uB5HwsLDEm8g4QDVFIRdWUFONadWwnxcD5V69dAdMLNjAzvYimvdDB+wJ8nm67rxnuY7PoO6sgEoxiTJ7bez/PK2V0I7vv8BdaGZq4Rg6F5XoNnnXfpFd2GXWPPUx+bfwan/EEmPmJl729eDFDGX2/plRh2OwuB9b+wJwljrSe5fjpyI3vz7N397/Wu
 sH4ZlTWl
 EPLYbjhHhFPgVNIFnJsFAARqewzDuhrU6cDk9YdJxbcVWhwQBQTK946RhXFrMyzgciYPjKGNzJNDrioUUSdWkuQVXy7XgGQ/2gjmXWxzwedKzLLts4bJhVf06QebqxMBqGEeSDXHoSjddRk8Dv8hIZasNRrBPrAtqshNZl2lpVxltoWB9odH7MZKe005YOXPPYHYVUzaabKIXdkh869sLTmZXgF+s+PgN0gftkrMwIa/GXC1dXFWeGfbi6zT2izyPV2SrBwU64LHGhE7t1lKm2syyxtuj20iaOTgsr7AscnCb7NDNVBvdCj9CgcFD6kK35aWRZ4nzwhh7IEzVKKRfZ2DtG/wNN6P++nXTsBxq6/WbOnwtP+7FCQjq3gY7NpR6M+9o5txSkiMQUgeClBQ6a7zImu6mkCDjHok06MfMr4sRZt/Vo1VOu0hGvhL/LI3P68cnl+4rlKPxijt8lKAlh3xKYlTSApFkmGDJfnYvpruvNhRiTtW2URnNAGLdLPtyZw9nQ83ZoSY/QZjSETQYlci+S+zoWsGmxhQGgbafsQSPLLChxtSXcGJ/ohZB7b0c4OULNO8X+atsiM3MpUFZJVTugaNP0GbBfM9E5Y/AJKfEqYwKM9YN4HMjryEOwUBKpN+GSX7OW4Jlmi5y94ftUr/tnS1dNTYphNsvdE68Rlhj7t6Iy/qbo8zH1HVsPg7GEbkMxZKo1K7uzB5svN6NRkl+sbm3CEo7oGASIAIZTs+Bk9LG29Oaw+bmnblfdIo6MNSkQzKGrXc0Jor9/qtrscvyvg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Profiling /proc/<pid>/smaps_rollup across user processes on x86_64
(AMD Ryzen 5 7600, Fedora distro config) shows almost all CPU time
spent inside the page table walk and accounting path:

1. Non-CoW VM_PFNMAP VMAs (e.g. large GPU/DRI VRAM mappings) are walked
   PTE by PTE in smap_gather_stats_range(), dropping and reacquiring
   RCU and taking PMD locks only to account zero bytes.
2. smaps_account() combines the single-PTE and compound-PMD paths, so
   GCC emits both smaps_account() and smaps_page_accumulate()
   out-of-line, paying two call/return-thunk round-trips and stack
   spills on every present 4K page.
3. For shared PMD THPs (folio_ref_count(folio) > 1), smaps_account()
   loops over all nr sub-pages (512 on 4K x86_64, up to 8192 on 64K
   ARM64) even when the entire folio is uniformly mapped or
   CONFIG_NO_PAGE_MAPCOUNT is enabled.

This series addresses these three overheads in fs/proc/task_mmu.c while
preserving accounting semantics for normal mappings:

- Patch 1 skips non-CoW VM_PFNMAP VMAs (unless VM_MIXEDMAP or
  vm_ops->find_normal_page() is set) before drop_rcu().
- Patch 2 splits smaps_account() into smaps_account_common(), an inline
  loop-free smaps_account_pte(), and smaps_account_pmd() under
  CONFIG_TRANSPARENT_HUGEPAGE.
- Patch 3 adds an O(1) fast path in smaps_account_pmd() for uniform
  PMD THPs and CONFIG_NO_PAGE_MAPCOUNT, and widens
  smaps_page_accumulate()'s pss parameter to u64 (fixing a pre-existing
  32-bit unsigned long overflow for >= 2 MiB THPs).

Cumulative /proc/<pid>/smaps_rollup results in QEMU/KVM (-cpu host,
2 vCPUs, AMD Ryzen 5 7600, GCC 16.2.1, CONFIG_XEN_PV=y,
CONFIG_STACKPROTECTOR_STRONG=y, CONFIG_MITIGATION_SRSO=y, THP=madvise,
median of 40 runs, directly on top of akpm/mm-unstable 0e0e2f5d1232):

  workload             before      after    delta   (mitigations=off)
  anon_4k_priv_128M   0.857 ms   0.572 ms  -33.3%   0.235 -> 0.173 ms
  anon_4k_sh4_128M    0.893 ms   0.588 ms  -34.2%   0.250 -> 0.194 ms
  sparse_4k_256M_50p  0.892 ms   0.601 ms  -32.6%   0.252 -> 0.207 ms
  shmem_sh4_64M       0.453 ms   0.299 ms  -34.0%   0.128 -> 0.092 ms
  pmd_thp_sh2_256M    0.393 ms   0.017 ms  -95.7%   0.149 -> 0.008 ms
  pfnmap_sh_512M      2.047 ms   0.013 ms  -99.4%   0.497 -> 0.003 ms

When stacked with the independent vm_normal_page*() fix submitted
separately for mm/memory.c, the three 128 MiB-mapped 4K workloads drop
to 0.438-0.470 ms and shmem_sh4_64M drops to 0.232 ms (-47% to -49%
overall).

Testing:
- Booted a debug kernel (CONFIG_DEBUG_VM, CONFIG_DEBUG_VM_PGFLAGS,
  CONFIG_PROVE_LOCKING, CONFIG_DEBUG_ATOMIC_SLEEP, CONFIG_DEBUG_LIST)
  in QEMU/KVM with a custom edge-case suite covering uniform shared
  PMD-THP, partially split shared PMD-THP, smaps vs smaps_rollup exact
  equality, non-CoW and CoW /dev/mem VM_PFNMAP (exclusive and forked),
  shmem CoW, and concurrent VMA/THP mutations alongside smaps reads.
- Build-tested with W=1 under GCC 16.2.1 and Clang across
  CONFIG_PAGE_MAPCOUNT, CONFIG_NO_PAGE_MAPCOUNT,
  CONFIG_TRANSPARENT_HUGEPAGE=n, and CONFIG_CC_OPTIMIZE_FOR_SIZE (-Os).

Disclosure per Documentation/process/generated-content.rst:
Google Antigravity (Gemini) assisted with profiling analysis, patch
drafting/refactoring, changelog and cover-letter writing, and the
QEMU/KVM benchmark and stress test harnesses.

Colin Schäfer (3):
  fs/proc/task_mmu: skip non-CoW VM_PFNMAP VMAs in smaps
  fs/proc/task_mmu: split smaps_account() into PTE and PMD paths
  fs/proc/task_mmu: avoid subpage loop for uniform PMD THPs

 fs/proc/task_mmu.c | 192 +++++++++++++++++++++++++++++++++------------
 1 file changed, 142 insertions(+), 50 deletions(-)


base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.56.1


