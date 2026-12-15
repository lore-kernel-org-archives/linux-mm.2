Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E227F606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 18:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1u1eyI0
Received: by kanga.kvack.org (Postfix)
	id 0A1696B00EF; Tue, 15 Dec 2026 13:20:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 053496B05B1; Tue, 15 Dec 2026 13:20:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E83C06B05B2; Tue, 15 Dec 2026 13:20:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B35FE6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:20:37 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3FB5C1A0C91
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:20:37 +0000 (UTC)
X-FDA: 85547032914.18.9468677
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3EFA91C0009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:20:35 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=R1u1eyI0;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.182 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797358835;
	b=7Jty0exGOjz1S8Ir+vesr1Su/j2wtdE6SYA2cDnlQcatxigbEoRZ+3wjTXUG46LfS2XoUo
	08MBuWWPayBFvI51hR9DMGUYFkP2TVOGIO69pULQgY92+fJv5glXXB8hUEXp4qdKCuOPp0
	TPJ6PRwLYod5vsc/qHGqvj8BO0udkJk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797358835;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VC0ppAkUokFUjHpDSUTR6zrsAcf9Mg5RTfSp6tC8hg0=;
	b=dsUcL4Bb1uI75mp6QGK2IKrzulN4sEACH9/99rlmvCnPlVWSSVCFpulVYZ2hi6JjviY+cA
	G1YhZsl1Gn0igoEBJWw2vDERgeC0K6Qv7GH+r4UUL0AB5bmB3HIGAyQBKvvTvQcF+WdYmJ
	GUsKl0StSrlpR9u6B6QVRKOwASv8JLw=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=R1u1eyI0;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.182 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so691277b3a.2
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:20:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358834; cv=none;
        d=google.com; s=arc-20260327;
        b=hBYLRv+NXDEf7QbOP3uveKTx84wtlS+Tf03yMRfYNxHjgdJuflMZdyQGaZ7R4wCMjX
         zbTUkProQAAVN8T4rGDUmIff1z9DcSY/3WZEPyc8S24ZLAHyHS1bVvjKlzajtxzjv9TV
         ycPibJaS6lc5Pob0Wp4w3xdczjLrVfxb+LDyDhY6wrjRWKulRE9KHgjb1RC2gyjphnTU
         lJfwcQzgFpIottJxEUMRCslQaeEWkddSOm3h1wbiZWkJ73b17zgytLZN2smV6Sa8GXFU
         +Y0enuPjcQ7Uai63Rx56XMBrC4ofPsOT0+6UINKnGOgf5HQOO+rQq1WEW4czt9jtHYuh
         vQAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VC0ppAkUokFUjHpDSUTR6zrsAcf9Mg5RTfSp6tC8hg0=;
        fh=i8ZKa5fTWRF4AAqS8/0JtBie1VghAZ58aIhfcwn2XXY=;
        b=V2zeFkm3bifPJVVefum3irF2IO8UALoQ2JEM4PFwW920ap8S4vJlvEPJLQdfazA3YZ
         hPhtv5yGehOq6AK2TgHmELYir4Qmi05TIKmLIv0qROhQ0JbULg2S0FcQb0zGADFvd7ri
         6YFKxIokVoYY2NX+s+d8GmUvs5NHSca2MtVM1ROJJSlfz8oJDt/AV+vVdl3yzzJI5L0m
         0WZzUS6+1+bbwloINQl9yD5jaa8JdX3vM2YyQw6uOAo8o4/oEmKY/FhWxVUsZ2i6hXjA
         aSvMiwvqoIwoA2yfSvN381wCGiU+MCegw5CA0wYo/ytX/BlakMoEhpuyW1r2qVUluTCj
         YxmQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358834; x=1797963634; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VC0ppAkUokFUjHpDSUTR6zrsAcf9Mg5RTfSp6tC8hg0=;
        b=R1u1eyI0l3BOzyzJ87eypfsI5adKJ/zMcLVYJCGQBt2awDbYfJTff3ICGWVeX7F5OT
         mY3jtyriYL65hPoxsP9ZJg2sEod5Chq85EGcpUsUh+tH3k8URnE7fEha304jzTxTDu5E
         1/wKwkIkI2G2vJnrQ1o9ysdXKOmiprDBs3c6t71TCTbSzQ0Ig3h3AwzHmY+29sZ58zj4
         4zPZyAkZYiwJWy59yCmo8/S3TNv3nq/vZafwB4ioO+d+T093qIpa8EjprLjxC70xCLcx
         EkKOHRNd+E+cWRhf9x8B2XKVSeG59NYP+V0VfJAHx+TCaWDEkc+h2psNrCMmUmasjoXG
         2DRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358834; x=1797963634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VC0ppAkUokFUjHpDSUTR6zrsAcf9Mg5RTfSp6tC8hg0=;
        b=cZRAovVZDuZSD5eCzHbYVkuRUkatZ5Pk2DAfctncz3imKfw/l/QMD6hheTxtnFk3qr
         bgFE09pk+tXv0N7vV/ZgI0D13+eOx4AE6BmB/axUjC/Szt9HEsqSEq1Q+UuaIrnuDlRk
         KWGYyofhWLZY+w0Gu0/h+ICCbyh7sxAK/lxGWa2xQMYo0mHrtvqAQymsHpHPOxVtZpHU
         15s1RK4L02VDA2FvWJ01G0fKF1lg8R1a390gmGsrzeVKOKzI9kPzhBJJoEo29+p6xJql
         EuZhmLDElICU76ePYWcaCScgG+3KfmOcfGfrPguCYH3/uDkKA316KlEpYg3TB0QNE7Gh
         PgCA==
