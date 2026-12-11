Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AECA9606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6d5koB9
Received: by kanga.kvack.org (Postfix)
	id CD9066B05B0; Fri, 11 Dec 2026 11:46:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB1466B05B1; Fri, 11 Dec 2026 11:46:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC8626B05B2; Fri, 11 Dec 2026 11:46:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9EA676B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:46:59 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 428A21A0766
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:46:59 +0000 (UTC)
X-FDA: 85532281758.25.1560E80
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8DE1C8000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:46:57 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z6d5koB9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007617;
	b=5mF6oF/KPv0L0ki3ZpfmCcMv8W8bnf4SP8X0RwYXCoyvOyc4ZFXnKM42JbEeyS3NyrVFLB
	LfmQjsc3oqWamfK1zuprAjYSANk+xWLoUmSjAZjqOKjgeRjb4RCQ6wqwgzMEp+jsVf7+I4
	usYRgMHAmjwO/iuAfjJxJjteApSC8gs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rGrf+Ane1ZziRqpuRvy2azATWve2H3YMMtyILhmr26w=;
	b=eA2pdxzJq7QXDbaF/IPncIX41Nk9LI1JQsAJlzEumtNWyGQlx28AyTTJ8akBRwTFQ4Ao5Z
	gSzVM5wzcctvIdF4JLHw1jyq+oGsb03HVeu2BXzFve4wnEKr6GzWsDiijDpoXdQyED8xtP
	0hiC+9bPPtwkq6eq3bVc49r6s/hHDBI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z6d5koB9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1AF144317;
	Fri, 11 Dec 2026 16:46:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252311F01563;
	Fri, 11 Dec 2026 16:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007616;
	bh=rGrf+Ane1ZziRqpuRvy2azATWve2H3YMMtyILhmr26w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z6d5koB9nOoilXJ1sYPIS+2Z6jgfJPWPG+d4k5Toh5vgwC6jCHnaw+85+olYYc27P
	 ET/YZvD5pWQPOrNz4miYPXbr3HQsAIZ2LMv47li5X6b+WgWukHzDx82AEFfrp47VKs
	 7+NDVTRrFe9PajCqUBlhZLxfNaPt6vuntDdzcR2Qsb8d2s0XB2X+jYIlkzQrg8gLLk
	 HhPV2FBCrnTMsfoS+xq+5Rj+OEmYaNGrqALhYj26m4ATuqYX0wj2qFumZIrwhpJD1q
	 5G7vsU9Gsopp68idCtd90mQoGzx21JC5F17cfEoqtZRcgA7vUKb6LmJ0VQ/xttAo/Y
	 v14sFEg8PPr8w==
Date: Fri, 11 Dec 2026 16:46:54 +0000
From: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Christoph Lameter <cl@gentwo.org>, 
	Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
Message-ID: <axwlNCzYz4JnTyQ6@thinkstation>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com>
 <axvmBRqFQdi6CKmu@minisforum>
 <CABFDxMHqJp+0=iGGhuNg6ZqoOw8o_HOt2f8oX1mGExCjv6=FrQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABFDxMHqJp+0=iGGhuNg6ZqoOw8o_HOt2f8oX1mGExCjv6=FrQ@mail.gmail.com>
X-Stat-Signature: rt5uwn1kqw8w7nibodbo331pbdf7k751
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8DE1C8000D
X-Rspamd-Server: rspam07
X-HE-Tag: 1797007617-61664
X-HE-Meta: U2FsdGVkX1/CRjLczMNXariLK3yfCtFYKjroHYgSQkH5UxyMIJocq1mjTSAHftcEe4NBVJCU17rUt+cerWb0sNq8YZYTrHjN5HZ9LSO2Wd1PF5GuhjX4DswutQYw08P54xpuANWXjoM3MhcsD7Q5n6hupos88mcOG+3T+9S3pwSoJ/9GPxBaXaeUFTkSS3IpBcMY8vFzJvOTs9PatfwN61vNtnFyJpZxyjwD4/pXYZbVmneuHFEQA1MHZL/27Dv53A+lwKLj/8G6/31fUfUOxgf6aagesDyYQpn8xgtiv7EONneRD/8Tw7IeV6lOvxYpFVXDcHmanmjVKcV20saqDDx6z1bf+4hUmNq9JKi/G/+asqojk4xegHLqvEaWISA5SATYPdLTpmPsTRlE//1w9b67JyIclRy+jyf4JArxN8La5+PGdxtj4lMnG9bkx1dRXaFx8GrnjMk/GbHrxCyKMPxYnUIr5U2/5jpI5Vyn6P1vRfj6Ik3PSJ7Y/EW+hGoCbW28c9Wzi+P0i6IHJEp+Q1U+frZuWlGzR4Z7yvsNy0wVCBu1foALStUyFHgXAXdYq9kjca113UtcvGxpqP0SK8V4dR30Vmwt/BauyIdLPwDtFv3lX3u/Hvhga2YTGB+2du1bTvD6+inUcLurJG/siY3Pco5fjJyE/bqWWp7jHfmsisuFXm813ANBRwtuSUeB2X4s99cf15LKsFwY/AbrLgKIGw4F9frIzDAk1b9Py5+FQJFTMHHkJ3Gj0ijRPGRavRyEpJHJPCXAGQLDKwYyUwqrLsCz/HoBS4WPLNzuVeedTPBXoYgAkn+seaJBCHsK3hh5CQ1w199m4FYe2P0Km+yRioHaH/UgaBjBrckMUFqX3RvhHF+x9+TrgLeJga5Q7uVZBCC0QT0JXorf+hgE+60v+BIjzUHeipVfFCt/jpYm8xGgPTj4t4l6Zgmevg9JshAtfGHjUkmgERqTr/f
 /xXuCSAu
 r3jjCjIUSynLc6fbcPan5XpCy9R+QeVT1oyXrgHXV1i3etOSHKX1ZckYJrPnEf2Jye03w1wbkBaGO+Ko5cS4jRaEyoF59yjnOwvWJB09novJXAhG6eqOVOdcCQtClfSPfBgFi/Luk31S9TOGeOl+pd6ybEFNZKBklget6sb/NlC8tKBjiDe6SbN+HUB8Q7coi+nCuoXnrdRRbXBAo0NMWynwb95XjIQXPbEzi4XEV4iv6+p6N90+MnPAczDlJcurlyeC5zrm1oHygJVOX+x7XhOfoxMcy/h+phi7HBHkW1Hj7K+tHMc0r02I9CAEJoajqUznhDD797isqqN/OfnbhiuhZnn2TcatQ188GXinA7BXZ/t0pu+hfzLN1fbpnKOjrAeURsYzjZY8AM+iZYc0Mm+a6KRLaAPdRoxc3sPXpjIx9rYP0rHHcBduY4YFABe3TUAUi3YvzXf2Y6yK0K5Ppfg98e8Uq9ZipSpBCDDNPA4qSJ3416NosutAtRB5gwAID/cAwcHQfwdtthHScjm8WQRVtXA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:18:23PM +0900, Sang-Heon Jeon wrote:
> 2026년 12월 11일 (금) 오후 9:23, Harry Yoo <harry@kernel.org>님이 작성:
> > diff --git a/mm/slub.c b/mm/slub.c
> > index 947cdc1f6b4f..7f37bb7464e5 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -7305,11 +7305,12 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
> >                         return NULL;
> >
> >                 if (!ZERO_OR_NULL_PTR(p)) {
> > -                       struct slab *slab = virt_to_slab(p);
> > +                       struct page *page = virt_to_page(p);
> > +                       struct slab *slab = page_slab(page);

claude flagged this will silently break in v6.18 as it applies cleanly
but page_slab() doesn't return NULL on v6.18.

So I kept it as:

                if (!ZERO_OR_NULL_PTR(p)) {
                        struct page *page = virt_to_page(p);
                        struct slab *slab = virt_to_slab(p);
                        size_t old_size;

                        if (!slab)
                                old_size = page_size(page);
                        else
                                old_size = get_orig_size(slab->slab_cache, (void *)p);

However backporting it to v6.12 would still need more care. Ugh :)

> Looks okay to me as well. I'll address it and send another v2 patch
> which only includes this single patch.

Since it is pretty tight I am queueing it to slab/for-next now.
I'll post the adjusted patch, please take another look to make sure
it's correct.

Again thank you for fixing this, Sang-Heon!

-- 
Cheers,
Harry / Hyeonggon

