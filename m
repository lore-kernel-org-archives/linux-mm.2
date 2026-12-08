Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2644B606A335
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xa4jOHZG
Received: by kanga.kvack.org (Postfix)
	id 409F26B05B8; Tue,  8 Dec 2026 05:08:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3BAB56B05B9; Tue,  8 Dec 2026 05:08:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2AAA26B05BA; Tue,  8 Dec 2026 05:08:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F41D26B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:08:15 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 09CEA1C46DB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:08:15 +0000 (UTC)
X-FDA: 85520390550.19.C154AB2
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	by imf05.hostedemail.com (Postfix) with ESMTP id 1A20C100004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:08:12 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xa4jOHZG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.178 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796724493;
	b=jNUtlaYv6VTSoCAsCKRZ3bMmb0mKR+4bv3iOmqR68SYBodEanfxva/iFQQ64KUyL2pRN9k
	m0bPheaXaUVtqbWRt7i32VX9UGB7mbU8io9lr6q8UUu0dZxY+5GUIZ8amUYCv5lXwzRbFN
	Sw0P/OBa8vjFRpifhoRl7WOA56l5YKI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796724493;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RCmnHBQzHJmkfPTTvrCIlifxOQpRo3zD0Wmm57hky9I=;
	b=Gw9jt9rMbRmMfmCLsgotktgxqd0oXyBNQLM3n6IcWqN1qKwOU6RmOnFS3vI+9EQxOpTioc
	SfX6VAuXN8WGlJejFmpwgcdxv+334xmB555TP7MTn3xIW+o51GlTqlwaHQjGJoDui8Axa3
	HvT3b1ZnZXU7l4kQj3X0w5ExjvBrzm0=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xa4jOHZG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.178 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b03815c0f9so7751791fa.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 02:08:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724491; cv=none;
        d=google.com; s=arc-20260327;
        b=Llbc6NQhYMtkIsLMv0bflW2EStOKTFzozjSjGrPGT2SPOeeLLBfYlH7hivSEcohm5J
         M56VLu0akP20lFIXcrvGxDCTvCVLuh7lbZ81m4G9N+4PohZh1ZwOJ9k3s5jM51P2MgH8
         X5jEzTPPhvggWX/AD027YZevxQjEulagjC8vmq/SkrBN48TuDYJQ4dYlqM7qn37Dl0wp
         qMsviglbV1YxIhkFOP9kD8hIm5hYjk1SQMsHFXUuLlC9v+f4vEcXl0mt9Uc92qNeW0Mp
         1TSMZRjgjMrAQ/boWnZ60HioX69C/kTgrQl+x25cWYKjIhk4TtWLErfvKHsQO7HSGdOQ
         I+AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RCmnHBQzHJmkfPTTvrCIlifxOQpRo3zD0Wmm57hky9I=;
        fh=2FDcgEhIiL/+u3R8+XLkrfSXyux+vb8Ai0799+A6cmo=;
        b=aFu5Jomm+44Q5dwALrOZTnpEb8vpwGeSfPa2g/vqza2Y79LmGiwg1svVg8HtqeJSB5
         q7mmLANliUD9CpsSJ3VGEaMnO42qpjGlYaNMVqSv14T2FlrhH3kwEk2zHXMPjuy6woJT
         Me3BJ96gUoCU9MnXgHnGd79+cFdhqwsnxhrnuB3s0bRVNbcZiExmO4JfQj7lkGGVx2Hl
         f6S6jcBxBNe0ncdFvK1eASmArDv/QB9AlmfIr7BqslWCVKw0pie0G7vks89w+R1KSMQZ
         /MacRIBVhwMaNTn9GAYYO8r1LtHHa7lKB7GpdKaiNngdEg70m//Oy592GYoZgY3Hf/LB
         wxoQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724491; x=1797329291; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCmnHBQzHJmkfPTTvrCIlifxOQpRo3zD0Wmm57hky9I=;
        b=xa4jOHZGFKeVGddI7tafmP3kVCJu8eObXSiP7Dp3k7HRRPnL79jCBkUNBl+Y0s5/mJ
         rlh2fy8O/mxo3D8IqMjFapTXACHne3ozhSH4Kwmz7Ix9eI5Q5btmc2IIT4eW2zZjHiZX
         Ew1JDsO176kCiyGdyww74ggeZ6DsViXrQdFHx7jyTpzj3CKvaNL3P7DxdzfbrtT4G3/n
         htCbsv2o3wNr85bS61k5UQsvgce5GjBMOxfcctGYAP+JbJZKB8MmXyau/v5zkg9CS/fO
         DbjvsfY10uEq4T8CKKdd1VsMLcF9xUwYmR7S4SmxzbJGcSqyu7rD3LjYxrUe+GsFjfLE
         p2zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724491; x=1797329291;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCmnHBQzHJmkfPTTvrCIlifxOQpRo3zD0Wmm57hky9I=;
        b=WizUY410+E6nVfOPKZ+JNykkORZSKlOKdUfKPNDn3qMU3A2wDS4omF9qRxWOcjJuN1
         GRxbEfWaX57keYcyYqwXjdWnVPD0gT7Uk9UmyK/XNfI74hEueGxRCG5XRrrDVp2c21QH
         jdEfmB4N8aSBYlJS/SZXzsg494n0pKm5yO3tJEIqQGy8b1xRIyjRRRuxnUYL4DimdkTw
         cTCVT7JfIitYWM4n4Unj+NEponMHv6KUWsONNcPY5MSSoCeopzWwjPPrul9a+u5Sjo4a
         RjNpt19LWTnVpSbt4MckpNl1zuT6VVH5Kd7QYgYSadudV9EK8TTgTjro7iB8lLG+wfQp
         7gxw==
