Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C68B5606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lml2BdX0
Received: by kanga.kvack.org (Postfix)
	id EE8626B05B1; Mon, 14 Dec 2026 03:52:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E987C6B05B2; Mon, 14 Dec 2026 03:52:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAE036B05B3; Mon, 14 Dec 2026 03:52:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B45C86B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:52:39 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CD999A02C1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:52:38 +0000 (UTC)
X-FDA: 85541972796.26.5F9BECB
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	by imf14.hostedemail.com (Postfix) with ESMTP id E9622100012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:52:36 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Lml2BdX0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.51 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797238357;
	b=1ZNJ7rMpZBn3EN8loJMC+Yu2TbpEgbKO4xNHenqd6+vrwF8iqGou/PKGowE5ZAw0/Kl1g9
	i9AG0cT2cUsCb05sLcwu5kJqRRU1qUc9EIQp8wlmEh0LKE9Qf6g16BitwGmNe+aKU7DV5L
	dRVoD7rQqIOZ0TTdRofEDdtfgynXTJo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797238357;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=emf+XS5QAaESooIVmCER42JI+/xFWzwvISiDdLF2ySA=;
	b=W+RovVUsOh8I02SvWjcWwsp5HK/lFAURNE03TF9PVqEFEhOqHtFoJmGzGRK1VDDgT7rKP1
	sZ0KTzvvVUp1urX6ZOk3KoXS4fqRCksLucD002H6u9vmRKla3HW9Ro+gOaYiSUY5vwKbLB
	iBvHCCLJDReHgQCmBl0zWVc1S9YPS08=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Lml2BdX0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.51 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5578d07096so393569066b.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238355; x=1797843155; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=emf+XS5QAaESooIVmCER42JI+/xFWzwvISiDdLF2ySA=;
        b=Lml2BdX0faLBHuANLswG9XINn08sMVbb1KkkRR7TlNhuSNiqBDZYY1vWwA9gB+92VN
         wPG2fQOYR1j92VfTkZPShZ3NNHKCG4RwLfz54QEd7yMTqtT7QCx3v8eTutN7TSMOOnkP
         l9nRbzeyw+LkJsF3WIaXYBfUSHvc8tAkvyQE/Id19uz7XSlrnxb3zSAO/jDYU1EqFj2H
         lxotpXHAEBtv6Q0w7NK1LiGDO+jexNEBYIhdTi12PO0pXlCBZAyajhWU3tv+dbWWHhoX
         jHNPQgImnew46x/Dq/+6/kTtX4TczUAC7wgXrCcwvqrhf15T91Fdj9nITQ6j4ZnO9U+X
         QFgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238355; x=1797843155;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=emf+XS5QAaESooIVmCER42JI+/xFWzwvISiDdLF2ySA=;
        b=bDs6U4yoA8A3+eyYcG3+vYgE/xnfgWaf5BkysqwbgHJ1SOBof+XUiGsad2xLz8GXif
         YenwnyUL6dx60YU94Bl6izd17OoSlqsk67Xyq6zjqwY3g087LMmaWhSZh9RemBSGXRUT
         WI39fsbie7gdaxUFXD6UdG75x6s7t9Wo/rEBz5+Y3exdqDguQlVm7ldACsFbjeD7ujWt
         YPbYZ/lKTJqZdqAc5/hlAkTrqTv5r8VT9EtEO9VJxbEBRrFQaLt7o4bOzCo6i/Ai1LU8
         OPxez0bL5f9UE7daIcm+ioEXNU5e/zriCdN9cnrWKqiI63tCPQ7QVeB1vGTZqZSUOWUx
         GiRA==
X-Forwarded-Encrypted: i=1; AL+hErGPjclvBge/aKiPQij47/f9/PvvAyRkFp/nQDLqgZ/6O6891M3WdgXOIwSGNUIZwH4wy0KEikupOw==@kvack.org
X-Gm-Message-State: APuU4Z8OxB/by62ICraOIeFMSnh3YJ4gq0X9ClN+RxRag59jZUkYqET8
	ecyDBuZIT0QAeEaO2ISm3sKTr0Ol3GUgFlu8mqQaltC75LGTp091g+sB
