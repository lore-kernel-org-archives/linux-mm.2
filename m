Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EAD8606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 02:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hlzgiuwa
Received: by kanga.kvack.org (Postfix)
	id 384ED6B05B2; Tue, 22 Dec 2026 21:09:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 336646B05B3; Tue, 22 Dec 2026 21:09:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 225646B05B4; Tue, 22 Dec 2026 21:09:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E51F66B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:09:15 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 700D6404FB
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:09:10 +0000 (UTC)
X-FDA: 85573615260.08.C4F691F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 86738180017
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:09:08 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hlzgiuwa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797991748;
	b=FIdL8PWl5bNzuElMqgnnOhEKci9TWkpA3pBMXmDGHvbSGVaun9ThesJKykAYVJ3j2UyoAm
	1qtTAK6c1GWs9w45SuP6kg9+sR73jsNYMmmyfcXG1ztwIgDXiZUK9cGD058oXu6l21ueEI
	f7VRBmDBI1ffNI0MmhcoJ9QVAAbuixI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797991748;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ilnk31IojSn5A1t+bLSkdJEi8h9iqZ66bP7KJDKIlbU=;
	b=wUkZGQzvMq4Ke+oqmysNOuG660NrLOo4otl7HNWvlrF0nypZsPoIJGfw1GM2GO9ybYhpLe
	qDv8dulswceWjm9t6c2NEIMnxsLg+oe1EIrdN/psYJdCtUESCdS1iXun59+dRpulvfZR2H
	Og7UVarPZA3LB3vag7NJfwPvEyY+zgs=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hlzgiuwa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E94B94167D
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:09:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBCBA1F000DA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991746;
	bh=Ilnk31IojSn5A1t+bLSkdJEi8h9iqZ66bP7KJDKIlbU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hlzgiuwabz5msl+w6xZzx+ANNFgFi560iNOufGFTe64Bp4DY5JUsOQughHZ39Kjzy
	 CVSBEPJhtT70+4cX9hRN/wr3+OVsTRPqLE5iWYRV1MHRRn5CfC3oVdnubK98RrMrEE
	 B2v3eM1I/gbxpFC2R7e/vioDVQeV/s6wrmG4Uzk4w5mIZrAwJqYz89ob+wfiSXC6Ub
	 //ssO/KwXnp4F3NfAgCX+5tDIsj+uV5jsRqUqmPdteyL8Bdtr1hidtPViPGuJoBVuq
	 GfYeI2GmLaCu1DHdPWzWxCc1cOc20LQAPjKjR2Vv7/LZrMMgpwJWUx67Au/JMWQbyO
	 +Q/RUNMEXDg3g==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9543c361cb3so147691385a.3
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:09:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFokZpb9ZRu0hv0dqIXgu0C2f8eS9DKqdfOXjnZf5X7tTpV5KlnucriT1QSgtJAiNBlYPy4hwvi4Q==@kvack.org
X-Gm-Message-State: AB4q+uFxIpoD7/4hGFn5bkesMVWHNZoZOgwFC7+U+aiS5jrRBkzv4InI
	33hoBDcDkcBASlruWUlhUMSJfUCOVeEIouyFLoz2HFmfcJnuW1mYmJBg4bX3AtELV7xFWGCxDS3
	Zw8UKipxEFQCuLD5wIoZdh69f4Y4VcT4=
X-Received: by 2002:a05:620a:4622:b0:954:5c6e:c555 with SMTP id
 af79cd13be357-9562c9bc282mr798308485a.49.1797991746217; Tue, 22 Dec 2026
 18:09:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220060245.11903-1-baohua@kernel.org> <20261220060245.11903-7-baohua@kernel.org>
 <ayqir7OxbYQfKgR1@KASONG-MC4> <840a4c12-931a-45db-87db-f76af5e8b855@gmail.com>
In-Reply-To: <840a4c12-931a-45db-87db-f76af5e8b855@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 10:08:54 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xYr7wpWjvZeK6od7v5z5yVXZUVeqy3S_gtCYAUoEQx8g@mail.gmail.com>
X-Gm-Features: Aa3M54roQ4eDFBLD4Jd4VhUYRDv5hIyy0w9dY9cUNTmhGU6GtpPthr7B4Mo9jX0
Message-ID: <CAGsJ_4xYr7wpWjvZeK6od7v5z5yVXZUVeqy3S_gtCYAUoEQx8g@mail.gmail.com>
Subject: Re: [RFC PATCH 6/6] mm/mglru: track folio accesses across memcg boundaries
To: Vernon Yang <vernon2gm@gmail.com>
Cc: Kairui Song <ryncsn@gmail.com>, akpm@linux-foundation.org, linux-mm@kvack.org, 
	kasong@tencent.com, hannes@cmpxchg.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, 
	baolin.wang@linux.alibaba.com, mhocko@kernel.org, wangzicheng@honor.com, 
	ridong.chen@linux.dev, hanchuanhua802@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 86738180017
X-Stat-Signature: r67ga6edc8814w95imkb6tqt6sjngku7
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797991748-547412
X-HE-Meta: U2FsdGVkX1+f/hWZrJZMaAiZgFK8BdkDsEDxwVNJM4+l/091X8FYTwUiSpRrRE7QQh3Qi0VlZkiB0fQpkB6891PJUFW8zQCXuJuBlopvCyAyU/iX6OfS/sQFTfXhGhD1QLsEQWRJEOocJy4reWxx/rUv97+6DSt/CbU8wVa7BZ6Pmsv//nZ2QHTfqgtFF17HmWE0x3uyuCbKF2csdWjEsB5DylbxTooNIP1oS/Zm5I9/9WqSe26yuGS3hM3k8V/jqbJDo4JyHHC+4R8J94Ta/ui9ibVtzyrnA5/+t1RIvnNi1I73OpYPRX9Js8ithA5BG6d2MiBD4WhN1rjwm82twnjkyjrvWcFS9eUssLrHBuR6lQ6aN8By0akykTT0g5Bu/ghbSXSDPbCKbhNCH5neK4ZJSL9Cfepe9yCFWHc5JIHyemfC1hPiWGly9UkJ9XdReEj4esYpExEsJkz5JUxxDRGOQXdRSD3uEdXrhCDHiXMgEJEQyPh0Zoebz8QB/UH+rPAD1bP2gHE2DfCwNNBpOcFd/A1yw44JQJuVfohXZFEltYKurmvKBBR39VtTpPlLgUHnoOmcBHZz1WCZRnGXGjA03SKqGZO2AZWT72nkQwpxffPmn688J037gx7nlue1ASg5Xc4EjPtwlaEJRM4RNGDHzLs9OmHsedZGk2uOuBICvGsVBKqUpSsGB7GCN661JhR0azroRzo8itIXnXgETQDZDtYQN7CWzXmhktPoHsqQhx7vziuZBY8PdN6bXM/tAXLIikntH80Vd5WdNgV7zUFxDTCBJBaViUk0t420UyoCdszg02NNKnW71Xqn+a0QfOoMWjFUOU8xYF0JW9CoPeAsZ8U408mpEw9gs1rV2zVsooLwarjr+hnYWb+Nueldw6iMaa1iAq4iFBe//sFFMC5F3YzghE9F514FMtcgrOZSSAxbUlG5S9M60sGJOYkhXR2D1Vl/wTYBQYZd8/2
 aswg33D6
 cr5sA/b/t824yhvMG7IftoBFTBqyFwAL48Z0mhrtv5+QTkw317kqKXPGiXBYjLAmHkDrosHZXxdjXptk6gHgc9cIkiXJgL0n0CWPbE24jf00r4r0MRrf0bYEnXnFe+9mH7IqO8jpSTmmQ6SFfK0S9EzfK8OyYugUYlybmboyiwmO2Jn5nAHwWz0Er1JVuGHiEk0hZPnVk1JTHHnLKE/mjapR915VHnQs41C7D+l0cLvyZKRL9LEvFbdXLa3Qd9M9+/fFQ1Qmvp5Y5GONg2TlBGUFmfcU1Urth+r3YDFJjMaexQs6SBwr1AkvKKqLzZq9BMVDHPLA3xQmc2Q2N3t7MqHJIMGijkpgRLsZ+iDfTRC1SZyR5kjUPrhVgfv3AwWIfWIgXnGYhA9yRM5BsRA2a7EdoqiZ7yY1C47M9PP9kicwzbXBBKjESVplrCwG0abJq4X+fho/llcWSvgEwVowMxmEG2ikyb35R/BpjFDf1e/F85gmYgtVks7NjX8A6D+P6PpuUJ95wiuZeU5t7ZhbeD6qmyVXqni5GfubCUvzrQ+UJnNpE12budvfshw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 9:17=E2=80=AFAM Vernon Yang <vernon2gm@gmail.com> w=