X-Forwarded-Encrypted: i=1; AL+hErHzkozyv6e9iPgh7Th7+0Rj11L5j2mZJ/xTMGtx+89fcZEOiKnPKHT2UAChiv1LzPZpSMRRAeE92w==@kvack.org
X-Gm-Message-State: AB4q+uFR8NnGUN/tagkWJgN+TN1+E1Dxt8SukIOPudVIQvO8L+Ftji0i
	zPBBP2KkuF4dRmjeX6/4McEBIZSLuHo6TDsBBceWIjTS54Vf+u1YpVR4rzc/2ps9qYXelioFIYi
	7uQ0UMfZCHgaOWQiWbLrd96o87bGALns=
X-Gm-Gg: AZFdTZcG8KhsQjuj6ZcjmvbSRtWqTTxGTTEOQ1AapwNcpzIo6NXgUd0oFuY/ztJlEX7
	Qx0ZtFpVjqM1AyM7+Fnix+hUBw2EalBCqd9lsbYjb/HuU5ciFIph2OEirHt4ZgtzLpvQsBrqlJ6
	MYUayfU/7QGt+J7Rq/KXqhDmIZm0BEglv2130WOIdY/yFAN4H5dOO4jP1ZRkW56UxMS21zDP9W3
	HKI4GErN1fPQJSf4uvKahP9/Yjg3jyUY49QLeTftTAvHBzc6ML0zawmCs+KjLWKSHB6Dvp5T5nd
	/FjN+ICo7AIGM+JN8APjBZFkLwWoQWe1kTXW14WFX3ACEti8zsBE1dWuaifAItAt0yp8F3ASWBm
	T5kFjIZ3STgrCfsOimf0+ABp4mnxuppl4SL1ToTJfNgJ8uHFGZnBS+2A/x2xkjjttAYPO5Q==
X-Received: by 2002:a05:6a00:3e0a:b0:8e1:3ccf:bc3f with SMTP id
 d2e1a72fcca58-8e9e6de670bmr8301015b3a.1.1797358833906; Tue, 15 Dec 2026
 10:20:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211141555.1093608-1-alex@ghiti.fr> <20261211141555.1093608-4-alex@ghiti.fr>
 <f783433f-e61e-4626-983e-52bb243fe49e@kernel.org> <CAEmasaVA2Q-Qffk4+WRccx6BxfWSgTbub-U+sRPbmSdsBoA2pQ@mail.gmail.com>