X-Gm-Gg: AZFdTZehodsr9KHhDueKfDERmgrxRTIeeP0fv3uGgQt5SpBhhJ1UIJZcNbUdFMwpmVW
	siOmcv/YuxV9KJu+29cKU8pvOga9IjH9TlrTr92vHRxz+CdZvfOSseI1xLiM/Xv7S/G1ay5k7Xn
	mwync33NBJKUdJJq/A/9UW5z4N+UmgUTUFJo6tOA92O4p+oKi0XRjlbM2frW+lLqtmoEqkS9cvm
	NADnweiphYVL9JfnGbKvpFXzu6O5Q+NWMC0s6c7oM1WNRF6Zm+8IK/Ta/6FNGzqBHOoV705f2l5
	72FMqa7dn1ToavB+L9lWhQD3pJAS4Aubgg5y39BdeK/lUFfTKjL9xBhgBxBYOo6l90sJyOLy+LY
	FXYgkMkvBeY0Im0x7CDAVD6seBo2xpFqVQ/Eqg1y/t21B14UD2p9X4Sexad0ckBbUGqCy7cSA1L
	q9CZUvkzVmjT83VXgBt/RFlc6kAcbb7OHr5zR0G7mHwPYEPfmI+/Ut5lFYtyt5Fjco2lp5bFriL
	UqJC4GjoDh5z00xev8aXB1wiqvdNk5oTjE7U5NufQMA39kxN2Q1sx4cJQ358sEgxw/89Q==
X-Received: by 2002:a17:907:3d15:b0:c25:5159:6a25 with SMTP id a640c23a62f3a-c55e958ab3amr454463666b.6.1797238355164;
        Mon, 14 Dec 2026 00:52:35 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b8631sm148342866b.61.2026.12.14.00.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:52:34 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Mon, 14 Dec 2026 09:52:32 +0100
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Baoquan He <baoquan.he@linux.dev>,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	LKML <linux-kernel@vger.kernel.org>,
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Message-ID: <ax-uUDffJGQwyyB0@milan>
References: <20261213181635.2596444-1-urezki@gmail.com>
 <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
 <ax9q5EhIm12jEM0_@fedora>
 <7413ccf4-eb42-4d89-80ea-e72a033b82fb@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7413ccf4-eb42-4d89-80ea-e72a033b82fb@linux.dev>
X-Stat-Signature: q73ij7s6hbbt6bd77y8s7k399wuocimq
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E9622100012
X-HE-Tag: 1797238356-846147
X-HE-Meta: U2FsdGVkX1+iAf68Yev0Wj21CFy4KAtWRmYyklWgeE6LNR0qT4LCMirYkXNEbaWEoZtFkaubWWPdEC+wXEx0G/4oUB0y2cvtuXpNXNAxGkJ844Nu3MHIVbU5hfPfffrZGg2lutZeDkxM3NqFrVwebJ5tPn/BRg2wA8M3nqIUWaPQxqir0q0BD6x/d4EVz7yimKAb5kb6si/nwVCExSrEesqQS9IRVJSfO9vEBW29yjejqNSAivoPGlMgDKQ2ct5TMQ5Hds61KMV9/m3pWNOHy5dHDCZs9U33nq8fVirOJRGBC9DMIe94TO3a0QdTLurnpMBEVTGLwEFBq8MKYdN24pq3Xk4S4d+zvFv8xjISMwc0xeUB1pgI0rXBzfDexP2g4mpN2Wq/bTGT20ZHq48MiNnkE2arRAk8AF7MbGLuL8/MCV/b4k421xCg7ax/CZ6KpuPx/9N0NjAE49+SZqu7gAKNxR4cS4jtpON1UJMjAZPUmh3RPFM7SBTI2mc8770cvV8tKuLhKGAoErVB/5hnWgo8PNfU1JXtJWWDQTov0rImim95qOd+Uq6clYVcqTNFtcaVoQHkfSL3svn4sDNTVODHn3SojfchokrYFIQ9KgC2hiPDQdJ+OOiVH+MBk1dYFjhFM4zUGBOAQNdKlHsFHYbktChAK611bdonqi0rcrHL3669ra7WhkyQ+uq5fSokdxcCjHfFE2gSqudPpIrHrXppEm/Gz1i8wRcGmw+4o/WNt4RYRuOjrnEYhTazbael8Os2k4l1EwHXWrXKxOK34KQ5hv648oS/Ytf9UG3m6eVoHYsEloy/XJXjH7Gpq7dLLfsZJNrLAMFK1/x1cE0ATyin6m+uD0p4quVSvOeFJLteO7m2gVWtXGogujAhRe62v7KX+k6QEZJKsDwimfMMQX1B6eNv+FOCvV09WuFZvltWesiuIRScoH9bw2YIlHHyGXaO6uUSidmfHnw87tt
 Ig0b91eF
 roVKm5fxOZCB/+1njYVhLjD1JKxU5DaDKuGz328eJP3PjeieD3PVUdYEzfbXy3nvL9Y/OY+cEMpkJGXAvBFGHu7ZBBuhwjDbAu9RfNANzNSI0NcrvHrfRw7MDbGyFwDTE4uVl/CnL9XNmr7SOBC1IylLZn+BswT3dOw8rSck00cdgkrNs1TGeJiMk9ZDqdjCM99DZDRIQnuKwMYqfO1BvB19Ol/goEUW+mX7nTLOTRJh67knDDRsb//QrW7qeU2P577W5o0BvDB9JQBJZ29mL1ZKrJNWESxteI014VQruVxoJhhx7Q0xAKmAW0eS2hIv1g9ianJEPsiGQp5VkMdtAeMUYVbsvr/BvlO1tmITyNhtRr2/AQuGoYuvaqL71+lPDAhjrk0ofBtx+5TWi/oIsKgv80hAlBdq8WHGkv3O40oTm/DBVELvlrT/lFSr3XjSA+fHiyE0/su3eivltmkFvZGnu8d9YwCGAoJQIji/nwe726zaYhK7sjb7+A1BjATxFZmTj3zF6RpwI6A6jRVc2eJWdRxYAwJtxONriOAwMctu7K0VMesEXlzzXVi/jkt5sJMW/1Kc9n0SgneFEfpCDg/VwAdLRBRwkyK40B+QBTUcGeJnZi1PoKquelTqm7Uqy7WXH0jSUj829XNTNwsym4HsZPZxAqd8fVGTXr2YQl2Xa13E6wDk1vuOEIy0ksm537l5fZC/7winaGvCrsjDYArbB+e6M/8NS6vf8CrNMzEFKkne7ryNO5Kj3uCT5BqwlURM+sRwVcHOtCWjW0YQtWejNW/Wkqsb7xM3WAWxrPAS8587tOdKs30/MTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Andrew.

