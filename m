Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11F5B606A33D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m5satTdb
Received: by kanga.kvack.org (Postfix)
	id 084FE6B00EF; Wed,  2 Dec 2026 16:04:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00F506B05B1; Wed,  2 Dec 2026 16:04:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E190D6B05B2; Wed,  2 Dec 2026 16:04:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A4ED56B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:22 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 167B0C04FB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:22 +0000 (UTC)
X-FDA: 85500271164.15.483DCB7
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6251620012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:20 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=m5satTdb;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 30ocQawcKCIMinhykvunvvnsl.jvtspu14-ttr2hjr.vyn@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=30ocQawcKCIMinhykvunvvnsl.jvtspu14-ttr2hjr.vyn@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245460;
	b=Ihbdon/GYhVl5EYd6PDeDwIZRa8K4GUgS1moQPALECujPLTqzf7qucgo0Xmyd4YEoYeu8s
	9WYPZQBRJiNUcsOjtthrSd41ab8hphUw03JMBVNAn4/Z++S0Ikvi5kY1UNKckhK2U9FJ/N
	7W04qEzFOncB1B99Qs18RNx9k/ulWB0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245460;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=QNZI17mDOdo6WEUcc15Rhg+NFlB7qgT8+Ggv1+EHWxI=;
	b=uHG7lQ7MRLv6mMHeVfc3Cj13H9PjDtVvYEWgXW2UUCSNQaUOU7tttQZAfwEYRR270narcX
	KRgcSHZMRRqvfFsr4NywGSsitb6cwyPEKPu/N4I2gGAKz8IeRLK7kwoweXGPP7BfG6K9kr
	jneEjxhALACcceAeVhmesyvrN2tfnos=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=m5satTdb;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 30ocQawcKCIMinhykvunvvnsl.jvtspu14-ttr2hjr.vyn@flex--bgardon.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=30ocQawcKCIMinhykvunvvnsl.jvtspu14-ttr2hjr.vyn@flex--bgardon.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57289376805so12283619b6e.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245459; x=1796850259; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QNZI17mDOdo6WEUcc15Rhg+NFlB7qgT8+Ggv1+EHWxI=;
        b=m5satTdbfLFh4HZocrGZyRGahGlFplM9u8ae97AuMch+LeeWL07RfRqcSSUnK1CFz4
         J+y+7V2lPWfSiKJOJI5I3DfL/FiuuoZe7EGXnY851Ig5wQ22hIzB9ANCDxP7Kr6R38jO
         YUFU0/Lcq1li75pfU+BN1TE9kyAdZ8bZxojbBRhoa2E2UAqCWUXuL3qnyb8gjz9zGK6U
         fCwfi/paEqPxSMz4c+US+8yZFQI3kVyN0hM4s0W6xcaGXnWKKQapIQpmqqb557bIsKTn
         zY05UtPZkhNWOxTIpNuBPqWI2wmwD3FeU4Qxtf9nu+UtQZDdDP8R6SkAPqLPTiGDXnKU
         UaeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245459; x=1796850259;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNZI17mDOdo6WEUcc15Rhg+NFlB7qgT8+Ggv1+EHWxI=;
        b=k2TGXDZ7W1Cw17svpCasjI0dkenkupXNwQYvnp5HSTE34tFcjSuRE7oG4qmizIaShI
         DCV+Le6PsXXHHuiVWyUnTGxBeTMhrWkw7rBPzNYUCG2+Hx0rA8i/cD2mTfV/+rwwLRqc
         MZAx/b5BYdVVI6O4Ovpdwef4/QUOu1JcScxMili7b+VoBcetKP1+YGDC2QI4B7KbjKmg
         GbKGLqP1hoD83ivjcCh7BFg4DpBE2WM3+y2TKHizJLXdLzWg63xmOc7mb062DReJAyr7
         N+pHFYJK51rA1Tt821ysz26Yal7y9Z1Eq3OGzWDmBbV1xdBLimbk5Hay2H1S640YTdBy
         YkuA==
X-Forwarded-Encrypted: i=1; AL+hErHx1UR1wnL0nb8dB+mq8UGB5RywDt8qemxz0b1I0EydtwAnXshUYUqDIM0nEUDb8pdN5a+Kny/mIw==@kvack.org
X-Gm-Message-State: APuU4Z+xMTp5jYdo7o3T03sGXNLapOXI4eaMm+djYqfrjJFrL88YfDYR
	0CuARivfoSIJ/An+i8AjypdjeVKO8/eg8UMg8yj/+1PDMAYafeoQVKQecqSYZfG07To7R+G9DyU
	1fs9EqZ8uBg==
X-Received: from iowb19.prod.google.com ([2002:a05:6602:14d3:b0:9c7:bd0f:3947])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1484:b0:4b3:7b31:8df7
 with SMTP id 5614622812f47-57a0a93091bmr44408406b6e.14.1796245458882; Wed, 02
 Dec 2026 13:04:18 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:50 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-1-bgardon@google.com>
Subject: [PATCH bpf-next v4 00/17] mm: BPF OOM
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
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 6251620012
X-Rspam-User:
X-Stat-Signature: od65pxqzhw6ze5ozprcdtotg9pixw1wj
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796245460-394472
X-HE-Meta: U2FsdGVkX18OonllzOMKUNLG6IyoEwUJCpOqaidPhxbVG3mRQYYn076Q3nlN2oOD1W6lok+rx5SHXqS9SjO1vwRXmmeYcVIg8H525ZWQToGQnU8+Cj4dhn1z9mRQU68MWVQxOVupR+EEetZM5DXPFxn2JfdzZ/5gueL0SaxuzIeO99w2nXJ5OxIjINlg0rFkclfTJfIBAys9yux7NGMpczOynzFVJp/D7Znhpb3QvnaBJzEizmo49ijdnYNPxswSS3jXkpq9bP+tW0zraSMXhGV/gYiLkfIPVxN+zNzPmU/9QLCcjxgDrFbdVNwqy02BEM3iL/4SsCp3f/EEfUjanmpKkLgxMGdDahrTr/e6xgu3UUzz77740ajW4OYhRLawQid7jDkEwvH1WkqMKtBcsOfN31tKXzofGS0Pfb8K7lYPbsC9eyxDBs59sfuNuKy7sgxe45MHpyZEwVRt5AFcIAOtnPQkdtJMK84V6djQsn/VgrhX3Y76fTaPCNA4of1Kxbw7BoGhiRRWWroNNIzms7mlHwyfqG+R+/9Rx21+3HiasJbtHmrTvd425BEBSwoFxDivxRw879uwpgJY1jYq/o7Z34quRyR0M97fi2aOvzGNJ/qp/IRUO1br6bDSJajRETFr6vEQCGcP+NeZTKLtD1FnVHmBIPpeecDFJ+5v2QMiw6tp9yq+OrjDjf3cPYAgHwWeSGFbWCIsFc1F2Xd/BBKs9wdV3HtEJFTTBJCEHDdpfctibCwmaAR+Cohv7zOQfsiTKud5tGtl00h+MnwMALDss5NZduOVdsD+w8EKD8TZnYUUf1GvYdOXnTkmL8QK9cpRdl2e6jwbk0O1vAHwsZodQsmkTIPqPG5i9d1l/thnO96KCfuE/fXrFwdyxpMNger4YBWewMzzPlR3sjrWpw1VGQh2n37Mx5B9m8Fp9IJVnGFJvZbImUv+9JeMN5AL0RnELcctqWgnHrljPix
 yeqJG1/2
 vVvsPS1a5zTHiZp3+tRfN25njuMiacX1i03HEcWtrprlZjeZUcasTbHdDNra+C9TBPEF4XTHCb89a6DX+ZFrnlAJnQx98I/f+1BUPpc6aS55CJCsJ854Kd1jT1BMcaaiComEmM0XqSEid4bYiOOcd/OEo9zvInFbXFqEHlSCtanVkhYCXRD59K3QjZPmipWiac+LoihTVHCJ4BsvSsyV+TVQdCAz2rnfQua2VGLpW+9Tj9sGbjr2lzrs1xs3N86/IkJHRtfjUM75FB2KFhqcfdG3HC1bk+DmufLpTT3xXlr6L+ooIpAij0Ys0xt5HW5AZoLD++R0zfuUjWzgO1QdKsG1c1lB4fvyvzyLEHiII0WfpCa9PLgZX37zRcN/1vH1PQXWHTd/LEkFWfxQgG1iqbStJNBOgHWlY9sP3Cxbsg4i/yXfdFgQLhT1LFh0BCMsZOTjYnEScbw787pnRb16jvXSlxnyAZoUB/fuQdlzHSoreXTDD6+9fi2Eeb2D9Gy5/6yl2rvRMBbiLAybV3iFqydkGJe+GsezLwEVae9d6W3lO72zc+dx8ahR2PrM30TUoF+gJjZfcTQubEACY65AGCZN0kfaPodOonQOvzMx8fvQ5D/B8EAe98y+kBj7yxINB1OjVz1fFz2MBtD/8J0heGVuMFFP5h7858IEF9SF4c8vz7VyAmx9XvOa8e6GmANYFy1kwe1fqTCZ3GkKZHYSRcCcf0qaraQgZ/n94c3XKhTyczqobl1tFnCoT7tq2uZQbvVl6cnilOG5hNs7of1mnYUMiOuoXMxdsyDpLIFpIDc+c4ba99sS9qmBUfTPYsMkcNLaDLWIkQMGIDzOf3Kp6hbsGZ/Vi/+aTvMghKoBB7UHDm+8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Note: I am taking over this patch series from Roman Gushchin.

This series adds support for BPF OOM handling and proactive OOM prevention.

One might want this to:
1) Implement custom reactive OOM handling policies with smarter,
   application-specific victim selection.
2) Add greater NUMA awareness to task selection.
3) Create proactive OOM prevention policies, which terminate tasks before a
   kernel OOM is invoked, to preserve memory QoS.

