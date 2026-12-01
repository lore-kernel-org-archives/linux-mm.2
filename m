Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E3D9606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7SQe/tf
Received: by kanga.kvack.org (Postfix)
	id 336136B05B4; Tue,  1 Dec 2026 09:16:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 30DD56B05B5; Tue,  1 Dec 2026 09:16:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 223E56B05B6; Tue,  1 Dec 2026 09:16:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E47E26B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:16:36 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 70BFEC0EFF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:16:36 +0000 (UTC)
X-FDA: 85495614792.29.B6C4AEA
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7746C1A0013
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:16:34 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="T7SQe/tf";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.208.177 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796134594;
	b=26rUseS4CnSVtvBidRlVRx6lMxY6EEgVpuwhaCzK7ABQksVggvJ9iZzCguuoHn2egvyWHL
	17AM+7fyq13hE2L7xl8zrYBOECoSxvX3e/odRYW7c2KCYT6eysss+1/RvJMbZduNL/NVtA
	JxPEomwFQ8naeR83pdePpun/usYWZfs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134594;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N2FRMY7I7KZqKmkdh7BrEpFAc538Wowye7I3sY8HyUU=;
	b=FYmK/JX/AN54kdHzOZBuRYsSSAeFw7G8zN1gDTYcRYNdhUwmlK1t2E/fhbl7N9U3n7OS7+
	F6VRicgkaCiEDLgvqbPznyj6IuE7i/wRSBe5IE3/3xxBTL4ONPDpykeXerFP1QJFrIznbU
	vWUKNLVYktS+QzRt+SL8b7gkt4a5LDI=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="T7SQe/tf";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.208.177 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so112107891fa.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 06:16:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796134593; cv=none;
        d=google.com; s=arc-20260327;
        b=iinemRJzpNYIXRyWRsvOmYwe7+4EW/AvV5WHwSAB7K2CBltip3501ZBhsmxbdPNcKK
         +SSk81pzkhkjQEuu9f8GHGiSxvHX4Bo4X1RaGITjydJTk1IsqLiZeTxyHqAhKrqgLSyO
         +UBLbIFe2gQqQctxws3FArdWEw+2eDUYs0PJhWQzy+vOxVK8KY/EJwZomAMA/rAFBgh+
         Xo9Cusw1AcV9DIH35G3njXkziMoR6gKAUils+SGGqkoJzltjMEpvcnVHb1jJHEQ5b2L3
         RStilQgoFSDLSca3Y8CoAylXCfQx3X8JgGn385DSY0J9MuktXqaGW2pkDvtAOkO52lyM
         XFDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=N2FRMY7I7KZqKmkdh7BrEpFAc538Wowye7I3sY8HyUU=;
        fh=sWVC06gJfgyLRl5tsohFrOiL+5TRWHV1edS3wNcABM8=;
        b=aFfQWq3ydqJUR5TjD2FEoODJYIz/QkKcKwCEQdGimvgkA7Q3nOwJ0LDNhbEgyowdPW
         QgYPbZGWCIygqkE11OAZ+uGgETBTMqw21BJNIrKbTj40cOCo6L7EsKZiV42RwRxs2tH9
         0coyPdCnU9piXDkvUqBBY813D6rx/X4DhJYXX/m9lPHaZEWlpempfyL41f0gCe2rAWej
         OYS3aqHVwET7New82wz1W68HEIC6KtBk46d4WnB2wwYshwEpylCeLEFb5awyvCWLQnft
         zXROcV6UBrdNoSASLz8EBMBdJiXE2YdenF5HzEeT90cRyJ92VP58Yc22VnScEUNUzGxS
         XrxA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796134593; x=1796739393; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2FRMY7I7KZqKmkdh7BrEpFAc538Wowye7I3sY8HyUU=;
        b=T7SQe/tfZF+gg3p5vlxoUQ5v30F7aAUl8B1/jZHCh3eNw5PkGTwKiP03F2iqr3Rj8n
         KPK2JLEaACiqhNw0tHXwfxIP+LpNC7Kssvb/apyf08xjq9vQWTgo7/v+XyCNAkJb4xYh
         Y/Om9uXYyQnctCI/0QUNQ7DUSTIZgcLHOS55fZvXLAgwvYxKnL4LTu0lGx1eQwmF1trx
         1x+bW2bmmIDicegNO9WgMWfygVLpqWeNWHWL8kwdcV2pcqadntKa/D6LChjdp74Kvcjp
         ozxzZylzVCH1l5cS44LKTKcNCsukyoFqidNkOkUS0aef7rcfgT4RsjFzA8nA82kzEfo0
         bSSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134593; x=1796739393;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2FRMY7I7KZqKmkdh7BrEpFAc538Wowye7I3sY8HyUU=;
        b=Zjy3mDWOx5tNaggjD+7x3x6hWxz8ahFY9vRL43J5pmk0jQZPmx0OSPuXUCiSXhzs8x
         uxfWucxMrlkrH4BEl4ItyfOevEPuDwDQ77Ht6JNtcdzcycs5K+LNrN3xKvcg9Amzo4u/
         Szpgj+V2VWUPmqojr+uaNt4cpSQXIVKAM4n7RFDtNYwPfQ/SvvS9k5t9FjqVO2fjeSpB
         4oviEIbAah2OPvDq+B2z5v8OmNjLi/FGtJJS9hKslgMUltk4mcQ33OQf5TcU73QJcrIx
         tcY4nY85kA77ngYnMC8ZPGEXQoNna1+PHabEnWB1s/YtUqWhVlJhIc5DHy0nkaJl7dT+
         L5KQ==
X-Forwarded-Encrypted: i=1; AL+hErEz8wYTSjzfrSnaLd3+3TOmZQ6AusAmhmrsFwpmz0l5niD2HTZBi7oSiME5CEdlzLgXXbeA9jr+Ow==@kvack.org
X-Gm-Message-State: APuU4Z/8tDpipx1DtkmcyaXMw/u7/pW3bqlimZmBFxBGxWY5ebhcjqqx
	lOtW/8mhwOGP0aAR4q208X2HO4WR4ei89QvsEAL55OjGBK+qX2MaXOZGcA7EmlfhFuHOFoITbwz
	VJIaEsoFXSKEvqSUIp1Ha9sSutOz2zaY=
X-Gm-Gg: AZFdTZcIXgJ6zAE9uuYkWQuT24EEEcsZLA7sbpRUuR4EA3dLtmnbGDo/8U9kyg5EmQV
	VpKh4NAobysCEabdx8wGWWM2zf/kgONN6bksDH8OmPUYts5TWrWZr5J4oHVyoQnvg181qbRbHqz
	TfBaAPtGZzrZrqvdMdAodRQYos4HxXgg7rDrjSE611Z6lhFTOs4uTNrkvoPxROX3jASPM7jMlJs
	zKNAgJOxj7hhnm5vVuQGCTSfhtV+RxcUHJp8INVTlpqWVtnjIMfjYJzEGlXIt7WP+XA38eOM2Cj
	cj+HRxcVjF4bsRNY3mICi/NBDZjz+MZPlE2QdSrs8hKWnmWjqK35mtrcGZWH8/8BUMhPO6Ucffj
	UnYMPS5lbLSKKgkQxzTPXiPfxIm5GlcanjY0bc/JbGHR4bp6MhnHqFSVwnuSd5oVNoYQ=
X-Received: by 2002:a05:6512:2522:b0:5bf:c94d:4b49 with SMTP id
 2adb3069b0e04-5c1b7bcaf55mr9936655e87.12.1796134592562; Tue, 01 Dec 2026
 06:16:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 09:16:31 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: lin2530632123@gmail.com
In-Reply-To: <aw3ErpDOoG3FBr-C@pedro-suse.tail5790ac.ts.net>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
 <aw3ErpDOoG3FBr-C@pedro-suse.tail5790ac.ts.net>
Date: Tue, 1 Dec 2026 09:16:31 -0500
X-Gm-Features: Aa3M54pPDecQf42GIdFJcJGWa59-PAg7z40euUzacBQtSzq090qMKEuggqM-ccs
Message-ID: <CANGjgdn+yr9wJ6Qw6MDRUYohp-6Z_bvJa0ge_hOBYx3k0KYeYA@mail.gmail.com>
Subject: Re: mm/mprotect: testing a zero-offset fast path
To: Pedro Falcato <pfalcato@suse.de>
Cc: Dev Jain <dev.jain@arm.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 7746C1A0013
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: dcxzeafj6wb17966gdeghqu9a5ic8qi1
X-HE-Tag: 1796134594-778156
X-HE-Meta: U2FsdGVkX1+ScKoLIv+skbyTnIEG8myXplA/YrbvJr4cGr66LUlQx0IDOwQ/fKZ99qHTYRC0uUB8BszWcDFcMaxugARZZvbxN3Nd5Kty9VZLbKY2HX9Ownp82cEMTd/OlgZGONKQNVEWGv8FxNOsRMqSI0fSFm6suEFAe9cRh5bpMKTbcceO5SjclWU5b11UtxZ6el3gPYIQkVvBeZ9/+7KCEj8o2ZkXi7e+eYLA6XOpilEKUSEcYnM7wzfDxKW7Q8e11pkqxmCQK0oyoe7RMiKyEkLrUkS2bFLtG4NE2uT9/UR4hWxmRMw1VnBZoR23+OiYZt1tnk51P/rI6kT/tlPJ9fCKYvcD2iABwaYO96BLTGhItSnHl/O5FEommeQ2XT4n5r0uaMOw0uBjXsMHdvxViOxbPFrFrPb/LHnl/VwUe630PV0WquKUIZ0Z5f6LPVkU1i//dRhYCKZ9cIjOp5QWfaSd3ge8g2hgGhwThZAuAT+DyDQOYmELFj1Zk0KJrPQv+iTupPNcWU77/rnSub9EtZztaY1HS4clFI4XhcnfMB4P0AWamMTaJg7CmnhX7G3f2KqTmXDkG3fclbNuJR9pBTgQAB9LeNBxa42g2nGFUW+Gr/c0LNSJOoJB7TImF7ADJ7c7cJSH8tJWyzjvKj0+siA2gHm1K88v6eXeQMiBrJEVkvtuu6K33ky6lBIAx7wXnzR6fJauFlJNNTYrMzsDZ5DbijpID3+bhd5Xw6uQwQhy9zQ5+33Yu84cXlm2odMtF/XIpBofe0gzkeo4T9zQfR62FoEV79EhnQVby3yvDWKUtJqdDSqUKPsq2B3pO87hmF1SHnlSaRXcbLEpFTS6KCHquW5fwgIyOYLC1V3ppYijus5FblhuEc4sO2klzcdRr1zL8VzMaTvHOJTjw+lzPjhrV7MppxuZSboRl7Q0+P2D60V0IWOzPgjK0RsEzVTD9NulZMjVR1ODq0u
 fzS9FOPU
 Vk94zPi5hx7sqBNOl8wCa3+ZCC92eR1wwIGnqYtFq49KcvgXtRMR95VAECb3UdAPkRxnFAxHx1ZbxingH2L6av4Ux9heVxNRjQOmtVnYzyi2VyrZE20LdhkC+t0xiv7rU7p9b2QRJD7Oby8hcGctrewnGHYZ6dG9xDPxhe1BUPzLCp87+o4s43ghkgpNt0PCxJyMaHsXuIDpXVvy/ct9cyrhw1L6ZG0nxJ6Fq4XOmwsj+ry9sKdvuCyMgHIfOoyi2db+Tif+3R/BrlNsI1TrIt4f98a9Uj3LYLMYWyfsFNINs0GYmA7TZkkecGoVY7qvYWrlyi3VQ7LpYRdbqeAP/Eo9WRbomE+0Q2H2UrGQCccJOgO3tM/q7sSroobN2mlaJdji8f/fbhr4GKrtC5BGSmxBCdLRqkxGRYt2oq2YgxmiUpVCkzS4hbW1ogQRsFad8vAFhQVl+ZX9Ic64Dbh8HegIRI+iLNkfs8m1mxfNEzPbX4sCtJbmA0KD2jMtWiMQB5y4zwRRpzrNb1woK3IzbYCar8oiIFwvYyYyb1PNFEJn+iERerEc6UI4Gn8oHXc2tXN+yjTo6TVlFXJywpzer8wNRjfShvxo5l5xI8gFzKu6u4esfrKYjRM66OTnRUYft4Lu+ySpI6PgiRKjSdBSEhzhaJ7iPOj/O/ARy+WHEx5+SdAM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pedro,

Both tests ran on the same x86-64 machine (i7-12700KF), with kernels
built using GCC 15.2.0. For the follow-up, I used the same v7.3
kernel for both settings. At zero offset, the kernel made the two
calls as usual in one setting and skipped them in the other via a
switch. In a separate check, both settings handled the same requests
and number of pages.

For this follow-up, I used the same 128 KiB libMicro test. Skipping
the calls was faster in all eight pairs of runs without probes.
The time per request went from 2.465 to 2.373 us, a saving of about
92 ns. Even with the code layout fixed, the saving was close to the
original 80-85 ns.

The first test compared two separately built kernels. I checked
the machine code: the stock build inlined change_pte_range() into
change_protection(), but still emitted two calls to pte_advance_pfn().
With the guard, those calls were skipped at zero offset, and GCC
also emitted change_pte_range() as a separate function. I repeated
the test using one kernel because the original comparison also
changed the code layout.

Thanks,
Chengfeng


On Mon, 30 Nov 2026 18:48:21 +0000, Pedro Falcato <pfalcato@suse.de> wrote:
> On Mon, Nov 30, 2026 at 05:21:47PM +0800, Chengfeng Lin wrote:
> > Hi Dev, Pedro and all,
> >
> > On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
> > benchmark used by MMTests. Before timing, it writes to a private
> > /dev/zero mapping to populate its pages. It then changes permissions
> > between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
> > In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
> > took 8.1-8.3% longer on the commit than on either parent run. I saw this
> > both with and without reading each page before removing access.
> >
> > To isolate one cost, I kept batching enabled on v7.3 and skipped just the
> > two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zero.
> > At offset zero the subrange starts at the first PTE, so neither the old
> > nor the new PTE needs its page frame number adjusted. Nonzero offsets,
> > protection commits and TLB flush decisions are unchanged.
> >
> > Means of nine uninstrumented runs per arm:
> >
> >                                    stock before   guard only   stock return
> >   libMicro with read-touch,
> >     us per 128 KiB request            2.462113     2.377241     2.456938
> >   Separate 16-PTE fixture,
> >     ns per NONE + RW round trip      2669.41      2591.66      2676.70
> >
> > The first row averages libMicro's default usecs/call medians from all
> > nine runs per arm. libMicro filters batches within each run. With -w,
> > the pages are written before timing. With -t, reading each page before
> > removing access is part of the timed work. The result is time per
> > 128 KiB benchmark request, not syscall-only latency.
> >
> > Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/return
> > baselines. In separate observations, all 8,192 batch queries returned one
> > page and all 16,384 PTE advances had offset zero.
>
> This doesn't match my expectations. What architecture is this? pte_advance_pfn()
> is a fairly simple function with (AIUI) a fairly simple, predictable branch.
>
> What's the difference in codegen? Could it be some artifact of code alignment?
>
> --
> Pedro

