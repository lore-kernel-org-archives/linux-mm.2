Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBED8606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 21:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kqqbl0EL
Received: by kanga.kvack.org (Postfix)
	id AF1676B05B0; Tue, 29 Dec 2026 16:52:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC9376B05B1; Tue, 29 Dec 2026 16:52:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E0C36B05B2; Tue, 29 Dec 2026 16:52:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5C1176B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:52:45 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0AD8C1C44AF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:52:43 +0000 (UTC)
X-FDA: 85598370606.11.6B83C31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 5827DA0008
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:52:41 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kqqbl0EL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798581161;
	b=7/tGx2m0/IS6UI0y28+n1lULDFhEZzVv7lXoZ4MyUkjpak8kNvFefSmn9N1LZmUk8oEUQI
	h2uJVa/uvn7ERVk/PDlBBMiZvNeup8qid08ChsRk9rrFzIzZ2+x5SyYLfJ6rLlHYIQVJkR
	KWruY/bRjm60XLZ4Kuv5qHJFevuRu8M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798581161;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R6KH09dQ2FsGWU2fDqLNYBw+GyB3RWd0hnX7J+GgSRo=;
	b=RVxkcgLkxTWye3v+htg69pCfu6Cm3ASjPBTrBFMgo5dZRqxAIelosqtoPJF8xv6xKSyAnc
	WsQrKrKqAh8FjXJPpfir+LMx07T5eDyUareyqnGztxUdlOHQVszdGA+T7N/k0+UTSeBqrT
	SaHcoMNGIyFWSK5VQqgEYAj+q8RPL7o=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kqqbl0EL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ADCAE407BB;
	Tue, 29 Dec 2026 21:52:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7931F000D9;
	Tue, 29 Dec 2026 21:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798581160;
	bh=R6KH09dQ2FsGWU2fDqLNYBw+GyB3RWd0hnX7J+GgSRo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kqqbl0ELLA7/dHuLRix0GVbkhQd7K4JBlOVsGjyf+OcTwygCgKqh1gLrZkC+N5dAB
	 TmbFPBFlJLjC0COkwpFO0/N/p+ez8S11dqaMJIXbZsd0tXSFBqNu41aOlDMWt7bsh3
	 u5nntOaVY06NmgW+AHwDEt+Z/7sVp2mg3BzSu2FHvnuOpPdzj9EnaK5sceUlQW2ovK
	 2l12MCio+MMiS4Ej5fUy6r6Kdqv1rmzYYLQooFaU1LjuSKP79QnRMkXXPGDYgoHAbw
	 jHVnEel6OYyvNgWcaJIq8wcI3pBKuPHd/PH71c2XDt2Hs01pXuqAPGDUaPhyPU4tb5
	 /AxRGZjF5sPdw==
Message-ID: <sashiko-outbox-292116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] cgroup: queue css release work from irq_work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohamed Bekheira" <moha.bekh.pro@gmail.com>, "Tejun Heo" <tj@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Roman
 Gushchin" <roman.gushchin@linux.dev>
Cc: "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Muchun Song" <muchun.song@linux.dev>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Alexei
 Starovoitov" <ast@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, sched-ext@lists.linux.dev
In-Reply-To: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
 <20261229214205.389094-1-moha.bekh.pro@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 21:52:39 +0000
