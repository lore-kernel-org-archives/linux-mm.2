Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12F2E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmH7XHiy
Received: by kanga.kvack.org (Postfix)
	id 20F0B6B0716; Thu, 17 Dec 2026 18:55:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BFA66B0717; Thu, 17 Dec 2026 18:55:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B21D6B0718; Thu, 17 Dec 2026 18:55:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DE3ED6B0716
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:55:39 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 731B3C0510
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:55:39 +0000 (UTC)
X-FDA: 85555134798.27.02FE0D9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id C8FA140009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:55:37 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lmH7XHiy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551737;
	b=8Q8/XM6m3Se1oqKBBXENu2OybOXmTTBLgsVTw/pzs/dDqg2AdVeIjFSAzKNh0AZr+E7uWA
	B2C4O51D0L1dHriITEdrFyjTdVwJg/AA0OxvNu2rpZjsCwILlchfvqdmBtOIZ7bcbawvGS
	DCBh+dbBYQYSZiAr2tKru0nX6AMlGG4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551737;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AwCJUKtdgfWmeG6YBLtC/Wna/nwZJICZBCnLV6E2ojc=;
	b=3wjQge97/BA0JuTJH+nCYXV4G0fGynnB5BjOb3AR48YWDpGOZAkRHkjIafy079bM2R/US3
	LNzwsNEcwyUk6inDQVLkaDHJ+9mWgSmRKqVWZDUJX+oYNKmG0HNDSlHwVNbsU7MShnb/Yx
	2cYXsFywXGPBRLc4lGQy6tEHTi96a/s=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lmH7XHiy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BD586141E;
	Thu, 17 Dec 2026 23:55:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8D71F000D9;
	Thu, 17 Dec 2026 23:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551737;
	bh=AwCJUKtdgfWmeG6YBLtC/Wna/nwZJICZBCnLV6E2ojc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lmH7XHiyW3wrKG1perVrIsUtKbgWNRpmRnge4cLtXFAvPyf7ufyuZdEZHJQ6KWtZ1
	 xQMShhja88EiXRaVfyaUheHspoxi4gysRq6aZ2MMsut5wKyLb+otC8u3b3RdysJY90
	 hC2qTcdn7/TYAHWsiFL1bFLREEbsJ+yGim/qByBWPHWpfoK1xj56hHkgVz+aJJE8jy
	 /9HwTEEm6kCLvR9Jvs1QaqsQhC7ktgW8cmt1lCamYslBRTBo68XNsNfEKIsFXWLvDQ
	 02Zmrx8gYhBc1DVR2TI7iJ9xno+EfvfySK+FZ2cuPSRxLJFTiY+qRHp7oVeK3I0rXe
	 KRFrkaCiFSniQ==
