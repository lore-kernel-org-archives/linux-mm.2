Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CBE7606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFeFF8kd
Received: by kanga.kvack.org (Postfix)
	id F0E986B05BA; Mon,  7 Dec 2026 22:22:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBF116B05BB; Mon,  7 Dec 2026 22:22:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD6006B05BC; Mon,  7 Dec 2026 22:22:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 531266B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:22:44 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CAD80409A5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:22:43 +0000 (UTC)
X-FDA: 85519368606.28.1B3E4E3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id CB7CF4000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:22:41 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YFeFF8kd;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796700162;
	b=SatPOQsTw/mRBp2njpT/yVxaroz9Ft9DIp9SCoWqpfeDUTvE0dhc/MYV3X/PiJHYgEI+Vp
	SAF1jz1J7Y9BvSlWx27iB73HAUQXyP2jmtXLZI/CgBJ1XKBnOOZyT1krSfZWGRZ0J4OP9w
	HDoWjTmdxLLxpB1yX36rWHUJ1+eZL/8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796700162;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/7Xk6gvoRkoQK514vY5JhoLR2Ptgq4TAOV2uSGDE33k=;
	b=ImqeWALysdXrJVp0pBOlRRImjVqhhAwYp67zcRe6bb6OBoY0x+hTmWkBt7aPvLUhaZubW8
	ET7DGXOVjjZTWJ+d7lhYBV+xVU69QwJybiMSbBMOrYnh9MnbT8LchpVHGYunStL8vNIH9O
	0kBzuRhVY6d/DjMpdxiFgPQ+V0ItXp8=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YFeFF8kd;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 06A50402D1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:22:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D948A1F00A11
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796700160;
	bh=/7Xk6gvoRkoQK514vY5JhoLR2Ptgq4TAOV2uSGDE33k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YFeFF8kda5AgSYsD6wuQVvoBUUtyTyVZvX1xWsyeCeiTODG7XNumCzdUt8bp7WhHy
	 vE+U4ssv/hQMvlUHLG6sj1S+1uqMHtTa2WXajw7TDRzvgOJ/jRXANQHYV2Pw+f5WXG
	 /qbKTYDMDcRM32KutIcIG3aqlHa9hG5344/juRkA2CggR3nuhlfx8RowuleT7qSO08
	 ChK8GyIwS2viC/G3f+WxegLjRea3WMWNi8se7mzG61fknStnR6gUJxSe82HQgkYoxk
	 30Il0zyb/jUhYQxffWtVJBaq6XjTCwMUlEK34m9mAcD0FZPowEjn3uNyuRLma3ZVIm
	 A4M7GtVZR85qg==
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9215934a14cso44823706d6.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:22:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFmYNZcfGj4Lfau5dFNcBxIVhtvuu+np4pJG3l2LrxBt/W8lP13zUw4DtipSZyL0I43zcqZ5Pxm1Q==@kvack.org
X-Gm-Message-State: AB4q+uGWwS+zSpps2udY2Cvx9Ry0C6yCdxJ0PHdYX706ZPpCZR3vz4uT
	KEIm/EPxTPHTmK0pqDe9M36uHM2STAlzobEZQJUgrkis9EmHxX9WLQ+FJRrE16cs6MKqdnDzCcA
	jpHX2JHbiL90WDq1kZFZJ5etJcQ4g0ZY=
X-Received: by 2002:a05:6214:212e:b0:921:890c:442a with SMTP id
 6a1803df08f44-921e267e933mr183661126d6.46.1796700160266; Mon, 07 Dec 2026
 19:22:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
In-Reply-To: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 16:22:28 +1300
X-Gmail-Original-Message-ID: <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
X-Gm-Features: Aa3M54pcVP1D3cAoaqhjycaqNuDoeRFpEvqD3qrUl1-OGHQe7MJUc1LL7LtILls
Message-ID: <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux-MM <linux-mm@kvack.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, stable@vger.kernel.org, 
	Chris Down <chris@chrisdown.name>
Content-Type: multipart/alternative; boundary="000000000000d21ad6066216dae5"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CB7CF4000A
X-Rspam-User:
X-Stat-Signature: 41o6rs9uba9e8mtcmgpce9k5zd8uzppp
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796700161-230709
X-HE-Meta: U2FsdGVkX1/Vyr/GIE8JqGK9v+S5Alm6PMZR63n5ErixqWnL+szuvc37rj8gqNeWGy5yYFRH7LiIL/Gu0iAqED5Ygky0iF/xS8bzZo8BLEZUWQ0TN4Z8xdBi6F0Y0DGLyHhvfXyVWR6SQbQAv6e8Vk4XDYLWi2+F0p99dIyRj7m72eINGw2gatfWBTfA+XUshtaiOjuVzzSHb5LnPrmmaLY0Hy9+qK7VygAmxOXcEAp8fiWcEpaJ6kEGYba+806taJKbZPL4nTtf4/A+D8Xs5j4G/YW+cYCLvwqgqM+htRgZv7xMOEnaDlGBhS2Lajoe2tZJcGV05eHHqe+RNBOQf5umlBdRMUT4NSpDOfBlljLc35eOIzLtQW9m+McHPt1HQFugT5ZcYthRC2PQ070iHMz+l8GlWAJq/8xZhnFtwIJc9q8ZZeQ1koFWwtw/ljzx8lGYJM04MNLgY0ye2dhVyCsH19TtxcNp0eal9/5O3SF9WvFBTTeqwLOmuGqlBAzRPyZRBdOz/mCx6mhgvrB57o1pMTEAAbKc/IvP/yBE9yuEk8/gW0p7U/ZX+n+29QVzOKobmiuVpCGgIyEz8WMkykvBLy13XiOT8czgzWXhriOMjHBUbaMjNUMvCSgPGupdGjm9Jt3+TryONIqwXj+B26sexTX1k+aQnRMmC4Y0+/m7CNge5D//8XZRU3wkWBt5nA6tYL5ajQBjLptPdNBzDsK+CHadHTjtoTkPpVWrWu9O+M/xCb4f5YPrioh7YHO+Kl90TptGfjds2GHmZLuk6psHRUjqEEWM70LR7tfIn06TYElazdjdYnKEbciL2KPruomA+/JKyFmk0lfDzBwgKCy9g/HEnvi6lK5dmGmyMYwVyX8WGNgi5fPNypcnqLjrlHEkTboz9N12H4szEr5KnEChw/JG/Rw8MVDfYvMTcwZUTBpYCsmkSyjBt6pui/rtxigFhk9+gplkkOZYywp
 NbUndKC+
 D2JWMlKpybuo3/rPB+3blLQSqrTmIqQ4HHo2SAcYvtwPhDbTwEcYnN+MtC+apfJu4RXvElDl9jpeHH8uChZ3v3jsxjFKlqHNJCi0pqsk+Fll5oXKFP/4sb7czB8lKdvH/1IYS2oNAcGuFCi+VyT46nLr3HWcpZwlx991PPu1IXFDNjRYXofrCJCQ33L9VFzrsS1QUw/bNGt2R5/7s6ji0/w7b9vLJZwcEd4JOQ4WWzWp8Ko9skkScCKRnwSZk5qUhBCxZNIaEPmtRfd/s/1ANgOvVnBPJ2AHejdhEykkD42VyW/7AOh+ro5LaGeFd0T38KAeI3N/HyupnUEZjFVB51gwKZFp/rGBdlmv4BP/1T+XmAesxLmo7IIyPdA0xDIiizRNJyz04fx2o09yxifWTKw0CILhoBPrbFcwff6FbhRuLTgpTm8gjcDx0QsM9lXH9KvFjEQ7ejKJFaf+X6UvYbSx2N3CGQ8CQOLHrAFGTRjliJXeLL8vyK6xXARHQdanUpAzr3BgT86rQlSObWjaHHXVN0gWKUR9Ipb1JXrzXsjrr5djmJ9xnilkke4bfkdAZHMNIWJYFE3UocNUXcKV/5p/okO2DXlGQAGJQWWwRMJYlOzdpIjAPNP0u0liX720vZo/k6apFU3CG+oJWPM5eh4mOWalitNphQP5nXWQhP5FfTJcqRGciuWs5QdQpRq4LxmLoG+CGCkPhdEnASjW0XjPNwqDwkKrMbOMH8NTtRi4KTCb8YatTJbhOXiraloqjpXrh94yIbWtE+KbdiFk/qiIvs81+pYqvfdThI2dp1GLAqUZ8TQaSQNtKKKaubrAozxaSf4VaixQVcGlc3lIJWNmEdLDjG921U8dviCPw8WJr9pQ0yIxpdTT+tSgeoexV40CUrZG+x9mkvpV/wTRYHo/QZ4YxJATYAPu3Ws0VX3Y3++R0y3cgBkaKNeqoLpt5ZjbJVR+9dD+taRPR5YZy/MZD48BM
 s+h4Tbd5
 t/qCBDrqG1UadYdjfPJM8wuB2xcasHTqHldwWIwECEh+OdLF99yBP0AZoYTiJAPrYMeTMFcbS0JTHpZg3C6zE9b6Jij3RmbnjviWkYSQWfn/4KRU8Te2dT7AgwFwakPcLbLqCcAbF9DxQApfHs+iv43Jiua7GAHdWRXqJoQrNZ/9W1drkAAOcy0HPlv4P1btfqFq4bAfjCkufAmskIAIMF6PI5AeOFjs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000d21ad6066216dae5
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 8, 2026, 10:07 Harry Yoo (Meta) <harry@kernel.org> wrote:

> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> updates after memcg reparenting") made the MGLRU page table walker apply
> its deltas to the first non-dying memcg to make sure they are not lost
> on a child memcg whose memory might have been reparented already.
>
> This implies that the parent of a dying memcg may have inconsistent
> lrugen->nr_pages[] until the child is reparented. The deltas are applied
> to the parent first, and then the child's folios and nr_pages[] are
> moved to the parent at memcg offlining, so the stats become consistent
> again.
>
> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> offlined while the child memcg waits for offlining with its deltas
> already applied to the parent, nr_pages[] stay inconsistent and will
> never recover. This also leads to inconsistent Active/Inactive LRU stats.
>
> This shows up as a warning in lru_gen_exit_memcg() when freeing the
> child (it triggers even when MGLRU is off) due to a non-zero value
> in lrugen->nr_pages[]:
>
>   WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2:
> kworker/2:0/32
>   Workqueue: cgroup_free css_free_rwork_fn
>   RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>   Call Trace:
>    <TASK>
>    mem_cgroup_css_free+0xc0/0x190
>    css_free_rwork_fn+0x121/0xfa0
>    process_one_work+0x98b/0x18b0
>    worker_thread+0x4e6/0xdb0
>    kthread+0x314/0x3f0
>    ret_from_fork+0x5dc/0x770
>
> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
> the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
> off at runtime.
>
> As pointed out by Sashiko [1], walk all zones (not just managed ones)
> during reparenting. This means __lru_gen_reparent_folios() will now go
> through all zones, but the reparenting path should not be frequent
> enough for that to matter in practice.
>
> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg
> reparenting")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org
> [1]
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> Acked-by: Kairui Song <kasong@tencent.com>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
> This was found while testing Kairui's MGLRU-FG v8 series. The series did
> not introduce the problem but patch 7 made it much easier to reproduce
> the problem as it exposes a new path (folio_mark_accessed()) to the race.
> ---
> Changes in v2:
> - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
> - Walk all zones instead of managed ones only when moving nr_pages[]
> (Sashiko)
>   - I was able to reproduce the issue (quite artificially by inserting
>     delays) without disabling MGLRU and confirmed it's fixed by this patch.
> - Collect tags (Chris Down, Kairui Song)
> - Link to v1:
> https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org
>
> To: David Hildenbrand <david@kernel.org>
> To: "Liam R. Howlett" <liam@infradead.org>
> To: Vlastimil Babka <vbabka@kernel.org>
> To: Mike Rapoport <rppt@kernel.org>
> To: Michal Hocko <mhocko@suse.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: Kairui Song <kasong@tencent.com>
> To: Barry Song <baohua@kernel.org>
> To: Qi Zheng <qi.zheng@linux.dev>
> To: Shakeel Butt <shakeel.butt@linux.dev>
> To: Axel Rasmussen <axelrasmussen@google.com>
> To: Yuanchu Xie <yuanchu@google.com>
> To: Wei Xu <weixugc@google.com>
> To: Baoquan He <baoquan.he@linux.dev>
> To: Baolin Wang <baolin.wang@linux.alibaba.com>
> To: Johannes Weiner <hannes@cmpxchg.org>
> To: Roman Gushchin <roman.gushchin@linux.dev>
> To: Muchun Song <muchun.song@linux.dev>
> To: Harry Yoo <harry@kernel.org>
> Cc: kernel-team@meta.com
> Cc: linux-mm@kvack.org
> Cc: cgroups@vger.kernel.org
> ---
>
>

