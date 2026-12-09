Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D31F606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZIYDsmyH
Received: by kanga.kvack.org (Postfix)
	id 252B76B05BB; Wed,  9 Dec 2026 13:33:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1DBF16B05BC; Wed,  9 Dec 2026 13:33:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 082496B05BD; Wed,  9 Dec 2026 13:33:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BDC036B05BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:07 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8A75DC04F0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:02 +0000 (UTC)
X-FDA: 85525291404.05.9DFC5B1
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf09.hostedemail.com (Postfix) with ESMTP id BE53F140015
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:00 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ZIYDsmyH;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of 3254ZawcKCN4BGARDONGOOGLE.COMLINUX-MMKVACK.ORG@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3254ZawcKCN4BGARDONGOOGLE.COMLINUX-MMKVACK.ORG@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841180;
	b=LQ9sjeFqdNrFiEb/yKYQIlx2/KlbwolDHojwdvc64wnyBeEOpNtAd/hwvHo6MOzQJH3AnV
	VfkFvxicnvdDp40wuCim1XXH1766acHWVKj9AFUftWXKHFD8OydyAUOzesrSYMDuCEXOpe
	fOXo2UB8mszt4U2oh2kflBDZvByo7wU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841180;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=WhRT6zF0vjvfnzoRCQAhKmAmQ3ZkEFOnzKDeEhQfj0A=;
	b=dsrSQ556vXlQzGZa+PXAuk8jMs8D8jfBYeH/Yaw7jOYxWZDU1vMu7qXksGf9cOpK2lfSrZ
	raQBhm87LQ7QC9PDopqnd5qsjmPa8GV6BKX9vGDfmV3GXTvxt6l/LXtk5NUuyGMsX6W5RT
	TVGNk/KpwW/isVvS7qkFviWKRdF19Sg=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ZIYDsmyH;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of 3254ZawcKCN4BGARDONGOOGLE.COMLINUX-MMKVACK.ORG@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3254ZawcKCN4BGARDONGOOGLE.COMLINUX-MMKVACK.ORG@flex--bgardon.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ea2c058e67so1597876b6e.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841180; x=1797445980; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhRT6zF0vjvfnzoRCQAhKmAmQ3ZkEFOnzKDeEhQfj0A=;
        b=ZIYDsmyHA4/bZLPIESc5mJ/4eBWLCIfjrsq2XBCEnNuFmpLmV464KouuBQ4MRCNJQb
         xZfsw726zDCkz5sO9fZjpQptSk+4DHS9W15FnL9M5Ab9kE5XLTrNhYolQ7TEEFLvbQX8
         hAVQMAduiJ0lvK3XyiViBG4L51VuAYGYgvY3OD0b8+VVVlkEqGj3Sy67TRevC4k9hiWQ
         qB8dImctZjdNQp7qnTl3ROpqE53CxYk6ib5S25yebXDqPCdnVfutfaBKndn7fU7hUDPe
         qyZM4vqhDPYPLzEkcY93t1RK1TeiRzYv/OYIrwiBibbHM+nAvUlKmwXiX8HkUQ2AFKzd
         GvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841180; x=1797445980;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WhRT6zF0vjvfnzoRCQAhKmAmQ3ZkEFOnzKDeEhQfj0A=;
        b=ewdQxZ8VD6XdYjsX9f7xSbw6sFVnyo3pv7u0IXwi8DEjvkDOGwBgvg9L/C/jJV2IlH
         Khqw8N3MFFa8CrFeQzmPu9Kd+RNNDopn987zc5tdeFUO9tZreqMvoQEUdYb7xld+3ITK
         EZTOV4EXLHkjFP0UOJr1kuYNEQyzmFAmLfvMJT+XQ2Aq8UfzqUHcNZQ0PPkNMVFf4tD8
         m+sq5oGkdQWRyQgOxxsIn1db59cl4koGEelj6gGHAGWSWzegfCYDBWFSohvbvfgPqQ9n
         Yt21WTEZvr8oduzDOtXn8/+D1s/D0Y9QVUTxY6r7o0RisVBNWLinZB3NoDAsR7BxqUc8
         Aubg==
