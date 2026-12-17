Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FAAC606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvYb9A3y
Received: by kanga.kvack.org (Postfix)
	id 6CCF86B05C4; Thu, 17 Dec 2026 02:07:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 656406B05C5; Thu, 17 Dec 2026 02:07:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 545056B05C6; Thu, 17 Dec 2026 02:07:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2EDBD6B05C4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:07:54 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B5E88120213
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:07:53 +0000 (UTC)
X-FDA: 85552595226.26.E49654C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 02FE414000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:07:51 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nvYb9A3y;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797491272;
	b=nkxswz/tuiqAf9f9/quvOVRdkhDxWfNGRqhQl3b7cOcV9kFs9cnbISN7tzUejDuFbPeZrv
	hP6RwzwHj5wWDeu4ojUrjqVOoBRtqGvpvu2rOVP62LPDRlplsTMdDr7QD6Src0p1JT8ZI+
	rxpi7DQLw2Z7I+tbtXQEuzgGNYvAOrA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797491272;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1d4PYJ3j0nhIX9YRguhD/oqIbNpzkWdQRhllIA7SO6U=;
	b=n/6rQtyH5/1ISniDyO55NipuYt6RNVJCwblX/5ZgYkidiTs6W1+SPRiDQMo845jg7T0Y4+
	hfxxi/ftH3EjjLW0uYDFQRSTPvTonupxpCmbZFn397X/Mf5FSasgwiQ2HQr6RDBH09aPVe
	/RnIuHfs6Bx+27K6hF8CI9ykAulHB9I=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nvYb9A3y;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6926941A38;
	Thu, 17 Dec 2026 07:07:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66FDB1F00936;
	Thu, 17 Dec 2026 07:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491270;
	bh=1d4PYJ3j0nhIX9YRguhD/oqIbNpzkWdQRhllIA7SO6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nvYb9A3y/woNYcpDyjwbTRnAMtsxIcYxAUMnAXObv3HNuiSJnY4s3f64xmWqbSYtQ
	 aLmh8MQHadKmkA0pBoimgbBLYysRFCXx319YnSbzGavvPfWcYA5NnhR7Tq3bTGuVi6
	 tDghbxwsN4PmfyWabzj9KvOLk5D4xVCjLdCxplf83Ubtl/o1/0pvCLOcnNna6ZAJKC
	 hV5Z1Thswl8V2AfAzPOOSFS6y8rmMtc4q78+bot7l13BRB5J7p+eM+it2k55gClXbk
	 ngTSZBzdrZdsAqKfDDyBws3X4SrUc08zzorntUARl+oL+aJW92BfIls5ubEh9LEyve
	 nIl4qYJ3GKhyA==
Message-ID: <sashiko-outbox-274659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v3 6/6] selftests/bpf: Add bpf_memcg_ops
 protection test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Zhu" <hui.zhu@linux.dev>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "John Fastabend" <john.fastabend@gmail.com>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "JP
 Kobryn" <jp.kobryn@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, davem@davemloft.net, "Jakub Kicinski" <kuba@kernel.org>, "Jesper
 Dangaard Brouer" <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "KP
 Singh" <kpsingh@kernel.org>, "Tao Chen" <chen.dylane@linux.dev>, "Mykyta
 Yatsenko" <yatsenko@meta.com>, "Leon Hwang" <leon.hwang@linux.dev>, "Anton
 Protopopov" <a.s.protopopov@gmail.com>, "Amery Hung" <ameryhung@gmail.com>, "Tobias
 Klauser" <tklauser@distanz.ch>, "Eyal Birger" <eyal.birger@gmail.com>, "Rong
 Tao" <rongtao@cestc.cn>, "Hao Luo" <haoluo@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Kees
 Cook" <kees@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Jeff Xu" <jeffxu@chromium.org>, mkoutny@suse.com, "Jan
 Hendrik Farr" <kernel@jfarr.cc>, "Christian Brauner" <brauner@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Brian Gerst" <brgerst@gmail.com>, "Masahiro
 Yamada" <masahiroy@kernel.org>, "Willem de Bruijn" <willemb@google.com>, "Jason
 Xing" <kerneljasonxing@gmail.com>, "Paul Chaignon" <paul.chaignon@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Geliang Tang" <geliang@kernel.org>, bpf@vger.kernel.org, linux-mm@kvack.org
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <5b2a777c529037f08214f136e2ceb1dcc2193a09.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <5b2a777c529037f08214f136e2ceb1dcc2193a09.1797488932.git.zhuhui@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:07:38 +0000
X-Stat-Signature: bpcecewg9iwwkuiorp95zfs9z883uwwg
X-Rspam-User:
X-Rspamd-Queue-Id: 02FE414000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797491271-782353
X-HE-Meta: U2FsdGVkX19osdBNOrs4rR8sxf0z3XWZfvlsqpzlKSMEHI2457iz6sDH88URb5D1X4/Tff4DuS1HxVjeBv5yzuScZMOrzGzrWvsGulRDRE9pJ+tIVFcjgmPxM8zxUYcjmxxrwc4mQb3ti47JFOb1q9pMRBniuYXOweVf8WBwhTTci9Huc8gb1qtzrwexWyWz4WdmRjEK3T427snGkCzcO6Xw3oDKzdigrdH0ezJ3NUQ6qgSJjdj0B5PacgJUCpX+asgoMOE8jEs3QS7TW4zMEy/TxNKej5i+OoIRfw9c9JVvnbjH0ekAZ3GyK8GmolBQK9LJLwqmRnAev+kX+n0L1/HPwR998flFavtcAPzca3HCYLCtznAlsP/yJFt9Nbm2qTc/dhwxN6SEyPAOUSmw2HD8SSVmCBmDWjCiJr5m5kAxic4e53JV1Vd6n5Vr9chUQwYip4xL2cnEFiIk5TlN7S93EKqVy4sKWjjP3DdokFZBmsjG7UEg0X8rGI8w0Q2ZkS0Ky2xa/q3ErI55aNuKBUgAVzTAzHDxukOTAvmKWLzIdrEVX7H00LIfv2TS6/E/+C9XQgC1CQq0EoYiwME2qrIKdVBRCcoH1tkGnwq0/EvFnOTFNUCiY2G+nY5b4HSIuDfRn5fJQkzVMkBR0L3gZVxhWKnuyhejDNPv0iJnVWjaqLQVttx2tVCV8mMkewVVqWFW/wBYOAClAtMJOVJuTucTyhy+dKjf+ApikI7+FutPc4vrfksJZcIPL1SB6EmbIwR1WuL/ZWCbeNH8vAW/X4954kFGpvmVjDvMZaq0Ofd+t8ltkhOfunH9u0zM24upF+82JUEgbw1ZGd+i93i0QtggVZYjpcUEs/z7aSlSz5smVQ7sI9CY96E1p2zKKSgyR9aaI+OKxjqD2GN8ypcWbSkbTrnYqTXYx8zQ+PQXnalN5qpOdOBavSsDFCc2AoCsEUjFUENtStiHs5pDg5/
 9LGtSoTz
 GK0J9VqHi7wPwHgLte3AaM3n4/qb/TyA0s5ISf5JVU2vqVuFWSQLD/yfzLKaLnuq6HAMSzLld+sAssXckFVeKo4YLxBQd+Lv6WLt+P0c5H1vWhtWofTyZppcrMbRUUrEJZZcuP29CAd1ZxJyWlnmBcdp/bBtwB56RkhqQJPBnbEUDah0l9p9RXGsWjkb1CsYVZpqMdLaYYPj7kZGdmsLV1g+wjq/M3WlsBBX+iZQ/KZ+B0RkHey+1cJy20g71t2EeBY/nF0/I+hY9iAtwGwxEdweV1zxK3ECRfuXich8b7aw1hFjr2VplFiLByzOA+agIYpxBhcAb5BFpNT+FYKZ/EtOQTw/ZKty3/mnHGg4n8J9aI3PTfa+/rjIpt1LKkoS+CjBbJFuM8T0IOUc1PJao+CPxuxhSEHhtQ77l7A98y/t+RcJD3GpHmQ4Kt4Ct3ZbaFvsOPpGEyJCBN+13gFjUirm4bbRjtwWsdpKCY+4IRMwwvQMrFbYSSTpPEPBp+UhheX3o0tXzlN6wyum7WyvUnKYGgY4vxmEDc49hx1cbyP1s4ORh0iFCpQxU+grbh6ZFMiCNNeBQlMje2xYMh7m/paWQWe/2eeINtMeRR18BesSRTB5ffRK45sZDyihbvn8IJJQMyZqg7SnNN5cJEp1L1bDowD9kp1GG59xC7z0MzPQIkLWD8BjP9rLEmQouNxw68unMTDVd2msCzmnRi9ekYC+/ur8bb5a8yRv3fHlfp++jfoFJZts04+fjSW6Jit6vvQqWyeZzOz52q5v21qX9L1Sq0EtRTryAVpN5bTTIvhnEgimWASKl7jxPem8PHzG0EkhBYcxjXez97JmsmYctFqNQixh5RQlwCslgSzigWhZUMCiY9uUDyGkTBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/bpf: trigger_reclaim() omits swappiness=3D0 and fails
  with swap
- [Low] selftests/bpf: commit message contradicts Phase 0 in
  memcg_ops_protection
- [Low] selftests/bpf: multi-line comment above set_request() breaks BPF
  style
- [Low] selftests/bpf: false .bss frozen comment and unnecessary cfg
  array map
--

commit 42174f1fc4c50f1c5678f012d65875077288e988
Author: Hui Zhu <zhuhui@kylinos.cn>

selftests/bpf: Add bpf_memcg_ops protection test

This commit adds a BPF selftest exercising bpf_memcg_ops low_request
arbitration across a three-level cgroup tree by triggering memory.reclaim
against varying parent memory.low budgets.

> The same 8M request stays 0 with no budget, is capped to 2M (reclaim
> still enters the victim) with a 2M budget, and is granted in full
> (reclaim skips the victim) with a 16M budget.

[Severity: Low]
Does this match what Phase 0 actually tests?  In
test_memcg_ops_protection(), Phase 0 calls both set_budget(0) and
set_request(skel, 0), so an active 8M request against a zero memory.low
budget is never exercised.  Either enable the request in Phase 0 (or add
a phase for it) or update the commit message to reflect that the request
is off.

> diff --git a/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.=
c b/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c
> new file mode 100644
> index 0000000000000..b60c573fc4802
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c
> @@ -0,0 +1,297 @@

[ ... ]

> +/* .bss is frozen once the skeleton is loaded, so the phase switch that =
the
> + * policy reads lives in a map rather than in a global.
> + */

[Severity: Low]
BPF selftests use the modern kernel multi-line comment style with the
opening /* on its own line rather than text on the same line.

[ ... ]

> +/* One triggered reclaim walk.  EAGAIN is as good a scan as success. */
> +static int trigger_reclaim(int pfd)
> +{
> +	ssize_t n;
> +	int rfd, err;
> +
> +	rfd =3D openat(pfd, "memory.reclaim", O_RDWR);
> +	if (rfd < 0) {
> +		log_err("open memory.reclaim");
> +		return -1;
> +	}
> +	n =3D write(rfd, RECLAIM_SZ, sizeof(RECLAIM_SZ) - 1);
> +	err =3D n < 0 ? -errno : 0;
> +	close(rfd);
> +	if (err && err !=3D -EAGAIN) {
> +		log_err("write memory.reclaim");
> +		return -1;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can trigger_reclaim() fail assertions when the host has swap enabled?

Writing RECLAIM_SZ ("1M") to memory.reclaim without swappiness=3D0 leaves
user_proactive_reclaim() with MEMCG_RECLAIM_MAY_SWAP and default
swappiness, so anonymous pages in the victim cgroup can be swapped out.

Because bpf_memcg_low_request() reads ctx.threshold from the previous
pass's elow, a Phase 1 call that reclaims 1M in a single pass (such as
one 2M THP) exits with seen_threshold still 0 and fails
capped_threshold_nonzero.  In Phase 2, swapping during the
memcg_low_reclaim retry can also lower usage below the prior elow and
fail granted_threshold.

Passing "1M swappiness=3D0" in RECLAIM_SZ avoids anonymous swapout even
when swap is enabled.

> diff --git a/tools/testing/selftests/bpf/progs/memcg_ops_protection.c b/t=
ools/testing/selftests/bpf/progs/memcg_ops_protection.c
> new file mode 100644
> index 0000000000000..47318a82d0125
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/memcg_ops_protection.c
> @@ -0,0 +1,82 @@

[ ... ]

> +/*
> + * Toggled by the runner between phases, before each trigger.  A map rat=
her
> + * than a global: .bss is frozen once the skeleton is loaded, so the run=
ner
> + * can only read it from here on.
> + */
> +struct {
> +	__uint(type, BPF_MAP_TYPE_ARRAY);
> +	__uint(max_entries, 1);
> +	__type(key, __u32);
> +	__type(value, __u32);
> +} cfg SEC(".maps");

[Severity: Low]
Is the cfg map needed here?  In bpf_object__init_internal_map(), libbpf
only freezes .rodata and .kconfig maps after load; .bss remains writable
from userspace via skel->bss.  Toggling a .bss global directly would drop
the cfg map, set_request(), and the inaccurate comments in both files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797488932.gi=
t.zhuhui@kylinos.cn?part=3D6