Hi Harry,
Out of curiosity, in what scenarios do we actually need to switch between
MGLRU and CLRU dynamically at runtime?
This has turned into quite a monster, with tons of corner cases.

Thanks,
Barry

--000000000000d21ad6066216dae5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Tue, Dec 8, 2026, 10:07 Harry Yoo (Meta) &lt;<a hre=
f=3D"mailto:harry@kernel.org" target=3D"_blank" rel=3D"noreferrer">harry@ke=
rnel.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">When a memc=
g is dying, commit de4660898b7a (&quot;mm: mglru: fix stale batch<br>
updates after memcg reparenting&quot;) made the MGLRU page table walker app=
ly<br>
its deltas to the first non-dying memcg to make sure they are not lost<br>
on a child memcg whose memory might have been reparented already.<br>
<br>
This implies that the parent of a dying memcg may have inconsistent<br>
lrugen-&gt;nr_pages[] until the child is reparented. The deltas are applied=
<br>
to the parent first, and then the child&#39;s folios and nr_pages[] are<br>
moved to the parent at memcg offlining, so the stats become consistent<br>
again.<br>
<br>
However, if either 1) MGLRU is turned off or 2) all memory of a zone is<br>
offlined while the child memcg waits for offlining with its deltas<br>
already applied to the parent, nr_pages[] stay inconsistent and will<br>
never recover. This also leads to inconsistent Active/Inactive LRU stats.<b=
r>
<br>
This shows up as a warning in lru_gen_exit_memcg() when freeing the<br>
child (it triggers even when MGLRU is off) due to a non-zero value<br>
in lrugen-&gt;nr_pages[]:<br>
<br>
=C2=A0 WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: =
kworker/2:0/32<br>
=C2=A0 Workqueue: cgroup_free css_free_rwork_fn<br>
=C2=A0 RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0<br>
=C2=A0 Call Trace:<br>
=C2=A0 =C2=A0&lt;TASK&gt;<br>
=C2=A0 =C2=A0mem_cgroup_css_free+0xc0/0x190<br>
=C2=A0 =C2=A0css_free_rwork_fn+0x121/0xfa0<br>
=C2=A0 =C2=A0process_one_work+0x98b/0x18b0<br>
=C2=A0 =C2=A0worker_thread+0x4e6/0xdb0<br>
=C2=A0 =C2=A0kthread+0x314/0x3f0<br>
=C2=A0 =C2=A0ret_from_fork+0x5dc/0x770<br>
<br>
Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and<br>
__lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only<br>
the sizes. Move nr_pages[] during reparenting even when MGLRU is turned<br>
off at runtime.<br>
<br>
As pointed out by Sashiko [1], walk all zones (not just managed ones)<br>
during reparenting. This means __lru_gen_reparent_folios() will now go<br>
through all zones, but the reparenting path should not be frequent<br>
enough for that to matter in practice.<br>
<br>
Fixes: de4660898b7a (&quot;mm: mglru: fix stale batch updates after memcg r=
eparenting&quot;)<br>
Cc: <a href=3D"mailto:stable@vger.kernel.org" rel=3D"noreferrer noreferrer"=
 target=3D"_blank">stable@vger.kernel.org</a><br>
