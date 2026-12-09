Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C53C606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eldmrq/5
Received: by kanga.kvack.org (Postfix)
	id 2C84F6B05B1; Wed,  9 Dec 2026 13:50:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 251E56B05B6; Wed,  9 Dec 2026 13:50:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 141206B05B8; Wed,  9 Dec 2026 13:50:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E835A6B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:50:12 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 71444C04D8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:50:12 +0000 (UTC)
X-FDA: 85525334664.01.2EAA555
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id CEDE71A000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:50:10 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="eldmrq/5";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796842211;
	b=xgPZHSyGPWERtebmotl0QL0I3PShgcMniifoqN7AYawyNki3hG8xQEv93DhY9WaDzSWKxF
	+wOQlM2ishk2SkBmroqiA1KXh/KYpy9bpNdABkQInBofeooToDLUSbTPR7QJcoYH9JwT07
	0ymMUCNVBbFmF6V5O6CQHlbUKIG5klE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796842211;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cu9jeUClIz8f17ANT+fCB7kQTT13l38VQDMKIP/hlXo=;
	b=iVLmrylpzKu32gFmrqPw4iQ2lxldvxnnJuHNVwpcdA5fbNC+Eew+pjGPBhflCsBRC8CMkH
	F9wMA/xHlpPjXWNIG6nAjY1dxBjjm+LCd6a/EiA6VjlqlXtkaml0UjMPvW4cgDCWNlpXz2
	DqIg4khXKcf2+c9FR/Ul1s7J7ZuboVw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="eldmrq/5";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 67F9461924;
	Wed,  9 Dec 2026 18:50:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A00A1F00A07;
	Wed,  9 Dec 2026 18:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842210;
	bh=cu9jeUClIz8f17ANT+fCB7kQTT13l38VQDMKIP/hlXo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eldmrq/5RT1Bqsrvm5CgGAiKQJpfYw2xosMIK2rbnuGrO35cnr8yZ+62hU2dyqtos
	 ZpMcaqNNZbqnQrkqiGNAujU6brOH1u9pqxweMMQuo5Eirmorv6JSstd/UxiQFSCxV7
	 HOaIygMjTkH83BunwNpZnIR125fQZ1omLkR+udTlTTE3+mUVsR86FbbDDB1oFw2Uwt
	 hj4PZXfuPYS8ChcrYJbvGNIpmVw5r1OZuSYDk019kTgSkWVzGAoYQADYGWlzeJjjdG
	 wNdpvnh4RM0x1QqwQKhI9SMEiKH7zC1SAclqyywxntMxdkCQBLoiNXKw87wthCrmEN
	 h9DMRMHJTj0/Q==
