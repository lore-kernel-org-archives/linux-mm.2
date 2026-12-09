Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19E7E606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RG0BEGqb
Received: by kanga.kvack.org (Postfix)
	id 3B2DC6B05B8; Wed,  9 Dec 2026 13:50:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 362AD6B05B9; Wed,  9 Dec 2026 13:50:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22DD56B05BB; Wed,  9 Dec 2026 13:50:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0037D6B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:50:24 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A1FAE1C3540
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:50:24 +0000 (UTC)
X-FDA: 85525335168.04.03B4115
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id EF05420008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:50:22 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RG0BEGqb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796842223;
	b=zNXlBDkmPll0loNII6fJ/X/ReKs43Fb2XnOIgiarVZ4c+dow4IwGf/JOB03pQEkrldQnOt
	a+VhntwhMnSswdGwliFg4ht6oTSHbIeYCDXMAkMmXvPyHg5gGIV2hF5Fa7SNvnQHMOSoHL
	V4CrD4PUG8M7rXtnDApmbi5lHv8kqos=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796842223;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eeUXb7XWSRkboCX3bFPxToPM/Xp1xwtcrTZw4wjWmkU=;
	b=HXzcnpRSw9WiFf3mdKvb4+ryDa3687R6qXiCzt/rNp8UI22gGKhDZMuw+NOZV6SeNd7zge
	7YSPeV6ESt8oD0M8jaoLz5MgsJIh0OyOAy4fd6k7smLx9hYfwkKL28HmdMfo8H0oPK6tsG
	69x14Wgemqca3/TVtqM7yEm8sgQkQyw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RG0BEGqb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECE1F40366;
	Wed,  9 Dec 2026 18:50:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 964F91F0092B;
	Wed,  9 Dec 2026 18:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842221;
	bh=eeUXb7XWSRkboCX3bFPxToPM/Xp1xwtcrTZw4wjWmkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RG0BEGqbfUpYVGnXMRbECdtHdWVl0FmkltP8Yr1CSa81f5VGbdyfTPFZi4fz8ZdUU
	 86Kc4sE394ms2VQ2uht6cSWHvIIxlzMxc225S1erYan9dCytMBCBCydUeMnLtB6qLH
	 pQKFkZlmKehh/i4egjLjUNfkySiYCNk1nsUoZEr/o2OKQPyjjfVGhJmG1II97Ig51L
	 o+c1pO+H71J4KxsSl6pI1cCx2weLkSgtCFejegbb4gq0TanoQrFJwDBbdFqvnTVkbR
	 ob4XuD0LYAntWQXt0e/q3Pzo/oxMyD5kvV4mFIQ6oyD5bS4XotGeJboQbMaC+MTsV3
	 SeaIwp2/+vzQg==
Message-ID: <sashiko-outbox-259391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 07/13] selftests/bpf: Add verifier negative
 tests for BPF OOM ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou" <zhouchuyi@bytedance.com>, "Yafang
 Shao" <laoar.shao@gmail.com>, "Lian Wang" <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <20261209183232.2129429-8-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-8-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:50:20 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EF05420008
