Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4582D606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oM1PUxsA
Received: by kanga.kvack.org (Postfix)
	id 2A6286B00EF; Wed, 16 Dec 2026 16:48:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 27EA26B05B1; Wed, 16 Dec 2026 16:48:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 194B36B05B2; Wed, 16 Dec 2026 16:48:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9B2EA6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:48:04 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 332CF160108
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:48:04 +0000 (UTC)
X-FDA: 85551184488.30.18DE0F9
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf07.hostedemail.com (Postfix) with ESMTP id 415074000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:48:02 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oM1PUxsA;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of stevensd@google.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=stevensd@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797457682;
	b=irzJ6Obl7n8DVJLjrb9VWvlriDBhkzW79rD3y74QfFbyUX9ekBYF7IE14D1VVgGAm7CfDs
	PuOiI6JXPKxTs7AxnuMhwjgMSs5M9kk8tUPrZmuAjq/TnMcUsOe+i+T5PhmwM/COjWmhAR
	Pe5JT1Q/o8rZ7yolwiJRkElTcQovW0U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797457682;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YWsBcw5EQdIJi+hceus8+/x2FxtfQe4Vz+wmIxaPpQQ=;
	b=BOSUEGd9j/wlVCr5pSM7ghT9QhGhcUGwsqoL4n7heV/nGeQ5NQJ3LadlSjnknnEm8A8GYa
	mct/pomPMvT3YJL++N4OCo3R1JiejWrrqq3Fwr5C9wb+q6A1QYlqjBdYHZGdX12xDvpA/4
	y9haCXzQu/h0ka7G4I0v9YgFVEoa0Hg=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oM1PUxsA;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of stevensd@google.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=stevensd@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a018493d57so21525e9.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:48:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457681; cv=none;
        d=google.com; s=arc-20260327;
        b=fPEbUgtkBe61WYMPVLB4au1bGJ3y7FkDpZuTEn8w+s4tfZDe5R+fLjfyIftqxVH2Fs
         wgxQeQwxbDAMy6cs+6x0g41e0t7NKtCpe49FHsWPd1/Zwof9UlxBovC5VGwGiM0xux4L
         YW2NR9b1NLPbivTZdgUlX4QB/dgWEw2zt4WYhWFb5eIYYzTCIoTYGNPZeLaSpxbRoS6E
         eVID4j++PYAjaPZeHUPJmS1BWjbSH8yxIbD/pj2YVoKANszuxrHEFf9ExIilZjn1jv9z
         Fl/nTXO1chXK5B6tBAJO0IycdYEgcK1/XJkJqwR3R1fATKXwu+P/0+93PeYSdGPsmRdX
         tfdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YWsBcw5EQdIJi+hceus8+/x2FxtfQe4Vz+wmIxaPpQQ=;
        fh=tUxlziH/+YGcVpCGKLw9WED60uemplhDLPUJfiIkmHk=;
        b=AKvvYWUBJJUKTEShwTh6yNdFVSkzp/nCyk9hbdauHw2FLsnBBUJPsH4pgXz4RW+6TT
         iMI3Opr6uulJ76aBap/W/FrarK0jiAl8ulAy0Gkt4BC1GTl3ns1aTc9y4L8ef0GZTk/F
         kDlTjcvomb4LghJft4KjYQ+PNbvHlhsCFC7exaS1fn2wZnIJBgF5kQa0gTLvLkSjOHXL
         bquDxPInOGxfRD4Y3bwslE2YRcei5R5PTcw5JsXLj7DJvdD7cFHjlBvot36P+18cCgpb
         5BhRcth4j2e8zHrqehQI1JCgqwU9M26577Fn3w9hIV5LhEDfq3QSitUlenEUs2sZyqXA
         LjDg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797457681; x=1798062481; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YWsBcw5EQdIJi+hceus8+/x2FxtfQe4Vz+wmIxaPpQQ=;
        b=oM1PUxsAwXypagbLgbB+iru+AvE7lT3GzrM5lujKLaXw/STCi0ajtyvFmqSvIqmq2h
         ox0+8P4qsb9AA5nhwSSA9oaBFO8K2sn51llUojfD6EHMbdeYw95f8H66ULd2STtrETtM
         ZhxnO/bJHD7nM/3XEVMKXji3TRiNWAUjWd2cBEkzUGRRpuPkEql52EX1BBRm/B6xt/Qi
         LLES1vc0RxQaLkNx+6vp6wf1XtIyMAMTmPLZVMpXJJ2XOc889q/qBsKlUgttj9mF/O51
         ua+UmcEGcowvnpc8qeHhrsWK/4WEzBxVF3juZgmT3D41CdNC24sgB8Zdm8on1WOOJZNY
         vybA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457681; x=1798062481;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWsBcw5EQdIJi+hceus8+/x2FxtfQe4Vz+wmIxaPpQQ=;
        b=dBbB171iAYTODWKFxoPIdYQ3qLuKXMXKb5vxL1XhBfCyvZyR0G1ZrFLMW2nOa6MQKi
         W1+HQg7TlQ6bp2hA4vpEQQI5uNYgYdspCfpV4JpEoAuKSkVAAUdR7+nyZFcpqKZYrtys
         TCf3zaetTuB0Os0bMJ5Sl3zH77setvpg+hmsp5BGemGtqaO5eAAFz4QYKX4VL6z9ZJIa
         X2EP6HzDysUP/jnEaItkb2xu3WMgsH1FEcrPaCeU9Mqim/Rq3KvphAYxB+6zZbPmIwHS
         GewRuweCAJ/d1UrjsgdWXxDDRColxmCL8o6A5AFJm/dYouvvAqFM0J6gqEppgXBYcBaA
         X8HQ==
