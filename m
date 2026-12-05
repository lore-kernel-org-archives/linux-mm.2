Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2D76606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lU1WIDu9
Received: by kanga.kvack.org (Postfix)
	id BFE016B05C7; Fri,  4 Dec 2026 20:29:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD4CD6B05C8; Fri,  4 Dec 2026 20:29:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC4956B05C9; Fri,  4 Dec 2026 20:29:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8B3CF6B05C7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:29:14 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E2500A06C9
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:29:13 +0000 (UTC)
X-FDA: 85508196186.15.EDCF26A
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf05.hostedemail.com (Postfix) with ESMTP id E562F100004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:29:11 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lU1WIDu9;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of jiaqiyan@google.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=jiaqiyan@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796434152;
	b=wS4ZkSNSvrU5Ur4Z/nEPoLfRkiz6qAnk/tR+pfoi5D/S8Y4Si7u7D0fHaR7wwzxWhsGSTR
	OAjToX4XtNHPNirvKvHtUYNzsEYadWkQR5qq7P86uVoSxDaeQALTr0rDs2t9+a2gaJ4uXn
	3dR6X9D0NARFugNsR8mvqj5uuSHHwKM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796434152;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f/FXNOo8O6wlkhMktIp0OrYLEETyHrI8c94DqFSB3MQ=;
	b=IIkSDhOEDy8mUsCWB9MklI2Wxfck0bJXmYOHLczH6lTIuj4RoPZw7NEZ/kLDuCpxTc51aj
	tnFomnSIPHGMM2uGnOSf5P0CsRnDjenaZViIvzush1BGq1nwuhdQ3L7dKUOJSZh2a7RBpu
	XSPBID9x5alolSjuoqGi2n2JXP5X9as=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lU1WIDu9;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of jiaqiyan@google.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=jiaqiyan@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6860f867so13495e9.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 17:29:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796434151; cv=none;
        d=google.com; s=arc-20260327;
        b=aE+VmiH8AQUmQaE7rJZAJDQhS/sBdL+9A5bFaLGc7064am6GfFnQyLvbVkXm3Va/jH
         koSW85T4SiQmuwZeGYiSDfh9ZPbAB4x3JCzFgMyTTZ5fDjo0aFj9alfx5WinlzK6VxOc
         G0kF5cj+CTklnqfBVZ29StxDNbPlPc7p8gGPQ5jmGAkuIueiAtIZQue+hqBbUI1Nusoz
         ZF0PGX2KcT1tM79DtyeoQ17Ah4urUzFnGYJqXGJfHTF/2ki521LCIQ0Cp9GLzQtM8eqm
         S2FQutz6xVNN63BgNRXO1r/CgqLbgOI7zDMMS986kakhNOW788YjH1kDoIi3zKEQdbuG
         Wdeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f/FXNOo8O6wlkhMktIp0OrYLEETyHrI8c94DqFSB3MQ=;
        fh=zrzCIFUPXwjGDEdakFK6Vn6CFlkt8hRqzkk4q1Te5bc=;
        b=bFf0l/rx1vgD07XK0DpG9uXGwU4xvtEiCQxKoSv7d+q+PD383awhWjlFign6EY/xfQ
         CdciBBnnpIe7SS9hfKcKr11QUWfjX1y56LRXpOjrkeD2jtpWVmD0NELacvJ1A2dbubQJ
         rt3Y/jpX6piVO+6TFBVYHg/7D4o5rlLNyug1y0VOR8KUl49OcuMplXx/cgm96c0g/eVr
         WIGGbD6El/dLB8m+oNsU+vOpJdEZqTegm8zShvoWz10CoRbJZ72rjNvtNBF4vVxb7E0w
         +b4nreGGzImw2pFR6v4lmLh5hniHlO2HsMCgsKwvgM5s1VNgc6aM5nXZu2i5PlROFaVp
         iWcA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796434151; x=1797038951; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f/FXNOo8O6wlkhMktIp0OrYLEETyHrI8c94DqFSB3MQ=;
        b=lU1WIDu9Yi6C0oNfzbF9J616ztBNK7Hv9gdVjTfXKi0UDL2vy+Mh+0p89Vijd1yR0C
         xvhXLLgEdwdVWTtFfN0dtRQUgmxBMCkj52acG8vxaWxwD+dzHqZBIX/e3Vd2IoRH8+iH
         D+n5j2DIzM5V5M7yvzeT72LdsE10g+eBqkLYgjUxNo1CY9RurUtyNb+1Q3vpfEy/e5La
         5dEsAemxEgXg4xTpU86Ej9729FKVRZDciuqR++IAQQ6I6matPKh+oI3RB+nqjUENDXfZ
         EDeHNq4K+jb8aR6z/UXM5iebASG0v9ENLGKV+ai1NP/18DtgbGabsNUAPWW+3J8C5sZ2
         FnzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434151; x=1797038951;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/FXNOo8O6wlkhMktIp0OrYLEETyHrI8c94DqFSB3MQ=;
        b=EvZ0O61/mWzDz0YmE5qKqAGObO8z81ETIfJRkn035f1oip3GYPEDgojWVFfBGV7V58
         gyhjZd2KBiWniXlvixOAlkqhnKjg8u19azcwYbAEJrs/sKkzuDJWZTvXP3AzeADko3U1
         byNNovVQPKLTx+kOoKuhT9z/G2BLbahh6rYGxIAdYGG5QquB2ooLSt35L/yI5vxdDDEP
         Iob1DOqkvUDYeDGCfOEBZc55r+Q5qq91rNLum7QTv/6uENjz/aAVsla5sTv1uoJZqNKS
         nHUyo7IOv/P98gG4YQf53reqoB3a1IRQ41PPbEn1tCKfzlMaha5NfMDTG6qRD7DvgNe+
         rfEA==
