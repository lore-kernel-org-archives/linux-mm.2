Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B3FE606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOM3iOWK
Received: by kanga.kvack.org (Postfix)
	id 4F07D6B07EA; Thu, 10 Dec 2026 07:15:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C7F56B07EB; Thu, 10 Dec 2026 07:15:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3DDDE6B07EC; Thu, 10 Dec 2026 07:15:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EF0CF6B07EA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:15:27 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7E743C06FF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:15:27 +0000 (UTC)
X-FDA: 85527968694.15.4955F31
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	by imf03.hostedemail.com (Postfix) with ESMTP id 889C12000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:15:25 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gOM3iOWK;
	spf=pass (imf03.hostedemail.com: domain of studyjinhuang@gmail.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796904925;
	b=QIm1I4q+2Tj0uaPFTglFJyJkN34TswRt8cTeMCafR0erdIHJVxv+MT21VyHZoH90sQiIKe
	dUJ7hN7KeSm83usxieMO7sVuZOV1wG2drEEWBnyY22YLCu5QTjekTmcpnhLWOTQIq8D9gc
	9srS4mTP+edZKJ9/wv7ajO23bZM/E70=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904925;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D7Cw5LjaiPk7vAO7JIBVJdv6iIvW/vI5hfmcjckT3Uk=;
	b=tKHuLRmHU5mvjC3zNX2AQKl2uEW2+eoew1WCzLSW2ref7GwpCHwsR6dUNuAGNqXbu9cP8f
	MRhrpRyYPEAC32S7C0q9PVyaCI+BXBdscI/o4NRw1Qc7FUawMWyk/bQFe2mpPkQc6BoDOz
	Iwanda1zA4kcGLmdIuAv2zxcO9aKyHc=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gOM3iOWK;
	spf=pass (imf03.hostedemail.com: domain of studyjinhuang@gmail.com designates 209.85.216.51 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1368682a91.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:15:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904924; cv=none;
        d=google.com; s=arc-20260327;
        b=Z4vEqSVJ5qaGnABzVd/plhdX28H7S/OSlwTdwzmv8YgBdxmrWJYGeCf59dFoaWb06k
         MEPp8Sm2eTZRidXKFjv8oArkiOEP0tBdVnBZie9CBH67lfxjGaiS+X3EI4alBcBvvDrp
         7W+vD4WGPf2+4EHYdQj9a3/+6MaQc4M76mhiNJd4cwkB/p6mZCkFAvFe/tTwnzVivjzC
         U12meKsHWbdD2MktXp4RyoHYeUfvioSBBpQNPOKKsuHNs9rvtSDvDyQIFEoTWm2pKMau
         4LAUdDJxS7MsaMNWpEAt9C+o5bgymOv+A3mOGjhbwLW+NcoV8tcsLqY8stDyTENbdZ7R
         DKHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D7Cw5LjaiPk7vAO7JIBVJdv6iIvW/vI5hfmcjckT3Uk=;
        fh=Kadhb+qnm4bIXnudUhu3Xs1mZiohWe4LiN5oPL8iEuE=;
        b=Msc3HikrKJzLoieo2qCpP6Sj6U1p3iPN4cwkPwYPGrEPNPQbEwBd1oDP92upKi831P
         DJ8jRnIbReV+Q2dGNBBOc5UgBDYW/7GuBO3B+D9CfUcxiQZR5XASUxVN+tnImC+fqOQz
         HSOfvi9mwc/cjRyPCJcVqeMdtprhHS/ZU0ivljFkxoBpcUuHlC0W5kwYWrQe9japDIce
         tkjv8LZAFVFAbM/FaLfxhFbtBb1urn5jHzDK1Rz/+lC8PAQi7KgXl6E+MRrNKf8bbuAa
         0rdd17E7kWiJWoM22exi4pyTI/mh06d+1aWrO7G0Hn9Uj+WUe+U7O3UyHYIN4m7mi4L+
         GGJQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904924; x=1797509724; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D7Cw5LjaiPk7vAO7JIBVJdv6iIvW/vI5hfmcjckT3Uk=;
        b=gOM3iOWKrHn0Qe34pnF7HEkjK5Y5kxDu1AAYkV09ViBM7eHFvfEd0ItpQ4+m56u1/M
         ejL25F+y+UVruBVd/f7TB05+LIOOrFckFSwJB16bz4tdRDm4HmafWZqgvPK2X6bF7iPy
         9+a1SDITU21A93e4kENRG0sUrTP7TAlLMs9GchuvhMPFFbLAvRywTVoOLYmCUx/wjjmH
         bSKu+LfNmR7IDaHYTu+18szCILqI8OLwWvT8leH6ESTtsSXWHWCW8Qg08vEWpJAqtgsa
         pFKgSrkvoOldyW/ilCwOrkNTfV+Ucoe+/VtY0WgnbsgHqR2/0n6n4IYOuNDdCiNKET4h
         8yoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904924; x=1797509724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7Cw5LjaiPk7vAO7JIBVJdv6iIvW/vI5hfmcjckT3Uk=;
        b=xlTFl7WR/lPLZcIixAmqyOaN3xqpeXT6PsUpc9sXoBMttwftD0y3pNPW5qVgw1UL0W
         RHFMMwj/79YARlG0sx0qP9w3JKdD4YNeAWhieXR68VOlHIfRZw1ZLMfHSITzQB1fHGf4
         1Selc2usa7ABKvN0mEf+VBw8ehEZVub0Spigx2WB2HSIVIz/GIqCmDEYNn4YJ4ti/3H6
         Wo421WFV2/xVvQGgXC+UYbOr4A9/PXQwR1eLEopNnhhoCP5K4K2SF5GuHjQuUAA8ObyI
         3ziT6mU7uQ706KF4SqZQb40Rrub8sSBIU3rQtuMh58l3dHk6Q+/9JF/PaqSgVxtzj5A9
         Ep6Q==
X-Forwarded-Encrypted: i=1; AL+hErFrtnKJ4eEeieYEIcPPR/0MDlli3TxBznaE+luSzehqnVSiEcpP/T26ktWKShGO2Av7+b5YmG7yrA==@kvack.org
X-Gm-Message-State: AB4q+uGPiYhemi16tfXZgG3TYyBLMaWTdt12nTInH2WNneLd0siJW/r5
	yFPrXhR+CiKv9GBrWXD9LZhnUHqd1gRk0BOeeHsIl7uGlzhuH/j6MIwKV5/mJcQyRGU2AESyoXX
	eBZSgjWQbtnH/ZMH0uREDbZ82Wl9Qb/k=
X-Gm-Gg: AZFdTZeiiKYv1ebz0Jl0Lap4GsYtrPDhkk9NnhgDH1C6/lp62UZ6mGUyJcTJTD5VfNC
	zLlO5aNYfq+f+UglSsOxp54QFg/K1Rzt74fUcvZDHQo6U0UqAKriSQJ9N9OCaBYi1/Hddj18pN7
	WQRG6xu8WNptDYKSveWKgs8CnFip1FR9CSRWqjVba5I37nFRm/VIdBWUxiW+pAwZ3QAZq5xzEX9
	bArD1oI4Lfn8m0a9kld6m+wABfTgjEEu5TIhtaMI0wdquINRsK0q3Fv0bXaUxXvDeN/Hvd0roe/
	8/IJNEdr5qnaYH/6oQsA3etFADypQvNlz0Irlz1EfbJjGzcKuWv6snmtD1xpfS6pJnnH7UeCeEP
	ESW/NsmnsWL+DlMUhXL5HI6/z48tpA02rag==
X-Received: by 2002:a17:90a:fc44:b0:3b5:776f:b4e8 with SMTP id
 98e67ed59e1d1-3b86f5841e6mr5919445a91.65.1796904924163; Thu, 10 Dec 2026
 04:15:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210111950.852198-1-studyjinhuang@gmail.com> <EC7F5601-8F53-45C9-9F1E-7531EB0048F8@linux.dev>
In-Reply-To: <EC7F5601-8F53-45C9-9F1E-7531EB0048F8@linux.dev>
From: Jin Huang <studyjinhuang@gmail.com>
Date: Thu, 10 Dec 2026 05:15:12 -0700
X-Gm-Features: Aa3M54qCkGG-j9mgRsSuILy_kw2TWQuoO5vTBdyROvpcHkZYz-DnEMypcnC_7Mc
Message-ID: <CABj7RUqjVwocgLRSTZ0qqaU8FjdyhyNnxsvPJm2ya5Pvy_VxJA@mail.gmail.com>
Subject: Re: [PATCH] hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode tracepoint
To: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Hongbo Li <lihongbo22@huawei.com>, 
	Christian Brauner <brauner@kernel.org>, linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: zsqyq3qaq64zsrysoirrm67oh33qehth
X-Rspam-User:
X-Rspamd-Queue-Id: 889C12000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796904925-59726
X-HE-Meta: U2FsdGVkX1+d5ljEWYnVeMOx5G2/4zxEuJgpoYaXXCTqQqDF/Y89cccER87TgQW6y3tGav6XBMdf87969Joq8AXSoz8xanqOB5EwVe/v49WvXfoZS197ImhLo+m8eLdSpDPjntWBljGBO55j47349WkEof2a9wROi+dMfOQRUqY2bOjRwqrCtL1Tw6XVtoila3biOeOsFIjliWJlZJEC24Eo0bgyogaePAWe0v2Wus2HTNlC1xf/vjBX+o3JkGOHQre7jtlAeb4Bg+f34ubafyTUwggMjt/1br4j9nfJiL/XjXByF2qNem8tL8GGjsmxZWNxgtGSqA5H58XtziCUkEsvZ8UekTsDSv6Xg72lC8YUPFAuuSDBKq/aV5gaMEkWL0UqfHlXSExDiSAuUf3TaMmVzFFJs/AjxTWxfv7MdQzENX7AhRZCpbM3HMexjElN39NJqmSZrbh8CoT8mQ0w7mNTiNBXWO3DeYYOq6Am2ytNs9TX0vSKw35+02TNBIHdbPtZ55nyXzAcavcsKcz3TGy58IFNrH+yN4alO9bYB4trExSHbhMPWrSgoc0I6QCyp4c1hVvjqxIhmRZFOGCMmNYptdsfU9JroSTEACVB5DL9ikY3THSkZGqlT4Y+VuPRGWGZtU1rwTk27oLzanOjc8TSBCM1hBM6AukSecviN4pv0BckJ2Irr+8mma74TNfFT7PcJYFr4tqNSI8BbteWMdTWu/1V11QYXaYmGdYZ8y2D5kXkhDEwJSBxYb7me2ef2Xpj4y5A+e3HKMTaEGYHTpzGREwIMEABEu1eSBIDzZIO/X/QdrEvZEDgI4U1ZMowUW7sfodC+2sJ2C8/cqW1X21okK+nAqA7nyZCL5tP/T3YnzJzbk+XXTBxPbMmKHZRi8epWmwawvDnIxXmOLE4mNgvVRr8ryuBSH24cw3u0OBR/Cp7NiTykrwXAKkHFBNpMQrXzVeAIN+mVZUNkSK
 SiWaT5bt
 iyDvG4jVXBDsZx3dO3/eP3BGKAd+LgUldwLVZiNJqzGpb3Qn+KvHf75No84xlrijAwgAYB66kYgfNNFU9XeMJK5HpXFUtofC6TqTXZ3QH+Mryh4BBQc8KMia+P1E7/mDJN1oD8l676/qGe5L3LUWAS/sZdNwT15nZB08aFuNOdnOQ6ahBBhJH8ZXWVZWd3E2KdnQr/3mlMqGqbfFkv8aC/tm3EEY6yhvMLQzaIoOkKPLqrb31AqBWDYycVTjkMMOy/9yS7n2cXjdQo2lSIcICGGezcoEv5Txvev4j3zzqaJeq0GHikT04BN55pzwTFB62fBtSFoV+zFnld7QYHQDPJ4GoEyaeRaQHT31zr94P2EHr82aoYjk8z0MKaNt1dhvxYJVVlDVWjWjgZ0NQyI9lQ3VyPZyKX0W8pgpKrcjuJwu8WBBtFWzj3iICg4d2WS2hz0eceM9f9emNfSrSZa0V4DvbRlPm6Q1jU2n/kxNJWGqeAE8DM0q/7FCDGi8fDX6fT9O3kOWkQVgseIdaxNQxOlQBLo4KSBOqA8Olo68vlN4h4gndUgdfBupt8o/mcG65+5w7ck5iaJDaFti8TXam8dSuRPlak70vLQcZ4UJ9+YUFIOaFV16VLvwzMxSV9YXbslt7k9atJ2bjd18RsvGNdaCd8ebEbZhD9X/3uxrRqVSsk0h8HOSb8Vei4Ffvq7LAEBOb0y0CKnW/CC2OebWubXcmujCDp/NJXT2WKK/BGjtAU68=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Understood. Thanks for the review and the ack.



On Thu, Dec 10, 2026 at 4:55=E2=80=AFAM Muchun Song <muchun.song@linux.dev>=
 wrote:
>
>
>
> > On Dec 10, 2026, at 19:19, Jin Huang <studyjinhuang@gmail.com> wrote:
> >
> > If security_inode_alloc() fails in inode_init_always(), e.g. because
> > the LSM inode blob cannot be allocated, alloc_inode() passes the inode
> > straight to ->destroy_inode().  hugetlbfs_destroy_inode() then emits
> > the hugetlbfs_destroy_inode event, which records i_mode, but nothing
> > has set i_mode yet: hugetlbfs_get_inode() sets it only after
> > new_inode() returns, and inode_init_always() does not reset it.  The
> > event thus reports the mode of the hugetlbfs inode that last used the
> > slab object, next to ino 0:
> >
> >  hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size 0 nlink 1 ..=
.
> >
> > Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.
> >
> > Fixes: 014ad7c42a69 ("hugetlbfs: use tracepoints in hugetlbfs functions=
.")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aa=
e02fc
> > Cc: stable@vger.kernel.org
>
> When to Add Cc: stable?
>
> Must fix a real and critical bug: For example, causing oops, hangs, data
> corruption, genuine security issues, build errors, or hardware quirks,
> among others.
>
> This fix doesn't meet the requirements for CC Stable since it's just a de=
bug
> info.
>
> > Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
> > ---
> >
> > Reproduced on 07aa4b02beee without kernel changes (x86_64 virtme-ng
> > guest, Landlock enabled, slab_nomerge): after hugetlbfs inodes of mode
> > 0751 are freed, failslab fails the next lsm_inode_cache allocation of
> > the test task (cache-filter, task-filter, ignore-gfp-wait=3DN), so the
> > following file creation fails with ENOSPC.  The event reported
> > "ino 0 mode 0100751" without this patch and "ino 0 mode 00" with it.
> > The normal create/remove path still records the right modes, and the
> > hugetlb mm selftests and the memfd hugetlbfs tests pass.
> >
> > On this path the event also records stale seals.  "hugetlbfs: zero all
> > hugetlbfs-specific fields of new inodes" [1], now in mm-unstable, fixes
> > those but leaves i_mode stale.  Both patches add a line at the same spo=
t
> > in hugetlbfs_alloc_inode(); with both lines kept, the same test on
> > mm-unstable reports "ino 0 mode 00 ... seals 0".
> >
> > [1] https://lore.kernel.org/20261208-hugetlb_fixes_2-v3-22-c58829b0625c=
@kernel.org
> >
> > Tool use: the analysis of the report, the fix, this changelog and the
> > tests above were done with an AI coding assistant (Claude Opus 5.5 in
> > Claude Code).
>
> Using AI tools is not a problem at all. Please make sure to check this be=
fore
> sending it.
>
> >
> > fs/hugetlbfs/inode.c | 1 +
> > 1 file changed, 1 insertion(+)
> >
> > diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
> > index f83c85caf874..7425aa662390 100644
> > --- a/fs/hugetlbfs/inode.c
> > +++ b/fs/hugetlbfs/inode.c
> > @@ -1194,6 +1194,7 @@ static struct inode *hugetlbfs_alloc_inode(struct=
 super_block *sb)
> >               hugetlbfs_inc_free_inodes(sbinfo);
> >               return NULL;
> >       }
> > +     p->vfs_inode.i_mode =3D 0;
>
> LGTM.
>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
>
> Thanks.
>
> >       return &p->vfs_inode;
> > }
> >
> > --
> > 2.43.0
> >
>


--=20
Thank You
Best
Jin Huang