X-Forwarded-Encrypted: i=1; AL+hErGAps/dUlP3ysAu6xlWtzc7wY9En3CUyVH1UMiZCZ9A82qvxnKyWNMqr2N7RR6ac9VgSiXJjQUn+A==@kvack.org
X-Gm-Message-State: APuU4Z8H3bEun4dIEua/UOau6zz2ByHOh+NVEXPccI7reQnnxLzGVcFj
	+mnFxo3ilZpVGjqj9GRdPxw1gjXVpWhkP/5/CrWu3mzvx69Q+pReDkhLppt2pklSs4ZfwHCDNTe
	0BVzXKEhs0A==
X-Received: from ilbdx6-n2.prod.google.com ([2002:a05:6e02:4206:20b0:54f:8d15:4dbc])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4fd2:b0:573:b907:d551
 with SMTP id 5614622812f47-57f93b485f8mr2919296b6e.6.1796841179347; Wed, 09
 Dec 2026 10:32:59 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:19 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-1-bgardon@google.com>
Subject: [PATCH bpf-next v5 00/13] mm: BPF OOM
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 8j3etj9tomhfy45ph69ak941y3tabdso
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BE53F140015
X-Rspamd-Server: rspam07
X-HE-Tag: 1796841180-783034
X-HE-Meta: U2FsdGVkX19s5q2FiNLQNB/SXzQFzHdyBx6MU8b21E4uJQhUO9FrAZ1N0QLvew/oTAPgJ8W4UMI3M/PDehVKtrF37swvS03JhzGGXxhYoQPEkUsZCBC2MM2aGILaDKgk3q8qB2runuCvNA+5/CgJjtTY1JyeQA7qGs65qmAc/0IGWm7psvkdI0Wt0dZis7iq4ukVfoKNtItVoah/lK7g+m4xvy9OCJ062Hpo00qwh/+e80VHQB6x7BJoBn82/CHwJ5Cg6lPHaHrurejoGp7U2nrNCoQt4Of4Bcd96KJfE4jkpbxUkkNnZRCohGGw4l7FOUD7Y+Yrq+hoNhQS5+K9Qwmp7bDycPfT6+7TmjoTZH5VyCk6XmwCjBRf0r4fvKfySmKCvbaKFvnjf/bkkL0iuuz5AOG8NZb5+2C/payVCv6+elxBeB608EEZNDjaLdRIoYu1hL0k9tK3CHHGdWKdtGaqkW6caWCDsC8/+t4/mj6HuotdgnfzOYWtEd22KCjHhLKx/zoO+67n04F4X2MJ6S9r6zEfhQ3xzr7T1750u21vipdNjBk10v4HshKGoAu/HSpRSgWgsfDvGP5v8SdVrd+9nEi/52mPOmug2yvubUvgEi28E+7QPmYASjNWKzQzVI+LTLD6pAdCOOZRYFjlLOrSVw09cOCzOrkIDDTWVFcNt3zPjFnJyYrkWf5TwWni1gtH4JgZDdLLZ6cWT/3YscoiVPpMyjig/iJ3rTjtJeoDlLXXHX5PVACcXxC5pOzIqfXx9m/PhaCprorwYUGEGAMTbXtISxXugRpwFKfid1eb1lRjoCUkW4zE6mnCJ8d97sRhxpYkfXCMLoNbOgchUnEhsVyudC6+AmVMM9q6Ho6iZdunsw7VuWLYwKSRNf1q27Ol1LNuFXWqcoIJVzJRdBwl3uF7wX/Y59LW8ucWEuVnhLPpg/zbL59W2r5r9VVo4rWcuMCctmQ+mNawTj4
 SEsDYRK5
 g4uAqmiLJ0nCQmrE0WudcR6yqvvRmaA48DK3y53xlfrYjhr812vvRX0lKw9A8DOBuGmva+0KmGDF9MZH7sFrFJm6YnSfCIR0hVtSD9YH7KOZ16rNPWRyQstYqlfjde5VA7L9Vy29YnDebcuMMgRnzeoBmbyrLz1zl/YbmweM87CUJQkbvbMGpLFWA6X/5YL7IJNuUDNPqU7txd6ZuMm7yrthPA+bgSnayGOeVCFM+Ml31A2JEa1SGJ9Zh6jWgtbnAnLUR47Rd96chMQJwTgTZUnKzPODdwxraLYViG46PAIcQkos5O/1So7gW7ApaFqXDnAaR6mxUwYA9Hw54ZNW9EdTniKphfeezHHqn9Lcs1C1EgA/F3ZQtGeLP7ojZL70BqXjY+P/Rvmx8BRseLSe+hlxIa+RntyvfUzwlc8Qa03P+zno3W1HBjxEfYHsEJYYLM1tvQkrVAKG0ZAHOXIRJbs+RRkaFy66hDn8cz1a5UUtgXtZ3wEOLWUdxhtvPsf9pWUzuHneyyMbOOuoMk4tKneU2WLKOmS5x/D11UJDsbJAoCHr8U6X5bzZe54dnvfnlh0H8XQcCvyZeBfU+ly0OorTYkTHds3YQC6WO6aI+bKL7trILQpcqT30ut+enWpO0TsImKU5aPCDjxsXIENhHdNbs0cwn9reOHFrfKKf1emL3i0IJBhafulV/U+Gu9uGMyo1R6spe2xKEjZ0ZSb+9v03jCEx/9ptB4pM1qx/T325xITvZ+9QDwqC3gMCedekrFRq9KADOBUlkvS8yGo2j3b/IR+05FILNtBIo10AUuMWZoJYm8QG3UARckdMWNb20wxkSGmebFnUC9wH99XPfACww8L6HelXwSlVqBZ6+Q/xmDyhPW1zvRJVzIpJVfrWWhvOuKWXN/75M6qWN3L3OEF13SwBrwXJJ7Szk3TyLB9qayRVSUhZ7qR2uE8Rzz+4vPIPnhVsOiv3IrNMFz9Dx4Krxv9/u
 ic83yNx1
 3qdARTgVBqr5XP11bpCiTSvr7OlMEg+jovZqkgTGJ+ZV9wdzBPfSzKzqiRIIIHmlMyZQiKoz28iURsDF5V83d4QkOJDCdN5+y4txc22SuWxbBBIr9ZCHgsAy6sKGr1jozC08MExOqtYo209uuQ62jHTS/5akiKP4Ak7K41wiF1sRv67+wdto/Or2IinHRcA0Z5JTXgRBpJfdz/ObvEB6ew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for reactive BPF OOM handling, and a
