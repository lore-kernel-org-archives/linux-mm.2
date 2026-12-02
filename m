Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 467BB606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kekW6qwM
Received: by kanga.kvack.org (Postfix)
	id 66B466B05B4; Wed,  2 Dec 2026 16:15:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 61C256B05BE; Wed,  2 Dec 2026 16:15:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 558EE6B05BF; Wed,  2 Dec 2026 16:15:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B06656B05B4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:15:31 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 417B5804B7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:15:31 +0000 (UTC)
X-FDA: 85500299262.12.A60EE84
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8725EC000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:15:29 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kekW6qwM;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796246129;
	b=wz/GCmnJlChhclIolc3b+KdAPu8kFzBMlsUfpGF27xhteFC5xwffTw9x9DNu/7dbGhpsmB
	/6EGGszNIx9/sEAzbks87649XoqD7BhtCkbM2ftQ9Pe0Me0fuHCId1gG5E3wx5fF2iYWTU
	xjqsQLDFYSzpnf8+LUkOYyhomsYlYbo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796246129;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=guHUrxAbtGIH4nRmqakoUcT3St9SFRk6Cfa4YXT7juM=;
	b=Xa/G58YXDJaw0fqgMkRabowcML8KD1TEtVfwjH2+X0R/43Ui1FpD8VCaVgJjN0ZaZO4J2o
	exqggWNtXH3/3rS8zLhcRoDmgk8IguQHgC43WnOXYRe+2dUMpIa8Gn2pWVABxg41iFjlR0
	mMyNKLa/6BWhpA0pPkbsNNlijbrIHd8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kekW6qwM;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB86945714;
	Wed,  2 Dec 2026 21:15:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C401F000C1;
	Wed,  2 Dec 2026 21:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246128;
	bh=guHUrxAbtGIH4nRmqakoUcT3St9SFRk6Cfa4YXT7juM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kekW6qwMcT3lsyveTCUskaYX0PQ9edmk9D2J9LoW9KAgVgPQKVz0NEgaP+YI9q8Od
	 cWG6+j3MgWb/l3EU0j2/J87tyGnDd6o3zvulJ0Xd8FRFMqVEKFdA6FB+PukabgZn00
	 XrIpWDlKxguiTjH87CuUZV09nguaU/CSZgL6FYaaATRDZ6QOL0efSBib4D0ZlPito5
	 LS62/aOkTAchXALiBqMoBjdTGK1gr7hUSFU6i+PbDWrteNDgJhc9wNT7LezS26Tcpt
	 5afyZvYOpWOA1WMXCIqZnYPxNAk1IDNmfthMRdpyjuQ8+qptqMk1K2kdzWJTIqhRza
	 dnUB/owrlG6bQ==
Message-ID: <sashiko-outbox-246633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 14/17] selftests/bpf: Add negative and
 verifier tests for BPF OOM kfuncs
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
 Shao" <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, "Shuah
 Khan" <shuah@kernel.org>, mkoutny@suse.com