X-Forwarded-Encrypted: i=1; AL+hErGRObpUSfYx3TMWmoPB/p5tJDXysuzooDoSubcTNyzLuwKtgqPrzXnWernFGTH5+fYmQ+gwvswG3A==@kvack.org
X-Gm-Message-State: AB4q+uFmO7ZGW2bAiGZM0r6a9MB6O6lwM1X5sUzY/z58gIXjx95PKX6q
	2RfEen9a61Fz0sCWRTlY8HVR5fvGEkcJBPMnkzBa3pjOkri1HO+P7lbO1p7+c+Jf57lf7X8HVZv
	GYDaFOSFT62AvmtUX58tTC7TwZn7kEnXbOj9dWgP2BQ==
X-Gm-Gg: AZFdTZegyW1FA7YWD0Uf+2pMwUyOvKRiEgy9ZqynpYEgCgg4LtooYLAd8TvdwfbNEsG
	19BdBfM5W1J/P9VbnXGHVv2gwmByOQ//4wW/2aiiuREU9zKIlClH3LQlYHwB/ZgVQOro0r44I5k
	BSe036zJkLtRgLyCxHU+MNUx0DoxJ2jCwR6KVOsr7vDkfzr4HOFfisGGagVufSEPVZh5eSo3Z3w
	F9oL1BPPFA1SXssq1ZttaIK3T5P9VCrLfOhlymAoUx2//qtal+2rEUIhWoPTL7ZOiLeJwlCz5Y2
	NPwKEIKn0ssjTdRG4oWvuIB7tOR0hXzN86Ack7CJnIWr4pAMiDoOAArLlxYQy2lpIpk8/uLFCVt
	ODnY5vkaybC/GX7l9X3pdiMUljC1HDt01PxsPsMtHDf8bCpHeLFli+8eKCwPJNXHEoWBXe857bi
	KLAiwfHM8VRveerQm/G0DMobcfHiqWV0JXXGw30UAXTSEBXywfvS8olRw=
X-Received: by 2002:a05:6512:3402:b0:5c1:ace3:1297 with SMTP id
 2adb3069b0e04-5c386186ff9mr3612212e87.30.1796724491316; Tue, 08 Dec 2026
 02:08:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207210723.703678-1-usama.arif@linux.dev> <axcuvMMSzb7Y8y_-@google.com>
 <6dbedd8a-2703-4889-ad47-cc3107201877@linux.dev>
