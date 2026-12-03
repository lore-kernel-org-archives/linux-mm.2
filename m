Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5B97606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW98N9Za
Received: by kanga.kvack.org (Postfix)
	id E76CA6B05E3; Thu,  3 Dec 2026 13:16:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFF896B05E4; Thu,  3 Dec 2026 13:16:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C79166B05E5; Thu,  3 Dec 2026 13:16:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 91F116B05E3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:16:38 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 155ECA0873
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:38 +0000 (UTC)
X-FDA: 85503477276.14.FC1B91C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 54B3A100008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:36 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WW98N9Za;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321796;
	b=YzrR/WtJC9G/WkIQzfHO2M2OgrJt0dGtfJxlIvi2MZb8hfZR1ZSN/Ojfb+o9kuq378bPww
	XxbazKjDj5ZT5ssiUz8iIjVDdnFKYfIrkSqb/Nr8Wn4ttrondF5VYAGsQLmdUPWzSoabHJ
	PPIZptaSx4S7AeKLNJdsExOxCtvzqSg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321796;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HwNkFx61rJWAYUj0Qp4Zp3jbZCGPHsZ9sF3TF1S05rc=;
	b=IgLldWbjNq1pWi0oUCRxAKkLIUQbbT1puB7ALzG7a8O5hdYRbZAco8wYaHmcxv+ZCtYYhF
	e0no9lQuAaqL7ivYLytFbkDCKtbdyhBdIFFvttECSfMRaoX48Oj9izquIDakNoklptoanZ
	Xr0T4hmqfxQseQgNV6tmV7/sz4oVA0c=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WW98N9Za;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4677E40E32;
	Thu,  3 Dec 2026 18:16:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D0921F00933;
	Thu,  3 Dec 2026 18:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321795;
	bh=HwNkFx61rJWAYUj0Qp4Zp3jbZCGPHsZ9sF3TF1S05rc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WW98N9Za9srT4P9PjzdMBnncK21WlkYOXAVmnqiZn85EMPln7AyiqAxnJjsjUTMd3
	 ZC7+1i56YWc/KVoAh0j+LYX6uQWiGbGykvAAY0iuM6cSKj2lWJNW7P1wxCAeGeEpUB
	 BtWYgoEpBOIRPC6lpw9odir2JoY/tK9ibOAH3XPBoWJiNirKi4SpyGzeUm625wAnqU
	 ZJKL9GfT01ZAYq3ZQyfrK1DGEkN1DVYieMkaIUXMRz57yNpj0NBen3YZEc4MlloUlO
	 ksLEUdkH5AXu1fnPcYYcYit4zvtZjqoTDUmtqNjYI8vD3tDSrnfzplGy2ftk0hErl4
	 aNc8nUrJvQE1w==
Message-ID: <sashiko-outbox-248361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 01/19] mm/memcontrol: allow update of LRU statistic
 without holding LRU lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Baoquan He" <baoquan.he@linux.dev>, "Nico Pache" <nico.pache@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "SJ Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Yu
 Zhao" <yuzhao@google.com>, "Vernon Yang" <vernon2gm@gmail.com>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Tal Zussman" <tz2294@columbia.edu>, "Kairui
 Song" <ryncsn@gmail.com>, "Xiang Liu" <liuxiang.277@bytedance.com>, "Ehab
 Ababneh" <ehab.ababneh@intel.com>, "Zhao Zhengzhuo" <zhaozhengzhuo@uniontech.com>, "Lian
 Wang" <lianux.mm@gmail.com>, "Joanne Koong" <joannelkoong@gmail.com>, "Kunwu
 Chan" <kunwu.chan@gmail.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Maxim
 Muzafarov" <maxmuzaf@gmail.com>, "Tianyi Chen" <hi@tychen.cc>, "Aveline
 Noir" <jm5905938@gmail.com>, damon@lists.linux.dev, "Ridong Chen" <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261204-mglru-fg-v8-1-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-1-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:16:32 +0000