built-in systemd-oomd style policy.

Note: To keep this series manageable, I split off the proactive OOM
pieces:
 - bpf_mem_cgroup_raise_max()
 - bpf_out_of_memory()
 - PSI tracepoint integration
 - Proactive free memory threshold policy
into a separate follow-up series. This series covers only the
BPF OOM struct ops foundation and a built-in reactive policy.

Motivation
----------

OOM handling must strike a balance between reliability, so as not to get
stuck, and flexibility, so it handles specific workloads well.

The in-kernel OOM killer does not make good enough decisions to be
relied on when hosts are intentionally overcommitted. Shakeel put it
well in his reply to the v4 cover letter:

  "The current kernel OOM killer is conservative by design. It acts only
  when reclaim fails, and then it only knows processes, not workloads.
  This can keep the system in an unusable state for hours and may kill a
  random process of a potentially higher-priority workload."

To work around that, many (Meta, Android, Google, etc.) have moved to
userspace OOM daemons such as oomd [3], systemd-oomd [4], and lmkd,
which better understand workloads and cgroup hierarchies. However, under
the very conditions they are meant to protect against, userspace daemons
stall. Again, from Shakeel:

  "With the push for aggressive overcommit, they are reaching a breaking
  point. At Meta, we see oomd stuck in memory reclaim in syscalls and
  heap allocations, and stuck behind global locks like cgroup_mutex and
  kernfs_rwsem. It gets stuck exactly when it is needed. Today we need a
  reliable OOM killer with the same flexibility and high-level knowledge
  as userspace OOM killers."