> >>
> >> On 2026/12/14 02:16, Uladzislau Rezki (Sony) wrote:
> >>> __vmap_pages_range() may fail during installing PTEs. When
> >>> __GFP_NOFAIL is specified, the attempt is retried without
> >>> clearing the PTEs left in the previous attempt.
> >>>
> >>> The problem is that, next attempt will trigger a kernel splat
> >>> if PTEs have been partially installed within the mapping range,
> >>> the __vmap_pages_range() fails and the retry loop never makes
> >>> progress.
> >>>
> >>> This can be reproduced with a map fault injection:
> >>>
> >>> <snip>
> >>> ...
> >>> WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
> >>> CPU: 33 PID: 2091 Comm: vmalloc_test/36
> >>> ...
> >>> <snip>
> >>>
> >>> Fix this by calling vunmap_range() to clear the mapping, flush
> >>> the caches and TLB before retrying.
> >>>
> >>> Cc: David Hildenbrand <david@kernel.org>
> >>> Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
> >>> Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> >>
> >> We are still discussing whether __vmap_pages_range should perform
> >> its own cleanup on failure, right?
> > 
> > Yes, Uladzislau mentioned your patchset. I would keep the cleanup at
> > the caller side for this fix.
> > 
> > __vmap_pages_range() has two direct callers: __vmalloc_area_node() and
> > vmap_pages_range(). The latter is used by vmap(), vm_map_ram(),
> > vm_area_map_pages(), etc. Moving the cleanup inside __vmap_pages_range()
> > would change the shared error semantics for all of those, not just the
> > nofail retry, so it needs a separate audit.
> > 
> > If you want to move the cleanup into __vmap_pages_range(), that's a separate
> > refactor and should not block this one.
> > 
> > And besides this is a real issue, even though rarely happen. It's
> > reported by AI, David collected them and distrubuted to maintainers for
> > urgent handling. You can continue the rest of your patchset.
> 
> I didn't know the background story, so I missed that this is an urgent fix.
> Sorry Ulad.
> 
> If that is the case, I think we should add 
> Close: https://sashiko.dev/#/bug/linux-a99dfd25-ba6c-40a4-94db-2046a2d97d70
> 
> Reviewed-by: Hao Ge <hao.ge@linux.dev>
> 
Could you please update the patch with Closes? Or should i resend?

Thank you!

--
Uladzislau Rezki