Message-ID: <sashiko-outbox-259390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 06/13] selftests/bpf: Add BPF OOM struct ops
 test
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
In-Reply-To: <20261209183232.2129429-7-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-7-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:50:06 +0000
X-Stat-Signature: 1j88o8ii1zj9p7aix4h1wtss8n8z8zw9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CEDE71A000C
X-HE-Tag: 1796842210-505101
X-HE-Meta: U2FsdGVkX19Vu/cEWarqgcHWbiH6AuzQR11XTi7dDnERXjDX2RXlEHUl2RB//PbadHVTFwKeTp8/xLMxDvl8HzQLP2hQrSH9aRMrRR0k5QfJztxbaU1MbZsZn5ONlxk20qikDesgL9cttcgT13fEycWwkDwSFNa6C3hcNFYa1qNW0rM0oVbaNVJUzZl1SN0lP/fEuL2TC+cFA8BXDr6Awrs0ecjbNoC9rZQK66r8fdTkX0oMTQauGpvx1323zTsRN380639ORWR//qR/EbDDWXNnKWn8bVz3d7U5gdG8FW2JBrhHXbxAkdXRbSBviNvv6qN1f/dNyymLXA7j8kpI+o1hS+fTW48l1VZgmHNd7GySLlIWrHhu44u8PImLfhyB8wIQ/VxGdAADKNcxDHSuHa5zlcE0H2uRM0Hmv0aO5dpbREqqHFhpIo9OvRZu/F/m6G3fungPnFYxeYWBNmShygZnJLY3kfKP4u9pqBiX/pTOjc+MYwfCyF1E+iSmovc5+zlzfagJO3BNnRIB9bIH1OfQaPUeNqXxvZWAHQPd/qOu0XxcXmc95DOLbkG976FGAYL1QNUYgDE0y0mclhDdmHBgNXi27oWGMuc5Cg5cTtfV+wMRLJyGwaZJusVavwk9TxycFwsJPbs53JA9Dk9jTyHb7uI4FQqvmDumEpHdLsWUefnPn4sjIWgv3kANRSXDmo3BUbfCjHPdv0CbahUL6QOGg4VdAuntmmn5VAn3IvWrc0hybQHbQ9f559X8kIoK8YtR8Hh1WKGbN92eTbx9P7SfJAVCVdir3K38Obo6UxesUCUXhSHtOn30TP6JpDHS09Po3vH12Kl9yNgQiHGHJ+ySIktWQqWOGugiGV+mopm4leq2xrNw4ocPUuMRbJyv7q6Zg2n9DuVb9bpUZpQ3TFYY9HWEeYh1uxDcW7F7HIM1/9yets/fi6iKDW0YtFwPcGc+Yga1U//ZYa+7ciB
 RcKbD2N+
 rLpWqvAEuGGK/XbSP0DcHIx9CYNFaU8DWxtgitDtRTQVByAiUZVkRx8fdcKI2VuU2864To3PnYRWXladlXqHdIwb06xAw+oeacAdxgocNoHg4A3thDcN8wsISSWNm06XfCvGa0VLAooEjDx5Wd3F++VtUXX1hk959EM1bMHzABBSoPT+Ajnoc7JlZlUotVJv+sqmzVqsrU5Oihg99QA5nLB8vJLn3Cjdf7JT8CBlrJpNzrcNV+GhdBinEVEs5WSwop4XmfolQOUCqY3ms0i5QVM2eA0ZghQ3qNLD7CMnCM82Q/9rlU7Yhp12YyCHfyflD3aBV7CHjiSD2KQVexnKKjain8+sMlU0Aar4kF/6VaG+rYawhHBCh6kCQn+HBan9mdYAwigQhpwD80HR4nKnCdLPq4u1AdAV0ldP5ZI75lfwKn89aeg45ysQiLdzss85BuHPu/yoQOXzHlfQyrA8HvYWmFVE8ySxdT5/Qhu6hYsw7wmEXHTV9YE9V4cl3MZ63E+JGWo7nYWbaBTfLRaIzWMOTegKqBX5Xxi1I+iph8RUW12ogiPNtcdFkNqjjUbgTflwca3iQ2O/X4O0LmwwxXAk4IzM0iqdP3vi36z8xhK6kqmrEyUGCNKY1VFlPbxsMfiVLWwPHPc6C4PcH6G35IcnFSNj5Y/Kbzkmfw7LI1Pd4BvIzTJSFF10pY6qniE1EIdtwAoBeR1dwI4EdofQINpyZVacKoZICqNaPuMH5Dg69SH8lUk2OzJvO1xnwnKSZY74XBrIgkfxpu3L0aIbfGFVLXw4ACEtSq7tJy95UoiP7927eqELnJHVZonSchgHxaT3a++gZR3+GxxRGeHmP1bhj9g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/bpf: ASSERT_OK_PTR(strstr(...)) in
  serial_test_oom() misuses errno
- [Medium] selftests/bpf: serial_test_oom() does not verify hierarchical
  OOM delegation
--

commit ae707ffe0e29d0b619f619e4d8507d7562b48aa6
Author: Roman Gushchin <roman.gushchin@linux.dev>

selftests/bpf: Add BPF OOM struct ops test

This commit adds a BPF kselftest that attaches a struct_ops OOM policy to
both a memory cgroup subtree root and the root cgroup, triggers an OOM in
the largest eligible leaf cgroup, and verifies that the expected worker is
killed.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom.c b/tools/te=
sting/selftests/bpf/prog_tests/test_oom.c
> new file mode 100644
> index 0000000000000..6b44ba4a234de
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom.c

[ ... ]

> +		if (!ASSERT_OK_PTR(strstr(buf, "oom_kill 1"),
> +				   "oom_kill count check"))
> +			goto cleanup;

[Severity: Medium]
Can ASSERT_OK_PTR(strstr(...)) silently pass when "oom_kill 1" is missing?

ASSERT_OK_PTR() checks libbpf_get_error(ptr) =3D=3D 0, which returns -errno
for NULL.  Because strstr() does not set errno, this passes when errno is
0 and reports a stale unrelated errno otherwise.

In addition, strstr(buf, "oom_kill 1") matches multi-digit counts such as
"oom_kill 10".  Using ASSERT_HAS_SUBSTR(buf, "oom_kill 1\n",
"oom_kill count check") avoids errno and matches the exact count.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_oom.c b/tools/testing=
/selftests/bpf/progs/test_oom.c
> new file mode 100644
> index 0000000000000..a752d332f8b77
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/test_oom.c

[ ... ]

> +	css =3D &root_memcg->css;
> +	if (css && css->cgroup =3D=3D cgrp)
> +		goto exit;

[Severity: Medium]
Does serial_test_oom() actually verify hierarchical delegation between the
/oom_test and root attachments?

test_out_of_memory() records no counters or state in this delegation
branch or on the kill path, and serial_test_oom() only checks that cg4 is
killed and the other workers survive.  A kernel regression that skips the
/oom_test attachment or lets it handle the OOM directly would still pass.

Recording separate invocation counters for the return-0 delegation path
and the kill path and asserting them in serial_test_oom() would verify
that delegation actually took place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D6