Moving OOM policy to BPF stops the OOM handler from getting stuck and
makes it easier to enlighten. Past attempts to add more OOM heuristics
to the kernel [1][2] showed that victim selection depends heavily on
workload mix, NUMA topology, and cgroup hierarchy layout. In other
words, there's no one-size-fits-all solution. Exposing a cgroup
struct_ops interface (CGROUP_OOM_OPS / struct bpf_oom_ops) creates
flexibility while keeping the existing kernel OOM killer as a simple,
reliable fallback.

This series, part 1 in a larger effort, delivers BPF for reactive OOMs
and lays the foundation for proactive OOM handling.

To make BPF OOM immediately usable without requiring clang or kernel
sources on target machines, patches 8-12 provide a built-in
systemd-oomd style policy compiled as an lskel. It is disabled and
unloaded by default, can be enabled at boot via
bpf_preload_oomd.enabled=1 or at runtime via
/sys/module/bpf_preload_oomd/parameters/enabled, and can always be
overridden by user-loaded bpf_oom_ops policies.

Series Overview
---------------

- Patches 1-3: BPF preparation
  - Mark struct oom_control::memcg as TRUSTED_OR_NULL
  - Fix a -Wunused-value warning in the !CONFIG_BPF_SYSCALL
    register_bpf_struct_ops() stub
  - Add an is_kfunc_allowed() verifier hook for struct_ops programs
- Patches 4-7: Core reactive BPF OOM infrastructure
  - CGROUP_OOM_OPS struct_ops
  - bpf_oom_kill_process() kfunc
  - Cgroup hierarchy handling selftest
  - Verifier negative tests
- Patches 8-12: Built-in systemd-oomd style BPF OOM policy
  - Kernel-internal cgroup struct_ops attach helper
  - Standalone policy source under
    kernel/bpf/preload/oom/reactive-systemd-oomd/
  - Generated little/big endian lskel headers
  - Lazy-loaded bpf_preload_oomd loader with bpffs map pinning
  - User/built-in selftests
- Patch 13: Documentation/bpf/bpf_oom.rst.

Base Tree, Testing & Tooling
----------------------------

This series is based on bpf-next/master (commit c846c98451b9), which
provides struct_ops support in light skeletons (commit 466ae6570ce8).

Testing:
- Built with LLVM=1, CONFIG_WERROR=y, CONFIG_PROVE_LOCKING=y, and
  CONFIG_DEBUG_ATOMIC_SLEEP=y.
- Ran BPF OOM selftests in virtme-ng (--cpus 4, --memory 4G) via
  test_progs -t oom across oom, oomd (user_oomd and builtin_oomd), and
  oom_neg (3 verifier rejection subtests) with zero lockdep,
  atomic-sleep, or kernel warnings.

Gemini was used to help implement the built-in lskel policy loader,
split the proactive series, address v4 review feedback, run
pre-submission reviews, and draft this cover letter and v5 changelog.
Everything has been reviewed and verified by hand.

[1]: https://lwn.net/ml/linux-kernel/20230810081319.65668-1-zhouchuyi@bytedance.com/
[2]: https://lore.kernel.org/lkml/20171130152824.1591-1-guro@fb.com/
[3]: https://github.com/facebookincubator/oomd
[4]: https://www.freedesktop.org/software/systemd/man/latest/systemd-oomd.service.html
[5]: https://lore.kernel.org/all/20260917200542.3689605-1-ameryhung@gmail.com/

---

Changelog
---------

