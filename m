Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 083E6606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPvUzg6L
Received: by kanga.kvack.org (Postfix)
	id E19166B0644; Thu, 17 Dec 2026 18:53:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF0596B0645; Thu, 17 Dec 2026 18:53:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2E746B0647; Thu, 17 Dec 2026 18:53:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AC50E6B0644
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:53:32 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3C2C71204A7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:53:32 +0000 (UTC)
X-FDA: 85555129464.29.0B9CC1D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 8598B180002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:53:30 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mPvUzg6L;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551610;
	b=dPusySTlYZspkawbHiqTqKugnvor0yCMxQVoWPcBZVg+ff1YAnJ/ClMZc9qNt46bejvhi3
	PXK0RzdpfDkBNrJPIqFIg8RbjuqzAJX60St70WZSiZKvTieu0xqtKBYrDa6xQ66MJ6D/yA
	RuK69wev3rhsaRt4dUBCaOccBGY7xAU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551610;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M1CLUJCsGq7r57JRwobyRhLhX5dIC311nK5qB0PtvzE=;
	b=rEiAzwP53aRyqyBZWPLLlmk9ZblQ0VC/txaR9EwT1+Lwq0tBLehTI6GIujbK2X+umrgzIK
	gbQvlcn1V7tCl4pme5b39yuDchmCicDjmMCWFWYWf3TnshX+QeTvk2oQDQ8tWvkPgWer+2
	1dxhwnlEdSBiwgR9q5FvElnN7MnkFIY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mPvUzg6L;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 11FF94321C;
	Thu, 17 Dec 2026 23:53:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5851F000DC;
	Thu, 17 Dec 2026 23:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551609;
	bh=M1CLUJCsGq7r57JRwobyRhLhX5dIC311nK5qB0PtvzE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mPvUzg6LxQSHRUL728TzpTiwP8p1zO5tYt6lClD4Spt/GHjJi+wTLQyCiOfQAAZDM
	 OdWj++P2Py8U5LRWZqRugxtz00RTfm2NUierfdIlapd0582ZSQtQ7JdUrUfJcSyULJ
	 K98kmlzzPcraGXyfzjHlwJZGbQyXTpmmUPfRkzkM/jXpH2ecF+eZYICRAc7XGidGLl
	 YJZLx+AXDWEuQqCw7ydkax+FFuhSyEPANxWVNIa3+R6f6aixUH5h+WSjOr/7fTa+Uy
	 LiufeUP7HN+Ls0fWAa4WpQKEqgLpNrxSG0ZF9uopvgBQ2oy5Y4MjELHPn37CFg1lln
	 KbEd0aYgYZ8IA==
Message-ID: <sashiko-outbox-276426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 05/36] mm, bpf: introduce BPF OOM struct ops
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
In-Reply-To: <e3b366771e24d944a0945bdbe59d0a5059bed895.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <e3b366771e24d944a0945bdbe59d0a5059bed895.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:53:26 +0000
X-Stat-Signature: i4k1ywftgoxdtiqns64ciqxruw4ik4zc
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8598B180002
X-HE-Tag: 1797551610-241757
X-HE-Meta: U2FsdGVkX1/mzKtcztDAjjLzSOybvQbKim7eBk6DeTDzniIvSjpZtJ1nDGl8KQVxMnMTezxBJdqpKOhc7CjhKOpw9aOlt6QEMjr+hXqfEKa1YvVOLyU5y9sxBXC+rwanYWWCcJqfw/HhXyVkTsZLVFNGceRbhs/2oVeQUp2+nVVdyUEVv4dwfVAx3ybt/IniSCDRBt8vIMkAFjckJ7i2HgDwsO7bN+xh5z6kTHZ9BUMHCwofKeFhweV47XJBacNrEr2veAKEqBFGZ/4B2jTf2L+rmjNY5E2SOXIZ7lh9JHdxzq1d3gQHqpS/bjBbsmkmBLa7LMgYBnruEE2gnNPqQJ530u7+K8dU8C+Huo97ja2kpdmvzLXJSqqUyfHli6JdCrelP7t+yojnaU4ofvZ40SCHcrC/KPdx9YBc75NjttD7/yGnXvazrk2xgSj0eO9w+K4WShGAxhLGeFSd4vHcHPt2db6JojCpH1bca+OzLSFwknd7k14iESwoGrDgPqPYKQdRZq/Y55VITHYxjOjYpZYE7R6aJp5Du1KVdFGvS9lpkBEOH9oa9vCNUQMPP1EZigAqzhJ9QV3WvwCvhuKc0IZ4KNoj9Zr4TS4brEfal8BejWdbl+GOKnHjWxqd1Vbi5JzHVx+SRW3osMjmI494cbO4t3BxasohHLb0pYqUuIcShe7SGmkDQkpAN8ewWFl8c0njhyn6QuAdVXLBeysVyINIAmnMvRgQsUd8vD5enNKZBhmShREppp0CCfS8vX6q34DJSdAt11D4aJCXhCKu0RlER63JMGIxZ1N+qsZNHZwoEnVnRvMU498GUGGUDJXJSFUPHzWwwdLEE2RexpCNo3RH18Ycdnmq2tOqQJ779Mj8KhoVbj28pVRZDtdqaJnKwki9beZzY8ReZTHrYI9LqJwH8oGetw+oVJbhIlSO7lHNfyguNeBNBtijNFVkGcHCYDA97C9BJqAUShqYfFf
 rFDK1tm2
 2x6tdNRAFOu5gR48QjBM3p96/70QvILLXqc6uh17i0IB7rsB84H7841mEdoXxktwBaBSrOPjZCHUCRt1xvkv3i+jAqvizzBlbQIyfIWhSFk9nrLnc1FHji+c7mbXTZH047iA2jRvKDifX8L9b25sM7u+3o8bwVNJ7JWi4onIzWwaUrFZdgx0dlCwPjMtIfkQaFHToyRy90139SikZe6seqVSfaLc5q0MWDU+MsUQBmL52kw+a8N8ObepfWJgRUR5UfZmj6yPOB9el+uQvwXSTBviIPjR51Lt02erd3rrkqp7HIbpzJdiwdtay4sWTWLrwiyLVyvZKx3/D84NbTJphDrJAp1ruBr2i1idnRX1j2u2vF8SBtHJgWMYm4V6iNQiWienxyC3Yd95ZOOSrQ9rMgepLvLOQr6ODjO16TV+iZ8bICgQtt6lDuoQiIKG9D5WY6bz4fDIccXCjLyguF1tbikmlPFcRUq9VGg2gw9Z6ymwi/imjLEr3CyPCceFZbb/FfbI9ESjz/mSc5Fr0Wneccu2kjgAEawMQKBYwXzco+vGr2le8Va16pyBfYxjJVd42jJ0hyrASCzU8lX5+UmqFivQ4j42poptIwTAYVUnFP2p86vFHYBuK1SD31xsj3b7RlHjQ58Uj1oTWya+353d3OeebHBKN3wprpTXAwG+GEKrD+gEIIJ9ADQhSM7J0r7bZNRMr0nFYeGLQDi0RTDqn4dGEp/EZhl2w4Drtfs4CwO+8WDjm6umLgOBKB9xMt7KNQkCofknfsFW0tX/tb7+rRZ47MoMXkzX/hK2pfuCdQVsRMIR+DXR1FbGMQDazLSFwIAdBCpk2NYEosRRuhsGurn75tiU3DMhA3EB/VGo+PrVVT0z0nkPUPdzKhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm, bpf: bpf_handle_oom() runs under oom_lock in allocating
  task context