X-Forwarded-Encrypted: i=1; AL+hErH5VWcePfYLZidQNppRS6B3qac37RPDwNUnDo9BlKdBIymbqBcSFEXDU1Z9whlRCGYDYk8uZqr9gw==@kvack.org
X-Gm-Message-State: AB4q+uEZwwOLyHxkGMqDPugX/FPj2ukstCHC2B5pab4ZbQGxa40CUGl+
	HGwhNWdpcDtytlpqlerpq1Z70zmk/T+SiZhEHV6a2AIW5JwxfpiDss9oCi+0i4c82WK88aWle//
	6XbLwFKc/g4RzYeQPSg3+uYCq3ISgwQgt57HUJO8r
X-Gm-Gg: AZFdTZeGwnOyuULYNF1/BNdCFiRzXcH9xkp/vTbEmHKrb1yNJx4UWTr+cywwQSKO/0S
	GKiIQxAO1UAar9JxfkfaDWr9rgRR6FRLbh5/Sx/uJoVxGyjhupEeuW32/xTDTlw8CBReDJeoaTg
	ClfScIu9iLg5siVt9vPGvTEiEDJvlnuxPHEdvh0bYSqz9F9hcGzlSegSmTqLp2Tk9MKwRjbjBsA
	oXrsNVUyjc/Sj7sI63OGhSwVdGbByY+3HMK6+kXlltjv6RopodbBlIGFs2b6skwrB3blv5OGvDw
	rfT896eoPnxM32002/JJ5Se9ujvYQtb/G1kZXXJpU4Tq/AjUxN2+lL676CSq/+1KoNtzMtHQ+5L
	KFqU/1Bc/IInILITl1IZZLUXROSpf3PeO1dWyazfX/SEEcUkdli6EUunN5SRGpkolo5IiQ7Y9vl
	/o4lpssI6TfAZykvcCRCiHxQMQIvNtsXwCPjCEBYV3ZcTtCSmcfLkyscdDdH3j0f6PU7IzTDUpE
	RhtrOS3e1VEeK4gCCAZNEXIPrXo44Hy0g==
X-Received: by 2002:a05:600c:e553:b0:4bb:eb08:8e3c with SMTP id
 5b1f17b1804b1-4bd92fb387dmr469365e9.31.1797457680382; Wed, 16 Dec 2026
 13:48:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
 <20261208-mglru-aging-fixes-v1-3-7005cc8d3f9f@google.com> <CAGsJ_4xQ30fUvrWurmaQmiuc=6JnU1o-5b_SvOuwo-cmHZOogw@mail.gmail.com>
In-Reply-To: <CAGsJ_4xQ30fUvrWurmaQmiuc=6JnU1o-5b_SvOuwo-cmHZOogw@mail.gmail.com>
From: David Stevens <stevensd@google.com>
Date: Wed, 16 Dec 2026 13:47:48 -0800
X-Gm-Features: Aa3M54qdHERhXKkTG5dlrU4rZ7siDpxnklH1yrgApfhR_egKC5RkWmalhSkyFPc
Message-ID: <CAOiLmNHOGVvCi8-++y7P1NxpyPEDajQhynZEet67EAWcJ4t3Vw@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/mglru: apply protection in lruvec_is_sizable()
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, "T.J. Mercier" <tjmercier@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: k7uif6ge5mawbiobpyqqb45sc89nr9ax
X-Rspamd-Queue-Id: 415074000E
X-HE-Tag: 1797457682-193890
X-HE-Meta: U2FsdGVkX19bUxK9PzBP9xOdPyHQDPRRBXF+V8OtHX/NeBSZvA+0BOd8nK9TW5KTMreSKnnOqbRageQ6rsnQ8oOdrcmRZQ/jFHWq5oiVy78epg2csi7nP/+ZSH1TS+szLGkG+jJ8ek9qwJqB+WyVG5W4ZW+e5OtRV4SgKF7pUgMfv49m30/4PuqngyQtzGj6OxhecfZdVI8iuSHLnmtQ4cmruEm+NUUZlqv70NAEIUUrITQu+IXRjx614PEIOGpMCXOcjmujE3kaUNU6u8lgro3Nx9TJOaKuA2Sa+1M1ZzXH6ysUAi5XSo7iod1g+GbvOQPUvAdVXc8gm31dpvSd/AmaPZvM2BvTrfrEShfQywPRduyk0u1hLI0/L1uIrYG/dMqrHFoRSMN+ZayvXpd2nTZny+mmXZ78icS4o3PFDcccuzEYG5X4R30ZbCszu4y0eAGXu7PH1S1PAYm0lXJmE3gNJSTVd6babbFr5KmB4e07vBrPzDeaRd31teqWlrxQ5G/02+ASMpF/UC93DR12aZlyKKV54M8avJjlf5PBtoUP7rhor0KKnKphhrQatYM8S813qOr74f0mnfJUFPFpkqZfiCzIDAaY4qWcZ4EZcIKb9Z3e3E3dVjgzc2GQQ5xKdIedP7Aiv4L99QTt67xOMNnCwMGLZCZ1bfeSRw6VqbZJPtWamCedNSlW17zs9n+83ytf346jmaI6wGJlWHXkDm+/3RWat03sCXLTObUtP5lxmjeUUH3X6Xkzca6+96ihUF9tB68sl04EdnkwtIzwdKg75Ck4NhsQvmT9d+ZAG/Un7E6GBFVKzzEaYwASQbuym6t3EWLmiGpHZrq7iD98Bf3+Cl+/OwtUUh7AudTWXyT5pjX5kUtEOJqx57p1Ynh6BFbk5fiib9/WDljrI40xIfnDF6+/2vaKeVXWowzNS4+krCHwqxydFMmZsvU9XyvEyt3hEsJAX4kNggs/hXx
 kLnC8vx3
 C8ENYYPffKLLFNe5fBlqMn1KeYZhFQq+V230M2umlbSWbTmT5TicNbk0kERVYqkLEFAtwCd78PS+9+BUHwwf9kz94reOw19j5VoQdg8+j7nOYBC31xpmW++nknpurK9RKXuGDYda2luDCD0YlunICh8rIcRF+n49OMBtbSqGfLlmiQHLaWtaGYtz/t70YlzoRFOxP9YOHuUuuee+6I5zbgq/3tXUGW+/EzoWJ8tDHAiN9AR3ZWRM196CJv7YJryNOIaU3RjxqYpsDSXZoAxnv+W6DvmHt/YkjVf8Gi14xynkg7+5pSgN3LAN45I82CvD1NXBriO6PJ0lN2et/kcG8bsR0y7WfezMZmq1m1uLjkERB3tQcXFHFsO6YX1bvM1D1ivlsXRSNKslkgDWCGOfkg9J/7+QxbVwm8zwKYT0NnZjvPnaNTQd7kskXtJjN5BvFOfKa5nfyG+yUdCwuheqgMS9H2Q6/jH9NTBZ6U4+tzQGJ5TLb/PBqyuXOVsbGaBJ6W3bB1SaIejf1VFZ+x87jwlhkd9zIvQiYNdTvudQ8teNjBjAMajbUMzntNitNT4NyOJ3rPbUGwjc3bVs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:17=E2=80=AFPM Barry Song <baohua@kernel.org> wro=
