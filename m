Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21E76606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFCUXw8t
Received: by kanga.kvack.org (Postfix)
	id 63B2D6B06F8; Thu, 17 Dec 2026 18:43:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C4CD6B06F9; Thu, 17 Dec 2026 18:43:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4DAEB6B06FA; Thu, 17 Dec 2026 18:43:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 150696B06F8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:43:53 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E6248160486
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:43:51 +0000 (UTC)
X-FDA: 85555105062.03.07E478D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 44AA72000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:43:50 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aFCUXw8t;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551030;
	b=cnhaamJUsUCXmE00yUAxb/J8252wf2rL+T+1Fi6SrTbRx6mDWVfoK/BOaP0cu3tx8W0h9+
	qTC6wD/Kjkl35EVDcqm8yylDdEHxn0YolHljrRJwnPeH62CkojvbDDuFIokZWLYfeQ1SDA
	w1ITtYimSThELJ9p3KkmsMiHfmxFOgA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551030;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Tym80FtvX4ANHnR/9BGpVyiyAmd/aVhW0B4zkzYbxXQ=;
	b=BcOAvDqRylXf4hTru6B+3Ya0+EFidTUWm0h5p6e0oJ0/VyVImMAfnjBRCMKC9IPjzn3H3t
	lzFonmRL0Wa2TsPV40WLqRSei8uOBIx2R/PziQN8E5v+bu9pJlXk8AC8Gj3ALgnpNuvucE
	FF+U5abum5oMd1lvHerRi7A8YGtUKRI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aFCUXw8t;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 938456141E;
	Thu, 17 Dec 2026 23:43:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE6611F000DA;
	Thu, 17 Dec 2026 23:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551029;
	bh=Tym80FtvX4ANHnR/9BGpVyiyAmd/aVhW0B4zkzYbxXQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aFCUXw8tcImb2yzDtaqe2JeSrvwYBdOcxgOEg7RBlWFm2khM5Pke1XA4mrYftlEs/
	 wHITugo5gJIUJi+01BHAXwAOiG/ukjRBqDQ3g2EGOIsqShDETh1o9x1cAhI6luVzKF
	 D7lWvY0k4eJVlg70VlybLPIIZTovxaEHL+1cEwGKdAJZpyz1zCWuqfMBZaH9uYnrCg
	 3r/DIFcirWJjbwfF625n32R8gz4P9FuNer+U/TNYxtktQEwNWkeSh4seFIvNnoGxJ9
	 iZWSv2EJYOrpdAFWWXAdpiqJxjnz7GnCSzDFpz1NlIOo95Lplc3Yl9IT7ulINECqlk
	 LY/YBdKtDQe6g==
Message-ID: <sashiko-outbox-276403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 08/36] selftests/bpf: Add verifier negative
 tests for BPF OOM ops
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
In-Reply-To: <79a103dd95cdd12a44f1eb0ff16e9f4eab2c5606.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <79a103dd95cdd12a44f1eb0ff16e9f4eab2c5606.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:43:47 +0000
X-Stat-Signature: zdwaimb5g1oykbteiyqpggnp9zfupwje
X-Rspam-User:
X-Rspamd-Queue-Id: 44AA72000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797551030-551158
X-HE-Meta: U2FsdGVkX1+kOxCOC+gpSBbTClp2urIhZIHk0YBCwutJItwyUgL+dPXxBCNU9qm4dyOLgIPYPS5gEpd4NNvFfOzV76pfqXwkIDns9+EP/2BJxrV4RlJFCT7WKOAm2TqQMZT/hukq+8Ey04s0Bf4mwFszSob0mNdu6HpbxMZQhdc3gf2IrA7h4EX4L7wzciAmp/B1fH7mNA2N8tncLSQwbWzBvdRdHMBn1+a/BbreEitnXqFHDtehPAdP6ltIAcya7pTPoE92FA8TwXCetuoreWyxR0N67flvGt4p7Hi2E6NMAFETAdSKP92PzzFn8p94UGx2URTClczks4yP0XzRvSqPIdgZEniUHafR39EbuTTy0l/KZptC8SQ3R+V5E6yGRwXfbB+9icTqcEm2GkHCDgN8/EBQHlnrmS0qAoXyQAS243ca8sMHImlh5e+WhwWVt0J+BQtyMj/BYQJj0lpyzaB8fVYcWyNu1n83Qr4KqDYik3EDYaKtRqxhQ3vV8P9aA/++L9TjLasuN6m31uX0kBo6QiUDLo5Gelk5eiWaHPT+TWUOhd91aKESJpNJ124VvyIqz1ovfytAyci9uEOQgPitoDeY0RbZE4B7s/oOVC/DP7HdrvBBE8OZMuIK4UDnnwrUAbZSpuDcFw1gB300rlKlZBjhsKKJk9Lt5dKICFRREdkqS5aVp4JdkwjJtde51tJMdJExY4qyTiEQnW/UVLqT5t3o3QC0qaWpdHxpSDLZA0SYN7zbLQSaKjmh8rawIT/ZxTfDrXjOdJmniSoaxfALRFVsQKoyMqOxgeiyu4jd3SCKm/aKhhAeHfwD58KjMzpRS2xrskzXsSvyWaM+1DXpX/Z36iY7696Gwm/fq0tvVp0NSdLlTSwhxcROQnIC3yYp7eZr97T2w2dpnkloJgMUf9SwDMwS3OwhZmuD3D0SLit1k1F4YcUZc2qBiZm7QBtqytBRPjiCON5TkRu
 0wvGYvgs
 C5JO7GB2rVLlHgj8ihP4UIYRvbPBQ4MGjkpyx207P7viGagjWCP9G7r7TScXDJt4Ob0fKNM1FskwE0G98ihbMVlhIKJw0BZ9dFmrN749SNoSgDQBJOGwxMSBVjq4B9WB9u/B12a029eZBZc+vsZkIOqzi6u7Kum+RzVZiKyI4BN52fwmeitHMaP2nw5Jrzv+DSycE1B7CCeDY+9L6GzH3gmB7ArlBzPGESI7C4webI8UVdw+BAodCvO+FI17+zDd3FLefDHY0a+wyY6JG4jfl0O8Ue5oCcE2Mft3IdRqk6Z0BPaKo1r7EK5xhplKvdcq1ve49sOjiJxvnRUN1HzTxDEKgCCUQFB+KUXYmKKypOZmUtLKXxv7v9WJ4RFlZx5HMJBE7ZJ2BBIJWy+tUTqhEvOOOQ65VIVd4L6EM6ChmrQalGxQQwnJ+dfRXQ/J20Oz+BHpn2mLzgo7MKdJ5idtZwkY+EBUN5ekfLmKt6DTqxnUS6YG44CEnztevu7prIzZ6dgEjXH9GSpmDp0vKLnXmIc5qQjdz+aiaLwlfADNfZVw17bhq3n5qGZtWN75jOaUG/NH2ETgnhmKvQ38cds1UQ2n6XXqaWjUqzXqIZ0WuG4sExym7wxcmcShioPxj+COHClTY40H6e4Si0MLgYzoN34BMPm5CRhlB7wbC5BpJ07QzSB2MZ6s/Kh9Tc3TGMeGiQaKy5cvqOpy9zEoeJ0ZRcs5a0uDy1jXybMUrz0wzrIs23qwYkOfRMi9Xel5l/mtpCCDxdLDLPM9QkTzkk2dniUXZgKnaNg+lysg1M2kOMbWjupPGQMTIlTGJZr1cFuO+HuwYSZEk0BKKgA7F9EdWCIicXA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: fold test_oom_neg() into existing
  prog_tests/test_oom.c
--

commit ae64dcdbf4aa19e0bb3ebf84da8ae1aaab33b93b
Author: Ben Gardon <bgardon@google.com>

selftests/bpf: Add verifier negative tests for BPF OOM ops

This commit adds verifier negative selftests checking that
bpf_oom_kill_process() is rejected from syscall and dummy struct_ops
programs, and that non-allowlisted and dual-mode sleepable kfuncs are
rejected from bpf_oom_ops callbacks.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c b/tool=
s/testing/selftests/bpf/prog_tests/test_oom_neg.c
> new file mode 100644
> index 0000000000000..51390d08d17d4
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
> @@ -0,0 +1,14 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <test_progs.h>
> +#include "test_oom_fail_syscall.skel.h"
> +#include "test_oom_fail_dummy_ops.skel.h"
> +#include "test_oom_fail_ops_sleepable.skel.h"
> +#include "test_oom_fail_ops_dual_mode.skel.h"
> +
> +void test_oom_neg(void)
> +{
> +	RUN_TESTS(test_oom_fail_syscall);
> +	RUN_TESTS(test_oom_fail_dummy_ops);
> +	RUN_TESTS(test_oom_fail_ops_sleepable);
> +	RUN_TESTS(test_oom_fail_ops_dual_mode);
> +}

[Severity: Low]
Could test_oom_neg() live in the existing prog_tests/test_oom.c instead of
a separate standalone file?

tools/testing/selftests/bpf/Makefile discovers both test_*() and
serial_test_*() entry points from the same file, so placing test_oom_neg()
alongside serial_test_oom() keeps the BPF OOM test runners together while
still allowing test_oom_neg to run in parallel under test_progs -j.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D8

