Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA82E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHAs+ZnJ
Received: by kanga.kvack.org (Postfix)
	id D339E6B05B1; Thu,  3 Dec 2026 11:23:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE3FA6B05B7; Thu,  3 Dec 2026 11:23:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF98A6B05B8; Thu,  3 Dec 2026 11:23:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 65CD36B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:23:53 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E8FA91A0799
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:23:52 +0000 (UTC)
X-FDA: 85503193104.11.A178DC1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 106A6A0006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:23:50 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZHAs+ZnJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796315031;
	b=KqFrD0H8dTG6eXdc1oJZGazDObGfJOeO/OU00akGdad48ooi9zJbai+PmRS2RrPMRIHxeT
	3O7rWoQNqynCPvl7yHXNInm3oXV+6AEGihYQik6hGIJU+x96ylMj/zA9/NyQHeLviAW7B0
	4Ion6pXtMXV5frDJu7gvbzaORclXCbY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796315031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OkrWw6AMs9XC9E6WxV5eoEFUbAKJWmysD3xKKMqx720=;
	b=P2xIIfBg64HzU6CSPbof6bw07xu7Mr51PIu8lEP2SasxpUmcYv+m3GvN7ApmYk7pioa7gj
	s0+kB7G9e25MoVP3w+oJs8dSCnYJaRPWmswjytVoEGRNaOmQwgI7dNJZf3QF5Oheopnlc/
	LP9VH0aBobHlqheH2YSFmuRra9DGYrg=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZHAs+ZnJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E29745AD2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:23:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F5E41F00937
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315030;
	bh=OkrWw6AMs9XC9E6WxV5eoEFUbAKJWmysD3xKKMqx720=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZHAs+ZnJNLJ892AE/fOv9GxZRxXhO/CtSiUDViO0/C+ej69UAlFgv4L1DAG/8n+vJ
	 ziU7Wtb8Ya/95OZCnKCvoBkHbboz+ku11AM0dOU3OvC0RJrGKXu303B2ud1GridsOY
	 ChEW+1lh9eU0Uw8TvCzV2eEBXH6I4mh8FnQcSphYu4e9DrkaSEz+s+bpnExqmY4agh
	 iFjpIFTZvr7S79Z7376A9x9p6QbTKf1yAIINF6s06K7F2aNdsabwPns0rb7ZH7YKDv
	 mlngMhMVMDmjZ6nD3XH+ycWqe6Q8lC1Q4rrhmDPsgHeN4O+kOFIeOL0Ao/X0NtGMtO
	 8NW1pC+JEndrg==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c525912ac21so9559766b.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 08:23:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEna1RikK+Ehu4TSNRRserg2b2Mu3TkxyfU4vDmrQgTJreIzNGYsv91llWXq3FDCSXJkQ6B2a4C9g==@kvack.org
X-Gm-Message-State: APuU4Z95b+Zxoa7aUMS/NnThE7TWlcym3CZ/Bll5+J/IBSBKOvipzcas
	exM9Dq1OJE2U1AeaWrjCqRcARn/RsqTGXKLKQVbow/ZkBpw/MiTH2SmizUMhEyQ5JsCqRjVp3Ty
	gEuSycISgUG1DJ0iznJ905vLCm3LrEuY=
X-Received: by 2002:a17:907:d0c:b0:c51:a221:b0de with SMTP id
 a640c23a62f3a-c51a221b18dmr2433585566b.44.1796315028926; Thu, 03 Dec 2026
 08:23:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
 <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com> <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com>
