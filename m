Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CFFE606A336
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YujXr9yP
Received: by kanga.kvack.org (Postfix)
	id 760466B05B0; Mon, 21 Dec 2026 05:49:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EC796B05B1; Mon, 21 Dec 2026 05:49:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 564446B05B2; Mon, 21 Dec 2026 05:49:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1E9CA6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:49:34 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 74E2D1A095C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:49:33 +0000 (UTC)
X-FDA: 85567669026.11.457FEEE
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	by imf28.hostedemail.com (Postfix) with ESMTP id 88305C0002
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:49:30 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YujXr9yP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.222.43 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797850170;
	b=OQpcBWQME/zUsJtIFeyCRKS4xp9xe03yV9z6MBgQGIHqm3J0ZCtdevMsXI6oO0lhDeawu1
	Z1uEB1VPGT770DiFE6r7Jcsi4/AD91yEz4zN+fuZaLABu1LznUy1H1RU3ZjJnBi8tSq7Eg
	wbolSV/uqPe1nxb9ItrN5819ajHEk7U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797850170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
	b=et5nclLcMIrLKgJm3PGNsgXnzJ6e6otVkon7aa2FcTN0/AmhqKOkKM0mElIqtXXKbKP6d6
	ph99htkl1/LY1BPjXa1oo4jZtk3RdWNWfr2H394L2TA+OUf5Q9nq7plvwdafpmK+gr5atp
	5z3YmWEFmoNzAHplA+s1Z7RLe43shTs=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YujXr9yP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.222.43 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so2099632241.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797850169; cv=none;
        d=google.com; s=arc-20260327;
        b=T9t0d7eeOu9qp7vguuR0+rLD4sQB3ka2KiHxDP9Nku1Ef4lFn8zJc0IjFzk0CFe/Tv
         Ps6pFtpKoZJcX7sdB2/7t9n8h35ma9E7+eDhQvHLl7mumXdHW65XaOWHsSxYqOveTI+K
         /JySNHpf+K81cBnNJglqtHPtFfoi9MjP2wr3BPUd89J7g0m8XZ7btwezezYFMsPMT5lg
         CKT5CXdtmvqWJTafC+Yq4wXWSsU5cN/A/T8yozJp+ap0Q7Ylu4D4qhgs27GciXgDBsWU
         0Iy5YMLNmgvT1DNuqDCftmi3O+efmkNbpJUc+rxfOIrIcvw5Dr6HQqYKsZNNn+zuxQGP
         z3uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
        fh=4xa1+lAqdWKFkfFUISNoXTDNMbhfYvnd4HlgPlld6q8=;
        b=csGi3xeVDbhV6/ukhA9wWScgYLqKQaTpIjZwkAdUhpOy7q1b9z2exykGNjsiKZjNzW
         nXHuswvGtKrIMk2Jg/1nBGI2erRus4TW9O+VX5Hz6CTq9WSvdI+yCryB2Y2nodZegEpZ
         wuP5Ls1W+Cpt/H4lMM4WBTcVUHC1v5zVwNrAJCOR1FUOn7qoXOojfzR4whxvg8lGiEyp
         j9MFSjZFYsMIlF0OZtxkDnYl6NhC/HYWpNGIyOcydwZakO7X+GqGcfrjt/TXkQkAyKzh
         glMfLCfQc15EfA8d2+a0x1UqPRZtfpSzaVMMD28NU64yi6Xg9kj1S1qbYiAzlLrIo07w
         qTIg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850169; x=1798454969; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
        b=YujXr9yPaRqJBHSrliznFhC0VrmQSq70ZcuPzNFRVGHsQrbC5nFmEGjcWs/A+Qap2W
         4kAUWp6Evb6hzjji1E0PejeCkL2CxvGFydcyJD7IVTRwUyt4mcAgGwtRvSpdcS9+Ccnx
         kYk77eeenSAVEItGP3wsZNAnTxZ/0MTSS2fBp8/ZtJJQlsN21GURISz53IzgTgr1xtN8
         lK1JJdfISo9tOhknB74XxqnEWzkGbn42NhqR0b8s2oSH60UO8EEHqNa4E9ZzD1Jc/ccw
         W6qjjYWpWoth8Zf5GYnH5wOvXkZTYh9WTRPoAipNHsyNXqgdjcmBBXjubv00qjsHrrOz
         JCXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850169; x=1798454969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
        b=iIoBh7cICSsMhqZ/9lZG89Vqr+rM3H70zAVwOxr/vGj31X/xmdsO8K7daeNgXsRZSd
         3Xg/RPhMKE0wKGGIGC3aiLy1LH2g0suMmmksDdm6ba2eZiKIvOm1L/EDWBDPjwPh+gtl
         gngEu6VmfMFFG2NFZ8ig1qewiH/W74fhypKWUVz8zN3Ldqq7ClL6dpnDgjkHyAIPlHGL
         2ItVfHVMQ1R0ymguKeiTg/XjoWureJ7DAd4cCeFcI7UKM+hMw1V7XgqrRkr92QdQZZXf
         18n1VPohnWjN9DZXO5CYbmnEqssXDa27xZok02RtDY5l22ST6mMfrwzVieCAPWEv9jto
         +/Jg==
