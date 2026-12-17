Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EE7A606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuF4IkoM
Received: by kanga.kvack.org (Postfix)
	id 703A06B0619; Thu, 17 Dec 2026 18:45:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E1936B061A; Thu, 17 Dec 2026 18:45:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F1086B061B; Thu, 17 Dec 2026 18:45:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2B76A6B0619
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:45:52 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A65C9C04F6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:45:51 +0000 (UTC)
X-FDA: 85555110102.29.D267BF5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 0893AC0004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:45:49 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AuF4IkoM;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551150;
	b=YnCP7iQ7+rhM94ogY4Wf801z4epCFaFqNk0V3lb3SSVg4d8XPYbUAAf4KH6Tg1R1r4sjHc
	DZfbyW21daEoIDM9z9xSd2oSGa9Y5HVOYa7+S8AUszi4JO5AAPAhwIKWlInM1Rfsvqqhe3
	qgdqKwk9na+aOo2eQ9soPieEXGfXHmc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551150;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f0q+XiNatao5Yy9ovex4JiXN6lNtEKm725JoMu3TqQg=;
	b=UquBBBfAgSD6pljb9S8S6agrKogincMx88EfuxQjSW5Qvq2pAgBpQ4wxgq57VoI8xp04/b
	69pPLLTBCR/dR4fpA972TtgH61vvobXmsOsBgr5CtN1L/feq8PCMMA38h+xlXj7tUsEfCC
	aIlz4xWvpFxrRw4wUdHdjrwE7wP9y+Q=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AuF4IkoM;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 628B960626;
	Thu, 17 Dec 2026 23:45:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4DB71F000DA;
	Thu, 17 Dec 2026 23:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551149;
	bh=f0q+XiNatao5Yy9ovex4JiXN6lNtEKm725JoMu3TqQg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AuF4IkoMYKJzX4VCWl70yScaxOMnYBNKi4aNBPHRua2wobc13AfCr6Gin7tIBJZP4
	 iCjgLE+J2FyxfIVZ+llibl9r9tam1x0qSC813CRu2JVhH5a2BENe/ItwKwVDag+wSp
	 1pFiNIIPs4adghgkQKu4KG6z6t0E7E/d/vZF/Ea2OaRoITcOm2lekTYl/lCqG5jDx6
	 iHkdr4lNB7P6YFA3qbKAc7pTbHU2pH7VY+PzEJq6YZYvC/YNgTMorzrY4VXvmvp7T6
	 aiuM7rkD60nLfGG1jFz2ojxLElERdheozBURMi/ReeQvdbgjGqZzeeXbgta8hggxBK
	 nN0h+SIqGCz7A==
