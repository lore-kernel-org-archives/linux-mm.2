Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA4D6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1TPQH3i
Received: by kanga.kvack.org (Postfix)
	id A8E246B063D; Thu, 17 Dec 2026 18:50:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A40646B063F; Thu, 17 Dec 2026 18:50:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97BF46B0641; Thu, 17 Dec 2026 18:50:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 71F486B063D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:50:03 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DC203160488
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:50:02 +0000 (UTC)
X-FDA: 85555120644.27.65921F7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 43815A0003
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:50:01 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g1TPQH3i;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551401;
	b=4xifFDowr+bT1IktmtB/Bl4zREvAluqoOyGaqeyy697my04heoqNOJ8rfhn0zW8rj7XIEP
	VNPjS1qZk/ZoAxEgNvph7bPW7NDbVPW0oeQDcInSM6qLQho2fXwvl4mPmkPCHeHonbX9DW
	nRePeajas4ALxuY2FRlqV1xvXGxKQck=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551401;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J4LsZdA0LHG0tY+CKjw2CSLwOnCaNZj5uM4IF7qaqyQ=;
	b=J7FKJGm5hxLhvxO7QcXIQTmzvo2vBjir/xq1ulsF85h/c+BSoK89OQox3fI6Z7BSLoS+Sb
	vcGGda5F5b7boxdZV1Rsj3ODqMWCHEym7iC0xxNm1zFUlZiHPMDuPZ4eSI2R7atKduwvA6
	4YfKErR2xqtsbRTxL7U3eiQG7Fef6jw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g1TPQH3i;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE25960626;
	Thu, 17 Dec 2026 23:50:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0D91F000D9;
	Thu, 17 Dec 2026 23:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551400;
	bh=J4LsZdA0LHG0tY+CKjw2CSLwOnCaNZj5uM4IF7qaqyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g1TPQH3iCS8HgEMj37HGZ9hvD+iwt4/qDcsAzJHk7dTvVLHTIeT+XrOOd8qMxK5fy
	 yftkh+36GD9ZiB9McLOMt7+aqh7enAG4fKO4VTNe928E/PU4YBPSfJYpZxkH0QK28v
	 YuJt36MC7PaEgcZ5J8HHzlnHeDBISIeeU3LbrXxjRy0XVr58LHNmJYKwCB6UWGO7Rf
	 9repVF5iTaOP1RAMFgHMW17iwdm4zO7aIklLH0pn3Vbjk0ms+LSCkTWDxq5VxHGYrQ
	 zmUKd8J4SpXqJ3uUPDiUbqOhfa/arCHCahbg62lfFjjkEYMyI4I5qqxPzL6mfbtAta
	 EUKPUyJJ4CEgQ==
