Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C017606A337
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glBi3FxX
Received: by kanga.kvack.org (Postfix)
	id 1087F6B05CB; Thu, 17 Dec 2026 02:44:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B8AB6B05CC; Thu, 17 Dec 2026 02:44:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F110E6B05CD; Thu, 17 Dec 2026 02:44:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8ADA56B05CB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:44:56 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1D13280226
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:44:51 +0000 (UTC)
X-FDA: 85552688382.23.5AC92A8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7B4C71A0014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:44:49 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=glBi3FxX;
	spf=pass (imf19.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493489;
	b=qm0Bh/jERsJ0u23xNljTdq5NRFL+PRSPetRXFahJqgzecvBgaL6Ui3CADizJzb61K6dF/5
	zMl1/e+utyG/Myz0dTb4212tVXa6thwnjMCkNscAvqOKB90rv2b7p7lfUeQApIhEwqKhtS
	2d6xe8Qg+ueF3QDKTcbClkr5hR9R7l4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493489;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s5jBSbSMHQYBiGQlLPxuYN9jrvsamYCfr/i2MR7Kv4o=;
	b=mvZSm7b0Q2mfcCL+j9zUD2TpSPYwuRrroF86Y1DX80fZRJlLiXJzEazv3ycBt4IWpiwtfm
	8KoSYc1XHKeePv52C9ahumcfV7supxD7KVQBnlk/xpDAShkJs7PfrojfNBa2+ZIjc1UgLL
	dI6XbQ5XRIS+3GvnVIMu5WnmY6FeiaA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=glBi3FxX;
	spf=pass (imf19.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B00C945795;
	Thu, 17 Dec 2026 07:44:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC9481F01564;
	Thu, 17 Dec 2026 07:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493488;
	bh=s5jBSbSMHQYBiGQlLPxuYN9jrvsamYCfr/i2MR7Kv4o=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=glBi3FxXIvBL8wn2oFCfIznMtcnLheHZoKMU39/LyVPyhXNIXuDNTwznG9pE8ytp9
	 mH/yrv7LzamG+IIGyrBr9SeY7xpujTuJyjBcn0+1ZuHKkoz4F+Iy9mvhBO7ICGoQoW
	 7mx+Y2kOYkB+OBmNlXRkS75gOkCPi0uzxfGbSt9zos+Gf3XO1rAiC8lQURqgJ0aYzj
	 VpQyu6u3GMaYFGYayVypaslKs/vVQmOZmwhS2kH74E/DZ1a6mJnpPcxyHVzfRDGFUX
	 9eBkYA6+iTcotRznyIykuZp/tiA0Saw87Gj2fh2EBAZSYMVqVlNEEROUtf1unjXEqZ
	 iNuyVnOjKnLHQ==
Content-Type: multipart/mixed; boundary="===============5431872283290858233=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <a9a7d4b1b6d405e5aa72549bbcc1dde77a789fe3a4464e7c404b4e426b612c85@mail.kernel.org>
In-Reply-To: <28581019cef03d93d234b5402031891c1738dee1.1797488932.git.zhuhui@kylinos.cn>
References: <28581019cef03d93d234b5402031891c1738dee1.1797488932.git.zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 5/6] memcg_ext: arbitrate low protection requests like memory.low
From: bot+bpf-ci@kernel.org
To: hui.zhu@linux.dev, ast@kernel.org, daniel@iogearbox.net,
	john.fastabend@gmail.com, andrii@kernel.org, martin.lau@linux.dev,
	eddyz87@gmail.com, memxor@gmail.com, song@kernel.org,
	yonghong.song@linux.dev, jolsa@kernel.org, hannes@cmpxchg.org,
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
	muchun.song@linux.dev, jp.kobryn@linux.dev,
	akpm@linux-foundation.org, shuah@kernel.org, davem@davemloft.net,
	kuba@kernel.org, hawk@kernel.org, sdf@fomichev.me,
	kpsingh@kernel.org, chen.dylane@linux.dev, yatsenko@meta.com,
	leon.hwang@linux.dev, a.s.protopopov@gmail.com, ameryhung@gmail.com,
	tklauser@distanz.ch, eyal.birger@gmail.com, rongtao@cestc.cn,
	haoluo@google.com, peterz@infradead.org, ojeda@kernel.org,
	nathan@kernel.org, kees@kernel.org, tj@kernel.org,
	jeffxu@chromium.org, mkoutny@suse.com, kernel@jfarr.cc,
	brauner@kernel.org, rdunlap@infradead.org, brgerst@gmail.com,
	masahiroy@kernel.org, willemb@google.com, kerneljasonxing@gmail.com,
	paul.chaignon@gmail.com, lance.yang@linux.dev,
	jiayuan.chen@linux.dev, emil@etsalap.kvack.org, atis.com@kvack.org,
	ihor.solodrai@linux.dev, baohua@kernel.org, geliang@kernel.org,
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
	cgroups@vger.kernel.org, linux-mm@kvack.org, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: zhuhui@kylinos.cn,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 07:44:42 +0000 (UTC)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7B4C71A0014
X-Rspam-User:
X-Stat-Signature: brto8t1rxryb7pgp7fyda3qijjmgcxem
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797493489-360665
X-HE-Meta: U2FsdGVkX19cGndTGj+uKO3iuC1ASFD/wrX2GwzDvtsWJzj0oFD/ib56Uv/afC99f3U8mHqUMvXqkQ4L4m4DMrHTir0VzanxynPjwsgesDlT/33hakf+i9QLuNLgJ+O/OKPSfLBxchI4PE7OPcae8caoBzX8oZP/t1slOe/qiL2x134dkpglddeKy79QCcJWETaUkUb0YGC1Qv42jIU5DG1sJ2c9qIHcnXj8x+9HcrYN3gyctgz4SzdaxV3PbLYQOMvNI8P4YrWdC4TxfVYfu5RGIwpV+pYgmtsXdGgPBAYaha4GH2ZzqygROMKielQh9c+5v65pRqwB2ui5ZHeXYbZRbcj6vsSQSOBKoeqjmuZz3Fqgm+39R6qcn63sPqGVTR8rxS6KB9a9Bto+Ygdfp9P9ayjaWPnprld5+V8h2fbw5ZbxUrBDXN8psp8jLA6InHCGBUy1YkeIUOjYuQROrRLmRyXS5AS8srUCo7U9gIaXdXu2Zic/6TwWEBSF/4FvzCpWt2dVKn+e1NU7IV/JMwT7R7tRGpVPRWrvVzdqo04Hv7R0BoQh2mttGHCUf1X6hcBbLcKNG1wVB9Q/Pb6lW6UUJM4hWBz+nKfLHfryrGr75/jh4iTKjo6gz95PEczFH0pGPVIVD+hotR2AKIXrrfcRsvnLUKnDyR11hl4pZAKRPZcZGiDOxaeoUPm5kbHhCcfDht4t10axONfGVk/96cIYXXiT9yNIAGaB1FONs3aONJ4lzblr1m01hif5xQJ6GOc4hv93U8N7TLvQCOtHy2MUwznpAl8lnrMQE1njVpANdgRNd6cTr9ZXpgc0acUJOQFUgFEHfj7oP+ackS20tdH/rC6K2RAHnn39e32KTZcOU8WPR6fYFNa0hdt7eR+DK3ZjoFSnhouWea0QMgyDvdGgCQc1EFRlL+AEw4CtuAX8EqiHT9kyU9RIV8CbREIwo5/9E2IjGxAwMheInFo
 /OnKbmFA
 VhW0Q2PbgzTLuUmTVEbRNzG3ChqCIqqBS081GQrtXkxon4BB4qIaM6VDnoJ2PTzVw9tk8D3XEjgeUSh66Szd2nZ6v4o9k0fKvvIPWnGMNJTEyCz7601y7XPp7bbNlyLX2PNpo9ohdqT9Paq/Jle7MlkZ0Dx7nDj08gdFsj1zRCZRZcJp3UHtztGjOUqRaAlhAXUuAQiQX+gHlWeQl3zloQjrDVfoQDF9Cxksmy6m5wZ3mmu81ISq5JlkbQ7cjmEV/gs5U2qeT/3iibceqGtOPdVIOUBEzJ+PgOnqprMMq/wB6NG4oRPHoWDWKIyllU7f+W+QcBjmsQGao5nz16OCI59LRQaZjq0hbadiNdittnrgxCpQBl2Lgx/RyrfRUv26T4j1QHsZKpzGs8TOYcl8mxmoozMinii6+z3eqncPjdZn8KAQdMh5SBn6WeJG52TYa6pS0UzFnGTxI5/2xGXkRUR7YGfvnu0qSLSDf5s3FtCI3ighYlLioRcPlr86LcIKx0zsZ3iZAmfBFY5a8pNeB7zJkjMIli6PCDttjdwF6dG/0SxqM1Ne2g+Lamo6GIE1wFYn41Ccf/A6SXOv4dP0zYj+188rdYwC5tI6bLfopw34/Zmzo7PYaFgo2HI5kSqXybncN67BKH3VrNC8ELhqCyE/4bHDg50TMo97/Erh4Etkdue61LT+c58Sku6n0fVIyoCph/WCngYE1hHmi6V2+Ke8Jpbgu2hi2ASY1owDeE+whym4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5431872283290858233==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> memcg_ext: arbitrate low protection requests like memory.low

TL;DR:
- Possible link failure with CONFIG_BPF_SYSCALL=n at earlier commit
  41e36b220199 (missing bpf_memcg_high_policy stub)
- Question: BPF low_request may keep protecting memcgs after css reset/offline

> diff --git a/include/linux/bpf_memcontrol.h b/include/linux/bpf_memcontrol.h
> --- a/include/linux/bpf_memcontrol.h
> +++ b/include/linux/bpf_memcontrol.h

[ ... ]

> +#else /* CONFIG_BPF_SYSCALL */
> +
> +/* mm/bpf_memcontrol.c is only built with struct_ops support. */
> +static inline u32 bpf_memcg_high_policy(struct mem_cgroup *memcg,
> +					struct mem_cgroup *over_limit,
> +					gfp_t gfp_mask)
> +{
> +	return BPF_MEMCG_HIGH_NO_OPINION;
> +}
> +
> +static inline unsigned long bpf_memcg_low_request(struct mem_cgroup *memcg,
> +						  struct mem_cgroup *target,
> +						  unsigned long usage)
> +{
> +	return 0;
> +}
> +
> +#endif /* CONFIG_BPF_SYSCALL */

This isn't a bug in the final tree, but the bpf_memcg_high_policy() stub
looks like a build fix for the earlier commit 41e36b220199 ("memcg_ext:
allow BPF to defer memory.high enforcement"), and it isn't mentioned here.

At 41e36b220199, bpf_memcg_high_policy() is declared unconditionally with no
stub, and mm/memcontrol.c calls it from bpf_memcg_high_defer() <-
try_charge_memcg().  mm/Makefile builds bpf_memcontrol.o only under
CONFIG_BPF_SYSCALL, and CONFIG_MEMCG does not depend on it.

Does CONFIG_MEMCG=y with CONFIG_BPF_SYSCALL=n fail to link at 41e36b220199
with an undefined reference to bpf_memcg_high_policy?

Could the bpf_memcg_high_policy() stub and the IS_ENABLED(CONFIG_BPF_SYSCALL)
wrapper move into 41e36b220199, leaving only the bpf_memcg_low_request()
stub here?

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -4592,6 +4593,7 @@ static void mem_cgroup_css_reset(struct cgroup_subsys_state *css)
>  #endif
>  	page_counter_set_min(&memcg->memory, 0);
>  	page_counter_set_low(&memcg->memory, 0);
> +	page_counter_set_low_req(&memcg->memory, 0);
>  	page_counter_set_high(&memcg->memory, PAGE_COUNTER_MAX);
>  	page_counter_set_high(&memcg->swap, PAGE_COUNTER_MAX);
>  	memcg_wb_domain_size_changed(memcg);

mem_cgroup_css_reset() runs when the memory controller is disabled for a
subtree but the css stays alive because another controller depends on it.
The memcg is then still charged and still visited by mem_cgroup_iter().

Its cgroup is not dying, so in bpf_memcg_walk_begin() cgroup_on_dfl() is
true and cgroup_bpf_tryget_live() succeeds.  A CGROUP_MEMCG_OPS policy in
the effective array (attached at the cgroup or an ancestor) runs again on
the next pass:

mem_cgroup_calculate_protection()
    page_counter_set_low_req(&memcg->memory, req);

So the reset of low_req here only lasts until the next reclaim visit, while
memory.low/min/high/max stay reset.  After css_reset() clears low_req, the
next reclaim pass re-runs the policy on the still-live hidden memcg and
writes the request back.  Is it intended that a policy keeps protecting a
memcg whose controller has been disabled?

The same applies to the reset added in mem_cgroup_css_offline() when the
css is killed by a subtree_control change while the cgroup stays alive.  If
the intent is for reset and offline to drop the request, should the request
path skip memcgs that are offline or hidden, for example by checking
mem_cgroup_online() before running the walk?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49999737771
--===============5431872283290858233==--