Message-ID: <sashiko-outbox-276428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 24/36] bpf, preload, oomd: add
 bpf_preload_oomd_threshold boot loader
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
In-Reply-To: <ff921386d44c608a64a16ea0aa6f528ba02cd4e5.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <ff921386d44c608a64a16ea0aa6f528ba02cd4e5.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:55:35 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: u1crgwtc8yf58wittdq65da7eqjh5a5r
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C8FA140009
X-HE-Tag: 1797551737-416107
X-HE-Meta: U2FsdGVkX1+IB/oNM68hw7l2bfgQuv834ilFJ74MC4gckJ2W0a+XceRksjvuvbY5d3Szh076vb4Asz7JAZGHRNr4C7Shdv+jjwwMjTBI5vMQnBoKEVZ60aHP1Ghd68tVfTY/osSBt6Bh+K6fCfR8LWBKMo/VhHAWvnqz4rJeT4LNjq60+Vji44DKLr8fSzkwwE0JTGY4Y0jfMF1vus8j0TXykHSmGWafv3VHwikMJ06BKDdqLEmCOvg588ygSUa1IdXcwx2fo07n4U8Jt2LzCeInVblBPSQriQ6wwxlDks94HOwi69V5l8bHZ6uk7ziiDeuXpbVBWMloCdp0RQ9MAzbGPhRImjmMjaUMI4sH5ElRhwDKAPifo+tlzYRHA9za2UnDYE00AUbn8txhSLLb5bV1TLQXrCrmMCofBi0wJSTsrGkvplCMYuxjJydCfe5eL0cKzqIllT1BsTWM8Uh/kICpF7Np2aVtGmK/9sKbqxYy4AoFLtxSEZPV5sI81fnt1rDmzv24P/ZtkHKN/nWTUUv/QuPVVrJMBQ7VCYOoJSe6S5NKuOWAgqN+YqLCN5P3CboVn6GNyUsG+1ga4XrdgDQTmCLcvIzff/EOfpJI5QDSRyJxKnN9PW5mO/6SWzLMeZjkvgEhavMIgwKf0Ab6mPMCaZ6h2N467qOiiZGVfjJlc5yRo30FAKcvlSm0b8G6ci12x0sfQ5t7vrDLs6mvgbJRJZQM5zY906SV9QeERmz09vKOcx882z/KvUFUVuFDJclhTNy8wSjjglKExvol2zm3lmF/o9x8rhEHNoFC0jxDnAjpC/Y7dEwvM9vH6JeEnlmJMKwtPEbJtTiYYslMcVeRiaMiGXTC1U1W/t8qJYQIobtF7E0N1LjEaOrqhVUcysOYF0gqmmcTWY4QWiZPVztUyDw93LzwFCZ5xNlgXurbvKKQXvhH+7yihmcr+aD2DECd5YO311u3MGQjaPh
 wSwugL1h
 VtGRGBBRUnwPvU6Tvu775Oyj3jTjRuYqyM2EnfVy7ZtD6gujskNeRxp/aRgztgpjoyoKPfHhusDMWnIW+9CnnKXuy3ogC9RCJSmO2YMjMYHfQDwD5kocPICW+S/izmvWXMzMMLNHTG2AMEjCZ7j34YpOcrt/FTs68G9JAhpuKlVicipMjVlaZgkC3ybreLyLvkCYhX+8m9HNjxSKMCR841OVEX6Hyx4vtZgZU69+R9HC4lFfvzQFyidHyIcaikuVCuhHo0ix0fWNajdbYOOA5tkE8F9sL24eTO9mMQCt2ihwufCbTlr+UrB9Eu5gV5WMFol22udCLxURII7mwi957HreMr3zDteAbSAvJ22ZYxzaYxhNcO08IaC6z6vvzn8o00XPi5TAxnfxyQILgONRZN9zgs1UfuOuwsQ9W+RMU/r08oks0Pom/JtY+ezBSPRBAlywpauCVnA/srKENQtX7Ftz/APcI3DmPYxYOPIdTjS+HhfV9bCdjdteuu1TA+JOWtXAn7/sTEa63LmnMPiUcPDIKjwtZoLAxvlguXIWTY0OAs0ZE8nBMsaHAl03ZydNWg73QIoq/MfmAspnMO0vOhfYcSWEguW5cfJFJNdMoyDSBDTG56Qv6m5gDWSgyjElIy9C6fAidEY0Juu9GIUGIb0X8eNrGvN7e2WVwMhKtzvkHp2T38M8AunIekfaFeIoNipPAlw2dk0tkuKntTl+DyAtzoeHpK5qmX1PP2uaqjEmloIdjjOh1IUtLBOkWcBMJ1VfhItgh5ihFaiHDDBfOz6euFR1sqV2I6NTOMYGds2BP3fehE0xWC/9vJ/noP3ncHxxVPaG9/2Qy6OoLu2bFhvs0s9fQ2NVsAohFpBISW28lcMpVFL021wMerQ/b7L6TU2d93PtZcvLGrmU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: bpf_preload_oomd_threshold_init() arms 1 Hz hrtimer when
  unconfigured
- [Low] selftests/bpf: test_builtin_oomd_threshold() resets live OOMd
  maps on cleanup
--