X-Gm-Message-State: AB4q+uHbArwrz67WF0BHjwxp+SGBMvFaIfN21VMqfymdm5gThfiS8e+x
	4C4U7yu1EUA5KSm8TabvfqgfRkQQNK9wHYyR47cvRGegE0lFOtoSxFbNUG1wIxx8/onUBHaE1Z2
	jbFDz/uDKXUMH6Y14X7fgXxr+tsvIhzw=
X-Gm-Gg: AZFdTZfLc6xAsj3WExEmvTEnMDGkqMSYovyv25F45hlThWuypldWxN5D8FJhnSYEyXa
	BL2yQ5PSq2mC1ZBxfxGQIsca3w2TAbOpw+dZ5U5is8sboSJxh5EdhyKmoK9mS9FTsbttftNahdm
	805wrNqIQQwj/amXYjizon/P7aJJF41/+Biw+T49DjXWwVPHYhW7Sr3HXw0i82Hz+y/DK7Jp1Qg
	7snGULn/doN7MJhma8elzIe5p2Y5u2rVasjH2Gh38VBoX0BmlLuszGShGFxjx66MPkF2rjBxkbg
	Apbh4r/6J7q9Hm2mAE1V9dHqM8E1vXsKTKw4VeYZTQ5qb2BS+weC9CTmhT4bqloWkJ4iWrCSSNj
	Nv4srEc/MB6h+s5XiGg3UhKik19y03PGOKTJSqtIzMZomCVdF6vQPOP9pnM0aFFbA0Tjl/wPQpM
	gfxVccT5l9n82CfQ==
X-Received: by 2002:a05:6102:390d:b0:7db:19e5:c9fb with SMTP id
 ada2fe7eead31-7dd908f872bmr2017074137.17.1797850169376; Mon, 21 Dec 2026
 02:49:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114-swap-thp-split-v1-0-dfa8d4fa448d@tencent.com>
 <20261114-swap-thp-split-v1-7-dfa8d4fa448d@tencent.com> <ayL-8uYp7GEgUpL_@quatroqueijos.cascardo.eti.br>
