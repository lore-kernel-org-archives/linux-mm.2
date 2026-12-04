Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08F8E606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPjc0Kwd
Received: by kanga.kvack.org (Postfix)
	id 28F806B00EF; Fri,  4 Dec 2026 12:28:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2682E6B05B1; Fri,  4 Dec 2026 12:28:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17E6B6B05B3; Fri,  4 Dec 2026 12:28:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F03B96B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:28:20 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 96656160505
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:28:20 +0000 (UTC)
X-FDA: 85506984360.13.ADD2568
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id B314816000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:28:18 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BPjc0Kwd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796405298;
	b=nzN3HmRkM+PB8WulAtJCyrqjh4TtF+Mo9n6qKbhfu8ZFgG+rsfW2yQg8oJXDIUN7VpIJYU
	3KnjGYh333dMI2UTaazvsLig+mgUZPavzg01iDHsOIm0NnMaBZ5JJPlhnFByElvNGbkNir
	TvNa6HMq8equ8xDnbdyPBMktxPViYoA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796405298;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xa/5oubrgoW2tgOEH+lRVfu9TgUy5kDGXfUjCrt8pAE=;
	b=A+KoGhkl2gy6k+V40TnILbD6ETNeAb7TATsVYMs1e6BPDHcBdmuyuXQvhZQoLh+V9UrMpQ
	YIWkOl7FmS9Njzfa6ximYoGOAlkIzSU0hJXDclsXQAm9XIlFftK+XQmzNLBRFH2ZgkD+eN
	wqBE1IT0o9LSI/q6fe2F4lGGOoxqwvg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BPjc0Kwd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E87C742B39
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:28:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD08D1F0093B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405297;
	bh=Xa/5oubrgoW2tgOEH+lRVfu9TgUy5kDGXfUjCrt8pAE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BPjc0KwdJ+UnzhycTE5dA/lnqVm4YNk8OCSwZbj4ebapSDVmwy4wb7mytJvlTSErL
	 qrpuzm1FoWqg+MaMBQoihi195vgOxe6+gJMwkS98T0pZOcxgqyqlaWUy5V229jypop
	 lLFrCko4mChg2vZEQa82GggWkP91CSq3g7GdJfaYGYJBIj09lIO+bVDkh4b3ygGeR2
	 G/h1G2J7EGIif20gVz3UdsYUBNwUe+192jJ2uT3bPHjP+aZtNjuyUnpgEBhgGUW6V+
	 JhzKxOb2yua3rNSu9KN1GYQtWVeqksbIhsFb2eIEIqhVzyxWZXqprJRw2nFk6mxwcI
	 FQJD/bKItBFcQ==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c525912ac21so215301966b.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 09:28:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGNYxnj0YHzLuDi3vUs+h+e/yXM0ACf/s/sE1aOxlfrXLzjPZGE3w8VhZ0xCHWYwNnp3VeuayMT4Q==@kvack.org
X-Gm-Message-State: APuU4Z+Agx5lizM6SpxRaJY0nShbtRpI7kEN4V+xru3mthY8HYEL70AZ
	CrJPh5Ot3jkp6+xrmN0nu1UTwSE2LAywiV/PXY1pRE7B45JOnOhnj9/LrSa+UeK/oCEoFNLjuwl
	b6RBdkr+P/jaDoT2cfFdHyYedV5nyrKM=
X-Received: by 2002:a17:907:1907:b0:c49:bc1f:fe2d with SMTP id
 a640c23a62f3a-c526254023cmr181890766b.28.1796405296791; Fri, 04 Dec 2026
 09:28:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <axLYJ4jGuzVBHqZK@gremlin> <20261204153215.3310837-1-usama.arif@linux.dev>
 <CAO9r8zMNJ8kr1a2H+yF_Wa7GHoZ6vdSCVnc1RPjdD8y2TYgL8A@mail.gmail.com> <c83e5dbd-9649-4133-8d7d-0092928d0572@kernel.org>
In-Reply-To: <c83e5dbd-9649-4133-8d7d-0092928d0572@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 4 Dec 2026 09:28:05 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNZUt7-Aaw-xjZiGyZP8CNN2DqoKqMQcVciiinN_rEkFg@mail.gmail.com>
X-Gm-Features: Aa3M54pUzz-rAgjFNHwOxE_33IzS-8WvzQ9CrCFqSWLLvKOM9AILiDTC3vbqUv8
Message-ID: <CAO9r8zNZUt7-Aaw-xjZiGyZP8CNN2DqoKqMQcVciiinN_rEkFg@mail.gmail.com>
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, hughd@google.com, baolin.wang@linux.alibaba.com, 
	hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	chrisl@kernel.org, kasong@tencent.com, baohua@kernel.org, 
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, youngjun.park@lge.com, 
	alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com, shakeel.butt@linux.dev, 
	kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev, 
	dgreid@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 34of96n4cu6mw9nyumjqat589kz74bty
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B314816000F
X-HE-Tag: 1796405298-808373
X-HE-Meta: U2FsdGVkX19QFr+zo5BnU+S4OxyRtgUIrAPLDgJ+Vo//Gd7xx8XSpy4K7flpuLrDdcEMw7tv3iKTzQjer1BrY0mF3dE4zVvKu+ECskF35hPAC+FPYE8OvoGjXHxC81MkYWRtr8jzEhSqahu8/Uv0jfvmx2e1MzmDE1Rakf4UwX4hEG5N0rvB5mZ3hAHm6smbWw0pbAlYxbq388rEYB2hSpzYQyJpgzk1KyIU5Zqrp9KeN2sSoAmOMtTI644Xuo/84cejm8hDVoHlWfwOBh3iNt+v3cOejsglJZxERr+cFeuurwk7wYNNf1pbKBDfeohz+Ut0m6weQRQoiI8L5AEFfKoafXcke9rIPLKlPWBM7N99iCrVFbQzYLWKArcf0kBMXdDwBY3iGPDB1tM9eTHLnkEUIcwAHPRQUydhfliTzS8WWxxeagFN+VmFpqRGumPpv2zw4rmeS3RImQ6kuCe7t+QFvBgl7Awx5pTtoCbAZXWci5dpPbhXx0LToSeTMowQn/pVvV+vdylPprcio8VIPfCbAtmVA/mzNXrB2J+0atOevMniXhZ2tMrLDk8NhZBnxtxv9BNFRXG3QrbAq+XL44/m4TilbyLsyeXqwDLjCu0YI3pMuRbkV5DkxT+6LW/fV8Y7iYEl3FG97loDA0xeDEp58Ye63dZbZDbfRXfPUmSvQNJsTLcCFk6Pz3qWREJLO8p6RE9N4OkidGpWQijdt0LlxBCY7F4xW7c8OFUkAnx6dNkH9fx7AwRuj7bRAiwt+siUUeUadqruWJvcemKCLoIR53+RxGkHa9eaXqvgNzxChy+ZpuRcjhYyYfHJMOfDatlFxdKzyf5GwxQQkpfH9V+G0MFONyJoqDlhSkYRh4YECJmqAx9o2+OTw2+mJCy7YX9dojvFXeKv80w3imr4P8Wixj1MGsLfcZ6A57xf3GF4isD54H6pbwD+1CWfwamz8tVF1SRaitRz/IITbSG
 EhxZ7TkY
 rUzgz/DmzzhNh3X/hFS5cQvLiYbTsXXV8lkT806nJ+GOAo0R88D7fLnYg1DHhPlew5blpfy9U0xRJuI2TWcFN8EwSEGz56x9cvcdgozKxGivagKDLVEP1maIhZ3gALVEQmlc/VR15ZGlyX3TCZcazG6A2eD36/Ha2Kc4TgTP/c7aSGkd4iDEazPoC3tQGJ3clu9dOkWo74UzRn3bVtcjre8pT98l+wWL+GSslON7mCFJeReyP/A1iI4tGYSBkA7ykWucp/Q07dzMppVgAlbmP3BVC3NXAjsxepo/dKm7D+zONUp5rctrF0/fV9fc6XdwUnET0HQG0joPSsa188XZMiHB56rLgcGOO9Poag0PmIH+h79v+4mjicYBGrzebyNsrf3MEAqvl1gqR/3cWZk0ypWxHFR0nTcSCD+qhlD69tQQ2w5s2xDJhJNzWbudPkdJ/lvCDDlEjhdxBTbrsIUavqGokIQZsKWEflISv175joqfq9G+wX6TcbhT0ek4D2y36Ft9rYXnbWz3EVIARSiHDDov3WclDa5EL9g3i
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 9:23=E2=80=AFAM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 12/4/26 17:03, Yosry Ahmed wrote:
> >> Yes the patch depends on [1] that introduced swap_entry_synchronous().
> >>
> >> David and Andrew, could the patch go on whichever branch [1] went into=
?
> >>
> >> Also this is a slightly broader topic. I always used to send non fixes
> >> on top of mm-new. Should I still do this?
> >>
> >> I see mm-new, but then I also see feature branches in [2] (or is that
> >> just sub system fixes?). [2] also doesnt have a zswap tree.
> >
> > Yeah I also wanted to ask at some point which tree/branch will be used
> > to route zswap (and zsmalloc) changes.
>
> Yeah, I'm dropping it again, I didn't realize the dependency.
>
> I only compiled the integration branch that goes into -next, not core/for=
-next.
>
> So Andrew should just take it.

Thank you. Is the plan that Andrew will keep taking zswap/zsmalloc
changes in the short-term?