commit 8b1580b832b000b407d3f42b9ba9e2a120647eff
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add bpf_preload_oomd_threshold boot loader

This patch adds CONFIG_BPF_PRELOAD_OOMD_THRESHOLD to load and start the BPF
OOMd free memory threshold trigger at boot and expose its config and stats
maps in bpffs, along with oomd_reactive's proactive_min_priority and
decisions maps.  It also adds a builtin_oomd_threshold selftest.

> diff --git a/kernel/bpf/preload/bpf_preload_oomd_threshold.c b/kernel/bpf=
/preload/bpf_preload_oomd_threshold.c
> new file mode 100644
> index 0000000000000..1719e6380b7e1
> --- /dev/null
> +++ b/kernel/bpf/preload/bpf_preload_oomd_threshold.c

[ ... ]

> +	start_prog =3D bpf_prog_get_type(skel->progs.start.prog_fd,
> +				       BPF_PROG_TYPE_SYSCALL);
> +	if (IS_ERR(start_prog)) {
> +		err =3D PTR_ERR(start_prog);
> +		start_prog =3D NULL;
> +		goto out_close;
> +	}
> +	err =3D oomd_preload_run_syscall_prog(start_prog);
> +	bpf_prog_put(start_prog);
> +	if (err)
> +		goto out_close;
> +
> +	bpf_preload_maps_register(&threshold_preload_ops);
> +
> +out_close:
> +	/*
> +	 * Close all temporary fds explicitly because fd 0 may be allocated
> +	 * early during init and skel_closenz() skips 0 (see bpf_preload_kern.c=
).
> +	 */
> +	oomd_preload_close_and_clear_fd(&skel->progs.start.prog_fd);
> +	oomd_preload_close_and_clear_fd(&skel->progs.stop.prog_fd);

[Severity: Medium]
Should bpf_preload_oomd_threshold_init() arm the 1 Hz bpf_timer at boot whi=
le
free_mem_target is still 0?

With enabled defaulting to true, oomd_preload_run_syscall_prog(start_prog)
starts a non-deferrable CLOCK_MONOTONIC hrtimer every second even though
free_mem_target is 0.  In timer_cb(), bpf_timer_start() self-rearms from
softirq context, where hrtimer_keep_base() sees timer->base->running =3D=3D=
 timer
and keeps the wakeup pinned to the boot CPU base, preventing indefinite
NO_HZ_IDLE sleep on idle systems.

Closing skel->progs.stop.prog_fd also leaves no way to stop the timer at
runtime.  The later commit "bpf, preload, oomd: support runtime disable via
enabled parameter" adds one-way teardown via sysfs, but still starts the 1 =
Hz
timer at boot and tears down the bpffs maps when disabled.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c=
 b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> index b2f8e3457d1e4..4dc3989857fed 100644
> --- a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c

[ ... ]

> +	if (!ASSERT_OK(bpf_map_lookup_elem_flags(cfg_fd, &key, &def_cfg,
> +						 BPF_F_LOCK),
> +		       "read_default_config") ||
> +	    !ASSERT_EQ(def_cfg.free_mem_target, 0, "default_target_zero") ||
> +	    !ASSERT_EQ(def_cfg.base_cgid, 0, "default_base_zero"))
> +		goto out;

[ ... ]

> +out:
> +	if (cfg_fd >=3D 0) {
> +		set_threshold_config(cfg_fd, 0, 0);
> +		close(cfg_fd);
> +	}
> +	if (min_prio_fd >=3D 0) {
> +		set_proactive_min_priority(min_prio_fd, 0);
> +		close(min_prio_fd);
> +	}

[Severity: Low]
Can the cleanup path clobber live oomd_threshold_config and
oomd_proactive_min_priority values on the host?

If the host already has a non-zero threshold configured and the
default_target_zero check jumps to out:, cleanup unconditionally zeroes both
maps even though the test never modified them.  Even on the normal path,
oomd_proactive_min_priority is reset to 0 without saving and restoring its
previous value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D24