X-Stat-Signature: iggt4rgsdaqen1kwydbcikzjt6eqezgy
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5827DA0008
X-Rspamd-Server: rspam07
X-HE-Tag: 1798581161-7153
X-HE-Meta: U2FsdGVkX191Jhi9tYBxv0MySX4mu1/ZBwwv9XQegAIH9CHrXFy6f9UcEtd9T+GoOW18Gzx1b61v/Zgzlc1kNv/gpWr6yOHFaikbyPan9I0y3VYBFB0CZJIHefFq22GGKDeHU4Bc/sy0FjrZdlZtEwXsMceaVPkj1KU5O1XO1i+5wI6hXyl75nY71NzHk7/VmfJujNJ2zXvBuIU09a2Q8o3k4RrOCL+QIvumkCQnVEAgB+CpWAX7YIno9wc+ntWHCvziv5iFJrAQCgucd+HYFMGEiLbrP88mdF4e1C8oSMfAiNXcc/VfMjN/NLNdlIVXXoHlHW8a3g3L5Y2hRHBDm74pSiitCk/BjWNUWNozFkjRJ35QNSbZD/My+5MM/D/Jg5N67h3fTe/YqwrysiIe2W7Vykvvqs5NICgI9MGjlSWJHiWRDKAneP3VkUg0mnagLbHcG3eMlKUMEN6tlvwBTq40d5XIPYeeRtnDU4bSuDTu8g3xXUod+ByBwa1Mqj/mjGSoKO2fDW5ggchSv03wN+vb8TgqCo/aSBSRlnchnC+A1tjvcFvggysxGXzsGL1lrPSJ0A+/QqEoQZmo7smuJvSwkRel/sMRCRHVfZQ7ZsTPmhd3bvtqhipSSZmb7AjPqp077smpSO8txtKkrTs0FnyZBkp2IxAUjfSqDlYUA2UJ/8zzH+AABWnb4rHpiynVqxq6n9vNbQs3w3keC3+tp+GaUkRKKf6VKZR4GtavYr71GTtQI8d6PwAvMHbIXg2Esh+Xf+XVAMoG3AD8AYy4E3EpD22xFnmP6nowoNY1afBfXhK0WpBC9Zj8IwydeiNzaW2MJhKMQQa+kbhs+uVE7TG4RaJcb7PZKh9Drcka1kjz833vOSAbz4XZgpVulZEfrr+o/uGyDToPkyRHHvGmS+FsMvfPlxHwxU2ezvEiLy+sr8jAhu0LgQAcZTsPAOsj33KfdRi7DBoYsufiVYi
 /icHiNF/
 AsyIGUkJDg2bhwTwqtilyCZ1K3vpE7QqSA9/eHLGT0HnNgvIAUoOZGikL+0H1IalRxRhhAmNJGCxnbAKbJGW4kz97Mi2L/+yjDtvAR+VQvMOXBZUqSy0k4AX5WPZHJMTksWQZGS1Gfhw4y5dLzhqVmIdsCy49M35pEd3CZCTyn7FcJ4HNelS9zU8XiAewfMHuZnwwQHOLKdRaOyGKI9QMEiCIG+hwINuQwGdC87wEv/QgyKGBqnjv+s7yBsVLO8zB8BcXIEuUAY/txIlzmETzaPzK6wp500JpTkM1SBdzZRdOYu6PepxwUmEvnIpn3q5jidqaiPcPEwMEqbnxs1iWzZUCpPKoAMYcR9EqKtaL0Mx646Jh88n3oOMfI7UpuqL10tNB1p6bRE5KPnl5peUvpIx6e1AR8I9z5fJxQZapnrNbRG8wyZdZCTdDZ+MJHbfMEUbqAjlsWXDPKqepSXPEU32FIc1NO9aQTLb2jl+5Wce2tcw25+05dX1dOnKqLDJST5syu4uVuehHfpLLfi7sGl9Hv0cx8HJO61M5TYXEzm8BH8+3zAmZ3m757GH3qo/8px4XhQUcQW7ytj5K4CaJe8wi8kEKl7AarCvxa9FpHu6CdDIuzKoP6xlppE0G5sO/RgTMeCZ8DX6IDKIuqviATmPhDAibbJSEavxx5/HKx5m23hOnRDbVfnWLZx7Uu5CJmr72vLVh+b8Oz55ENIHXAGx8tralXJuGCM6aTqyTgtZL3L4yF0rSEHBU63OUau9L/ZkifR/9Wex6dX8xjcHjPsv1GQaTcMn6gcwnJrPQUPD8M7Ne0UC4oc7LnDCDXiNOfh/SCsmE54dOxXc665J2r6P7ltfTXrApo65eC2LvP+UlNrOZUKHtt5GnMmYv/Uh/dPOQUcfa/PPKJgA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cgroup: standalone release_node shifts css->parent and
  doubles slab size
--

commit 05c47c2c8ac80d416a4d11b11994b71077671336
Author: Mohamed Bekheira <moha.bekh.pro@gmail.com>

cgroup: queue css release work from irq_work

This commit defers queueing css->destroy_work from css_release() to an
irq_work handler using a lockless list, avoiding workqueue pool lock
acquisition and task wakeups from contexts that cannot wake a worker.

> diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
> index 01b7b6ae1a07e..a26aa89d88bfa 100644
> --- a/include/linux/cgroup-defs.h
> +++ b/include/linux/cgroup-defs.h
> @@ -239,6 +239,7 @@ struct cgroup_subsys_state {
>  	/* percpu_ref killing and RCU release */
>  	struct work_struct destroy_work;
>  	struct rcu_work destroy_rwork;
> +	struct llist_node release_node;
> =20
>  	/*
>  	 * PI: the parent css.	Placed here for cache proximity to following

[Severity: Medium]
Can release_node share an anonymous union with destroy_work?

Adding release_node as a standalone field grows struct cgroup_subsys_state
from 248 to 256 bytes on 64-bit !CONFIG_LOCKDEP builds and pushes
read-mostly css->parent from cacheline 2 (offset 184) to cacheline 3
(offset 192).

On cacheline 3, css->parent shares a cacheline with rstat_flush_next
(written in css_rstat_push_children() during css_rstat_flush()) and
nr_populated_csets/nr_populated_children (written in
css_update_populated()), causing false sharing on hierarchy traversals.

Growing struct cgroup_subsys_state to 256 bytes also pushes outer structs
such as struct perf_cgroup from 256 to 264 bytes, doubling their slab
allocations from kmalloc-256 to kmalloc-512.

Since css->destroy_work is only initialized and queued in
css_release_irq_workfn() after llist_for_each_entry_safe() has loaded
release_node.next, the two fields have disjoint lifetimes and can share a
union to keep the struct at 248 bytes and css->parent on cacheline 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229214205.3890=
94-1-moha.bekh.pro@gmail.com?part=3D1