v5:
  1) Split off proactive OOM patches (bpf_mem_cgroup_raise_max(),
     bpf_out_of_memory(), PSI tracepoint integration, and proactive free
     memory threshold policy) into a separate follow-up series to make
     this reactive series smaller and easier to review.
  2) Added a built-in systemd-oomd style BPF OOM policy under
     kernel/bpf/preload/oom/reactive-systemd-oomd/ using precompiled
     light skeletons, with a lazy-loaded bpf_preload_oomd loader
     (disabled/unloaded by default; enabled via
     bpf_preload_oomd.enabled=1 or sysfs) and bpffs map pinning (Alexei
     Starovoitov).
  3) Extracted cgroup_bpf_struct_ops_attach_cgroup() so built-in cgroup
     struct_ops policies can attach to the root cgroup without
     overloading target_fd == 0 in UAPI.
  4) Added is_kfunc_allowed() hook to struct bpf_verifier_ops (split
     into a standalone prep patch) and rejected sleepable/dual-mode
     kfuncs in non-sleepable bpf_oom_ops callbacks, with dedicated
     verifier negative tests.
  5) Fixed -Wunused-value warning in the !CONFIG_BPF_SYSCALL
     register_bpf_struct_ops() stub.
  6) Deduplicated test_oomd.c to include
     kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c directly
     and added the builtin_oomd selftest subtest.
  v4: https://lore.kernel.org/all/20261202210415.517651-1-bgardon@google.com/

v4:
  1) Taken over from Roman Gushchin by Ben Gardon.
  2) Rebased on top of cgroup struct_ops attachment infrastructure.
     (commit 369d9dcd8fb8, Martin KaFai Lau, Amery Hung [5]) Dropped custom
     cgroup struct_ops link patches, adopted CGROUP_OOM_OPS.
  3) Dropped mem_cgroup_get_from_ino() and read_cgroup_file() selftest
     helper patches (both merged upstream via Shakeel Butt and Jiayuan
     Chen), and split the standalone libbpf -ENOMEM bugfix out to target
     the bpf tree separately.
  4) Dropped bpf_task_is_oom_victim() kfunc in favor of reading
     task->signal->oom_mm directly (Matt Bobrowski, Alexei
     Starovoitov, Michal Hocko).
  5) Dropped oc->bpf_memory_freed dual-reporting check so handlers can
     return > 0 to back off while a previously selected task exits
     (Michal Hocko); treat only positive return values as handled so
     negative errnos delegate cleanly.
  6) Bypassed bpf_handle_oom() on SysRq-triggered OOMs (is_sysrq_oom(oc))
     so SysRq-f remains an unconditional failsafe (Michal Hocko).
  7) Hardened bpf_oom_ops: added .validate requiring
     handle_out_of_memory, validated ops->name with bpf_obj_name_cpy(),
     switched bpf_oom_func_proto() from tracing_prog_func_proto() to
     curated bpf_base_func_proto(), walked offline cgroups up to the
     nearest online ancestor, added lockdep_assert_held(&oom_lock), and
     encapsulated sleepable RCU Tasks Trace helpers in
     include/linux/bpf-cgroup.h.
  8) Hardened bpf_oom_kill_process(): switched to find_lock_task_mm()
     with MMF_OOM_SKIP and OOM_SCORE_ADJ_MIN checks under task_lock(),
     enforced oc->memcg hierarchy containment via
     mem_cgroup_task_in_hierarchy(), and fixed
     bpf_oom_kfunc_filter() to check set membership with default-deny
     (Martin KaFai Lau).
  9) Hardened bpf_out_of_memory(): registered directly on
     BPF_PROG_TYPE_SYSCALL and BPF_PROG_TYPE_TRACING (restricted to
     BPF_TRACE_RAW_TP on btf_trace_psi_avgs_work_tp under
     CONFIG_PSI && CONFIG_BPF_EVENTS), moved BPF_OOM_FLAGS_ALL outside
     enum bpf_oom_flags, added oc->bpf_declared to prevent panic() and
     sysctl_oom_kill_allocating_task, clamped oc->totalpages in
     constrained_alloc(), normalized root_mem_cgroup to NULL, rejected
     dying memcgs, and accounted MEMCG_OOM.
  10) Switched psi_avgs_work from TRACE_EVENT() to bare DECLARE_TRACE()
      (psi_avgs_work_tp) to avoid exporting a pointer-only tracefs ABI,
      added include/trace/events/psi.h to MAINTAINERS, and guarded
      psi_group::cgroup_id with CONFIG_CGROUPS.
  11) Generalized selftests for parallel/multi-CPU execution (serial_test_*,
      pipe-synchronized pre-allocation without cgroup freezing, SIGKILL
      and runtime PSI checks).
  12) Added systemd-oomd style BPF OOM policy selftest (Alexei
      Starovoitov, Roman Gushchin).
  13) Added bpf_oom_proactive_kill() for proactive OOM prevention without
      select_bad_process() fallback or dump_header() noise, with selftest
      and negative/verifier kfunc tests.
  14) Added bpf_mem_cgroup_raise_max() kfunc in mm/bpf_memcontrol.c for
      non-destructive memcg limit expansion during OOM (Michal Hocko),
      with cgroup v2 and v1 support and selftest.
  15) Added Documentation/bpf/bpf_oom.rst (Michal Hocko, Matt Bobrowski,
      Hao Ge).
  v3: https://lore.kernel.org/all/20260127024421.494929-1-roman.gushchin@linux.dev/

