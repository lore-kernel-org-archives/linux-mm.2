Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CB65606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+i247Qk
Received: by kanga.kvack.org (Postfix)
	id 435AF6B05B5; Fri, 11 Dec 2026 09:18:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 40D246B05B6; Fri, 11 Dec 2026 09:18:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 323236B05B7; Fri, 11 Dec 2026 09:18:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0AF5C6B05B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:18:40 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 93AB1140A09
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:18:39 +0000 (UTC)
X-FDA: 85531907958.11.E9FD8ED
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	by imf25.hostedemail.com (Postfix) with ESMTP id 9A41CA0012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:18:37 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Q+i247Qk;
	spf=pass (imf25.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.53 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796998717;
	b=XosRiB8CkoNRdk59tkdZqhK0dweK5FjwSbQ1/55/xoULACfP6aRFnzhiw4NcTNjg60c+FJ
	5fnj2ZP88mYv4qyGIxjLcSO6JQUdnuqYL5jvlEoPuw3wN+Xo0EhMxXcmPpwSHf7pbfDo38
	Eq0wgbpVlobR0TMcmMda3Qejgttf/YU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796998717;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t0jO40U5t7b0V67kdwZFeYLBaON/E8ard7oOwnNshao=;
	b=DJ+7XmyJa1b3llV4yHb7E7m9FaXZ27tASS3/qmZ2XLGkNlT7/RWfADO8i3VBnNJBsm3epP
	Yk/La0SPIQwCGW9SvUnjO+j22BTlxrw/hfj3GLqM8vscEg76se4ErtttQUbdE4a+2nMEBn
	cthhAUrsT8N+udLi7XMm9HPIx3qTIS0=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Q+i247Qk;
	spf=pass (imf25.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.53 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so1182102d50.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:18:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998717; cv=none;
        d=google.com; s=arc-20260327;
        b=ILjgDWJ3muuZuTSghZ9yINDQNKqKC2PKCLeM0acyZaQTuxWtbeOzCgJ5ZLAFfxfFZo
         LOGMPehNu8VUybcAfDi4tRNShoGdVPIE1Ct6lYNbcI9jVYO1xrc3g7527Lo2k261/OXb
         lSiGm9gYvz+W1tm82Tsk0GqaXsWRZlXdrq/sidT3jaJIW/n1Qppm2cndcXN9mXFWyxfX
         Yx48BGtXsLcR5q8WU9KyjMOMpJHxHGrnhKAQmszHJ0e7RtUGhjrK8x8Q/EeGuwYtt8+D
         3tNgo4A2DYfQlKyF5enl2dW/hcC2D3NBdTplsGDZCKF8HNBPz6Qh0K/py7SyIIrDTbsR
         YWug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t0jO40U5t7b0V67kdwZFeYLBaON/E8ard7oOwnNshao=;
        fh=Wd8sma7ab7EfkfTItM6N+65P8/DtjwF9N1tRZ3kqA8k=;
        b=sWwKf8XbveZit7eGGCoAjciAFQ5zsZUNQliSgFyATq1GSg7e3xxIhX72Z5lYbXznDz
         wfs86OBUdKOynjTU6HpWtrKKBiA70ZgGgPTOf9s8Tm1QY4ewzIn3pT2DWt/WWOC75540
         WTj/pLHP8SugznXgDODYRxibIeVu759b49d0Wrij5EI9rMEICAmfWXI8uSzvUg+eB5GU
         /ZoPVSFKJYJzsh14DEpDNH0LX584vLaOfaM/ilY7DpGKCRobarUmWNo02eh/Mbqk5ZzR
         YXOY/Qx58Z7rh6i1oAVo4MoIEza8BVYJba52pDovbWPr/CcPOb1lY71SIAVOl3WCI5ZR
         k3ig==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998717; x=1797603517; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t0jO40U5t7b0V67kdwZFeYLBaON/E8ard7oOwnNshao=;
        b=Q+i247QkcC67URjoeaXlIFCbEC93ybzKlSF8jiSTiDpJo+M7ODSTnuzlAl3s/Dp0dV
         YHbjLLyqM7cVr+LX1z7ULMEDp7u6lCJIiLYhyc3gSuO/yIWF9nSKeY67jMJz1z2nMFi7
         UZIJfp26gQnEQztn03DlpZYlqB4ajTK+MF83NlMAUpU1zym1J/XnPCVIWc2S2/iBFgaf
         bOXpxQ1bwK//R2c1umqelDkl++kngS6SIQjeX1uNKjdTnBbQ7Y8QV2yFj5Op2KnmomwR
         XTeNwD2leWEkl6z0+b5p2zkDMLK+srLz2sBKoSQdaa1aDLWiQ+PTrKFOlqQ2p/6AgFtN
         PNBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998717; x=1797603517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t0jO40U5t7b0V67kdwZFeYLBaON/E8ard7oOwnNshao=;
        b=lzguXeY9j8KOf04NCGh+8lcCFjYl/KdXldjLm0le6V0MlIxCjCzlIESUN8/PQIZ8o4
         Y7F6FWOFG95usHAZZ86nraPQY1N+AvZ5TlKashFew7Q8f/s0yI1ZOrSgSGUmMWszUuLd
         xaWLYD69nGUjAyD3QAYWEVICbzONddhtKaAS/mRAqb3O4kttzhcVco5UQvdAERPkMZot
         lNwmT3hESEv+/bBRTnSX7DCKupPDgkhayVoVL7wLDO1ojSFBuqhjAdCYaXhaHDmJq7XH
         3EDFh/EaM2Ma80oNDzWQiI/9J9VCoDklULKsKAI2Uf8gpfKWF7VGo//JtCElvN2/5pgA
         gfZw==
X-Forwarded-Encrypted: i=1; AL+hErELbqWnvWhAQBaLB9YpFaF9XUcAZZM1i3wS45Sb8xwfFK2fUdE+T8SxOssUH6WYS6vOskCKPCjbVA==@kvack.org
X-Gm-Message-State: AB4q+uHoFy/yk4jwx1p1H3fn6hPlpwu6nP0sSMhThZ6ME9J6St8WeVdt
	2prUue8rcL1mZbilTofrBYQrHGQBI3VNLECD43aUN5KjWFpsjg94lsp8d2FQ4eetA0IYBZ9YQUY
	rN0gMizS/Bhw3qcpg1PavkVoJ0jamI1A=
X-Gm-Gg: AZFdTZfeGeGBppT4hu27o4NAqTGII/OoyNENcONVdhs3pTVpdLMK7GD0KVyzcb1U78R
	IIYQFMzda89+IQzo0po0jh3YpuCoTTtFof5ZFX+yQux/0AIOhkvdW08XsUZjy7rwyvtnMbnPsSv
	XQZGstogIu4bxbTrebR95jfLnaI8H96FRH36pI4OlD2eK4iTsU3DAm6dWgaG1vWU2OJn6/z9fam
	Rfwc7mNlQS404ZOi6Dr8StL6e5dcyFhRw6XjqZE1Fxxl3bOg4yfynoQggjvRrP5aNw8srcwwr1g
	CJ3ytQ0orGB+yxdoswfMRjZiPgqnq9ZgUSAx/2raPfKzxaNbXMohhEGhPSYC5p3pFTTc46r6VWD
	YrcH1QZwbgh3qwnIpLIz1O80y/6f95y85uDGUFYIA6iqHO0AeMgqhUQArVJtHgGwejyy5YycQUt
	AIfa0mhEdDCnCMWolKRiSEs4V6WzB9wf5NfDfT/WkBmtptZgE=
X-Received: by 2002:a05:690e:1917:b0:67c:58f1:80b0 with SMTP id
 956f58d0204a3-680500c070cmr1474173d50.80.1796998716437; Fri, 11 Dec 2026
 06:18:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com> <axvmBRqFQdi6CKmu@minisforum>
In-Reply-To: <axvmBRqFQdi6CKmu@minisforum>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Fri, 11 Dec 2026 23:18:23 +0900
X-Gm-Features: Aa3M54qhoEsFMrGOmeqKgQTBTDzYgSCf6ML5UEHRQOjUMHApiO9Hq2WJlt0bY34
Message-ID: <CABFDxMHqJp+0=iGGhuNg6ZqoOw8o_HOt2f8oX1mGExCjv6=FrQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, 
	Hao Li <hao.li@linux.dev>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9A41CA0012
X-Stat-Signature: ohegctjpzag71imxhkim4pjk4h5qxadd
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796998717-777697
X-HE-Meta: U2FsdGVkX1/5nR1x5AC3yJpQ7SjmYNrQAF3mEcSpqCwS8d4KHgZLarz7DT942Z4CKSpIE/kSeeVwWLhS546UkuATF10TPRXKUmvezodgMiasZhPrp9KJWyGBy/ggfsdquUVEjsZ3DtUIrcdUT5T8k8Xhp0y1l+FcZNoUb0soUgvsez8HMiExsKHxzU7RQLpKeX5j7owIw64640p0cZBZf0p+XdIIZND2ayOBwfJ8IaCkWDtHc+3sEFGP/NGxLiUn1ib8v5Y5X7hvHmgCV/1Mh9ZDveTL1VZqJmN0wJ1q4mHpocDlrpN17401zXeKltmfKyF0sB9t87PJry48jJv8vx6w4iLwL5YNIpzNBnDc/gWpVOIwk5DoTvB8XfHzNQE2ly8BE8QGmCd+b2bP8IctpDAeRM6/KMdsnzZsMrrSBdFLS+SxKjMEJE26ErS0bZ00JBp4zekt0x+7a3DK6ZlyKuQr9zVYijB+4RYlBwtSXtxvv+6vwk2k+MFwkteJP9w0YKu90yNhjrpVoQgJwrmNEe6V1vvhk7kJLdxc1nDs0xaTOaupQ5xlVbqDj1hrgeRM/zVFzF6Ko7OVxjS78SyxTEi+qA4YkOmN45HtCjpHHDl1xOID4LbC4+GFHykyP3U7eQXcixuX6tLq+xJoDPVEzgQzTkrHNpqc2EK1gkhStN3tukzKR55eBIz6DJwE2EUxN1Hi17bXH4LqE4OQkJppwiFF8G/XKKZZzXrSyefqbKO22oMM7whSQVCS8rOPZI1V15Hagsq3ONFgmayvpjrsSqdxYdyUw7DZporZgf7EKvL0tsSRoCEqdwTaAbny/6W3ahc6UXp3ecYKQlRCGOpmgB8wyP+BmFOjJnEuJ2TecuJ+76EjxvgkySC6waeqqMIdqgP3Ds9QajZGFfqgQGd9BKhPh3UXtcJqnyRTUHsbW5V70T6/WwB/NVHRZpSllUCg9FNxuEGITlMvXmIzj4G
 0cqhEzdm
 F+y43k1z4TtOJ/pIScToA8NX2XidQREYTRk3t41NtKAQ9QAv/F0EH7wNLUwLeBHl9nfh01E3NFmYlUKT2rKO4nEJ7kh89aPzf6qdjQv4W6OL6m/7dGsDdbLrXbyEZqZy6QEFNX6eYEFzzVsdFznxCfv0cU6aWczR1GuMhQ+c6fqo7ydQE/tz/mlE0LLnCT9NKqYU2y48iORTMUBkV86QQllL2MjTcwE51xhWw2icVlc5UYY7OHeqB1By3vKj36plqsoC+dOrbMuIw1TyvSNDPEHtYcZKF30+BxCaJtO5VByx+SpScEIIOY3DYsePI4IyeukcCYO1gYDf9dF6dWhHTXGZdmiCKjdqCRTOzcBS1gHgs0gjnOdpognQyAF5EO6NovoKL8aR2FIobgSczrZgI1u6q8V+uZjsTkM55j01bolVPOqPm/5wtn3XImyD23MWh6rj3LCqsgXZcVmj22BvZO3WOT2zhZfMjqkY15WKW6QaxhAvGqwnXcq+/7Dv+AYuzYTfHiorSY9QHsvHXWyWHjujvwvuPiRKGvzm4iCgebJ/Mj6dXCHx/W2OECBj4z3JJjG7ZVmMDjSOgDp8cUQnIYUU53DzCuCI9w28zDaXnGVuqvOdl9V0KfVyI5EkC/5CdwgNz8zCdTgXTF/wKNRu8KK179YIOUR1Gbalz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026=EB=85=84 12=EC=9B=94 11=EC=9D=BC (=EA=B8=88) =EC=98=A4=ED=9B=84 9:23, =
Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Wed, Dec 02, 2026 at 01:52:51AM +0900, Sang-Heon Jeon wrote:
> > If SLAB_STORE_USER is enabled, the requested size is tracked and
> > kzalloc() zeroes only the requested size.
> >
> > But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> > the requested size up to ksize(p), which might be non-zero even if
> > __GFP_ZERO is set.
> >
> > So copy only the requested size instead, like krealloc() already does.
>
> We'd need Cc: stable I think...
>
> But looks like backporting this automatically would cause quite some
> pain though :)
>
> > Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> > ---
>
> FWIW,
> Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
>
> with some comments below.
>
> >  mm/slub.c | 12 ++++++++++--
> >  1 file changed, 10 insertions(+), 2 deletions(-)
> >
> > diff --git a/mm/slub.c b/mm/slub.c
> > index 8e6e900fc39b..9742c2825a06 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -7272,10 +7272,18 @@ void *kvrealloc_node_align_noprof(const void *p=
, DECL_TOKEN_PARAMS(size, token),
> >               if (!n)
> >                       return NULL;
> >
> > -             if (p) {
> > +             if (!ZERO_OR_NULL_PTR(p)) {
>
> Ok, this is to skip ZERO_SIZE_PTR as virt_to_slab() doesn't work for it.
>
> > +                     struct slab *slab =3D virt_to_slab(p);
>
> Slab objects and kfence objects will return their slab here.
> (and NULL for large kmalloc)
>
> > +                     size_t old_size;
> > +
> > +                     if (!slab)
> > +                             old_size =3D ksize(p);
>
> so this is for large kmalloc.
>
> Hmm perhaps page_size() (or large_kmalloc_size()) would be better?
> (It's hard to think about all the things that ksize() do and we don't
>  need that)

I don't think there is much difference, at least for the issue that we foun=
d.

> so what about amending below:
>
> diff --git a/mm/slub.c b/mm/slub.c
> index 947cdc1f6b4f..7f37bb7464e5 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -7305,11 +7305,12 @@ void *kvrealloc_node_align_noprof(const void *p, =
DECL_TOKEN_PARAMS(size, token),
>                         return NULL;
>
>                 if (!ZERO_OR_NULL_PTR(p)) {
> -                       struct slab *slab =3D virt_to_slab(p);
> +                       struct page *page =3D virt_to_page(p);
> +                       struct slab *slab =3D page_slab(page);
>                         size_t old_size;
>
>                         if (!slab)
> -                               old_size =3D ksize(p);
> +                               old_size =3D page_size(page);
>                         else
>                                 old_size =3D get_orig_size(slab->slab_cac=
he, (void *)p);
>
>
> > +                     else
> > +                             old_size =3D get_orig_size(slab->slab_cac=
he, (void *)p);
>
> Slab and kfence objects will return orig_size here.
> (My previous comment was wrong, get_orig_size() handles kfence objects)
>
> > +
> >                       /* We already know that `p` is not a vmalloc addr=
ess. */
> >                       kasan_disable_current();
> > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize(p))=
);
> > +                     memcpy(n, kasan_reset_tag(p), min(size, old_size)=
);
> >                       kasan_enable_current();
> >
> >                       kfree(p);
> > --

Looks okay to me as well. I'll address it and send another v2 patch
which only includes this single patch.

> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon

