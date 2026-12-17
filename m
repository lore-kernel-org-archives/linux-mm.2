Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2159E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqsHDdb3
Received: by kanga.kvack.org (Postfix)
	id 0D2CB6B0709; Thu, 17 Dec 2026 18:54:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 084096B070A; Thu, 17 Dec 2026 18:54:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDBF26B070B; Thu, 17 Dec 2026 18:54:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CADCF6B0709
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:54:00 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 69EBE1C3CC3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:54:00 +0000 (UTC)
X-FDA: 85555130640.02.72C0DCC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id B663E140013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:53:58 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GqsHDdb3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551638;
	b=08p4YWDmtWwqpI+HDFamm/RLJCbV9WUdh+ReJXRtTdgg/ZIDhZdUitatsWLSktlE1g8JnB
	hQFX3mKVLXhW3i9SbxkdQ8SCYGGU13LaLD7Y8a6TDrukJCoxIlSDYQ2wkMYS2Fpqx/uuwi
	3uf66+L+gDxjwj9837nS9VDD6d3zy/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551638;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L6CpCzVIUp096BnyFxCXOba0lz8I8Px6dOB4tat+U1c=;
	b=7LWkUmNGOvjyOr6TFAu+x2wsyOXdVJHwWbGWFziJjqpcx28xF05Gx+AjWVTjdP2urKW4/O
	EnvAkx1Kl3ylmqJnutweRst+8H2jBENXqlVWO9j9xoNLWwFAWc1o7T65kEApRFEJr9nWTt
	/unZueYuF1mlN6UVOCKuUI21nJUnx5k=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GqsHDdb3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 799FD6141E;
	Thu, 17 Dec 2026 23:53:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB7F1F000D9;
	Thu, 17 Dec 2026 23:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551637;
	bh=L6CpCzVIUp096BnyFxCXOba0lz8I8Px6dOB4tat+U1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GqsHDdb3gTsAu1tKFZaaglSO6xdCTw3yentw989S4wChWaMYQIpg2wWzFps0AC/JU
	 pfUMCZpolCISgU33Yi0nZLQJrcSZYzsnF7ax4uPzY3w2PqC56No0Sw/CbCow7R6frf
	 DhSlnfwFmvSi8VizO8ICNSYspoKZBiA9JncmJz9Zvl23HDocEmV3PIOUyRp0h3NuLU
	 aEKzWC1jJ0fCrgtdHKvHgg84SFkl1KY8SvfTNB40fuuxGhJnWjUuBZ3VHE5JYdgqNi
	 2jbESCC3kqSKueOTwsG7dJu0C04L8DMNKIo9uGbUf006I6u0DS+6t4VbFAPNszxqJk
	 fMbDcOREZwyCw==
Message-ID: <sashiko-outbox-276427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 23/36] bpf, preload, oomd: add generated
 lskel headers for threshold policy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "Lian
 Wang" <lianux.mm@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "David
 Rientjes" <rientjes@google.com>, "Suren Baghdasaryan" <surenb@google.com>, "Josh
 Don" <joshdon@google.com>, "Sweet Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi
 Zhou" <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Chris
 Down" <chris@chrisdown.name>, "Peter Zijlstra" <peterz@infradead.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo Molnar" <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <53726c8d67d68f49e0ce213a6dd90062da3f6039.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <53726c8d67d68f49e0ce213a6dd90062da3f6039.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:53:55 +0000