In-Reply-To: <CAEmasaVA2Q-Qffk4+WRccx6BxfWSgTbub-U+sRPbmSdsBoA2pQ@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Wed, 16 Dec 2026 02:19:53 +0800
X-Gm-Features: Aa3M54oOXtHuYE7uAYh58zY7je7ij6ml28hn79ATyIet72oruanBbgiePpoxFm4
Message-ID: <CAMgjq7Df+VP39HdY4Eo=cGOdY4cPNP93Vq3PEviqvM0wLEHToA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/3] mm: swap: preserve the shadow displaced by zswap writeback
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kunwu Chan <kunwu.chan@gmail.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 3EFA91C0009
X-Stat-Signature: rjtohnp3u9wg9reoixyknsn9cazw673p
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797358835-770689
X-HE-Meta: U2FsdGVkX198p63z3pLnmC7z4EiDcv6KbJ+HkAQmgwCcHpi1BdwuWvPDuS4g8kggvRJ0WAuxr3wpVmKyHEgaf4jBmN60pd5Rc47uHZcaFbdB7VduYJ1pRgL8M3tHAhRSlylkgTwclPhl93JwnvJ9EXW3w/whmbu0zAL2BnyQ/6XJ+bBT3Gr8nTaGbHAFIvwS27ioLTwL4yoVDwoaW4E2pVBXlQhB3Q1N4+MET2ze+yA/CJet3G2+27NzheH8SFl0f29BfbyygutPojXbvPq7JUB8kY7jf9Loh0VCW7y4bAJb/xKnfG+6ntWsdqNPHRYd85ORcZG6+Yv3Ft/wOkt7cP5nodwJTettyWEJ35CO/oxLr5wQ8y698N2ZBgKikW9bXJbn6FzZ+MPoHUByTNBosJUmuNhW0MmJ7kkP4ewE2DjIzZ0n7jhYD+PzVQM8uAYboaNtz+4xMx7/9ctPZYY+UvmTS9dwLXCX2bYA619+DLIVdH3dgQUExBY+ffMQl3N8TdMne5mf2Na2jK3UhvRJyYf4CGo70hIYNog3+/6KmDJ1PMbaY5EBn7sfnLk2LmZMED48o3OiqvyJHgilz0eCCHo5Wy8euKg/gLR6ockGbDsKWSjs96OSBuge5Mxz2Im/LVNoPUUAqu3CdJ52wHjdtvxsFu1rX+JQsIPxVhhC8MAZzIv3DkmNwfYuMjF6tX9QrpDphPdBptVZbWDfjXgE5nmOn/SXbgeg4Tgx6oGeZA+Pb6z7GCek7t4mIO7+/uvAtUhU93wG98zA+UguS/CKfUZ5v0VCsz8GS10M7SEdLwMfY6s1QbmGpQqEYzvuhtCJS8kGy8rCfeVr+7V3TJgBT/q2QydAE/RZnPJi1jKK2RZLpPUIoe7rgIUjmmBjn9uFMhCcUQTpJxbUhfe0c0LIbLp4G2h9RxinNvmm4rIYwkmeP30dJopYiMzuqigQuNdinKTpwqz1Twvy+KXvREO
 SHZbGXUD
 nB7zutwBzEkpjBB0QIPKVCe4VyOF0vFMSR8YXqmwvT22ssvTGDSGmh3rKYQWVGuyNh0np8FezDKRVbk8Rh+FrkKxju25s7oajPsD9r4UGV/Mmmrh5CH/3G9ZDI5IT02z9HAGbYeK7EzwSdsxGAU0Qij4Ch93LPz44sPNOHY5bOGBVhSMTbCohHdZ0egg8KguPIdU23x8SuyjhOYcxh7yp8EK/Gq07FOfki3zCRcNg8MFBaEJczTbYF7EhHA136jvXd1Qc0qyQys2gCQ3QdOrqw0wJNvDRl6xDyMcNlbA3rX6D0rnhaZ7wzEIDsIN8FgCs96RiPMb0tUYfZg7pF2D/pvl3DFidxKvssBDTMUMLeip9BNIBzCuWWblGs1ATDmBroXmkBq5ox/coX+2TfOJmHggHpIvGEu/3Qvuw+ZuY71nJ3b1ORis/Zmr0d+ZKfWVR7XQt9tFIDrarkEj92mfyY/0PRuiuHLnFdxv5EQVHGm5mByEBO8m2pE8kIkugzuetlKpFlNcb9DdKptEcB7PMZorHJj3Xq+8//9/1fMlXO/RyYFNIRAR08p8Q7PrGAgyNcoGGhYKkNY24sTJp5bf8Ea7TzNBsjvYMeMoRYZ8Y9LZ0MkQv8lARFqygdA5D11B8TCuydBWFBS/9qNYTyu/pN3YvPw2kGH8x3TGoRWx2P6ZK1Qvnwon3AAtL6V7slYvtWwbwjGJsLzk9ewibMU9D0+1Y+H1oDM32fUqYS3n+E3My0f4N31l+u95O4InNUC58W9izvztM3T1Ccj56RpdrmzxgJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 2:59=E2=80=AFPM Alexandre Ghiti <alexghiti@meta.com=