rote:
>
> On Wed, Dec 23, 2026 at 12:20:31AM +0800, Kairui Song wrote:
> > On Sun, Dec 20, 2026 at 02:02:45PM +0800, Barry Song (Xiaomi) wrote:
> > > Shared libraries are commonly mapped by hundreds of processes
> > > belonging to different memcgs, especially on Android. A single
> > > file-backed folio can therefore have hundreds or even thousands
> > > of mappings, while being charged to only one memcg.
> > >
> > > Currently, MGLRU skips such folios when walking page tables of
> > > other memcgs, missing opportunities to discover their accesses
> > > through efficient page table scanning. When these folios later
> > > become eviction candidates in their owning memcg, MGLRU may have
> > > to resort to expensive rmap walks to discover their accesses.
> > > The cost can be substantial for heavily mapped folios.
> > >
> > > With the frequency-guided promotion infrastructure, access
> > > tracking no longer needs to be restricted to the memcg being
> > > scanned, as long as updates to cross-memcg folios are not batched
> > > into the current walk's lruvec.
> > >
> > > Allow get_pfn_folio() to return cross-memcg folios and pass NULL
> > > as the walk argument to walk_update_folio() for these folios.
> > > This falls back to folio_inc_lru_refs(), which handles promotion
> > > and accounting against the folio's own lruvec.
> > >
> > > This allows MGLRU to better exploit the efficiency and spatial
> > > locality of page table walks across memcg boundaries, potentially
> > > avoiding expensive rmap walks for widely shared folios.
> > >
> > > Retain batched updates for same-memcg folios.
> > >
> > > Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> > > ---
> > >  mm/vmscan.c | 23 ++++++++++++++---------
> > >  1 file changed, 14 insertions(+), 9 deletions(-)
> > >
> > > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > > index 9c422f7594de..300d822c407f 100644
> > > --- a/mm/vmscan.c
> > > +++ b/mm/vmscan.c
> > > @@ -3792,7 +3792,7 @@ static unsigned long get_pmd_pfn(pmd_t pmd, str=
uct vm_area_struct *vma, unsigned
> > >  }
> > >
> > >  static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgr=
oup *memcg,
> > > -                              struct pglist_data *pgdat)
> > > +           struct pglist_data *pgdat, bool *cross_memcg)
> > >  {
> > >     struct folio *folio =3D pfn_folio(pfn);
> > >
> > > @@ -3802,8 +3802,7 @@ static struct folio *get_pfn_folio(unsigned lon=
g pfn, struct mem_cgroup *memcg,
> > >     if (folio_nid(folio) !=3D pgdat->node_id)
> > >             return NULL;
> > >
> > > -   if (folio_memcg(folio) !=3D memcg)
> > > -           folio =3D NULL;
> > > +   *cross_memcg =3D folio_memcg(folio) !=3D memcg;
> >
> > I think it looks better if we just drop the check here and reduce the
> > repeated pattern in below helpers?
>
> Completely agree. I did the same work and PATCH #1 does it this way.
> see [1] for details.
>
> Whether Barry integrates my patchset directly or lets me send the next
> version of this series is fine.

Hi Vernon,

Thanks very much for your work!

For patch 2/2, I'd encourage you to send it separately, as it actually
fixes a pre-existing bug.

The existing look-around mechanism already provides limited,
opportunistic cross-memcg access tracking through rmap walks,
but only for folios belonging to the same memcg as the triggering
folio. This is rather unreliable, as shared file folios may be
charged to arbitrary memcgs.

However, it can still hit the bug you describe in patch 2/2.

For example, when reclaiming folio F in memcg A, the rmap walk
in folio_referenced() may reach a VMA belonging to memcg B.
As long as the following check allows it, we can still perform
look-around in B's page tables:

invalid_folio_referenced_vma()
{
   /*
    * If we are reclaiming on behalf of a cgroup, skip counting on behalf
    * of references from different cgroups.
    */
     if (memcg && !mm_match_cgroup(vma->vm_mm, memcg))
         return true;
}

If some neighbouring folios mapped by B happen to be charged to
memcg A as well, we can discover their accesses and promote them.
However, the Bloom filter feedback goes to the wrong place.

As for patch 1/2, I'll integrate your changes into the next version
of my series along with some other changes, with appropriate
attribution depending on the final patch.

Thanks,
Barry

