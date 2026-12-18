Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EBE0606A329
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG89l3kU
Received: by kanga.kvack.org (Postfix)
	id 9CAC26B0748; Thu, 17 Dec 2026 19:24:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97B746B074A; Thu, 17 Dec 2026 19:24:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86B366B074B; Thu, 17 Dec 2026 19:24:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 621B36B0748
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:24:46 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E55E61404EC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:45 +0000 (UTC)
X-FDA: 85555208130.05.E6B5D8F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 61B50120005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:44 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YG89l3kU;
	spf=pass (imf29.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553484;
	b=B2vYYc8S8Yi+VgWXNNQaI4u/YRhkYB9AFejIIC52Eewk14pj7nvqzhbkBKvb/wORQKxn2E
	lwA7G8GlzocH2+fE3sTZPmdrXzvAE/yNJ66OjVJV1UAClcEo9QB8V3PEHJQ0MMFKIu20tw
	ExS+qjV24senEv02AWE2NPrG5VfeBUE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553484;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UAxNRRYZaOEdzmMRzDdx5nzo38UZJgM+ObETOKBA27E=;
	b=xd+rypZbY2XJDo3RiVQuenQEI8UZ66GmyJiwEBQcQys0XrF6rFX8CW7a0jVy54/kdBVpkr
	FF9K7iFtr8piR35iYVmTan5EbDwmupwM3aOuq4eqCE9Hz+xtWgNBwONWKexfc2c632j2dX
	zoBg4Z9quW1d5sInK8VdSj186hlXn+M=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YG89l3kU;
	spf=pass (imf29.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DC5C261927;
	Fri, 18 Dec 2026 00:24:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861851F000D9;
	Fri, 18 Dec 2026 00:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553483;
	bh=UAxNRRYZaOEdzmMRzDdx5nzo38UZJgM+ObETOKBA27E=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=YG89l3kUZoYLkZ7M1VtgTo0RXOrb73Pi+/cG7jryXgdB17u0Gf/PHsKQVgTly4ntQ
	 9pjiBcPU/SQ8UaSzrgM/4vCm/JAglenEBCsnBmFOrGEwpwCWBDG536OrSlzToo9LfG
	 dj4iBMRkOX4/kHWNkYKcLnyaxc9FHK+8g7+bbRwehCFS3upL+G7Ht6aKznnFoSs4D3
	 pPZL/FJaGmtylZutnUTLfKdTOdEpbMkzROxIIj/fCD7pCJXFXzgXslw9x2tiTidZH3
	 0mUG8384ToOx6cpb8hOLaDUX/gB+JeUAymYMK8OBnwaoosxr9nq2ih0BPD3+U7bsId
	 ESjadXDOfHeGw==
Content-Type: multipart/mixed; boundary="===============4122948030541249102=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <2188486b0321eabc9c8aa7bef6422f9d4a2f8add588c520b7b1d96ed8a3ca569@mail.kernel.org>
In-Reply-To: <be749f9790856461a927bc3188ba5a749de0e5e1.1797549893.git.bgardon@google.com>
References: <be749f9790856461a927bc3188ba5a749de0e5e1.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 15/36] bpf, preload, oomd: add bpf_preload_oomd_reactive boot loader
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:39 +0000 (UTC)
X-Stat-Signature: gqpfn1jyj7xahq5iziuwdjucqsxtfxf9
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 61B50120005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797553484-630035
X-HE-Meta: U2FsdGVkX18hyrGkG3JzcMvOVlbWD0NQWSu4vFlELlNqWm3Mb1HaWtCIk1+LkOyiX77/nxhjnUb1Gz6uRHf7x+w7CDvKv2aY9sxFHT01oMGFkS8I3xUJfcmjfYL9uyMlah1tC0wAM2AkflVME6x+Fk84UlF9aTmCKShPUWWWHPmqsfU9ftiFBevHqwfijVX+RZkZJduckbtN6C35f29MOl4BlIUO5rP6c0pCR4flAiUs+wqHRZcyDABUi5jn2IX106bWpwNZ/NNDKg5QbRBEJGTvNVyqmGid5alULN4lJ5vjXSh2i31eAhlCor5Mhu6YoZ159+FiSWV9utjWqlDUP20u9QPcFRrcBBdBiB1Lbx2qjRl3XMf1LhcRLjCSGpgP/p2OUlEMxRKWVOECKW24x52s8Jk0JGLshRLeb5SYJnlNy9RsT/r8cg/e1nwsDZtdnedfiS+5uWPd5F0yLV6nGlRxgpwyqLa5UuoDVnxUIwWzi82xsyDuUYl+pBqCQshKlAkMPRN/VtNskqw+TBDgRBvGHaxNkPjqrvNPiFjnrod8qKP+aFTy27gwxyF71gr3V/dFS/mCeFIeznLVU0x5JN9up+vb+jimDIg7BExhsK/0Hewj/Ljl0CUqhEdsCBxz3C0SITXdOM1ruLnhoypNpiKFLRhmAeun/Nla8gD3YdfI7jJeSKd8HqSRU/QvuVI7sFtRX3KyL8OBOd0fua9HuMfMeyLBX6VRWw61NWtf3Yaf39gnexy9cdR51o+uqudx7St0Zv0EdAbVBDonvJWhaQFvI+dCtXE7qmz7285N4EwP60OkBssqPqOVTmHBhk5VUTHN4tdauyC5fvN8kVVYh3481uRpLyaqbWtMHsX23Y9L911Hil66FxDJ4Xx4jRuT9rZwcYQ/LObI/TXC2E954yBG5wldspCDW3L8U30jQwgQvfY4GQLEVK/1xgIyhppG3JUhA/fHCsZw37nEV3M
 y9g7VqFQ
 X8n/+fL3S52Z1lLER6CIJqnweRrBzRed7eo2fBUvVUEg85zL0eYDzLsYZNVyM0w41JIbAF8hyhHEndE381B8BS4ZKpFvPiUUmUf5pfIs8IaUqVgZpz1V9jtAn9d20Me2LY+HoErojQII3b6kDIk0whAnRllDz/oYtBHEpLiCxf6AOrtpWa6FV4taMm0C0iILw46Xj2dvXeHJ36xj3IOdq8eYFQdLGnZ1clUA54H9gJ3VaMo5aG88oDybLUKHmtPF2xhT752BLiCgYuAG0lYKKIszPtxzMvvKm6qwUxJjVSieFaQX7uRtYy/mWksqyGtt1ZDdvXmoOBg3k0ZWL1KHs/gUP95Hs3C4SWMQcbijj+7e/8jGE/NvkPaQbQI4g5UHtLbGyVQNTdoCCNkwj1IrhhTYlUC4pbIo245TJX4++JDW6R0ou8tFro3/jTEAarW04Oc8mx3rkgLX8qthlwFkyp7YO/4mtrIaiiy3odo7FV3RJLvDdwG31kuq6LkWr17kG6SgLdAeO2v1H1P2do9QkxnSfDzgW1HVao0NdHsw5+LWPm7Stg6D9aeMHWW4vtvu2PDeeM6dvcPG2+F4dQE9ZiNoqlaYY55owTnAdgZi1tEvrBDnGz/q2dZodGUPph/AIk7+QIhpV2N4Izj6PBERQykRq1CfMAACtAQMoRH+VMqdyjYVOav4IIVQvHUIZweCI+OxJsJXWIPtda5Ehx81IwO71R9gOz6xPg3KR1r+ij9TCJmIbucubukiFSYhisbKC6v8qFfts93msEUQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4122948030541249102==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add bpf_preload_oomd_reactive boot loader

TL;DR: BPF_PRELOAD_OOMD_REACTIVE is selectable on PREEMPT_RT, where the
verifier rejects bpf_timer, so the policy may fail to load and attach at every
boot. Should it depend on !PREEMPT_RT?

> diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
> --- a/kernel/bpf/preload/Kconfig
> +++ b/kernel/bpf/preload/Kconfig

[ ... ]

> @@ -18,4 +18,12 @@ config BPF_PRELOAD_UMD
>  	help
>  	  This builds bpf_preload kernel module with embedded BPF programs for
>  	  introspection in bpffs.
> +
> +config BPF_PRELOAD_OOMD_REACTIVE
> +	bool "Built-in BPF OOMd reactive policy"
> +	depends on 64BIT && NET && CGROUP_BPF && MEMCG && BPF_JIT && BPF_JIT_DEFAULT_ON && BPF_EVENTS && BPF_LSM && DEBUG_INFO_BTF

Can this option be selected on a PREEMPT_RT kernel?  The embedded policy
uses bpf_timer: start() calls bpf_timer_init() and bpf_timer_start(), and
its subprograms pgscan_wq_cb() and pgscan_timer_cb() call
bpf_timer_start().  The verifier rejects these helpers on RT:

    static int process_timer_func(...)
    {
            if (IS_ENABLED(CONFIG_PREEMPT_RT)) {
                    verbose(env, "bpf_timer cannot be used for PREEMPT_RT.\n");
                    return -EOPNOTSUPP;
            }

Since the light skeleton loads all programs in one go, a verifier failure
of start() makes oomd_reactive_bpf__load() fail, and
bpf_preload_oomd_reactive_init() goes to out and prints "failed to attach
the reactive OOM policy" on every boot.

The struct_ops handler oomd_reactive_oom, which does not need the timer,
is then never attached either.  The enabled module parameter still reads
Y.

PREEMPT_RT does not conflict with any of the listed dependencies, so this
configuration is selectable.  Should the entry also have
"depends on !PREEMPT_RT"?

> +	help
> +	  Attach the BPF OOMd reactive policy to the root cgroup at boot.
> +	  bpf_preload_oomd_reactive.enabled=0 on the kernel command line
> +	  turns it off.
>  endif


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============4122948030541249102==--

