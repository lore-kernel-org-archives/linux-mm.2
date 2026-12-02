Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79B59606A333
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiUmMKv8
Received: by kanga.kvack.org (Postfix)
	id 1ED0A6B05BF; Wed,  2 Dec 2026 16:59:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14FA06B05C0; Wed,  2 Dec 2026 16:59:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03DA36B05C1; Wed,  2 Dec 2026 16:59:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5C1446B05BF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:59:02 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C5EAB804A5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:59:01 +0000 (UTC)
X-FDA: 85500408882.18.F28CC19
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 30A3A16000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:59:00 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kiUmMKv8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248740;
	b=LW0FiT9jqJ3LItL6DPViKv2GKjHomewLeKC4vWv1KbnkQEBvHE3ZMemqLhUOlt7rXp/7WL
	pBxCBWPgMr5GJQokRohWg3xU1argyXOIVW+NjHik3uc34tK7bile5IcdGzdWo0NjHg5BDw
	Q/tbLIXrGht0yrTmamXhHpegiNg8r80=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h+0IhSfrxFADo4CpptUmbRst2l8dDfkzSvD/U28sZ6U=;
	b=vR47cOanBiqboES25SuABmBA/zuPV5OABhKfhpL4jA2I4qdVE2A5i6uCIN3q5ze2hD+hiG
	2tr/aKM0koQhAlon4c7ncx9woAfQizcUcD3BJ8GylHPYYG3CmSbPZv1SLH6WgBbx2ruvrc
	RrgSXmIWx9F+vRZTIA/9jWbdfa8luMM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kiUmMKv8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B905E60F75;
	Wed,  2 Dec 2026 21:58:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490001F000C1;
	Wed,  2 Dec 2026 21:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248739;
	bh=h+0IhSfrxFADo4CpptUmbRst2l8dDfkzSvD/U28sZ6U=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=kiUmMKv8hYJSoTk0KWyvnfR88ykUrm/OoPkH6OsW5UmyWLURzvpdpTx1vyMV2vM3T
	 3fkN1wkpOKAI249z/0OqThyV2y15qzdxOdxzDXKBkZ64Hkgcm5ZhE6o66tXTAMe0se
	 7bZkJUt/rPD9vZ+427YCkl9+IP6Q44rH/4hKYN1t3EKSWmR8pK9ahzIsSsje2ZVkTo
	 rA4WTtVS1hlk6H2kpIx7WRRVVqu1Q1MmYKaiVrHpDDzcdDOYKOSEzBX6IZPC2CZX17
	 OQTCelJH/yiwQ0RPE1Vjkz1jiDY0WWPwR4k2sF4qGgfUAhPkvPU8G+DC8kGNqJY46T
	 eFZd4/AD1m9qg==
Content-Type: multipart/mixed; boundary="===============0501742986785720925=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20affc97bc9fd53eb70536943780fc009072d6d3b5bafc0c33f0ae913cf2f070@mail.kernel.org>
In-Reply-To: <20261202210415.517651-4-bgardon@google.com>
References: <20261202210415.517651-4-bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 03/17] mm, bpf: introduce bpf_oom_kill_process() BPF kfunc
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,muchun.song@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:58:56 +0000 (UTC)
X-Rspam-User:
X-Stat-Signature: hncajm6j64rtwwxp4q5shpbrys6mbd4x
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 30A3A16000F
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796248740-327250
X-HE-Meta: U2FsdGVkX1/+FmzvX+m4xWTV/vcr8/Kr8WHJk4BpLlIdM7Hj4LxTwdhtE8mKPOWQJ0CqHbDFwoFwyVTAvI9S8sMMHPf5HK0dR8kSk4Bp9BW6MY7YD3WKv+7XuaZquJKRmuTde8RVJnmJuBNmgEwRP8gjs6xVErcLfXwVT8TIIN0BL1vgFKflh/biwAzbFJa2pH3hfwqgPdHC68M3nqoi1xIw71ANCVW07eS3ZW4RMG+SJcTNatnODX6sNWC1KkjxBMZxA4imRYInl3+1zVZk0N2ixo36g8Jxb+rapk1Xn1OdqG9zLN3mmh5ZjoKT1wbaSFfkKBj2NhpxVvwn7+7QywCQPwULPMDZLEzcxtzjSUnW5WQVThrysdR9DbLsTFrUrZW+tbcumOa61Jd5t9y57qMBrEuBdJy0I3tqWTyBv2+j+96Ps5aPARbGiqya3a0FSqgwWaZ5e24CHnTILlQADC664MZdSj/7BggAZiwZGJnQzeLf6vLPQVvMklXHM1DAR12DQoDmEh/F+gysVT/jrxGRh9R8wPGPWuN/PSMKDGlHQMzBSi+yh2L7Ph8M/FhjGqmdepowm7LNzU3ABoZtUiw0yYUNJdw61cfYs2HeWyNlgFubGSgxY7e+JvMcxJ4YqP7eVrki6r4ln5U7pdOQoKDHf6nEX9iHgsYORK/00rEj73TiRoKbwwYpdclh94jTHvkqMhCQptfT79eSTjAtSs0yezsL8zeKuga276C38JAc761K6AXg0MEQgf+GSPMBicSPweoIu36LhgmpG1YkLMlfaZtkZXrmRF8MinLK4LPHVvGyuOWLe6O8Rdn+6WH/8z+kwWQ+hHVngmvHy/KQl6HG9FIhtoGgQUwvms92Ny/78otZDPQnEoWHYahneMQKWMO0/DEEQoDfhQW8Jryb9yhegOZZtD3r66Pweo4yVpxISt2S5oD0lpdHVu6bOoPMygxKhNJ/Ec6Dyydx0wq
 BkEpoxXT
 4whUSHLoqYPLtO2ZZ6jSaFskrtzh106BmL2LYPeJTPiWXKeQ+A9wGcRAgdq55aZfAH/8po4goEuXz/FxQ3rZjBG/kqmSqiFf1dUMTgFvYo7g78bX2hkdmQccd6ArKls0A+807fFDCNeyNssofVFLlknIsI5U1RlRKvAiIipqkahMl3wL/jgrGHXAd9xpwopauqg/ENWm4WpSspXBL1IsEtW27Tym0mm2DznNvNw42t7jLKO4uWtunQ8xA1q5IGmJGJUF0kFMegKtrk9kqAjsyq4NYwQpVvq8ss1QFBbVCGGnbrlzbY1naQ6cAFvLKOCc3ch70zc0Ddum4xcFWcH6iyOPYx49dVhmZl7Mcapp3SUA1+0TZ//HC9OF412NnUzzZFmtKXpory7VvTtcQ2OfWvGl2aSfKEDvHqxuWteDnzVOrPPOFq7R6XJlhrvVj9K4amII0v8lKoY+YMvl8S3bt6oHXi7/82m9ezVt7GFppGzbrEn76JiGt/PayGfggPUefqMu+H1vVBIWTX2DXtf4C9gpZsFOp4oarKKw3NWxHM7FRgnnsBN5kEavomRSSH2ZQklcSeU8bd3YD0lIl2DNhlLu3qSq2oxQP0mQ9NtRTU3thkvWX3Abbv2dVZI0MCt69R3+B1uoI1rz2sTDjINtlylZTPCu+O+PwynRIvf6FJ9Hlqsy9rMll6jOySslHjxrgaOvKVJDfP/uCbW/D++uWKhew/vvl7pqYx4WSK98y1kYse/xeVJDEvd16p8YMTvbjmUhiPZMpQmCCgC4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0501742986785720925==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce bpf_oom_kill_process() BPF kfunc

TL;DR: bpf_oom_kill_process() may kill an OOM_SCORE_ADJ_MIN-protected vfork
parent, because it doesn't reject in_vfork() tasks like oom_badness() does.
The kill could also free no memory.

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c

[ ... ]

> +__bpf_kfunc int bpf_oom_kill_process(struct oom_control *oc,
> +				     struct task_struct *task,
> +				     const char *message__str)
> +{
> +	struct task_struct *p;
> +
> +	if (oom_unkillable_task(task))
> +		return -EPERM;
> +
> +	if (oc->memcg && !mem_cgroup_task_in_hierarchy(task, oc->memcg))
> +		return -EINVAL;
> +
> +	p = find_lock_task_mm(task);
> +	if (!p)
> +		return -ESRCH;
> +
> +	if (p->signal->oom_score_adj == OOM_SCORE_ADJ_MIN) {
> +		task_unlock(p);
> +		return -EINVAL;
> +	}
> +
> +	if (mm_flags_test(MMF_OOM_SKIP, p->mm)) {
> +		task_unlock(p);
> +		return -ESRCH;
> +	}
> +
> +	/* paired with put_task_struct() in oom_kill_process() */
> +	get_task_struct(p);
> +	task_unlock(p);
> +
> +	oc->chosen = p;
> +	oom_kill_process(oc, message__str);

Can this kill a task that is protected with OOM_SCORE_ADJ_MIN?  The
checks here mirror the exclusions in oom_badness(), but in_vfork() is
not among them:

    adj = (long)p->signal->oom_score_adj;
    if (adj == OOM_SCORE_ADJ_MIN ||
            mm_flags_test(MMF_OOM_SKIP, p->mm) ||
            in_vfork(p)) {

__set_oom_adj() skips vfork children, so a vfork child can hold a
different oom_score_adj than the parent it shares an mm with.  For
example:

    P has oom_score_adj = OOM_SCORE_ADJ_MIN and calls vfork()
    child C raises its own oom_score_adj to 0 before exec
    the bpf_oom_ops handler picks C (it reports the full RSS of P's mm)
    bpf_oom_kill_process(oc, C, ...) passes every check above

oom_kill_process() then reaches __oom_kill_process(), which sends SIGKILL
to every process sharing the victim's mm without checking oom_score_adj:

    for_each_process(p) {
        if (!process_shares_mm(p, mm))
            continue;
        ...
        do_send_sig_info(SIGKILL, SEND_SIG_PRIV, p, PIDTYPE_TGID);
    }

So P is killed as well, which contradicts the commit message statement
that tasks protected with OOM_SCORE_ADJ_MIN "are rejected in the kernel".
Killing C also frees no memory, since P still pins the mm.

If init is the vfork parent, __oom_kill_process() sets MMF_OOM_SKIP on
init's mm and skips the reaper, so the kill makes no progress.

Should the kfunc also reject in_vfork(p) while holding task_lock(p), as
oom_badness() does?  bpf_oom_kill_process() is unchanged at the end of the
series, so this is not fixed by a later patch.

> +	oc->chosen = NULL;
> +
> +	return 0;
> +}

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46974333971
--===============0501742986785720925==--