v3:
  1) Replaced bpf_psi struct ops with a tracepoint in psi_avgs_work() (Tejun H.)
  2) Updated bpf_oom struct ops:
     - removed bpf_oom_ctx, passing bpf_struct_ops_link instead (by Alexei S.)
     - removed handle_cgroup_offline callback.
  3) Updated kfuncs:
     - bpf_out_of_memory() dropped constraint_text argument (by Michal H.)
     - bpf_oom_kill_process() added check for OOM_SCORE_ADJ_MIN.
  4) Libbpf: updated bpf_map__attach_struct_ops_opts to use target_fd. (by Alexei S.)
  v2: https://lore.kernel.org/all/20251027231727.472628-1-roman.gushchin@linux.dev/

v2:
  1) A single bpf_oom can be attached system-wide and a single bpf_oom per memcg.
     (by Alexei Starovoitov)
  2) Initial support for attaching struct ops to cgroups (Martin KaFai Lau,
     Andrii Nakryiko and others)
  3) bpf memcontrol kfuncs enhancements and tests (co-developed by JP Kobryn)
  4) Many small-ish fixes and cleanups (suggested by Andrew Morton, Suren Baghdasaryan,
     Andrii Nakryiko and Kumar Kartikeya Dwivedi)
  5) bpf_out_of_memory() is taking u64 flags instead of bool wait_on_oom_lock
     (suggested by Kumar Kartikeya Dwivedi)
  6) bpf_get_mem_cgroup() got KF_RCU flag (suggested by Kumar Kartikeya Dwivedi)
  7) cgroup online and offline callbacks for bpf_psi, cgroup offline for bpf_oom
  v1: https://lore.kernel.org/all/20250818170136.209169-1-roman.gushchin@linux.dev/

v1:
  1) Both OOM and PSI parts are now implemented using bpf struct ops,
     providing a path for future extensions (suggested by Kumar Kartikeya Dwivedi,
     Song Liu and Matt Bobrowski)
  2) It's possible to create PSI triggers from BPF, no need for an additional
     userspace agent. (suggested by Suren Baghdasaryan)
     Also there is now a callback for the cgroup release event.
  3) Added an ability to block on oom_lock instead of bailing out (suggested by Michal Hocko)
  4) Added bpf_task_is_oom_victim (suggested by Michal Hocko)
  5) PSI callbacks are scheduled using a separate workqueue (suggested by Suren Baghdasaryan)

RFC:
  https://lwn.net/ml/all/20250428033617.3797686-1-roman.gushchin@linux.dev/