X-Stat-Signature: iqsqkcfqu5ef45e647kwhxixw64onrk6
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 54B3A100008
X-HE-Tag: 1796321796-51546
X-HE-Meta: U2FsdGVkX19+6TcF1dSjqX2zsHgvmg8Ahdx2479lkMXR8TztJnwNDGcOsnk8amEyofckjaMdqWef3m2VsMC3pc5eRPF8NHQ5k1K6rWtET4G7ZKst5/BogClKiDAuLxLxqUPDrDfQ7apaEn1uhMWR2xQn1UeJuQrAkIeVUdbLb32uTui6xVE2NvgsXlq8NsFd7dctnI/Ckh/cbu0iEepa2Du/i2o+tOGWeNwxtWnicSmloOLAvwuYiaOpqfs2DM98H1JE7Z6XuSnatziRjvSI1JsFtdkRLOHFh46SIFDyOxa+Nn97TbWJ/0dGqNPi+2mZ/KFbDo77pt2SRwIL580M1dIfwpE+z0iNrhhEztTr6aTecCDIbh3jPQxI8p9K4y35HLyRcT3BOpLKWfwIDsq8kG44+JP7DgoQoM6AvQCfOecilMVuv7ja4gSAIaipb5EhaRCW8AvkMAjCv6K46jKmxkeJo8xt5Us+aovXF98t3/9b8JOfD4fsBzuY/Fl7NN/4SokGmdK1BcKx1dSvKC0o4dPNvhEJmO+6QCWFADPuvctPqxJJ/58dPo8px4f4rEsBJGTlCeaHtKoFu1SsfO53V+BVdKh/+OZ/5QXLNE8NKwlu3UujwXJ1sTEqbaBQUhC68djVErNFEvCmerSsxjVHHHqu3nhRMw/WLKmSd2+POxY8yH5QETXKygYf59zYHZvr1zkrlX2dE/NLArx8RF8MpF6ZiuQSjzRLpubXeIb9+O6Jc+m7Knq+HZrVnDZ/svbH3uXpt/DUMimOx/97fipeKOUhBg25doxBk/k/zTmDpHxpAvuQ5T3ZzdWe28c4X+yBqwHDl9ScoT1SCsau36oXaVZQmraiPCrf93jwdAo8vRo7AQH9eF1Ig3Lags/R4hXcq9DDmFpnaL3MzER4LagJHY2TkZZv8qssv1QuvBN861I5YPeRwwIRlxjIXh33Vw36JD3xHzf3Z401+mKYrC8
 LAFaliSu
 iHkVcXP5++iuoVbrjrVbE1vFL3gdwCT1QPtMDt1PbayPuLCyi0qXq0Zl3CvV0XLHTxrX2mOFgZNWeMMi6wZnJD8xgdCSA2nC1kN6q/zWdZmZ4i26LDBJXJxc0GcNc3SQV4b7WMy1uoFdX6hHVgKaLgzh0RAD4Z77+BSA7TdgMzoxu55rb5VstAYmocw/nEoHEi05/xNqL8eSZhgbMK30IxnR8j6UCfAU7wrXLSb6bBZ4MD3xdlQ/N+9DG1vJornuvb3xYqyJCTx+sZiiwxO7YV/M0qv2CVWt/H3/Ka1MDJ7OXV3+HI+OYZxxNnGbhp77IAkQqbGrN3nK86xwKIVbaoT40PIbksw3TeM6AhMbmJk9GDIQtcRSNrwF0lgHzw1zWt8ZVoc/ZsHGrmOXJtWK2y12uiLMtFZrg2TZ6vrAmi+4psxY1VCEB1iJuhUsSaNR/LlqWyesjAAjmqCjHyBSd/fIfO6yOaycNBdOH6Di0pWkqQKXxilGlBPM+5nW7nydXL8UZ513RIj7xfYVjmxzJA9WHOv4pwBOZ2RSj+Y1XqcQnqqfV16MRGAyh5NRxo/y9Y6GLT+v3/z1Oze9KcmdXOVIiHFB6F9jzlsXEt+VoLdVp3jVbFwq0YWHQt/zn2viO4wVxYRPSVB7S1bMXf6ih9BwfYooyjddOF5tEKIyWESClI8JZovj7w69ewvENIyxVh7d9Jukq7bKY5UCRwa+MPbY9EzYMm0ZSiLq5FuziXk3Paz2ERgNSRgnCEmMnk1IPHS9bC8DBTuZvzW4VHWJRWUuKp4Scwzj+4AzkO8yu0FwuisnEM3TcqxT5JxbxPbEk+HRffrRRe+Jz0G2Sb6SYtYHh88n4qGIV7UFpUlGIhQbtoshwnbyxg9Lta8Jj61x5eyMuuh8lBLvS1t2al4Py8hApXj27Ah/n6EMBYcgjCqccsaAKYQDaeid7wcgq3mAOBfwlb/CVkM27R4XpYmGxDKpXVuXa
 k0BVCMdU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: lockless LRU counter underflow wraps to ULONG_MAX on
  !CONFIG_SMP
