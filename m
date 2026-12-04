Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A39C606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KpQ5zwZo
Received: by kanga.kvack.org (Postfix)
	id 3B0976B05B1; Fri,  4 Dec 2026 08:12:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 361646B05B9; Fri,  4 Dec 2026 08:12:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 229846B05C1; Fri,  4 Dec 2026 08:12:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EDBC66B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:11:59 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 84252A03E5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:11:59 +0000 (UTC)
X-FDA: 85506338358.22.0841240
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	by imf23.hostedemail.com (Postfix) with ESMTP id 82EC114000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:11:57 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KpQ5zwZo;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.45 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796389917;
	b=BlHwPfGbWZ31skcvUjERFAocQgUW1FUItJ2sZo1Wr2FkWMg6XJfN1Xltmz2LtclyZg5/UH
	jTPlt/SAvGc3JwLfpaB3iR4TTBz9KXPNlvE2lMlxXsFUHH3fwztl407h5DhA8/6NOzko1d
	FZqCZVgizA8/7fNxWbzYPCQ4b1TtClw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389917;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
	b=tHlv5j+/gGbk1phmwJZnoj4o9nSQRp1GGV3pjhKPR8pHil+1hCbPAwAgTauhTLBtzhGbUS
	VyCEA85lvPNmVhsJbN7GVR+2XVGFZy0RvvnqTc3w+QTOuJo0k9j6Eb7YufNNIYIGQYf2M2
	NtYsxld9MYZ7RD8Jmb2F9B3FwS61aDc=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KpQ5zwZo;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.45 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5255770bf8so192989166b.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 05:11:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796389916; cv=none;
        d=google.com; s=arc-20260327;
        b=dK0BdeXJPZDphcWl89bvyv2a3myb4h39tsL+7wrMLJ3RTSZgCk2DugUDG2R4dDZh1j
         zAcbm7NfLIDGjRl+swOCv7KKgr9rSxr022zypWB3wLTIPemvdzLwUjtg7mNSHMAeHoL1
         vVNOKFRnyCVkr2s8KWUJAEWPfGdnDJgQ/sRzmwHDV2JqCgvExArKddFV7/d7be7m4wCC
         dXncHWf+upgJRwEK6kH1dWUtLV1Bd95Ij4aeMlQTXJ0A2kNdEcaPrhtK6PRWv2W+oXlb
         81dX3+wwyDmtZgrP/wDbiXIKvHUvUuJutLfTwL73j9pK5oICUYDMZbuF0R4Xr8y1Svfm
         r5Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        fh=Db+84hsBIORCanOhmrtVCdc4E5c1lK4bFdIAtavNF/8=;
        b=FRn8G2GkbUX69P6VtEs46bdqBeoaFWQSkyagntlz/83pU6YjzBAMnSeJn1pUBp2xZw
         75IrJnbxikoLwh6A8dpfFMcSKhhUOYMlLKODcJNJxV49YIMTK3kvjpmOZWnm4E8BM99a
         OirT0mn7DW6tlWK6arXzDYunJm7JC72OHXZZ/D4S7iRVVoSnbUegg99CdDm9MVPFZaqs
         RfMhEkC8Cla3sWXqyCH63OXAlCf82+Ze0o0U+hILlSbn7nNdihpRxek+5sxqyrp+b6R8
         7bBAbZT8v8/L4qNhGz88lq+s5lArfZvSTI935f49l2DFRxpePGU6ll0Pi+joIL7ETalQ
         2msg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389916; x=1796994716; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        b=KpQ5zwZo0psVZBE/ER4H05lKOR3BYyjBQgSMXkSF/j2WQ4gINwHsGpBsFxe7Oc+Ate
         KjKF3bLhS5mS0m9gIo16kOrBsgrTb9MeSdG4ZM32BN/UXbFSoRb5bCvP5JG0i08c9ciO
         hDz+CQXIQvP7acgbaGoVpsng/Y4YgFs+lZCf52f51UNu8ZLcxcjScQHfILytIev0O7oB
         kchwzWaF55llD/HeLqlRh6E/uNqidZWYn4GZTVkUKXg+yLpr5/LIxlL1I82DE5RV69fs
         OwFOZuMMu/ZZCh26GnZTdnCgfp4KarzWldlt+r/nWscU+Ig0shwpxx5I0+qO6XZ2sy9k
         YsmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389916; x=1796994716;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        b=SKiR4ryX9nhY70x1oSsy1bf7XdJinEhtri5wSVc+lMVS1b03+SzfJDqXbWmPnyAYJk
         WqBB8HBPCSNY9C9V8KACFtin4Nwd03SfWv+blnipyNvkTpgigmxt9aLwIYq9tOuaynB0
         z+Dg6QrR1hIj6J/vJGTwj466Wstc7TXaDLKDKX2H8JX3p0K4gUkaWb0vY61TUYuXf+90
         KtKZHTNuactrOFEZeKajWBN7bTaPAyo6GLXRm4u01tSeitG0fRUBH0w8syYbx5fMcM1S
         YENvhIqqqhzr05ew6jHEyyMCudjVZ+pWEbPesEaIgV62y0/rZVWv8I2wOVAVCRT2W2DI
         Fbzw==