In-Reply-To: <ayL-8uYp7GEgUpL_@quatroqueijos.cascardo.eti.br>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 18:48:52 +0800
X-Gm-Features: Aa3M54pwka1BRhOMioWiiZ_Zdb7YwVK_B09Gx_Y4L1Y7nMMxZ4EcRsoFIOsDPYg
Message-ID: <CAMgjq7ABYGShx0HcTS2kYeFQ2XVeoQEOOQGQyxjpCiOzH3x3kA@mail.gmail.com>
Subject: Re: [PATCH RFC 7/8] mm/huge_memory: walk the after-split anon folios
 in reverse order
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: linux-mm@kvack.org, David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Matthew Wilcox <willy@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9asa4boxyhecb9tqzbjanr1osw6zoyra
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 88305C0002
X-HE-Tag: 1797850170-669321
X-HE-Meta: U2FsdGVkX1/wQJNbdhIg2Z/fTDeB3t04/JXlitxDiFVqLzJjiaZsHXJBxUqMgw1xqtIjlVOQl9Ex1oGOOdemyPzTuYni7uDFcyMd5nI52+8ABL+m0B6YpZy3OF1vhAO1qYkbeLYGLGFRxXbI9DJlsXQ5ImU2sbbsplxRVgsASRADcZfEpXMdLDzIay2VLsmQAfbw2zXyd8hPOB1VdKOzWoTD1ftxwkhqFcYFWP8kUO5v8u+ToqlUJ8+22iWhaBT3zWet9Tmnstpxhf2cMl6QzkmbJko4B0fu0cnV3oYzI2Gub/GDFfyzS8ktlXix5JTK00ISWnizAI6Ulkj8q88yfAT2pelZWhoFd6EZkMjWqjvIaGcEMEofWA/mqN1R4E9nahjIdvtHF/AcHhFa2D1ubz4PPi7+xWx5BxJVVIKE93edt29wYpWw9KIkwsU9awZp0WlwjMpWsIhAMBzgcDoO6rXw0igA/1qT6BgvP1xl+J4lUlO9BtE+iWu3iBaddp+hL5Cced7F1QSF2HZvvMpashSnlQHixt9DfI3THicoZcXIPt/SOR4h3hAs/0ZzQ1AckFFOUVUPOIVRlC8rzU4wBf1rgnT68iklxbuazckybhT/3I8i6XU/sVuDbSegpCe4pZAFb0IsoqW/QEKejLq7/kwd9bcDoLo+DBZf9dus7sS1RI+K2o6gt2hWMr1MF+keADoZVwLTSFFyvv76TTJdNtY9ICpVjht835ohil8Gw/9nJWCOVBttZ67Bk5tj7vwUpXBUMWExgFKtHHYyWRwEKBU+eTb3xIWQ/zUcx6lJH9jSCVLHbhpsJ36JpAToW04TvJarL3GiXFZOP5jI2JA02FRpD9N4zSV0UZPI0bMxYyJ4f31lKIW+BZ+FjrK5YcW9UoLp+cAjOo2pC9NDWtMfL7eqrG5+0qI4VUg2yVtjAn361GnpWcfDQ/zUKFmjOmrjqnMO1ihPxBZW2Kzt9tK
 xrKk7Vd3
 LPzUD4MOkk9bhUHSHkcqwb1mb618ymarhhwOmXUvaKvJ/Uca40lcMlA5NL98/u+xXCA7/aYXjYSPimZ1QXn/p8o8cA1XHH0cTI9Fgg1aoTw15Sz2FaQ5kSNOiqt5xsl2SUBw7lluH7yFaCweso2D2jhbpdgJCfjZZlLZd1htR5GHFNG7PC/dr2ImFn3yGXtEnfZlCzh6kveb/E75Ki3ccJ+l/N40v4oz2MyKJTBmL6Ej0Y4b2GJJoDlymFa3nr8PQ7eY2P2c2ytf+tqk5PK3GiPcTy2GtcvxB6TphM8uGrXLqTKdXO2A7O2BbLxsetOzrIZq/4zXyLY3hFF5HqHSLRLV8OC+Ezz9evUNIevgpYKazS+0sXBz3ovbSEroiJbOCKjGKOXB2u4k/9oaE09EsaWDGjBoZ3RH51jnRucwzPk+g5i7KgrbuQz7UO3zXL9VA8voG1zr1CBHAhduicdiRT0yENtAEwB4cW4nVBW3+ryOKd7jkSBLZ1+2VjeOREyOSZ8+xoGe0ZzoIQbPubvXkkht/Sz/aG6l6ZnY3yuo5l2HKGyf91ekRCaJikQWW2I8QvuEAz84X6rWemnflwhRo+AOhVnWV5RI+ndwPZnyLLYXFobChqfmFIcz5h/XPmm6u/MVw7FNvNfbek1tat1SPzR2erRReanlXmRmKPcQmDbQmjWBg2lTsN9chZNdMteUT9ux3dp/80CBTVLjvclki3vlo0RfwvVrHxqCEq/ezRkQRGzyrYGUu/2sUGw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  On Thu, Dec 17, 2026 at 5:14=E2=80=AFAM Thadeu Lima de Souza Cascardo
<cascardo@igalia.com> wrote:
>
> On Sat, Nov 14, 2026 at 05:26:23AM +0800, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > Just like the file folio, walk the after-split range with folio_prev()
> > so the pieces are queued in ascending reclaim order where the forward
> > walk left them descending, and the cached "next" goes away. All of its
> > users either expects an ascending or do not care.
> >
> > Signed-off-by: Kairui Song <kasong@tencent.com>
>
> As I was working on reproducers for [1], I noticed split folios being
> swapped out-of-order.
>
>             swap-43      [000] .....    18.058584: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3000 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.058587: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31ff flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.058589: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31fe flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.058591: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31fd flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             [...]
>             swap-43      [000] .....    18.059590: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3003 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.059592: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3002 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.059593: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3001 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>
> I was working on a fix for that, and was pointed out at this work. So I t=
ested
> patches 1 and 7 (this one), and got a similar result as the fix I was wor=
king on:
>
>             swap-42      [000] .....    15.066417: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3000 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.066420: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3001 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.066421: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3002 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.066423: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3003 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             [...]
>             swap-42      [000] .....    15.067372: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31fd flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC     =
                                                                           =
       swap-42      [000] .....    15.067374: mm_vmscan_write_folio: page=
=3D(ptrval) pfn=3D0x31fe flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.067375: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31ff flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>
> With that, you can add:
>
> Tested-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
>
> Feel free to use these results in the commit message, if you find them
> appropriate.
>
> By the way, this happens on 32-bit x86 as that has no THP_SWAP support, b=
ut
> I suspect it would happen whenever swap is fragmented enough to not be ab=
le
> to allocate room for the full large folio.

Yeah thanks right, and thanks for the test! I'll wait a bit on this
series as I think THP part was pretty overloaded, and let the
holiday pass :-)

We can fix the swap WARN there first, the reverse order issue is not
serious anyway IMO.

