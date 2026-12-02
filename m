Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D4E9606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IitHUOSs
Received: by kanga.kvack.org (Postfix)
	id 6F6326B05BE; Wed,  2 Dec 2026 16:58:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A6B56B05BF; Wed,  2 Dec 2026 16:58:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51FEC6B05C0; Wed,  2 Dec 2026 16:58:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2728B6B05BE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:58:57 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9199C1604D8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:56 +0000 (UTC)
X-FDA: 85500408672.07.9D5DB43
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 0BE55140010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:54 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IitHUOSs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248735;
	b=CbmYvNZedVbOm/MEce63GwyLHIyVV46xuScX2g45jH8Do1ievHsQnI2qVtLgIAV3JFtfv3
	EknUcn4G2viVtv1XfK+BJoh0F73iEG33/m2/bN7/Kt2kKtyScFQHdoCG23rQCWvYXO+053
	YdlO40cD1/7alPovNJj3PULspASBsJM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248735;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g6ILhcmnUeywaqBNkDuVlI1uiKJkIdI9PgoYmHj2XFk=;
	b=MnOdjNMF7so24xCdpoaue1AThr+fPA6vh69FUaS+ISbWoH0nX02yW5W62sjTHtlDshu973
	YnoGpgnHpjsi3Q6n8r+0CUlrh9pJyXRCxBT/gib1PhaWWpLXkg57zuC/vUMxM2ChZddMfJ
	0wEHjTRFiJS+Ht7a0MjmsYjQQa9mwqg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IitHUOSs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A2CC36258E;
	Wed,  2 Dec 2026 21:58:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D251A1F00899;
	Wed,  2 Dec 2026 21:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248734;
	bh=g6ILhcmnUeywaqBNkDuVlI1uiKJkIdI9PgoYmHj2XFk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=IitHUOSsyhzICvpZGj5U6sBLN9mW7z5aVn24ekE2g0PEPSQ/LoqnXsqTf+AZhpZ8A
	 K+rHVZjaoeaxy5K68692CCh6z4CFiczJGBxMciaVkk5rswsEtZBi+fSCv+GLAHEkqt
	 UNlWvkKezIlUzcvVkImNXrexR345425BD8tPBUZ7774Uu9xnybbmtFzpQEVGpF2hvj
	 L0uIJ5TZ+Sff3ki9+UNjT+D28aVy3PTYCfb1fZGYEqBKyUsjX0vBtWP7Vtg9d4WNSl
	 vS3HnjQFE/Xs7qHxj03X94tdmnzmQVEC7YoDX7il9TJXznT7d/VQcVTW9YHx/gC/DZ
	 lTQnTkjpNAFcQ==
Content-Type: multipart/mixed; boundary="===============6612693469847642308=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <9e09910d27a7b276fe3b1120e52d1b4b2960a6a512caed5d73db2f18be43c32a@mail.kernel.org>
In-Reply-To: <20261202210415.517651-13-bgardon@google.com>
References: <20261202210415.517651-13-bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 12/17] mm, bpf: introduce bpf_oom_proactive_kill() for proactive OOM prevention
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,mhocko@suse.com,brauner@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:58:50 +0000 (UTC)
X-Stat-Signature: 7jj7q9rijnx9dkeea3dx6tb6oxwsxxbn
X-Rspamd-Queue-Id: 0BE55140010
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796248734-263089
X-HE-Meta: U2FsdGVkX1+NY7cTsThcxy0uda99Wuvkrhwd4XtGBaM3P3YzFUeUsR0Aa1WPggc3vp0NP6y2ptAK+W5ov8CmjWJ9GpM+xTU9ywGKHrrN5Rj2eqkcnFnUCSvCBi2zaZeugH22oXXnjTSsJKz2uDwtqBnXkYHu6msryYIDQcQQIpRfqV+dbX+rgpUKNcEle55gMDh810Bhz/oK4PnHww4PPSY9B9c5V+g64bRwb7t7PF+gRDDc+3AkxbteM2n+4AQDIKSiaa2uS2gn++0t5xUrGdnWnipKVevb7rp4HxXVW+pH0/dnSLbV4vaiKmKVww30V7/TWNNfZpPZEHvbaYTwfw7fGnQYJKcrfl48x21I4BDebODGEgguwUKib16xNVtykTg6t8YkQIgjE6JmxXsYQF2XwN+GRPcZUM/F3AozelIlq0CGyJ+mXbCpn9HgzfZ2loEKn8i5o5R7NeBDjOVEN2hn07Xe6ucXOnnn8FEDioweMYkBtb5PDKLEgHA/qIE+oFoZdHe/U4Yqx19gawcHTCDY7cxCI4nStY9pqcw0IxT4WVaUNaODqwSC55FTcFph8ZEvVw6eu6dg8kybIlwHn/RnYtHSSixJH8PPWZySztlolcrcFDRuAtm997YQA/sh4AXi245an0wnlrndPEzTuDJZMiSLOhXfX7n/KCgrEBMcy1e0aVmTmodWJRZ6mRkbHhx5nYDNKPVSIxJDri5OY7fz4yAAvQX6/NvE1sxVZv9J528/det4hOJF6Cmhvt3gszKz3wb3Ty94+tiAuuYuazsX41zU1i6RNCF4TY/lihQ1Vkb7tikmiqAu9+9Z5/Ev2XzUfoiK88MyXuW+y8UIfnd9NXxnr940i8JP7G1Wg1ka4nSEEuAFJ2aPWU+adUOay5b8tQrbu+ZsaikSsAGNSuZYrPmOtGZPrwXtyibUa6Opv7AfZdYgHkx6D+96uI+X+DO55h3CsS2TvLUNedK
 uF1npoHC
 SBZnoIeCTTwBEkzip8UzOq6KHJRuCL0NXrHijniipbq65s49is36iBTEt3s2zcQwv8Wbn4YqBn1VUSjVFTbgNSDWgUWqhYkmxRkDG9JJC/n/5ZFPpdZldxPb8fF07b78l0nrNPJ3rIUbphD2QrjMg3cjv0j+qx6l9QFaQDKZPO69d9nMidkyxxhvRzuXYzltCZ6ej8JB7Z/gADjYUorrU63tXpHmcenG2BkGvMII1gzAHbrtjab/cRvciAs6I/qcd5//aDuOa8pkd8C5V6DjgIGIJHTdE8hrBUMhajUq+aqgC1oa3bDYcxNsqFTPNHyFMcnpB8GBPZGv73bAmypM5KwQNKS2MElGnqlXpQUjfMxUyKQMN8giIXyZfdwJbEkwNpyOxVrE5vU+gr4W7KLONSIo7ZBpITU6wlC4QyN8jVT5OR+N9+JBxJxpYY1F3V4xdO0IIs/uNaNhQ4eXE4gFfoqOUvLZWYTG/rGO6EOM+62AZMlODTT1eGdtxLMPZlgveZc6sgCMYXvYaK852eM1EFNsZa3Re9iwxJqtIM/5Q8Suc/JN6beVycxIANuvIB+UPNn93dJ3kLSmZ7LMeok34PoXBZcQlfmXsZ3O2cL7CyZ24r12fKvpL5pmrRuYX4x2TjaBWQscd2rM8rO04z3Lp5jsApFwT/auvPPXp+b3y1BUPJQpmF0xSwsGYhrfIf7OCyxucagCKg31DBuGBNip4c1Ny3HDeiT91bjl4ZVZSrCOR41AbCP5SrllB8Ck+GSjJNSXvtzvYFnAqaR4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6612693469847642308==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce bpf_oom_proactive_kill() for proactive OOM prevention

