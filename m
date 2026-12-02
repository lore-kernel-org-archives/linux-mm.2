Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3303606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+GyouOi
Received: by kanga.kvack.org (Postfix)
	id A949B6B062D; Wed,  2 Dec 2026 11:26:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A456B6B0665; Wed,  2 Dec 2026 11:26:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95B726B0668; Wed,  2 Dec 2026 11:26:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 773FE6B062D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:26:02 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 072DF403C3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:26:02 +0000 (UTC)
X-FDA: 85499569764.13.46170F1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 67EBD4000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:26:00 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R+GyouOi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796228760;
	b=y2ZkhqBrIcsnxlYXI4KDxVGF1nAAsE8H6F9e/6jofTsud9Ik8nrsdatowqttRiC+Ngzs2M
	c1CrDEPljSCEeyXXJcNyupX2Z9603Y1zmV+A8k3pLPR82nW0/+3KRyifXmFOlp2Wh0ZwWo
	wI9QFnRjHSuMkCTdYkyh0YXc1YwW0cc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796228760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VjKVi0q0TlWEaK7ZVj+IuY0d7uOPJMWl1MzOLXQYKcE=;
	b=Mg3MAI95kuAFNVmeZ+Bl4cl0RL7uanHbkg0oZ6/GnQ2ADCl6gFkCOos2j7msGJae4AOG8b
	tKvt8bFgUSkq8TA1X57AJ8Zy2HDcJ7uNW0Yq4JURCM5Vu9NIn1+3mmADFNT0Hao7Zh3q0I
	7WLyD/EdVVn2rkCO8AVAwCJWIdIgnns=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R+GyouOi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CD52B624BC;
	Wed,  2 Dec 2026 16:25:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151CA1F0089C;
	Wed,  2 Dec 2026 16:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796228759;
	bh=VjKVi0q0TlWEaK7ZVj+IuY0d7uOPJMWl1MzOLXQYKcE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R+GyouOiAxdHlrTeTKKxQ/h2p+eokSHjRs2sBftynXFOY6gitCgCJNvTiYRrn56zm
	 K71nRLOe/f+Bxo83oxN92gEkGO+qF2pWt7KrppxAr8aQN0b5Kj8S5sI3TjTQ+7YolL
	 ccJbX9W9ASHu1cAZO7+TEU1HH7zOum5L0Ju5QGiDDOoRXIShH1sOJkbw5aFf7HUhPa
	 UluBDH0AWUdvZ7W3hAznkjqX+qqjj025Z12eUkWPfedPMtA846BNlCno9rRV4RrI2f
	 LkP/fiEdK5y1PxbBYuHeLvSw5RGEPIG8ZlLUWRIcALvPG2E1FLtlTaEkkCMGLAW1hv
	 TcBcKvMG94J5A==
Date: Wed, 2 Dec 2026 16:25:57 +0000
From: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Christoph Lameter <cl@gentwo.org>, 
	Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
Message-ID: <axBC-fTA2GHXbauj@thinkstation>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com>
 <axAtX70XNAKQOaMK@thinkstation>
 <CABFDxMHC0f-9dnB53dfqyeeUOb+yCzq=Bkk5ggERF2UEzY69Pw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABFDxMHC0f-9dnB53dfqyeeUOb+yCzq=Bkk5ggERF2UEzY69Pw@mail.gmail.com>
