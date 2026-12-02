Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88765606A330
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+Qan0QO
Received: by kanga.kvack.org (Postfix)
	id 373536B05C1; Wed,  2 Dec 2026 16:59:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FD1D6B05C2; Wed,  2 Dec 2026 16:59:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C4CF6B05C3; Wed,  2 Dec 2026 16:59:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DB00E6B05C1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:59:08 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 48034404C5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:59:08 +0000 (UTC)
X-FDA: 85500409176.24.F08E99C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id AE6602000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:59:06 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a+Qan0QO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248746;
	b=llR7iz/VHIRHw3mwJTxQqzuQtPiZ6mSe/3H4e5NY0p9SNd2Jzr/NhPBidZ33Y7x8YJ+tho
	DWllixm7/cK7JwTLTf8kls9bjndDXp7FUOq5ZJ5c9bCTxDb0hCRgSejrL4BubJhT6QB0v4
	usVarphJ2Ujclbac+YmW+wdRy5uRxY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248746;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Iw8A/UEbgeYG2+nTzhfFTlE6kyEOVKSWAzRS6p4uQGc=;
	b=DS5C2dgmQUCnWOFO1Yp8I3pQgISX7ta77joaCznVx9YufRZGDYscTp399kEseO98din9Y/
	+V+P4xtGEviqMNIAOuE8oTcu13QKS3PyfdLB2fGAkJTdEVtwXe2SYbUd8KzObSy4vqLy3Q
	Cd+PDO+zoZ3oCBOU24SxCx48u66L5aA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a+Qan0QO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 434FE605C3;
	Wed,  2 Dec 2026 21:59:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33F1A1F00939;
	Wed,  2 Dec 2026 21:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248745;
	bh=Iw8A/UEbgeYG2+nTzhfFTlE6kyEOVKSWAzRS6p4uQGc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=a+Qan0QOuA6WMEbUsdNND4vfvRpdisfbWpBUpax0Nk//8BZ+GSYpXiW1AtyYTaOC1
	 VCuL0OMoTiemX1RBebZ9hMTSA0agNJjRVmka/vuZYvSFfBEvK96aRyVNgtYBa6O63c
	 9OueC+EapKxKsdzZxS3EVcfpRNSo8FfZdNU0EcAZtNKeZu9SfQoCJA84gtRtrDWyN/
	 ioaf3FSzQ2EnFuxD8m06ZgFnxrQg8JZR1psNDm8BFgVbmBOrVERDJGl0zt/g8/huxm
	 XxDpAIm3KWASWbVGxtPRWSO3ucPEuWtS7qzlVPqNXOTMnGenzSTwz7zGl+2owjwWi2
	 v7YTQomvK6JdA==
Content-Type: multipart/mixed; boundary="===============3303527564547597226=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <21f18a2c74a444895ff8daf1b42a4991873790df70b904b5f4934a99d7a7f373@mail.kernel.org>
In-Reply-To: <20261202210415.517651-3-bgardon@google.com>
References: <20261202210415.517651-3-bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 02/17] mm, bpf: introduce BPF OOM struct ops
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,john.fastabend@gmail.com,mhocko@suse.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:59:02 +0000 (UTC)
X-Rspamd-Queue-Id: AE6602000E
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: cgr5pgcugs7fjbbyiaea6fhpzj5he6by
X-HE-Tag: 1796248746-131888
X-HE-Meta: U2FsdGVkX18OfTmJIuoaruBTjyne9m3mL8aIEZKj69cwiV/CcftHVeR6FP0xZDsjGYGE5080iBLEBNxm2Yxe0QC1JPeD68wffB8CMKWv4vlgE5WbKKLlxcA9/apLxV1QkLHysEo9b3ua3NAN5FJZjqYYaNd/xTNUveb/g8tIqSysHlrpuBv9nEjJowwR+T+1PH5YNEttccux8useB+9Fbe/9GcCEnuRbXH+Al4empSDAVjSO8bAcor+4/YspJINUvvIaZDDM/JF9s+4sML9Oyfq0UpTyTrAq04scS0lmMWDhYUaNC5JhbUr/c47S0Qyg9wRPxPWq62v2T/w7Rh2OtJS1kweHDovLmhBTR+YKDbYa/E6+1uNglaTVoul3NXmo1EsZa+WjH8I7p4ezpiLsLtBSZjjXOdbOaEdIKx7OKokst2da0FwSXTXRsJtQo9Yu5zz/dOgQkpI5inWdDIAyODopTU4DcvC/sy3HOEaEq/0ltuP/m1QqJgYQn+xKIilvsL4AQAzoZvS9sYIadriydCu8DkCPmO+viTPilBMkxbsusgR6KMXIru1yk3lx4pxKWxYPNim984lAoturh1+0RYKlxlKliEi92wpIosHGh5cC+1vovQ6+3Rd9vG5P5Fo03jTRmvCnwlA3zlCMnEdiJPRutJ5OaLJnbCvD+AjJKV1x7ZZQah4KbDN0wrps2mTW6qi+Bpd/8uOMeLwjANn0VBGJjTvxwb97fIVPDGQuFM8+TeptwrVVUvBSLVBfzXYpHXaxSV/70ap1XfAr0d0MTrUBQJw+F5VH46h0kHQHpg6CJN8ECPpP2wm7qdsGG0XTt8CBVrRH+2/+3CpUgMtmoMf2VM0r27D69113nZyX6WfjwWWvvA9+1TCd46D6X1ZEef/R1pLmqE57Pe5vrqCV9B2dHyIZNgQntlFWuPNiHjZ8u3270ZK/V+ixL0nyX2Y7rCYIc60gn7sZmnM7JJk
 NoBcQ1o9
 7PR9tm3AtgyUQwIOr7uRHKXPATpGKdD/fpPjyv2XGtnnZ2iXiLI9CMU1nvGNq1dEWOR4aFZgD8W3mCUslvxgFLGJpc7aKt0v3wBW8e4VstXw0fnBnvYhAvZ3ID00/ef3tGf5oO/WLPYKryuOZFDg5mOl2MWlZ9MPLCF7+9+egZv4CPWXBm8Y0wFybWHro6PrK7dAz9BDjJMN7aXCOBaQnmoQvMO7V3/p+ssYWI7yzJ76Cv/R+EtMW6+wUrMuF0nBD77Ll6WE7dzplEnHFHCguFfCF2RXfRYeZNGPSk+25hC7TNvr7E5dm5EdtS6utGl34H4Vy2Qp7nT5W7KdBLkyeRpNR3VtIbh2YgepEj/j3Ox7/2Kdi4LG55irH3VE65E1VkS9ltK65bpV/evdzjI+QHLyM7BWCXEWC2K2fqpFtsiLM3ZxjkGZINaQkLuxDSsEztelt1TKohboLHS4nyre4kZkHvEtZTH2eLjrZokB6X0ot+kjG8oaFL4qDK1Rcpi0L1oAtlMYQdDP0RL92hlhXoAVO0tXY7W+o6dSP//fRrn8YBJpPKbN/byXHQp89WfIdw8/b3Vjw7rT98ts2h5hesoDP336jMu13/lA4+0hOemkIcReqqusASV8IVbQSpdFDpwV5Uyb/HNUzBXYF+XlEFWj4Z+hXHZWIECGUe2OH+u/pMYko9y8LQWVq6GJHPEHI0KgR0f1rf4CY7C5Pbx1PJezjFw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3303527564547597226==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce BPF OOM struct ops

