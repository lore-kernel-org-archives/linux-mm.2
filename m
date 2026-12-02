Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16566606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/i7Vzvk
Received: by kanga.kvack.org (Postfix)
	id 2FFD26B00EF; Wed,  2 Dec 2026 16:58:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2ADCA6B05B1; Wed,  2 Dec 2026 16:58:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C3946B05BB; Wed,  2 Dec 2026 16:58:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E32416B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:58:36 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D65CCC0522
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:34 +0000 (UTC)
X-FDA: 85500407748.01.12C33F8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 4CF341C0007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:33 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="H/i7Vzvk";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248713;
	b=4hLVZ2RaWGYeAv2S7LPZXpq2+DLJ3YXu4TIgNMsVSQ/h2pKWrLKqCZD1k9zGrzvKPCWLuc
	h3t8pJLGE6IetgV1zlJw0WYSW/37e9rPX6vnCZciZwUPMVwM4SYbZCf25SL+nViyKRy7vN
	H7d7e9T7yIA1HAy6rzqkPVPHmAMJDxI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248713;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dU4/2oVSOf7tQzQdqUtR8xac4wZnRdggtZ5+F01GKOk=;
	b=yn0IAzp6GlxPMdP+rY68gYNTDd2KQHySpL87hzqRjiKQ265ciTzSb8w1PsTlcc2PeNFiWg
	E6bMJw4gT4h9vdIX2Pvm+PLWi6+xpDQRnE2RQ/cASLzie+XoAjo68b75fWWja5BiM2Qd2E
	AX+IX6hIrW5bsl5D7edlPFtahZTssmo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="H/i7Vzvk";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DCF1F62439;
	Wed,  2 Dec 2026 21:58:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06A861F00893;
	Wed,  2 Dec 2026 21:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248712;
	bh=dU4/2oVSOf7tQzQdqUtR8xac4wZnRdggtZ5+F01GKOk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=H/i7Vzvk+mCblZ7ObbXW61oZxpSPpXQo/d3EqXXrJ2WG/Ej4gcFqiuvLdPQD+Ll9l
	 SjHpSchSkVHOBYvx+Ewl2lAo+gr0+dNe5KCgCpJhfTNTwLN/JmVOBuDXOuIlKZmljr
	 4dgzrmuVJ4bz7EgFSmqAp+u1r/+hxUYxPAZGolR6TXaTBAve3YACvahj+e5W1WDYP/
	 TsAHiYR05Nn+V2NZU6OWDYCUMvCyMb0FwV7kTPdkN9hI13CIEKem4WLdLjcytLJhM/
	 04PCQvg1bsW30mMmsKQhMa/Nwqy6AVdtxR9FUp4WneND92W89nqW3t6sB4bE7iUVzI
	 4+sPwAAWQTdOA==
