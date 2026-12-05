Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EBE53606A333
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4KajwH+
Received: by kanga.kvack.org (Postfix)
	id 61EC96B00EF; Fri,  4 Dec 2026 22:40:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F5816B05B1; Fri,  4 Dec 2026 22:40:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50BE76B05B4; Fri,  4 Dec 2026 22:40:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1AC456B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:40:19 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 04CEB1A04EE
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:40:16 +0000 (UTC)
X-FDA: 85508526474.16.0BD546C
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	by imf19.hostedemail.com (Postfix) with ESMTP id 3352D1A000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:40:15 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G4KajwH+;
	spf=pass (imf19.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796442015;
	b=sg6CId9CScUyI2I6virM+C4pvjhTtWuyx0S6PbKkMO/fOkX0AwgyzoipYDH9AsBGEUTG/o
	6q/7wuC+4IBQm48q2yLOiHwY7z9n7L9Ccp9uHxETL6VTBiBQ9FR9VaJGZM63MBRzNazTB9
	TPOGactcVbekugYqsTS7h793MkMcrss=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796442015;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=BXyvyckh2nchJ4WSyBGE5o8OBCGB0fMMZnOwtKGUBkc=;
	b=wQ0J5PdTTsl1NKJR5InnFjNQFe8cSOoAWbES4UUMew/dStzzC4Gpfv8i1fdhQ5kYjHP3GU
	KaiD0DvsEfW0UVVt/RWhrsHadvl9ya0EEs8TIEUjiZDptu7OVfMrmc9LpNppVo0sLtHtYR
	fc4PSXWA2yi3o9VKhFOFyKDGunHHcgY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G4KajwH+;
	spf=pass (imf19.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b403511a3eso266136a91.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 19:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442014; x=1797046814; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BXyvyckh2nchJ4WSyBGE5o8OBCGB0fMMZnOwtKGUBkc=;
        b=G4KajwH+qPuZVLCpIM887m3uaVsV+miZ+DMBBtPywsQt/xnAk3RDJCeytCoKQ7pQO9
         +CxiPWmv048jjEuD0kk4g2TcEVscUb7DVVO/noUVFBbhoSIsK3LWMPrtXVoyyqNb3E3w
         GaMHu2aGtFglORzn9bVqAGN1ElWMeqdD3L+UtThlQXxIdH7/1LmpPzH66AIyODInIRph
         1t4QwqtFGf8yPduxDvzNeIluYu0m8X85GQY4HSDNYnMckFVNPMvi2+iFGik6KeFhPv2M
         oKd8ECNRVPiHYt4/53qU7cPK9WSu0zT2kGvtXypLCJ+kSKTI4y3r7swvGk6cHtvfo/rB
         h+Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442014; x=1797046814;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BXyvyckh2nchJ4WSyBGE5o8OBCGB0fMMZnOwtKGUBkc=;
        b=HSyPI33E8Dd1lWktz+z/2ZE8Yx9/omBG2eG0z/6M6sOSqfq5PxG15Eel37EjQ9fwC5
         kURmYCaZ6XaYHfxdyvOU+7BPyrQb7a1TLjRpGzsmM/Rke7JYtk65IJ00X17n4bzc8kKz
         b5NxJR1OS9YMhJmwKvYEJ+xWI76SLb8UaYk68AJNaVYif3/F8uOZMn68vrXce15KqVEq
         A61Mj6/X/PU/WH/DvOk5FUbqPAoLiFjwVhFazqxpchWgoambwo/b/LgUBVh9/olni5ZM
         uCaOmAJwixG58Lnq4OOYhf9FnM6OHYOmuZi5HQjMjS/5sMHF8Akd0ZFq9gp2py6ul6mq
         SEuA==
X-Forwarded-Encrypted: i=1; AL+hErHNX+2UXuHHzcTzzIaqb/QthtYBfGzt6o4AXc7h8rWjYMB6qMORrr1YOAQpB9+LJiuyDFCyQQfVEA==@kvack.org
X-Gm-Message-State: AB4q+uElZcVQ7SkoTfMX57eyUxELJnK9qZDdhzdtJNoZFGmmSV67Gihq
	V9Pw1YU3+gPGvJN5pLxGPHHooahEbsuXS69QQ+ahrfnoHdT0HUFIWZor
X-Gm-Gg: AZFdTZeUsxcK9wHd/S373lHx8WVAf4LMXsqWX+TV9dR5/RsZwc8v2DV4PlbaE0S+6wT
	362rE5MO9u07Feolf67KWzPGa6QICW2yzvhgMjUhaJo+jk02WZDmPtQjbZjimIkT+k6CQhADQQe
	3mIP3pBvAt/7WcVudCARfoVTa3pKQUZbc1lwuAfN8VrJwbJHN5UoZFHfx/KUCgn1mjOCyWu/kVp
	p3W66XbN3rdjwQvxcVw635/EpdxBWaNttyMLbUrvgU7IML3oB6IL1M4q3EQv+XQkO/aKxIdtTXd
	sFb/8HjcYk+sD2JPp976aKulNF0aZ9UiVMHcWrjGR/Fnaa/jb8wh1uWnrWgfKgruYyq8XniWr8r
	2xD4mvfl9S1PRHjK11npxl7Xtj/9O8JGBq3ijYtYxpJoK25t/aJd3r73Ph73hPlo/cD2iemXxzQ
	K8jMLpBmfR+RBD6srno8hbLu5IWhVtKemNE7BGjSZghgvzAuZu00sKT5jzXlndBz14Derohdp+G
	It6ClEFDHe0075oAVxa4NMgFfIi2OJpNVsMtG2vpJ9fQefOMCr1nSfDU9wuqqT+U3eBAvkHDW7k
	7d5wKOVF4SWouPxcXcvvorxmt+2QXI8H7TkQoXw9Wyd1G6sd/RXyy7TnWtrZfldhY9EQ3N2u5VV
	XBa7HzBkr
X-Received: by 2002:a17:902:e5ca:b0:2e9:6468:2005 with SMTP id d9443c01a7336-2f1e83c5bdemr26041075ad.2.1796442013955;
        Fri, 04 Dec 2026 19:40:13 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941896sm21423225ad.52.2026.12.04.19.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:40:12 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Jann Horn <jannh@google.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Barry Song <baohua@kernel.org>,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF task_vma iterator
Date: Sat,  5 Dec 2026 11:39:49 +0800
Message-Id: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 3352D1A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: cse1rocdsgc6yd578nhmwodqh9q819fd
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796442015-289316
X-HE-Meta: U2FsdGVkX1/BCXQOlpm/mTFDuCuyKhKFSejbuSY3bDi9XstcecXMoWu5drmjOmtgaPaU99Ciq+qKTYq3yqk+qCQGC8GEwVX1vWMYX8+rcO/GmAdSWtba5DYKEMOB3NqWsaD04AeyfDiNbUx+3B+nHGnxJCm5HC9/0LVROBN3r/dLlKTmHmSqw7IEpSa4mf9FTbWW+r4zE5mz9g3oEev0KmakaTyVtjbbVkoZQuFGwpTkdPVmSsJ2P7klZ+YxPDAWzU6GWmbG3tECm0maj6chcrRJmEF8HgwArkecWN9Qj1Wdz+5XkFRR6E8EdkXnEUnzf8oiE6kTuOYn4GEiGNCmfsvAzFsC1bqHMp7pyIItUUmP33KjArrH8X9RZNoAjrlmOnbuibcfzzrJJbLTfqL5azJrkJ9NBAz++MgsvRPlZudIxRfSIyB4pTD2ZTcuKuVSR0p+NdrODrT4h4yUJAmySkGL1yIn72OahwayxSUNEgAnVtoHstFQ39M4kyTAxaBQwzL5XMh3dMmYIGYlmOGRB+1ukKKNxRNmusirVc90S0v+gftL4Ryfa8s1rqzvUvnd39zih1NeNhTaPj4fYV/5nOQGNmm3DmFqD18NbSam29CS1HxVve0xzJdX85qmsv42C3h0UXLGQlzDn/wrxz8K1aocNGkNXaq3Hscr7ZPBmIshreaNCFbeCJJRabbVwsPqR0kYjqvFtxUR6IvkXJSUWuxiuVAQh0qiSfT5nYZzflYkJ44p2/fQfkBNNy7PjCqMktDnLx8wIunxQvjrfgy71o+lw6sZuGdzKJVONLuzVhigbLQALeQpIfz7FCdJ+TelB94i4ZJxjNyBn4fNmWNiBkjksKSkIXgqzcDhwG+aCxz1pq9orPljrprGPD7tkH5ZSoANtHuOG00ujKEgd8Z/ULyQBllGVI7fCMDKGPdMo+gVKB5L/JE+/EW0xCoY0iLjwbOxvIvIGoxd7aRFbGc
 ORzbvpLu
 zdd5BzXjlaRsXc7jdYe28oUyEV8Nqw06fvNET1sGMqV24A8cXgGbIJHRm6hgoApLRixWvQeF4nUq7uVKueJYaXzMgclYap+V3NQhvcze+Wq0ap0RsXVIxXVlusUP1zV8UziXZ7QxVkJcvSBUInncH7aH2eatUE9RiK2dWC06FPUaVW2aTEvZXtYSp+VzEmhkvMvfSWcZAsWlUNG0EsAUAJ3MJEPpSwbz8WgY0xJmCHncZNXfCDYLFpkaXxpfWH3KL59yUWPzniUJpDg/YgNKsua8jb7eDExjerYrjFpqXGOxW1N2wMd1QoZYG3Xs/64NCjIcRnyocEMOph57kq/4tvyF2KqRtKrf4NLrig+NA2XlmtHnx5UzfrbN3F1TK5KL1QQE2uEG3PyeyjA2RgyimjWT+1coCYGtqFGaGXqAlYysrU8JozS4DWQUHPTLRjQ3ClizlF/gin0IvkzTWhT330iXHQhEWliSi19Qgp18yW0buDoXX4f9yHm6pLI0VHTMagR5fj1Zx4AxMqN+Wyd+EEeySEK3TyTcYOF0wnRSeWibCYXsaLG815eSlp/GzwbkK3xr58+JEhFQlBG0sGI3ikAUoTRqUlKheQuR27rdMfhWN1MkieFvdwGZPbFb1psYrCypayCsuPUXtRV3dEeLENQLHB0TXnGOyuSDEJT/WUe18bSc3dzBN27JU7yzZOunrXg4NLaZ4HKq5eQOnHu69BYHV2SxRqx55MDDgf4AFT9REk2BDhemcASjvJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chuanhua Han <hanchuanhua@xiaomi.com>

This series adds try_lock_next_vma(), a variant of lock_next_vma()
that never falls back to mmap_lock and skips a VMA it cannot lock, and
converts the BPF task_vma iterator to it.

In the discussion of the RFC "mm/mglru: walk page tables under per-VMA
locks" [1], Suren suggested a lock_next_vma() variant that does not fall
back to mmap_lock [2], and Lorenzo suggested modelling it on the BPF
task_vma iterator and naming it try_lock_next_vma() [3]. This replaces
the vma_start_read_rcu() helper from that RFC. Suren asked for these two
patches on their own [4], to see whether they fit his planned cleanup of
the VMA locking APIs. I'm happy to rework or drop them in favour of that
work.

try_lock_next_vma() takes the caller's vma_iterator and an end address,
is called under rcu_read_lock() and never drops it, so the iterator
stays valid across calls. It locks the VMA the iterator found with
vma_start_read() instead of looking it up again from the root. Since
vma_start_read() leaves RCU on failure, it takes a nested
rcu_read_lock() around it. This relies on commit 44926897b6c2
("mm/vma: drop mm asynchronously in vma_start_read()"), which is in
mm-hotfixes-unstable, so this series is based on mm-unstable with that
commit applied.

Once locked, the VMA is checked again. If it was detached, or no longer
covers the lowest address of interest, that range is looked up again.
If only its end moved, the iterator is moved to the new end. So only a
VMA that cannot be locked, or one mapped into a range already searched,
is missed. The BPF iterator already skips a VMA it cannot lock, so it
keeps that behaviour.

Patch 2 has the numbers. In short, a debugfs microbenchmark of only the
lookup and locking, over one-page VMAs (the worst case) on an
i7-14700, goes from 68 to 39 ns per VMA at 5023 VMAs (-43%), and
-38% to -45% across all sizes, with turbo on or off. Under KVM, a BPF
program that walks all VMAs of a task with bpf_for_each(task_vma) gets
about 37% faster at 5037 VMAs (504 -> 316 us per pass).

Testing:
 - Performance: the microbenchmark in patch 2 was run on bare metal
   (i7-14700), and the end-to-end BPF benchmark under KVM on x86_64.
   Both only cover the uncontended case.
 - Functional, on x86_64 under KVM: the BPF selftests iters/task_vma,
   bpf_iter/task_vma, task_vma_dead_task and find_vma pass with
   PROVE_LOCKING and PROVE_RCU, with no splats.
 - Stress, on x86_64 under KVM: a BPF program walks all VMAs of a task
   in a loop while 2 or 4 threads split and merge random VMAs with
   mprotect(). No splats, also with PROVE_LOCKING and PROVE_RCU. The
   iterator resumes at the end of the VMA it returned last, so if that
   VMA is merged with a neighbour in between, the next VMA returned
   overlaps it or even starts before it. This happens without the series
   too, at a similar rate: with 2000 VMAs and 2 writers, without
   lockdep, about 1 in 10000 passes with the series and 2 in 10000
   without it.

I used an LLM (Claude Opus 5.5) as an assistant throughout this
series. I have reviewed all of it, double checked the results, and take
full responsibility for it.

[1] https://lore.kernel.org/linux-mm/20261201131135.2914944-1-hanchuanhua@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com/
[3] https://lore.kernel.org/linux-mm/aw_fpcuaRgHvMhpW@gremlin/
[4] https://lore.kernel.org/linux-mm/CAJuCfpEWYUfVOYKGzvRJoEsb9ny1SczEg7zkgFRMwHw=cEc26w@mail.gmail.com/

Chuanhua Han (2):
  mm/mmap_lock: add try_lock_next_vma()
  bpf: use try_lock_next_vma() in the task_vma iterator

 include/linux/mmap_lock.h |  4 +++
 kernel/bpf/task_iter.c    | 44 +++------------------------
 mm/mmap_lock.c            | 62 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 70 insertions(+), 40 deletions(-)


base-commit: 7d1a16abe4cc5dccd21e3d6262e44433a5885d27
prerequisite-patch-id: 5dff458c923da4b2ce990cf4e1f009e7043d88bf
-- 
2.34.1