In-Reply-To: <6dbedd8a-2703-4889-ad47-cc3107201877@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 8 Dec 2026 17:07:58 +0700
X-Gm-Features: Aa3M54pV7621CVm6GITlM0cL9Uk_wewzvfttfXp5_LrfUtl7ftUGVgDg3t6cci0
Message-ID: <CAKEwX=PE=LRN449-s8f-TGRKsyfVTca23fsMBEBw+3dGi0WLog@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Yosry Ahmed <yosry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, 
	kasong@tencent.com, shikemeng@huaweicloud.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: gft1kcs3r5r4twm5xr7ommh79ap9r7cx
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1A20C100004
X-HE-Tag: 1796724492-369068
X-HE-Meta: U2FsdGVkX19ctcDfGOjpFETQ8YzR3s+pca/5US9SRucsu2qkjNoP68Z/MUgdzr08TiKjGddxtkuytGt+W8g3UHeccxJv+23o03HPJCPCAO2QyEgXKN/Xj/fHl5nVFZgq9pZRXdbn6uKQ3KgzxsGUeVtchAPr9+bAgRdpDCVCjAPFN/pHTsd/oqRHWYYdb5TEXVnvZ2TA0d8yuQm/z8niOgYEszaSE743euKFeC2SSdWcTjs3YwE27U+TQWJHuGWQV1hB2IHDAatDun0HENHll8n0kncnVms289GZGgLtBUtWIPhh4KXmQbWgS888+WEu5sr0a9BeAH5G7xgjjt3KtSiREJJVG6DJNkrrpYYa08h88/pkLUUZ9Re9N/04ztRCud6t6npq+jTOweXhzti4aN/RJthKFzL7l50QnWtRTQ0+Y1NwTRmfQnjhd+/RTt3OaOvqH6m+R/24b/U0W/zbsHGn0QTlIO5tBq/Hn9fbXKIceB0b9Lx8VR3XOyH++bA1NocD+R6lU22B4+fFtvh052v6biM9ekJBCj8y0U5GwC7CSEv4psqhGBEEilRUxeo6C1rat3+Zgovo/l3uKDLv/6TTTgz/x1J5AOLXrHBFkuVJ86bTGDz6GD0+hDdAnA/6jd1FCp9lVO7iwie0NLwVNAbBNwhXv4bLDgXBo3bNOuNbjWdUblvTaFFVggOhrR+IbpEd5rLRs0XzwqjDe6YS/extDU3se2y3ORflawWdASINSdiL6qcTbZvUQvE3KDDg4CIv7OlZjubVR1PtDO7MwmMeqbn8TlIqoqkksEE5fx/1sD/Oc4V16fWpXTxig9ZrLYhsS1XUln63PRZTb6JI9RS0TKyauPQgBhCe+O10xACPT5DFaxbhQrlSwIp+uyDmXCimnHbvapBINy1r3jUpPGvYp0hm+gTztTDS1cLgAuwXiEtU9uikBUMCHVEnP2geKCo3SJFGe1bSzBiarAK
 sM6kk/Ph
 ATmVJRyPuPd17AXWuWBjRz5efrJhivoWuEqBL3Ko2xLz0dNCmqZQ56fPIlzuO75Iw/pnJ+20yL/rqdgBIHbLs+7DSuoqyoZyOc41E+66pdMT33TcnoiYxqloD0KAV9GgkKgqpt7INl86K8SZj4KLehemtSsrRR9oVkMMA0XupnXRYjvfLZ7x0g74HzuE8q/I5piZ13Ec0/TqlX+gf3x+hCaONNlWYJh2mbNOwEyTy6+6RNjcRs9UCAa0jSFjtD0f5j9icMhb/aefuF/VZ6PNeW8rigziRflrPu0ojNb5/1semtyq0WnN5GwfkcbtQuhpsqWEyaf4QdTagKSdcYXgFvWXSCnVpDQeViWxxm3/ayHdCGzWlt1zTj0r40JJ6Q5j8cXOeuQHyEnyQCddXwLvbYU5YTsD9fdJIQ4g6JedoefNzw6ynsHQe4Ne/fRHr4Ysor0FpqxK2Env1bnPDys67y9M9ljjMwDQkoG+G+YZQtxuwuWyvZ8/CBykTf91VIcHOUMEdj7zRnFvTAV0aSRAIw/9XcPKrtRpmOUIg/4V6q+hgpuReP3LqDnuQyL1UuxpazF/G1FAAsNbFNw0Flh2i1XyLozMvbeXLiJM/VE/rR9Xxny608CfixeNOeOpyOKGQWMzMmR/1c1AfQdg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 7:31=E2=80=AFAM Usama Arif <usama.arif@linux.dev> wr=
ote:
>
>
>
> On 07/12/2026 14:10, Yosry Ahmed wrote:
> > On Mon, Dec 07, 2026 at 01:07:23PM -0800, Usama Arif wrote:
> >> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> >> synchronous devices") made the allocator take free clusters before
> >> nonfull ones on non-synchronous devices, so that the slots of a reclai=
m
> >> batch are contiguous and their writes can be merged.
> >>
> >> With zswap, swapout normally doesn't write to the device, so there is
> >> nothing to merge. But slots still pin metadata: a cluster keeps its
> >> swap and memcg tables until all 512 of its slots are free, and the
> >> zswap xarray needs a node for every 64-slot range with an entry.
> >> Preferring free clusters spreads long-lived entries across the device,
> >> so the metadata grows with the device size rather than with the amount
> >> of swapped memory.
> >>
> >> On a Meta production host with a 256G swapfile behind zswap, replaying
> >> two hours of swap slot allocations and frees with free-first populates
> >> more than twice as many clusters as nonfull-first, ~180M of extra
> >> metadata, and it is still taking fresh clusters at the end. Left
> >> running, it would populate the whole swapfile, for 640M of swap tables
> >> alone.
> >>
> >> Let's treat zswap like a synchronous device and fill nonfull clusters
> >> first when it is enabled. Discard devices keep spreading their writes.
> >> The cost is that pages zswap still sends to the device, on a rejected
> >> store or on writeback, may merge less well.
> >>
> >> In a VM with a 768M swapfile and a mix of short- and long-lived swap
> >> entries, free-first ends up with all 384 clusters populated; with this
> >> patch, 129 are, against the 122 needed.
> >>
> >> zswap_is_enabled() can change at runtime, so evaluate the policy once
> >> per allocation attempt. Otherwise, a toggle between the two checks in
> >> cluster_alloc_swap_entry() could skip the free list entirely.
> >
> > No SoB? :)
> >
>
> Ahh forgot to add -S when committing, thanks for pointing it out!
>
> Not sure if I will need to resend the patch(?) but adding it here:
>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
>
> > I assume that with vswap we can get rid of such hacks/workarounds
> > because the virtual and physical swap spaces are different?
> >
>
> Yes, with vswap zswap entries only take virtual slots, so this
> would not be needed.

We're just kicking the can to vswap allocation, lol. I think vswap
will also need to subscribe to this function (I don't think I
subscribe it as sync IO).

But eh, nothing has landed.