X-Rspamd-Queue-Id: 67EBD4000F
X-Stat-Signature: uy8j5mytau9uj6y5a73bo1h3a8usgp9s
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796228760-453603
X-HE-Meta: U2FsdGVkX1/e6vqMhdcpfxOf3D4N58FspXcsfZYeF6ZQGxtFHpwlc7N6vUbD7deHS+V5RcTQvO3anIA/ODqU9b0Fr4Cko4iVViFnxAgprjS1XrDqvuiv3Tt7oRJd9Bba0ZTvFgLupQZBVKvfuilvglS5bAQxEI51cYgG0l2pI3vPAbLQ/9rxrnUrTJbpSmFsA9dCRQenHAK4tEApz3eDJpEVHHw2fIfdtRh9CZsibVD9DlpdM1l2s//WmHaWUHuXslkZtAsUsDsqfnHCnzu7/pmEUCidd+y2Z3Dfsi+dz1MATy14jkVESqi2cC2J3I/tt5CJ3s4dx4lBr/JbL7qIUay4gygaVIG1zNoJeCSAH/Ns2N8GLsl7Hc3YpodTQIhdACva+sXdDFdYj0ktO+WfKzhlfUD0A2zIuDQ123gXVyC57wGcZ6P6hrItGNV5Y0GJHRbV5duz17V8h2+JA9eRRwAXGnaRd9dDMv4Aa/WgIAUFBQOtV0z32kcF2d5L6LAlyRi6PM1SSl8WjTp2OpQKOK2H8EHuFtTxGIE3F/47c7K9XFthlubaDa12opQVDnxpn4Khrf8ZmWEN6xIn5Zcj2uOqz9QTcykaagRy6maZcDto+MyE1eJso8/my2SiGFgWrq5QoUT6lRL5gtJCKhs9353DiME+bGC54nmLdLvHT28mKrh5lMEh1IiDt1aIM6chauQNHPDItpsr8JIsK25xxAN+7q6MUyZaLZ4hlVJVvwWLIQGtltviqkuhcaakvBij5uHuH1oySudVmXCuqX/YpsLuoaCF+DO92SOM5d20bhnVPKn6XwWI4RJkldeelgdZ6n9cAtrttoNcXQXLadsiIfOTJVPVjBfELOJPg27vN2iIF9R4zl161VaHlvR0VPlYnjlw19s0Qj8N3IVy5J2tkNvx/GrTewx9M50XUp4rWzTbovf+sDgZKT/Bi5ZYAY/mFsyTUVsle3eduK+HEtR
 GTzNNHuH
 Nj7MlZaLGTt8+CpCKSxXCqeSLFT1/DNJjd8lsIiVxoo06wr5C/KpEXj6MriVe/aNc8BH3g3ufwaoHd3sh30oG1PGKVwKTRIhiN/Scgqkp3vqLss566oPfymYL1TxIqXZd7Vvrs4YIDFhM4TJe3eb7aXc09nqeS+A6QH4uaz+gS2D35fNwkOLUOG8qARJBlg960nbOQpA95ogGbMoA7WaBAqrUwsW0BUjecOe5B9NXBVWVn7g+CZGknRK+z+aib8VQKi9B6TlopuLlzvl6bpV/F5B2dFbv5HQ5iE/lRWqFrreBpkd43PpeyK4AtGdXi9J5Bxc1YnzSENAhTVn8UcRXkHnnX/AkGAnJzQH5aCsfCNsZC4NLDpFqOHdWGUHEDn3050ENi5LllEPejXCclR2cIhoOtAG2bnlKdjX02vTOI7UP2pLPkkL5lreknrpQ1YuQCDoM03wAr2Vieclj+X2ZExp55XMuSBxDs19N+HlsxD/IoBr6/OTc8OoAxuIqFuSSJlnPEnSyqLJ395c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 01:04:56AM +0900, Sang-Heon Jeon wrote:
> 2026년 12월 2일 (수) 오후 11:51, Harry Yoo <harry@kernel.org>님이 작성:
> > > diff --git a/mm/slub.c b/mm/slub.c
> > > index 8e6e900fc39b..9742c2825a06 100644
> > > --- a/mm/slub.c
> > > +++ b/mm/slub.c
> > > @@ -7272,10 +7272,18 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
> > >               if (!n)
> > >                       return NULL;
> > >
> > > -             if (p) {
> > > +             if (!ZERO_OR_NULL_PTR(p)) {
> > > +                     struct slab *slab = virt_to_slab(p);
> > > +                     size_t old_size;
> > > +
> > > +                     if (!slab)
> > > +                             old_size = ksize(p);
> > > +                     else
> > > +                             old_size = get_orig_size(slab->slab_cache, (void *)p);
> > > +
> > >                       /* We already know that `p` is not a vmalloc address. */
> > >                       kasan_disable_current();
> > > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> > > +                     memcpy(n, kasan_reset_tag(p), min(size, old_size));
> >
> > Do we really need this when kvrealloc() frees a slab object and
> > allocates a vmalloc object(), why?
> 
> The case that i identified is below, SLAB_STORE_USER enabled:
> 
> 1. process A allocates with kzalloc(80). write something to it and free.
> 2. process B allocates with kzalloc(70). get the same object from A
> allocated. still 70-80 bytes have data from process A
> 3. process B calls kvrealloc() with __GFP_ZERO and allocates a vmalloc object.
> 4. then copy ksize(p) = 96 bytes which might include non-zero and did
> not originate from B.

Oh, I see. I overlooked that.

> So, if you feel the existing logic is not harmful to production, I'm
> okay with that too. In that case, feel free to drop this patch.

A bug is a bug, it should be fixed anyway...

1. Could you please try to extract this to a helper and deduplicate
   this? __do_krealloc() has the same logic and this patch
   doesn't handle kfence objects.

2. Please make sure that this issue could be reproduced before this
   patch and this patch resolves the issue.

Thanks!

-- 
Cheers,
Harry / Hyeonggon