te:
>
> On Wed, Dec 9, 2026 at 12:47=E2=80=AFPM David Stevens <stevensd@google.co=
m> wrote:
> >
> > Make lruvec_is_sizable() in shrink_one() apply proportional protection.
> > Memcgs made !sizable by protection will rotate to tail after the first
> > scan and young after the second scan. This is skipped inside of
> > lruvec_is_reclaimable() to avoid premature min_ttl OOMs.
> >
> > Without this, supposedly sizable memcgs can end up with 0 pages to scan
> > in lru_gen_prepare_scan(), leaving them stalled at the end of a memcg
> > LRU generation until shrink_node() fails enough times for priority to
> > rise enough to overcome the protection. Even at high priorities, if the
> > memcg only slightly exceeds memory.min, then the number of pages scanne=
d
> > per iteration can still be very small, resulting in shrink_many() still
> > being unable to reclaim enough pages. This stall state would continue
> > until either the memcgs get drained down to memory.min or until aging
> > gets triggered.
> >
> > This brings the behavior of memory.min closer to the traditional LRU,
> > where protection from scanning is not purely a binary line.
> > Additionally, it avoids hammering memcg aware shrinkers of protected
> > memcgs while they are stalled at the end of a memcg LRU generation.
> >
> > Signed-off-by: David Stevens <stevensd@google.com>
> > ---
> >  mm/vmscan.c | 10 +++++++---
> >  1 file changed, 7 insertions(+), 3 deletions(-)
> >
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index e0fd66818804..8848d47c17bc 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -4512,14 +4512,18 @@ static void lruvec_evictable_size(struct lruvec=
 *lruvec, struct scan_control *sc
> >  }
> >
> >  static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_contr=
ol *sc,
> > -               int max_zone)
> > +               int max_zone, bool apply_protection)
>
> Hi David,
>
> Things are getting interesting as we're accumulating more and more
> arguments here . Here's another one:
>
> https://lore.kernel.org/all/20261215131554.799168-4-liuxiang.277@bytedanc=
e.com/
>
> We're ending up with three separate arguments just to handle
> one special case!
>
> Basically, we need to distinguish between two cases:
>
> 1. The OOM check in lru_gen_age_node().
> 2. The normal reclaim path.
>
> If Xiang's patchset lands before yours (which I suspect it will),
> would you mind doing this cleanup when you send the next version?

Sure, I'll rebase on that for v2. Probably won't get to it until
January at this point.

Cheers,
David

