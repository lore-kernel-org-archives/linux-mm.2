Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57913606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E0sNh1jT
Received: by kanga.kvack.org (Postfix)
	id 4DBDE6B00EF; Thu, 17 Dec 2026 01:55:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 48C9F6B05B1; Thu, 17 Dec 2026 01:55:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 37B6F6B05B2; Thu, 17 Dec 2026 01:55:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 130136B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:55:46 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 967511201DE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:55:45 +0000 (UTC)
X-FDA: 85552564650.18.BE27DD5
Received: from mta0.migadu.com (out-33.mta0.migadu.com [91.218.175.33])
	by imf10.hostedemail.com (Postfix) with ESMTP id 822E9C000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:55:43 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=E0sNh1jT;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.33 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797490544;
	b=lDhdwC1vYpqFkd6how/VeSbnqsJoL7yOQy9elicsVby2o/Fzq1tUYUg1UrD8szy2e0Tq4P
	iBpE+qQy+2qQbhJgz3uNHA3K3UJ0AQ1Qs49GtiVblrrsrZ+/iHpsbh1Xbf/G+TafORK7L8
	IxFF1x7PEuvAsnrxJHRenUUpsYnlUz0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797490544;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5TtU1+SkTibTMfqsIhxp3pGAr/dR5NTb7qoA5n+Oc8w=;
	b=Kq+2adKy/29jmJs8Qg3mj5Tq/ugT8Q2a4q62wOfdp4aDVxI9U5caVChCIULIwac4ZEvRgR
	dCaYquH472dzh8hLRMYHu13XA6ujzDACxcKfUUc2oeTWW2mY2ijOMpRgy8/jmB2govdUV9
	bi9onaS+UOn178VypClDZwxpySWV/J8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=E0sNh1jT;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.33 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ctz42hnGj/6ns1XGwxosrhNFrqhQjC8t3+RbkUkwgMI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797490542; v=1; x=1798095342;
 b=E0sNh1jToWIJocgaSQ6yy8D6k3eEGNmaJAsOKOSfzoyBYoZuSE3kRAit6pu4savnDH8IucRd
 oQYQSEz//qWG2znBHWUmwO31WxnMxHG9ouVzBgegedxqWX5lx3LLXGzAIJJNhiaiXFnUP3cMso9
 F0yHKcLhN7bJ5W1/xkpUze1o=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id d6faf72afebb7d8d;
	Thu, 17 Dec 2026 06:55:41 +0000
X-Mizu-Trace-ID: d6faf72afebb7d8d
X-Migadu-Flow: FLOW_OUT
From: Hui Zhu <hui.zhu@linux.dev>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	JP Kobryn <jp.kobryn@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>,
	davem@davemloft.net,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	KP Singh <kpsingh@kernel.org>,
	Tao Chen <chen.dylane@linux.dev>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Leon Hwang <leon.hwang@linux.dev>,
	Anton Protopopov <a.s.protopopov@gmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Tobias Klauser <tklauser@distanz.ch>,
	Eyal Birger <eyal.birger@gmail.com>,
	Rong Tao <rongtao@cestc.cn>,
	Hao Luo <haoluo@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Jeff Xu <jeffxu@chromium.org>,
	mkoutny@suse.com,
	Jan Hendrik Farr <kernel@jfarr.cc>,
	Christian Brauner <brauner@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Brian Gerst <brgerst@gmail.com>,
	Masahiro Yamada <masahiroy@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Paul Chaignon <paul.chaignon@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [RFC PATCH bpf-next v3 0/6] memcg_ext: dynamic memory.low protection requests
