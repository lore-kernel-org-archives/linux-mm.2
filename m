Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 854AA606A33C
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNwPLswf
Received: by kanga.kvack.org (Postfix)
	id 583A26B0611; Thu, 17 Dec 2026 19:23:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 533766B0637; Thu, 17 Dec 2026 19:23:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 421FF6B0638; Thu, 17 Dec 2026 19:23:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 14C9F6B0611
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:23:54 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5D8241A0516
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:23:53 +0000 (UTC)
X-FDA: 85555205946.09.08F087C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id BD24F2000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:23:51 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lNwPLswf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553431;
	b=LVUYQBfINguSqDg+sHy416A6tR2688Bezu+gH7jANsJ7aEyQ/RBXlcm5TGTqrs6CQkL7Ps
	BQLbMKW0qeXSN1RCIJFaqa4YAIMwx8NzZTfvj6O/YRwSTKLgaUCw0qU63BdlpkeZrqJN+X
	MDf5Hf2Ib0eWF3O2QhbkwhA7nTP0TUs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553431;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yCaqCPH5nXZEkXNQZm0dApHJOqqtlfcN0Wv3IFv/KkU=;
	b=8V9DSDukUahBRmMTRX38wPWz2rCsx4QZ/f4mLFOFhhGldP54FvmKeYCHPC5YBOgeVyP+Uy
	05doOrw9/qYdftKCPFeFixu8k/X+HZVS4t1Q4+UceX5G5oR4JSW1zSINODdYFn+6b8q/WI
	lk3OrRj6Jn4jn7Hbi5XWKouCK6HDb0w=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lNwPLswf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB22A451A3;
	Fri, 18 Dec 2026 00:23:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88A671F000D9;
	Fri, 18 Dec 2026 00:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553430;
	bh=yCaqCPH5nXZEkXNQZm0dApHJOqqtlfcN0Wv3IFv/KkU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=lNwPLswfx+EKF0CcbJv/zLlg4xh0GQOcvuFbHru6O4qRABSrqgWBNBErMG3jpSDhK
	 8QGl2eF7mKCjYBILiheYF85bqMYlLI3U8Vg7cEha0DlCibCgI6w1Y1U5LrX5h2Vo5b
	 LfG+XibMEttBh6O9tWrUpE9qiMWMfCbpiuspt7eR2xwxdHWc2dWUK8GhiV9MWqzmF2
	 mZKs1m/T4pX/7u3s292eJV7RXh8egipzrhbu+R5PmweH8ldp4+Ulib5FeaY/BY6ng+
	 6sVHK/Sqz6nriBmdvbVEd4+R9y8EZoYxfLQRilnfrF8dorphP6m7mE3azoVjG2TBdr
	 LOnPbriAEnZhA==