Message-ID: <sashiko-outbox-276406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 11/36] selftests/bpf: Add BPF OOMd reactive
 policy xattr tests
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
In-Reply-To: <da988d97ca076117a0479f87f940f2ec82968a0c.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <da988d97ca076117a0479f87f940f2ec82968a0c.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:45:47 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0893AC0004
X-Stat-Signature: c8zsq1g1fnt7nwnw8knu8kdae1ym788y
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797551149-754732
X-HE-Meta: U2FsdGVkX18HGVumQjuiY0bpzg1TcoWNqFiFPHiW7t4SYhkZyzzjhPDh3m5agI5fN9QQy3jfhaXn1RjcTCXV385CKgIUkSloJdexduyMch9LwNn4BWSclMn1Q1i72CtKymIGbkS//eGwDb8YYh8BtvUjdo/eIXMcW/YwoSB6PpC8wQ7501ff+gpUDxuHTLCKZAj5ABxLP5zD85FRZM0kG7SEWI1Q1y/ktYDpscmVNcMgzwOGb7KClnyrf7kx9i7Npm0xm9yIvhDIVXIZsZ5BCmLv2q7AVzvvh64oboYKDJ2FbdkcsJVSUYmhw2tDEjkIOXBDrPGc1TKVLdtfNl5/8C8ZywXtT5NlymRURKVADucizsXRyBMddmfGA7eMKxuXOgTmC0mikW/S4heFleBAT74r8czCOBDeypDFdfHOEmvye6bL8xmC5I1kS9bDuj0fl0dwAB7Lk79T4XQeKLb72wpDh4s8V8RlUAzLcIA2jjN4X+hk1Kn9LqAKJGM3N8eUar3c29LNFOvEKqG+nZIxroM1of81NqBSuQxkr//SFgh7FT4CmW1wqH7a2XEnYgkpPqcndcGeXw/Hg2q31ScIiUoJ46GTL2xZad+ODSzEOCmG5YLafoiogXosi1o5D3289MYZuW5+YvnicTKxqqcloX4lHCiscGFwQ8vu9mKUf80GeyzuX7h4HiDi+JmLoj+x3GqpoumjEOZy+RHD2N6uPmvD2b48Msta+RLPuQ0qW3s8Dmc61DL2omLvERhQ+mrkBrA4/CmQtaSnVb5XLLJiLKGqAW3yrxc2mmOwBWCoAQnUhnW0KVZcRVj/+jneJFiRAjc3HqJGLiuBm7xqOYt8QDPcvKQKXIG0f4VwZJZUuJCfbv/dI0sH0/EsztTMF6+nwiWz84Prg89r+iZvMWlYe7du0LWQzDskMviWQjbdTU6KsjLY8m8cHs5UH4WKAvwBxJMEJew1Byn++w9fDQ2
 41KwcA1T
 NCJYKKf/n2fzlX67uLaNqTCF2gvteukLTdfYeqJXcLCKTV9s3PSqYySOO6IEd3sMUSthL44rFHojciFkK8mLs6/V6bQNivdGJe2EUF4VbATtHloS+eSDXmzf2kmP6P4UJ5SYf2kAP85sopv8bA2+kB3OLGDIL7auQtE6YCjjfmkggdDiG4CDXYDLX+1u45cXSC9WYst3tPr/FO/bfigwlvA0MluNy8qC9EWCdlciFR0YKbN4Dfz2RgFscUiOkUAUBc3gBoVLbvsmvapulBbjnWLtQUyMCDZ9Dp3fLRgoYdOA6OhSuCWnex+XLpLWA+vr3vlSo2uMVsDz3Ju6R86+vd2nF6luPFL2TmTam4FMbxzjC4cfAJ42ulYX1k3DWxCRAnEqCsty0DtHpCqIZaco+Mt0mJgWY5mzoXeQ5nUCavxyT8unYl6iIatLuMIAkzdHIPj9OcZGnD0SYOtwjfcJM2Ezp3bErPEd1Ksl2l35d8s0k852Zjmpw4vzjXTQ/eVgJfZcZdjJfBevdz4QT90jkICAohvt50Jt8SEdKMCSM8fjvAaBZCpPhypYgjnmwJvJw4+ZuCfsK4R7xSxDpC1DixFPsN45/VCrGUn2pndp/ViDmEiOJtPeZxaexAT9c9mbzNKYe5ihvDQPsIbexIHr+BAxZkeFRDAUTifOoRzYG10ELKkv+IT8GN2PMGIsKY1REFhSUXOp7igpJpxNtWzbcS3iVMNmcNdzIKgkjqJmkNmzWEeBJeNip6j8zkLcUYZqVilTogTpc5bETjmlzjeJJ58FAFjdTgLQ4heVlVV7md20unQV2W7IbVWtTAryqFgFagJGARY85t5yUsXG8cF30VzKpAg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] bpf: oomd_select_victim_memcg() skips cgroups at depth cap
- [Low] selftests/bpf: undersized protected.slice weakens omit test
--

commit ac7f0f66d42e2b0d97cb2d820d3aa81ea60367a3
Author: Ben Gardon <bgardon@google.com>

selftests/bpf: Add BPF OOMd reactive policy xattr tests

This commit adds BPF selftests for the reactive OOMd policy covering
user.oomd_omit and user.oomd_avoid cgroup xattrs, ancestor inheritance,
ignoring non-root-owned cgroup xattrs, and whole-cgroup termination.

> diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/se=
lftests/bpf/Makefile.skel
> index 84f12e9a008fe..3627b7197b7e5 100644
> --- a/tools/testing/selftests/bpf/Makefile.skel
> +++ b/tools/testing/selftests/bpf/Makefile.skel
> @@ -96,6 +96,12 @@ $(BPF_OBJS): $(RDIR)/%.bpf.o: progs/%.c progs/*.h			\
>  	$(call msg,$(BPF_CC_MSG),$(BINARY),$@)
>  	$(Q)$(cmd_bpf_compile)
> =20
> +$(RDIR)/test_oomd_reactive.bpf.o: ../../../../kernel/bpf/preload/oomd/oo=
md_reactive.bpf.c \
> +				  ../../../../kernel/bpf/preload/oomd/oomd_reactive.h \
> +				  ../../../../kernel/bpf/preload/oomd/oomd_common.bpf.h \
> +				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h \
> +				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h

[Severity: High]
Can oomd_select_victim_memcg() in oomd_cgroup_selection.bpf.h (added in
commit "bpf, preload, oomd: add reactive policy") silently skip any workload
placed at depth 31 or deeper?

When depth reaches OOMD_MAX_DFS_DEPTH - 1 without memory.oom.group set on an
ancestor, is_depth_cap skips both child traversal and terminal candidate
selection:

kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h:oomd_select_victim_memc=
g() {
	...
		is_depth_cap =3D depth + 1 >=3D OOMD_MAX_DFS_DEPTH;

		/* If oom.group is not set and the depth cap not reached, traverse down a=
 level. */
		if (!is_oom_group && !is_depth_cap)
			oomd_select_best_child(cur, cur_prio, gen, st, opts,
					       stats, &best);
	...
		/* Terminal candidate (oom.group or leaf within depth cap): select if eli=
gible. */
		if (is_oom_group ||
		    (!is_depth_cap && !best.has_child &&
		     !(depth =3D=3D 0 && opts->skip_base))) {
	...
}

Execution then marks the cgroup visited and backtracks.  Because default
cgroup.max.depth is INT_MAX, an unprivileged user in a delegated memory
cgroup subtree can create 31 nested subdirectories to bypass the root-only
user.oomd_omit boundary and divert OOM kills onto unrelated sibling users or
system services.

Treating a depth-capped cgroup as a selectable terminal unit (like
is_oom_group, since oomd_mem_cgroup_has_eligible_task() and
oomd_terminate_memcg() already walk arbitrary descendant depth) would close
this gap.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c =
b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
> new file mode 100644
> index 0000000000000..0fe07cd1730ea
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
> @@ -0,0 +1,530 @@

[ ... ]

> +static void run_user_oomd_xattr_inheritance_and_root_only_test(void)
> +{
> +	/*
> +	 * protected.slice sets user.oomd_omit=3D1 (inherited by important.serv=
ice
> +	 * at 40 MB). grpwrite.service (root:65534, 0775, 35 MB) and
> +	 * unpriv.service (UID 65534, 25 MB) also set user.oomd_omit=3D1, but
> +	 * both are writable by non-root users so their xattrs must be ignored:
> +	 * grpwrite.service must be chosen and skipped_omit must stay 1.
> +	 */
> +	struct oomd_cgroup_desc descs[] =3D {
> +		{ .path =3D "/oomd_test", .max =3D 125 * MB },
> +		{ .path =3D "/oomd_test/protected.slice",
> +		  .xattr =3D XATTR_OMIT },
> +		{ .path =3D "/oomd_test/protected.slice/important.service",
> +		  .target =3D 40 * MB },
> +		{ .path =3D "/oomd_test/workload.slice" },
> +		{ .path =3D "/oomd_test/workload.slice/grpwrite.service",
> +		  .target =3D 35 * MB, .xattr =3D XATTR_OMIT,
> +		  .owner_gid =3D 65534, .mode =3D 0775,
> +		  .expect_terminated =3D true },
> +		{ .path =3D "/oomd_test/workload.slice/unpriv.service",
> +		  .target =3D 25 * MB, .xattr =3D XATTR_OMIT,
> +		  .owner_uid =3D 65534 },
> +		{ .path =3D "/oomd_test/workload.slice/batch.service",
> +		  .target =3D 35 * MB, .trigger =3D true },
> +	};

[Severity: Low]
Does victim selection in this test actually depend on protected.slice being
omitted?

oomd_select_best_child() ranks direct children of /oomd_test by cumulative
memory usage.  At OOM, workload.slice holds ~85 MB (35 MB + 25 MB + ~25 MB
from batch.service) while protected.slice holds 40 MB, so DFS picks
workload.slice and terminates grpwrite.service even if protected.slice is
not omitted; a combined failure where protected.slice is not skipped and
unpriv.service is erroneously skipped would still pass skipped_omit =3D=3D =
1.

Sizing important.service larger than workload.slice's total at OOM, with a
correspondingly higher memory.max, would ensure victim selection itself
fails if protected.slice omission breaks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D11