TL;DR: BPF OOM handlers run under oom_lock but may still call sleepable
mm-accessing copy_from_user kfuncs, which look able to deadlock (on mmap_lock
or oom_lock); a kfunc filter or non-sleepable handlers may be needed.

> diff --git a/mm/bpf_oom.c b/mm/bpf_oom.c
> new file mode 100644
> --- /dev/null
> +++ b/mm/bpf_oom.c

[ ... ]

> +static int bpf_ops_handle_oom(struct bpf_oom_ops *bpf_oom_ops,
> +			      struct cgroup *cgrp,
> +			      struct oom_control *oc)
> +{
> +	int ret;
> +
> +	oc->bpf_handler_name = &bpf_oom_ops->name[0];
> +	pagefault_disable();
> +	ret = bpf_oom_ops->handle_out_of_memory(oc, cgrp);
> +	pagefault_enable();

[ ... ]

> +static const struct bpf_func_proto *
> +bpf_oom_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
> +{
> +	switch (func_id) {
> +	case BPF_FUNC_copy_from_user:
> +	case BPF_FUNC_copy_from_user_task:
> +	case BPF_FUNC_get_task_stack:
> +		return NULL;
> +	default:
> +		return bpf_base_func_proto(func_id, prog);
> +	}
> +}

The helpers that can fault in or lock another task's mm are hidden here, and
the handler runs under pagefault_disable() with oom_lock held.  Can the
kfunc versions of the same operations still be reached?

common_btf_ids is registered for BPF_PROG_TYPE_UNSPEC in kfunc_init(), so
every struct_ops program can call bpf_copy_from_user_task_str(),
bpf_copy_from_user_mm(), bpf_copy_from_user_mm_str(),
bpf_copy_from_user_task_dynptr() and bpf_copy_from_user_task_str_dynptr().
All are KF_SLEEPABLE | KF_PERFMON.

Sleepable handlers are accepted because bpf_oom_ops_check_member() exists
(check_struct_ops_btf_id() rejects prog->sleepable only when
st_ops->check_member is NULL).  Later patches in the series need sleepable
handlers in practice, since bpf_oom_kill_process() is KF_SLEEPABLE.  A
trusted task argument can come from bpf_task_from_pid().

These kfuncs go through __copy_remote_mm_str()/__access_remote_vm(), which
call mmap_read_lock_killable(mm) and then get_user_page_vma_remote(), which
faults pages in via handle_mm_fault().  pagefault_disable() does not stop
this, since it only affects the arch exception path.

Two deadlocks look possible.  First:

Task A holds mmap_write_lock(A->mm), e.g. in mmap(), and allocates:
  __alloc_pages_may_oom()
    mutex_trylock(&oom_lock) fails, sleeps, did_some_progress = 1, retries

The BPF handler holds oom_lock and calls bpf_copy_from_user_task_str() on A:
  mmap_read_lock_killable(A->mm)   <- blocks

Neither side can make progress.  The in-kernel OOM code avoids this by never
blocking on mmap_lock (the oom reaper uses mmap_read_trylock()).

Second, the handler reads a swapped-out page of a task in a memcg at its
limit.  GUP faults the page in and charges it to that memcg:

  try_charge_memcg()
    mem_cgroup_oom()
      mem_cgroup_out_of_memory()
        mutex_lock_killable(&oom_lock)

which blocks on the mutex the same task already holds.

No later patch in the series changes mm/bpf_oom.c or filters these kfuncs.
Should the handler use a kfunc filter that rejects mm-accessing or
KF_SLEEPABLE kfuncs other than the OOM-specific ones, or should handlers be
non-sleepable apart from an explicit allowlist?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46974333971
--===============3303527564547597226==--

