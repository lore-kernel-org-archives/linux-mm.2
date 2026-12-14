Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77E9A606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVlPkZpd
Received: by kanga.kvack.org (Postfix)
	id 2EE4F6B05B1; Mon, 14 Dec 2026 14:27:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C68C6B05B2; Mon, 14 Dec 2026 14:27:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 203176B05B3; Mon, 14 Dec 2026 14:27:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id F2E8A6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:27:16 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 84149A04F2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:27:16 +0000 (UTC)
X-FDA: 85543572072.23.81732EE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id B418A160009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:27:14 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AVlPkZpd;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797276434;
	b=g1EG3CRVACZeTrnjvElnX2WQxOCN2dMAZM4S4sMN/4J+W7+HSTJm09bziv3hniPkyRuOms
	IOFkP1EmiBELAfzzOh9zTnMYCxu6ifK8ZZRWIRkmQ7KWaqR0B9XEFN+OUibPZN7/yBhgut
	By8PgFtLz56nUYwtpsjDEtEzB0UrBMg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797276434;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S0GQcrjX4ieJVf+L0m+APjAP/Bjhz/suiekY2EvaZ8U=;
	b=RnxDlfDz5YhLrF3QY42MnWTC4q5HGMkUIqzs0RKldcoyJtMCdMos8LhScN0dSc/tcdFW8H
	lEEAu+afPeL50j9fSBnb2tugtc9dcL6Qx3h/dltUsVHce+cK9IkUGNybZug0Qc5R7eSuCD
	WLp5OuvhfyRRPVSo30wj0+yiS4vNSJs=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AVlPkZpd;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF07860626;
	Mon, 14 Dec 2026 19:27:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01DED1F01564;
	Mon, 14 Dec 2026 19:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276432;
	bh=S0GQcrjX4ieJVf+L0m+APjAP/Bjhz/suiekY2EvaZ8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AVlPkZpd1cPstpMWbMJT1mvA7kEvkDs9nWbqLrTkpxRGvSx3nZzD6ZWsYjJ8XnPB3
	 o6aHiHZlF8I65in1etM/oMmap+F+GpN9VpyKL6O8gVPLlV6CIN7gsOxms/lxkGFf72
	 GX5x3uXUY7lUNjVRXXhjzEi0CYDnIUIlhCWBO9ggETz0VHAGLVjijJ6bqr+cnQn1bb
	 DD/M6Vei+UjfR1huP7z/Tn7NC/y80DPikdnYwtiJ+88N2IVhK9MxWDCVGkxMrw4rly
	 +LRnYZBdzQukEVit5O9blSI4mena3EYrBNJf4VbEZobh8aFwA4DdghjuPEtEGDV2hV
	 tbBadLuObRR8A==
Message-ID: <sashiko-outbox-269358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, =?utf-8?b?SGFycnkgWW9vIChNZXRhKQ==?= <harry@kernel.org>, linux-mm@kvack.org, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Hui
 Zhu" <hui.zhu@linux.dev>, kernel-team@meta.com
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:27:11 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: B418A160009
X-Rspamd-Server: rspam03
X-Stat-Signature: i3e3mgipjx44zrfiycfjx3frra7zrfd8
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797276434-210979
X-HE-Meta: U2FsdGVkX1/mX/1zgfDtrCmojlqq/d+9JIxABl9oV1v0W48Q09IksT0o3+GxLnHlaubHIvjl9GzKi6u0oSV/Mub+7Zn/Q9xfMCapwfBNwfQPHg3XsEE+/I3vFx9Esl6iOWmBboQx19EsSYt5RE/BTvaKeP+Nr73J4L11KZAtV2INps5HchMlKSNlbqG391wJH5fNl5qKT3DRL8BayEWMEBL4aQ+EYYIbJNZv+gke8bATmc0P9oyN/KNIvU4scs0r+tt6Qe06aAbaeN3gaj10JpSAe/CS2lefkVCfDpIQxJuhtYuJQw6jzT6eiUvjMeMSt4uJRkea9LkpjMOxVh2SSQYae6jznaFyh+wg/Vr7zLjIH7dCsN5M2ftxe4HdYJMUaFOB8BsgooZ6CM4WA7wa5fsZaAwmM8nxnLRKb8w5zm70mHKin+UMGncMIfvEQDJhahS9RWwgsaJf0AyPqVsR6PRpTnCq8KOjTddvMMowp5l33RmLEPVOGnIV3kFQJRzGXY9lAMCJuqNrUojRqf6nDBdwOz/18CC01XrDPsFcUyKKocr5oKh5ewgcwxkR40h9lyNvQD10bAjw4TbkuU5im+yU92cSOiBTPmFfZlepXuGmhoVX3SPl0gdBt/I7ul+JPslGdi+4Tj2KiTWAfLojij2QGiSvaj+aITZyiSmZbRj+QBafU/Y99bb2irQWDM3A2E+9Cp/v5EqvadZtzCo+qXW0ePTHK1vkY8enR9pHRSM6fcA7oocVBbFAQ1cTocNwZEcoC7dfwVdeKdTjV0vMTiwRNRpDPmufoIn8MAWir5o0m0ziTigedOtFtigehz98Z6TKmFZLzPfho6t6sh/43aEK7vUNPHJiSBK0fZOezpSYdvEW8qb/xshFfi42xq0nGYsB1TA2FCkmnnuy5q/+y0ToxvYK59QAn9sbn6OsT7Rxg1wS6q54KjZZR88694tMAiWlLcdNbdzB/qhuIWQ
 CD3ZvkEM
 eRbJ6FIZtS/rbz8jbLqHyvIy9DTFid3qFVJ/QTq/ak8fS/y4zFrGUpILp1ofXT0xegkRgG0V7YlFNHiZeSYi7t800+RyCQHDsaYCJZF6f5IbxoMkEHNERwaylKmRVhaIyuwiusdTe7IDX3zzWHGIMNbb51pd5hYFnujGdTasRizTVNY2VlSCH86fRW4oWW/v/kxUWsazPmU1UByf5BHDXQ7Ho/gAE0uVW5OwaIu4F4ULRwa1pXwuWeSJug57/oLMnjtIkRYtlMqdnPCjzugpK12o8CZUL+m+b7O8l8Vd5x6bAisdzZTfOW18rcLO1mwtkfUw1W0x4UTn9feHnE5j4kXeC3rjJNQiReZ+oYEiH17LMRXgTGkQrPwQytwMItjX/QAjg5xBXaR1EgpMC4w1i4OBr4t3vrs1EkrYz2jgoqKU71yX0e9OFOr5Ujh6X0RquhvA+U6dwZVz7pPdpnzGH64d0ttFCZbfFhLjYDUhWL+yfti4KNTueWEz/ovUcn8F+IwspAcH6brNr69UAqSou5N8c7rXeanX99C1uNdha+6SBfUWbqnHGIupFZG/d5g7wF5XlMP+j0t1Q28lCfy43UC8mmSXCRUHnSLdIfz2mMXvj85YU/mOTH41/R2hCiXuB6L98ICBqk2Qh0uOqkPIXpLY8NrrWHiX5/objfyNbdKbFWHJTRVOhym3f+bHVcp3mXpqPmrhN1ccd9IRFKCulpbuLiPQy/V5PI+ZCwNmGD24pJho8spWlsWcS20utg/kMOxAxA0Tx13ERYxK1CvL+2eHNfkhYlo8DwJvw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] memcg: memcg_is_dying() uses bare data_race() instead of marking
  css->flags
--

commit 73f045abbe9fe1ca67948191c73986aeda8b6d6e
Author: Chris Down <chris@chrisdown.name>

memcg: mark the CSS_DYING read in memcg_is_dying() as a data race

This patch wraps the css_is_dying() call in memcg_is_dying() with
data_race() to silence KCSAN data-race reports when freeing memory
charged to an offlining memcg.

> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 968789451035d..e585069775521 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(void)
> =20
>  static inline bool memcg_is_dying(struct mem_cgroup *memcg)
>  {
> -	return memcg ? css_is_dying(&memcg->css) : false;
> +	/* lockless, callers must be able to cope with seeing CSS_DYING late */
> +	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
>  }

[Severity: Low]
Should css->flags be marked with READ_ONCE() and WRITE_ONCE() in cgroup
core instead of wrapping memcg_is_dying() in bare data_race()?

Bare data_race() only suppresses KCSAN without preventing compiler
optimizations, which is intended for diagnostics or heuristics.  Callers
like get_non_dying_memcg_start() and __lruvec_get_live() rely on
memcg_is_dying() under RCU for stat redirection and live lruvec lookup.

The underlying race comes from plain read-modify-write updates to
css->flags in offline_css() and kill_css_sync() racing with plain reads
in css_is_dying().  Wrapping only memcg_is_dying() leaves direct lockless
callers like __memcg_list_lru_alloc() and css_update_populated() unfixed.

Using READ_ONCE(css->flags) in css_is_dying() (and sibling predicates)
paired with WRITE_ONCE() on css->flags mutations in kernel/cgroup/cgroup.c
would properly mark the concurrent accesses for all callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/801e4a5faf956d31f85=
1f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name?part=3D1