Content-Type: multipart/mixed; boundary="===============0811330165338212748=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <3718e1467136a65e20ac3638bc9fdbf7bb222c1355a82268b8aba7ea3b5be293@mail.kernel.org>
In-Reply-To: <53726c8d67d68f49e0ce213a6dd90062da3f6039.1797549893.git.bgardon@google.com>
References: <53726c8d67d68f49e0ce213a6dd90062da3f6039.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 23/36] bpf, preload, oomd: add generated lskel headers for threshold policy
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:23:46 +0000 (UTC)
X-Stat-Signature: mf1wzrhgg34ngyrbihopwhscijsfryx8
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BD24F2000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797553431-179768
X-HE-Meta: U2FsdGVkX19+77yQkh01ECaB6XkqQ7YgV4BfaL8HGlQaste4CRR+fTv/9dTE0gT0Xcw6LH7GT1CboCxkqaU89Dlz+gFTokw4Jn6Ai78e5c19dit9QThPvE4ihoQ2Zg1Jccpms1d21TJrtsNNcOHVOGO/rQAJK8BLl4OHfzzvXb4eORZCbnzbp8BpsPwHojBN5KcHmlT8gS2nogYITf3hYz6JkKGv9kHSNJFAlE1plWFN7b5jQq4hitqEt4c+3hRrBU2A/kaFBE0ivDGiueFX8p9tjx8I1VDfOrvCMn14p6qvY5P5q+VyJVhQ5MR9srDPinCTa75gayIeRk28M/6DBsH4qPltZVGI+yTzd0K4nXYIg1jaSPPOarCov7xzejOQkoqGVfRxRGG+eSqQ7ExpabmFHNROrPmtjZ89rq/yZuwhbP2LS0j6b4RAhkD6zOQOOxVucw/uYLZULL05xOYyAQyENAta6wfa/m0Gpv49aciy0S+1xMqv6YBS3BfFnUjbRWSoMSdeFBoudOB+jrD5M8YfKHPbHZHHGsThg1kGpBhrDJHbYLYwvcphXJ+yct2UXiRLKmnXBQXY/Ngw2Zkm+g9FHXsK1Yc9JEehYqv3Q6O3gSDg3ykehkEW+WaxkdFhjSGRjHu1xeetnr6PSN1QxVFmuhQ0oNnIuXFO3uvqqwXYHFn6FcqWrGdEJK4QebPwfSW9wGHblOxDmssxKoxmnhqlnoDm9mP3MryyDgA+aqjkfm+VLSsww8HXNi+e5keP10azOFiWHL6MS2pTr2MuX9/zwYTBiM1UH39y0QFWtKF6WP/y1Xm9+49KBWQHUKDx4FACM4q+qQj5c82oHJOuj1BsV9N5IO/EW6wnRImGAt3zmIrBcjNa72yBaWbOGA6+FpEaHUCN21Oy5iMXXZJUjhHF28V4ljrDWnEZKITI7HYa2ZYNkttxHLB2svCCS0FliETnA8joqTD+caEeglo
 uDsDONJk
 ynl9gREI5+dTGxKxV0Yyvkg3wjoAkJx+ObU789V3qp40hjlXE/dnBCMWVfKXRL9RbeDrRb6FfFB4BENbaz9pSBqqeYcCuR86rMW8/12cNzyW5snmpDx9rn4q95ARcQpHuIXi+5i3XQR9RmZGQRZphznpIR6UCYrjDgJmkOhbl9Z3Tt6e0Ex+Yz0ZDH9EGYTa+Ttt0pNalv4jqcj5aWKJWzqR5JQp6Wlo1h6RVfj2k8kkussV7V5INresXDpIh4WbAf8E+PfTXpTgLKSpF2MfsdkFmqMR0FXXl6gfJTUW71xfg8VizC42FWlWmXWiF72wEL+sxjGmD6SvDQw1B/DVK9BAiITkNngZwTchFXIP6N8/YaqddJR4W9NQyG1BHeAYwDBNEKAMiiO7pTQGhmWDmcw9dQ7AEBIJELUGvFrOKdwIp2/Qh93xC01ap+IsgyA/DwSP0tAgPqxQo7Rt2lHh2R8CmS/RSbcr9WaYqOGblZokX/DM6yC11NpbmWPLW9TDqUTlJVLdGGxI1b/7WEuA9TZnIEtIJEx49NiapIuA0+LUl0xiHGSHsBDqSH5w36w1+hsCW9QaCbAcL1qW570MY5sfafqytJwTCcLbIVvZP89peWBKXHSgqk5VnYfcak2Kbxyzwll9nAVQpTnuffPL90eRYX3/HT8rWDKJk9rUpjNMMYlrDcFDrqJ2TzVNLd6alepAoQNDCnSqrk4H0SJvkEZ9feE0jAwVKo2DuE4NyxflykTb40xAb1oKViw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0811330165338212748==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add generated lskel headers for threshold policy

TL;DR:
- Typed weak ksyms vm_zone_stat/vm_node_stat may not resolve in the lskel, so
  the threshold policy may silently never declare OOM when base_cgid is 0
- Commit message wrongly says reactive headers gain new fields; only line info
  changed

> Add precompiled little-endian and big-endian light skeleton headers
> generated from kernel/bpf/preload/oomd/oomd_threshold.bpf.c via
> `bpftool gen skeleton -L`, and refresh the reactive light skeleton
> headers to include proactive_min_priority and skipped_min_priority.
>
> Signed-off-by: Ben Gardon <bgardon@google.com>

Is the description of the reactive refresh accurate?