Content-Type: multipart/mixed; boundary="===============5180565946832035652=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <e58828a4286a97b92cb2475c6009027759777b940208e394353848fbc7aaf145@mail.kernel.org>
In-Reply-To: <20261202210415.517651-18-bgardon@google.com>
References: <20261202210415.517651-18-bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 17/17] Documentation/bpf: Document BPF OOM handling and kfuncs
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,corbet@lwn.net,skhan@linuxfoundation.org,rdunlap@infradead.org,linux-doc@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:58:28 +0000 (UTC)
X-Rspam-User:
X-Stat-Signature: m4x8r9zhz7qsht9i8wrkpwjnzfdw9qd7
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 4CF341C0007
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796248713-953649
X-HE-Meta: U2FsdGVkX1+ele6pbuNqhSCwdNdvWLqyM6EkbZPXGOR4uSBsfE1qN14D4knQ04tvOgpd+VI7kPFRMwYML5p6DPTSysAu5NA6ygFTE87It2y3OnF3SMzgw7GnDRqXWgE1z1EXpDXo+PHNQBWCu/4jxMjK5gnbGfRFqEt6bvJrJxzkAcSSoPDY5qyRKKSp8PYwrvjQdtx7tS2ZmVuwrIE97lLSBEr/vsyikeqG0YJPYvC0jTsIiSDLrMMD2/GkTN4aC4CTjPqmnecrBqCntqxX6OcJVnbo5AGaUzbwSRzC6XP8y7FsN6eUR0VnAaU5qH5BqoivsEUBNkmNNxrckqLd7URhtMeI93yDcQ2bzg0h0atulOihSm3xwkOuwb2vCVWQkuK1MqbTekJADTSiFjQs/XH2myYSUFJ5CvCR+bqZENvbfQh4+3ULQmgazwx7sBE0Is3v6iaTzncdt8IYdtEXea1dGzitLE/r1Wlbr7/6gZPrElmPARMaCXd58k8xFcUa8CGMmB5aNKV3EvpWG274VUw+0B3KCLe05tbftN/DVUNwaLmiR/Iy2j3iiLjXoi6tCax458q4oQKEO/SnU0boJq2jSB2TNivQr3jNRY/7zP6o1VPFGvnWGQb2cqMxhMJHxXthrMXwR451FwOsO95hUG0T+DD7Y+BIaliTPvfYhRhaRROOsvLRbpZqhNy1ttf+C8WGf2ukN/VTPUlGOpUf9baYrEhGJRjtlUob2vyhIHcCW2ZBLyvktmUa1swCXcivDWCbfqoDUnTagTXECpW9JIAuUuuyRyG+/+tCD3Aq2RmipF8YVydAFGhvHO19oFwd5Kv6wYDcttttJulzWwfpbh7dZdAaSS0Sy++10SQ/R3VhnfRpaP7uHgOA72BdPAFgId3zs+tVyedT4qDwDTleSbmit6Lau2303TFZ3/gLnvtnjYNee7h+QbpcTx/hdp2V70S/FAgR9zk9XPLUTll
 EG2OAibu
 4JfDFgYah5kwoEI6nCz2/r2QHmm7Mk4Fil7iL2d1q0rk158R+8bb/Gbg0UeWigIsvmoePXLtDInFD7lsm9k8hUYLuw0gFaQ6Kw9GBHpFhwp2deRegPrBP7q1sEsMuvqAUg6zl2RQNpjdvE0YxewLlDkBQCmgLXaMCqJ6r0klgkgQu8qZtq0s7r8usV/qwGLuj2m4ZHymNzyu5A3Nc+qZOaDLm4RKc+RTRJ0FgwzNiFbRsOTtL20wr+VFTaa3IkPCey2+sRT8IuiULVsjJ4h4E6Gj7JJliHkkcUjF6B8B1WCpBpID9J60VyyTRUEuOCvW/oBHReeiZwW/utXgvk96VECcaerh85RFBNe0hyxFvuWYra1sAkLURWgETVfNbeFrBno14Isbdkdn1+NKMPhSxGfGfyztTC95x0CdBFTO7eQWRv64+8p6oH+RAu6Pqf9QDdtn6Eu3ZuCjq0A/GXO+B2aQYmnXeFkmucBc3w6KJFCPcmOvE00BrQnzRegmH/GOSg/Ws93h8Ts95imvrzdCEkkSmp7o1ls6LkBIVPF4Wx68KIBb5ZGNj4FVWfARBMHk60QUbvNJAWaThXBBDQpLXcJO9e/W345goCK+UZ4662oEkfqiHD4deY2d/KGHzhh0yTwGUPQkKXiVjJkqqTXmDFGl6TZtH6DRZYBMGzKpJOLbrxS6rl4TVtCdxNQcYIQw/K2iF0s/A5SHWyBBibfWAeVYA9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5180565946832035652==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> Documentation/bpf: Document BPF OOM handling and kfuncs

TL;DR: Documentation-only issues in bpf_oom.rst: it may overstate
dump_header() suppression (no-victim path still dumps), implies multiple
supported tracepoints, and misplaces handler validation (attach, not load).

