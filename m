Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E677B606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mn71U32U
Received: by kanga.kvack.org (Postfix)
	id 5D1456B06FE; Thu, 17 Dec 2026 18:48:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A99A6B06FF; Thu, 17 Dec 2026 18:48:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E5B46B0700; Thu, 17 Dec 2026 18:48:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 21D5D6B06FE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:48:53 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E8F0F12049F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:48:51 +0000 (UTC)
X-FDA: 85555117662.30.8B06B78
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1859D4000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:48:49 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mn71U32U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551330;
	b=rfDzZPZRpbS1Gk0OVIVGQ9PHMmr10Jc23MmiDQ2dU3EW0gZ9DIsrOQS+yVJDTBs0ojp3kI
	LQu0JyvoIOoOcqtbeUc8+5FxRa7OUXerk5YPbIdB/pypmIYZAF/HWhuftFxo3ubH8JU8xM
	6+4QBTxPYh4A996EEopWI12nqRTKAn0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551330;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e7Hp9Md01zSINigJovOqscp8coFK7sAXHcMPaMwlwWg=;
	b=2gI50ygmZ+0xzgZWTlsukpQdKB9jYV4oTkyBUd9SvW2eQvpLtB+Yhw5pzEjgZdGlycKpyM
	O7Zvr7QWLO4B0yH1fbJ5kML//FOqnCZaYhJjWRG9fb5hibIE5pCIsDczNUDitW4XmSnpV+
	e1EOnilY4kXWzo1qgMoxbrPu5SuyXwI=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mn71U32U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 31A3D419BE;
	Thu, 17 Dec 2026 23:48:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A1E1F000D9;
	Thu, 17 Dec 2026 23:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551329;
	bh=e7Hp9Md01zSINigJovOqscp8coFK7sAXHcMPaMwlwWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mn71U32UoF3dvZamxWCv7zeK//e+L9PI4LJQmkd3sFh3/fIHJU8LHyDNgLTdSRX1D
	 f1PCoGNxRgt12oztfGsawAH9ps8t9+8zd65dt0hHqgMccZ39j1nmVfP63KE9V2oLlV
	 UrGdyE82brecehbP3ECKLGMG4KhRsY082oaBJPWuBcxaaErrWsUivcG9B1+6WyzBG/
	 D5EOQOTABHXI3qNGlOXJWu6F0g83V+4J5KtTs8XyeoIEtdTJnc+ms3JVrU5I5xsUkb
	 PnSEdSCmd01LLqoMM+ix9gVNzMx6lpFWeA5BK7ynlhJwaYCBKcAlOo9cNIxqMDwpWN
	 yySvNN4JF+jIg==
