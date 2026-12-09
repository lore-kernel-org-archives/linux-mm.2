Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 251F9606A33C
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2NPrMXz
Received: by kanga.kvack.org (Postfix)
	id 43EB46B05B2; Wed,  9 Dec 2026 10:12:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4165A6B05B6; Wed,  9 Dec 2026 10:12:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 353506B05B7; Wed,  9 Dec 2026 10:12:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1BFB46B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:12:31 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 04DC0A023E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:12:27 +0000 (UTC)
X-FDA: 85524785976.28.8E0E664
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id E22EE4000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:12:25 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W2NPrMXz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796829146;
	b=UJr61oYFEsfJCq7Z/dhN3vBRh9IShXKeo74/OerIi+nMxQPnFsViIGYBeVnLKJ5CRsC/tw
	rjVM3lddgcA1X6Rf5Qkc1LZmLt2NpHoY1IOtirPYB+c3M165WQ5qW3bcto6fHOy3Ubef12
	t03V/H1rgoXHs5xNYrKkvBj0ODjvYjI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796829146;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DTjR1TywXgAnV46BZBwfrOhJyucZ/psQ379ZoTjnkKE=;
	b=FUtocy3O5618eEfHtdfyXwvX55Xi+EEwZjJurIllKzqbtt21lVpOQg/WP1X9TInQoEe1u/
	R436ZA8zjcwHu++Kk/m41Yf7tVkm8+SLAl+EYziz+oImp7h/d8bT9Vm3VCE2YKeoeyk01x
	NSnk79NSxH/TxPTMS6RQEZQsqzZnMNk=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W2NPrMXz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B10144FAF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:12:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DDCC1F00A10
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829145;
	bh=DTjR1TywXgAnV46BZBwfrOhJyucZ/psQ379ZoTjnkKE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W2NPrMXz6rFSh0Hd1JvP1IrzJuoNnY1tjLoKJUbqeq008C0V+fcUASlG4rTOCyst7
	 yhXzWT1EnftTAn26TXvtDJveGEAy9/tIqKZAesIhTAomkL/TSrUUWY+lKMPGH2tvrU
	 JI4DK/0I13iwc3Z/1lvkZX9fTiN7CZBFFeCmrHXQAKwtYySFZLT/4rbvjJErIFzChP
	 4WGNGL7g8tiG8Aqp0K9hCDt4uttUihDpmugPa5GwZOX5zSYF2SIyrDCoJnjRW1DzTl
	 1j1wvm2vozbddoZOeNwsEuBDQRSlsckl9fkcU4UJf4FCXmPnSu1uBkA0QlJDeytcjH
	 e6Ft+5Kgb+UiQ==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55725f83eeso127356766b.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 07:12:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEScsAJ08GbIid1JMvisUPalMlQUt6AhOIdUA/kIp7QHuo2m8YtlZor7P5HToNxEgAo+8gHMYsTyg==@kvack.org
X-Gm-Message-State: AB4q+uHuYdEQa7XqSWkHF6nXWmDjLtstmX7MrL0Vlxx+sHH7n2tkBayr
	hyh2DOdLRiLXHi2KPmqHITIWUO9K3ST0pLvePijOzF+FyjXPHZIHvmSZzxZ4iLenJfdUpFV6QJ1
	tQwwogipKaddelq55JsYHpIHx9znKMGQ=
X-Received: by 2002:a17:907:3f96:b0:c55:7047:b951 with SMTP id
 a640c23a62f3a-c55960f9ee3mr236492066b.27.1796829144050; Wed, 09 Dec 2026
 07:12:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208222554.1468689-1-yosry@kernel.org> <20261208222554.1468689-2-yosry@kernel.org>
 <CAKEwX=N1dwxF9aF+DKHB1f33j_2HJ41L4oLve9fO=dOHMzCb0g@mail.gmail.com>