X-Stat-Signature: rqra5w77qdwjsqiq7f116mhcfbwi6jkn
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796842222-920232
X-HE-Meta: U2FsdGVkX1+gnDrhKOwOfZ8LlGwoTEfs79WccLbCeN3LpSA5xY2MLp2b7Fy6PlIEqAXMmwBp4Qpk6U5Ameku++yWKgF/gvpVLiHkZNihheUaqdWVgR93qicaltB/U+P0C843BA/8Wpn04qOiDh46ss61HW8FtbOxo0IPnXwjHZHWE+NUmNRSXbxCYawXCvJ9wfUWxtUzdI2RNlRgUUSuAytc/jQrcZlU1auQ6LZDcTCnRv3QWV8GDXk24x+CEFImCypDClPm6pZabn0qKpjFwPNJ/T5tbbJznlp8ETDfhkEUjcJUT7meE7eKtREkf8/makvl7Q+T3JV8hFf+pWUevvdHGIqh1tEbg4dAb5X9Y3Bgc9HYyID8zwzWlzLm62rjegVCsQBApN8jPMYKd305fGW9A2azPQS43aKvg4busg99DDgmqUKyBvUvN3YkabkFuvVby+b9Xbi4kb76mL9FPFHdwt2cxgMTG+U0ggMx59e/h5/SEkUBj4X4oVi+2b9Nf6+qfD8G6PcQAQqLmAIB3gilu3IyIkmXi6O5tc7zFM6Z2DcFtZEOOaFMcrK41BMpHxS5hluyDNzuJwoDdTmxNbjQrea+aM1p3HDbHulYGp7krgLzMLyW9va+YDuWzWVZ/TlnzGe52PObqrsHx20ReZ4e4spgC102d1XyDmuv0V4nVfJAqOUOnLUOxiNy/XfB/3Y/+tALZNyeL4H9dhwGQGmvUfX31ZV2mstk3JAxi+NMu4BMOCugR+B9NYPLvm/FHcwDYuIlRBL3c2UqL34DBjVa1bCLH800rryoeqk4p5V9snpV6J0dTWpESdzQquS7uifHeYvYQasGvrDOL24AdySyUy66z6Ut81L6rQmlLun0K/SgtVQHyaIslbmx0PAe1v39/ECMAiE/5I5U2dqh4xnX8xRS5+LbQZ/kYEngOU+KN9IL88rmHZo08COfVerLW0MmG51gO2zbZHTgeDu
 wX3Dja9A
 FN3e9r6WrbCZe3fb+NdBCLjWzLnQlJPAyU2ljyjbF/qyzyFP1yv8dXIklEoJVfJ1dk67CJ39tFTuaj7fscRA8eh1+KQFWfwWEuyII4mWqgsZ365ulyQIUkyM8uQxCqoCU4vW2Pfh7NTV9O+q0Jrw+yODZYUEZ9wXYuQawbxzyUkxo4wCz8WoL4GCvCDQnbKUsvceZGkTYDoaBKjwMJg6pHFStNunCDNSJ5eKpWnjrxXOdtBsFxC1f8U/ot0uL9IXXgJoYihTKrmRLC2Wu4bKLjlgrN8E4It6jThLvQlKizw55D0fYuW0MEfpv3oeWLnE6YwGt3R+0m3+KjKCKHP9Vv1nKIIhx7TTtVu5rrD2iBIZlYXgkNtQfXFbdhoeSYTwCum2Dn34T+k1EiopzgKR9/mehmEphLgdYyX7nv0TLkfMqfXLxQ6aDUuWEC53FJ2vR7j6QP3KImw6kGMpbB1IzTZ7m23ufMUBXR3iI6Im+SAtGy0CFBbxZZoAW68LDWh/j04Zkonh3NXWuFrZcqr+8DxQgaXe5W+vor5XuxVVMbyM1MqptNuBithX5gRxiknKjfePWHcoV+AbDSYXCHPVxXy1OuzJUOpEKE6dS0eAu58YnPSvjWy3Xy2cjEphwFYuiZ4fvXPJ7JcKIPrCJ05jSQC2WVclAdkenrwPfQOpxpGJXWMwrsniFvrL5qckL7+jB8cKLYGhkrbVY9nbhYJ50fggpuT1Rx7/9HbegRSunetRX1XyGoC1uPEWLwGy0fd2u8Y65e56x/JWJ9KZtLQ4UioCXBdcU/zjW9Uj3X6VkPPoJaaCLqZOvaivSNm08p8ot2oAOC0YiG+taHWymn2Cq79nVB02RPEBdyiBc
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

commit b7d5de416666d91541faedae11fbd5a08dd81073
Author: Ben Gardon <bgardon@google.com>

selftests/bpf: Add verifier negative tests for BPF OOM ops

This commit adds verifier negative tests checking that
bpf_oom_kill_process() is rejected from SEC("syscall") and that
non-allowlisted sleepable and dual-mode kfuncs are rejected from
bpf_oom_ops handle_out_of_memory callbacks.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c b/tool=
s/testing/selftests/bpf/prog_tests/test_oom_neg.c
> new file mode 100644
> index 0000000000000..779c4dd0aa4d8
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <test_progs.h>
> +#include "test_oom_fail_syscall.skel.h"
> +#include "test_oom_fail_ops_sleepable.skel.h"
> +#include "test_oom_fail_ops_dual_mode.skel.h"
> +
> +void test_oom_neg(void)
> +{
> +	RUN_TESTS(test_oom_fail_syscall);
> +	RUN_TESTS(test_oom_fail_ops_sleepable);
> +	RUN_TESTS(test_oom_fail_ops_dual_mode);
> +}

[Severity: Low]
Could test_oom_neg() live in the existing prog_tests/test_oom.c instead of
adding a new standalone file?

BPF selftests can define both parallel test_*() and serialized
serial_test_*() entry points in the same file (for example,
prog_tests/res_spin_lock.c and prog_tests/bpf_qdisc.c).  Folding
test_oom_neg() and its skeleton includes into prog_tests/test_oom.c
alongside serial_test_oom() keeps all BPF OOM test runners together while
still letting test_oom_neg() run in parallel under test_progs -j.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D7

