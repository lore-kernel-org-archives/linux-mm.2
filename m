Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28E59606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whsRp3Gv
Received: by kanga.kvack.org (Postfix)
	id 3EC056B05B2; Fri, 11 Dec 2026 12:13:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39C7D6B05B3; Fri, 11 Dec 2026 12:13:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28B666B05B4; Fri, 11 Dec 2026 12:13:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ED4FB6B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:13:42 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7A7FD80AFC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:13:42 +0000 (UTC)
X-FDA: 85532349084.09.6737EE1
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	by imf24.hostedemail.com (Postfix) with ESMTP id 78AC818001A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:13:40 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=whsRp3Gv;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.41 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797009220;
	b=T+PLyYvbBGFAaUHnVrUu0WXDRz1RJP22jeyY628KLQ7v3mppu03EsmuQD47gvjYKMp83wm
	rcrh13QtWRBULAzw51ZnjeKZ/qaFtIXwYrfbKoRc0GYCxt7hYkdG4ZFBGAE3O/3UCvDhaN
	2xx1nsE7fN8fefuMaWlX0BpHxqyRoz8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797009220;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2DGri006IEKMJ5gDy/ivZ0arK9FLpKawaablNhS4xuE=;
	b=mg+taGBV5+vozZnOeGbOEX0akhOjWrZ4m64oQwMe7sRLlhgVMB5msxG3k0DCvuwwGCbmZW
	vSUt1iRXEZyOy4n+bfpgo+E1Te9VdtiooUnXQtuY6oIvqgCu5ox0FlOKGbAlhlsunqBoDg
	s2ogNlxukQ8rDPQQitmp3WDyHwuQ8qE=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=whsRp3Gv;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.41 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67da564d9f2so1593550d50.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:13:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009219; cv=none;
        d=google.com; s=arc-20260327;
        b=Je9oW6KKoyZoagus50QjKHKwKQRq5KK3DkXW9uBKxNsWmC18DiddfRWev5bXAu0/I4
         JfHyXUyUNwb41RWkLfqj2O9e/qYrlrq1sMLJyWSZhBzp8PEWHQFfEkIfao7RFWVHryQT
         fE+HYqNKUu5L+93VU4/u9dXjo7aZHvVFZ4eM8YYJPYtqHbIxAQsd8W5Sd+sHn+6rTy9u
         jdhwB5Qv3h6Yd9y5CTddVypnUbJOAOaWfVdoQO1W/hRdcN/Q5ZRvxgxlxZO/E16WZGu2
         SZgec0PEju3EcJ+M9O3rXj4JR0aZB/fW9huKV3lLUd/mzioQia+i3pZ7wTwmdbvsoPRl
         zhqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2DGri006IEKMJ5gDy/ivZ0arK9FLpKawaablNhS4xuE=;
        fh=ilJELsbCu3501ASYQnz2ydHM5g12a6VRbDJkOhVORm8=;
        b=SrWDEXpTsVjpulu4udMLQBVeTod7zbS6Tgch8u4fzxQ2RVph/WQ8wrxDqdXaRQtVlH
         sdViiSZqwCbu1kQU4SPuXM9TfaFe6wb/kn8wOK1jhnywNlRn5QzhXBGsugg6JUHFN4+i
         ++y9u8zwtoYDEX7jaThJCNKqe07Iu47CEIuwsLqYG3+1aFvBL6bDkSvIqgFfi60OXthW
         jvHkWuDg5lUjYDAfKgZMqe9WTTBu6YBtJhZ8k9dUN2ew8vL1+mkDLusmayh/muAaYTyA
         jBU6UNtdmW42YYJTnWpzR5j80BfBEOhe0rNqXw80PsTAFrhL0Dis72qdJwB9+1OkZc84
         41xA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009219; x=1797614019; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2DGri006IEKMJ5gDy/ivZ0arK9FLpKawaablNhS4xuE=;
        b=whsRp3Gvtw3sJN1SB9l2Ks+f9eulNMbL3za2Y9xKugrPlYerU7Mu103ppln/jV/bwh
         nw2XVNpoHEHIKLh7H6XggHLX3H/trSeax99jgQxhj798yH+ZOX/FNipZqWcNf2OejR0V
         3czsYzZmBPmD/+Fw2IL1ky0M8FX/e04+6DodM8YXQPUa2O4BovhGMtfcc6z1dFCJUb/9
         IBjPzTtPQ89x1So+DVOmQpqTgPhAU7bG6yQTT9uZo7Jpsujgi6Ip5NAFEj7KaLC/kRNW
         qh6mVphdJe+xcAI20AitINNxTbPtEit3z2M3GGjc8iS3JsJu7Da5Hvif2N6kl+nJUfVb
         c8bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009219; x=1797614019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2DGri006IEKMJ5gDy/ivZ0arK9FLpKawaablNhS4xuE=;
        b=PyBFSPPIawgGt2WcL+ZBy3ZV8GlfoneFmHuD4Uy7jlicSbwMSaSAkE5K0hc7tVP29/
         fX8QR5ooTxcPA88Cwnqk4bkTiZk37PDW3+GBYE/sq4411D58a6e4UDqTad5tTjn62HOD
         WSn4I0370Qpl6RFe2zO6tKQAS/HSv0q1Wa5joRSLBbzI3mR9ynulu/PhQ5DAB+2GwXQ0
         f37+p7BWLSdIqXjQVeZeiZOB2eatdRp7DQJ+oYMuOLqcVggFqPv+geM67/xigIfeGGPc
         S7urdsmrD8zJ0LTb5QvPLPQSpAuBoRCU9pfWcy5DfifJk1G5Dra8Cehp9ZPKAmnC/36i
         QjpQ==