Link: <a href=3D"https://lore.kernel.org/linux-mm/sashiko-outbox-253315@ker=
nel.org" rel=3D"noreferrer noreferrer noreferrer" target=3D"_blank">https:/=
/lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org</a> [1]<br>
Reviewed-by: Chris Down &lt;<a href=3D"mailto:chris@chrisdown.name" rel=3D"=
noreferrer noreferrer" target=3D"_blank">chris@chrisdown.name</a>&gt;<br>
Tested-by: Chris Down &lt;<a href=3D"mailto:chris@chrisdown.name" rel=3D"no=
referrer noreferrer" target=3D"_blank">chris@chrisdown.name</a>&gt;<br>
Acked-by: Kairui Song &lt;<a href=3D"mailto:kasong@tencent.com" rel=3D"nore=
ferrer noreferrer" target=3D"_blank">kasong@tencent.com</a>&gt;<br>
Signed-off-by: Harry Yoo (Meta) &lt;<a href=3D"mailto:harry@kernel.org" rel=
=3D"noreferrer noreferrer" target=3D"_blank">harry@kernel.org</a>&gt;<br>
---<br>
This was found while testing Kairui&#39;s MGLRU-FG v8 series. The series di=
d<br>
not introduce the problem but patch 7 made it much easier to reproduce<br>
the problem as it exposes a new path (folio_mark_accessed()) to the race.<b=
r>
---<br>
Changes in v2:<br>
- Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)<br>
- Walk all zones instead of managed ones only when moving nr_pages[] (Sashi=
ko)<br>
=C2=A0 - I was able to reproduce the issue (quite artificially by inserting=
<br>
=C2=A0 =C2=A0 delays) without disabling MGLRU and confirmed it&#39;s fixed =
by this patch.<br>
- Collect tags (Chris Down, Kairui Song)<br>
- Link to v1: <a href=3D"https://patch.msgid.link/20261207-mglru-reparent-f=
ix-v1-1-b089a00a960b@kernel.org" rel=3D"noreferrer noreferrer noreferrer" t=
arget=3D"_blank">https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-=
b089a00a960b@kernel.org</a><br>
<br>
To: David Hildenbrand &lt;<a href=3D"mailto:david@kernel.org" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">david@kernel.org</a>&gt;<br>
To: &quot;Liam R. Howlett&quot; &lt;<a href=3D"mailto:liam@infradead.org" r=
el=3D"noreferrer noreferrer" target=3D"_blank">liam@infradead.org</a>&gt;<b=
r>
To: Vlastimil Babka &lt;<a href=3D"mailto:vbabka@kernel.org" rel=3D"norefer=
rer noreferrer" target=3D"_blank">vbabka@kernel.org</a>&gt;<br>
To: Mike Rapoport &lt;<a href=3D"mailto:rppt@kernel.org" rel=3D"noreferrer =
noreferrer" target=3D"_blank">rppt@kernel.org</a>&gt;<br>
To: Michal Hocko &lt;<a href=3D"mailto:mhocko@suse.com" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">mhocko@suse.com</a>&gt;<br>
To: Andrew Morton &lt;<a href=3D"mailto:akpm@linux-foundation.org" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">akpm@linux-foundation.org</a>&gt;<b=
r>
To: Kairui Song &lt;<a href=3D"mailto:kasong@tencent.com" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">kasong@tencent.com</a>&gt;<br>
To: Barry Song &lt;<a href=3D"mailto:baohua@kernel.org" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">baohua@kernel.org</a>&gt;<br>
To: Qi Zheng &lt;<a href=3D"mailto:qi.zheng@linux.dev" rel=3D"noreferrer no=
referrer" target=3D"_blank">qi.zheng@linux.dev</a>&gt;<br>
To: Shakeel Butt &lt;<a href=3D"mailto:shakeel.butt@linux.dev" rel=3D"noref=
errer noreferrer" target=3D"_blank">shakeel.butt@linux.dev</a>&gt;<br>
To: Axel Rasmussen &lt;<a href=3D"mailto:axelrasmussen@google.com" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">axelrasmussen@google.com</a>&gt;<br=
>
To: Yuanchu Xie &lt;<a href=3D"mailto:yuanchu@google.com" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">yuanchu@google.com</a>&gt;<br>
To: Wei Xu &lt;<a href=3D"mailto:weixugc@google.com" rel=3D"noreferrer nore=
ferrer" target=3D"_blank">weixugc@google.com</a>&gt;<br>
To: Baoquan He &lt;<a href=3D"mailto:baoquan.he@linux.dev" rel=3D"noreferre=
r noreferrer" target=3D"_blank">baoquan.he@linux.dev</a>&gt;<br>
To: Baolin Wang &lt;<a href=3D"mailto:baolin.wang@linux.alibaba.com" rel=3D=
"noreferrer noreferrer" target=3D"_blank">baolin.wang@linux.alibaba.com</a>=
&gt;<br>
To: Johannes Weiner &lt;<a href=3D"mailto:hannes@cmpxchg.org" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">hannes@cmpxchg.org</a>&gt;<br>
To: Roman Gushchin &lt;<a href=3D"mailto:roman.gushchin@linux.dev" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">roman.gushchin@linux.dev</a>&gt;<br=
>
To: Muchun Song &lt;<a href=3D"mailto:muchun.song@linux.dev" rel=3D"norefer=
rer noreferrer" target=3D"_blank">muchun.song@linux.dev</a>&gt;<br>
To: Harry Yoo &lt;<a href=3D"mailto:harry@kernel.org" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">harry@kernel.org</a>&gt;<br>
Cc: <a href=3D"mailto:kernel-team@meta.com" rel=3D"noreferrer noreferrer" t=
arget=3D"_blank">kernel-team@meta.com</a><br>
Cc: <a href=3D"mailto:linux-mm@kvack.org" rel=3D"noreferrer noreferrer" tar=
get=3D"_blank">linux-mm@kvack.org</a><br>
Cc: <a href=3D"mailto:cgroups@vger.kernel.org" rel=3D"noreferrer noreferrer=
" target=3D"_blank">cgroups@vger.kernel.org</a><br>
---<br>=C2=A0=C2=A0<br></blockquote></div></div><div dir=3D"auto"><br></div=
><div dir=3D"auto"><div dir=3D"auto">Hi Harry,</div><div dir=3D"auto">Out o=
f curiosity, in what scenarios do we actually need to switch between MGLRU =
and CLRU dynamically at runtime?</div><div dir=3D"auto">This has turned int=
o quite a monster, with tons of corner cases.</div><div dir=3D"auto"><br></=
div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">Barry</div><div dir=3D=
"auto"><br></div><div dir=3D"auto"><br></div><div dir=3D"auto"><br></div><d=
iv dir=3D"auto"><br></div></div><div dir=3D"auto"><br></div><div dir=3D"aut=
o"><br></div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
</blockquote></div></div></div>

--000000000000d21ad6066216dae5--

