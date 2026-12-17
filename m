Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42554606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bK/9q4gv
Received: by kanga.kvack.org (Postfix)
	id 389506B0639; Thu, 17 Dec 2026 18:49:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33AAD6B063A; Thu, 17 Dec 2026 18:49:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 276346B063D; Thu, 17 Dec 2026 18:49:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id F1A136B0639
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:49:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1515AC04B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:49:44 +0000 (UTC)
X-FDA: 85555119888.08.6A0139D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 486874000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:49:42 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bK/9q4gv";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551382;
	b=kkCrB46lBmTpU3uU3qxQTBl8CknFG+GqNpUBsbchhIqhzvmd9XxaBChDF2D8fcWvTYQT+8
	cNV6idk4fIABH1hWFlb8SYRt/9AMQjYMEYqOaDFDhcy9F8RpF5orA0EuZYvievCjrm6qcC
	sj2d86dDGr8bju7qGSFIG719mTmBl98=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551382;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K6iQHbF3A3ZsUoR6JJp4aZHnWTmqSj99JZcz/iNbaEA=;
	b=xdekRD/hiHq2lfxD+kZ5sboZDiIsm2Dx0CD67Rhr9ARuzbD4xHphccCYiiqJNtfifah7E6
	xXOZ/VDKUBeZkC3UuzOkgbsCQeFmrjcbwvroA5raQ+uyZRGb2phCwYV1F+wX3qkhCDMaRl
	5vi8m+3/BAHZZJarMveLTKyZ2I9fGLU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bK/9q4gv";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A97CA60626;
	Thu, 17 Dec 2026 23:49:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E5C1F000D9;
	Thu, 17 Dec 2026 23:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551381;
	bh=K6iQHbF3A3ZsUoR6JJp4aZHnWTmqSj99JZcz/iNbaEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bK/9q4gvMfGsES46OAaXLLhPcfzk5T4g6GTkuy3K9lHrY/LYUE8fH2OMKF5EeT03E
	 wOXbIp2Jjwn6FKVhwNU/n2WT5chRrYRaYAEjiH1s0jWZT0jix4ImREpi+KJK3oFu93
	 yso2po2c3ukX6fuJvNUA27bNGbbz2CuQIxtrqlj2mwI7Edas+fbfxMuxWZh1paZ688
	 Ng5YrX/3snlOsHAYE6Waz6Z/eD/5Q9yTxfM6bLPxcvxovbolbPO0bPFKz6cNMtmy7b
	 RNbb6uYOLxttvsPy8pbbXrEqUfL3Pk7vJ7PTxHhK3EvcJEwz4T+cLUtQATfiocDAJY
	 qJyWEucsJa/8A==
Message-ID: <sashiko-outbox-276412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 07/36] selftests/bpf: Add BPF OOM struct ops
 test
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
In-Reply-To: <a5e3cd784860777a082b185a11493a2e196f27d4.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <a5e3cd784860777a082b185a11493a2e196f27d4.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:49:39 +0000
X-Stat-Signature: zr8w7o4g81a9xh89fjs8qciz6q4k1fb7
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 486874000F
X-HE-Tag: 1797551382-512830
X-HE-Meta: U2FsdGVkX18yZAw/eXQoFYTiLWx8xq1AJmuBwx9VeEDkrj8pGhFEfrGeB4ZYa86CcTJmoVAkWf+dZPUAWbz5/HvHH5PRn8AiShgiaktGPtLwvXN8YqO5+4iZX1OYMNtSyjQckPsO/nQDHpoHrF4f71avcgfd7S5j7SCTZ6kgNPOQa4VVcSaIdRHPVLdRkuZ6ug2cSWjrv9477+k+nKU6m/4wTJu3+EYAL2DJJC6SmVOayrMXmabbJWcU004UD7eec4m7D61WoS/UTalPyHXLQQPZyzGFoHgWNGB+7lOdhkEhyhBclYvPUXpmZsCU/kKxSbp6fFuRj4MZ6quAa7Pw+kL/pM2Uw9RsEjXCrA7IMOfk+VoL7P1wVZEc3LXFX3uLCJE/lZ4zZziF+Q/Y8MqTmgD06fXHRFPLyNNm+1wJOFMth62ydD1d2C2nmzWc8vy4b0tJRMKxNrGsGOZmpXzKLrmsMXrHhCa+k15yUmFIyR2oAwANT9jTrRTpKTfktoGW6nHa77mgd65Mbxdfi9A/crn3z1AL3NV6ueaORiVoB7s1+WzkQX+IKlS1W4eQO76rwNzDwus2q490el0mmWiBehEfPO+ezPFk1F3doZgX83xg6LiH1S8r9HANZUPVSwpsnPMFGyEUvUcjYEDivgBqVfhzbNzUicNDLwkMLa0Ms7znW99XrPKbbvvUhJw3iDc2xz6xwZcDNI51xy84swbu8DubinvalmcZLpSdsMWq+5IhtZdTQzBsIWR//gVZQivSobHrESI09kv+DBBFa2Pr70Ou2UfoCenjoAFnICFG0ucUJ84cl3++vlQUuwb8aiwQDfQyXl9TSlfVx2qojm7fw5Rix0mlSwu1bColXXMa7C2j+BkOBMtjh1HbPPWA5GLfd5Kuy3weQ+7K4ZKpFbE5TwtvcHrfRLQc0rlkuyl+3o9QvSpf/2gTSocZ+TTOhyDIAd74zSnp9+XS78aGga0
 tht52QmH
 fZW1p893GqtExka8AYPWmDNzRkz5XL8o5kXNhsTkaxyIGOIw1fYzRKEJj9rwL+FjL9aCc8e3nLZ5u0JOsz2Ogl3bJD2juFiQZ/q522xhIvPxvz8JbTSuHqmgCRJaKGmOALECBMNembGtyTr9HWrnkA2AYc9eJcSjV5zd5m5MDGp7cz999ND7VACWbwr0ipIdBIUHbSQz//HXGVckUbpQ1kBD9MLTW0FS3eAALfM04eplp9uDAFnrFZmwonakh1cJO/nnFwzCQ9vR5KsGb/+c2FdWpSG7MoTB7p0Hhi+3EzC7wcbx8wouwbanf7zod9lq/RnzjA5rd788HMeaHgPgzyUk52RRwEOnTOfCWlDhRlra8XswEFF8fPl7YGhAGSAJM1r4W9oKept5rW6BzUWcVo758YSoBTqzPzJ3UA6BBYLJfmoFmFC2KzzOQ5tOdjchsi9HHHGXyFmElS0lrwZeH4aatK1zF/YnqSpQDQeyysMG/mSX1DYYt+bLsCDYTbzAoJ7parVrmD6AFtgScJ+MoZD9Gd26jXEzbc8OH2aTO5Kn9FNWVwXssSVZEwpPVhV+R8dMe8N6zj7dz+JaqVb+Qtx2jIc84He7RrOQk0Blfka6YgtQP5TnHcZG9Rf1Bye0G5JnoO3+0GM4viFJTQazU+IrUreIszrq7w06j/taePAvEq33TwzlH9vV8W18bZDMFkLYCCP7i8E5Gk0K5peMrtCp3GZ7LrzTha1MRehB9qmDzrG8nDtEhkb7qx4Poh6pn3Hn6uHLg5iV/plLIabw6/+ZC+maCwEQdkyxEs2gpMTkQgsK/zhdqtgo6C0zgKOJ7nWEnb5LZFzLcuX7eVQ8V8TEgkQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/bpf: test_oom fails instead of skipping without memcg