X-Forwarded-Encrypted: i=1; AL+hErGvfetwKsV81dowb6nHtj6ZZlD5ae+9m9Qn2Iy0w2j2hjLRGNH2xSuU+F99HqgVl01zPTPFTiD4Ow==@kvack.org
X-Gm-Message-State: AB4q+uEUUDU1UauOWkHskdlH/pklTqiA5qWI+mti6hZZ8XrbkQgSKd5t
	YUpWmbRV8kmoMoY8E3Fv7rIh5t+2wRzBXmT4mcFQm7/3xCLowYqh51OIUCFfYF2M/WCFaLVdja2
	k5BtT5JljWKbnzXHzqKkmxa5YUUbwzAMtMHYp
X-Gm-Gg: AZFdTZfxLDYO1T8YyyfMkcp7+44E6qR+hGhrTX1+XEV4002iIZ7tHjIaYjT8GCALqhr
	RY4iHc4pKy0714GbJi/9nH9U3QG1c7lSbfTKqDxNTmzg2XO93jHVI+hOoVpUCn7/CAKZOTDpVva
	sQkDhCzyWrRr3YB+ivKeMlscwtq1dPv2rDVW6PgYnGq3qAyMxOIa9RIqsqBvoLWtQqx8c0TkBzO
	ZSET0JZfU845MPvDNZg3WZevmz8QaoPksAg0HBgI8tEU4nklz7ST9AFpUqClkP6I8G1T+SjvjRu
	+EHIh7x8cg2hefKTVCZhHMl9JBLnUF9oZhlf38LuldNKpzHlMuZsgdE0pCeIf+lQVGAdVZ6fyox
	i832DdAh1USgdIyasFryrxhxnXICpNnr9TJkzOXzsHYl2SVJyV60Nkcuf8CfHKSE/VculxWmq1A
	MJH38Phwo4EVXVjZNH9zX29ycJOglqQf8VyHNM8NGLcdGoLmw=
X-Received: by 2002:a05:690e:1443:b0:680:2aab:9ff5 with SMTP id
 956f58d0204a3-680502937famr2100349d50.97.1797009219509; Fri, 11 Dec 2026
 09:13:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com> <axvmBRqFQdi6CKmu@minisforum>
 <CABFDxMHqJp+0=iGGhuNg6ZqoOw8o_HOt2f8oX1mGExCjv6=FrQ@mail.gmail.com> <axwlNCzYz4JnTyQ6@thinkstation>
In-Reply-To: <axwlNCzYz4JnTyQ6@thinkstation>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Sat, 12 Dec 2026 02:13:28 +0900
X-Gm-Features: Aa3M54pNcFfNCpGRZFnBmLZUm32Xd7k07YJkvCw4C2iWJ6WomglxDOtCParmwFM
Message-ID: <CABFDxMG=Wgsm5PtumZ48K2UWOhqW0sQzqdYgWHD_NfmUE6Nthg@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, 
	Hao Li <hao.li@linux.dev>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jmcsr1ta61n69gicdmiqchqea5br3byu
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 78AC818001A
X-HE-Tag: 1797009220-752451
X-HE-Meta: U2FsdGVkX1/MoUqf8KpbU3lA/3DD6X9vqYpubrGF7USBb50S9L+SpH1rePx/Nm1yachxIo6hMwODKTZq3v2tPGNxAz+mCyCPxyeiajNIMsXKrNvQeYBcW65bpoP0TbGqRVwwbOgqEQOhSgj5qZCjBK0jo4dY8hf3IuT/a7uMfKkR9R++368T5cmXqCmsgQ8L1029823Z9pWG5AvU9dL91mmpQNHwhqt2RQGg5LbRYEnhdQ0GNiw/R0rX4Ytd42GxRLq/wrCFB90mOrnusv2jgH+t9zWqJZAsVntaAWL0s2APdxv0Wnak/73LatXrbkgzjCLuLXEfukGFU3gZ3Xo289Sz0lbSPMW8RfHTWStzk4PlIOvxTdJ8Y0BIvYjyRGotpmmcsQcrYrasVtrzNqbml+w8ogqDjAenX4llwQBuqHd8OfGjaWTztIQ3xs7hnUOrZkSEdIafDcCyndxutR4lGHhmOHbkCM/5gV1IT+Dxwo2Jn2m4TtFMIPIvWbOpj2rAL1y5X7jXmpQ6S09Tw4peT1I43/vM04c4gQpFpt1eAIUeYeE+PR9Qv1tYxGTDYfBohHlH2/2BIov+FTTbTJujVlw7AT++aCb6BToAb/KQlbOPfEvr6e7zkHYwHCV3xddzwTNSXgsFFcIer/Y8/K5/JT4TfSphgSrv2z1AHtvMa8nfB/w+APQv06s5CXR4a49zJ10mosQ1cb0N72dDoMKaj1eNvBmiyq4B9vGR3jrFtX1b4OakcX/bk175rL1/iwZ3Dm4e+FAAOkFqWggt93Z51HNgFMZJYMWkTy6U1v4w3cedyVBLBd9R3AR87QTfumsSmSF16Vm93/PkYvvOmKCQHludhlP4MYWy0pcP7ehFUIkC/iKS/VTaDiujWgGP9SfFuliltYOgEXp2zYqTO123RDFXTJTAe1Q6SUeK3mesYojMXRYcAaYyXqilHq326TGjcQjEDqoxQ04uDNOCJMg
 rEdYVmqp
 wTrSikCFo8eU/xcaVkAK8dCjyO3RWyul7D0kmyPbj5VtREP8POIHwllaHlYOYvGtoAXaYamz/MB9WNLFD1O49y1uRSIq4o5NTVW9dFQnt1NUBqkgzPn5VVhIM31SGAeXPuQIYRGlNF4lhDj4nI0HKUcXy0sGt6kODZPBPagGLVmE8NsejkLecsV05v6gEMoBy+J2b+PO7cHl/oAyt4urZGOx9Ub8hfaN0rtN0ogpyuvQCvZ4aHkga6rYgoe3Rt8ctkZM2j6fe+xWoJjaaRzYTF+YH6jnC88oDWPdmvNAdi+UxGoke0sRvHRA6UzMAPTkj+tnyWwxTtWwXFYXGcSIiMUkM/RFO4u8rO2pcRpuoi4S8GeaiU11iN7WSWcEqEAWAmELyRBp3Yk3Loj8hRfKeLsaEgWL/etqzT2el0M8b56E/47cHF61kBzE7/SAL2dL1hgEbVpHSKEyPYfWm0Bc9BNueLWNVTpXfIZYk6qrcWoLcqJ0AeeX7/rpRm5r1XujkT42ban/pCpnDugv79JlzHyfrYqGwaBELU8rD6RVDfu3WmG9NxzGS5EZmr2C9Cyd7OBTWVLf4EQDVZUbBhg043oCfhx1w3Aa4BR/xo3MEsHxeEvcJ7af0xRvxTNkt6VdzvYS39MwjKe6TYic=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026=EB=85=84 12=EC=9B=94 12=EC=9D=BC (=ED=86=A0) =EC=98=A4=EC=A0=84 1:46, =
Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Fri, Dec 11, 2026 at 11:18:23PM +0900, Sang-Heon Jeon wrote:
> > 2026=EB=85=84 12=EC=9B=94 11=EC=9D=BC (=EA=B8=88) =EC=98=A4=ED=9B=84 9:=
23, Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
> > > diff --git a/mm/slub.c b/mm/slub.c
> > > index 947cdc1f6b4f..7f37bb7464e5 100644
> > > --- a/mm/slub.c
> > > +++ b/mm/slub.c
> > > @@ -7305,11 +7305,12 @@ void *kvrealloc_node_align_noprof(const void =
*p, DECL_TOKEN_PARAMS(size, token),
> > >                         return NULL;
> > >
> > >                 if (!ZERO_OR_NULL_PTR(p)) {
> > > -                       struct slab *slab =3D virt_to_slab(p);
> > > +                       struct page *page =3D virt_to_page(p);
> > > +                       struct slab *slab =3D page_slab(page);
>
> claude flagged this will silently break in v6.18 as it applies cleanly
> but page_slab() doesn't return NULL on v6.18.

Thank you for sharing this. I missed that too. 2bcd3800f2da ("slab:
Reimplement page_slab()") # 6.19 change the implementation, so you're
right.

> So I kept it as:
>
>                 if (!ZERO_OR_NULL_PTR(p)) {
>                         struct page *page =3D virt_to_page(p);
>                         struct slab *slab =3D virt_to_slab(p);
>                         size_t old_size;
>
>                         if (!slab)
>                                 old_size =3D page_size(page);
>                         else
>                                 old_size =3D get_orig_size(slab->slab_cac=
he, (void *)p);
>
> However backporting it to v6.12 would still need more care. Ugh :)
>
> > Looks okay to me as well. I'll address it and send another v2 patch
> > which only includes this single patch.
>
> Since it is pretty tight I am queueing it to slab/for-next now.
> I'll post the adjusted patch, please take another look to make sure
> it's correct.

Okay, I'll keep an eye on the backport patch too.

> Again thank you for fixing this, Sang-Heon!
>
> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon

