Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AF46606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 16:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iaJgfF8j
Received: by kanga.kvack.org (Postfix)
	id 591646B00EF; Tue,  8 Dec 2026 11:16:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 569466B05B0; Tue,  8 Dec 2026 11:16:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 457CC6B05B1; Tue,  8 Dec 2026 11:16:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 132146B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:16:07 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 938004012A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:16:06 +0000 (UTC)
X-FDA: 85521317532.17.A6901C0
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	by imf19.hostedemail.com (Postfix) with ESMTP id 8D7F21A001C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:16:04 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=iaJgfF8j;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of surenb@google.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796746564;
	b=QiTP2lR+kA2MInrYaspKTv980NdO7CgTWzGgThi2SBo/MN5E1P0v8RfbxcTdNn1AP3i04F
	ymxIAh32MApYaHNXyLa9rc5bpMLuhUqCqYIwaq8+VYxvIgKzcdP3afmG0863qcb5QvxHp5
	xbhlS98vp0yJ98Vjv39mYqzSGgsUmgw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796746564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=So7Ock+bk+Mguovm9w9y/et0aFTJDJPBhgvInZbs6YQ=;
	b=kJZEyVcunesrmYqwFGR5PrlPa6MoJV2bGGag0BmaiVFy9fRbi4eYy3M/tciugH1wQNoT9u
	0NPDb/Oq9KytbeQ5e/APiroKdLAYla0ZfLReKVl0Ltit6Tnxo8m7/w2j3a/xrxS+c+MwmU
	mxvfKZ42avR/udkfhL0nK3YoqWTQQvg=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=iaJgfF8j;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of surenb@google.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55be673e029so313411cf.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 08:16:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746564; cv=none;
        d=google.com; s=arc-20260327;
        b=MN9yt8LHvBp6UKxcLcjKOQ6UKE3zDn7VeeTYEk1wddfyQX885x80El2BF8K9yWYjsq
         H+0NTsJ2msyeUAzWZjF0Xq8E8zCm4FjrfAx1UcRGUupVeUcvYLEEHgkPW3Pcb7pcfSvJ
         JTtQKkLNA86scrS6T1m7ErlqotUNefjXgJPX7aX9SQqxBgqJUYzDdU1aXE1wDQk4r65G
         meyPfvYy0//y/OpylBBB2IixMCYcOPpi4rkwB8V/aGeYg20/cAsnAlV/godjJyD0TVqx
         egKENLkXwUwb9yl2+GlGE2kQ9LA1jgjGrSxERsXvwYxn+ftFEbeuZBntIOuDviPFwoGz
         SamQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=So7Ock+bk+Mguovm9w9y/et0aFTJDJPBhgvInZbs6YQ=;
        fh=3H1CAAqmWdW1dK3vqJpw5xHg2Z1bONlFnZ0KnzlUGYk=;
        b=exfPMP4qwVpuRsOvlUHmZ/PbGSnLJqRoE2Cn2rWS9yfZnxRmqeGG35ERgw9BcY7uLS
         xTVahJrQhAgT2Yab71H6OMYbk6BSrDMwnRBHWZ4lZWRIugcijmrFNZosfXJw9aiAaneW
         FDDkykl3ozD0crif+92qJD+mngOUL+9AFXegRNqR50091IwXs2eTvo5bkPgA1IqICh6r
         iHM05urEMvedpTp20apPW3Iu1s401AsFXiN2jh5Ra2913aEUvS40+NYjcTIjwrfUYkJY
         +2zamAUg4P8BpAa/V3AWOKmI6LoDIn6gChA0v5lcXsxxYrPKwqBrL3kR4xail8PT61vW
         se7Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796746564; x=1797351364; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=So7Ock+bk+Mguovm9w9y/et0aFTJDJPBhgvInZbs6YQ=;
        b=iaJgfF8jv0lir34xc+D/klLdF8hy9+T6QhYKjYCyiJH+r9EYj4PxG5Z5kF4eda9lc8
         9YMP19eyq/IZgOLgEWsR288vxdM0ysqBO72/y6AZyOpFBDIgG7O/v+KY3AQUXQtLt1r/
         aBgPrsd+EMOj2x+l3TKvPSGD+cBLC2tEH5oVECX7nFNWaw/5I1ubic6uFedsnqxLr4eb
         o/cJUSOzL7OHshg6hrnWnHVsZYrksWdQRq5lR2AihsXI3C6l1v+SNMVY6m+UFog3uWbA
         dDz1Zo5GQdjK9zkHTF5LjLAHPb8/G9WCa4ZHumpz0ivAV7jhZhsTDFeOjPE0R/KC45zk
         W6GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746564; x=1797351364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=So7Ock+bk+Mguovm9w9y/et0aFTJDJPBhgvInZbs6YQ=;
        b=XFS7ksGUhXz7lPZYooFdoyYU6lfziRzuGgUZlp2TvIL1cF9fzvtL4hzrf5ni1fbSrF
         2NZjLQpka8ldgkGf+PtauvIEi0ItC1AVn0MA5Jv/aWOLD1pb7LtHO15q5sHsqv3ZOUpS
         aDXunf3jgwT24ObJfZRGRWXqNDCk5TqFuCE6Zsez9MqtM3RDeuHYThXlouX/i4Dc4FQW
         broC/lGbo8gNZ/YnWYmWwo/VEuEyhXzjI51s6KSARj2/y223y/StW2ZSKUigRHl/unUG
         6nDr2ZXCkCmOcvU1Kxd0wplQR5P7/ExEEOvsFPry2YE8lS/gSEtUBfd7SUywJ1kgWIJf
         MDkg==
X-Forwarded-Encrypted: i=1; AL+hErFK5o/OmeUleKPlUy49V/UN8brfe3yX80QsqU+EW7Ay3xopCw2qq7CNoaufxC9m+axvZTSaEwJ8HA==@kvack.org
X-Gm-Message-State: APuU4Z+1lE4d8FVbhr/hHd71PxFi+4wM2qkZwTZcGFQIf+FBDS3O1IFb
	kt3r4XgZmRZw/YwuJi1h9XcRYiC4Hi2RqZ/msYpMrEKqgBTobpXcAzIQ2mnD1GpkJxhLthiNrZj
	FGI5dSmeiPpm+3svh7xMepLAYzKGmegBc2YGwVwSF
X-Gm-Gg: AZFdTZfOcP+RG/z/MX+WyLryWAfItO5zxkR9N/9dCNrtZT4nR6pA7Z4xPX2VFwieRH7
	b7JCWy342wK8OlvpqZLIMe2frMwuTg43Iac5bsKk1jP6IBN80e9Yl94C9BnMKxvFcN4Z36Llufd
	YxRpnaa1cMsaDAz1i3b8x1Jt+IN4v4wb3kaXV2RCspXD4Zc7J036UQ8m+PSeCYYpLA9VR0Ie0yH
	+/GTkWkDscoonDg/U4WJiQcacsh9KeHq4e6Wlg8O+S3HEzWfHa5rAp6Ocgph/dQ99I8GBgtSmlc
	HMplcFZWvUy7bDYK24aeeQYnEuxPOd2RNiR/wGgN0w9E9oQUB8qhM7yHjOdm+LAy2pzj/OERn6q
	KlSC1S4LhoZ1ZCFCo7LPRXopNWJDSde+Mkf+0gHqkaXsL0O2BA//BbV0l7jpmKbkpS8ojtdDWqt
	D9Bja9gS60LACpCK1rj42zGm2tjanULmkxfkPOEEn6seaH5c4=
X-Received: by 2002:a05:622a:4293:b0:55e:36fd:9305 with SMTP id
 d75a77b69052e-55e6a0b2f0bmr9825891cf.26.1796746562531; Tue, 08 Dec 2026
 08:16:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org> <zzczt3phlekgz5qsgw3kc4srt7vm6obqyp3wpguty4b7b7pmvy@nc5xkijpubni>
In-Reply-To: <zzczt3phlekgz5qsgw3kc4srt7vm6obqyp3wpguty4b7b7pmvy@nc5xkijpubni>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 8 Dec 2026 08:15:51 -0800
X-Gm-Features: Aa3M54olnHSDN4wAYp5kgyTyUyOrARMdftm0dG-faGpO5u033LOaSJ8fOSl6Wko
Message-ID: <CAJuCfpGqwS=NhauW=LxQCgOOkmw7qZ7Ezi3OznzaBec5uCU3RA@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm/vma: ensure constant-folding of VMA flag operations
To: "Liam R. Howlett" <liam@infradead.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6c9m1zo6gg5quxk4x18q774h7eyiydfb
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 8D7F21A001C
X-HE-Tag: 1796746564-86563
X-HE-Meta: U2FsdGVkX1/gs3CKdYBT3vUe8x/QoJbooOSWemm37miCgZJGnlyUYKwRaLGSlKxLsE5InHN30I5KrKJF5jTE2brGQsG14pQuNdEiNAzz79tCS00Q1nLQ4x7mrcm7N+dADvBZzOlzvtm62hqOxA9nvB5s04FAPqnAohsSYcdinFA87uFOtJLpT5ijh94jOSmZ5aOWyYMOQ6/SDZW9zPB3Ma28VOBzT+GQ82MDqw+VAJJ/oHZ17b5HngYGZ4cocBPYBL+UhW2pKLkF7OQppbQ/YfMk0mrGbGtzU0F6i83s5Gez0lxH4UtsUPCpwpwbwdWw0XqxmP2p3FQ4Y8WEUY6GPFALIALUyCLZ83amhf0LajJuQnJ8ImXln0ZYiSiZ9ajoeMtr5Rs8siXn1CrYJmPByHHf5Y2bU2s92fvKYriKLG4IEy18UsIBr8GR9FQK3q24xZtokzYpV61+3a2YBHPHxezNC0cLLLNYhSjRk0843p99AdEu/P0l3bTQThY5GJcDEqqsTZfvXn/Kk+0rY4WVWtpPrfVbBmBRiUuwQ+2cIjHwSZQZX0biAwFFbcKhu8grwLG0RebgU2T4Y8Xb5DNI0GXXL1/h8wNwuUfANrrXEWtl/QhbJNWybzyXohwT0jzZNldtMr/GiKDIO1fpUNRz52r95Nmn3W8oUwbkffKIjEDgVOExzA7sO3Yj0VD/B4yEvkobFOyiwRcYr2Kd5Y2StMwRLSAB6jPXV/lo4arGwZboubR8vKiIvrcOwz2BfIrKZWZkbOGWcroKrqxe/PxKnDVwvLRYdIlhArbHC83f7sOG+5c7l//43DUntkDb7NRFZimJQZ0fQm+PCB6I/x9YVFWwzZnPcbOdegVVcuUMNf2Wm1fAtHgijmlurZlDf0lR1P/NB3SbTRT+9D1bczx7WcNQ6wNX8eTefxBp44NdijQqD8UVoEU0veQ1rMRkdwK9GWH5puTl9+3TVigvpUF
 fyGRHlYo
 PtmPFW2ko1TEcPdUL/QDx6B70jfwNfLbx2jRxSvI9tkusWvc+YnmSDlRJ8dsCgkf8i2rOTpH7i6t0J+F4VwHSE8lkYZfAqXgWQDU/2/JqAYz+fkeL/ytDa8mLESbh42c8v3dVVRcC+C5CTsrSkYnYZEz7VRUcoNvz3zB7osrkm9QWWVFDjgCY1Uu+iX0lDV+NVR3ukHs5itEVkU8Lh6ls1cXjF7aWu8xVLtt43HaW/MYu1FE8/7wxRCn5KIy3ShVvPPOFQ9cKtlM4GhUR1TbXCiGFwvjwFhzLcuptmUXPTWI+BoAjzvBYqYNhGYNyhLvsO5PgASyE20U6PFgwNdtG/lVERMWHV3iD3JeLvm4apvafT2ZHTOTMfGeVRui70U9+qmxwPBWZJ6xZjBaj5an+IaJ84t0E/Ds+Bgw7IOthKSOQxvGBvF9Wi7XN59fmXGS1oHSZ00MWc6afr9/0r7dfYbHOVXtHb/85FNNvNVj7+4Tyf8PnLoPdocJsPFNViEySw5vy20p+fc6mmA/exdbQ+m4yq6XuqFn2PQQoVxbSDEZY9Iz+0QIX38UgGhfAohM9BaKidy10L4CxJZb4x3jamzCqPd/yLumCzMVw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 7:36=E2=80=AFAM Liam R. Howlett <liam@infradead.org>=
 wrote:
>
> On 26/12/07 08:13PM, Lorenzo Stoakes (ARM) wrote:
> > The intent of the new vma_flags_t API is to try to perform constant-fol=
ding
> > where vm_flags_t also would have done so.
> >
> > That is, if the aggregate result of VMA flags API operations ultimately
> > result in a compile-time available constant value, the compiler should
> > generate code against that constant with no runtime impact.
> >
> > However it turns out that GCC has issues with doing this in many cases,
> > and clang in some.

Quite some churn... I wish we could fix the compilers but I realize it
will take some time.
Some nits below but overall LGTM.

> >
> > So introduce a helper to perform unroll-hinted iteration of VMA flag sy=
stem
> > words, for_each_vma_flag_word(), and utilise this in every helper that
> > compilation tests have demonstrated issues with.
> >
> > Additionally, ensure inlining on helpers which are sensitive to this wi=
th
> > __always_inline.
> >
> > Extensive testing was done, ensuring both correctness and constant-fold=
ing
> > behaviour:
> >
> >             | Folds, 1 word | Folds, 2 words | Full build  |      | Boo=
t +
> >             | -O2  -Os  DBG | -O2  -Os  DBG  | def  allmod | Size | tes=
ts
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D
> > x86-64      |  Y    Y    Y  |  Y    Y    Y   |  Y     Y    |  Y   |    =
Y
> > arm64       |  Y    Y    Y  |  Y    Y    Y   |  Y     d    |  Y   |    =
-
> > riscv64     |  Y    Y    Y  |  b    b    b   |  e     -    |  -   |    =
-
> > ppc64le     |  Y    Y    Y  |  Y    Y    Y   |  -     -    |  -   |    =
-
> > s390x       |  Y    Y    Y  |  c    c    c   |  -     -    |  -   |    =
-
> > loongarch64 |  a    Y    a  |  b    b    b   |  -     -    |  -   |    =
-
> > i386        |  Y    -    -  |  Y    -    -   |  Y     -    |  -   |    =
-
> >
> > Y =3D folds / builds clean / tests pass with every compiler tested
> >     (GCC >=3D 11 and clang 23)
> > - =3D not tested
> > a =3D folds, but GCC 15.3 keeps one dead stack store when returning
> >     __VMA_UFFD_FLAGS from a function. Other compilers fold cleanly.
> > b =3D folds when inlined into the user, but GCC adds a stack frame and
> >     canary to any function returning a 2 word struct by value, and
> >     vma_flags_clear_all()/vma_overwrite_flags() become memset()
> > c =3D folds, but GCC 13.5 leaves an unused stack frame in functions
> >     returning a mk_vma_flags_from_masks() result; other compilers fold
> >     cleanly
> > d =3D build error in myri10ge only (GCC 16.2, the only compiler tried),
> >     the same build error occurs without this patch
> > e =3D builds clean, but the only config built was nommu_virt_defconfig
>
> Again, love the table.
>
> >
> > bloat-o-meter on vmlinux, this patch against the previous one in the
> > series:
> >
> >   x86-64 defconfig, GCC 16.2           +72 bytes
> >   x86-64 defconfig, GCC 11.5            -3 bytes
> >   x86-64 defconfig, clang 23            -4 bytes
> >   arm64 defconfig, GCC 16.2            +37 bytes
> >   arm64 defconfig, clang 23             +7 bytes
> >   x86-64 debug, GCC 16.2               +66 bytes
> >   x86-64 debug, GCC 16.2, two words -25011 bytes
> >
> > Going from one word to two costs 36,874 bytes without this patch and 11=
,863
> > bytes with it (x86-64 debug, GCC 16.2).
> >
> > Also update the userland VMA tests to reflect the change.
> >
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
>
> > ---
> >  include/linux/mm.h              | 101 +++++++++++++++++++++++++++-----=
--------
> >  include/linux/mm_types.h        |  13 +++++-
> >  include/linux/userfaultfd_k.h   |  24 +++++-----
> >  mm/vma.h                        |   2 +-
> >  tools/testing/vma/include/dup.h |  93 +++++++++++++++++++++++++-------=
----
> >  5 files changed, 161 insertions(+), 72 deletions(-)
> >
> > diff --git a/include/linux/mm.h b/include/linux/mm.h
> > index d0b304e69bc3..52c832ad9e62 100644
> > --- a/include/linux/mm.h
> > +++ b/include/linux/mm.h
> > @@ -972,8 +972,8 @@ static inline void vma_init(struct vm_area_struct *=
vma, struct mm_struct *mm)
> >  }
> >
> >  /* Use when VMA is not part of the VMA tree and needs no locking */
> > -static inline void vm_flags_init(struct vm_area_struct *vma,
> > -                              vm_flags_t flags)
> > +static __always_inline void vm_flags_init(struct vm_area_struct *vma,
> > +             vm_flags_t flags)
> >  {
> >       VM_WARN_ON_ONCE(!pgtable_supports_soft_dirty() && (flags & VM_SOF=
TDIRTY));
> >       vma_flags_clear_all(&vma->flags);
> > @@ -1012,8 +1012,8 @@ static inline void vm_flags_clear(struct vm_area_=
struct *vma,
> >   * Use only if VMA is not part of the VMA tree or has no other users a=
nd
> >   * therefore needs no locking.
> >   */
> > -static inline void __vm_flags_mod(struct vm_area_struct *vma,
> > -                               vm_flags_t set, vm_flags_t clear)
> > +static __always_inline void __vm_flags_mod(struct vm_area_struct *vma,
> > +             vm_flags_t set, vm_flags_t clear)
> >  {
> >       vm_flags_init(vma, (vma->vm_flags | set) & ~clear);
> >  }
> > @@ -1079,7 +1079,11 @@ static __always_inline int vma_flags_count(const=
 vma_flags_t *flags)
> >  {
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >
> > -     return bitmap_weight(bitmap, NUM_VMA_FLAG_BITS);
> > +     int i, count =3D 0;
> > +
> > +     for_each_vma_flag_word(i)
> > +             count +=3D hweight_long(bitmap[i]);
> > +     return count;
> >  }
> >
> >  /*
> > @@ -1107,7 +1111,10 @@ static __always_inline vma_flags_t vma_flags_and=
_mask(const vma_flags_t *flags,
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >       const unsigned long *bitmap_to_and =3D to_and.__vma_flags;
> >
> > -     bitmap_and(bitmap_dst, bitmap, bitmap_to_and, NUM_VMA_FLAG_BITS);
> > +     int i;
> > +
> > +     for_each_vma_flag_word(i)
> > +             bitmap_dst[i] =3D bitmap[i] & bitmap_to_and[i];
> >       return dst;
> >  }
> >
> > @@ -1128,7 +1135,12 @@ static __always_inline bool vma_flags_test_any_m=
ask(const vma_flags_t *flags,
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >       const unsigned long *bitmap_to_test =3D to_test.__vma_flags;
> >
> > -     return bitmap_intersects(bitmap_to_test, bitmap, NUM_VMA_FLAG_BIT=
S);
> > +     unsigned long acc =3D 0;
> > +     int i;
> > +
> > +     for_each_vma_flag_word(i)
> > +             acc |=3D bitmap[i] & bitmap_to_test[i];

Can we return early once we see a non-zero acc?

> > +     return acc;
> >  }
> >
> >  /*
> > @@ -1146,7 +1158,12 @@ static __always_inline bool vma_flags_test_all_m=
ask(const vma_flags_t *flags,
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >       const unsigned long *bitmap_to_test =3D to_test.__vma_flags;
> >
> > -     return bitmap_subset(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
> > +     unsigned long acc =3D 0;
> > +     int i;
> > +
> > +     for_each_vma_flag_word(i)
> > +             acc |=3D bitmap_to_test[i] & ~bitmap[i];
> > +     return !acc;
> >  }
> >
> >  /*
> > @@ -1172,7 +1189,17 @@ static __always_inline bool vma_flags_test_all_m=
ask(const vma_flags_t *flags,
> >  static __always_inline bool vma_flags_test_single_mask(const vma_flags=
_t *flags,
> >               vma_flags_t flagmask)
> >  {
> > -     VM_WARN_ON_ONCE(vma_flags_count(&flagmask) > 1);
> > +     unsigned long seen =3D 0;
> > +     bool many =3D false;
> > +     int i;
> > +
> > +     for_each_vma_flag_word(i) {
> > +             const unsigned long w =3D flagmask.__vma_flags[i];
> > +
> > +             many |=3D (w & (w - 1)) || (w && seen);
> > +             seen |=3D w;
> > +     }
> > +     VM_WARN_ON_ONCE(many);

But you already fixed vma_flags_count(), so why do you need to open-code he=
re?

Also I think semantically VM_WARN_ON_ONCE(!vma_flags_empty(&flagmask))
would be better and vma_flags_empty() can exit the loop early as
opposed to vma_flags_count().

> >
> >       return vma_flags_test_any_mask(flags, flagmask);
> >  }
> > @@ -1184,7 +1211,10 @@ static __always_inline void vma_flags_set_mask(v=
ma_flags_t *flags,
> >       unsigned long *bitmap =3D flags->__vma_flags;
> >       const unsigned long *bitmap_to_set =3D to_set.__vma_flags;
> >
> > -     bitmap_or(bitmap, bitmap, bitmap_to_set, NUM_VMA_FLAG_BITS);
> > +     int i;
> > +
> > +     for_each_vma_flag_word(i)
> > +             bitmap[i] |=3D bitmap_to_set[i];
> >  }
> >
> >  /*
> > @@ -1201,6 +1231,7 @@ static __always_inline vma_flags_t __mk_vma_flags=
_from_masks(size_t count,
> >       vma_flags_t flags =3D EMPTY_VMA_FLAGS;
> >       size_t i;
> >
> > +     unrolled_full
> >       for (i =3D 0; i < count; i++)
> >               vma_flags_set_mask(&flags, masks[i]);
> >       return flags;
> > @@ -1226,7 +1257,10 @@ static __always_inline void vma_flags_clear_mask=
(vma_flags_t *flags,
> >       unsigned long *bitmap =3D flags->__vma_flags;
> >       const unsigned long *bitmap_to_clear =3D to_clear.__vma_flags;
> >
> > -     bitmap_andnot(bitmap, bitmap, bitmap_to_clear, NUM_VMA_FLAG_BITS)=
;
> > +     int i;
> > +
> > +     for_each_vma_flag_word(i)
> > +             bitmap[i] &=3D ~bitmap_to_clear[i];
> >  }
> >
> >  /*
> > @@ -1249,7 +1283,10 @@ static __always_inline vma_flags_t vma_flags_dif=
f_pair(const vma_flags_t *flags,
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >       unsigned long *bitmap_dst =3D dst.__vma_flags;
> >
> > -     bitmap_xor(bitmap_dst, bitmap, bitmap_other, NUM_VMA_FLAG_BITS);
> > +     int i;
> > +
> > +     for_each_vma_flag_word(i)
> > +             bitmap_dst[i] =3D bitmap[i] ^ bitmap_other[i];
> >       return dst;
> >  }
> >
> > @@ -1423,7 +1460,7 @@ static __always_inline bool vma_test_atomic_flag(=
struct vm_area_struct *vma,
> >   * Overwrite the VMA's flags with new ones, preserving atomic VMA flag=
s in the
> >   * process. The write is done once and once only.
> >   */
> > -static inline void vma_overwrite_flags(struct vm_area_struct *vma,
> > +static __always_inline void vma_overwrite_flags(struct vm_area_struct =
*vma,
> >               vma_flags_t new_flags)
> >  {
> >       vma_flags_t atomic;
> > @@ -1562,7 +1599,7 @@ static inline bool vma_is_initial_stack(const str=
uct vm_area_struct *vma)
> >               vma->vm_end >=3D vma->vm_mm->start_stack;
> >  }
> >
> > -static inline bool vma_flags_can_grow(const vma_flags_t *flags)
> > +static __always_inline bool vma_flags_can_grow(const vma_flags_t *flag=
s)
> >  {
> >       if (vma_flags_test_single_mask(flags, VMA_GROWSUP))
> >               return true;
> > @@ -1572,12 +1609,12 @@ static inline bool vma_flags_can_grow(const vma=
_flags_t *flags)
> >       return false;
> >  }
> >
> > -static inline bool vma_can_grow(const struct vm_area_struct *vma)
> > +static __always_inline bool vma_can_grow(const struct vm_area_struct *=
vma)
> >  {
> >       return vma_flags_can_grow(&vma->flags);
> >  }
> >
> > -static inline bool vma_is_temporary_stack(const struct vm_area_struct =
*vma)
> > +static __always_inline bool vma_is_temporary_stack(const struct vm_are=
a_struct *vma)
> >  {
> >       if (!vma_can_grow(vma))
> >               return false;
> > @@ -1605,12 +1642,12 @@ static inline bool vma_is_accessible(const stru=
ct vm_area_struct *vma)
> >       return vma->vm_flags & VM_ACCESS_FLAGS;
> >  }
> >
> > -static inline bool is_shared_maywrite(const vma_flags_t *flags)
> > +static __always_inline bool is_shared_maywrite(const vma_flags_t *flag=
s)
> >  {
> >       return vma_flags_test_all(flags, VMA_SHARED_BIT, VMA_MAYWRITE_BIT=
);
> >  }
> >
> > -static inline bool vma_is_shared_maywrite(const struct vm_area_struct =
*vma)
> > +static __always_inline bool vma_is_shared_maywrite(const struct vm_are=
a_struct *vma)
> >  {
> >       return is_shared_maywrite(&vma->flags);
> >  }
> > @@ -1622,7 +1659,7 @@ static inline bool vma_is_shared_maywrite(const s=
truct vm_area_struct *vma)
> >   *
> >   * Returns: true if the flags indicate a hugetlb mapping, false otherw=
ise.
> >   */
> > -static inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
> > +static __always_inline bool vma_flags_is_hugetlb(const vma_flags_t *fl=
ags)
> >  {
> >       return IS_ENABLED(CONFIG_HUGETLB_PAGE) &&
> >              vma_flags_test(flags, VMA_HUGETLB_BIT);
> > @@ -1634,7 +1671,7 @@ static inline bool vma_flags_is_hugetlb(const vma=
_flags_t *flags)
> >   *
> >   * Returns: true if @vma is a hugetlb mapping, false otherwise.
> >   */
> > -static inline bool vma_is_hugetlb(const struct vm_area_struct *vma)
> > +static __always_inline bool vma_is_hugetlb(const struct vm_area_struct=
 *vma)
> >  {
> >       return vma_flags_is_hugetlb(&vma->flags);
> >  }
> > @@ -1655,7 +1692,7 @@ static inline bool vma_is_hugetlb(const struct vm=
_area_struct *vma)
> >   *
> >   * Returns: true if the flags indicate an mm-managed mapping.
> >   */
> > -static inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
> > +static __always_inline bool vma_flags_is_mm_managed(const vma_flags_t =
*flags)
> >  {
> >       return !vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_MIXEDMAP_BI=
T);
> >  }
> > @@ -1668,7 +1705,7 @@ static inline bool vma_flags_is_mm_managed(const =
vma_flags_t *flags)
> >   *
> >   * Returns: true if the VMA is mm-managed.
> >   */
> > -static inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
> > +static __always_inline bool vma_is_mm_managed(const struct vm_area_str=
uct *vma)
> >  {
> >       return vma_flags_is_mm_managed(&vma->flags);
> >  }
> > @@ -1684,7 +1721,7 @@ static inline bool vma_is_mm_managed(const struct=
 vm_area_struct *vma)
> >   *
> >   * Returns: true if the flags indicate a fixed mapping.
> >   */
> > -static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags=
)
> > +static __always_inline bool vma_flags_is_fixed_mapping(const vma_flags=
_t *flags)
> >  {
> >       /*
> >        * VMA_PFNMAP_BIT should imply VMA_DONTEXPAND_BIT, but some calle=
rs set
> > @@ -1702,7 +1739,7 @@ static inline bool vma_flags_is_fixed_mapping(con=
st vma_flags_t *flags)
> >   *
> >   * Returns: true if the VMA maps a fixed mapping.
> >   */
> > -static inline bool vma_is_fixed_mapping(const struct vm_area_struct *v=
ma)
> > +static __always_inline bool vma_is_fixed_mapping(const struct vm_area_=
struct *vma)
> >  {
> >       return vma_flags_is_fixed_mapping(&vma->flags);
> >  }
> > @@ -1727,7 +1764,7 @@ static inline bool vma_is_fixed_mapping(const str=
uct vm_area_struct *vma)
> >   *
> >   * Returns: true if the flags imply an mm-backed mapping, otherwise fa=
lse.
> >   */
> > -static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
> > +static __always_inline bool vma_flags_is_mm_backed(const vma_flags_t *=
flags)
> >  {
> >       /* hugetlb is a fixed mapping, but core mm owns it entirely. */
> >       if (vma_flags_is_hugetlb(flags))
> > @@ -1750,7 +1787,7 @@ static inline bool vma_flags_is_mm_backed(const v=
ma_flags_t *flags)
> >   *
> >   * Returns: true if the VMA is mm-backed, otherwise false.
> >   */
> > -static inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
> > +static __always_inline bool vma_is_mm_backed(const struct vm_area_stru=
ct *vma)
> >  {
> >       return vma_flags_is_mm_backed(&vma->flags);
> >  }
> > @@ -1761,7 +1798,7 @@ static inline bool vma_is_mm_backed(const struct =
vm_area_struct *vma)
> >   * @flags: The VMA flags to test.
> >   * Returns: true if the flags permit merging, false otherwise.
> >   */
> > -static inline bool vma_flags_can_merge(const vma_flags_t *flags)
> > +static __always_inline bool vma_flags_can_merge(const vma_flags_t *fla=
gs)
> >  {
> >       /*
> >        * VMA merging assumes that a VMA's flags and fields completely d=
escribe
> > @@ -1787,7 +1824,7 @@ static inline bool vma_flags_can_merge(const vma_=
flags_t *flags)
> >   * @vma: The VMA to test.
> >   * Returns: true if the flags permit merging, otherwise false.
> >   */
> > -static inline bool vma_can_merge(const struct vm_area_struct *vma)
> > +static __always_inline bool vma_can_merge(const struct vm_area_struct =
*vma)
> >  {
> >       return vma_flags_can_merge(&vma->flags);
> >  }
> > @@ -2509,7 +2546,7 @@ void unpin_folios(struct folio **folios, unsigned=
 long nfolios);
> >   *
> >   * Returns: true if the flags indicate a CoW mapping, otherwise false.
> >   */
> > -static inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
> > +static __always_inline bool vma_flags_is_cow_mapping(const vma_flags_t=
 *flags)
> >  {
> >       return vma_flags_test(flags, VMA_MAYWRITE_BIT) &&
> >               !vma_flags_test(flags, VMA_SHARED_BIT);
> > @@ -2523,7 +2560,7 @@ static inline bool vma_flags_is_cow_mapping(const=
 vma_flags_t *flags)
> >   *
> >   * Returns: true if the VMA is a CoW mapping, otherwise false.
> >   */
> > -static inline bool vma_is_cow_mapping(const struct vm_area_struct *vma=
)
> > +static __always_inline bool vma_is_cow_mapping(const struct vm_area_st=
ruct *vma)
> >  {
> >       return vma_flags_is_cow_mapping(&vma->flags);
> >  }
> > @@ -2537,7 +2574,7 @@ static inline bool vma_is_cow_mapping(const struc=
t vm_area_struct *vma)
> >   * Returns: true if the VMA descriptor describes a CoW mapping, otherw=
ise
> >   * false.
> >   */
> > -static inline bool vma_desc_is_cow_mapping(struct vm_area_desc *desc)
> > +static __always_inline bool vma_desc_is_cow_mapping(struct vm_area_des=
c *desc)
> >  {
> >       return vma_flags_is_cow_mapping(&desc->vma_flags);
> >  }
> > @@ -2556,7 +2593,7 @@ static inline bool is_nommu_shared_mapping(vm_fla=
gs_t flags)
> >       return flags & (VM_MAYSHARE | VM_MAYOVERLAY);
> >  }
> >
> > -static inline bool is_nommu_shared_vma_flags(const vma_flags_t *flags)
> > +static __always_inline bool is_nommu_shared_vma_flags(const vma_flags_=
t *flags)
> >  {
> >       return vma_flags_test_any(flags, VMA_MAYSHARE_BIT, VMA_MAYOVERLAY=
_BIT);
> >  }
> > diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
> > index 9f51a0ec6745..0d1fcd74396b 100644
> > --- a/include/linux/mm_types.h
> > +++ b/include/linux/mm_types.h
> > @@ -20,6 +20,7 @@
> >  #include <linux/seqlock.h>
> >  #include <linux/percpu_counter.h>
> >  #include <linux/types.h>
> > +#include <linux/unroll.h>
> >  #include <linux/futex_types.h>
> >  #include <linux/rseq_types.h>
> >  #include <linux/bitmap.h>
> > @@ -904,6 +905,11 @@ struct mmap_action {
> >   * accessed via vma_flags_xxx() helper functions.
> >   */
> >  #define NUM_VMA_FLAG_BITS BITS_PER_LONG
> > +#define NUM_VMA_FLAG_WORDS BITS_TO_LONGS(NUM_VMA_FLAG_BITS)
> > +/* Iterate over VMA flag system words, unrolled to permit constant-fol=
ding. */
> > +#define for_each_vma_flag_word(i) \
> > +     unrolled_full \
> > +     for (i =3D 0; i < NUM_VMA_FLAG_WORDS; i++)
> >  typedef struct {
> >       DECLARE_BITMAP(__vma_flags, NUM_VMA_FLAG_BITS);
> >  } vma_flags_t;
> > @@ -915,7 +921,12 @@ static __always_inline bool vma_flags_empty(const =
vma_flags_t *flags)
> >  {
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >
> > -     return bitmap_empty(bitmap, NUM_VMA_FLAG_BITS);
> > +     unsigned long acc =3D 0;
> > +     int i;
> > +
> > +     for_each_vma_flag_word(i)
> > +             acc |=3D bitmap[i];
> > +     return !acc;
> >  }
> >
> >  /*
> > diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_=
k.h
> > index 54850cdabf5e..6a78cc7daa4c 100644
> > --- a/include/linux/userfaultfd_k.h
> > +++ b/include/linux/userfaultfd_k.h
> > @@ -184,29 +184,29 @@ static inline bool uffd_disable_huge_pmd_share(st=
ruct vm_area_struct *vma)
> >   * and pollute the tracked working set, so each page must be populated=
 by its
> >   * own fault.
> >   */
> > -static inline bool uffd_disable_fault_around(struct vm_area_struct *vm=
a)
> > +static __always_inline bool uffd_disable_fault_around(struct vm_area_s=
truct *vma)
> >  {
> >       return vma_test_any_mask(vma,
> >               mk_vma_flags_from_masks(VMA_UFFD_WP, VMA_UFFD_RWP,
> >                                       VMA_UFFD_MINOR));
> >  }
> >
> > -static inline bool userfaultfd_missing(struct vm_area_struct *vma)
> > +static __always_inline bool userfaultfd_missing(struct vm_area_struct =
*vma)
> >  {
> >       return vma_test_any_mask(vma, VMA_UFFD_MISSING);
> >  }
> >
> > -static inline bool userfaultfd_wp(struct vm_area_struct *vma)
> > +static __always_inline bool userfaultfd_wp(struct vm_area_struct *vma)
> >  {
> >       return vma_test_any_mask(vma, VMA_UFFD_WP);
> >  }
> >
> > -static inline bool userfaultfd_minor(struct vm_area_struct *vma)
> > +static __always_inline bool userfaultfd_minor(struct vm_area_struct *v=
ma)
> >  {
> >       return vma_test_any_mask(vma, VMA_UFFD_MINOR);
> >  }
> >
> > -static inline bool userfaultfd_rwp(struct vm_area_struct *vma)
> > +static __always_inline bool userfaultfd_rwp(struct vm_area_struct *vma=
)
> >  {
> >       /*
> >        * Callers gate PAGE_NONE usage on this; PAGE_NONE is a BUILD_BUG=
()
> > @@ -258,7 +258,7 @@ static inline bool userfaultfd_huge_pmd_protected(s=
truct vm_area_struct *vma,
> >       return userfaultfd_protected(vma) && pmd_uffd(pmd);
> >  }
> >
> > -static inline bool userfaultfd_armed(struct vm_area_struct *vma)
> > +static __always_inline bool userfaultfd_armed(struct vm_area_struct *v=
ma)
> >  {
> >       return vma_test_any_mask(vma, __VMA_UFFD_FLAGS);
> >  }
> > @@ -353,22 +353,22 @@ static inline bool is_mergeable_vm_userfaultfd_ct=
x(struct vm_area_struct *vma,
> >       return true;
> >  }
> >
> > -static inline bool userfaultfd_missing(struct vm_area_struct *vma)
> > +static __always_inline bool userfaultfd_missing(struct vm_area_struct =
*vma)
> >  {
> >       return false;
> >  }
> >
> > -static inline bool userfaultfd_wp(struct vm_area_struct *vma)
> > +static __always_inline bool userfaultfd_wp(struct vm_area_struct *vma)
> >  {
> >       return false;
> >  }
> >
> > -static inline bool userfaultfd_minor(struct vm_area_struct *vma)
> > +static __always_inline bool userfaultfd_minor(struct vm_area_struct *v=
ma)
> >  {
> >       return false;
> >  }
> >
> > -static inline bool userfaultfd_rwp(struct vm_area_struct *vma)
> > +static __always_inline bool userfaultfd_rwp(struct vm_area_struct *vma=
)
> >  {
> >       return false;
> >  }
> > @@ -414,7 +414,7 @@ static inline bool userfaultfd_huge_pmd_protected(s=
truct vm_area_struct *vma,
> >       return false;
> >  }
> >
> > -static inline bool userfaultfd_armed(struct vm_area_struct *vma)
> > +static __always_inline bool userfaultfd_armed(struct vm_area_struct *v=
ma)
> >  {
> >       return false;
> >  }
> > @@ -472,7 +472,7 @@ static inline void userfaultfd_unmap_abort(struct l=
ist_head *uf)
> >  {
> >  }
> >
> > -static inline bool uffd_disable_fault_around(struct vm_area_struct *vm=
a)
> > +static __always_inline bool uffd_disable_fault_around(struct vm_area_s=
truct *vma)
> >  {
> >       return false;
> >  }
> > diff --git a/mm/vma.h b/mm/vma.h
> > index 3fc3b47a954b..9287a0c58fa8 100644
> > --- a/mm/vma.h
> > +++ b/mm/vma.h
> > @@ -648,7 +648,7 @@ static inline bool is_data_mapping(vm_flags_t flags=
)
> >       return (flags & (VM_WRITE | VM_SHARED | VM_STACK)) =3D=3D VM_WRIT=
E;
> >  }
> >
> > -static inline bool is_data_mapping_vma_flags(const vma_flags_t *vma_fl=
ags)
> > +static __always_inline bool is_data_mapping_vma_flags(const vma_flags_=
t *vma_flags)
> >  {
> >       return vma_flags_test(vma_flags, VMA_WRITE_BIT) &&
> >               !vma_flags_test_any(vma_flags, VMA_SHARED_BIT, VMA_STACK_=
BIT);
> > diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/includ=
e/dup.h
> > index 6d850a79f03a..97874d68dbca 100644
> > --- a/tools/testing/vma/include/dup.h
> > +++ b/tools/testing/vma/include/dup.h
> > @@ -435,6 +435,12 @@ struct vma_iterator {
> >  #define DECLARE_BITMAP(name, bits) \
> >       unsigned long name[BITS_TO_LONGS(bits)]
> >
> > +#define NUM_VMA_FLAG_WORDS BITS_TO_LONGS(NUM_VMA_FLAG_BITS)
> > +/* Iterate over VMA flag system words, unrolled to permit constant-fol=
ding. */
> > +#define for_each_vma_flag_word(i) \
> > +     unrolled_full \
> > +     for (i =3D 0; i < NUM_VMA_FLAG_WORDS; i++)
> > +
> >  #define EMPTY_VMA_FLAGS ((vma_flags_t){ })
> >
> >  #define MAPCOUNT_ELF_CORE_MARGIN     (5)
> > @@ -444,7 +450,12 @@ static __always_inline bool vma_flags_empty(const =
vma_flags_t *flags)
> >  {
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >
> > -     return bitmap_empty(bitmap, NUM_VMA_FLAG_BITS);
> > +     unsigned long acc =3D 0;
> > +     int i;
> > +
> > +     for_each_vma_flag_word(i)
> > +             acc |=3D bitmap[i];

Early exit once acc !=3D 0?

> > +     return !acc;
> >  }
> >
> >  /* What action should be taken after an .mmap_prepare call is complete=
? */
> > @@ -880,8 +891,8 @@ static __always_inline void vma_flags_set_flag(vma_=
flags_t *flags,
> >  }
> >
> >  /* Use when VMA is not part of the VMA tree and needs no locking */
> > -static inline void vm_flags_init(struct vm_area_struct *vma,
> > -                              vm_flags_t flags)
> > +static __always_inline void vm_flags_init(struct vm_area_struct *vma,
> > +             vm_flags_t flags)
> >  {
> >       vma_flags_clear_all(&vma->flags);
> >       vma_flags_overwrite_word(&vma->flags, flags);
> > @@ -935,7 +946,11 @@ static __always_inline int vma_flags_count(const v=
ma_flags_t *flags)
> >  {
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >
> > -     return bitmap_weight(bitmap, NUM_VMA_FLAG_BITS);
> > +     int i, count =3D 0;
> > +
> > +     for_each_vma_flag_word(i)
> > +             count +=3D hweight_long(bitmap[i]);
> > +     return count;
> >  }
> >
> >  static __always_inline bool vma_flags_test(const vma_flags_t *flags,
> > @@ -953,8 +968,10 @@ static __always_inline vma_flags_t vma_flags_and_m=
ask(const vma_flags_t *flags,
> >       unsigned long *bitmap_dst =3D dst.__vma_flags;
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >       const unsigned long *bitmap_to_and =3D to_and.__vma_flags;
> > +     int i;
> >
> > -     bitmap_and(bitmap_dst, bitmap, bitmap_to_and, NUM_VMA_FLAG_BITS);
> > +     for_each_vma_flag_word(i)
> > +             bitmap_dst[i] =3D bitmap[i] & bitmap_to_and[i];
> >       return dst;
> >  }
> >
> > @@ -966,8 +983,12 @@ static __always_inline bool vma_flags_test_any_mas=
k(const vma_flags_t *flags,
> >  {
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >       const unsigned long *bitmap_to_test =3D to_test.__vma_flags;
> > +     unsigned long acc =3D 0;
> > +     int i;
> >
> > -     return bitmap_intersects(bitmap_to_test, bitmap, NUM_VMA_FLAG_BIT=
S);
> > +     for_each_vma_flag_word(i)
> > +             acc |=3D bitmap[i] & bitmap_to_test[i];

ditto.

> > +     return acc;
> >  }
> >
> >  #define vma_flags_test_any(flags, ...) \
> > @@ -978,8 +999,12 @@ static __always_inline bool vma_flags_test_all_mas=
k(const vma_flags_t *flags,
> >  {
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >       const unsigned long *bitmap_to_test =3D to_test.__vma_flags;
> > +     unsigned long acc =3D 0;
> > +     int i;
> >
> > -     return bitmap_subset(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
> > +     for_each_vma_flag_word(i)
> > +             acc |=3D bitmap_to_test[i] & ~bitmap[i];
> > +     return !acc;
> >  }
> >
> >  #define vma_flags_test_all(flags, ...) \
> > @@ -988,7 +1013,17 @@ static __always_inline bool vma_flags_test_all_ma=
sk(const vma_flags_t *flags,
> >  static __always_inline bool vma_flags_test_single_mask(const vma_flags=
_t *flags,
> >                                               vma_flags_t flagmask)
> >  {
> > -     VM_WARN_ON_ONCE(vma_flags_count(&flagmask) > 1);
> > +     unsigned long seen =3D 0;
> > +     bool many =3D false;
> > +     int i;
> > +
> > +     for_each_vma_flag_word(i) {
> > +             const unsigned long w =3D flagmask.__vma_flags[i];
> > +
> > +             many |=3D (w & (w - 1)) || (w && seen);
> > +             seen |=3D w;
> > +     }
> > +     VM_WARN_ON_ONCE(many);

VM_WARN_ON_ONCE(!vma_flags_empty(&flagmask));

> >
> >       return vma_flags_test_any_mask(flags, flagmask);
> >  }
> > @@ -997,8 +1032,10 @@ static __always_inline void vma_flags_set_mask(vm=
a_flags_t *flags, vma_flags_t t
> >  {
> >       unsigned long *bitmap =3D flags->__vma_flags;
> >       const unsigned long *bitmap_to_set =3D to_set.__vma_flags;
> > +     int i;
> >
> > -     bitmap_or(bitmap, bitmap, bitmap_to_set, NUM_VMA_FLAG_BITS);
> > +     for_each_vma_flag_word(i)
> > +             bitmap[i] |=3D bitmap_to_set[i];
> >  }
> >
> >  #define vma_flags_set(flags, ...) \
> > @@ -1008,8 +1045,10 @@ static __always_inline void vma_flags_clear_mask=
(vma_flags_t *flags, vma_flags_t
> >  {
> >       unsigned long *bitmap =3D flags->__vma_flags;
> >       const unsigned long *bitmap_to_clear =3D to_clear.__vma_flags;
> > +     int i;
> >
> > -     bitmap_andnot(bitmap, bitmap, bitmap_to_clear, NUM_VMA_FLAG_BITS)=
;
> > +     for_each_vma_flag_word(i)
> > +             bitmap[i] &=3D ~bitmap_to_clear[i];
> >  }
> >
> >  #define vma_flags_clear(flags, ...) \
> > @@ -1022,8 +1061,10 @@ static __always_inline vma_flags_t vma_flags_dif=
f_pair(const vma_flags_t *flags,
> >       const unsigned long *bitmap_other =3D flags_other->__vma_flags;
> >       const unsigned long *bitmap =3D flags->__vma_flags;
> >       unsigned long *bitmap_dst =3D dst.__vma_flags;
> > +     int i;
> >
> > -     bitmap_xor(bitmap_dst, bitmap, bitmap_other, NUM_VMA_FLAG_BITS);
> > +     for_each_vma_flag_word(i)
> > +             bitmap_dst[i] =3D bitmap[i] ^ bitmap_other[i];
> >       return dst;
> >  }
> >
> > @@ -1097,8 +1138,8 @@ static __always_inline void vma_clear_flags_mask(=
struct vm_area_struct *vma,
> >   * Overwrite the VMA's flags with new ones, preserving atomic VMA flag=
s in the
> >   * process. The write is done once and once only.
> >   */
> > -static inline void vma_overwrite_flags(struct vm_area_struct *vma,
> > -                                    vma_flags_t new_flags)
> > +static __always_inline void vma_overwrite_flags(struct vm_area_struct =
*vma,
> > +             vma_flags_t new_flags)
> >  {
> >       vma_flags_t atomic;
> >
> > @@ -1165,23 +1206,23 @@ static __always_inline void vma_desc_clear_flag=
s_mask(struct vm_area_desc *desc,
> >  #define vma_desc_clear_flags(desc, ...) \
> >       vma_desc_clear_flags_mask(desc, mk_vma_flags(__VA_ARGS__))
> >
> > -static inline bool is_shared_maywrite(const vma_flags_t *flags)
> > +static __always_inline bool is_shared_maywrite(const vma_flags_t *flag=
s)
> >  {
> >       return vma_flags_test_all(flags, VMA_SHARED_BIT, VMA_MAYWRITE_BIT=
);
> >  }
> >
> > -static inline bool vma_is_shared_maywrite(struct vm_area_struct *vma)
> > +static __always_inline bool vma_is_shared_maywrite(struct vm_area_stru=
ct *vma)
> >  {
> >       return is_shared_maywrite(&vma->flags);
> >  }
> >
> > -static inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
> > +static __always_inline bool vma_flags_is_cow_mapping(const vma_flags_t=
 *flags)
> >  {
> >       return vma_flags_test(flags, VMA_MAYWRITE_BIT) &&
> >               !vma_flags_test(flags, VMA_SHARED_BIT);
> >  }
> >
> > -static inline bool vma_is_cow_mapping(const struct vm_area_struct *vma=
)
> > +static __always_inline bool vma_is_cow_mapping(const struct vm_area_st=
ruct *vma)
> >  {
> >       return vma_flags_is_cow_mapping(&vma->flags);
> >  }
> > @@ -1674,17 +1715,17 @@ static inline bool file_is_dev_zero(const struc=
t file *file)
> >       return file && file->f_op =3D=3D &zero_fops;
> >  }
> >
> > -static inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
> > +static __always_inline bool vma_flags_is_mm_managed(const vma_flags_t =
*flags)
> >  {
> >       return !vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_MIXEDMAP_BI=
T);
> >  }
> >
> > -static inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
> > +static __always_inline bool vma_is_mm_managed(const struct vm_area_str=
uct *vma)
> >  {
> >       return vma_flags_is_mm_managed(&vma->flags);
> >  }
> >
> > -static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags=
)
> > +static __always_inline bool vma_flags_is_fixed_mapping(const vma_flags=
_t *flags)
> >  {
> >       /*
> >        * VMA_PFNMAP_BIT should imply VMA_DONTEXPAND_BIT, but some calle=
rs set
> > @@ -1693,18 +1734,18 @@ static inline bool vma_flags_is_fixed_mapping(c=
onst vma_flags_t *flags)
> >       return vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_DONTEXPAND_B=
IT);
> >  }
> >
> > -static inline bool vma_is_fixed_mapping(const struct vm_area_struct *v=
ma)
> > +static __always_inline bool vma_is_fixed_mapping(const struct vm_area_=
struct *vma)
> >  {
> >       return vma_flags_is_fixed_mapping(&vma->flags);
> >  }
> >
> > -static inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
> > +static __always_inline bool vma_flags_is_hugetlb(const vma_flags_t *fl=
ags)
> >  {
> >       return IS_ENABLED(CONFIG_HUGETLB_PAGE) &&
> >              vma_flags_test(flags, VMA_HUGETLB_BIT);
> >  }
> >
> > -static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
> > +static __always_inline bool vma_flags_is_mm_backed(const vma_flags_t *=
flags)
> >  {
> >       /* hugetlb is a fixed mapping, but core mm owns it entirely. */
> >       if (vma_flags_is_hugetlb(flags))
> > @@ -1719,12 +1760,12 @@ static inline bool vma_flags_is_mm_backed(const=
 vma_flags_t *flags)
> >       return vma_flags_is_mm_managed(flags) && !vma_flags_is_fixed_mapp=
ing(flags);
> >  }
> >
> > -static inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
> > +static __always_inline bool vma_is_mm_backed(const struct vm_area_stru=
ct *vma)
> >  {
> >       return vma_flags_is_mm_backed(&vma->flags);
> >  }
> >
> > -static inline bool vma_flags_can_merge(const vma_flags_t *flags)
> > +static __always_inline bool vma_flags_can_merge(const vma_flags_t *fla=
gs)
> >  {
> >       /*
> >        * VMA merging assumes that a VMA's flags and fields completely d=
escribe
> > @@ -1745,7 +1786,7 @@ static inline bool vma_flags_can_merge(const vma_=
flags_t *flags)
> >       return !vma_flags_is_hugetlb(flags);
> >  }
> >
> > -static inline bool vma_can_merge(const struct vm_area_struct *vma)
> > +static __always_inline bool vma_can_merge(const struct vm_area_struct =
*vma)
> >  {
> >       return vma_flags_can_merge(&vma->flags);
> >  }
> >
> > --
> > 2.56.1
> >

