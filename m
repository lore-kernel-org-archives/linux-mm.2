Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA90D606A681
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=GTloTHzB
Received: by kanga.kvack.org (Postfix)
	id CBDA76B07D6; Thu, 10 Dec 2026 06:59:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C951C6B07D7; Thu, 10 Dec 2026 06:59:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BAB8E6B07D8; Thu, 10 Dec 2026 06:59:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9550F6B07D6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:59:47 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D5D5D140688
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:59:41 +0000 (UTC)
X-FDA: 85527928962.23.47AF2A2
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	by imf21.hostedemail.com (Postfix) with ESMTP id DA35C1C0014
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:59:39 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=GTloTHzB;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf21.hostedemail.com: domain of avi@scylladb.com designates 209.85.222.48 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	dmarc=pass (policy=reject) header.from=scylladb.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796903980;
	b=H5dVAnpK1SjhvnifWF8lEcC0FllpvEVxZEOjIYgRLmXTwxqfH0iVhq0/+xEOKYO+tE48+m
	arJkcv1BeNIs54/zDZhQpXIVyh41YFb+c9Xkzzap0FMxyMEox5eUx+sR/WFjYlb+lhwGsL
	eW8g0EirGGf9ah8k2KytEkbGatw8rIc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903980;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
	b=F2c9bAgtzT5pCUaYGa6m8EPjfT68Fg3//22Jz3NWsbS/rhsfE33pyTZ7sFiqJJ6Vf3ZeQs
	puo5IDNSCgKlMDe/uSoQuzQR2n+PlU+y9dHgt+kmi/zeHb5hVGu9SeOUIaJm3k71Rm8d9y
	0UayD1K+o09AQoGbMWCeBy/KSFJkgFg=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=GTloTHzB;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf21.hostedemail.com: domain of avi@scylladb.com designates 209.85.222.48 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	dmarc=pass (policy=reject) header.from=scylladb.com
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-992f6d8cb51so405592241.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:59:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903979; cv=none;
        d=google.com; s=arc-20260327;
        b=EJDawKSLiy1TZcjwqpmLVgii0Gm/s1pLri2YlkinyjV7Tyt1CqAlrB489kaJPb1u2Q
         F+l2q1BGkG1OsLaCJ0qQVv+N0YCAA9Be2gTqRlsbGgALvRuvgdSVEaoKX6AAFgzWUhza
         7himJuGdAlY0uY7mP9um8dgBcYPy16RKb+D2iyt5QnqZ1EjzdAl+pvDl2Rs61KAGBlDc
         YQ0b6NwPMik67Yt+euTYIaFt3HMaF8mGdyz0MB//WUDthkodRRMVMh3RvBnMHKeI4INK
         EWSHE+SdRoU+4cIyCcTvUHiqVyca5Uc9ledwCVUHsvQ9s24cs/WqzuRyf+22u0ZPuYFI
         tICQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        fh=5DuGZ7g692HqDkNsQbW6eVo5xI4pk1eIjsx+dNdvFgQ=;
        b=WxFEffYOSYdSd0AJprflMbQVZjYeHMVyl1Pnxn3GGzSmLhMJmLQxHkbTOF4LUFNS98
         1AB0rjK2AFqNNf/jFki9Xjt3Dpueb+8UyqcwhMceornvRUzTDZyOXcUJ7PzYK+bFy9ui
         F5nEinoB3uGou0OpPju9XR31toqKMjDHuRPLH3Dbdd/5D2opGoa2lyTO2Z1fVTSEEiQV
         2wvHcEYr4/isPmD/FQNdr/uKSs1QhpU0CgJYbGMrKOO7gxFmrqG9D5KIU5MaBvlhfdMw
         0WL/TAp3GrRLU8utyJDQscuFrgZK8WtiwOOkxfUCnwDf1FQOVZDWnlp4X8c5qqCqjC32
         GrCA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903979; x=1797508779; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        b=GTloTHzBbVHoBAs4H/yYDtLTOnEDCVo8f53cFSGImQYVg8VJPF3zlgps6GyD9iF79H
         0MtvlZ1ZjwXJFMMByfmRfsdf5882CgBDhclUHBBFDEZlQXb952/ih/moZyAdp8J5kxb8
         sXzbMCNuJDEsxuUu4A28WWDW2n5MCG2bidnYJUvqLUp8Hb9XeFpW6dlFcTKgx3yVZeVB
         KgKMvlc9gGEe0f8gWchE+vO0k68nAEme2Sw99PKKK0IjZBZI+AioXeyE3gf9pX3FA46I
         1Z8merZPeYahqxTrcGO3XNk5Btd2YKx0zTs/bonk/WFZwc801B5gnuMeb3ESYKGKrOw+
         Gz2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903979; x=1797508779;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        b=Qsp+T8BWC5H18/s49stUhANeutq+6Vcr8oDRUT3+n/ihG/8IQkIoTeZDcmf2fJda7+
         jS1GG08teL56ZdJ+5BX0872mLjCTxUVcgURHSw9avkb9nXhbSr/+wM6xAj2uCkQ71f5l
         SAwiEgwicXqfxTeWBEAZcWXLnYHT3pGLFH5k49uKLxrQHM+hUCCSr/VhVvULWLXXfYD9
         zGxw9jGCfyj72hgg4NE6T819IuzUUYXQiEhg1IhNJH9c1aTpZrWMAbxpnIHrYTpQzrhI
         TiOSueP2QEHOHSoQ2DO5hsPnQGSjGGmj5jnUgxlzXLg6Jj46n1fn6HyVyuOfg355zrL9
         cO9Q==
X-Gm-Message-State: AB4q+uFaI29djnlP3wOimcxB9m/tShT00oP1mwVyMOtJ4KSnPbzszK6m
	E1zcAISg7yEtlv+d4WzmG900Gbzy454kMd/1AI5LZMGLhLSJdcqq5ZfXy3jyVoUh8izrKoAoEVL
	mqHhgFYMOzD49+AkTnJ/4DWrCXRysMkVqY0w/vEf8Gw==
X-Gm-Gg: AZFdTZfp3o4EYkcfOo1y+BU7x8toY+8lLjlXWhTdG1pAjiBbd26AkCSz+E5ET02fh3r
	R7fX4eUCwO376CaBhPuVP69t82bZVh4b4hYOeZ6TeZOLQkPUhvURCr7eF+EQuVNqt7aBASywsaJ
	Ed1hyauCEZ2uq9MN6G6SVwEcuUP+X2AUgwLqTiv48s93i8rliHX1fKW2RWWckJh3RJJHc8Z48lu
	O/9fWSYRGbjRrsZjxYbOKKy7IlSyOGevkbb+lEzRdSS04c0H4p0IFJa1qCx7m6R13JQfW8XF+37
	BbidDe2b4iXWCN3ERwtiOTQ5Vve7mvzq6pLMMFXhyOH9a2rSlFKSe+jXjozV/+97qWZOpAOA67/
	vxrg2RpNdW7CE0nAVFUTor1KqlMyuH6f2gbhgk63oGDsGUX/+dx4tBLLECQkJZ2PSJOmRsBuvmN
	1ftp1nbj5OVA==
X-Received: by 2002:a05:6122:e16c:b0:5f0:4596:8a1e with SMTP id
 71dfb90a1353d-5f0532f61e3mr2982556e0c.8.1796903979003; Thu, 10 Dec 2026
 03:59:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org> <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org> <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
In-Reply-To: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:59:28 +0200
X-Gm-Features: Aa3M54rKECSThFLD5zpKh94qNbV7uJqwtYYM9-P1t_X9hLw3dyQgIO-xUOuoPmY
Message-ID: <CAF950W+kz_-OLRD1Q9UcJsK0LvPo5BAwDU-FO6zg8xjY0KBddw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DA35C1C0014
X-Rspam-User:
X-Stat-Signature: k9bdw3wdh1d5m479rx1y3yxccdiktz3y
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796903979-873826
X-HE-Meta: U2FsdGVkX1+qN0LTmJjNP0kX2KAuAExrnEs36VVz4WnEkHgo4ya8ifZKdL4RpA6B6oDFuLUHUSeY6/xldoZ/hjKWDbBgiB76QOOVx6A1LAZwHCq5Bs4fKPnrsPC0uHHj5GBcwHQWTVf0BQurkAusmR64LVaPsgmXvViEp1+G5SPfBNYBm+VLkCtA9NjAd71pumkC41nnoM8zzzMZRmD6XvW6nQsTtREt4Btagq2FZZI8ixD+rgLVFI8qjDge6YeBy93vwfYLd/hWdecOB4L942zXmQAPW3ypKZOMDiI/mljvtXwLXIniIS1LSNVmY0wQTye1uDxKipzqk8WJz50FV7qHeD6rCj6MZh1gQnWESNnlUac0fyH8FBoYX80U/0C8K7tB1xweFBZmiUCQYNIWfC+8Djeib5B8SYp7l+j2mTXYixzxtRhWzB6I0BH6oiX7X3K0i0tdkqqbWz0RhtF+kf1HWpJGKWawM379juyMhefagudyjz/wAlxDhBGrffc9EpKu7CHwj7pIvHSu0DK3op9J2utMOQKTzzeCz3kJT+G+vi9PrqqbJgEkEfIa4ujoNZTfOc7RsMaIuwlqwhJTj5KAWPm3wcHDybgll4vrneeQLJdLmtIPwI/yx/I/+Xz+ADGhYVlNEqC9nmkZqTrC2Hfaxyq9qkhnQ9s+SuTc4cxDw/GchnSpeTH412wBFgFjg8rY6zdmxU20A4kJur/ETfFU9JGXkBz/F5Vtig16Hiu3WCYnU/YHja+AVsnszCB8TxoT7+Zr3g/EDxBUyYqnfaWwaDyvoldL2S5RsERh2da4gZsdROa00UitO947Mco9OB04wbDm5CIhQUs+sst/IN7zFBCrSbf8T4rzIqP7sN36Lsyr/eVZKkedAJwUH6B12fb0H51rHNsF6Afemna9G7/IKYxO+f3AVFoP9fc0YzitOh0mQlOVKjK3Hgqfkeks/SpQpliWHJa8dr1/j2v
 oiw3HIRV
 NQsvKg5niNqUAaWVj2+9JGplM2ZSzTJnMx3csVDyKwXLQP3/9ugFxw/nZQHvEc27i7pVR3LC8LdwYBRt3bYdBOMJBdBk/XaiXAOiaaZgMXie/nQ5av9n0kyDznUzCDvoHQbz5CS9Hn2YziYKmDn5qhz6EgcS+wwK0UcO09wr23qJ1HvaNR57W91rXk2Jtgvoavca5co8BDuHZFmEfUaAg1Qh8eCSyI0ZG6Dj+7Mx4DiZkQTtR2lBKZv932DId2+SD6O2mx7S/UEkmFBfeWJtthIg8+oQ81KWZorD/0hZS1oqw5NxsydptbUf6SRRDtsvB2q0oSX8UUu4l3AhJFggjgodRwFFp0h50e1SFQdApkX345OMu3DIo35p+y4jNfz/bzz4t0S92yRCSVRPhMN4tKDnZj4TCRfV4LnJyPlnFUlfIguYAI/NK4hwPPu0UpklaZ27nw77DgXJV5HvHJ6w6I75ZoYn2CRESEVSCPoeDUe4Da2D/IJvzBo5G++krLcNC4KBIKXkNl/2rKy6KKwgcJ2Yyty+fvhtyhUl+s7xFHUEbSMI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 1:56=E2=80=AFPM Avi Kivity <avi@scylladb.com> wrote=
:
>
> On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Mike Rapoport <rppt@kernel.org> w=
rote:
> >
> > On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > > On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.or=
g> wrote:
> > > >
> > > > Hi Avi,
> > > >
> > > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > > KHO requires a bunch of memory to be migrateable. This conflicts =
with
> > > > > applications that preallocate and mlock the majority of system me=
mory;
> > > > > they may start, but any reserve they leave for the kernel will be
> > > > > shared with this reserved movable memory, and OOM will not be far=
 away.
> > > > >
> > > > > Since distributions are moving to default KHO to enabled, add a w=
ay
> > > > > to back off without resorting to a lengthy system restart.
> > > >
> > > > They really shouldn't.
> > > > Which distros do that?
> > >
> > > Ubuntu 26.04.
> >
> > It feels more like a launchpad bug to file.
> >
>
> Here I can get my patches rejected as too ugly. That's a much better
> experience than launchpad where I just get ignored.

And what will I write in my bug report? I don't know the reasons you
think distributions should disable KHO.

