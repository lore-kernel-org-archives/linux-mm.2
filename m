Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 119CF606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsecA7K+
Received: by kanga.kvack.org (Postfix)
	id 3A4026B05B9; Fri,  4 Dec 2026 17:09:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 354A56B05BA; Fri,  4 Dec 2026 17:09:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 243CD6B05BB; Fri,  4 Dec 2026 17:09:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0216F6B05B9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:09:19 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 91E111C3CA8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:19 +0000 (UTC)
X-FDA: 85507692438.29.B96FE23
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id EA6CEC0010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:17 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PsecA7K+;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796422158;
	b=ranp1dReCj83wHZC2iHjHtBu23OPr91FFUBLyCtfN4sKCX0MEHXrKMCL4R/PfJ5KO7+zZW
	hogdNCK6jF2Ok2v2/gqxwwJYQVuh0h5OJ/GzsJ4Yo0UKOruXr4B6PWdBQUZzWYIQlrMgtz
	hBoC8/HNL/fXlCtL4RAza+vbb3vGAbg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796422158;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7AALjjj1Rbe/quUJG6kV2k/osoOUUZSYhNIY6eQbmPw=;
	b=IXwmVdfR1IsLxazbNCfbgIuYWZptDSA0AqxMfd9A7lVTvdLOw/rZ+sDf9rlJtaURE1/c5X
	o6Dzitx/UOGEnwyN35qER1oT3HqsF2xfXPTzz/GoNmUGZMqC3i42gQOGHhPtCk0J6trhu9
	H58Mpc8r/20/hrUrVNVYHBH+q9ziIQI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PsecA7K+;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7B53E60CFA;
	Fri,  4 Dec 2026 22:09:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4A5C1F00936;
	Fri,  4 Dec 2026 22:09:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422157;
	bh=7AALjjj1Rbe/quUJG6kV2k/osoOUUZSYhNIY6eQbmPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PsecA7K+zH8wVsh+wxsQY/2d3POWbaS3Allo/VuFZ65qNtKYm1226+ydM4W82mZfm
	 wu36oWnOLBmaoKgoi66WWzXlQKQ50uwFPbhpnhcHakxpH/JRYky4Ff7y6CbOForpdZ
	 NLylLhFUluzg2Z3QMR0a+dJv2mXvsJIdoy2cBS37KqZKgDv1Sm+vW+iXGaZsMOfjsH
	 GAtdQXfJkjxinzWVsZ25xr71GbuvZtZydkAOxv3QnuvMZ8nP4Kqijg8uxrQYS4QpIE
	 LHWsU7Weg8P1d6fb2K8KmWLDOIrcQJ2UofrOQYol5sihc3ui8UyQB+AahSesilxShg
	 bBWM2zoS2286A==
Message-ID: <sashiko-outbox-250722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/20] mm/swap: allocate virtual swap slots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nhat Pham" <nphamcs@gmail.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Michal
 Hocko" <mhocko@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Hugh Dickins" <hughd@google.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Arnd Bergmann" <arnd@arndb.de>, "Karl
 Mehltretter" <kmehltretter@gmail.com>, "Dapeng Mi" <dapeng1.mi@linux.intel.com>, "Marco
 Elver" <elver@google.com>, "Ethan Nelson-Moore" <enelsonmoore@gmail.com>,
 =?utf-8?b?Qm9yaXNsYXYgUGV0a292IChBTUQp?= <bp@alien8.de>, "Jeff Layton" <jlayton@kernel.org>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>
In-Reply-To: <20261203220010.1302207-5-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
 <20261203220010.1302207-5-nphamcs@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:09:14 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: EA6CEC0010
X-Rspamd-Server: rspam03
X-Stat-Signature: oi1h4dxyucdkpebup958uxzy44qria41
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796422157-511660
X-HE-Meta: U2FsdGVkX18PgkMwetrqU9jWHkDxZJ1xtguc2HuhXlcJNpzjQP2X8pmKVdrEwnEIbQoAJ15RxCXv1EVqP+/cVqEPzIevBETmwBrA/XwNjkY1pWn2OVBzBCpKZ4L+xapG/Th0VIjilyZZOJlHbTD0uM8khGx2Z2qQKd16LxSItz9R+uw8D+XUyiNAkPse2on0Gu2WbIBoNmJTYv7kBi1QbR/8a5Wg32aUkZMDiBobI2QPcOrWRpua4qWXIR10NJLh17lFDtT7F0dmyc95+KanZHD3++6minwDGeQznIOTZPvQ/2VRgpeR2uvEFRKllMmsjnA6ie0vUP7iT9Y3Q79ajtL4NmKLJ3k0mpq1QtytBm12mfZoa6h1/BhpACBht8rATwYZbbSU2h8Wqqm6Qj8pY9NDui/XKXUvofNg5N4MkzzOoW2YSewfasMe1pJFFOWGhLFw7nea2fRqd38FhVc2NbrgwvuI4v7qk4uhGfi5Z9sNh+doUXqZ1oTDb3RiTzZv2wzjJaEQ8R9qaExeFwNbdDlPU0BnW8Ncnwf/r+gA2d6thO4uw06JYwmnmGlVG85puXeQqb/+nIPVXi5Zw1lWu+vSk2voHA0GULy5LgWsTFE2d9q9Y3/a0Ji8e9dkRq4ONnFmF2q4xrXMRZPxh6NuS7Jz62egEAe43bUdE1cp/gtvnLJodApRMsKg1e7QOBCRbMRm0aWFMuLa+xTlytkMp+nXPbV9LcNcNwzdSbEgaXIz6b+iPfGv3y5/tP80h4y8RtsH17/PnO9mewff8CZwWT/i8RTXS8TPa8LlwjamlePkal/MAXQ8bEHURjswlGtcqaJ7UDqn1kqK+Yau4ZsWFQolRhqs/9+osugJDQQSnT/1avs4jVr+dwGehQr2igRJZPFKxd0vocveyic62uXWLm8b8X/5YjdVGPeLPHnihmth2N9fyPZxR99N8DuN4nKQOZgxkGO4w3MA/jrDy0o
 gYgtoPxn
 7a3k4iM+XXYY7qZnbNFljO+K1Gg3KhJ5m85Pwfrc1e4MtHa8wjJp28fA3BMFl29PD+d7fLzNazHOE18ZRkI4AsVvKBMWfGP3SXNo8n3ZAqFf+SIUbiklZBOphcuWsTPzRZgwA8gT7K+/3U7RGDLcIZYYluIxymfjenu5tNGap9dj5ypd1s4uRWHcrl2BlE0g5EsecMzg5CMXUTMZijKdF6stKOtap9xH6U6iatMVs+0lSkbkFN5LILEdIV3W2URwJYEiHfi2oDApNGYSzpRBLwOP6t/1SsRliiJfuHE64xNI1vWfitqMHUa5Hqqluw5vSJsDduxUqjJKrZrrTwiPFFsR14lq3ce+bMEaMzEuAANLSrpQulOhHJaVjGoLeTVAA7b9pRaZd4LXMc8iqp7ByFdsn769RfQlTKXhGgr1UiwIaW0GE8VzfiO+MPYVqRQrVxN/lS7TytJy3o65hR8Thf8lsbykOHgW3kxnd3QHT8zdSPcGrNxVWgI5iMsVDQS7Hs6JXS+sbhxfqhIvzHpLbDk4XgfFFVYiipO66TgCsk7Rv1+dePQSFLUw58rsd97nmy6lqfAWGV+VNbCQ/8OroNlzmqSEFCVsYukYmYzCkwyybWxEPDkMQfDkgFilnzuxJNw0wIOQlsajlookbo+pdM/5i0lI7TXojvjFnOUlogdBOqvWBEWVIocPo/FJhZWbbN0Wh05it9KPk5p99rUwpBFiZQQBxKAusZ/2osYkqs6bK5h0AJYZb258yneuWooiGCqloPFOSTLMBh9qZ7EDHst6U76XaSnIw+UqnJ1P//g097Ylu56mM0GmNbw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: folio_may_vswap() doubles rstat flushes and bypasses
  vswap at zswap.max
--

commit f62612a57a2bc7b47001c49359c2a34546d0ba09
Author: Nhat Pham <nphamcs@gmail.com>

mm/swap: allocate virtual swap slots

This commit adds a per-CPU virtual swap slot allocator and selects it in
folio_alloc_swap() when vswap and zswap are enabled and the cgroup permits
zswap.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 1387c8bb1e976..aa08111bea62d 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c

[ ... ]

> @@ -1881,6 +1905,60 @@ static int swap_dup_entries_cluster(struct swap_in=
fo_struct *si,
>  	return err;
>  }
> =20
> +static bool folio_may_vswap(struct folio *folio)
> +{
> +	struct obj_cgroup *objcg;
> +	bool may_zswap;
> +
> +	if (!vswap_is_enabled() || !zswap_is_enabled())
> +		return false;
> +
> +	/*
> +	 * If zswap will not take the folio, writeout has to find a physical
> +	 * slot anyway. We are just incurring indirection overhead
> +	 * unnecessarily.
> +	 */
> +	objcg =3D get_obj_cgroup_from_folio(folio);
> +	may_zswap =3D !objcg || obj_cgroup_may_zswap(objcg);
> +	if (objcg)
> +		obj_cgroup_put(objcg);
> +	return may_zswap;
> +}

[Severity: Medium]
Does calling obj_cgroup_may_zswap() here double global rstat flushes and
bypass vswap for cgroups at a finite memory.zswap.max?

For any ancestor with a finite non-zero memory.zswap.max,
obj_cgroup_may_zswap() runs __mem_cgroup_flush_stats(memcg, true), flushing
rstat across all possible CPUs under the global rstat lock.  Since
zswap_store() calls it again at writeout, every swapout flushes twice.

obj_cgroup_may_zswap() also returns false when usage reaches
memory.zswap.max, even though zswap_store() calls shrink_memcg() to make
room and still stores the folio.  Capped cgroups then bypass vswap_alloc(),
consume physical swap slots, and hit -ENOSPC when physical swap is full.

Checking only whether memory.zswap.max is zero along the cgroup hierarchy
would avoid both the extra rstat flushes and bypassing vswap when zswap can
shrink.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203220010.1302=
207-1-nphamcs@gmail.com?part=3D4