This creates a generic cgroup struct_ops interface, which is invoked before the
kernel's OOM selector. A policy linked to the struct_ops can select which task
to terminate, or expand a memory cgroup's hard limit to resolve the OOM
non-destructively. Earlier proposals [1] have augmented the in-kernel task
badness heuristic, but this series goes farther, leaving policy entirely up to
the BPF program.

Past attempts to standardize a single memory-cgroup-aware OOM policy [2] have
shown that selection depends heavily on workloads and cgroup hierarchy layout.
A BPF interface will provide flexibility while keeping the kernel OOM
handler as a relatively simple and reliable fallback.

To prevent OOMs in the first place, PSI-driven userspace daemons such as
oomd [3] and systemd-oomd [4] terminate processes before thrashing or hard
stalls, while leaving the kernel OOM handler as a last resort. Moving some of
that logic into BPF avoids deploying and monitoring a separate privileged
daemon that must itself survive severe memory pressure. It also unifies OOM
accounting and logging, and gives policies direct access to kernel memcg and
task state.

Series Overview
---------------

- Patch 1: Preparation: mark struct oom_control::memcg as
  TRUSTED_OR_NULL in the BPF verifier.
- Patches 2-5: Reactive BPF OOM infrastructure: CGROUP_OOM_OPS
  struct_ops, bpf_oom_kill_process(), bpf_out_of_memory(), and
  cgroup hierarchy handling selftest.
- Patches 6-10: PSI integration: psi_avgs_work_tp tracepoint,
  psi_group::cgroup_id, allowing bpf_out_of_memory() from
  tp_btf/psi_avgs_work_tp, and PSI selftest.
- Patch 11: A systemd-oomd style BPF OOM policy example and selftest.
- Patches 12-14: Allow proactive BPF policies to directly terminate chosen
  tasks without falling back to select_bad_process().
  This complements bpf_out_of_memory(), which runs the full
  out_of_memory() path and delegates selection to attached bpf_oom_ops
  handlers or the in-kernel selection algorithm.
- Patches 15-16: Allow OOM handlers to resolve memcg OOMs by raising memory.max,
  as suggested by Michal Hocko.
- Patch 17: Documentation/bpf/bpf_oom.rst                      | 138 ++++++++
 Documentation/bpf/index.rst                        |   1 +
 MAINTAINERS                                        |   4 +
 include/linux/bpf-cgroup-defs.h                    |   1 +
 include/linux/bpf-cgroup.h                         |  16 +-
 include/linux/bpf.h                                |   1 +
 include/linux/bpf_oom.h                            |  44 +++
 include/linux/memcontrol.h                         |  27 ++
 include/linux/oom.h                                |  39 +++
 include/linux/psi_types.h                          |   6 +
 include/trace/events/psi.h                         |  19 ++
 kernel/bpf/cgroup.c                                |   1 +
 kernel/bpf/verifier.c                              |   5 +
 kernel/sched/psi.c                                 |   7 +
 mm/Makefile                                        |   3 +
 mm/bpf_memcontrol.c                                |  24 ++
 mm/bpf_oom.c                                       | 187 +++++++++++
 mm/memcontrol-v1.c                                 |  16 +
 mm/memcontrol-v1.h                                 |   6 +
 mm/memcontrol.c                                    |  38 +++
 mm/oom_kill.c                                      | 313 ++++++++++++++++++-
 tools/testing/selftests/bpf/config                 |   1 +
 .../selftests/bpf/prog_tests/memory_holder.h       | 158 ++++++++++
 tools/testing/selftests/bpf/prog_tests/test_oom.c  | 218 +++++++++++++
 .../selftests/bpf/prog_tests/test_oom_kfunc_neg.c  |  79 +++++
 .../bpf/prog_tests/test_oom_proactive_kill.c       | 119 +++++++
 .../selftests/bpf/prog_tests/test_oom_raise_max.c  | 135 ++++++++
 tools/testing/selftests/bpf/prog_tests/test_oomd.c | 274 ++++++++++++++++
 tools/testing/selftests/bpf/prog_tests/test_psi.c  | 107 +++++++
 tools/testing/selftests/bpf/progs/test_oom.c       | 132 ++++++++
 .../selftests/bpf/progs/test_oom_fail_ops_oom.c    |  21 ++
 .../bpf/progs/test_oom_fail_ops_proactive.c        |  23 ++
 .../selftests/bpf/progs/test_oom_fail_syscall.c    |  15 +
 .../selftests/bpf/progs/test_oom_proactive_kill.c  |  46 +++
 .../selftests/bpf/progs/test_oom_proactive_kill.h  |  12 +
 .../selftests/bpf/progs/test_oom_raise_max.c       |  55 ++++
 .../selftests/bpf/progs/test_oom_raise_max.h       |  10 +
 tools/testing/selftests/bpf/progs/test_oomd.c      | 346 +++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_oomd.h      |  33 ++
 tools/testing/selftests/bpf/progs/test_psi.c       |  88 ++++++
 40 files changed, 2760 insertions(+), 8 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog


