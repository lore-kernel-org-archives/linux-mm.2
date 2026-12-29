Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26D87606A335
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 04:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUVoLYLR
Received: by kanga.kvack.org (Postfix)
	id 108156B05B3; Mon, 28 Dec 2026 23:51:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B8A46B05B4; Mon, 28 Dec 2026 23:51:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F10C76B05B5; Mon, 28 Dec 2026 23:51:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8D0326B05B3
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:51:34 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 64C361A081B
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:51:32 +0000 (UTC)
X-FDA: 85595797224.23.7F02D5D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8AEDCC0005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:51:30 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VUVoLYLR;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798519890;
	b=f9mbuFyUrvAVxvW1Ec8QnEXcQSQZ/F3zkvIohwus3wOaxNzQuJOxamUjGQF2xBwmaKuxTJ
	szhBZ35P/DS8zL1itOpngTSWAZlk6rQdfTWMfjN3SH6qup5vqErGDQYCzvZfsPsbYFKqo7
	oqGwd+IWZ4iNqtOkzTnVWBqrhAmM5bQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798519890;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iu1sfhu6LQW6NSOo+qII79HI0eCsuHaqpqVxPtTa7dU=;
	b=JJEFaKnVaT5J0sUmFLVPBzAHYJy2MjKVH9B8/1amx70pTb8OxWXOe12mGUigV9qKS7C21t
	KBMdVGXAAR+DDKySjZl29E8f0wgorVMR4Xtcr5/8TXwzSInD1rhlhufiMRTPggl7c17roB
	aXsWwR9JyvCYd5uprn8Fs9tB0lhfEuI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VUVoLYLR;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B762261360
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:51:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F26A1F000E8
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:51:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798519888;
	bh=iu1sfhu6LQW6NSOo+qII79HI0eCsuHaqpqVxPtTa7dU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VUVoLYLRhznsGbC57mGsMMeEKCSKaDpG9chKCPxhRdVM2HarveB14nIK7roMpRRW0
	 ThpzKjS2USeKmCOwvo2jFmMTpCYodZiGdECTndD7u7WkHo0jdzamMd5ctV7TbCprJ2
	 x9q8ySnnA2Cne4YsHPf/XJ4q7zKbcSoQA+sWfJsw+7mLjjMfCKZpbJvbLeI09YAZQj
	 PMamD9gl92Rcw47PIzq/fbigg6xccp3r8Dr4Sivp0MFxO8UpyqFx2tT3fTAsZbheNP
	 jfkN/a3TMdspRMIsUoo33IugExBZ1oZBJfvAOTfV6GXCWydSifMLBOcN8fbMmjxMJi
	 lV5tvYPZDE3BQ==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-95157d59e0cso646146585a.2
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:51:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErENqTpYD9cXyOeeLLDE5zarApZPawWMXv2LQ7ENRqAS9Y4sVjON24ksYci6VY0KWSF4qWBzbBUT/Q==@kvack.org
X-Gm-Message-State: AB4q+uEMFDAWIbf/wmjZjWuL3+7iXT8F3wq+7BsmQTndg9ultMVhV6hJ
	cNSRMmFjFrnyKIIJRpaEBlWQyDIEd86Pc5Jcn71782abgT0N3x2ev6Uj7BbfMEkV/xn9Rtf6UtH
	59Eso8TiRVm3p9N3nHXNbnCo+rCzYiXs=
X-Received: by 2002:a05:620a:4443:b0:953:de73:4571 with SMTP id
 af79cd13be357-9562be12249mr4072022985a.52.1798519887795; Mon, 28 Dec 2026
 20:51:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
 <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
 <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com>
 <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com> <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com>