X-Forwarded-Encrypted: i=1; AL+hErFgHNU2Od1PcA1o2a92yOUrYfmhGIBjGphNDre5GOrJXbqBQsO+kGrvCh+jllHDhRY0+9xO8ye9Ow==@kvack.org
X-Gm-Message-State: APuU4Z9zkexL9FhLisvdek7h+rseC1RtNsyLUn3xjFrNiDaGpwlZ7I3o
	XhUsUrGCqZdXMj7kLRT9csiqOgKwZ0cvbJK88K4BzlEvCv/yB36+UyjzXG67pgUIMl5yYpdoMp7
	gYSV+5eiw44zlvzs1CdVQYDRxauko6FCLkk2Tc3Qw
X-Gm-Gg: AZFdTZdIxw1fLzKcUvzVoetBN0mkh/ORCH/2A1iiEbgYnz8DFUj2oDEQmXlLEWczapk
	8LnRkkrBRHZSDB1th3FBi4ublyDeBgJK+mTo6wk/FA0U7s6qA2fZnoB3Y0TGQjwb8W1R0JmVUtS
	xcsQfdok6euAA+MXn5itvraslN1H8JpmsLa3wdLqNBUKJM582cZfQtOFTO99WS6ko1TQt+BHh3u
	xBzLugLzfj8Pc5H6Abq8jmoQImLcnKp2iNcUovH/r2DC0Nl9pWPZHYps/XaFafBonpeXcTty+3k
	EqIJAOOhOCVgGqhLMqo2LeOJ+h2zJgIzkHLLsv9DRryr/BedBonTZ8kRgIdfDM+ondcxnS6bhQm
	FKycN6xaexONvhUsj1PR6Sn726PuPjPMe8cI/cGbhnqfuYCMNmJNd9SIuUKJdKFtB1BQ=
X-Received: by 2002:a05:600d:12:b0:4bb:ead7:3ddd with SMTP id
 5b1f17b1804b1-4bbf27a46c3mr158485e9.17.1796434150372; Fri, 04 Dec 2026
 17:29:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261110053331.2708996-1-jiaqiyan@google.com> <20261110053331.2708996-3-jiaqiyan@google.com>
 <b6e83318-7964-45a5-8fca-5ff9c755d5a3@kernel.org>