X-Gm-Message-State: APuU4Z94RFtBjhYa+UfEqdVkcoYT8smp4QnyH6Qutn4hZasfwU8CH+Z+
	ezz/Bp0LxY8U5NVsd8MsxAd22h2lMEwhyb86Qjba8rXee3IiD/r52lHGbd18CbgnrxGDVRlkUys
	s+tq6n+Y1BIgVrkNQHA5qUDhOUYoMrFo=
X-Gm-Gg: AZFdTZfJxMlfF8SalsVS9bMW0FuuPW19b4uMFe+rh9ylUfVxbGy3yo1LJXG5LmGoZF/
	LfOOxzyVLt33k873KT8comT7Tsm8PNWVh110MmLpvghPQXIa/g9TPsjpDieIJaRSBufDWR3zKQH
	WdTUDsz7EqJ5ACMdjCc2AD6xgbtFLczbCRVOXnaX+H6ZIPlnwOWSYoUoYqNSp2HalQuWfy60mEz
	ZFe/+Q2i9z//OE0/7kq+R4CMmGkV4SZcDoutIm4LftjuXA7gXGV7cmEcqw7R3lZKLr/BufNN7Ky
	tGeNHDfesqWn8a3hlzGjJ7cNNBemepFZTgjtvGeVsumiNqsIIG29NtPlx2+oej/vcx9ZEb7pmwV
	y6ATszI/WKr8kHcWDxSVxoCP2ZkD8dJJfhU8KWbH49+p+3GRhRp/r4PbC+ShrioqBK0UE+PM=
X-Received: by 2002:a17:906:4fd3:b0:c51:9b3f:454 with SMTP id
 a640c23a62f3a-c52624a4bf3mr135822166b.18.1796389915760; Fri, 04 Dec 2026
 05:11:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-14-64f81c876c15@tencent.com> <axKudfuJamQd_i0G@gremlin>