> wrote:
>
> On Sat, Dec 12, 2026 at 5:43=E2=80=AFPM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
> >
> > >
> > On 12/11/26 15:15, Alexandre Ghiti wrote:
> > > A zswap writeback buffer displaces the swap slot's workingset shadow,=
 and
> > > a new shadow is minted when the buffer is freed, at writeback complet=
ion,
> > > or by reclaim if the completion could not free it. The slot then look=
s
> > > recently evicted while it holds cold data, which is why it was writte=
n
> > > back.
> > >
> > > Keep the displaced shadow in the buffer's folio->index field, which
> > > nothing uses while the folio sits in the swap cache unmapped: it has =
no
> > > ->mapping, and its swap entry lives in ->swap. When the folio leaves =
the
> > > swap cache, give that shadow back to the slot instead of minting a ne=
w
> > > one.
> > >
> > > But folio->index of an unmapped swap cache folio is not always free: =
a
> > > folio shmem swapped out keeps its file offset there. So use a tag on
> > > bit 63 of folio->index, which a shmem file offset cannot reach on
> > > 64-bit. To make room for the tag without reserving a bit of the shado=
w,
> > > i.e. without requiring that its bit 63 is never set, store the shadow
> > > shifted right by one: as an xarray value, its bit 0 is always set, so
> > > dropping it loses nothing.
> >
> > Yuck, abusing ->index this way is really disgusting.

Which is also why I did post this years ago :P

> Ok so what's your take on this issue:
>
> - should I find another way to use ->index?
> - should I use the zswap tree to store the shadow (cf previous versions)?
> - should I wait for vswap (but even there, after discussion with Nhat,
> the issue is not easily solved)?
> - should I give up the shadow of a written back folio? I mean instead
> of minting a new shadow when the folio is freed (as is currently
> done), just leave the slot without a shadow, so that the refault of a
> written back folio is still counted but never activates it.
> - any other solution?

Just a idea, can we give folio->index a real value when it belongs to
swap cache mapping? We call them mappingless now, and we have
folio_mapping -> swap_address_space, make total sense to me that they
have a real offset pointing to where they are within that mapping
(swap mapping here), just like what we are doing with folios in actual
VMA mapping / File mapping. And no more magic bits, actually we don't
need magic bit to begin with, when the folio is actually installed, it
will have to reset the offset, right?