> diff --git a/Documentation/bpf/bpf_oom.rst b/Documentation/bpf/bpf_oom.rst
> new file mode 100644
> --- /dev/null
> +++ b/Documentation/bpf/bpf_oom.rst
> @@ -0,0 +1,138 @@

[ ... ]

> +2. **Proactive OOM invocation and termination** via BPF kfuncs callable
> +   from ``BPF_PROG_TYPE_SYSCALL`` programs and select tracepoints (such as
> +   ``tp_btf/psi_avgs_work_tp``) to trigger OOM handling or directly
> +   terminate a chosen task without a separate userspace OOM daemon.

Is "select tracepoints (such as tp_btf/psi_avgs_work_tp)" accurate?

bpf_declare_oom_tracing_filter() in mm/oom_kill.c accepts exactly one
tracing attach point and returns -EACCES for any other:

    prog->aux->attach_btf_id == bpf_oom_trace_ids[0]

Should the text name psi_avgs_work_tp as the only supported tracepoint
rather than implying a set?

[ ... ]

> +- ``handle_out_of_memory(oc, cgrp)``: Sleepable callback
> +  (``SEC("struct_ops.s/handle_out_of_memory")``). ``oc`` is a read-only
> +  ``struct oom_control *`` whose ``oc->memcg`` field is verified as
> +  ``TRUSTED_OR_NULL`` (``NULL`` for global OOMs, trusted pointer for
> +  memcg OOMs). ``cgrp`` is the cgroup where this policy instance is
> +  attached. ``handle_out_of_memory`` is required and validated at map
> +  load time.

Is "validated at map load time" correct?

bpf_oom_ops_validate() is the struct_ops .validate callback, which is only
called from __bpf_struct_ops_map_update_elem():

    if (st_ops->validate) {
        err = st_ops->validate(kdata);

That runs on BPF_MAP_UPDATE_ELEM of the struct_ops map, which libbpf issues
from bpf_map__attach_cgroup_opts() rather than from bpf_object__load().
An object that leaves handle_out_of_memory unset (or uses an invalid name)
loads successfully and fails with -EINVAL only at attach.

Could this say the check happens when the struct_ops map is updated or
attached?

[ ... ]

> +``int bpf_out_of_memory(struct mem_cgroup *memcg__nullable, int order, u64 flags)``
> +  Acquires ``oom_lock`` (waiting interruptibly for fatal signals if
> +  ``BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK`` is set, else returning ``-EBUSY`` on
> +  contention), accounts ``MEMCG_OOM`` for non-NULL ``memcg``, and runs
> +  ``out_of_memory()``, invoking any attached ``bpf_oom_ops`` policies and
> +  falling back to ``select_bad_process()`` if unhandled. Root ``memcg`` is
> +  normalized to ``NULL``; dying memcgs return ``-EINVAL``. BPF-declared
> +  OOMs do not panic the kernel if no eligible task exists, skip
> +  ``sysctl_oom_kill_allocating_task``, and omit ``dump_header()`` noise.

Is the claim that BPF-declared OOMs omit dump_header() correct for the case
where no eligible task exists?

The suppression is only in oom_kill_process() and check_panic_on_oom().
The no-victim path in out_of_memory() still calls it unconditionally:

    select_bad_process(oc);
    /* Found nothing?!?! */
    if (!oc->chosen) {
        dump_header(oc);
        pr_warn("Out of memory and no killable processes...\n");
        ...
        if (!is_sysrq_oom(oc) && !is_memcg_oom(oc) &&
            !is_bpf_declared_oom(oc))
            panic("System is deadlocked on memory\n");
    }

Only the panic is skipped there.  If bpf_out_of_memory() is called on a
memcg whose tasks are all OOM_SCORE_ADJ_MIN (or that has no tasks) and no
bpf_oom_ops handler returns > 0, the full header, including dump_stack()
and meminfo, is printed on every call.

Should the documentation limit the dump_header() claim to the kill path, or
should out_of_memory() get an is_bpf_declared_oom() check before that
dump_header()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46974333971
--===============5180565946832035652==--