In-Reply-To: <CAKEwX=N1dwxF9aF+DKHB1f33j_2HJ41L4oLve9fO=dOHMzCb0g@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 07:12:09 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPQUwnhDoyy00nqMG_SN=zinYY2uy9i9fNXROS_GK7tYg@mail.gmail.com>
X-Gm-Features: Aa3M54o0G7QrtRKWH1sG_GTtQ8VVW8YLRY8mRRPupE01c9a5-WndTMqa3-NY1UU
Message-ID: <CAO9r8zPQUwnhDoyy00nqMG_SN=zinYY2uy9i9fNXROS_GK7tYg@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
To: Nhat Pham <nphamcs@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: E22EE4000E
X-Stat-Signature: ax33fdwy4rw3k81aueybfxb4y3nx8dbh
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796829145-111264
X-HE-Meta: U2FsdGVkX18+xQdh+pWlLlKnOs5r2x8/37tvEBFBZ3w64GgMzZnIb8Hbn1Gv2D+NFbIRvz15X2rUjj+MxbSAWOkO0e1f/OBNlFskg1G5v9E0c3pcsMm9vGtojeuRGFeZnkKTS75u9Rbst8I7VhfhEyfPjnnfEYsfaEr7+C4vU8pXmeVh+SW+l3So/2cG/yP55+Cp2ZYcUalpBgjNjsfTqEsL13Gze2H+RgziIM4HDkw71aWUfKYxExrVYa1u/CuIiHCgmLzBQ1my58nf9L41L0ffxNxOTY98UXoB/fk7cIKRxhsw8xrbZ/7ILUtf7ipWjCSM7ctCsHBV/0Y9xwR7LxGey6VOLWNHE17yNwpxGBqTtEjcuo6QBPgDHmQrFqeLmexUJfYgmSlS08pelaQesaDKl/witrVTaqOxpuyynl2afSRkprVM85YlMG7QVwieKq8x1jsawKJSDbsl3JOQFq+qndZvwaJWlFoNx8S3LIaQZJbV/OgYM5ru9fBnYzsU9n/lZMpueEVe19fjnFTMD01BcxlVLLGaOJLiWSaW3Xm1Difxa/fnhwgKZ1pvoixyDM8WCVhlBw4nTCDR4dOk2SsJ/j+bE65fFLXBHqThekDtZUDm0yhrGBTfp3x1IyIG7zIonefkIdRVnW/3Q5VLZQQ5p4NBd1XlkKCJ7+t3DWLx3TY0pJWaHLCb1DJ30kgvBE8Fw9C82Imz92KzyNaI8x8ADqtHYQ1PApDnv6ofsuzNUCq5eUiOUfOOYuQuWD/17Vn9jifUjbWcP9f/aY4yvM9TZHbn3VXpOnuoL24ySkDYG16IV1n3iQin999gcmABslTwVuTVvN1S5PkSvjjb079jWeRuq+WYFBTT2tzLoWsFu8E7Kf6PtqsZGiGl8USpVX7skc3MFevLwbOKpevibQIeKsljDiJLp2Ci2wW7mZpBVtcWC06bKMn4CVRDTdNELvrKABoLzTNPOHJZirR
 +nSka+ax
 TvRRvEJgUud4F2EXEMrZmA3JXREvNpONNy6F8sdYMrQqefNUW9Wk5lTkV5/t4KNRJSa+y8nnI5IPuPptHhAjFY248OtVg4fLp36z2JfnoUu1LdmqI1bT8I0nfVXGHhb/0ukmr3o1fxZYPcyQd3DXEByGOQ/mzPPdCKk3fJjR3yN5q11cEO6QdIpTWrsg+CNH9w9Le+m5fc7BtbxDKcUEqFK+uck4ahTh/Mwy6foBWfo9D1Kj35CXbM//dUU4HLH+J42VxGWDM68FJiTJSuIhO1r2KQjnxNJOLPh/JMoYDzrCcHVlWZQ1wcd5X1EMIAYHcIvJMXQUpMxDJNcmFpJ8uzuqKI6Tl0VdL/FYaZDyzqtre8TfhtpIGmguDKCSqYXydNGjOsyUfd32vWOpyY+T/zyywT878w/7noqOMFrlcwRsOronsuZvmSKB2UhhrIf8aos5DEH728V7E3/CMgcex7a7SDHvhetTxeTAr9kXFb3t3apuAUiUzUFcmOSYQ40v8HaUU/OIGa8SUJRN6MUwLh2YOu8QwUYAhP+CEGnExjpBqkDlXfTUWUI4+rZz7w9ZD27wRsuWHce+upSjyHNjAkt079uEAv8F5AW+yETpTHnM+jKZeCf+imr0re5P5eDvilv1W
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 6:23=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Wed, Dec 9, 2026 at 5:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:
> >
> > A couple of callers of memcg_zswap_writeback_enabled() hold the RCU rea=
d
> > lock only across the call just to pass in folio_memcg() safely, which
> > leads to annoying to read error paths.
>
> nit: annoying read error paths? :)

Oh no I meant that error paths are annoying to read :P

>
> >
> > Add a folio_*() helper that takes in a folio and takes care of holding
> > the RCU read lock.
> >
> > No functional change intended.
> >
> > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
>
> Reviewed-by: Nhat Pham <nphamcs@gmail.com>
>
> [...]
>
> >
> > -       rcu_read_lock();
> > -       if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
> > -               rcu_read_unlock();
>
> Yikes did I write this? :P

I think the RCU read lock requirement came in recently as part of the
LRU reparenting changes.

