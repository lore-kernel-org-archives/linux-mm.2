Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 134E0606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLV9MH89
Received: by kanga.kvack.org (Postfix)
	id 3AE926B0638; Thu, 17 Dec 2026 19:24:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35E7B6B063A; Thu, 17 Dec 2026 19:24:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 277566B063F; Thu, 17 Dec 2026 19:24:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E7DF56B0638
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:23:59 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6A910A80C3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:23:59 +0000 (UTC)
X-FDA: 85555206198.01.57A8C5E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id C28E71C0018
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:23:57 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LLV9MH89;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553437;
	b=5zs1jwC7DW/R9Oe4y084sVrrfivAELfGOzdG+IosGVaUqeAQ9P6eE6zxIqLSflLsRh2FNM
	7Zm2ktqIwfOELxPp+slcFiEcBGwSUCw81BkP6N7wVb5IOnRjfIjmiOh4OCgEd3K9iB84TS
	v+K366TepdQTRBhO1ZIKjDhK7Ye/x4s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553437;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RrKGkXuZPKxj4/1XpcdWW+ZenOkkoRR0ztF95GFhygQ=;
	b=oNhdiofo2rOnEjP+e6TTDUanjY/k8tfgIZ4Tz1PkzEZ2XsSPu8trxWcM8QWPsjeZY0jNyJ
	bIIpTsMoSKTriYP8RiHilURopo0CdTjnhTVZZk0fqWqqcIOPHMIKBo5vEgEbGNE66DYZQe
	85xVvruzU/ZecsF4V37IwnjQGilYzPk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LLV9MH89;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1205045D9A;
	Fri, 18 Dec 2026 00:23:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2D11F000DA;
	Fri, 18 Dec 2026 00:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553437;
	bh=RrKGkXuZPKxj4/1XpcdWW+ZenOkkoRR0ztF95GFhygQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LLV9MH89xY0wWQPH9XRs3W+dLKNRjumaFMrD+WWeiffStCs1LJep1WUQzt06oZUlU
	 qX+zA46GQiUKb5oU6unJ8VCm6kUymnWo50RA/FIA9qFvhDsdC+2FsFh+KU4D74SFiw
	 8TeqxUtSLn0PuIGSiPy5qti4dNSE4gjOoi+ABJH+uVxGeZOo2opyi+LOluXubkPW32
	 yVOQJN1Xudpa9NWBM8idGJZP6mj9DYfvYoj2V9iG1GHUUOvfet9N7j8MiUeXuWP8Xt
	 VHnhzrqCA+dSVkHz683wBXhPKcv5OSriTkcBlxpistp8S2OwsrBic6U2IkRMoaSXd3
	 YwGuKrfYHFCrw==