In-Reply-To: <axKudfuJamQd_i0G@gremlin>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 4 Dec 2026 21:11:19 +0800
X-Gm-Features: Aa3M54pR5pfgRMySiedf1Px3VZKM0TAYxcYquQCrfsEIjrxldzlHG5L2JDRXuLE
Message-ID: <CAMgjq7AZDLegZRjEXNkBEw9=33Tp_qbHbTPdN9GYDRdRXvDaQg@mail.gmail.com>
Subject: Re: [PATCH v8 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Gregory Price <gourry@gourry.net>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, 
	David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, damon@lists.linux.dev, 
	linux-doc@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 82EC114000D
X-Stat-Signature: 9kt16m3zapr4kpnd4peibbde3ike4tam
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796389917-538987
X-HE-Meta: U2FsdGVkX1/6wsfm8RPg7JdImn3nhJDGixmLVAU40xoVMgqz82MZabFSD2d/zd0WNYGdO5Tz4d4O+sX23UsiKNYLM7gqdmzZxDEw0/R+MpNkNqx9HGtwLW2HsvEhlVfoNg2UE83p8wlwQ/JD1dt8NzzOoAYxGLAwGLGWHYExEPaP9GABkU0UcQiV8XlFxezj2sZLAJ1jj5SbB9LyiOVSm7OFvLQjE0HPUei7Git3cG0h1CrtLgHEp3uN0Qb0YnbjGUATZcQYVZWhtXC4JBFaSwCftpttVqdXc0psA51ccmGYP6oxk5l2cMk2rFnISE1oFk/Dbl3RSDF2hww2n3UIGhfN9sWVw2+WN53ngdbbHeGajjTfU2oFBQYJePI12aovN7DWlPqO6agLzFXE6Q47pFZrLahd0TY/IYTLk1aCrYZP/ZNr+iDHgVtq/7h9B+zjPqiFYV8+QW+jXlfkQb2IHSzG9KYc1vZvhJCKqjCCKDizilARJxuHLSnje2d09k51yM58bSVSf5+4CcBtnZZ4g8y0UL532E2QjYzl6Yw6yoZr+QZDCtW+Ub1ClaJYXybLjugUPQT6wYUfLScl8RqGyq9SCtiFFMVPlIzT+D18KRQyWxD4UNwOQOtsWwPdgPnnHh9FRdU+sIzMhfdylH5NSDyxlDJ12CCX6qH+d0nvdNKF4iOrkuyZPvlhNFkA2qCJNYCK/REEfduggk2Ho4l8+Ookh1N+WAeTl+84M61SweogPvP7M+1HU3/bBdqXPXvNc6XQsD2B+C4cCc/n0AYgQtYS+jJWrgFR7B+DMpdwUn06ug9zNGVRqBg+gnCjxy40tMgBpSK/sSshw5PRRO1ZZfQBZoXq5P2IcAE+plMWOIMgFqAxnAXHCZ4MmQEI0Ge7YaN4/t/NBe9nlHS9q6QUt2i++uy8dI+50DXeUBJuFuQJv8PkTyrOM+jZKzSbt9zDQMRcyYzRoTZEQYrAeam
 YN/cML2W
 wodpQy1OMeVpTFQI+j2jrfQS7gNLMNSjT2sjZLBgoMioGp3mA04qj0LQhnrcYB4MTjZI6LXmxbnf3IRdOobgkocpreRuaPoj4LenBkA4rDAfeEvzK9O+IyrL0ymmH5YhUXW9UVEb7yC2SEML7ruhDnropcjBWsuV7L3gQIWm3qotWCuUKtVAO6wI8x9NIPYBxwj0JFoSught10yTUSK6AW1Jgcz2sUDuvXZhBtZ+GkWWv3hcWPC4SzsJ/Y/Y3pD2UkgbOq+VhWF0xg7Y5CmDvBX1LBxXMZ96w+GiEw1Fu3fykHsjxgK+DbssZcsejAKRP9hZSqBn2Xb2INsn/qaQKhU2DpLDeCVXXIaWy722W2Nli/FI3wU8toL0eD2c8kUdiSqjOSZmFif8hP+UmDvuj6DCVh2SX25i3Ytq5lSu/QZKDY3e4osBVoZ2tU0UMGUrrw9nYNu6CoWhToWZEVnAb8Qd01NU11z3/qDw1HjEw5BLPhBh92y9zTRqqN4GBrCZ8yWWEyGIWfmvRx5o/R7QRdMmycK3ZKtvpHOjgQHnEDztD7rNSGRz4Fe/hjNq04VPKiuwKtutM5/u+iA+p7ltJ3Su5f+RfWK3BYc7WfZ+3xkGHdAHROYJKbpie397WIJSryY4op19wi76jID8N91UxhlRkc/ivsn2ClUWTjIsgdl/Bd5vmqCiyD/KSW+KWQ6FO3ceq+Us7oIktf9IR47i2Z/sM2IGg9uzJo6H/L70q80i1tCq/X3zQJMgAoX7V7lbFk2D4r43hAseNM9BJMbxZP6SirpLuRR4V1+YhjcDMQH4RCD6C1P53BQ1aHxSKVPB2Na9B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 8:19=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Fri, Dec 04, 2026 at 01:02:45AM +0800, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > For the active/inactive LRU, madvise clears PG_referenced so that one m=
ore
> > access is not enough to reactivate a folio, and keeps PG_workingset on =
a
> > folio demoted out of the active list so its refault is still accounted =
as
> > a workingset refault (PSI).
> >
> > MGLRU keeps that history in the folio's refs count instead, which now
> > lives in PG_referenced, PG_workingset and LRU_REFS_MASK, so writing to
> > those bits directly corrupts the count. The two hints want different
> > things:
> >
> > - MADV_COLD resets the count in folio_deactivate(), which also requests
> >   deactivation.
> > - MADV_PAGEOUT clears non-workingset refs and caps the rest at
> >   LRU_REFS_WORKINGSET after isolation, before handing the folio to
> >   reclaim_pages(). The hint marks the folio as cold, so the
> >   eviction shadow records the capped count and does not inflate the
> >   eviction/refault counters of the hot tiers that drive aging, while
> >   folios at or above the workingset threshold keep their PSI
> >   classification.
> >
> > PG_young is cleared for both LRUs as before, so the referenced walk doe=
s
> > not count stale history as a recent access.
> >
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
>
> It'd be nice for us to figure out a way eventually to make this modular r=
e:
> reclaim backends.

Don't worry, anything that looks not so nice here won't stay for too long :=
-D

> The implementation looks sensible and you're breaking things out sensibly=
 also
> so not objecting to it though :)
>
> Also hopefully Gregory's rework of the cold/pageout bits can make this ev=
en
> nicer (I realise I owe review on that, swamped etc. :)

Totally understandable :), BTW, any spoiler available for that rework?
I have quite a few ambitious plans for maybe related parts, mostly
included in the cover letter and previous discussions, hopefully,
there won't be too many conflicts.