Message-ID: <sashiko-outbox-276408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 13/36] bpf, preload, oomd: generalize oomd
 xattrs to OOM_SCORE_ADJ scale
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
In-Reply-To: <70e826f4e892c4a9fcd3707b3f8b3e76c14a42f1.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <70e826f4e892c4a9fcd3707b3f8b3e76c14a42f1.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:48:47 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 6sjwpwqo1sbbg89shxbtgfzmr4ndwsom
X-Rspamd-Queue-Id: 1859D4000A
X-HE-Tag: 1797551329-466392
X-HE-Meta: U2FsdGVkX1+/v0Dmy9su9hfLVvLDvbfWtQr+FQGaG/lY6mGVjf3CZgaQ6Eb5POXuDxH/VMy3ioXhmThXVmIBSe0UUnUWpwuOuHncKSEi5leUw1AU9zt3WYo56i6sTgb4E5dyQANWIsC7v6iu2SjUhI+eKr/E9QJeDGNwtr2KOqYrs2oIzV5FpEZYULv3Obn7swElL6cJ9klomhifnqOpu8IurCc7BsiOC31pFqZylymYT25tKSOyYYbSCqkPPwqwoOB5ssco+oLRCTgTZt0iSbzKc2scGXD8s5KNxKY5DcQJyJ9bZvVAig+vlM8EA4dxIxyJ27tn+N31plyluDhGmChwtwRJCsL9AbaRjeJ4a3AYzeERUnp2eVb2sMXIwIXgg99Qb74kPZHZhLkMxqVQNzLg3C4BLQ1HLJLJnfuzCSDvQmucHbmkF2/lxLH39Zbpz6yf8BYZv2d+7cN2POd8wkQIot1GygiHX7NpGpH4zJU8k1ZlStGol5KVtdpw8OOgTgyaGNOoHkleexIVJ6au248AJhrrlHD1grCS3lcXj0gEDhvycKS6s1poO1MHQBxt++Otu1sWYN2RemzMUFpnjldpfB1Mizp9VTiOw8tSsrQPHpD4qBP6tbb8r1F5yJUrqb0AQaa+RqNYEz8dZnXH6+XywnK/DEh1Hh9TAJibjmJ17nRXtWXNORJYpTbZoymyzCJ0/EXlOAHw1KLD2N6z9UxjRT7UVTQZ8DMStmOBc0VtVJO1EhnCiVE6quRy4bucbK96Um7V9rvrwCfev6D/79XVyo7qI209oQpHl3EUtrPGxzFSvtw/UuFmobyQA6s5NrKFr+kSxCQDBpY7fUnahGbDMaFz5bUQAClDd6oQiPgzGwOypHenh5BkAgyjrPeQ0oY1eyWvoZWAGGhPTHRX6k7ces1TwBDhbnmCvjQcI2ObckOWCEz39+gNrv1o5whfslvLmmbM4hwsmeoLwED
 xrZkXWZD
 ro8OTvN4vl0G9o07Yc/Wl2MyCE8JxQJPmdY+KFZEhJjRmZbhRwXQfAj4VUAZxG/bjli7wFH+YCCI2vPwtc1C8Y7hBZyeXBa7tH7qrnFUlYGb8P8lb2Tlopqo7pHtV2ke4WowWktuMpEa91B5x+61vGd+weT1iQO6OAqFiqLgEhTELs6tkwVMcKW1TXlT4yWAYJRu0m85m016W324jdIPeIOxCEwajhBp9u7bqEqhPXIOsa5hr4Sq6l3bdwOamK1fTf1Di44vtM7K9r+EZTZ3R1+GWvUwy2Zs3bC4+t7BfLLiWbI3pOJEwYx39UJYg/nQyP9b5j8T1RB1OeYgOYPPemEMZqImA0ogeAhnFog+Nl3kysJyuA/jkTjMnBYqMky4PI2sNEtfjPVwzPCQ/L0ZoDUTNmg4eqQHNyQetP4VfEjFB6wVDjoCxVQtWo95gxv9XlmtO07bgEqxOM5XLnQ9aGquSOCiJ2YIETof6PO8fpNJwcC5NupOxRfGkgdbktvlkwivCSM1xerpxFgG0ET+1/ydlppBNEKs3JiVRzAemSDMfhSpicDjmsP3G58eZzDxuDoGGugpGvFXR3e19mfhOKbvapcdUJSOsatzQgkzCdGkLvJZ1ZfdiJB7cn8/iYW65EEFbeZLhgu8W3gyuBcsukYtaoxl14bKtlsa9Sg5IAUitV4sT2fs7yE9mldtiswusPYPT1yI4jkRA4AkCBLY4eyJAVwmigOw6uuqlK0PUfka9vna8ih4bf9Cjn8nYILps8Wq0/yWziLYePpJhHvqrzGFYOkMZEMmIDqBpDSOPJHshgmNshoo88wNQmkuY62EamMe40DRR/0X6wfqw2DRrwB6sGTPrQXsAJwxtypvHA3L/xMBApsM7IYV4eqA5qYXh+jcAvBBWYFpw3tM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: oomd_select_victim_memcg() skips depth-capped delegated
  cgroups
--

commit 65941b27d20a240b48c736f5ed51e53e226b474e
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: generalize oomd xattrs to OOM_SCORE_ADJ scale

This commit maps root-owned cgroup OOM xattrs (user.oomd_omit,
user.oomd_avoid, and a new user.oomd_priority) onto the [-1000, 1000]
oom_score_adj scale and adds a min_priority filter to
oomd_select_victim_memcg().

> diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h b/kernel=
/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> index 9148f94e8e2d4..0fa14611a1e49 100644
> --- a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> +++ b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h

[ ... ]

> @@ -435,9 +438,10 @@ oomd_select_victim_memcg(struct mem_cgroup *base_mem=
cg,
>  		}
> =20
>  		/* Terminal candidate (oom.group or leaf within depth cap): select if =
eligible. */
> -		if (is_oom_group ||
> -		    (!is_depth_cap && !best.has_child &&
> -		     !(depth =3D=3D 0 && opts->skip_base))) {
> +		if ((is_oom_group ||
> +		     (!is_depth_cap && !best.has_child &&
> +		      !(depth =3D=3D 0 && opts->skip_base))) &&
> +		    cur_prio >=3D opts->min_priority) {

[Severity: High]
Does requiring !is_depth_cap here let an unprivileged user exempt a
delegated cgroup subtree from OOMd selection by nesting it to depth 31?

When depth reaches OOMD_MAX_DFS_DEPTH - 1, is_depth_cap becomes true and
oomd_select_best_child() is skipped.  With memory.oom.group at its default
of 0, this check also rejects cur as a terminal candidate, so DFS marks it
visited and backtracks out of the subtree even when cur is a leaf.

Because cgroup max_depth defaults to INT_MAX and memory.oom.group is
delegatable, an unprivileged user can evade root-only user.oomd_priority
enforcement and force OOMd to kill another user's cgroup or a
lower-priority service instead.

Dropping !is_depth_cap here would treat a depth-capped cgroup as a
terminal candidate, letting oomd_mem_cgroup_has_eligible_task() and
oomd_terminate_memcg() handle it and its descendants.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D13