Content-Type: multipart/mixed; boundary="===============1485508421615592518=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <4019a42a09e6f617eb065a2ed35ff42ce688f3cf0cccfed4a73329dc56d1dde5@mail.kernel.org>
In-Reply-To: <07e0e05052387c6c0111d0d747e13a539e489dbb.1797549893.git.bgardon@google.com>
References: <07e0e05052387c6c0111d0d747e13a539e489dbb.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 17/36] mm, bpf: introduce bpf_out_of_memory() BPF kfunc
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:23:52 +0000 (UTC)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: nkdusbtgu6kkmo7aob87jpkyk6pd8xib
X-Rspamd-Queue-Id: C28E71C0018
X-HE-Tag: 1797553437-985624
X-HE-Meta: U2FsdGVkX1/rrQljM6gGBRpMNnxh6EaQewN2a7bO4wI1qAyQxLjO6KKOVAIsdmr4zE5uTpQXBhrxyVxfBI8o1lL8UFJBnaXiQpgfScv5YeBN44s73Ssy/Pq3+HLtp/k5YY9fN+BYen8EDvyn1772u3xB/MFdkJle/peymhc8dJ0ivNdS2geyiZ5pJbOjxuF3WNqCPJ5i2kNRU3Un9Th2x3IdFhn04js8EJp4F5WS6VmjuclmjajSjmyl/H53qf9ryPk65PlXLXDWh2z3Yrxo3+vvRMvf4lgq9CLX87f3E20FbufhnRcaHdnzb+b6oIbjEHCKIEF++wrb1ao/yXHvANfB/0Y3AJMJ9Z3Pqlba9r7wQqi6bC2rMLj8/Ap1jziFbgPlHe4b0AIyMZTBd9BijEMtxvxhzZtsCk++4qwnqlwGStYcAJ7g4KXspNdhXKEjfAdrMN+XOA9e4yrFVLpQBHeUXnD/isZdyQl/SmFmXkf92+jtqhBe9AzhETQ/Ej22H9D3K+mGsqTIot/8J8wCgpJpfTFubOl4Pbw4QaV/TEbLCaHUiSZroy4uqzoPx8IVfqcTAV8B4MoIwDGMWhrkSWVqzF6oU33wduveP8id90/7AZYbiS7T/67BbHjcMpBJ64D/f1lUGVTJJn1lsq+gYpFjY0sPbwbmgPvXmNXjiS30ogQBLz6wn9Fftuqojw8SGDpz6YbDhTkfuNb6KkSSWvZ8mGDMPwFnV99rExCeos7wbscOOhisT6Ju+5ptJ7XqFyDqy60/IbOqLLMTksgicHe3NZEmseFXl756OBYUms2Kb/jfiqmA8NZIv70bUgnR9h1VKIMBxtu3D86UHJPFDH8ihG2k5KWWBWW7WcekQIlvKhEv6x0mG2bH8bqlzcQpHT2CajG3IyuIimOBVMJ82gN4jB3dYJQ0fPmTf4E7C2kvA5OUPpac4TlvOxDSmvaWTHU80KcI6aAdR/Errr7
 giWM0l4u
 i2QCKnZ0ujQZSLAlXFyAyVQSMaoBGbu7P9qu6/HcbPGZ1sbxegzBLg/uxPBbn5JJJEu6Ut+iVm7pCPT9VhO9mUoEb5y3qn2UUpE3R0NQ9FAk88MC1m+dziJg8eAbI8b1hLJnyDc70JLgLlGfjAntj7k6kv9p11PTOW9gSIYgJl8S9f0JwMRyJQiyCMAtHofCsQCwevbETIJEgTeqdyEKOKcCedHcMeMfrtgbpAawBWhgCsbrJvDkLh1JcpR1MbLFNokIveZvJlWTPu29D1v6afH6goPtbT6GWtp8QYa1e0WijmCYjkEIpjro9lB011yLxeRaIjxT5nA8/aotrE/PQ1cKYbtdb3xCk6ZdIF1wqhANs+FwT0wtzfXVEUoDjcxT/ocEniVSLO9kKjb3nBjexDPon3feRug03sUWKerPGZ0gQTUV3Eb0AbdXXuA2RuovUs/ZjdtlkGuM2UDBtk2c2nPrnSvdFyID/vBeA5M7HcnPF1fMTiC43n4LetuggOWDncVVpbqpkJ8GY3bAPWT+T1y1ZxgjXvN13bY8Bmf9NkvsShM+HvVlSBKShz6TaMcEdjhyQtnewhD4i043e2BrKe6PcPA1RfXtzw2BWYPIsTsbTjXlbL28Xj+MG31pjq1Vf1dsedlnveQWgVpekz+36A5A+wL5oqxw3ERuhkBU/IgS2hGnvI9+jMOKe1iI6Pm3jntyXN3cUQSl3Ne1S7dr2O23wzeWOe0sWu833fykVy1MSi8h/udEjTnFfkK9e6zI0dtxfuz/y9krBkQjdDvU8+RChZ+m1I0e2Vd6W
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1485508421615592518==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce bpf_out_of_memory() BPF kfunc

TL;DR: Commit message only: it omits that BPF-declared global OOMs also skip
the OOM notifier chain (e.g. balloon deflate), so a task may be killed without
notifiers freeing memory first.

> mm, bpf: introduce bpf_out_of_memory() BPF kfunc
>
> Introduce bpf_out_of_memory() to allow BPF programs to declare an
> OOM proactively.
> BPF-declared OOMs are marked via oc->bpf_declared so they do not panic the
> kernel when no killable tasks remain or panic_on_oom is set, skip
> sysctl_oom_kill_allocating_task, task_will_free_mem(current), and
> oom_cpuset_eligible(), and suppress dump_header() noise.
> Registered directly on BPF_PROG_TYPE_SYSCALL with a CAP_SYS_ADMIN kfunc
> filter (extended to PSI tracepoints later in the series) so CAP_BPF-only
> programs cannot SIGKILL arbitrary host tasks and bpf_oom_ops or arbitrary
> tracing/LSM hooks cannot deadlock on oom_lock.
> Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
> Co-developed-by: Ben Gardon <bgardon@google.com>
> Signed-off-by: Ben Gardon <bgardon@google.com>

This isn't a bug, but the list of behaviors changed for BPF-declared OOMs
appears to be missing one.  out_of_memory() also skips the OOM notifier
chain for BPF-declared system-wide OOMs:

    if (!is_memcg_oom(oc) && !is_bpf_declared_oom(oc)) {
        blocking_notifier_call_chain(&oom_notify_list, 0, &freed);
        if (freed > 0 && !is_sysrq_oom(oc))
            return true;
    }

Notifiers registered with register_oom_notifier() (virtio_balloon deflate on
OOM, the s390 and pseries CMM drivers, the i915 shrinker) used to run first
on every non-memcg OOM and could free memory so that no task was killed.

With a BPF-declared global OOM a task is now killed without giving those
notifiers a chance to return memory.  For example, a guest with an inflated
balloon would lose a task where an allocation-triggered OOM would have
deflated the balloon first.

This may well be intended, since a proactive OOM is a policy decision, but
neither the changelog nor a code comment says so.  Could the changelog
mention the notifier skip and the reason for it?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============1485508421615592518==--