- [Low] selftests/bpf: unreachable global OOM branch in
  test_out_of_memory()
--

commit 39d7c65563d154e2a930452bd7961ff79386725d
Author: Roman Gushchin <roman.gushchin@linux.dev>

selftests/bpf: Add BPF OOM struct ops test

This commit adds a BPF selftest exercising bpf_oom_ops attachment,
hierarchical delegation between a subtree and the root cgroup, and
bpf_oom_kill_process() victim selection.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom.c b/tools/te=
sting/selftests/bpf/prog_tests/test_oom.c
> new file mode 100644
> index 0000000000000..477b8c9abd865
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom.c
> @@ -0,0 +1,226 @@

[ ... ]

> +static int setup_environment(void)
> +{
> +	int i, err;
> +
> +	reset_cgroups();
> +
> +	err =3D setup_cgroup_environment();
> +	if (!ASSERT_OK(err, "setup_cgroup_environment"))
> +		return -1;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(cgroups); i++) {
> +		char buf[64];
> +
> +		cgroups[i].fd =3D create_and_get_cgroup(cgroups[i].path);
> +		if (!ASSERT_GE(cgroups[i].fd, 0, "create_and_get_cgroup"))
> +			return -1;
> +
> +		if (cgroups[i].target =3D=3D 0) {
> +			err =3D write_cgroup_file(cgroups[i].path,
> +						"cgroup.subtree_control",
> +						"+memory");
> +			if (!ASSERT_OK(err, "enable memory controller"))
> +				return -1;
> +		}

[Severity: Low]
Should setup_environment() skip the test with test__skip() and a reason
string when the cgroup v2 memory controller is unavailable, rather than
failing on ASSERT_OK()?

setup_cgroup_environment() succeeds even without a cgroup v2 memory
controller (for example with cgroup_disable=3Dmemory), so writing "+memory"
to cgroup.subtree_control fails and turns a missing prerequisite into a
test failure.

Other BPF memcg selftests such as serial_test_arena_memcg() check for the
memory controller and call test__skip() with a reason message.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_oom.c b/tools/testing=
/selftests/bpf/progs/test_oom.c
> new file mode 100644
> index 0000000000000..5c61251a61149
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/test_oom.c
> @@ -0,0 +1,154 @@

[ ... ]

> +SEC("struct_ops.s/handle_out_of_memory")
> +int BPF_PROG(test_out_of_memory, struct oom_control *oc, struct cgroup *=
cgrp)
> +{
> +	struct task_struct *task;
> +	struct mem_cgroup *root_memcg =3D oc->memcg;
> +	struct mem_cgroup *memcg, *chosen =3D NULL;
> +	struct cgroup_subsys_state *css_pos, *css;
> +	unsigned long usage, max_usage =3D 0;
> +	unsigned long pagecache =3D 0;
> +	int ret =3D 0;
> +
> +	if (root_memcg)
> +		root_memcg =3D bpf_get_mem_cgroup(&root_memcg->css);
> +	else
> +		root_memcg =3D bpf_get_root_mem_cgroup();
> +
> +	if (!root_memcg)
> +		return 0;
> +
> +	css =3D &root_memcg->css;
> +	if (css && css->cgroup =3D=3D cgrp) {
> +		delegated_calls++;
> +		goto exit;
> +	}

[Severity: Low]
Can the bpf_get_root_mem_cgroup() branch ever reach the victim-selection
loop on a global OOM?

On cgroup v2, bpf_oom_cgroup(NULL) returns &cgrp_dfl_root.cgrp, which is
also root_mem_cgroup->css.cgroup.  When oc->memcg is NULL, the
css->cgroup =3D=3D cgrp check is always true, so the handler returns 0 early
and increments delegated_calls even though root has no parent.

If global OOMs should be ignored, returning 0 early when !oc->memcg avoids
the spurious increment; if they should be handled, the delegation check
can be gated on oc->memcg.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D7