Date: Thu, 17 Dec 2026 14:55:11 +0800
Message-ID: <cover.1797488932.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: erc9s1mr8ft879radfqp8j71bd3os5tt
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 822E9C000C
X-HE-Tag: 1797490543-593460
X-HE-Meta: U2FsdGVkX1/9AAPZzkfeJPHfuCSiRcQKjurogQAs2cNWH/yDQsAGorVo7jo925I2P7fH5+2xrLfWiuWTCpDS10koz9pEq8pPYNaeEOqm0M1PptKY7LaMJkY6HnNeolNOVitUpf+5GCBbrCTYwkHthi8o9zdD9l5hwv0HB5AUJxOlNhywKwiFeSnGnAUB/qXxAtLJ3HqaA2pJVxAACqLVhCJfLlomeGd5e1Ue72c8ySnynhidwyUj8oZM8mai03dLVr0YzyNT0aAyxThD1OmasFNZMx7KsmVBvNpEf60uOv2nfkq+HB9fLGu2LdeDJ6jow8erqLh96101BTm17/FwW+ZpbyDEhVKhAGGhGKQMvqZVn+zCaK3peZ/pdhEcKFUU/1VEuLl7k4n5BczY+qclrJw4CYxP23BrIDR3OCQlrIKU9JgzqEA9n0nsd27WBhRrTXMeHIXPUiQz4k5IAzQooHI+2bLFSUZslIpxozw97Td4k/u/SpbcXI04DzivedjOtFr77C5WDrz3zJZW3AieyYt5p/aU+hF2kQCgh8HDY3OwRa59C6ctUyCLEX5nFVSaN3HoTSFoTBeSOa6YHKlZcLLAzghQffTg/5EPQd8vIZKzdghbH+Y1flVbCBEH5zqp8llXXqDD2TKjz3PN4XpClVhgimmfYT8NBLNYKqWfydDvAlFUhg/uduzM8UrzeE4TgMajNLMxnfv4IKnTD9Evuk/RhB89dk2Twm8wFHhkKixF9EEJumTPtEkXHf9aEg3+4+CQXjTbR+qJJKwYAyLHCwWPl5lrfisbEzQLZ3e0yc2Cg+ushzxLq+4i5jJyiffqJh0/ZZNr0UFB+96q1XuUSaI3USCddTgSVVvf0GbIBVzpDGSnJuVZhalprkSz2e7tqmjXCLLvf50FvvLa9t//d4kqd2E5oQBeCksbYNexnz6nqpp6qtOWt1jfMZYKaqFshwlZ6acYLEqb5PskVll
 ATHaGFAP
 8bGzHXteUD1q4kY9YtY/rGQ5F1Y3axzE7mbpa93O68vzLEABHEECjmQsEeuRGxjy/JqdCz39lE96Vmipx4hmtvTZT6xmZ37RoTNaCj0+a7jKgJYxmtsDjOjKD6yYFEksrY8icYHA/SRUG4fSO/bPEqehAgVkj/qd/dOqwssyd0H8akX8wHjgqtI4yLtH+j+37OT+hTaxo8NkY31BVnrzJdyK5yRd1aHdOSadr3b3ANAJ2La9qYPvm8RwheCbg2Pd0JZgrLgJSngcLYhlaeE7fQiF65bA/iediyMj9UtO7ukxMjEzl2t2PbdXflsbrL+5V4/hMf4/5VumOxAvHx0WtSfgN/cb5rdWviaJ+jjAyNfCKeWzCPtWJRX8TU6dxBE36aUWpyESi+AhL7JgBeBgxEBv2M7kJ42pAVo1dkScQVfkOhPC2w5D2xIZKHM+D3IZnid9OEyOFI0th9gnT0QudyWEvLlX+K1nIKJ238BgDev0K0Cww8RtSKFU1nnH2Z70gYvGqafo3igIXXcjgZv151d2PyVlNUYWxsvAfA3iQN8a8eeo6YbCpbwN1rhGUhKcUMpbV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

This is v3 of the RFC "memcg_ext: dynamic memory.low and memory.min
protection" [1].  It lets a BPF policy request memory.low protection and
be arbitrated like a write to memory.low, instead of deciding whether
reclaim skips the cgroup.  The design is unchanged from v2 [2]; v3
rebases onto current for-next, cleans up the commit messages and updates
the measurement.  For review convenience it bundles Shakeel Butt's
bpf_memcg_ops base [3] (patches 1-3) with the protection work.

The RFC let a policy skip reclaim for a cgroup whose usage was above what
its parent affords, bypassing the cap effective_protection() applies to
keep delegation safe.  The fix, from v2 and kept here, collects the
request before the effective value is derived and claims
max(memory.low, request), capped by the parent's effective protection and
shared among siblings by the same code as a declared value.  A request
moves protection within the parent's budget but cannot lift the subtree
above it.  memcontrol.h is untouched.  The callback now runs for every
memcg on every pass; with nothing attached a call is a page counter read,
a static key check and a comparison - measured at ~59k calls per 30s
window, 58ns each, 0.01% of one core.

The review asked why userspace cannot just write memory.low - the same
question Michal asked on the v7 thread [4].  The conclusion, substantiated
by the data below: deciding at the collection point protects the victim
far better than a userspace agent writing memory.low - even one polled as
fast as 1ms - and at a small fraction of its CPU.  Userspace can write
memory.low, but only between reclaim passes: direct reclaim examines
memcgs one at a time, and in a burst the working set is stolen within a
pass, before an agent can be woken, read, decide and write.  The in-hook
policy decides inside that pass and closes the window.