In-Reply-To: <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 08:23:35 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMAhHU5YH71y6iEo6NoZtGMc3B8sJ02ou+xug8OMM=m-g@mail.gmail.com>
X-Gm-Features: Aa3M54qZ3Mm33f5aAo2JoBKbO3bmwScUrKEbb0uceRr8e_YSfZ-yG7pdiO68H3I
Message-ID: <CAO9r8zMAhHU5YH71y6iEo6NoZtGMc3B8sJ02ou+xug8OMM=m-g@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Chris Li <chrisl@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: 85ze1737mbr7znjsfesqykr917quszsb
X-Rspam-User:
X-Rspamd-Queue-Id: 106A6A0006
X-HE-Tag: 1796315030-707724
X-HE-Meta: U2FsdGVkX1+qLhUmWrB00bsKq4YIcuBmX3DfKPRQUiOvEwc7B6MQguDnGd3QgyVEzcQRy+IJYWgIScV9R+eiU8r8rFQa7ruR+54wZSYBq3hX0dI/Uy+qaq0rfomfG6JwAsVL8947oMIqswobeIPXMlH5oatKujMu8u7/OXuBkPjXSBoFCmwgStCb8pOz4TEH5SUFBgtEPLwuo6be8QDx6tooRcSLlIrq1C0j76IMeU/DF9w/H0jyGgVm5erMP1U8VbIy5G3XogCqISQ3qFY/Cy36j32MWWtE6ga2lTX/ejgUhtmYi2gUNUwTqYeJS9RuLM4/pyQRfVqxdgtRwDUovwf3U6K4olpKraJma/88t8SWzof72x4y3V6EIr5CArtuJLaRvmCWW6LttwwrcBWx6oOT5AKOiv/vKFE+djNMl9cgSpoo+pspXOHhrKR5XPmLu1zN73rFG2eAEI29B3C/mm+dNxJBMs3ukfVKt4c9EYWIBKzEdgzulasVkWHVtZBihIHpnoUrkz1FaT8Mgt4Ek4Ew6Cb5WuA7PYP0lmKmPWPf3M1E6OVTCP2cV7sTtGqbc9H0EilfnfLctVbLngviCFAvoaIqCzxD0JfpDcHnxBfVZkdG2UcDbCpTcWQD+I+2ggXnAnZAbQGZREZxMK2kpXwEStx8UqKJCod8nxch9EBGZSBink45wtWs1+nmIJQmDfNE5UuEPyoZGaxgfATxde1s5d9TT5d5c0hIKS6FPdWAxKsUCbZlfS0P9GSrXfMzdyewaGY2RIZi4hCmxgkYVqim8K5YvmX9nrZKMYNiWEmq/Z/o1iKy2cYYPZi0bVJMciH5bobodcPCeB3ZPK4FCgVNSgG2G7ZbC0qicF5lN2Ah2kXxlR8nmi76oTCXuNd9xsvscom9t8W/p/KLIEuUR6BaiCRn8L1JeHYLv5P/CDWePUKZDfTIWDnp1cun+ReNBMF4sAGfIkPPneqhn7N
 Bz2ksekW
 xgIYQ/uvlraaLd7IajGCpKwfn00W6AJyGR/PR8eI9uc2pJ8GYy77XCAs3W8EEmzGdXZX5uMjITN5PW3gokRO7wPRnfDq8TAyokMyEELT4FvZftOcmXj5/KMVC20SGFdao1/GFlwPkzm9gLjSuPhAFV2KmvSYmjgqF/XYByWWdyPRM345F/Bfly1pqhHrwRrG02sxf89wMmGCtFtR1LfW/PkoOJRqJWkIotHtq00I1pPIFVRCkqruNcrC+iwItMPSDJzG+jg3ygVwUlxd7it1s/4s9G7xJlRl++dGXNj8PVJNWw84zelHKAeW4HlhgTGNzCvmE0WzqrUjSGyrVsYyIKj4uV6L08v0OnHdmBubVSfxzeULZP2w/kq+4b80h5PrrVJL4IXPh2p8SRqlq2Kpdah9Sg8uorMiidAb7lyqmDE68EHJx/pTazQOEXavRqjEdCpGVyUBU4V1qszG6505WZ2z6mt5ac1D8YcVXBFqwiiKtj4iI6/xaIgCebqng3aTWE+5jCov8aBehcszTqY0Rc31GSx7be6rkRrWA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:51=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
> On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
> >
> > On Wed, Dec 2, 2026 at 10:55=E2=80=AFAM Chris Li <chrisl@kernel.org> wr=
ote:
> > I think we still need to go through the swapcache to synchronize
> > incoming page faults on the writeback page, otherwise we could end up
> > with 2 copies of the page, right?
>
> The incoming page fault is still using the current swap cache part. So
> two page faults are fine there.  The write back is using a different
> folio not insert into the swap cache.  However the folio being written
> back is not visible to the process so that is fine. The page fault
> data will load from the zswap entry into the swap cache.

What happens if they race?

- Zswap starts writeback, allocates a folio *not* in the swap cache
and swaps in into it. Assuming writeback won't delete the entry from
the xarray or free it as it does today.
- A page fault happens on the same page, now the page fault allocates
a new folio in the swap cache, and decompresses the compressed page
again into it.

Now we have two copies of the page in memory at the same time.
Userspace mappings point at one and zswap writeback is swapping out
another. You can't have two folios pointing at the same swap slot, at
least not without a lot of special casing, or having the writeback
folio just written out directly to the swapfile without getting the
slot first. The data can also get out of sync if the mapped folio is
written to before the writeback folio is written out.

Overall, I think it opens a large can of worms if we do not go through
the swap cache. A lot of things can break.

