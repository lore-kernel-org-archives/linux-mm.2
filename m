Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 956EA606A682
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 18:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbTgsHrV
Received: by kanga.kvack.org (Postfix)
	id 48EEF6B00EF; Mon, 28 Dec 2026 13:59:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43F896B05B0; Mon, 28 Dec 2026 13:59:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 37D4B6B05B2; Mon, 28 Dec 2026 13:59:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 140836B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 13:59:44 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 74E0180529
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:59:43 +0000 (UTC)
X-FDA: 85594305846.13.CAECFC7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id B87F918000E
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:59:41 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gbTgsHrV;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798484381;
	b=yiqDMUyA0vjm3x0XtS9YqDS85LGcQ7Fs8M9DWdzBKpjdc92ejMsuvUs0J7fTcV2L0m1Bf1
	xjYUDM1mnnMxeLsCrghK6mgGC4kl9hatiY4ydpfs3ZmEyHjYd2Oh4doTAcE7l9Shayjp2C
	zjWdQZlgyCCE1JHoyXVv38AWi4fJ0Zw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798484381;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5Es0ECSl5nXwkPdw4Y0+qcN3Vdbo/vlDgQmM1Xoz0gI=;
	b=8Kd+3ug1zB3BAIzpV+rWdRxfwAa6qeY6kBJJfY9omShXe4sHzSzm2JNTZ926R3nGOfRbkq
	2q6vNYXipy4zLDxmAlg7xT2oIMrb8R7JN1w3C0bqfalSM7Sw7hbTchuP1VIm9SfByM37cY
	qGFtdc5jTkKm7VcZOXwBduCjtastOWc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gbTgsHrV;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E09B2437E3;
	Mon, 28 Dec 2026 18:59:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AA741F000DA;
	Mon, 28 Dec 2026 18:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798484380;
	bh=5Es0ECSl5nXwkPdw4Y0+qcN3Vdbo/vlDgQmM1Xoz0gI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gbTgsHrVp964++2Qsf1FcHSEk/SZcpZ0tPHsBseK/rPDVyPNsDSe5aOTSXaXosjtB
	 WOp8iKFOqBCyezplOSlzUw+By+BbJAJv+UzL4iyFtEL50StwTOGLUZSZSAENg+1CWc
	 vWuR4iwA49uhJUoK0n+bTXxs9bFFrWTuy5eSyaXmIQK7l0pQBWipKXgOQZ4Pac0jWC
	 krjT14k4s8bl+CIDLvWXJWzHWXz+KEV08rKAWhekUYu3OTaJQMLjuYEqPLEr/l9zq0
	 Q9jia7ArvZG7/wFVggpFu11dZc7c0i/xwhDu82amEK8llWopyV6KFnNOAZBPHNFJUk
	 hvKTtePxPfqjw==
Message-ID: <sashiko-outbox-290723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/oom_kill: avoid truncating oom_score_adj to zero in
 small memcgs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roman Gushchin" <roman@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Michal
 Hocko" <mhocko@suse.com>