Ben Gardon (8):
  bpf: fix -Wunused-value warning in register_bpf_struct_ops() stub
  bpf: add is_kfunc_allowed() hook to struct bpf_verifier_ops
  selftests/bpf: Add verifier negative tests for BPF OOM ops
  bpf, cgroup: add kernel-internal cgroup struct_ops attach helper
  bpf, preload: add systemd-oomd style BPF OOM policy source
  bpf, preload: add generated lskel headers for BPF OOM policy
  bpf, preload: add bpf_preload_oomd loader and bpffs pinning
  Documentation/bpf: Document BPF OOM handling and kfuncs

Roman Gushchin (5):
  bpf: mark struct oom_control's memcg field as TRUSTED_OR_NULL
  mm, bpf: introduce BPF OOM struct ops
  mm, bpf: introduce bpf_oom_kill_process() BPF kfunc
  selftests/bpf: Add BPF OOM struct ops test
  selftests/bpf: Add systemd-oomd style OOM policy test

 Documentation/bpf/bpf_oom.rst                 |  117 ++
 Documentation/bpf/index.rst                   |    1 +
 MAINTAINERS                                   |    3 +
 include/linux/bpf-cgroup-defs.h               |    1 +
 include/linux/bpf-cgroup.h                    |   25 +-
 include/linux/bpf.h                           |    6 +-
 include/linux/bpf_oom.h                       |   44 +
 include/linux/memcontrol.h                    |   20 +
 include/linux/oom.h                           |   17 +
 kernel/bpf/cgroup.c                           |  148 +-
 kernel/bpf/inode.c                            |   61 +-
 kernel/bpf/preload/Kconfig                    |   13 +
 kernel/bpf/preload/Makefile                   |    4 +
 kernel/bpf/preload/bpf_preload.h              |   16 +
 .../bpf_preload_reactive_systemd_oomd.c       |  244 ++++
 .../oom/reactive-systemd-oomd/.gitignore      |    1 +
 .../oom/reactive-systemd-oomd/Makefile        |   67 +
 .../preload/oom/reactive-systemd-oomd/README  |    5 +
 .../oom/reactive-systemd-oomd/oomd.bpf.c      |  555 +++++++
 .../preload/oom/reactive-systemd-oomd/oomd.h  |   30 +
 .../oomd.lskel-big-endian.h                   | 1289 ++++++++++++++++
 .../oomd.lskel-little-endian.h                | 1290 +++++++++++++++++
 kernel/bpf/verifier.c                         |   28 +
 mm/Makefile                                   |    3 +
 mm/bpf_oom.c                                  |  214 +++
 mm/oom_kill.c                                 |  117 ++
 tools/testing/selftests/bpf/Makefile.skel     |    3 +
 tools/testing/selftests/bpf/config            |    2 +
 .../selftests/bpf/prog_tests/memory_holder.h  |  158 ++
 .../selftests/bpf/prog_tests/test_oom.c       |  222 +++
 .../selftests/bpf/prog_tests/test_oom_neg.c   |   12 +
 .../selftests/bpf/prog_tests/test_oomd.c      |  408 ++++++
 tools/testing/selftests/bpf/progs/test_oom.c  |  132 ++
 .../bpf/progs/test_oom_fail_ops_dual_mode.c   |   23 +
 .../bpf/progs/test_oom_fail_ops_sleepable.c   |   24 +
 .../bpf/progs/test_oom_fail_syscall.c         |   15 +
 tools/testing/selftests/bpf/progs/test_oomd.c |    2 +
 37 files changed, 5268 insertions(+), 52 deletions(-)
 create mode 100644 Documentation/bpf/bpf_oom.rst
 create mode 100644 include/linux/bpf_oom.h
 create mode 100644 kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/.gitignore
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/Makefile
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/README
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.h
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.lskel-big-endian.h
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.lskel-little-endian.h
 create mode 100644 mm/bpf_oom.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/memory_holder.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd.c


base-commit: c846c98451b96c2e3f0e7f792f7b3424b3b03479
-- 
2.56.1.987.g2ec0ab4260-goog