The parent commits already contain both fields.  For example, the parent
reactive headers already have:

    struct bpf_map_desc proactive_min_priority;
    skel_closenz(skel->maps.proactive_min_priority.map_fd);

Decoding the opts_data and opts_insn blobs of the parent and HEAD reactive
headers (both endiannesses) shows opts_insn is byte-identical and the C
code outside the blob is unchanged.  Only 19 bytes of opts_data differ, and
they are all bpf_line_info line_col values for oomd_common.bpf.h, each
shifted by 11 lines.  For example, the line for:

    return cgrp ? BPF_CORE_READ(cgrp, kn, id) : 0;

moves from line 101 to line 112.  That matches the lines added to
oomd_common.bpf.h by "bpf, preload, oomd: add free memory threshold
policy" (enum page_size_enum, the bpf_out_of_memory() declaration and
oomd_page_size()).

So no new fields are added here.  Could the changelog say that the reactive
headers are regenerated to pick up the oomd_common.bpf.h line number shift
(BTF line_info only), or could the reactive refresh be folded into the
commit that changed oomd_common.bpf.h?

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.lskel-little-endian.h b/kernel/bpf/preload/oomd/oomd_threshold.lskel-little-endian.h
> new file mode 100644
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_threshold.lskel-little-endian.h

[ ... ]

> +	opts.ctx = (struct bpf_loader_ctx *)skel;
> +	opts.data_sz = sizeof(opts_data) - 1;
> +	opts.data = (void *)opts_data;
> +	opts.insns_sz = sizeof(opts_insn) - 1;
> +	opts.insns = (void *)opts_insn;
> +
> +	err = bpf_load_and_run(&opts);
> +	if (err < 0)
> +		return err;
> +	return 0;
> +}

Can the embedded loader resolve vm_zone_stat and vm_node_stat?  The source
declares them as typed weak ksyms:

    extern const char vm_zone_stat __ksym __weak;
    extern const char vm_node_stat __ksym __weak;

Because char has a non-zero BTF type id, libbpf treats these as typed
externs.  In the generated opts_insn there are 19 calls to
bpf_btf_find_by_name_kind(): 17 with BTF_KIND_FUNC and 2 with
BTF_KIND_VAR.  There are no calls to bpf_kallsyms_lookup_name().

vmlinux BTF is built with --btf_features=encode_force,var,... in
scripts/Makefile.btf, which encodes only per-CPU variables, and no
global_var feature is used.  vm_zone_stat and vm_node_stat are plain
globals:

    mm/vmstat.c:
    atomic_long_t vm_zone_stat[NR_VM_ZONE_STAT_ITEMS] __cacheline_aligned_in_smp;
    atomic_long_t vm_node_stat[NR_VM_NODE_STAT_ITEMS] __cacheline_aligned_in_smp;

So the BTF VAR lookup should return -ENOENT.  Since the externs are weak,
the load does not fail, and the ld_imm64 is zeroed.  Then
bpf_ksym_exists(&vm_zone_stat) and bpf_ksym_exists(&vm_node_stat) are
always false:

bpf_preload_oomd_threshold_init()
  oomd_threshold_bpf__load()
    loader prog: BTF VAR lookup fails, imm zeroed
  start() arms the timer
    timer_cb()
      base_free_bytes(NULL, ...)
        if (!bpf_ksym_exists(&vm_zone_stat))
                return -ENOENT;

timer_cb() and reclaim_wq_cb() treat that as err and only re-arm the
timer, so with base_cgid == 0 OOM_THRESHOLD_STAT_OOM_DECLARED never
increments and no error is reported.  host_clean_file_bytes() would always
return 0.

The series seems to expect kallsyms resolution, since
CONFIG_BPF_PRELOAD_OOMD_THRESHOLD depends on KALLSYMS_ALL and the
documentation says it "requires CONFIG_KALLSYMS_ALL=y" and uses host
NR_FREE_PAGES when base_cgid is 0.  Data symbols are resolved through
kallsyms only for typeless ksyms.

The selftests always set base_cgid to a cgroup with memory.max set, so they
would not catch this.  Should both externs be declared as const void
(typeless) in oomd_threshold.bpf.c, with both the little-endian and
big-endian headers regenerated?  The same applies to the big-endian header.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============0811330165338212748==--