Here is how it was tested.  Three arms run the same policy on the same
evidence - the fall rate of the victim's memory.current, which reclaim
uncharges synchronously - and differ only in where the decision runs: U, a
userspace agent on a 5ms timer; B1, a bpf_wq callback on a 5ms timer whose
verdict the hook executes, the control for "the action runs in the kernel";
B2, the hook deciding from ctx->usage on every protection pass, the only
arm that claims something userspace cannot do.  The workload places a
victim A (32M file re-read on a 500ms pace, hooks attached), a filler B
(112M of file cache rewritten continuously) and a one-shot 64M anon burst
C under T (memory.max=160M, memory.low=64M, swap off); the metric is A's
pgsteal over a 30s window.  On QEMU 8 GiB, no swap, psi=1, kernel
7.4.0-rc4, 15 rounds in rotating order with a per-round sanity gate and
cache dropped between runs:

  pages stolen from A, median [IQR]
    B2 in-hook     1108 [897-1346]
    U  user        6297 [5690-7168]
    B1 bpf-poll    5153 [4590-5588]

B2 is 5.7x below U and 4.7x below B1 (Mann-Whitney p < 1e-5), with
complete separation: B2's worst round (1478) beat both other arms' best
(3564 / 3622) in all 15 rounds.  B2's whole in-hook cost is 0.01% of one
core, 2.6% of the userspace agent's CPU.  B1 polls in the kernel and is
still 4.7x worse than B2 - what matters is deciding at the collection
point, not merely running in the kernel.  Sweeping U's polling interval
(1/5/20/100ms) maps its latency/CPU frontier: even at 1ms U leaks 2384
pages at 386ms of agent CPU, which B2 beats (1108) at 1/113 of that CPU.
A PSI-poll trigger never fired: the victim stalls ~0.5ms/s, far below the
trigger, while the filler stalls 30-46ms/s, so PSI-on-the-victim cannot see
the theft.  The full method, protocol and raw rows are in the repository
[5]; this run's CSV and per-run logs are at [6].

memory.low is soft protection: reclaim can still override it when the
parent's max cannot be satisfied from unprotected supply (this run had no
such override storms).  memory.min, the hard guarantee, is out of scope.

Patches 1-3 are Shakeel Butt's base [3], included so the series stands
alone.  Patch 4 adds a prog_tests harness for the lock-holder sample.
Patch 5 is the core change: page_counter grows low_req, the claim becomes
max(low, low_req), and the callback moves to
mem_cgroup_calculate_protection() so the request is collected before elow
and recomputed every pass, with no cleanup on detach.  Patch 6 adds a
selftest checking one request against three parent memory.low budgets
(0/2M/16M): the effective value stays 0, is capped, or is granted in full
with reclaim skipping the victim.

[1] https://lore.kernel.org/all/cover.1793086858.git.zhuhui@kylinos.cn/
[2] https://lore.kernel.org/all/cover.1794393349.git.zhuhui@kylinos.cn/
[3] https://lore.kernel.org/all/20260921192559.2619635-1-shakeel.butt@linux.dev/
[4] https://lore.kernel.org/all/cover.1779760876.git.zhuhui@kylinos.cn/
[5] https://github.com/teawater/memcg-async-reclaim/tree/memcg_ext_20261109
[6] https://github.com/teawater/memcg-async-reclaim/tree/memcg_ext_20261109/log/run-20261216-064618

Hui Zhu (3):
  selftests/bpf: add a prog_tests runner for memcg_ops_lockholder
  memcg_ext: arbitrate low protection requests like memory.low
  selftests/bpf: Add bpf_memcg_ops protection test

Shakeel Butt (3):
  memcg_ext: add cgroup-attached bpf_memcg_ops
  memcg_ext: allow BPF to defer memory.high enforcement
  selftests/bpf: add a cgroupfs lock-holder bpf_memcg_ops sample

 MAINTAINERS                                   |   1 +
 include/linux/bpf-cgroup-defs.h               |  21 +-
 include/linux/bpf-cgroup.h                    |   5 +-
 include/linux/bpf.h                           |   2 +-
 include/linux/bpf_memcontrol.h                | 157 +++++++++
 include/linux/cgroup.h                        |   7 +
 include/linux/page_counter.h                  |   8 +
 include/linux/sched.h                         |   4 +
 mm/bpf_memcontrol.c                           | 271 ++++++++++++++-
 mm/memcontrol.c                               |  61 +++-
 mm/page_counter.c                             |  51 ++-
 .../bpf/prog_tests/memcg_ops_lockholder.c     | 309 ++++++++++++++++++
 .../bpf/prog_tests/memcg_ops_protection.c     | 297 +++++++++++++++++
 .../bpf/progs/memcg_ops_lockholder.c          | 222 +++++++++++++
 .../bpf/progs/memcg_ops_protection.c          |  82 +++++
 15 files changed, 1482 insertions(+), 16 deletions(-)
 create mode 100644 include/linux/bpf_memcontrol.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c
 create mode 100644 tools/testing/selftests/bpf/progs/memcg_ops_lockholder.c
 create mode 100644 tools/testing/selftests/bpf/progs/memcg_ops_protection.c

-- 
2.43.0


