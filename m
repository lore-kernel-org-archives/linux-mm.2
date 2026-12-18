Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49A43606A323
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoK/8156
Received: by kanga.kvack.org (Postfix)
	id 13E336B0744; Thu, 17 Dec 2026 19:24:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CCC36B0746; Thu, 17 Dec 2026 19:24:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAA786B0747; Thu, 17 Dec 2026 19:24:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9B8AC6B0744
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:24:34 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2F8EA1C3C3B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:34 +0000 (UTC)
X-FDA: 85555207668.07.D02C89A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9CCE9A000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:32 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="PoK/8156";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553472;
	b=MUbVNVXIkBqtS34/tZxm8IeiSUt7v0fQ9RWmt6XjhjdK9pGtnBowcZvokBYMz9Kx1RCsup
	0fadii3grPYvzyk/HpkP0PTA6Xu1DHpRl9kRxUSXzvU4cB2eut1PQnl+s5RWSNsvo3NYBw
	176Rn9LfaCexmu/DjJG8bdjp4fdzxvc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553472;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vqu5BCMjret90vQ8Gx7nCQrw9/y3jL0mDw4RB5x/eBU=;
	b=7/j6nQmPElLQ1PJv70cIp69HH+BfK130C5Ns6LXgcTfJmBWGymMkWtGuUUY51scywpXen/
	FTzM5O8+xYV3G6FCpPJX7a394PBvFK50Q2MxxAe+7HvTr/qv7B+Sogj1z3eo2ARcIzYu+u
	q3gQ5m7Cl1CXP3UTi7jcKA/X1yRgZR0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="PoK/8156";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 344AB60236;
	Fri, 18 Dec 2026 00:24:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C904D1F000DA;
	Fri, 18 Dec 2026 00:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553471;
	bh=vqu5BCMjret90vQ8Gx7nCQrw9/y3jL0mDw4RB5x/eBU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=PoK/8156p1efnlx9h/llDAeLOoGuIU5auBRi+N+f9Xhxxs9KeQiGA0Yfa232XBEFo
	 Z7VzKG4HZgpH8OGQG2kvy9KCVufs4SvuTW6Q0HT66W8hE0UWuardX0q++cOS+5zXdm
	 fe5lI4qgW+v905iohvFwTMLSxH+0c43406B0iEO4ms9fGC7UUBUT95cy2QG/qoib5k
	 ho3gLgdssBpzKG45wzWPENY5On0sSO+McVl+q6BqypewY729rfec2by/43GqCHIHtW
	 UmpXtHm5RvJ264g3M/zPqwUSe8Ed9WQ+G1GnFVnixgq5b2yPBYcsEFwDxBB/mSEuid
	 08TW4osvUE+Wg==
Content-Type: multipart/mixed; boundary="===============5526738823129795732=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <a40b8ce01a5943e71e4c7bde314d364edbb2050d9fec76c6758fd2913af2e41a@mail.kernel.org>
In-Reply-To: <38fabdadfe4637afb93f423086d5655a50575fed.1797549893.git.bgardon@google.com>
References: <38fabdadfe4637afb93f423086d5655a50575fed.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 30/36] bpf, preload, oomd: add PSI policy source and tests
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:27 +0000 (UTC)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 37f3kyyrm8qx4m55m9xuzj1s8kd8fswr
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9CCE9A000C
X-HE-Tag: 1797553472-600054
X-HE-Meta: U2FsdGVkX1/aAuyJkjDXJzOTlbgO+92sL7lYfFq9idXh0SeT313yrYZVkMTia5Ky9Z0SpN+6WNzNgpv46C2ydTDHOxBbxqCcT1R2WVBjWTnUE3agartZAs2yIFhhN+820xAVtBbF8fMKD2waWKtlGQ1rVNN7hz60ylSi7CeJGCY9V7YlBPhe5HtD+iMs3XR1pVVBrlgB5OuAJ+7QHzo7y29qk4RUO1/5ISUB1pkeiBwipGoCNpX70hD0gRRfT1FaEzpPXv5xF9P/BRd7Q3QgHkaY/DQjr//+EdA+2Nu67HoRmMd/GdWuLwTPo6XGEQhAYP1osjrTiQLTceYt2/FH7H3ECu2VgnbBmASrB5ChfCm+Sb6CbNGN0UGSwVNY+T1YDxX2VMwra/L4mFRVXakRg5BbjboVfYwcsey/CX3hju+2aokA6CAU+WTvhfpWzjGxPMWxZ+tvuVH+56qXyXJIylTieCMXsLhNo6somVSef/gNJ1sfbqFXq8z7z2wPbBT/MwRhU8fiohu8m2p7zbItpaEQufEcqlRtEfGUaRm9Y+GZR+Nspq8Vl1FLxNzcZB7nDkJ1YJ/B1lrYNEKf4HskXX3tJCpitbhIHiMVu2HPRBTd5xvyEpe4041zkJVbcfH8OIl+D3mt8bnLiPfhEnexmqFWixn2dcUMeFzdYdUTbk/aOStqzQDidR2BgPUE8xkk+rm64bDMSC6eyzwVpJyXxtXrYoH7ekslWvbMYyAZ4MWLTMAd/xnLYQcOcTVvzJmxCHSFPfampQlm7AfQrs9AVR2Iy6CyohTAUk7EIeTA9mCPOwQpitAjPpNr5HfD0vfSnbIBC68gCc/GaWs6VJihQ+mrMUHiNyGoyv+dm4eI3QCXbObTVSLcp6uJOVvzqCjVpamLTfycGkaEq7Z73LLVCjZEV+VC22Bzt02Eo/9EMbSKH6rj8VTm8dyGNN2+ykN2JO0h8oM9w5xyPIWTpfl
 6n8w/cu9
 Lflqtn29xIHkkE7sISyjne8SxeOksHUnSNo61K+vScYISoT4N7tqE2HXrxvh5s3ZLfAagySTVbyKQ/95bxCThLg+j6oLFOWR7jJzm94tDhRFwmtelkfcM59D5W9uPwEmMtfargxK8oROLygF+PtZR4G2nmnp1dc+rMKwWLsAQVPFRVjBX+x52RpBKX33BThPxajlTEP0QZaubQTselE1t8NBPtqIOMRHlVbcBneLroT8vp1YVkUBROCCSILIjEmfGXjjpuAgslkJOJuecH0gp99jGUkM6rX2yxYhhlPkeUzgHsRa6B/rkyV8DUTrhAuH/JdnuzU6KLko55QXY952sorgDihEtaUsZw1/abdEU+0hMkHrXTGMj9KJ5/RQg0FS+FXruqYbPW/ZymJAYnBCZQ13c1zRXiQpQoIfg0eOsK/4GgQq/d2LGVejAeVjDCHq4jL7EnO+uGUcRA6k1J37YbM6+CLbNRVmGfGyedzXTFzQBVx+OA72QujQheq4f8MhECzvlKN9j9+dQZtI1vq/YRAYSEoCXv6X6sc/lYwBltlzdkzOLE0Sbt94svJ2T53s00gKBHoaDM3X/7jFiNxHZGo5roGaR8YpcR6bJSTPoQg3k+02aWLRUllmzlPnB8E8prnoroZNzR4shYTd1UCxu7Wi2LRuYy38nL7Wzuj9cppgCl7LiZnC5REVEiSSiZn68PNK4MGFqW4AoCyCQ1haxGM8W+FoZvu6H23obiNz46K++FFvt5JnR34EAYdc830vNGyqo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5526738823129795732==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add PSI policy source and tests

TL;DR: The default 5s cooldown in oomd_psi.bpf.c may be shorter than avg10
decay, so one pressure episode could trigger several proactive OOM kills of
other cgroups; a longer cooldown or stall-growth gating is suggested.

> diff --git a/kernel/bpf/preload/oomd/oomd_psi.h b/kernel/bpf/preload/oomd/oomd_psi.h
> new file mode 100644
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_psi.h
> @@ -0,0 +1,16 @@
> +#define OOMD_PSI_DEFAULT_COOLDOWN_MS	5000

[ ... ]

> diff --git a/kernel/bpf/preload/oomd/oomd_psi.bpf.c b/kernel/bpf/preload/oomd/oomd_psi.bpf.c
> new file mode 100644
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_psi.bpf.c

[ ... ]

> +static __always_inline __u64 configured_cooldown_ns(void)
> +{
> +	__u64 *ms = bpf_map_lookup_elem(&cooldown_ms, &key);
> +	__u64 interval = (ms && *ms) ? *ms : OOMD_PSI_DEFAULT_COOLDOWN_MS;

[ ... ]

> +	if ((avg10 >> PSI_FSHIFT) < threshold)
> +		return 0;
> +
> +	bump_stat(OOMD_PSI_STAT_PRESSURE_EVENTS);
> +
> +	elem = bpf_map_lookup_elem(&wq_map, &key);
> +	if (!elem)
> +		return 0;
> +
> +	if (in_cooldown(cgid))
> +		return 0;

Can a single pressure episode trigger several proactive OOM kills here?

The trigger is the decaying avg10 average, but the only rate limit after a
successful kill is the cooldown, which defaults to 5000 ms.  That is
shorter than the time avg10 needs to fall back below the threshold.

calc_avgs() in kernel/sched/psi.c updates avg[0] once per PSI_FREQ (about
2s) with EXP_10s = 1677/2048, roughly 0.819.  With no further stall,
avg10 is multiplied by 0.819 on each tick.  psi_oom_wq_cb() arms the
cooldown right after bpf_out_of_memory() returns, so the first tick that
passes in_cooldown() is about 6s later, when 0.819^3 (about 0.55) of the
old avg10 remains.

Any avg10 of at least about 1.82 x pressure_threshold_pct at kill time
will therefore pass the threshold check again.  This overshoot is
reachable: one 2s period at full stall moves avg10 from x to 0.819x + 18.1,
so for thresholds below about 18% avg10 can jump from just under the
threshold to above 1.82x in one tick.  For example, threshold 10 and avg10
9 give about 25%, then about 13.7% at the first tick after the cooldown,
which is still >= 10.

An -EBUSY from bpf_out_of_memory() (no cooldown armed) or a reactive
back-off (ret = 1, cooldown armed) also delays the kill while avg10 keeps
rising.

The attached policy does not absorb the second declaration.
oomd_reactive_oom() backs off only while oomd_mem_cgroup_has_oom_target()
finds a task whose mm lacks MMF_OOM_SKIP, and that ends once the reaper
or exit_mmap sets the flag, normally well within the cooldown.  Victim
selection does not require current reclaim activity, since pgscan delta is
only a tie-breaker and the default proactive_min_priority is 0.  So the
second proactive OOM can kill another default-priority cgroup in the same
subtree although the first kill already relieved the pressure.

The selftest disarms the threshold right after the first SIGKILL with the
comment "so a second tick cannot overwrite them", which suggests
re-triggering after a successful kill is expected.

The boot-loaded policy later in the series leaves cooldown_ms at 0, so
this 5s default is what operators get once they set
oomd_psi_threshold_pct.

Would a default cooldown that covers the avg10 decay (roughly 15s or more),
or gating on current stall growth (the group->total delta, as
progs/test_psi.c does) instead of the average alone, be more appropriate?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============5526738823129795732==--

