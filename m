Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC111606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUo31yKl
Received: by kanga.kvack.org (Postfix)
	id B3E786B0711; Thu, 17 Dec 2026 18:58:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEF096B0714; Thu, 17 Dec 2026 18:58:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B73C6B0715; Thu, 17 Dec 2026 18:58:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 393EF6B0711
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:58:46 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D05131C36B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:58:45 +0000 (UTC)
X-FDA: 85555142610.18.1E10F32
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 300F11C0009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:58:44 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dUo31yKl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551924;
	b=XR09mqmzABluoJNkgzTUWssNWAAjeJbEDEHgTZD08OD9XjDuEmzIxBCdn5Ng6xP9FqT9+K
	8C/JdGy4AGCcOyNLYDJJ6cc3qQiqGhOrmDtHyGNSZc7U1ff3tx3PSazaCJEcYaVgm28uLe
	F6egdgYaIZkyQiyNVdR95kQi3wx5Kmo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551924;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1b/Ly1oQHtLmoYZYpCpjqhki/ZLuBEJXiBwjKr+hd0o=;
	b=ujy+GZE4UWtqmV4jDsNBlwoZoUnsijiDzklkSdIa4ko6SjWpd3xGcygya61c7tDH+C0d1K
	K8dNbK/sjD5uk4w9Qwd7aWSnrZL5O1tTG0LUFE+IMHQYo7hFLmMMP1GRa2J4gayOgfFzB3
	Oi3Y19z1BH8t/lfXfwzIUGYmkIHSbIM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dUo31yKl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B2E16600F2;
	Thu, 17 Dec 2026 23:58:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7F9A1F000D9;
	Thu, 17 Dec 2026 23:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551923;
	bh=1b/Ly1oQHtLmoYZYpCpjqhki/ZLuBEJXiBwjKr+hd0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dUo31yKlRs0NCnmtU3iFdYjojX3Q9OQr1uiq8s0Ys2sJNBGF6sIFLomcGGU1QqDjj
	 s4zHu/D6gfFxlcsjdxduevYbdtIfsSJa2IoNV6HrelocjqcCdYnB1dUfd+ujcB36gz
	 gNzK6EsGZ1p2R6AgxdwyCWN/ZvbIG+DTOatsrKziKrNZn6fVOs2oQmRN2iqoGrXAXq
	 WhivItvigvOANVBFn7Ck9Yw0u7LU0mRZgvorHi00+MkcX7XWTbbJXQBIDmWaZwjxvU
	 0BEEt/KIvsA14bqZ2nFC/5cAcU48dajU08Uy+3L2NnHpALxORrlvKJvn5220i0j+Qj
	 CBv5HX8OBCWYg==
Message-ID: <sashiko-outbox-276440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 32/36] bpf, preload, oomd: add
 bpf_preload_oomd_psi boot loader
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
In-Reply-To: <d9e14dcc0702a7a7765f25a0a21e5537665a7349.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <d9e14dcc0702a7a7765f25a0a21e5537665a7349.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:58:41 +0000
X-Stat-Signature: bm61za1k4j3pbs6s3hoqr7z1udkrhhys
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 300F11C0009
X-HE-Tag: 1797551923-995717
X-HE-Meta: U2FsdGVkX19iQD7/IfZBp0brj3JGsoIroHZVrckOMIPMKmZr4qC0yQsoouRba/YpBh5znqRsh9tO+GWaisKq53uwsAGzI+F+MpVk+g2Qy64oknk9u6UFC7ihAYR9MIWyXnjkj3zHNvrc2hXZlVNiwsf1Eg78qFej8zvRBZLNFy8NkeiiADXo7VauyS8t20E/pV7odSjBfEHxTXbgCM+qzJ8xGzUSyra3eS2KzC/B9yOeTJHzYz4gmlyh7O7og8tPlxggDsNCATC94O30Fx0TZ4XvE9suaUd5zOtjGv9Qo1MKmsgSByggeY8tFQO3ab9p7udR8ldfrDeBxtmA3Yl4mIogFV3ngv3IMCWQXOMlt3m5mvCxFAva9/zxD6YyweU37EQ3d7mp6mTMNrEwA16n8OwfVsTz8kXagEaYyW+WA7IxiQM1znQ2yRvRJMgQoI+dxvG5ZTnH4htGyff2arkJHmot6liyMTPHtDIq66eUk4EkybdO4HnK4Q/AWBeMmv63n5OBX58K3/+bEies7lKBvCX/fY4UTU/A5L1fS2XyEVEond7d8JN3qBn0xHaiZt4Mb8iYt5Tn/5BGYrDKRo3OqIbLKertGUoH8YugomMKDtpSk8S6k2jrpOMMvp+29fKMzv0dcZcJTKBZTvySg2uuR/6QzxSzVkuDeZnLLQf9tjjXsoavrFpJ485356uCmioUtjm8Vo9CZkCzkdptftnhWIa7ePdQ49K0RBDgNEpiHYxX43gSWBpYfoSC7aPCQLbsUCAbA+N8nqeRFo0M1b0QtRapskuv3+t9AuIceNBKziK4ZC6HXGDohysHUpde9EDQ8Hq+/X8P4ThfrqwxrmAX6tic7UHLZj+ZuukEbQeMYlWQgCS5BYTWbAQFDBrN9St/BoYk2wU5JFvM/2Eor69hChmNt1vGEof4gFk34bTqZasp1J8BOQiEHQa3nw3wdR1QhcYdvWekMYL+EqeuW/s
 hJIH0V5Q
 bJhxdPunZxbT4cqUgGQurP8RnmXWnDBDNiiLmarKmevadH8Vw78VVrSAuPHsjXiazjIXn47rlgRH94g32X7qiOZBbrb3BsVIRLjrXWnViTSZ1QEV1ulhnA8/AfTZQQSpYfNrbth0eFzXt9CoJtkotriWLKJpCnxv6ysUWbsD4vOTnyMqz+bdYCsvarSw5mD3bJIckg1FdTjqCayG8GoV8W9RRlouWqTVyJj9HuQQI9K2rLG15+qQkZ/sfrNqWm0szhMqwZAOXbgUE8sn1/NA3xpcvk3ipNSwHAnqo3SN1gTt6aJs/t/57j4MyUPbBq9mzpVFn7daM/WKgg6YDmFkW5Al9zwm9oj9ZoIubYxN0vqNSKfqzHrjIQOzDk7siLFnPKOAk1Cpdud8qCuPWhe30Il1uIfYD+2ErNFntBKPXTt6wRlGEtGG7vSmsvPGj6ViwprnnIdKZSrCbn7CeYl8Hm7NUm5HBvlwiauLlaP6/Ge6hp0cjO6KpRPXYdqeJleG18THPuyJUPjrngDFnGPs9E2XDFWaIAnzod6P5is73TcZ00pB8zOhyxqtJzwKMc2UCKimgo31mRdSOGrk7OkKTYP2HSEm8H5JQ1p3JnpDstxHWAYfhqArd7VxIGZWHi1nqeQlRZbpoKn9JBDjDILS2g0HwpSJY+1HqjbQHICid4dA/sYOVnw5MuCGG1bNooq5oky55SJQ6xNLGlpj4/UnozgGdp6Q7Ty8O4FfDlvgwKQ1Ye9NQPgYSp9Mb08ndAdCXKp3DyxMP/Df3XtdBJoOdwTdIVm29eKobUP0UCS8IvA/I9QMHEpy7LMH8mOgOvMUlqNoSiYjLfzCXE3dOhlihCihth7S+OP6TLkdyTsFD2cmNnwZyOLiNYsHdFCKd0Q+qxlhK6UMwUdhrLFM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: missing psi_disabled check in
  bpf_preload_oomd_psi_init()
--

commit 0c5b5a344c476a9f5148ccc3c9238fef3b56a0a7
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add bpf_preload_oomd_psi boot loader

This commit adds CONFIG_BPF_PRELOAD_OOMD_PSI to load and attach the
precompiled BPF OOMd proactive PSI trigger to tp_btf/psi_avgs_work_tp
during late_initcall_sync() and register its four configuration and stats
maps for bpffs pinning.

> diff --git a/kernel/bpf/preload/bpf_preload_oomd_psi.c b/kernel/bpf/prelo=
ad/bpf_preload_oomd_psi.c
> new file mode 100644
> index 0000000000000..f7878877c7a88
> --- /dev/null
> +++ b/kernel/bpf/preload/bpf_preload_oomd_psi.c
> @@ -0,0 +1,137 @@

[ ... ]

> +static int __init bpf_preload_oomd_psi_init(void)
> +{
> +	struct oomd_psi_bpf *skel;
> +	struct bpf_link *tp_link =3D NULL;
> +	int tp_fd =3D -1;
> +	int err;
> +
> +	if (!enabled || mem_cgroup_disabled()) {
> +		enabled =3D false;
> +		return 0;
> +	}

[Severity: Medium]
Should this also check static_branch_unlikely(&psi_disabled)?

When the kernel is built with CONFIG_PSI_DEFAULT_DISABLED=3Dy or booted with
psi=3D0, psi_init() permanently enables psi_disabled and leaves psi_system
uninitialized, so trace_psi_avgs_work_tp() can never fire.

Without that check, bpf_preload_oomd_psi_init() still loads and JITs the
program, attaches to the inert tracepoint, permanently retains all six BPF
maps (including the preallocated 4096-entry cooldown_state LRU hash map),
pins the four oomd_psi_* maps in bpffs, and leaves
/sys/module/bpf_preload_oomd_psi/parameters/enabled reporting Y.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D32

