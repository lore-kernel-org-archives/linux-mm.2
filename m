Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C0BE606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flH1fb5w
Received: by kanga.kvack.org (Postfix)
	id 9BF3C6B05C3; Fri,  4 Dec 2026 17:09:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 96FC26B05C4; Fri,  4 Dec 2026 17:09:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8AD646B05C5; Fri,  4 Dec 2026 17:09:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 699CD6B05C3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:09:34 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F2FCE1C3DD8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:32 +0000 (UTC)
X-FDA: 85507692984.20.9993880
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 56CDE20007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:31 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=flH1fb5w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796422171;
	b=d7z9UeZlZdPJ6sYXpEQU2Ct+Spht1049MBi/qfxCveqPLMiO2xICxUfr4eIWK97wmxxTDR
	qqgepeEjVSe8emOFXdKyErXrM1ZdOaolGDEa8tQRUxI83apnW5HbAjzdSKYlmU1DbavS6Q
	qnZ8I9/Wu2uc2LsfYJ6O9oDXrWiRvm8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796422171;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RHpcIsrqZHV7Ujm+Wh3YnT5XyOtYMQ1+ccqzncMX2N8=;
	b=lFGVHJJefwlSalH2nJGIZbLfu2aZyKPWH0atwENlhvXtTtjb/k79Cmc6JmA+xOZ9yYb+4w
	PQ6YNIeWukzeZrtlPd1s8oSSHhkcpf37XrjsqvkdxmPlhO9qEBNexC5Q+3+NKeKOajpPL6
	zjk66MnlZxSdRKybtEnM1PMsscCc6S4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=flH1fb5w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 913D444E2F;
	Fri,  4 Dec 2026 22:09:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 382B41F00936;
	Fri,  4 Dec 2026 22:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422170;
	bh=RHpcIsrqZHV7Ujm+Wh3YnT5XyOtYMQ1+ccqzncMX2N8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=flH1fb5wHJDQ1uy2rYehY92afWOMlpOSI5oHQtaLK2blXNjB4lFADdGnHHnN/i63g
	 Jtnzk0DEwyS2qwPejVQVPSoZLj8ARzP9DYlEWtum9hDGVDiToy1tnNPCwItcTBdf49
	 gCa4hU2NClnZDz/K9xz/z/TM5bV+1RacGneKakR+2rBrcxG9q7EgZpBKTqv3gMkSsT
	 NbAslhPLJYblQJeOvYB5OId/tDblEtAPWvBcZs3b5B3ZUjVuHPU8olom6Z2JU/5fme
	 P7HkRWf09ZJliYIJoJkI83A+sklH2V4NiA/UhL3UuznYxdivGaZwiqCR2bhCQA6T0w
	 d1qCDsmOPZJdQ==
Message-ID: <sashiko-outbox-250730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 12/20] mm, swap: add debugfs counters for vswap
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
In-Reply-To: <20261203220010.1302207-13-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
 <20261203220010.1302207-13-nphamcs@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:09:28 +0000
X-Stat-Signature: m44ar1wmy18jn8pormxoxizigrx3z9s4
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 56CDE20007
X-HE-Tag: 1796422171-910279
X-HE-Meta: U2FsdGVkX1+tBPXf13uyxCvZHkr5ei5/STVkbBNel8EMyWIG2W/XtnlU+poyzYYR+TfOlPR31aJTqWZf7ora+qrgI54YoW7oAEOB8KlsymsIbmC2PDKV9oc/RRlxqkSmNOBahP7A7klbTNg3d0SyuCui5mvRrKDO+PsHq1keQvxyF5DlObyAvEMmCFifC2+9l+7jSyNatYb48DT+oaE/6IA17CUYU8C/i9qXJ82Ekq9KzYCNzobOJ0gQik9XkUVpsNZqYwqwZYi/qJDHVeykFyih20kyhrKvVqQ+JaW+BwQ5c8De8zGotjB6BqJbRwP/YDkbCcR+edwR4+FTHfGeLHQ+Iz1pC+UV9WEHFZunCSFQ+7u/bQUlmTnZ++gfVAKjUc344E+qI/xZ9nu9saFJzIFG4VbOXO/jGMjgO2VBCoW2O5GH98sGAtA+Xq7owqBCxTxmeolt4EsQd9dBFv1bpIB4dabEBjnbiqabSm6Ly1HGQjsl8argnKFSB0UAgjgUIEXfI9lvPv26CgXyUrYAmjo78KjRh84MUpVY1EVNi/JBjcdxwTHWAgMV373VCTLJdX9zaMbGq0Xa8XUi/sp5yuuH+/rOVNKqwwnKG5bDPwOCwk0hdRhZZPREw7s5U3WzI4ppAMlPCoauaXX3wgyjk0UlBX0nQSD7sux2ZZYlmIcb2VBNyFvTzG8IKCl8h0TEbWyxUJEDlNsv+H9AUMt2TlQmASHumyn25m26MbW1PExU2clJk/q2QVP2ZSgnSNA6Zkp1H6ZQV+LuKxse938BesebYscxykeySuEouoQ1oJ2ICp0tG93IPH5SnNeo9buVt8Y6EhOcK1ANFsQxRN/NzAtlFTZy9dbI/XidvJ2mKBth/4yCvkLMyCOD5368zv7BFz4nvSPukKJQNA7Pgck6kUi8HYmuAvmdPcuj1+ud0EXeMb8m/I7LCYjTVoWv/vtVy5l/3ES8OkcbMb0VsPH
 ZsFwkuIm
 wSVVq0cKhQHH5gDtdPr7tpdcjGf+Ltk+oYA7TDCcsjvOpF8yqCKVc4tb8UA+NB+9XsFswyjb/Jh5aOP2e7qQfxpVPaD3JHxf82FJ6pTXn6BM0NnxczbWh8krg1ES98fHpbBgt+kgLetAhp8tq7y4vZ9JZFzhEvA4jJhiPjvjuCKT4Etdu4z+AAyw4YsoI6TRRjiLOA8VTfVK4rBg5Sv1kDGIQTYwqCCf9gxh9z/PabN+v9XSAClxQS7ggDeJOV7Pvq33CUWv8YX9p+XHKt0/4s+CQGWIxmnlOlqHLhNOpUPosbLRxNKkkd3Lpi4xp/YaVVJKJPAGHJhqdMir0w4952TcgCC8XzWk2PMuGUGDA58Ko/eAY+plr0F35Y5uM+AWYHxwaLmBJJ20mop2EKU0doHJKVzh8pgliL5AHjAfxD1n/yzQVIy9VbKMjUrS2gGbIVj+3/aqu4E/m+l0+hWzkUKMP9c+akVIIPX3MrcjOn/Gw8Z4ctq3tyVwXClzPZw3o3bYVoAske99bVfAeLeAUA/gXJFx27Kncf6W3acNUhIqJS0P3SMflor8aJQFLtQLTIvlJACmP7uc5rcbdVDd6c+B/Xr6t2Xd20L9bLdZji+g9ev7c0PnBeumDEajBaKyXK5VdK8is6I9WuboVnMAQTzNukEIyIIP0KggnMcdIBlAZEudHo0QCf53qvM0jQh/UM38KHdMejt8EP3mW+M/4kF2ueS/l9UqZdrTca4Nl9OtFREU4QmMb+7lN5KJHgWKjoyYN6AIBK+waYZNIzVbNvgL6i4ANOi00XNJITktfkdoorRYM0889L4X/fVzdU0K5x9F4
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
- [Low] mm, swap: 32-bit signed overflow of vswap_alloc_reject in
  debugfs
--

commit 8847f9545c0f863d1bcc1db0a6d34d9021971e3e
Author: Nhat Pham <nphamcs@gmail.com>

mm, swap: add debugfs counters for vswap

This commit adds /sys/kernel/debug/vswap/ with "used" and "alloc_reject"
counters tracking currently allocated virtual swap pages and cumulative
failed vswap slot allocations.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index ab65b84a51c7d..afc48d33cc40f 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
[ ... ]
> @@ -145,6 +146,7 @@ static DEFINE_PER_CPU(struct percpu_vswap_cluster, pe=
rcpu_vswap_cluster) =3D {
>  	.lock =3D INIT_LOCAL_LOCK(),
>  };
> =20
> +static atomic_long_t vswap_alloc_reject =3D ATOMIC_LONG_INIT(0);
>  static void vswap_mark_cache_only(struct swap_cluster_info *ci,
>  				  unsigned int ci_off);
>  static void vswap_clear_cache_only(struct swap_cluster_info *ci,
[ ... ]
> +static int vswap_alloc_reject_get(void *data, u64 *val)
> +{
> +	*val =3D atomic_long_read(&vswap_alloc_reject);
> +	return 0;
> +}
> +DEFINE_DEBUGFS_ATTRIBUTE(vswap_alloc_reject_fops, vswap_alloc_reject_get=
, NULL,
> +			 "%llu\n");

[Severity: Low]
Can vswap_alloc_reject overflow and sign-extend on 32-bit architectures?

On 32-bit kernels, once vswap_alloc() accumulates 2^31 rejected pages,
atomic_long_read() returns a negative long.  Assigning it to u64 *val
sign-extends it (starting at 18446744071562067968 via %llu) before
wrapping to 0 at 2^32.

Using atomic64_t with atomic64_add() and atomic64_read() avoids both the
32-bit wraparound and the sign-extension.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203220010.1302=
207-1-nphamcs@gmail.com?part=3D12

