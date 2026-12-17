Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE057606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNwnhzB/
Received: by kanga.kvack.org (Postfix)
	id C150A6B061D; Thu, 17 Dec 2026 18:49:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BEC546B0638; Thu, 17 Dec 2026 18:49:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADA336B0639; Thu, 17 Dec 2026 18:49:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6AD816B061D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:49:46 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A413B8013B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:49:45 +0000 (UTC)
X-FDA: 85555119930.05.937C1DE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 0CFE620004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:49:43 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aNwnhzB/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551384;
	b=1k0bplSUyrt6Z5AB2y/dpsJiOFJV02cN8dQn2vwrtFSR5eWZtJsuIXXWVl66+MZ8hgRkR1
	qlPfQniTHKjd4LDbPLz1o6ckpoc0b+aa1vmkb2iEKEBDDrWoLATxUfHV6PJ2NvV2Cj6zRM
	OrMmiddeDkAPcgzp9ovG7r1oGcADKWg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551384;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cL6xDHA5tzXRIOK9owJO2MzJspuVvbgT+81gG1hoXaQ=;
	b=jTYVr0rvfT/oSdNXEzpvzu4TEmo4A7UaHuEG6jt4gFp3vTTa4I0NiT8ggIVdtpVb3p7hvh
	wgYdAYD+0h9hV5H4nUSJhrFonJsGM0MXiPElnz9RA3wElXDQFv2uF8puPgbi5t/o23BXr5
	H9IZNJj4rLZ2oqOWKigLnkiJeeRakNM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aNwnhzB/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 96EF561217;
	Thu, 17 Dec 2026 23:49:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D201F000DA;
	Thu, 17 Dec 2026 23:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551383;
	bh=cL6xDHA5tzXRIOK9owJO2MzJspuVvbgT+81gG1hoXaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aNwnhzB/h6Lu54eSitpEGOrLT4ZQHUiapb4lK5B2H32F6PysYXy7ksgi/dn85fg09
	 2jvNrOrBQQIy3SzcNo/eyxlvobi89v2rzkiGQT9o8abmwjBpQfkt6KbV4COJBq8qWi
	 MOY5/nkV49TfuABIRSTJLH5YmXAypSAhTuxmwXJVu9cbGo4pbNUdsTcA8pylt7kimF
	 Pr41cfMm4Nc7j7KI9W74RgjX0ruw9KCdELpAA/I9icVpDGQ5W5x+rHb6UoHoxxpEvE
	 B8It+7gmczT/KqssPvIVZpf+RMDthjDm6luwIFf+H0eUIVYnwnS4fC7SIll2ZWL0yn
	 2bTwM7mAswJaA==
Message-ID: <sashiko-outbox-276413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 14/36] bpf, preload, oomd: add generated
 lskel headers for reactive policy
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
In-Reply-To: <dd1106fb3be264f3bb2eb7201bb3ba6130c5c867.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <dd1106fb3be264f3bb2eb7201bb3ba6130c5c867.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:49:41 +0000
X-Rspamd-Queue-Id: 0CFE620004
X-Stat-Signature: knn65irbp5wzr3sdng8h65r1143gcyzx
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797551383-870602
X-HE-Meta: U2FsdGVkX1/efeXt+iazsBI0Or8fqDpJUnj00NhnLsOdpmAy9tGlHS82Oisz07g5rEFg833lwp2iNvhueThmdssBGNyCbF9S4pfZz+lf36/EQY2Exo0F01dqpod+SBhObd/D/t6rpGflSKrjPD7MMFMwe0sXQsdGXKIrHAFNOnDW86Dq2Yrokt3SFJ3s1Y+qNxWuAiLVekJRCaCWodN2FU0JBrcMpjFbkes2/ovvVVrdVp2qvedeN1rBJsYKAkjKhKByUO0Et6m/AcsoCXrSE+Zc77gx7HnJDWpAMgV39gN2QzOJIqFFv30etmAoyO9qpbmS3+V3IR2fkED2jeZ94Q1WUYG+fOvgxv6NxX5jqfEyGLVDNALDw6FrZIgHF/EcQNxn3xlWGZ1UYkC7h97T7AQv1YfjSkADZ7SdxdbO7dhfaxKhckcHWWnSOOjZV6HCgX5TGjEwccFwhRqr8Gr5ukHG9dwu1qyGYyQhmQ2FqKcEA0/V7HIn9YoR5AebjLQ3MAO2RfEHoGIOQ16qj2hdAzIqh7JJDqnZxxOTjW6LNXzTwhqPphPC40Vp4oyHjNi8RJ4d0fQiDcd/xU18Z+d37lTMMQolRhfGRIr+ra+vJP/cKeGAlqxiYfcKHNd36EUvmKbAS17cNpuYiS1cqnXzGnViG+qld4EsIdOMM8GeC94eamSjC5+6IX6v4u+FgHun6VZjFSpuJE6VL0IlQODoOHLWoUBlrd7kLN3YTjXP89MC0vJgsCgMLsoypolfy6uXqI0xZESDSI1VAuaoSgf43uD8X1me/dP0S1FalwMpfoeZ503kD7iHhYSUSh2tLt+PEbYz28Xb+623YMYuZRYIDRacGPWHExSlsALEveUVDgNvidHVSTi8ybjKSiux0+4vQxFvsjDm47CTH88DvyFOapVW3EzrBeSVTElwgH3zf6KGAaw5DCOlDb8l5FURknyUQRByQjeed3+3XoyaNb5
 aG+3TFpM
 7DLQHYzqMgUoy/OaXBahgMHHBC3MxwvEYkmGcz10/lKrMjojD+cOv6waZV+ZG6/wyK4TpqKWNpxMmc7H6JL8J05gDd2AX8u/+C9Lp+QRogftsngxgXV9zCYp4ABrBGv58n1UrdLjlXI9UejHzLNXYsOs92inb71q6brW0R10Q9GWy5H/ZxtX/eCoovy18RNAEYX3vDALzOGvf2caGjU5X/FUtZT3jNyPR0pWtToflIssnAuKt/y8qqY5GJw2u50ROd4UrE+3RYWbgm5blIUdCwjxhtGVwXAv+wPEX2joI0OIUf7t6TET1fXAaeA30yqksIK8V6rC2s/LPWNMzx7QMXZWU4+TA6Ll+mgSTqMFls3XpDX3GEhl+wV/NXVdCuv+Hc4gi/ij9tK+EJ/Ro6tb4Gq2kiH1uMTdGRh82Xu3c3CQMEpUb0ux10LsC0O/ffmwJAXQFzGMGzvOmkCM8X1CGX4jzPcteC36aAe5zcvwL9PxpQIqgP6CtfKpizTxRsSBm3M5Jn8Slpsh0nGf4dgsAUbA95OBncqVQ6A1lf8I5y4RzwSd6B3hYKV//o7sxJkXU1FBN/qo/7U8SMF+gCVQcYqdUqG27SFNXd1WVZudWpQYnR2vLHhVOZGOQjmmOOglm4Q8PzIs8MeITX8XaSL1ZxOouZScxlryuZbp56Wp55F7WGwNKhUmROz2HLtnTX9pQIS2DC764eGoAo6u6regkCW8kTVW8Bs1L+WtYNLEGo9lQCT+QFeR3pe+CkciZmH0YMqzjI3ns3JX/ya69aaSFb8fFuTTnomXB1qi2Mkwx2KOVkPZoo5DD0aEEasu+f7iO91huw1H553hv1M8DHAxgOVvGKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: oomd_reactive skips depth-31 cgroups enabling OOM evasion
