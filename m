Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D202606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5nSWN80
Received: by kanga.kvack.org (Postfix)
	id 24BF66B0726; Thu, 17 Dec 2026 19:05:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 222F16B0727; Thu, 17 Dec 2026 19:05:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 160486B0728; Thu, 17 Dec 2026 19:05:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DFB896B0726
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:05:19 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 76EFC14052B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:19 +0000 (UTC)
X-FDA: 85555159158.12.10EAB36
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id D4A531A001C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:17 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K5nSWN80;
	spf=pass (imf19.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797552318;
	b=Ke/b1af/H36xyqLkEmawsjEPtAKLU/oLKT6Rd7NAkt3fl1t9ioneYwgFiaIiu7qP0T9bO7
	dwfPwFrl1my1MoT5je6y5SEUaB+OdBaZdpBuO3hAz29xEzMjR5MSftvHPSiL74InYmcY3d
	9MjxUgv5jH/qbnSjuLEv9rjQuRhyeN8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797552318;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sd+Dqc9IBuuXiQ8KUvvl2J7aMumcPXrjPapW21S5wgU=;
	b=OXVbBtiDOok1r/InW0jM/7HmAgWnh70/7Eeh3fB60BgGn/wg0I+biguXAaQGGu0UIdfZc8
	T6NtcVlLe7a0XgBkTnPVUKfrNoRQIE6JiT3Vi79lNJW+YjvGvX81v7jH435NZUjBG6ZEix
	tIRRJ3a5SRDLzA5CxAaTBwyWj48URTI=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K5nSWN80;
	spf=pass (imf19.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1101140203;
	Fri, 18 Dec 2026 00:05:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C594C1F000D9;
	Fri, 18 Dec 2026 00:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552316;
	bh=sd+Dqc9IBuuXiQ8KUvvl2J7aMumcPXrjPapW21S5wgU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=K5nSWN80CYW8h9JUG4QpfxAOiZiUn7vi9V+M7Sl1IPqwMIfiZKTXV/qe454anJ8li
	 /SThjR+B89kUghCWFVoW9aZEiA8EJUEhh3E7dLuabFosMjEzY7/3Ie+45zngezTMyy
	 px8o9DeEYTR4jAVHpGXf4MLDa76YeEUloSNjVDWpk6HrRHWgJC6WcO4a1RfhEHQp9K
	 bwWDd5kQ2wQ71Ttn53jp98DnYa80izTqhn5n/4tSR5eN3c0R8Eu4c78CjzBQHR4UFR
	 TuGOoZ8ncvoNDNgwwr/adkyO1OjaA8xUK/UJOYldUGoOntW3Oma3++6hAvp2D8yU6O
	 KiW1MM/E7gQUA==
Content-Type: multipart/mixed; boundary="===============5205276494669047253=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <26117fc235ace8c0878cb871bfe6b6c00b03932f1ddfbb9eff7cb9c2d66fbfaa@mail.kernel.org>
In-Reply-To: <c6b0cbc390175bbdf64fcb6a56d30824780adf73.1797549893.git.bgardon@google.com>
References: <c6b0cbc390175bbdf64fcb6a56d30824780adf73.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 36/36] Documentation/bpf: Document BPF OOM handling, kfuncs, and built-in policies
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:12 +0000 (UTC)
X-Stat-Signature: ikzh6nh3s1zjdsn97awtdsmi89w9u77a
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D4A531A001C
X-Rspamd-Server: rspam01
X-HE-Tag: 1797552317-343715
X-HE-Meta: U2FsdGVkX19LvBvlBnuTCxZr0U9evDuFkIodkHXbWC0LGQMixQlzrNA5InpkCN1sw7BWxR9rx+wMWFV7LN3jJgXRQhlwERx5yg2lBt+m1wjzOKY+ohDTUb9WrNBu/IEa8urAeZIfVOBNQNTUbtQXu4QDrgdNL22uiTrd6S04BhXU3liZrFb+5UdWe4eteoupdbEBdx6TOrOAFOsaZOxpVRjJskn7Ih2QR+8CSyq8KTOBiGqxBeSBMjLC3F3bVqVJyhQF+ubiRx7awwEYrPKbdNvd4Dh0og0WmHgoGnBdEXKntUKnDmK0pQExBcTvJM9bM/C6QSe7iG3kbxEbqLRg1+825movdKs0FdaIgKTVTZ50a791/bQU46eqtVke8nYYSCMoQcTJt/d3u14fUrOZ+KO6QSrQ7DRZrKHb0SbHPfr40FDWnyK0IfNejOnaogAjaCbecOS1qNj0VDSyeXEaXW8wKTFVr8iVjvXXSKBywndP9gNdLk/4Hl80e6m17B0aNqyQ9r9n9ppZBC9SfXC+GOBPrcjE7Wl/3zEQyUoG6WFnjpF1jsmCAQZN2W7MJKMh46iLvd3eaBhe6EeH+rLRPUenbrtuXNB8YqxmfzcM4ow26j4MHfQ9g/0V3hhcVeCpXQT/+h6I5bA/ugX1NzKJqfkIltW5RFju/kWCe6BYZDTtjs6vKN/tDtauo44+mIhIPERMbFPMBXWpaFVhVLW57//IgQFXomfIwk6HCMYleDfxINWQZv17wEymdblxHzTZ1pexWMB65tOyTF77JsyH5pEU6mnOSyEB4lOYExwDwDiqnrn8134FYPC8FPtcl1IA3QYH5qfqNE2Y5lCJSpLsP5oVxJjyvZWH1Lbrg6IQR1ZeuJcjEbgeyHjLPYiKpUuE7FjG5CTZDEFZoSm6MN7Uz+kylCFu6vQcJgSH6eyY/GKCKIeL5Xr+n4UEjT7OoIqjCrL/M+DGwshX7mI5wNV
 AcduqRU3
 9cUvRmnfwQ4DgjzRWme2hPEtqzZ1TMW2OfvJvylH1b07dnbnxPhnoMhoCDJM9lFz9HWLTzQ5UdtHymgfc6BMJtn9ZeWEG7RQHtXaJcY4CyBURXf/l8TicTbM1GaGmNQBY+lboh/UrSUNkSwwDOIKj2ZxDft9MjHHzxyVgJq3l0BZeN9wiRo8IuxjWCJisj3Bi9g6VNIWQCTW/BUy9W4t9uhtGZi0UNm5faP/NRNXrIvG38vKyu9KUMPOzTqXOUj+/NO0GV2Totb9GCgCDKH2Hqtr10+xNj1n5iPWfi1uuYHjgITP0ZKkg1j+77cINyB7FmWQ5ms/0bKLTDNNRTjz+aKUQI+Zoj5lZ/CuQ2Cm+rWcxkLghj64IygUaVGIWrysz3NzYbFBCcWJ184bXU4h4jdaFFTZH1cfV29zuYEqolqO0NNzRZ3tiMw8kTwfuT1nhQrm7J6yRaPPujZ7rkyKX9cetx31tQTULoQk6L0eBNDv4HUTKSy1uqEJPrHTok2lph2DiZjOeShzLWbn3QHeBRmbdQKLC4pfhsh409No9psJQjJllKW7bd/LcO5T4GR56R23LYHBq4rYsdvtna0kuKsoJnoLihG4GZ9c10irQYSM8+TkK1hXphnyJ0f1q2GXSwbpxuMmFxvnGFMuetiIjBndfP+TR+uP1CP26MhCRadS0v8ot2glMn1k5kXLyd9L17WQCdr825TA/BCXiUEq1JB1Zpw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5205276494669047253==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> Documentation/bpf: Document BPF OOM handling, kfuncs, and built-in policies

TL;DR: Docs-only nit: the bpf_out_of_memory() entry in bpf_oom.rst omits the
CAP_SYS_ADMIN requirement, several -EINVAL cases and the return value
semantics.

> diff --git a/Documentation/bpf/bpf_oom.rst b/Documentation/bpf/bpf_oom.rst
> --- /dev/null
> +++ b/Documentation/bpf/bpf_oom.rst

[ ... ]

> +Kfuncs for Proactive OOM
> +------------------------
> +
> +``int bpf_out_of_memory(struct mem_cgroup *memcg__nullable, int order, u64 flags)``
> +  Callable from ``BPF_PROG_TYPE_SYSCALL`` programs (and their sleepable
> +  ``bpf_wq`` callbacks) and ``tp_btf/psi_avgs_work_tp`` (via sleepable
> +  ``bpf_wq`` / ``bpf_task_work``). Acquires ``oom_lock`` (waiting
> +  interruptibly for fatal signals if ``BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK``
> +  is set, else returning ``-EBUSY`` on contention), accounts
> +  ``MEMCG_OOM`` for non-NULL ``memcg``, and runs ``out_of_memory()``,
> +  invoking any attached ``bpf_oom_ops`` policies and falling back to
> +  ``select_bad_process()`` if unhandled. Root ``memcg`` is normalized to
> +  ``NULL``; dying memcgs return ``-EINVAL``. BPF-declared OOMs do not

This isn't a bug, but is this entry complete relative to mm/oom_kill.c?

bpf_declare_oom_syscall_filter() and bpf_declare_oom_tracing_filter()
return -EPERM unless capable(CAP_SYS_ADMIN), so both the SYSCALL and
psi_avgs_work_tp callers need CAP_SYS_ADMIN.  The bpf_mem_cgroup_raise_max()
entry states this, but this one does not.

The -EINVAL cases are listed only for dying memcgs.  The code also returns
-EINVAL for flags outside BPF_OOM_FLAGS_ALL, for order outside
0..MAX_PAGE_ORDER, and for a memcg with mem_cgroup_oom_kill_disabled().

The return value is not documented either.  Should it say that 1 means
forward progress was made, 0 means none, and a negative value is an errno?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============5205276494669047253==--