In-Reply-To: <b6e83318-7964-45a5-8fca-5ff9c755d5a3@kernel.org>
From: Jiaqi Yan <jiaqiyan@google.com>
Date: Fri, 4 Dec 2026 17:28:58 -0800
X-Gm-Features: Aa3M54qjH4OiKYGvvKjeWhijvpJyDIecA_rL-AWHyiXl1sXDE4RXqgrO-xmWJO0
Message-ID: <CACw3F51bUogV8JuJ==9x-Uo0Muina389H=2P_EOWaOCsU5h4zQ@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] mm/page_alloc: only free healthy pages in
 high-order folio
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linmiaohe@huawei.com, vbabka@kernel.org, osalvador@kernel.org, 
	ljs@kernel.org, ziy@nvidia.com, harry.yoo@oracle.com, willy@infradead.org, 
	osalvador@suse.de, hannes@cmpxchg.org, nao.horiguchi@gmail.com, 
	william.roche@oracle.com, tony.luck@intel.com, wangkefeng.wang@huawei.com, 
	akpm@linux-foundation.org, muchun.song@linux.dev, liam@infradead.org, 
	rientjes@google.com, duenwen@google.com, jthoughton@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, vbabka@suse.cz, 
	rppt@kernel.org, shuah@kernel.org, surenb@google.com, mhocko@suse.com, 
	boudewijn@delta-utec.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: n4ibjwnfnfch8677tmcgj6hthh7xhish
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E562F100004
X-HE-Tag: 1796434151-298135
X-HE-Meta: U2FsdGVkX1+zDjLdd7pJqONGo9qV4UB+IskPlRPq07rJYvli65tfpwQiyByoq1quHrfWWyVlVj31bqJEm7vvn04WWb4MBOAoeUJ3knVzw9Y+6jGwJDxJRHQoUsce6UqLeY6TobwZ2Y7FNM/WS50Jx/GXj4vdrMkMd+KzmVGddBfkul/E2YAiKwILqhiYVnOxyxN5Y2Cghgo2B6IRQPNo81gZWJQjoCo2s8b91BzwZH4Fz+nCIxnY23vK0ZcOLzPAaF9PccbjdZV+FYc9KHFwXzT5IGq6UoazxHPFCUnuRbMpFoSP6SOUP3fyHzcQyTcpMQIrgN4VkwVmL9uDNpx2lN3J2geEzCb2xDFjUmvw9cHfNtxjvNTNUGrwXN5ywxkehi4Bd6MAipwSjsEVjyXqntSG04vWYVzDH+HbIwjJScrKj8Fjc4yq2nZrrN/u1gS/TtWp8Bqz9HBvJduhgz6tSkDAelH1ULfZ9RdnX0S0WMD51k91s6dRvkCSLH0RLH/F2ZmPFRmYERnlCAfakZc4z3tPaHRcY156AzKuMBEPg4n9kTCHgwW26tDDE8Awm1jIZO7dsT3YeY7ai1NYTw10ohtEIRZgx0Btl5aAuIrtd5ctc9SxRKisQJQex7Gp3wRMPgDLkjCeHALa0d2phJ6Chgp2sGj7GSsBH0i+FojOOgBlAOJrBU/c5EvhawnXSRe4yYNJSiGvK/dC9IbKirRj+5y2aOqZrEErdOniBo/UxknBTIzERXSJdrAuwP/REeNKSUEe1HHk7vIMccHM3APt1ik34OPzIlKteZFvGwO5LgPIf8E8PsjnJetBxLEuMho3jTS2EyF1J61pKRvB5vHYa3jFMS5SwtBMg0QIc67LjUn5Kycc59ISjtlv78VS/BXn3iC0g734G60heUhZxG6fjGStS0xRxVFj1QnL530DiVmk/+S8H1VpMLhgTU/UPZHo/VgeCiBs1WJ565OMAbF
 29eclzrx
 zhdVBdP0/fkXWIZfkqQcqwaPmiDTLT8F294f9eIixm9Xi94YtBZsyjy72D/MNCXBqZA4UyzyqP411CEhV/5pHcHH89SRGbtkVU+03kzHXrW3Tn9TGIbRKFnrQAwtiL35tJNabc/OTr1NCEEFEMXbSYhREaGN67/kf91s/FwEwl6s3G76NAgB7nRmv6KDqn8rrE4rUoseXWW5EwA7JTQ2HcLa0x5ptqZ8p39FjdhVeX+NqXPdDYD4Nz9QiZo3l+2D+yftL17J49ZtdDbDfdOyndQpQBcvLf47FP9KN8Z4hVxT107J9V9QrCc4AjUh6WVxVmm0nDp0TdqjnODTmkerpBDZR0LRykMg5cSumoqbI5A1couoyDIss+ft0vXMA0cYim5bTqsvbE7W8ea6Wl3LhNh/DdIWVadpdKjfbsiGwiH/rutqQXaCl9es7aoySDwnS+6VerQBGPRLR+XOUeCXPDj2ASl/c7G0kIXyhYU+sOpgmIgVXJ0pbvnoozpmr2OLGy1GWb3M0gcmviYa6afsdbMlq9yO8a/EbU9bp7qasVnaoI5e+fR3J/uMUleOxKbnkDkg+wkOlDXRR428iJNNeXxD0yCixa9VQFeX+jmZOqSJLL6Ycn3G8za/eARTD2W/y7zPjup6ZeUxeJEe/AcKg74Yn6dtWce33FYDL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 8:54=E2=80=AFAM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 11/10/26 06:33, Jiaqi Yan wrote:
> > At the end of dissolve_free_hugetlb_folio(), a free HugeTLB folio
> > becomes non-HugeTLB, and it is released to buddy allocator as a
> > high-order folio, e.g. a folio that contains 262144 pages if the
> > folio was a 1G HugeTLB hugepage.
> >
> > This is problematic if the HugeTLB hugepage contained HWPoison
> > subpages. In that case, since buddy allocator does not check
> > HWPoison for non-zero-order folio, the raw HWPoison page can be
> > given out with its buddy page and be re-used by either kernel or
> > userspace.
> >
> > Memory failure recovery (MFR) in kernel does attempt to take raw
> > HWPoison page off buddy allocator after
> > dissolve_free_hugetlb_folio(). However, there is always a time
> > window between dissolve_free_hugetlb_folio() frees a HWPoison
> > high-order folio to buddy allocator and MFR takes HWPoison raw page
> > off buddy allocator. Worse, a free HWPoison HugeTLB folio can also
> > be dissolved outside of MFR, e.g. when shrinking the HugeTLB pool,
> > and then nobody takes its HWPoison pages off buddy allocator.
> >
> > Another similar situation is when a transparent huge page (THP)
> > runs into memory failure but splitting failed. Such THP will
> > eventually be released to buddy allocator when owning userspace
> > processes are gone, but with certain subpages having HWPoison.
> >
> > One obvious way to avoid these problems is to always check
> > PageHWPoison() when allocating pages, which check_new_pages() only
> > does if page sanity checks are enabled. However, it is against the
> > past efforts to reduce sanity check overhead [1,2,3].
> >
> > Instead, keep HWPoison pages out of buddy allocator when freeing a
> > high-order folio. __free_pages_prepare() already walks through all
> > tail pages of a high-order folio to check and clear their flags, so
> > counting PageHWPoison() pages in that loop is cheap, as pointed out
> > by David Hildenbrand [4]. Unlike PG_has_hwpoisoned, which is only
> > maintained for THP, this catches HWPoison pages in any high-order
> > folio, including dissolved HugeTLB folios.
>
> So thinking about this again (and hating the diffstat with passion) I thi=
nk a
> better temporary approach (until we sort this all out properly, eventuall=
y, ...
> :) ) would be to set PG_has_hwpoisoned also for hugetlb.
>
> I think your previous patches did that for dissolved hugetlb folios ...
>
> Didn't Willy have some patches to do it properly for hugetlb? Yes indeed:
>
> https://lore.kernel.org/all/20260805210557.1118966-9-willy@infradead.org/
>
> Likely we could do it more minimally for the purpose of this stuff here b=
y just
> setting the flag?
>
> Then, as a quick, less intrusive fix, exclude the entire thing from the b=
uddy.
> Don't free individual pages. Just stop that memory from reuse for now.
>
> Of course, we might also be able to do that with PageHWPoison, but
> PG_has_hwpoisoned would be a lot cleaner.
>
> I don't think we want all that complicated "free parts of a broken folio"=
 in a
> commit that actually fixes something real (using hugetlb folios and handi=
ng them
> back out again).

Thanks David, that makes sense to me. I will split the "fix" from the
"free healthy pages" part, and send the fix as a new, standalone
series: when a high-order folio with any HWPoison page is freed,
__free_pages_prepare() rejects the whole folio.

The cost is leaking the whole folio, e.g. 1G per memory error for a
1G hugepage. That is intended: reusing a HWPoison page is argubably
worse than losing the memory. Recycling the healthy pages can come as
a separate series on top later, which is where I will rework what v7
did.

For detecting the HWPoison pages, I went with PageHWPoison instead of
PG_has_hwpoisoned, at least for now. __free_pages_prepare() already walks
every tail page of a high-order folio, so it is pretty cheap to just
"has_hwpoisoned |=3D PageHWPoison(page)" in that loop, which you suggested
earlier.

PG_has_hwpoisoned is only defined with CONFIG_TRANSPARENT_HUGEPAGE
today. Willy's series [1] relaxes that with CONFIG_LARGE_FOLIO, but
it is not merged yet. Besides, for a dissolved HugeTLB folio, the flag
would have to survive until the folio is freed. However, [1] clears
has_hwpoisoned in folio_clear_hugetlb_hwpoison() when moving the error
flags to the raw pages (which is the right thing for his series). So I'd
rather not depend on it, or conflict with it.

Once [1] lands, switching to has_hwpoisoned should be straightforward
if we prefer it.

[1] https://lore.kernel.org/all/20260805210557.1118966-9-willy@infradead.or=
g/

Thanks,
Jiaqi

>
> --
> Cheers,
>
> David