--

commit 4ce23cc5b38f12616accb80126bd526f949b797e
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add generated lskel headers for reactive policy

This commit adds the precompiled big-endian and little-endian light skeleton
headers generated from oomd_reactive.bpf.c so kernels can embed the reactive
BPF OOM policy without clang or kernel sources on target machines.

> diff --git a/kernel/bpf/preload/oomd/oomd_reactive.lskel-big-endian.h b/k=
ernel/bpf/preload/oomd/oomd_reactive.lskel-big-endian.h
> new file mode 100644
> index 0000000000000..993ccfc364a6c
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_reactive.lskel-big-endian.h
> @@ -0,0 +1,2837 @@

[ ... ]

> +static inline int
> +oomd_reactive_bpf__load(struct oomd_reactive_bpf *skel)
> +{
> +	struct bpf_load_and_run_opts opts =3D {};
> +	int err;
> +	static const char opts_data[] __attribute__((__aligned__(8))) =3D "\

[Severity: High]
Can the bytecode embedded in both generated lskel headers allow cgroups at
depth 31 or deeper to evade OOM victim selection?

In oomd_select_victim_memcg(), reaching depth 31 (OOMD_MAX_DFS_DEPTH is 32)
sets is_depth_cap to true.  When memory.oom.group is not enabled on that
cgroup, child traversal is skipped and !is_depth_cap also excludes the
cgroup from terminal selection:

kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h:oomd_select_victim_memc=
g() {
	...
		is_oom_group =3D !(depth =3D=3D 0 && opts->skip_base) &&
			       BPF_CORE_READ(cur, oom_group);
		is_depth_cap =3D depth + 1 >=3D OOMD_MAX_DFS_DEPTH;

		/* If oom.group is not set and the depth cap not reached, traverse down a=
 level. */
		if (!is_oom_group && !is_depth_cap)
			oomd_select_best_child(cur, cur_prio, gen, st, opts,
					       stats, &best);
	...
		/* Terminal candidate (oom.group or leaf within depth cap): select if eli=
gible. */
		if ((is_oom_group ||
		     (!is_depth_cap && !best.has_child &&
		      !(depth =3D=3D 0 && opts->skip_base))) &&
		    cur_prio >=3D opts->min_priority) {
	...
}

The depth-31 cgroup is then marked visited and DFS backtracks.  Because
oomd_select_best_child() sets best->has_child =3D true before checking
visited_map, every ancestor up to depth 0 is also skipped, causing the
policy to kill unrelated sibling cgroups instead.

Since init_cgroup_housekeeping() initializes max_depth to INT_MAX by
default, an unprivileged user in a memory-delegated cgroup subtree can nest
cgroups to depth 31 to evade kills and repeatedly trigger OOM kills in other
users' or system cgroups.

Treating a depth-capped cgroup as a selectable subtree unit rather than
excluding it via !is_depth_cap, and regenerating both lskel headers, would
allow oomd_terminate_memcg() to terminate its descendants.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D14