X-Stat-Signature: 3axt4mxmaxa746bz4hjshhnaat5mgfm1
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B663E140013
X-HE-Tag: 1797551638-343803
X-HE-Meta: U2FsdGVkX1973kIf97bnT+16x6ekQuBcnf8Pyu08cgVCf/P/aznNAgerP6yqPVyNcLrK3w0wY3fAqEtcRrZYQgyrNFqXCTwFFXMSz9R1cknqzD+46GoeXYeh8cP1THCiCvhvY2+O5eqx3Jq83Oc5j7Tnq17k4nPH0UUlbtSlBZlMDnck3a7oLYTvba9MOULw9nx2KN6X8tcM/hEIRoKHovU7hsRI0EoA05ylm9ia/ZG8yvRmuZzlCU6EvSY7xVAFeftjQKcZXMN3IP/L8u7sj6xEsEleBIdwg2paY8eciRR1uiEQS+6MzL24QkSAw0Hqv0WUtxhAKObGs8dzTEMqMKs6/L6bvLbTjYbgoLz7o/MTM4VIHCbRZQWjsYRe/uHmTskqjg+mKnDS61sxT8H+TXNCzsTVg2rLsFRrIj1Y0C5pNcGxeJi1MqnzQ6tNk6kWDPCCejpR5vHJQ3MuXqlYYzWv49YZVyaoP0i1ffPYGMspkWmPzX2yVHbuLdM7/+IIQtsMbRzIQ1phu/CSZp2kimNjPv03gCBXGVbbnWQj5+i8LihJC3zftK8Lbz7Zp7EJx2hDzgO1PbZoEf11FT5JV0BbaIWY7W5n5jLmhGdrf2Luh7d/0gszKvA8E7Hu8ml/jC9Gapjtx/+hzV89J+++CEcf/bD9A9Cearhox2u97UzvbqBvNJlwWmA+KstHKEmu8mvqKXp4i6ePrYHbB0zCSTrFiFizCDLBxbFTmbiCmqPFJCVX2BFhz5dyJ6q3PvjoTOOTlxFymwb3YPKxXxQVZ0AjQap7+6DXB7HnnsG0bfACZJhpK9WU7FG2YicTWOv5jJHqlG3j3psSepRxz97x1oiFIZX5ZKSIz7Sh12g9qge+4apcm7hlw82aa86Omnn5FTlHVXBRqN//RHRdRJxmYic5KjcVQkY3ypw94Hf3MTrWv87G0UvoF6KRUuRj1sUQxa0wHPmjoj0M+PCQ6DV
 A15MgW/X
 JR6nuttvEHVVCLwYfkittth37VnpUD6o/Mc7Zq1XeCOfBwXo6TwISze6jhlqHOHmmBMI/5tO/O4BUKrZLirxr2K2LvNfwBKLSFtOJO6xRQG1bPeQkx1C01lUOQEnvNkdr3dincsKAkY4tfmZb7R7TXhoDw3w7UI55n0swqOJ8FgCJJOESfkqvZQs4mf/tEZCGKwkeH7UHywUQGfopL/gdTPntvq8ZDXubMfTFbTQnKDPSVzs1M8Zu0s/Ca2vM9e23QVvhhMcFNxU62AjWmaJo0hXTEDIy5ee71kyIlxx5ss9xUDIQuqZS75nqMl8lgPXdYiEu4diOLskohbyYTopVUBArkqe8id7Kpw5E2v0GkjaFtUv+I8lg+UPpMYg4bxfG0f2NnKeuV6LhaYpeOuX2O3CVLHuJxkSJhcpo6VKtG9RfT64N6PWrxpbwoZcUdBsOZ4OXB3rRuV0c1qnPx3H0BE5V4n3sRjPNz9RUu+/O4WJ8vsk8vMEk8uBOIt8b67faOrai+rv0lchUK3Ix+TlHuCWWeNSsomXIabopCFS5vMBMicLZZeOjNQ+zAoaX9Wk/DPNtih/HiJlsi/HYZT7dsQonkChY9Yt1RzE5JZNUulNexOa+KlWkTwJFuY27MgHZypdxKFeuFWvDBeQq8wBMhpifKQyVHbDiXUPhPpYsRe3CxFmY4Ga9SK+s4RfqM10OlfrvduBis8b1YGSQMiCuBmq/BzGpmwg67ZXNQIHHMb+3qB/RFnBtl8ws1x5XG+z58ftMw6e8sJ9oqUNxftPwlJf5PEe5//hrV+4myVgoW2npjZ1z6leWxhNpPcH2+U9D9bh4HpIdl2dLPNzUSvnUTCq5hhd8AMMzltUm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf: oomd_threshold lskel resolves vmstat globals via BTF
  instead of kallsyms
- [Medium] bpf: reclaim_wq_cb() non-atomic queued_gen load allows
  duplicate work runs
- [Low] bpf: commit message misdescribes oomd_reactive lskel header diff
--

commit ffe91a028757012f937cfb2b07b5037cd7e59309
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add generated lskel headers for threshold policy

This commit adds the precompiled big-endian and little-endian light
skeleton headers for oomd_threshold.bpf.c and refreshes the reactive
policy light skeleton headers.

> Add precompiled little-endian and big-endian light skeleton headers
> generated from kernel/bpf/preload/oomd/oomd_threshold.bpf.c via
> `bpftool gen skeleton -L`, and refresh the reactive light skeleton
> headers to include proactive_min_priority and skipped_min_priority.

[Severity: Low]
Does this commit actually add proactive_min_priority and
skipped_min_priority to the reactive light skeleton headers?

Both were already added to oomd_reactive.lskel-{big,little}-endian.h in
commit "bpf, preload, oomd: add proactive_min_priority to reactive
policy".  Here the diff to the reactive headers only shifts BTF
line_info line numbers for oomd_common.bpf.h after commit "bpf, preload,
oomd: add free memory threshold policy" added lines to it.

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.lskel-big-endian.h b/=
kernel/bpf/preload/oomd/oomd_threshold.lskel-big-endian.h
> new file mode 100644
> index 0000000000000..970d943e69054
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_threshold.lskel-big-endian.h
> @@ -0,0 +1,1577 @@

[ ... ]

> +\x79\x63\0\x20\0\0\0\0\x15\x60\x02\x01\0\0\0\0\x18\x16\0\0\0\0\0\x03\0\0=
\0\0\0\0\
> +\0\0\x08\x79\x11\0\0\0\0\0\0\x5d\x16\x01\xfd\0\0\0\0\x7b\xa3\xff\xd8\0\0=
\0\0\

[Severity: Medium]
Can the plain load of elem->queued_gen in reclaim_wq_cb() (embedded in
both oomd_threshold.lskel-{big,little}-endian.h) allow two back-to-back
executions of reclaim_wq_cb() for the same generation?

bpf_wq_work() runs in preemptible kworker context after the workqueue
core has cleared WORK_STRUCT_PENDING, and reclaim_wq_cb() reads
elem->queued_gen with a volatile load without clearing it:

kworker (gen 1)                   CPU1
bpf_wq_work()
  /* WORK_STRUCT_PENDING clear */
  /* preempted before reading */
                                  stop() -> start() /* active_gen =3D 2 */
                                  timer_cb()
                                    elem->queued_gen =3D 2
                                    bpf_wq_start(&elem->wq, 0)
  reclaim_wq_cb()
    gen =3D elem->queued_gen /* 2 */
    bpf_out_of_memory(...)
    bpf_timer_start(...)
                                  bpf_wq_work() /* 2nd queued run */
                                    reclaim_wq_cb()
                                      gen =3D elem->queued_gen /* 2 */
                                      bpf_out_of_memory(...) <-- duplicate

Because the first worker leaves elem->queued_gen set to 2, the second
queued work item also matches current_gen() and runs bpf_out_of_memory()
again concurrently with the newly armed polling timer.

Atomically consuming elem->queued_gen via
__sync_lock_test_and_set(&elem->queued_gen, 0) in oomd_threshold.bpf.c
and regenerating both lskel headers would ensure a redundant work
invocation exits immediately.

[ ... ]

> +\0\0\0\0\0\0\0\x29\xc0\x18\x16\0\0\0\0\0\0\0\0\0\0\0\0\x61\xb0\xb7\x20\0=
\0\0\0\
> +\0\x0d\xb7\x30\0\0\0\0\0\x0e\xb7\x40\0\0\0\0\0\0\x85\0\0\0\0\0\0\xa7\xbf=
\x70\0\

[Severity: High]
Does the generated loader bytecode in both
oomd_threshold.lskel-{big,little}-endian.h resolve vm_zone_stat and
vm_node_stat via BPF_FUNC_btf_find_by_name_kind (0xa7) with
BTF_KIND_VAR (0x0e) instead of BPF_FUNC_kallsyms_lookup_name?

In oomd_threshold.bpf.c, both symbols are declared as extern const char
rather than extern const void:

kernel/bpf/preload/oomd/oomd_threshold.bpf.c:
  extern const char vm_zone_stat __ksym __weak;
  extern const char vm_node_stat __ksym __weak;

Because const char has a non-zero BTF type_id, bpftool emits typed BTF
variable lookups.  However, vm_zone_stat and vm_node_stat in mm/vmstat.c
are non-percpu global arrays, which pahole omits from vmlinux BTF on
standard kernel builds (scripts/Makefile.btf does not enable
global_var).

Since both externs are __weak, the loader silently zeroes them on
-ENOENT, so bpf_ksym_exists() always returns false.  As a result,
base_free_bytes() always returns -ENOENT in host-wide mode
(base_cgid =3D=3D 0) and on uncapped memcgs, preventing oomd_threshold from
ever triggering proactive OOM.

Declaring both symbols as extern const void __ksym __weak in
oomd_threshold.bpf.c and regenerating both lskel headers would switch
the loader to kallsyms lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D23

