Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C68B606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSJvU2CH
Received: by kanga.kvack.org (Postfix)
	id AC2826B05C6; Tue,  1 Dec 2026 21:35:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A736A6B05D2; Tue,  1 Dec 2026 21:35:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 93A986B0604; Tue,  1 Dec 2026 21:35:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 27DA46B05C6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:35:23 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id ACC99160185
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:35:22 +0000 (UTC)
X-FDA: 85497476484.05.1E9C278
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf08.hostedemail.com (Postfix) with ESMTP id EA8D516000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:35:20 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fSJvU2CH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796178921;
	b=c4ZnaFwyL6LbCtac9qXxzquhG3janQz4vds05iP0PRWcNYVk+aUFN5mVgTpCV6b7n+0F75
	Hnd14DxgldypBBiGW6v3/3ZLC8PWM3rggu6IJM5Iif2i8EnqS3cadYBo/U0DKJdYHupW+y
	fmqeTvEg+8WXQXi2Dt9WjqkNomBS8F4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796178921;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=fGFj/1CKw77FDNsA6i4gP/GtNHeQOiJNKuy2lM4LenU=;
	b=tAOtIu6fCSXftPryH428PbHybzWMwO5Z/D7iFaZRYE48AMwQeCjZFrAeP9U06+RSDo/YbK
	6aVKv0J5MEauGty3YBnnjgrfmgSD5tU5ygUEGSORwJH1iWbWd9QAoUFGXACoMLdqqig2lp
	uz9QQN/cdRqcddzY/xCHywgQdg7f7pg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fSJvU2CH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so128407535e9.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796178919; x=1796783719; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGFj/1CKw77FDNsA6i4gP/GtNHeQOiJNKuy2lM4LenU=;
        b=fSJvU2CHr/tdZSEkpk4CV506AWLb05panAokCTKPetcMsjCwfS4Q2bRemWXFMseUz0
         nGOS4l3Qr8BZBZ1OjOyOl7AM7DSkHCtOysug5ikxwlKwh6RgV4ZfUkOuMzW4quloJ/8o
         Kb5jGkyXOhvvAdUjppBgjVUqtbiGrmMF1xyn2eMcyX4gLqXQQ1UddBhf5yi5O1fTHzRO
         YeWsk/XhT+AMwuq4hJx6u/7yzjGR4ky8dLCOwToYY1AlLHj+TlDegJ9z3aOmNYKNdLTk
         OoET7MScMvNHBKPOK5BtZm92qPz3EXnYT4YVgF4Dsll7sfxYW2rAbK6U09NFNEMAz0UN
         Wc7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178919; x=1796783719;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGFj/1CKw77FDNsA6i4gP/GtNHeQOiJNKuy2lM4LenU=;
        b=vDw/ukkLhVPfsV473BHvoYBT7dFigYnGYPM8NZpxD0OVUjTi4T8HLCLmySYoyGzU5H
         DLPpFjNRcTmRYEILheC6fWaajPwWEj4fA8FCD9cVGZzUfFGhbxljE3vo9/x23yZrw9Rd
         8Z2oBawopaV1XKqf0ygLlr7A4tDwDxZvMOvM86pACAoV2qURPpHhWQTtGDdrG+vguoYD
         /nWRNPQxsRGpH8G3xRqmqJ4+QL6OeG4kMRnVpyA7ei3VMlLihGJq4FTrMKQ+BbG5SMLK
         1nPRz2UNKmW6SiXqDjxRehMjeAq8HSz1T5EN2pdYbzdhnm6hGll9UMv7GqeYgw9ZoMAV
         JLKw==
X-Forwarded-Encrypted: i=1; AL+hErEYNjHWjOMoXFUkYrfR4JxXYMVL5h9r+xZffD5XUXdpMLajqKp0V42QR2LAHjj07gp/ctQ2c8y1zQ==@kvack.org
X-Gm-Message-State: APuU4Z/aPkYh37n1UZSsVYYS+Sn061D9P5dH35IS3sRo9u3E9PXj0OUT
	zuWqzW4Rg9mZ+060Z96EZjBvuQ3/vWwWnuZsJ7c1ziUhhxcYW9JhBGeJ
X-Gm-Gg: AZFdTZdOywD32HYB426EIYs9Usuyb5i8R/Zc71MIAqr6Y46MvzIw60OFX1FnUoL3qwS
	J8sZ0L8IoGXjP3UCDdmaigdkIQuopUs5eQiyRA6eWBXWU6SA+JoE+g+TJJ75TGg6j2bxU9US5LS
	GtuoIfGV7rcEtSkAyGhR2VJL/i6wdSs8n1CB+vSQaao9c5TWrFme22Y4WiW2r1sGA3+ONx8dx0d
	f7GL/6Yr8mUcqgVs20Vk3+VTmBSwRv+UB9p5jVkY0lx/z4T5EJh5vvZmAynt73zZZ5/jpIXAJi2
	GL4gVNJLWv73JjdseuHuLPHQ1vceowtc3kgSId01WSg3fVLCRrwChoADIRRFYO9hRUUM15zBqwF
	XyPM4l1VDAQepcxN7d8PWozjifPRoOi4FCu8vqB2taONfAodwSPA3gfUvt9mwAtgYB7AnzWxUa9
	TfVTPIz0C5yJxwhEXzxQKJFbfGlvXzae7u5sATlvZReJTYzolhF4+aowr5RQ2nTlQ+8MaBrkMzy
	QZOQImF0UzJ6ZKzknglud6j7ZTC/2Gb8jLRIgE0iuuC7y7p6vY7D3B1EMWzLAZ8Er+8ByicF7FM
	i0dgVaT6D8+PILsTGxypWBUHE4W5HlWU6ygrMESATNcWkK4Adz5RwMcfE7SBIPd7W9ZKMNKGt/U
	CyLPccek1T/QQCgvWexvTqjqJavgjU4poa5uBEZeSpJLLQ3kxGnKJMUOVp5J2r9j3MBwtZMDhMP
	1IvW+FZzE43BTYL0FNb4At67oXYBXJAC0Y
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id 5b1f17b1804b1-4bb8880988cmr796949525e9.6.1796178919367;
        Tue, 01 Dec 2026 18:35:19 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a5c9-8d01-34fb-c870-a93e-3922.310.pool.telefonica.de. [2a02:3100:a5c9:8d01:34fb:c870:a93e:3922])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1056804345e9.2.2026.12.01.18.35.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:35:18 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Alexei Starovoitov <ast@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Amery Hung <ameryhung@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Swaraj Gaikwad <swarajgaikwad1925@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 0/2] bpf, mm: Avoid allocator deadlocks on PREEMPT_RT
Date: Wed,  2 Dec 2026 03:35:04 +0100
Message-Id: <20261202023506.35176-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pysmp8i8b565sp3yswrpwh4qfzsbqt48
X-Rspam-User:
X-Rspamd-Queue-Id: EA8D516000F
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796178920-375442
X-HE-Meta: U2FsdGVkX19209/9zNAh1p7cDPDyrRHxOYyOg4QnuzUM1Iqhw/yrC9TmcitL1LIHrKN0BeSVt7RA8mSvyk/cIqtOsweIsq6mroa812N84egXxHQVzwsEm6qS8l/nzxq33uKYlcn5YKvK3H20v6bDwr38AHM5blQb7q931Ae2f4z96UMULnAC5NFTwzlO+Y+DjnitRi3Oi6jlD9kEgaKgYhE1tsTw9x26SjrnWkqsm4baVczSuJCrW5JFegteDKzRU1iyY5Wj0Q7DZJI01XTdQ78vkk55uyBWgvgPpHp2jMIcTVs7eWqlZzr+Yz5JbzPvVPzwrTi1Ls+ocFNqiaI2Jn8cPfY++CLSEMyBoDcRnO/IGWdDyTr4hjf98yFXW/JUr574zqa6ahr9DwhnZIP/DviV07mrxBvybnJ0oz0/CnuGd8wRHKm9OZQ0WxC98+bK5Qv3dTJJ4k3qenTm2dz/LeRPKNrLfdJ84UaF0sdxHQ7LgVpMIfNXAR3sFn1WflFUNuPkNsz5jfweMZF5WCRzVWsjaD9Cpi9R0elSjJ4iBS1sAfHbQ8p8f+KiSY3ZCczxc/h+AiwpmsWLG2pTvxA11GT3f16JCbvWB80z+5rc/4vhauM923e9BT5QblTdZgYUgzr819P8QUPAV/ujJrTO0HVxF6c6BxoBVyFNrjtoAEzR68pT+a3LirE7oDhjYG5Wv4CtJ7XqNPgPF0V5AI9yqJhqvWqpvVmNU4y6Z6nxnfLB+zWK3S/tdBfhO8lRsDXIN1vZ7MhxWDqyaawr8FYcOA6NNBlDj+p7yrGpNZvmKjgVavcfGNhcHlavSdub6eMM6v5hanYbM/WEWxqyd3/EckTPgU8CJ5mWXuJ/9F1DC7uhACasHixreuMo4mK/YAndQO3QjCGHIMPwhgAOeDa618tvmWhroKoi29ElAIsNWKxQyMc4T8ZTsV0OMT+0YAAIuxtaCAg4EdZjeBRyO05
 cPjwEGrZ
 H/44627BGFbbAEgzgyhJt4+pN728jrV0kFUF1yZshNJMTV+356q9F1fYRXZ0l+0Z18/3XVgJsqbYAUtAtJe/2c4IV8bgpFMCzdZ//scpuyY53Qaj07HGHqj5kd+JAkYQy/e2PCGMxWyFQmcoI0L+kDYNGw/oAqyzTde4y9xqNOG7oX/Ptvn6f3oHayIWCKmVzv15O4/7TKggYpVejyRmkYH8lhO0kb1n/5Bk/OAJAVEy1Ppu6k0/hElUx6a/mHxZ0EA1xhjdjT1tdQeCxz5RK0X3ZF2f3wtG5d1IXXJYfHvyxyCPewgfMMhB/6TTXJBBLVmtbx+Fk/IYW1X8OwQQDJ9CHvKtm4afhN8ydcwiFNvmc2abQ4yO4XxWjT37LLo4KgWBD8vlPseWdnQEW4RlgwH8ZwmvZftcZT1p6gtqAQ7Ve/elhJ0azoMxtn38Ev1JsBjzDM7m6YuJB2WUWcOzl3i1kxPZ8cFMgMvITnbJoXOnpqc32M7Lr+dMCG3Ze9PK2+JdAHpLt2SCaM/knYf9kIhc/Zq1njhywKE79F6OrWIJxXEsk6FLOwUlhxtK2erT6zQ9AQUrc+oSpQU4S0iNaRZZVy9YXeziDjVU+rTWDKcPcPpLNHdpQPC3+00d41qXuGXzPUTlCa5gsRogqszH+1963YwlU5ZbyeU7JaJIxI9TyWq4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On PREEMPT_RT, a BPF program on sched_waking that creates task storage
can hang the machine. 

kmalloc_nolock() runs in try_to_wake_up(p) with p->pi_lock held and IRQs
off, and trylocks rtmutex-based slab locks. Unlocking one can wake p
and re-enter try_to_wake_up(p), deadlocking on p->pi_lock (confirmed in
GDB). Patch 2 has the details.

v1 restored v6.19's !preemptible() check in kmalloc_nolock(). Alexei
pointed out that this broke BPF arena on RT, which allocated range-tree
nodes (and a fallback page on fault) under arena->spinlock. v2 tried to
make rtmutex trylocks usable from there instead. Following Sebastian's
feedback, that approach is dropped.

This version moves the arena allocations and range-node frees outside
arena->spinlock first (patch 1), then restricts can_spin_trylock() to
preemptible context on PREEMPT_RT (patch 2). A held raw spinlock implies
!preemptible(), so the check does not need to identify specific caller
locks. This is deliberately a conservative RT-only guard rather than an
attempt to classify tracepoint contexts; non-RT is unchanged.

On PREEMPT_RT, the nolock allocation helpers now return NULL when called
with preemption or IRQs disabled. This restores the earlier RT
restriction for kmalloc_nolock() and extends it to alloc_pages_nolock()
(whose zone and PCP locks are also rtmutex-backed on RT);
free_pages_nolock() falls back to its deferred list. Sleepable arena
use, arena faults and preemptible BPF programs keep working. New
task-storage allocations from sched_waking and kprobes fail on RT, as do
arena allocations (and reservations, returning -ENOMEM) under an outer
bpf_spin_lock.

Patch 2 depends on patch 1 so arena does not break on RT. Both should
be applied in order, ideally through the same tree with subsystem acks.

Open questions:

 - Is !preemptible() in can_spin_trylock() on RT an acceptable tradeoff?

 - Non-sleepable bpf_arena_free_pages() under a bpf_spin_lock on RT now
   always fails to allocate the deferred-free span, retaining the pages
   until map destruction. Hardirq and NMI callers already behave this
   way, but because bpf_arena_free_pages() returns void, callers cannot
   detect or retry it. What would be the preferred way to preserve
   deferred freeing from these contexts?

 - kfree_nolock() on RT still trylocks the sheaves and memcg stock locks
   in non-preemptible context. This is outside the scope of the
   allocation-side fix here; would Harry's recent kmalloc_nolock()
   series be a suitable basis for addressing it separately?

Tested on x86-64 QEMU/KVM (4 vCPUs, v7.4-rc5):

 - RT + lockdep, sched_waking: circular lockdep splats in 2/2 unpatched
   v7.4-rc5 boots; none in 4 patched boots (2 targeted, 2 with the v1
   reproducer). No task-storage allocations succeeded on RT, as
   expected.
 - RT without lockdep, sched_waking + kmalloc-cg-192 churn (40 s): 0/16
   hangs on patched v7.4-rc5 (unpatched v7.4-rc3 hung 3/21 KVM and 1/12
   TCG).
 - Arena test (alloc, free, reserve, faults; single-thread and 4-thread
   adjacent ranges): passes on RT (4 prod, 2 lockdep) and !RT + lockdep
   (2 runs).
 - !RT + lockdep, sched_waking: 2/2 clean, every allocation succeeds.
 - Both commits build cleanly on their own with W=1 (RT lockdep, RT prod
   and !RT lockdep).

Assisted by an LLM.

v1: https://lore.kernel.org/r/20260919171443.90512-1-kmehltretter@gmail.com/
v2: https://lore.kernel.org/r/20261005070625.8871-1-kmehltretter@gmail.com/
pi_lock thread: https://lore.kernel.org/r/awbvek-HS3OJYJGF@thinkstation/
Harry's kmalloc_nolock series: https://lore.kernel.org/r/20261115-kmalloc-nolock-fixes-v3-0-9034dd4ecaab@kernel.org/

Karl Mehltretter (2):
  bpf: Move arena allocations and frees outside arena->spinlock
  mm: restrict can_spin_trylock() to preemptible context on PREEMPT_RT

 kernel/bpf/arena.c      | 129 +++++++++++++++++++++++++---------------
 kernel/bpf/range_tree.c |  80 ++++++++++++++++++-------
 kernel/bpf/range_tree.h |  15 ++++-
 mm/internal.h           |  10 +++-
 4 files changed, 159 insertions(+), 75 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.5 (Apple Git-154)