Message-ID: <sashiko-outbox-276415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 06/36] mm, bpf: introduce
 bpf_oom_kill_process() BPF kfunc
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
In-Reply-To: <9e445f2f7e5ac740136265f3aa5743f8b783fbdc.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <9e445f2f7e5ac740136265f3aa5743f8b783fbdc.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:49:58 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: xw6n4ifyaggnwk1qz3gwk4kdexauwzu3
X-Rspamd-Queue-Id: 43815A0003
X-HE-Tag: 1797551401-807278
X-HE-Meta: U2FsdGVkX19Lrg5DqcgEXRVvokhcjboklW6a5KpHepQ/1mEhslr6hLhGmotCVheow+KunFuJ3VObr7QjwjoeJXFEIVgYwzumT16oQJducEmkyuv+ccwcjQB9Kq41SqLOHUqR372AsP/b3rbCKQ+fg4OtlyuE0F2q+AElP7HKYVpemxOk5tvGF2sixExdp3iwWbMBeSASLb+P6ZjxhgK7CrfyDUUTFeToBC7PXhWa+6VihnYf6doPi2sbPSdLafDczPYdQtxh7iwL6EnT86WoPTd5kK46APFqK2Azw3F2R9FGjgW21kK/HzwB+6wpaNtUgm38Gn8l7CLS7FAa9ZFRzaILGOA8OgKGgn/QHWw/Pm9djeNylpf6IIP9BGxZMOY9RXbwSBmjb/uy8e7Rp2gxQR6MdFQj4tE8JgdIGHx8eaa7audpoqCN0sSolX5aQRi2+5IzGOZONEh28NjBOHMbd2twxksi4bzdfnDbFyQe3xvZmMVw2p2prVN9cBNCoZX10eR14GiVwJ+U7n/eWLNzIU5mDOOep9krXc/JrI523AGiiYOize3HAysGkiA4UT6qM3iZfXj/wjrv4YellB/8Bl1UKrhIg5PrYLBPlFUUJd8m6DSmQC6DiiTnjtZv+/CE3ATMRJqewpEiVe2Mqn94nwq5vhI8ehPIhQHmQVLGu1g8llRspedErZkS6rWZzzOYEFJcqIGjwPsCYlZsiiQ/ki1T0k8ojIPLBE9MtTN8zfYyolWbMxRsw9j8mD+ZfVUcr+dMhhXoipNAgcBL/bfsPc/5TGdFf0yxja5p3lN44DRzx6TEIapGl31mZJfhI/Rg8sWbNhRd3PpFPX7FZ3j2PwZldYHgtX59RAGhe80c5qVW0RD9cJcgRynXPRClA/OxxXOfs+pTCwiI+I8HAwD6rLYE7qnkob6/BbszJ89nQZKa+zp/nqSmDZpWXph0WcSQi6EngJ9GGqdTGIOpybp
 kshLf/kU
 M9mgIqp/Gb8QosbOi30aZr67Z3dGFp2Kxiih9+22Okogfv4Qjtwc7TUm+q1rOjmnGHFVCSeaQsNMXawUB3XpBXBslVz1Pve+i2/093ILvhQxIvpulpQzZ3+aQ6VWXI1APIsP3be6K85OKKurTy8mFyqurRpUH55gl4kmM70kOLqtgMme+GdQtQZe1SphhtK0eG78b8n9XxqFWsoeOAOG/ypst+O9ruDoPuWDJnJWN/cmaGwvwND3RoUGU8YDJRQ6RwR4evxZjfVOjDDNMMOl6Q5qeBJ1GzmMhDaOUjVcjqsgZUdYO6UVaukMsDYhLrJCwpomYZOy4VbnmpG5zmqv7CvsEwytk6ZR6M+/gK6xcfyBLJ0LWlOcFyEr7S6pysYe94zRPv2nL3FB/mg8WmZ+erIBpHiwGYavxRBK+7mQEV+3nIfjsPC0fH891kQfVHrMtzSjXmAPZ+hO7BV9qBBJ4+Lxt6hMp3Ori0lyn2J1babcE1zpGTdsa7ZFAPAY8UMNfE1jWLT7i9fm/T7FVRblI/aZ4AuYyCbTKoLkmEF93zHjECBbi+zfq/hOABbOHS20Lr4P7ugN65cqjo0NefRPRnAaz4yygYggIYsLEiHczzCmGxJ9EU+63srsJxErW3oXl7ja9caXYz1QQ9MmakTX23sIuBGgtG4xt+FdxNhISsJwdwHYbDDBbGMh0Ky/cVZSL90shtVHvzbKNliutPM9LNBcgXFcLIvLQCb5RUN+K4Et0wqja2OM1HyA6EWsKxTHYu9EQllItA1H2RnLMaSlTlKoVJwWiI4XDIIOaHtUHHNDk7kYpfY9vNZboo1cocBjPWzh0U61r2saEV/VY3DPZlwNfkNFwSfzefhFDMR5p0lT4ytjQW4DOZs6GI3QwGRGPLx04sCxZO4gx4Ts5qcwOq7togjzS0DYJ1ysg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm, bpf: bpf_oom_kill_process() remains sleepable under
  oom_lock
--

commit 7e12361fbc233bae6c2479733b6e7147e49837e5
Author: Roman Gushchin <roman.gushchin@linux.dev>

mm, bpf: introduce bpf_oom_kill_process() BPF kfunc

This commit introduces the bpf_oom_kill_process() kfunc for bpf_oom_ops
programs to terminate a chosen task through oom_kill_process() after
enforcing kernel safety checks.

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index fa9088c965b63..438e440486be7 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -1258,3 +1258,115 @@ SYSCALL_DEFINE2(process_mrelease, int, pidfd, uns=
igned int, flags)

[ ... ]

> +	oc->chosen =3D p;
> +	oom_kill_process(oc, message__str);
> +	oc->chosen =3D NULL;
> +
> +	return 0;
> +}
> +
> +__bpf_kfunc_end_defs();
> +
> +BTF_KFUNCS_START(bpf_oom_kfuncs)
> +BTF_ID_FLAGS(func, bpf_oom_kill_process, KF_SLEEPABLE)
> +BTF_KFUNCS_END(bpf_oom_kfuncs)

[Severity: Medium]
As reported by Shakeel Butt on v4 [1], should bpf_oom_kill_process() still
run synchronously as a KF_SLEEPABLE kfunc under oom_lock in the caller's
context?

Calling oom_kill_process() from the allocating task (which may be
low-priority or CPU-throttled) or from proactive bpf_wq and task_work
callbacks that must acquire oom_lock relies on contexts that get delayed
under heavy memory pressure, stalling OOM recovery.

The rest of this series still enters bpf_handle_oom() and
bpf_oom_kill_process() under oom_lock without a dedicated high-priority,
memory-reserved, non-blocking execution context for victim selection and
killing.

[1] https://lore.kernel.org/r/axXpDb8UmPWEXZAm@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D6