Cc: "David Hildenbrand" <david@kernel.org>, "David Rientjes" <rientjes@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261227185917.2872668-1-roman@kernel.org>
References: <20261227185917.2872668-1-roman@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 18:59:40 +0000
X-Stat-Signature: 5sjynmdj8hd4wbrznjd8xsx16cdpkius
X-Rspam-User:
X-Rspamd-Queue-Id: B87F918000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798484381-746915
X-HE-Meta: U2FsdGVkX1+GMz+IPRlWLz5H0oEU5dOHjlDSIWLbmNhfV3mqxJrNY9LbK5UXAPC7c3htRsnByX+G2hilZEMkc//P+XKN5t3UTSf8SLxpNLOlWr5HsCZFXxN5383eHke+XQ/RPGbzaThMn+61PfhuYABgEcUB+tbt9lIl39SbKPJ+iDKBVcWysv/J1vT86jDHWzxX41Hnjpp4mLGjg8JYYCIBDrDn5bC/6O/+v6uIs/AGV5OaSbgBL3Fb2xIWsQ83yE/EaqpZTqPpxWKkP6djcOLCtIXqD95nU9+M5Hm9n3rzKaxVZ+VxSLRGA27g0AuVPTqOFMNBLWco8mIjOAJIHclc0ruKohQxzHW7+LFOTD9LmzbJKO4OGnFjp9fds6L+sM/5zMtwnd1AmsD4UmAVq2uDrHkVkrK6ZNFTsPzEsOLbEwFLXBogGAoQ6Yyn9VOwQi9J5SLsemp5JUSEKLJPPbWrmPW2ThJ4ufDVKVWbJzgCIJ6UMicU/Sx2GDq2yxgEJCOZgv1mAZt+vFxMXTuI1UCrXCCmkRud4WX8YMMit9/ORjovL2AdYMeuQgfT+Xy91SYryAOx/UtoAR34fNr9MF6KY5jkP9EHC4n/dA65j/pWPjdWZ85KcosEuJJh18yIk9BKuMrt3a29Bytf3ihFLQtT91z7YWHZnjQX6neuBEKW1ZfEtzBAHymI053GB2hGWM0Fob1yyR6O6Hg0joa5VZ/IdrwR4MLfeRaHY76jdwjRrXTOdsIgBgFBMRDBm7MQ7bhd6/kzoCmL9A95u6SdSmi5/1k2GsM5g3syduBL90JysYkEL0P5gMGdOA+dvVHstrNMGjBnVIOK3g5rKyETjQgamnh00fS+/L7O8RJsjhjVXTaGbpeqjjxKVBlbYxUsXxFG/WjuQKBYtazj0Rfl/VJGDJMgLCzK8jZei2gdxFgmXdnBne4oC2ovJHxWp13XGTe2xoOOMH+IA5FpfsI
 5IVEzugL
 1vaaEaWODc0nX+fnN1CuL6uKkdAPELh6mtpryNlu+a6ZTtj9FPH58+872W0MVXUbBqQLEchJwhOHLRBXFVuDKggfozY3apPb3mXRj9N1+zPlG6hh2rc4r+bZwPccDp9OAOgUPAsLBr1HWSFmHnx/Z/CpfA8T5hiHsAlur3TNiWjj2yQPkLNh0BOq6ZmMaITIPMeFV2PoQ5UciOcF/Smunqs4wUt0y5wwYhNnaZt7fjaoBxmZetaKL12Gj0/V8nYMo82bGxJ02QZzJrz+l8QVX+epG829PIdNuOGKayx4eOOUEK9Agod8HzxKBlmc6kSHhLRuS2eEpAFe9S6FoyeXWdT6mzjphAdwiW5POO1dsCXnoPRw1GEQeaLCtiQYXp4ZXRBQukkC8d0e8gek4047DTsGuiT1pCZMCLXiH78Xk7o6WeHWmipjjoWSDFVfp9EOCMGfSshsbelRG01iYPuqhY2VRuKd7f+Txep7/7+W3z1E4xVXjz8d7xUYHQeAIgsyqrQvp1nFgcPlCGwk6LOp3Y3fINvSoVXVmcIGJfZlFs9kaJ5dgN25TK0l0FStZihioQjSSQatKigojf6/bQI6DFKZtxzlR05GweZ83dndvUOjaBX7knNV2W+N20AGy3exWAYsAZ2GGfBtonJG6QAx/jPALxHkxaWiSZS3QY8mSOJRQ8+5xsXubC5bqZvXysYymtp1MBq5ICMJfsTw5yQdWVQXl7WWs2BSFHVm7PGJO2arTRUW37Bre2nIsT5+s8ze5/7HtWzQ6TNzqinDdiiNH/cF/KpFl6Gu+aoKxo+OmjMWmz6Ww+z1iQe71E7dB5aUB9FI6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: signed wrap and overflow for large totalpages in
  oom_badness()
--

commit 607cda0760ddbbdfd49bc5a6cfcdad6bccd6d7a6
Author: Roman Gushchin <roman@kernel.org>

mm/oom_kill: avoid truncating oom_score_adj to zero in small memcgs

This commit switches oom_badness() from dividing totalpages by
OOM_SCORE_ADJ_MAX before multiplying by adj to using mult_frac(),
preserving oom_score_adj precision when totalpages is small.

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index e025efb35e5f8..0f17153a5b1f2 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -246,7 +246,7 @@ long oom_badness(struct task_struct *p, unsigned long=
 totalpages)
>  	task_unlock(p);
> =20
>  	/* Normalize to oom_score_adj units */
> -	adj *=3D totalpages / OOM_SCORE_ADJ_MAX;
> +	adj =3D mult_frac((long)totalpages, adj, OOM_SCORE_ADJ_MAX);
>  	points +=3D adj;
> =20
>  	return points;

[Severity: Medium]
Can casting totalpages to signed long wrap negative here and invert
oom_score_adj?

On 32-bit kernels, PAGE_COUNTER_MAX is LONG_MAX, and mem_cgroup_get_max()
adds swap capacity to memcg->memory.max without clamping to LONG_MAX.
Because memory_max_write() updates memory.max without oom_lock, a
concurrent write during a memcg OOM can pass totalpages > LONG_MAX:

CPU0                                CPU1
mem_cgroup_out_of_memory()
  mem_cgroup_margin()
                                    memory_max_write()
                                      xchg(&memcg->memory.max,
                                           PAGE_COUNTER_MAX)
  constrained_alloc()
    oc->totalpages =3D
      mem_cgroup_get_max(oc->memcg)
  oom_badness(..., oc->totalpages)  <-- (long)totalpages < 0

When (long)totalpages wraps negative, mult_frac() flips the sign of adj
for every non-zero oom_score_adj.  Protected tasks with negative
oom_score_adj get large positive scores and are killed first, while
preferred victims with positive oom_score_adj are protected.

Even when totalpages equals LONG_MAX with no swap, mult_frac() with
adj =3D=3D OOM_SCORE_ADJ_MAX returns LONG_MAX, so points +=3D adj overflows
signed long for any task with points >=3D 1.  When points is 1, wrapping
to LONG_MIN makes oom_evaluate_task() skip the task as unkillable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227185917.2872=
668-1-roman@kernel.org?part=3D1