In-Reply-To: <20261202210415.517651-15-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com>
 <20261202210415.517651-15-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:15:27 +0000
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 8widjzhehge7a4a5ya35h3g1jz3ticnb
X-Rspamd-Queue-Id: 8725EC000D
X-HE-Tag: 1796246129-402273
X-HE-Meta: U2FsdGVkX19wE8T4+z5HY7yhpYmLSFfBvTzI5tQ7Y7M6kHID/AKZMw6zWRxN73TToviwwoelCJ4EvEr00pSWdSVuPJ25rY6HuEz6tjLdDYrMQK/LofB+cXNEG6pC9KIqBbxeS++6SMULX0K47prgspKhz9rrRgH1Fdk6GktEDBOXGi0uaxQIqcnMHF9t9E1VFSm9UMC6/HnbSOxtshBY/LccQKKhVma3RhBWamepSb7b9w3XJSPcGhRKrWOi5TGfRLOVl34J61wWsLQBQ88N84awxdJ6ZXk1LFUmyIIZ+j6SPsbZLSSzuJb18VjOxQmBUMLjQhBCK6LWcngKkZJIFY2dWArxFkKZe7488653956MazY1Xj/2j2+Zo5fDadjV5qSbN4+JTTfiBCgyQaOiyQwZzXMcBe/iCXLoJimDN+hg22qIKns9TjmjTmb6Ypf1E2QPxJgTgOU3anedTAr9X5XtWk5yW9rocV8E6Hk+x1LJ7QpZasrKKIHMTjVzfZUAFgE44HWm3Nwy+cn16xIP6iH+RXFk3LC9m/RpXC+461ValzsEFm7AxVXJNC3eg6JgTAV6D3jyVvrR6sjTtmr8U+zjfiKrrnqawRCgSU+DG6b0HYKEB6SLrlKpuz4wpvb/voWDYyVFIraBQwEsmW8x4DVVLWV3GYGiF75sRN8RnEMbzMUYIMJnMLwN/k0MHx03SW9is7kcc2C/5vSjaJPsQwLWZLQVUIkVJ8R7Oj/6ie7V+Q3pPeqk3K8OqT8sFQ46X7GPBIX58a1479G7WrFJh7WIItW2k/h8bpGhq6S89OAzj1asL/rr26aqR18zXb0RkVmRpATSrZpD0v9eKU2BtcCzEmabyjPimYv71GJm1iKLNOp710Vq+GIMBeH9oRVZvfE9N2wazutX89JhN87/W6v0Rv71ogMLFfmR5grz5xj5Yw4sMGGefd5ZmQK2whPheWemmx/0gcP3PTVM758
 wCfF0UUa
 EUWgtbV+cHTo+kkaI/ffK0vwhNF+H+FqaVxAQaB35n1EkBydo/YkKIbxcSbusq19G/9gLB/hHMJfby93+mpTPNG9cqJqmQcgx6SnyraiJt9OwOqbKL77jW1CTqc3lbVnodagAOoZj3najTiyIy/JKk7B+Tecf0+TDW+mFxLYDVn3M4xw5YoXJDVoNnBSSWhRW/ZNFe60CLMJglCnEU5WfO7f9vmBVGhJtnmypac65nUq3HYXI8o8OXksJ8qs2CCexTfYn2IOZLBsEURNfls35xcXbNtkUIxqK4ErB+MvDJ7ujI6svUJtYxIKIOwlErHLCXuzsczX6GQ6i93f3WGtztBEXPZvCnj9dE0Efyn/nRRI9j32poCfYFz2Z+Zp7inE2aCQqVCodQGpGv5tAWjHBDCr0F0/1jeHlBPtsDz9L9VyHOSQ6rHOgKEROqpguSe91A+YzpJQhjfUHbrssmTddqAvBRnHkCC8E0CeQHhHmB1TrV1PiGaFMYSwf7Wd6c6d4oqN/zBGdGop9CFQnEaz/IqY5sPCfL0F6E3akm4yN+wmuqFWnxOemyA3aF1fciI57IH0DrEhsu5QFEiM1ccKL6htYvAuw1gmCBZCCUr06kCwI5N8fmlrS8L/Q4zhbjJrZEAWU/2ej8KSphWlZcJX/gd4CBay+7YNd3p2j3hJ+yhE37yasdSF5OBMLy+aaAXhekB8NJHFEBG/3Rhcy1Wmcpazz1Ru6IWw20XYLZWSAr7fRPWcS5o3oSyYeFRjm0TERQAO6o5qiCkWwrABl450HzLLzgP+kAGmaZBB4H0xqwXP71eKXNW628jP3EJjB3YOyhqDx7u0O0p90WlGAWLPScjUJ4WzNAAS/YPY8iCZy33B8RBASnucFVIFzbEfNSiEF4rS4kDerYqrSL4g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: duplicate harness in serial_test_oom_kfunc_neg()
--

commit 4efe5c8fa9501edb24e804de6187524dc373a747
Author: Ben Gardon <bgardon@google.com>

selftests/bpf: Add negative and verifier tests for BPF OOM kfuncs

This commit adds BPF selftests covering verifier context restrictions and
runtime checks for BPF OOM kfuncs.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c =
b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
> new file mode 100644
> index 0000000000000..8cfe9e3e85bbc
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
> @@ -0,0 +1,79 @@
[ ... ]
> +void serial_test_oom_kfunc_neg(void)
> +{
> +	struct test_oom_proactive_kill *skel =3D NULL;
> +	struct proactive_kill_args args =3D {};
> +	struct memory_holder worker;
> +	int prog_fd, status =3D 0;
> +	LIBBPF_OPTS(bpf_test_run_opts, topts,
> +		.ctx_in =3D &args,
> +		.ctx_size_in =3D sizeof(args),
> +	);
> +
> +	memory_holder_init(&worker);
> +
> +	/* Verifier rejection checks for kfunc context restrictions */
> +	RUN_TESTS(test_oom_fail_syscall);
> +	RUN_TESTS(test_oom_fail_ops_oom);
> +	RUN_TESTS(test_oom_fail_ops_proactive);
> +
> +	skel =3D test_oom_proactive_kill__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "open_and_load"))
> +		return;

[Severity: Low]
Could these test cases be folded into serial_test_oom_proactive_kill() in
tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c and
wrapped in test__start_subtest()?

serial_test_oom_proactive_kill() already loads test_oom_proactive_kill and
sets up the memory_holder and bpf_prog_test_run_opts() harness to test
proactive_kill_prog.  Also, because RUN_TESTS() registers subtests while
the runtime checks below run at the top level outside
test__start_subtest(), running test_progs -t oom_kfunc_neg/<subtest> still
executes the runtime checks and invokes the global OOM killer under
oom_lock, and those runtime checks cannot be selected or skipped
individually.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202210415.5176=
51-1-bgardon@google.com?part=3D14

