Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 702C7606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2Lit3Nl
Received: by kanga.kvack.org (Postfix)
	id 629386B05C7; Wed,  9 Dec 2026 19:24:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D9A26B05C9; Wed,  9 Dec 2026 19:24:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F0726B05CA; Wed,  9 Dec 2026 19:24:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 21E636B05C7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:24:38 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2A49F1405A2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:24:36 +0000 (UTC)
X-FDA: 85526177352.08.A6C2859
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 3B1EFA0012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:24:34 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A2Lit3Nl;
	spf=pass (imf25.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796862274;
	b=Kjzl0afLb5YMom2EHpgbAte3kYoTPaxhVl2/csbluWxxKvBAyGuvAYsrstUfnX6eyF/E3x
	w0351eGn7vhgVLBL5MbqfzHu9B1lctF6trgvhPi2ZnUEpgy8OuoqFXj2SfJTrAMliZ6/QG
	DftdKFnmPqIdCrIJCKjvbAdBXjiJe/s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796862274;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=veRHEX2rWGxOG5Gq08h23e1mcydedp/BgEyvq+xPLh4=;
	b=pmq/cpqw9BuVEojK27BLMHgDxwRaqJabS6wp+bEzQ4ZtgeKkJUOslihnBeu9rgllprinl3
	tSW8gO7wjm4K0H9tJIQlvXp2535tGD9IHZo42ygsuy3mvRX5GK+NvFnvyevOtxJVa78eGR
	DJzSE1quH+mfO2LUFRY94igxDeAV3z4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A2Lit3Nl;
	spf=pass (imf25.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72602417EB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:24:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55FD81F0092B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862273;
	bh=veRHEX2rWGxOG5Gq08h23e1mcydedp/BgEyvq+xPLh4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=A2Lit3Nl6unDZql50ZZHkBXRRyIzA4dni1GV5Fk+DI7QW0Qsx2pOpH6VX64fNjLgt
	 dtllk6hr+firjxuvXehMcViw5K38TmXPyKynCvM8YbU8QomouFa5w19u2YX9syzdhw
	 4jkEdjuMb4JA6i+xrCZSTV7cVzZskaA5HkpRjwGRYtEIU7/sEB9n+3G5W7GKIBI500
	 Iq5Al77Gp25HdOz1Au/Afqp3a/EZmetVLPKEb8U6u5XRi/pUlbeVqUMoFYIJY617x4
	 RrErJih/sd82ctkemISANsNC/ygVajjMBJkHgW3jUPaYo1fr2HVJ+e4OoadkctkUOe
	 dYx/2x78M2IoQ==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5273da69b9so237848266b.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:24:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFMkMtFUJhZlgbBCwHjndz3UW+OwoeQXmcS2M8yE9f9qvijfSJki3Bheu9GfhuSZGHkEqW5UDCGGw==@kvack.org
X-Gm-Message-State: AB4q+uHBNgqxy9nHdASOgaLIVQmPJkb+0xzfWnCFgdX1jkADYGHVtgWI
	vALe7nawO0IXbRHmXwZObRYBxDoD64c79mhzOyOQhxed4AYXUQK2H9BnKQ5/hLKMIg8os8xgKOw
	Txm1D/P11fRUYwHEHkwM5bZ22Wv97oCY=
X-Received: by 2002:a17:907:7b8b:b0:c55:a843:44f0 with SMTP id
 a640c23a62f3a-c55a8435330mr93697966b.25.1796862272332; Wed, 09 Dec 2026
 16:24:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
In-Reply-To: <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 16:24:19 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
X-Gm-Features: Aa3M54psGxG78zKJW6bqHZS1LfOYh1uDEfuH1lCZASiFgfjqJ1tcE4XqgG9dCuM
Message-ID: <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Nhat Pham <nphamcs@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3B1EFA0012
X-Stat-Signature: ipcqh47as5m3b1uwmstmr6aofzun1d7r
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796862274-80252
X-HE-Meta: U2FsdGVkX19lUa7xkRkb9soC5rt+CGRiPlWHBRCrbFq5qt4QejUI0BzYikQFCiJMNMofXTLaBTV+H9mULdUg/cNBKlsT4Ft6cDXKK+TLX5ES4HmkdWhkfihDY/4nw4FJumBGcw2Ql6DWZ9Nz2EMHR9b098qoAQWu+mR1gI9zmypT4LAHwRgE+p1f9TsU6prMquq62S5zNtLq7rf1OTu9U98e3C9Uq43GVkHqL/kR7/hu30QxAL7OsjFIgj9Rl9qUJ2Xo8A4CdFwq6ymTIPQCt2i5sHSBMW8uDmrRK6MAY7/ZYtjkZinTD71eoGGNwVRXSJa7vEZ3iV6dNBZoZhUP9ceeELsx3ocboiidej+NaJkeoOkFH46d6EKNp/OKxm8XX6gneLDnu6MUSioXNH+DTEJdd07kdRzzrCwrHKsKJaUXwQrlGKuJ8DvcwuNnfAFxz8Eiw8cga0z5XHo4l2J2CSN39MpY7q5HxpGwsFLuT9beZDILpSzemznNUy3bdec9+b5P5Yj8QZgqTpXjCaySzCMW3sLPPtm29gfGzglR9NMUMpUNdJ27LuyGbfWQAObCkkft7Yb3C9+OggFG0sqzuooADWikJYgcifQgGeQB3NwJgfot1wxegQ9r/s9STtT/D2DUbncGaAwhyxPc03kQtif7BwFymnK2T4VCQGpyRhaRoWgsaxCirN1dWFPKz7cCnRsO670QnATUOXXEZRxwf57WZbmgQFy+A4LJEAu3w5AVa0rNFp8dkwCpCf46/y9HPXl4tv2MZ5ErnqtVXFLNiCM8HdC8lrmQaDoFrRowJq1K0gR2CpgMYs7RZXEtzvZrpvCHEPsuXIhYGrgAdS6h3Rxz9+35vLAw0/P05MGszhVoz+yApSyvE9BxSFkneAYQd/RXG3+/2iAKPPOwnz73SL4DnUfNoLqhygR2jfirBEhPYFpWU1RGjNTw0S+YzyedXtHyIV5rVMiox0QjC2T
 40V6qUdv
 X6Dew3Mttn1PnAIO8MXW/sx02tzgPhzXh09XdlbavjQiBkkeJApCt0XranmLXCffzCBvyZQ6JbFb6AzM0nPyvBezfDQLF6TcI+Devp5HjNJ/skrJgOlzkxuERuBDk1WGHy0uJINZmG7Yhra2aeh+JxwTF5GSP4e9nPXdqjSpqbTs2fM+p8btd7khdP6TjQXG28j0q20WeHsOj2ErS9mbDUYfsnvFvL+JStNIBI4g18j/9FH05WOTPaoYQkfzH/WRItdzdtj4Pgf1sNd+8YXP/+oM/4KkFpvbgOm2YlQkganqWzky6csKnFpfiJTxzbPDqPR+CnqX/sSA71Uu/rmF87xrr0uE8bZsf/t3s9jFjMbo5ro5j1tq2ihPcXH6zVOZgi8Xc2QVnZpXOm+V+s0oqFBfONzD2qqL5jWAPEbanus8fR7m8fM/y/hOf0GfwFl71IblcdbRqq1oEeMAQd2faIxrBiYSr9eL664Zpd3QnjdpwefzpJgBYfr8hIcbCShr82Od+WcETYEYZCbHbmb8IrbqW9dKDw5gjlm6qhPwBkLXOXV4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 4:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 2:47=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wr=
ote:
>
> (+Alex, who did a lot of solid work on zswap shrinker these days).
>
> >
> > Zswap writeback allocates a folio in the swap cache, decompresses the
> > previously stored page into it, and then writes it out to the backing
> > swap device. The allocated folio is charged to the memory cgroup that
> > the page was originally swapped out from.
> >
> > As the folio allocation uses GFP_KERNEL, the allocation can trigger the
> > OOM killer if reclaim fails. This could lead to an idle cgroup getting
> > an OOM kill somewhat randomly due to a task in a different cgroup
> > invoking zswap writeback. This is possible in the limit-based writeback
> > worker as well as non-reclaim shrinker paths like drop_caches, which
> > unlike normal reclaim do not run with PF_MEMALLOC and therefore do not
> > force the cgroup charge.
> >
> > Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> > writeback path, similar to readahead_gfp_mask(), to avoid invoking the
> > OOM killer. To avoid the LRU walk hammering on memory cgroups that hit
> > their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk o=
n
> > -ENOMEM.
> >
> > zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zswap
> > entry was already invalidated, which would unnecessarily halt the LRU
> > walk. Return -ENOENT instead.
> >
> > Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiat=
ion")
> > Cc: stable@vger.kernel.org
> > Reported-by: Chris Mason <mason@kernel.org>
> > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
>
> Mostly LGTM. I wonder though, if we should only change this kernel
> flag for the background shrinker. The other zswap writeback mechanisms
> already happen in PF_MEMALLOC context and would not get OOMs here?

I don't think it matters much. For memcg charging, PF_MEMALLOC is
checked before __GFP_NORETRY anyway.

In the page allocator, the only difference I can spot is this:

          /* Caller is not willing to reclaim, we can't balance anything */
          if (!can_direct_reclaim) {
                  /*
                   * Reclaim/compaction cannot run, so defrag_mode's strate=
gy
                   * of enforcing ALLOC_NOFRAGMENT cannot be fulfilled. All=
ow
                   * fallbacks rather than failing the allocation outright.
                   * Not for __GFP_NORETRY: those have a cheap lower order
                   * fallback, so failing beats fragmenting.
                   */
                  if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
                      !(gfp_mask & __GFP_NORETRY) &&
                      (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
                          alloc_flags &=3D ~ALLOC_NOFRAGMENT;
                          goto retry;
                  }
                  goto nopage;
          }

Here, the difference would be that writeback allocations will no
longer clear ALLOC_NOFRAGMENT in some cases and won't allow fallbacks.
So if the memory is fragmented we'll prefer failing the zswap shrinker
than fragmenting memory further (e.g. by falling back to a movable
block). Practically, since the allocation has access to reserves, I
don't think a fallback would actually be needed.

>
> (Might actually ended up being positive for performance, who knows -
> just trying to reduce blast radius for safety's sake).