- [Low] mm/vmstat: vmstat_refresh() warns on transient negative LRU
  stats
- [Low] mm: commit subject prefix mm/memcontrol: mismatches mm_inline.h
  diff
--

commit a24f6a4c56faf2531e82abb1319104f85ad71220
Author: Kairui Song <kasong@tencent.com>

mm/memcontrol: allow update of LRU statistic without holding LRU lock

This commit adds __update_lru_size_lockless() in include/linux/mm_inline.h
so callers that do not hold lruvec->lru_lock can update LRU statistics
without relying on the lock disabling IRQs.

Link: https://lore.kernel.org/20261029204157.117879-1-joannelkoong@gmail.co=
m [1]
Link: https://lore.kernel.org/linux-mm/387237c3-c2f8-4782-9ba6-481f459cf7f2=
@linux.dev/

> mm/memcontrol: allow update of LRU statistic without holding LRU lock

[Severity: Low]
Should the subject use an mm: or mm/mglru: prefix instead of
mm/memcontrol:?  This patch only adds __update_lru_size_lockless() in
include/linux/mm_inline.h and does not touch memcontrol or make
mem_cgroup_update_lru_size() lockless.

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 27c7bba542bce..02a09a2aaf6cd 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -55,6 +55,23 @@ static __always_inline void __update_lru_size(struct l=
ruvec *lruvec,
>  				NR_ZONE_LRU_BASE + lru, nr_pages);
>  }
> =20
> +/*
> + * __update_lru_size() for callers that don't hold lru_lock, so can't re=
ly
> + * on it disabling IRQs.
> + */
> +static __always_inline void __update_lru_size_lockless(struct lruvec *lr=
uvec,
> +				enum lru_list lru, enum zone_type zid,
> +				long nr_pages)
> +{
> +	struct pglist_data *pgdat =3D lruvec_pgdat(lruvec);
> +
> +	WARN_ON_ONCE(nr_pages !=3D (int)nr_pages);
> +
> +	mod_lruvec_state(lruvec, NR_LRU_BASE + lru, nr_pages);
> +	mod_zone_page_state(&pgdat->node_zones[zid],
> +			    NR_ZONE_LRU_BASE + lru, nr_pages);
> +}

[Severity: Medium]
Can temporary LRU counter underflow wrap to values near ULONG_MAX on
!CONFIG_SMP kernels?

CONFIG_LRU_GEN does not depend on CONFIG_SMP.  On a preemptible UP kernel,
a task preempted between updating folio flags and calling
__update_lru_size_lockless() can race with lru_gen_del_folio() and leave an
LRU counter transiently negative.

The vmstat and memcg stat readers only clamp negative values under
CONFIG_SMP:

include/linux/vmstat.h:global_node_page_state_pages() {
	long x =3D atomic_long_read(&vm_node_stat[item]);
#ifdef CONFIG_SMP
	if (x < 0)
		x =3D 0;
#endif
	return x;
}

zone_page_state(), node_page_state_pages(), and lruvec_page_state() have
the same CONFIG_SMP guard.  Besides corrupting reclaim heuristics and
/proc/meminfo, an unclamped negative file LRU count in
global_dirtyable_memory() can make x equal ULONG_MAX so x + 1 wraps to 0.

That triggers a divide-by-zero in node_dirty_limit() or
domain_dirty_limits() when vm.dirty_bytes or vm.dirty_background_bytes is
non-zero.  Should the negative-to-zero clamps in these readers be made
unconditional?

[Severity: Low]
Will transient negative LRU counts trigger spurious pr_warn() messages from
vmstat_refresh()?

When /proc/sys/vm/stat_refresh is accessed while a lockless LRU update
leaves a global vm_zone_stat[] or vm_node_stat[] entry negative,
vmstat_refresh() logs a warning because it only skips
NR_ZONE_WRITE_PENDING, NR_FREE_CMA_PAGES, and NR_WRITEBACK.

This can also cause false failures in mm test suites that use stat_refresh
to check for vmstat imbalances.  Should the LRU zone and node stat items be
added to vmstat_refresh()'s skip lists?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D1

