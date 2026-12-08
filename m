Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D118606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 16:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TuzUAKli
Received: by kanga.kvack.org (Postfix)
	id 100176B05B0; Tue,  8 Dec 2026 11:16:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D74A6B05B1; Tue,  8 Dec 2026 11:16:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F09CD6B05B2; Tue,  8 Dec 2026 11:16:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C23A56B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:16:57 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4A781120110
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:16:57 +0000 (UTC)
X-FDA: 85521319674.18.D0A1C57
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4E17814000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:16:55 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TuzUAKli;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of surenb@google.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796746615;
	b=PMxXvLuBPGJvrtjymsaa6FQbUVA4abe8qy1gUQRtQVaGMBhyBCT4X4jistFeYilo9C1iXd
	xgDlKYFXLi2OHFNztjdDyytyNdGQrJGJxLMdgxWuiu1tXKV8Mjrt21mekGKhnkpUlmMOdT
	bMliOC2WsPoxOsk7x+3HBkpcztPSK+k=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796746615;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TpE/Zz+o60IT7xo6VDaxzN9hVE4W9KT3XT1VhHrl438=;
	b=GfhQ8CzlT/VBds4nZV1t/Do0ySGo4M+Swwq34ufEEUYCnf2DojYSgHyDni10SmmmMkbRJp
	M4aHeUAPpZ2zqGdYT6Xjt3pMJ4uHY7N/4of6Q+KYPaN51hY8w91LtOCBKvmqvXFxI3WiT8
	4mVY1IsPQFbJmS9Nx+aKYoKWKjWexMY=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TuzUAKli;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of surenb@google.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55be673e029so313741cf.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 08:16:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746614; cv=none;
        d=google.com; s=arc-20260327;
        b=KNh4c7pKf2sbphYZsykHxq1UBt5GmrlmifHkELuuqyCet+N9XZ8FWkfaZrIlJgeyp1
         K4DflGWOgMQ4aWDmF/ou0QYj2RdH+LhW/utqanpuMCl5rLvkCyPBP1D9vjwiyIR7y2uH
         iT9V4bghcfZnaN7LrzQZtugTbOsjQF7qxAgoTAtgf8YWrt4t6R6DcOGQ8+jz2OSMTnST
         OCFNzNPoUuR7Dz+biQy0pcSoNmPpULBEGEfTAVs4EN92GmYgIQm5E0feRYCyE4SQefiT
         xsJyRg+80+73Ooh4iyxvxns8VMxiLnIEnBEf92Rh0+yHfjXM9UBM+CnmrgxQ38SSCEfW
         pseg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TpE/Zz+o60IT7xo6VDaxzN9hVE4W9KT3XT1VhHrl438=;
        fh=RoSbP8R0Fy24pJcTHXMUjrRwa75Jg684J/hX1c0DGSU=;
        b=YgYHLkWAzfHPGyktQUZvcQuHMvl7kDo0t0VQAFBLOwcnkZQlHwZFSgZ8JvYKHXmoqV
         sJWV1ep8FWlHrYDcLFhf6aPmpJ/BNxOP8cp/aiM4c9smK+lliM4/SfQYeWxZ45mXW3ob
         axZrjoTok7VRaXxzubFY80IC6GIX0GCJScDQCl2h1+rKJQJik9bSHOdmsWmn6qGtClAv
         n2fOSARlQAwqtVxaoeNsVIEksg0GzI1CPL/yFQIRiJRXPO2w27Wh4cvRZqsz05J26GeS
         3lSFfpqxTPbJ5uy6+nQ6REO2oKmg2YTHObh50Zvc3aMuqCrsTjBLvsiBYpHLTA5Q6Him
         cpYw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796746614; x=1797351414; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TpE/Zz+o60IT7xo6VDaxzN9hVE4W9KT3XT1VhHrl438=;
        b=TuzUAKliKw5Ag1tp8IMbcjzDZC+HiuAt7gdmAs/gwG2+ikEBvRUV+jdNw2kj2wipzy
         rccH/d99xeKEndfh+E7vsDIK0uusuyr83dy8yFCshwQrcn5wVkDtfC0Q/MyI+1gDVPWv
         WcB2Zq1KQuE03O8TZzcaGwmMO2liE06goNHa2WnlDmxH5XHukjDs6tVRwnpCTzRXWgDE
         TvS1migSCRzOkHcWTDdaHhFb0EIYsayTQyOIP469fZYJMBW4zUeox4BqYUCRBxUHnVHs
         qEwRwQF4OOY6JMpJXT1vGhk8SF/Ayyp/kqNcnez3VDzNUc2zWYkv2fVZRdZF6yZjPVz/
         p1gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746614; x=1797351414;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpE/Zz+o60IT7xo6VDaxzN9hVE4W9KT3XT1VhHrl438=;
        b=oomKnjLUmWgrLBr4D2p6gbnrT+FL510c1pZKuftaMgMmoM6lnDxKArPf2Y82kV0MW3
         2Mlm2yrL154DcBUx+eDCfOOuf/mcbFGx/W7VizVU0LRyPPQ0ERjvlcVFk3+D5i+WggXt
         telzHmDcf0R6G7WNSRXZ/jUkggledQ7x7O5J5iKGl3gSL0rhXsztapMo3l88Ye9oyb2X
         RPejow9hqdetB9grUQoxWvJsOu7AWeX1BOWLNpjBIQVtyFTcMd3nFKJ8QwD0LgrkUtyh
         4zBgaszZAZ0WUOCEZBU7Qi4So3V2XcKNr9xnBCIB2ckp6/g07l+dmLB5QgX4KxYl/URJ
         9LmA==
X-Forwarded-Encrypted: i=1; AL+hErEAajaMen2FgsQlSpOp90J5/zp3RRZpRA8lHf1YLUgx4euM3u3hXhl1xHqir+y7bjG8bS07oevXAQ==@kvack.org
X-Gm-Message-State: APuU4Z9E/306EJj283Eqj3LjdmLiNWJ6Tn1FLPSnECKmLysE62Y/x/dR
	J8wazeioozA9MV/75x0rkysI1pTVNajUD6tdhUWueR2vP1FCnzpigqA7qxXzlYV1tVPY7HKspcv
	Y8IoT2AUeMHyZuPEuuhARfYJwuHsqvxDnBO6nHCSK
X-Gm-Gg: AZFdTZeGe9syN+vf5JwgK7kbqPjgyDVJHJueIseAwbO26BCi9Nao/KKVkGR+jwimiMO
	QsZPI5I6pNIhefMOpBoxz2EXcOKN5qgKHMpb1VxBLz6YoIewn6ieBg31b8770i/5LokPV2Jm7Kg
	a2cUs7tYyvLCytRH7eY9KftSFcVKsBjigf4wyW9icUy3+g6un4hlFJzdnZCXQF7sULqUCAMoNCm
	YlaAN67AfUyRwKmd1ERiTi2LT1XKyjYD9Ri1fxU9GIPJRsUreWYzHFckPqUYqL6zUwEJ/IpIFmh
	PbdTtrXJtQZqavOU4IkbZz0KMn5piQL8u3Vm+KEDJIPN/Zs3WQLMPtwzPwNQ+OSB/XCOzkZG3ad
	c4ILmiWrs+3aIDLahEWaDDygx4h8/1+JgsoKy5oVYuUDQkhp++gzZnLIBIstVWUr7d4rRcM+XbT
	7kKKvmkXI57dhLvBWDl5AZdLaaPrB7u2rHgOl4Arzhr608g9c=
X-Received: by 2002:a05:622a:4d06:b0:55e:36e8:b805 with SMTP id
 d75a77b69052e-55e6a098806mr9354731cf.22.1796746613500; Tue, 08 Dec 2026
 08:16:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org> <he7trifq3caskew446gnypesfekenf7eykiaqdqap4srpblvpm@ylute5a7rpla>
In-Reply-To: <he7trifq3caskew446gnypesfekenf7eykiaqdqap4srpblvpm@ylute5a7rpla>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 8 Dec 2026 08:16:42 -0800
X-Gm-Features: Aa3M54rJva1iFXsyIdcxIDMuKT94EkNg7F_brbi4d5slb5hn9v9UaWVBwbIYI-c
Message-ID: <CAJuCfpFtKQWOGpJ1WheP_G9rMmnE6k-wun=y9fOguThjSiTAcg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
To: "Liam R. Howlett" <liam@infradead.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4E17814000C
X-Stat-Signature: jmc1w541pydwyej55y1mq8az91neg7z4
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796746615-688300
X-HE-Meta: U2FsdGVkX18tRGHTbxqDmA4S+xZIO5ytBbVlFjPkXmtgT0re2W6gekrQNbprcA2xE4LyxKVuC2EmW/IIS2b4k8HryqPEnSrsYCFOMnwzbPlgVhrhC6k4F8ZlgFcPoR47tOiw36TN9GvnY/2N6E+4Oyi6/3PJGP7YLtOnRjnTfNyZ+OKfgxl69KaZyiJSIJ1RPRrsLv0MjvMJwHzCHLfm9gYZHcChYN4a6batwNhfXIGtOjy16pWWEMuSzF3Y1Br/qtrhIGB2YTK+S+f7/rQS2nQN1qPsYVfPljgByVacrnMbqcaZhgBsGkukNQyaVp4cQ3eRwWoLdCkJ1Ufieh9tSQd6Io56pE9JeSdjs9gaoYMSAk7Q97qm8HjeN8ArEGKm3sdC2/Z7jIWNXLa1yf6ryO6YQto5BmzYFVlM+WcTqcNgUIjvahCOJ+9kugkiaO7phBHsMByJKHDwjADqxeWGS0oXFKPmipgTXTAzU/Sa+JXAFc5ntot3k2uDIjNTizVzbw7IQdqCJYEfOQaAgsnkF4DPT8m8ehg8vXjD+YY1YS/j8KT21xXs4F0wYkwlKuZakyQPmCzh8oqN5jovvu6vWk9c1x46TJC0VMQfxdLvZ2Gu7iGis/ER5s6XqO2H2yNFhT4688socl+94F4RphwLaatLidITeaSOow2MuwbaWJPJBmguWS1tOc0spLZ41qVcJZH1ZVcRyBqsOQHvtBICN8PPscp0iW2cP1x9QC9gm953pxtfHNig2oz6IOIvArOL+rWjDQ/7huatt+4ANEMGIiUFZctX0rg6Wmxaj6miLkEAy8S87KZZo5E7Sxx3i65R2b+GRRXVa9j3RLi/ni+nl58rfZfJJAiSKYeLsQF3O6hdXtjBozPBhVNG92tqFBEn4d0WzjYXc7rLct9nWOkA57trSidcNIx2zi23CNCOgcX5wJxx0jEsTOMGfLXjLdc8CuG7+1/Q3Gmq1+IhVUY
 aFDrx0Tf
 H4+/EtgHtKzK6n8jV37wwJsuIEUEi8+lDCYRfUoLFOl/rHHuPjjguA6TKvH8f6lRsUpNrfXi/uIBcV2wW5denveDxodwuM4XZF/F5mWdXmGZNHcw6dLAnJXxhOfHDMjlvPcV4Pz15QjlG4M1v2RpuwAcH5fls1qfb4X9YAcqgqn1FH2/7aU8WutmiUurMiUyBvbYvMIvWbBb6mBa8VN1k7q/X0pUKFvKF8pAYukUAlO8cjAfz67uB7ptId38p6cHlfAfYZtddML7NIsLbBR4xB6io//MdnEGkPT+pBQdWBZqmKPRkgfkRN6TqdIBnfvoNadTNrZ9lrhSz3XEpwjI2jl7eIUyiyJlRRktdOeKCLr/wLnFCp0R3hzJrSaQJnePY8BI39dLE9x6KkhBRMnNJ13bPZ+TMpcYGj9nQlqhxdgWBS6XkptI8t712Ju3LlFtpA9ngYKuJCYwkF5QcqJyNFMSFNMZunFR2YvMuN4TQbYbCucRYWyVShvw0zobClv6OuXtW2ItsAEsXyLTrtc30DJtGrm9jLBCpreyff9myjA94b0+/r0Ba3+Y1/jP91TtwRFEQRZkkvNR5Hsw46JLjfJWfBfLjysFUvT969lpT80PnpnSEFJK302m+hh8CkpO78afhzZYYkewpxNTviGcje1SAAC2N5zGrzZzTkvYrtRc0jp5ZmzaOUJH9wgWF83vimTFqb6c9uO0tWWw/XR/0ANov9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 7:23=E2=80=AFAM Liam R. Howlett <liam@infradead.org>=
 wrote:
>
> On 26/12/07 08:13PM, Lorenzo Stoakes (ARM) wrote:
> > The intent of the new VMA flags helpers is that they are equivalent to =
the
> > legacy VMA flags interface, i.e. when establishing a constant flag mask=
,
> > that the compiler generate a constant value in the assembly.
> >
> > This, however, is unfortunately broken in some versions of GCC where
> > arch___set_bit() does a memory clobber which can result in generated
> > instructions.
> >
> > Additionally, GCC does not reliably unroll the loop in __mk_vma_flags()=
,
> > which prevents constant-folding regardless of architecture.
> >
> > clang is also affected, though to a lesser degree, primarily when
> > CONFIG_CC_OPTIMIZE_FOR_SIZE is set.
> >
> > Force both the loop unrolling in __mk_vma_flags() and the use of the
> > generic bit setting API in vma_flags_set_flag() to ensure GCC does the
> > right thing under these circumstances.
> >
> > After this patch:
> >
> >             | Folds         | Full build  |      | Boot +
> >             | -O2  -Os  DBG | def  allmod | Size | tests
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D+=3D=
=3D=3D=3D=3D=3D=3D=3D
> > x86-64      |  Y    Y    Y  |  Y     Y    |  Y   |    Y
> > arm64       |  Y    Y    Y  |  Y     a    |  Y   |    -
> > riscv64     |  Y    Y    Y  |  -     -    |  -   |    -
> > ppc64le     |  Y    Y    Y  |  -     -    |  -   |    -
> > s390x       |  Y    Y    Y  |  -     -    |  -   |    -
> > loongarch64 |  Y    Y    Y  |  -     -    |  -   |    -
> > i386        |  Y    -    -  |  Y     -    |  -   |    -
>
> We need more ASCII tables.
>
> >
> > Y =3D mk_vma_flags()/append_vma_flags() of constant bits folds / builds
> >     clean / tests pass with every compiler tested (GCC >=3D 11 and clan=
g 23)
> > - =3D not tested
> > a =3D build error in myri10ge only (GCC 16.2, the only compiler tried),
> >     the same build error occurs without this patch
> >
> > bloat-o-meter on defconfig vmlinux:
> >
> >   x86-64, GCC 11.5  -8254 bytes
> >   x86-64, GCC 15.3  -4986 bytes
> >   x86-64, GCC 16.2  -5106 bytes
> >   x86-64, clang 23   -454 bytes
> >   arm64, GCC 16.2    +104 bytes
> >   arm64, clang 23     +29 bytes
> >
> > Also update the userland VMA tests to reflect the change.
> >
> > Suggested-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
> > Reported-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
> > Closes: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=3DcB1Oqy06hiw=
7nF5L72VA0fh_HUjHQ@mail.gmail.com/
> > Fixes: 1c628004e0de ("mm: add mk_vma_flags() bitmap flag macro helper")
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

Acked-by: Suren Baghdasaryan <surenb@google.com>

>
> > ---
> >  include/linux/mm.h                | 6 +++++-
> >  tools/testing/vma/include/dup.h   | 5 ++++-
> >  tools/testing/vma/include/stubs.h | 3 +++
> >  3 files changed, 12 insertions(+), 2 deletions(-)
> >
> > diff --git a/include/linux/mm.h b/include/linux/mm.h
> > index 3826e51b1bc5..d0b304e69bc3 100644
> > --- a/include/linux/mm.h
> > +++ b/include/linux/mm.h
> > @@ -39,6 +39,7 @@
> >  #include <linux/iommu-debug-pagealloc.h>
> >  #include <linux/kcsan-checks.h>
> >  #include <linux/vmemmap-optimization.h>
> > +#include <linux/unroll.h>
> >
> >  struct mempolicy;
> >  struct anon_vma;
> > @@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(vm=
a_flags_t *flags,
> >  {
> >       unsigned long *bitmap =3D flags->__vma_flags;
> >
> > -     __set_bit((__force int)bit, bitmap);
> > +     /* x86 arch___set_bit() is inline asm, preventing constant-foldin=
g. */
> > +     generic___set_bit((__force int)bit, bitmap);
> >  }
> >
> >  static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
> > @@ -1042,6 +1044,8 @@ static __always_inline vma_flags_t __mk_vma_flags=
(vma_flags_t flags,
> >  {
> >       int i;
> >
> > +     /* Unroll so the compiler can constant-fold. */
> > +     unrolled_full
> >       for (i =3D 0; i < count; i++)
> >               vma_flags_set_flag(&flags, bits[i]);
> >       return flags;
> > diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/includ=
e/dup.h
> > index dc4927d26296..6d850a79f03a 100644
> > --- a/tools/testing/vma/include/dup.h
> > +++ b/tools/testing/vma/include/dup.h
> > @@ -875,7 +875,8 @@ static __always_inline void vma_flags_set_flag(vma_=
flags_t *flags,
> >  {
> >       unsigned long *bitmap =3D ACCESS_PRIVATE(flags, __vma_flags);
> >
> > -     __set_bit((__force int)bit, bitmap);
> > +     /* x86 arch___set_bit() is inline asm, preventing constant-foldin=
g. */
> > +     generic___set_bit((__force int)bit, bitmap);
> >  }
> >
> >  /* Use when VMA is not part of the VMA tree and needs no locking */
> > @@ -917,6 +918,8 @@ static __always_inline vma_flags_t __mk_vma_flags(v=
ma_flags_t flags,
> >  {
> >       int i;
> >
> > +     /* Unroll so the compiler can constant-fold. */
> > +     unrolled_full
> >       for (i =3D 0; i < count; i++)
> >               vma_flags_set_flag(&flags, bits[i]);
> >       return flags;
> > diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/incl=
ude/stubs.h
> > index ce5df2ede891..c56501e6e8e1 100644
> > --- a/tools/testing/vma/include/stubs.h
> > +++ b/tools/testing/vma/include/stubs.h
> > @@ -31,6 +31,9 @@ struct unmap_desc;
> >
> >  #define data_race(expr) expr
> >
> > +#define unrolled_full
> > +#define generic___set_bit ___set_bit
> > +
> >  #define ASSERT_EXCLUSIVE_WRITER(x)
> >
> >  struct vm_userfaultfd_ctx {};
> >
> > --
> > 2.56.1
> >