In-Reply-To: <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 29 Dec 2026 12:51:16 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com>
X-Gm-Features: Aa3M54oib3_3L8hCwyK5b-s28oJch-ch94DhW0AqXUGKu4AbRwNaiNBx-lzXsF0
Message-ID: <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
To: Rik van Riel <riel@surriel.com>
Cc: Matthias Goergens <matthias.goergens@gmail.com>, akpm@linux-foundation.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Minchan Kim <minchan@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 4zh7qh5ipagbkk17bzjk6k87tp3iijup
X-Rspam-User:
X-Rspamd-Queue-Id: 8AEDCC0005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798519890-549294
X-HE-Meta: U2FsdGVkX19TSVgUCCMJ8z320L7AVEVFCGIrdU5z4OPM358oYa2joiFAY+SWeBeOK+gLWlTrHtVJxjGQnTEu4OeSG2tpPrAitq6xSBLSSoMc9MwPh+L6WTTQZzkSMV+90zcwl+gWImrnGmrouQDMTSytFb8eBhkbzWWoRxWo46wtkW/AEWf1DQlsyuu697CGYsLvsssamxwyl0HZ1aeZSFxIALYQqWAD/9wz5RgvXl+h6vKMBYFTo9iawuqOw4Bx2ncl0HHj02ibGxse/rDZOYUMBHFUwC+ECZGeZHkWLXoiLSNmmMuJkuTSJ+UfEc9RVbp1IDpIsL6MmgScBZq7R6Xr9N7pfko7WrLf3xLK7R95pE300+wVjFFzrTHU+1/pkv8hFwn5Y7IZ9TxrmAwMLzT9V6bZ2f5kXc/BHw0HlmgNyetCfay4d2EsFFd/xwrkTKjl7w6ZfzLSZ6HoARZJPH9/l6QDum/nKyrse0r+OR9wV+aT6byfGQOukiwRH+jFslrlyQyhqR1yfxWttIpadT0BkKT0SYTmT+Ia3g/fIlvftWE1WcjlRJmys7hQaQfo7WkXDOJ7JxPxwR9d90/8H3BB/hOPHETGaQpCnW9qhnp4/uY4qXSMXsGDSMcntYc720AeIcHQYJLoqGry9f9qSdbWI0zvITZ/87F/L6BPJOUNrfbfiFH70rDbQv4jDYIIcA1yvUBdWaysiS/zOVWMBhVzBuciXzNLZ8X2sEg4JReRkwCIFarBhWUdFdUk2E+Tt6ArGVtyCcqWNGYFlI/v1J8JfNmdwviLwdsDW9hGmXC4cQ8s9qhB6q34/lWu93t8au6l99TuOYLWVu1HiIuidBFW7E1wVhi9lcudROrjlaZHQcVnI25PE70OZEQcIsE/lD3Ff2duegb9LuYAU0v7h3mHCZ/df7vdZfyx8Zr3l8a5uICcu2Yc5YYvZToG7fwgSrYHlnB8GltOKQekT4o
 a+EGvNrP
 13AcCI1CDzNjmMlakfhCdRM+7FdamGKMiK07Zs5s9l8+yRNLmnICy4VQk2Y0c5k+Pw+GH7IGXvGI9VJkoz91Y4TvY/aJuFQFXMUB54j0NTXOYCRRNtzZdXTtsMgENjvsj5x2mGfmonn//aOCMzTFUozTcstLPJRju/LFBfSJFU8cHJ9f5oIqqpkfARoVn13Mf11RGoR5+Kk8yVlAClV3GzA3XBgIBj8rkdBVvlnBsPTsKamj9h741/h/51JafFd2qnC1ivqZQT4z5rEBfJrAjkuunuFuWGRdQRMnEXi80X8OHJ3JZ+bC6c7H/4zb6HU4sMIR12YN/F4ccSqzoK4B83dOq96xVhnYcLMbcTbtlf2P9blgbvKhZ8Trg6lAed62runSwl4dHlFXEd91T+0tdlLTWNIHijSlljQoViRSG0Kg8L0OY2RsF+8xWp/Cvp8d10VD6akvo/ZnGeLy0MVX/Z28D75AkEr94A0YPQewhseUFoONoD6y2xL0jD8SEzWSMlmO5nSzTNaAXr1n9ZEJnNf1W1iNOA71e+E/U5ig4m7hiZdvglzJJb83AwsWoVkMZjsit+c6msP3ISk3XFRQLdEnQXc5io7f/qT8Pn9z/aeJjoplXpOZXGtR40fuhgFRttTAfft6CRz3iXj9Yg7LWOaDjP9pwLv1x1QxC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 9:34=E2=80=AFAM Rik van Riel <riel@surriel.com> wro=
te:
>
> On Tue, 2026-12-29 at 08:35 +0800, Barry Song wrote:
> >
> > That said, I think we might want to avoid adding a
> > current_is_kswapd() check as well. It may not be worth the extra
> > complexity for such an extreme case,
>
> I suspect we might actually need that one.
>
> The rwc->try_lock field also controls whether page
> reclaim waits on the mapping->i_mmap_rwsem(), which
> could conceivably be held by some task waiting on
> kswapd?

That might be another reason why we want to use sc->priority =3D=3D 0=EF=BC=
=9F
as kswapd won't get to priority 0:

static int balance_pgdat(pg_data_t *pgdat, int order, int highest_zoneidx)
{
        ...
        do {
                ...
        } while (sc.priority >=3D 1);
        ...
}

Thanks,
Barry