--

commit f8c1a037459cd6fb9929bece34691d37f0ca3618
Author: Roman Gushchin <roman.gushchin@linux.dev>

mm, bpf: introduce BPF OOM struct ops

This commit introduces the bpf_oom_ops cgroup struct_ops (CGROUP_OOM_OPS)
and invokes attached BPF OOM policies from out_of_memory() before falling
back to the in-kernel OOM selector.

> diff --git a/mm/bpf_oom.c b/mm/bpf_oom.c
> new file mode 100644
> index 0000000000000..947fa39aa4ef2
> --- /dev/null
> +++ b/mm/bpf_oom.c
> @@ -0,0 +1,214 @@

[ ... ]

> +bool bpf_handle_oom(struct oom_control *oc)
> +{
> +	const struct bpf_prog_array_item *item;
> +	struct bpf_oom_ops *bpf_oom_ops;
> +	struct cgroup *cgrp;
> +	int ret =3D 0;
> +
> +	lockdep_assert_held(&oom_lock);
> +
> +	if (!cgroup_bpf_enabled(CGROUP_OOM_OPS))
> +		return false;
> +
> +	cgrp =3D bpf_oom_cgroup(oc->memcg);
> +
> +	bpf_cgroup_struct_ops_lock_sleepable();
> +	while (cgrp && !(READ_ONCE(cgrp->self.flags) & CSS_ONLINE))
> +		cgrp =3D cgroup_parent(cgrp);
> +	if (!cgrp)
> +		goto out_unlock;
> +
> +	bpf_cgroup_struct_ops_foreach(bpf_oom_ops, item, cgrp, CGROUP_OOM_OPS) {
> +		ret =3D bpf_ops_handle_oom(bpf_oom_ops, item->cgroup, oc);
> +		if (ret > 0)
> +			break;
> +	}
> +
> +out_unlock:
> +	bpf_cgroup_struct_ops_unlock_sleepable();
> +
> +	return ret > 0;
> +}

[Severity: Medium]
As reported by Shakeel Butt on v4 [1], should BPF OOM handlers still run
synchronously under oom_lock in the allocating task's context?

out_of_memory() invokes bpf_handle_oom() directly in whichever task hit
the OOM while holding the global sleeping mutex oom_lock and allowing
sleepable callbacks.  Under heavy memory pressure and CPU contention, a
low-priority or CPU-throttled allocating task can delay OOM handling and
contend on oom_lock.

Running BPF OOM handling from a dedicated high-priority non-blocking
context with memory reserves, while keeping the synchronous OOM killer as
a last resort, would avoid these scheduling and lock delays.

[1] https://lore.kernel.org/r/axXpDb8UmPWEXZAm@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D5