TL;DR:
- bpf_oom_proactive_kill() may let a CAP_BPF-only syscall program SIGKILL any
  task; KF_PERFMON or capable() check missing?
- Changelog claims direct PSI tracepoint use, but the sleepable kfunc likely
  can't be called there

>     bpf_out_of_memory() invokes out_of_memory(), which falls back to
>     select_bad_process() if no attached bpf_oom_ops policy handles the event.
>     It cannot directly terminate a specific task chosen by a proactive
>     userspace/BPF policy.
>
>     Existing userspace options (pidfd_send_signal(SIGKILL) + process_mrelease()
>     or cgroup.kill) cannot atomically honor memory.oom.group expansion from
>     a chosen task, do not record memory.events oom_kill / oom_group_kill
>     counters or unified kernel OOM logging, and cannot be invoked directly
>     from a PSI tracepoint callback.

The changelog lists "cannot be invoked directly from a PSI tracepoint
callback" as a limitation of the userspace options, which implies the new
kfunc can be called directly from such a callback.  Is that accurate?

bpf_oom_proactive_kill() is registered KF_SLEEPABLE, and psi_avgs_work_tp
is declared with DECLARE_TRACE(psi_avgs_work, ...), which is not a faultable
tracepoint.  A sleepable tp_btf/psi_avgs_work_tp program is refused, and the
verifier rejects a KF_SLEEPABLE call in a non-sleepable context.

The earlier patch in this series says the OOM kfuncs are reached from
tracepoint programs "asynchronously via a sleepable callback (such as
bpf_task_work or bpf_wq)", and Documentation/bpf/bpf_oom.rst says the same.
Could the changelog say that the kill is reached from a PSI tracepoint
program through a bpf_wq/bpf_task_work callback instead of "directly"?

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c

[ ... ]

> @@ -1413,6 +1483,7 @@ static const struct btf_kfunc_id_set bpf_oom_kfunc_set = {
>
>  BTF_KFUNCS_START(bpf_declare_oom_kfuncs)
>  BTF_ID_FLAGS(func, bpf_out_of_memory, KF_SLEEPABLE)
> +BTF_ID_FLAGS(func, bpf_oom_proactive_kill, KF_SLEEPABLE)
>  BTF_KFUNCS_END(bpf_declare_oom_kfuncs)

Should this kfunc be registered with KF_PERFMON (or have an explicit
capable() check), like bpf_send_signal_task()?

bpf_declare_oom_syscall_kfunc_set has no .filter, and a BPF_PROG_TYPE_SYSCALL
program needs only CAP_BPF to load.  With that, a program can do:

    task = bpf_task_from_pid(pid);
    bpf_oom_proactive_kill(NULL, task, "x", 0);

The call chain is:

bpf_oom_proactive_kill()
  bpf_oom_kill_process()
    oom_kill_process()
      __oom_kill_process()
        do_send_sig_info(SIGKILL, SEND_SIG_PRIV, victim, PIDTYPE_TGID)

This can SIGKILL any task that is not init, a kthread or oom_score_adj
-1000, including tasks of other users.  With a NULL origin,
mem_cgroup_get_oom_group() uses root as the domain, so the highest ancestor
cgroup with memory.oom.group set is killed as well.

bpf_send_signal_task() in the same generic set is registered with
KF_PERFMON, and bpf_oom_kill_process() was previously reachable only from
bpf_oom_ops struct_ops programs, which need CAP_PERFMON.  This wrapper
reaches the same kill path with less privilege and without the kill(2)
permission checks.  Neither the changelog nor the kfunc documentation
discusses who may call it.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46974333971
--===============6612693469847642308==--

