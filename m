Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33095606A33B
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVZ2jmPo
Received: by kanga.kvack.org (Postfix)
	id 317CC6B0919; Thu, 10 Dec 2026 13:14:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C6CD6B091B; Thu, 10 Dec 2026 13:14:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B6616B091C; Thu, 10 Dec 2026 13:14:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id ABC276B0919
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:14:38 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 931CB407CE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:14:37 +0000 (UTC)
X-FDA: 85528873794.09.BB92681
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id B60C6100010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:14:35 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VVZ2jmPo;
	spf=pass (imf14.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796926475;
	b=lOf1LlnHh/hsnBCi5Oh0XYmTAki2M0AsjTeyaXz0IClwN3aEvoaTBPJxrn7MGutQYrqROU
	be6TUruA/9mv0N3AgpwJnCg0ce5VrdgqRkmIXuViab3MkTVVIKqx/5yO8e+7XPWQ/SqLcA
	UCtudALNn+i6lI4gbLEQFUbhnpLkEzM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796926475;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N3qHbbe34cxlObSOO+XMYu4g39gh4yxr2czXMYb19f4=;
	b=UvOoPZWSTB6/Vp55T5/fsevhKLvg8vkL82jMlTbxuHEZsjS9gbJk30eHOvQ6GpHAGt4wuE
	3s3OPVBBP/A0Lh3yqFVfpPMBKSRCZbMGApfxBQ2E3S3wKct/bIcsqqvk5+s0ufddn2036e
	+TyaCks69h/9TMt0SCzvy9yd8y1IbLU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VVZ2jmPo;
	spf=pass (imf14.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 39EAD6125F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:14:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51841F00A11
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926474;
	bh=N3qHbbe34cxlObSOO+XMYu4g39gh4yxr2czXMYb19f4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VVZ2jmPoilw+Ul0DlcG4mMqSvGNaB8mxRMKK3+3xShwa/OvGI+l4Hj1XPJ8PY9juv
	 OmquwRtg5sxtzcqzoVKedmLQXtvPGDAXFlZ0ALR0a79RTgMHBSf+7r3T89Bwmr+ARi
	 Jih4LEH94vLBgnsKXMZmOwPnratLx/feUAUVh0tn8rF5jUE4tmqkQZC4O+L4mTFCOX
	 a1CAlMy0avedh8snykaNhJ+sdbomWX2Zcl8PxT9KDetu2y3++JpDxHG9MlKAf33Nw7
	 YNPuJ8aSS9NORaAgKkswnN0A7PvgVFEuotTITTdiZrGt9LvIx1lbJ12p0PyfckwTn8
	 7izfrIItqWV1A==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d28f75d62so20321966b.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:14:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGKwR1ZDvAA9snm+Fu5v6/XDhd1eQPqNzl+8PLVoSjiaJDgx0QYWLwBDhEFNdxHds98IgJot/TmwA==@kvack.org
X-Gm-Message-State: AB4q+uE8rG4uwKTk7cZIiaP+9YqTtxaPwTdaUJaoj03/MsP03yON5fPo
	E2ebEgRhNpA0Bq7ZvO9mKLiOEO3X0jpB+9gFLefBV/KFQOaJpdV+JFo0kYNphec8jj1Y4xNdyex
	chiDiKsDxpJ9aR1VZ92mT/xeckaTIYeI=
X-Received: by 2002:a17:906:7314:b0:c55:4874:e8ea with SMTP id
 a640c23a62f3a-c55d119ba2cmr2058966b.46.1796926473856; Thu, 10 Dec 2026
 10:14:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
In-Reply-To: <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 10:14:20 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
X-Gm-Features: Aa3M54r2DuGtZQrOW6qCnBSsNMmo4IQ68oG86gtfwOut0rRygsixshsGZFOCK0w
Message-ID: <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B60C6100010
X-Rspam-User:
X-Stat-Signature: c4uenbmceq8rned7sbxrhqaqdfh7jsk9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796926475-765778
X-HE-Meta: U2FsdGVkX1/tvppc4SVRi5vk3sIsDL6UV+W8Ghct1jHhIqZD5QeLKgSpBRFRE1X8MLWblyZlFIvhy+2rRMPLc9jYYZybFzgPiRxDojbCSua4rtjB7IDi/9tEIGbe1XGqzcBPhNk10PNEA0CuaI8rEJ7bR7w2jzYPrg6kevcYxgmtN6DpLf0+tbclxvBzsK8rmBzOySjPEs80Iyjn9A7HsjlZ+QdXKN6aUTOL4ZqAMpQHnTOuUGkYMzLQgLdCGAP6KChYOC10LD8YpxHrPMjV8ZzGBC0+GoeG49N2bvJ5HzQt1WoTyTj38tOBftNP1HKK+ifrB1NmNSyBO6uHwVVL8Qr1Th2tOWctZ0MpaT877J7u76RlT6ZBanxf7v18TzGxTO5cnZSs47+vQUvAes7DpCRjwxwQ4Lp2/v2TzgllaSZYwZE71XFd9+pjQ9LTtBksHcpd622Sq6JV62rtTah3VeoJzMJLWXNVicI4eqImftZgh/yRPUduIP+79oRND8O4M3IfEPGEVDUWjqAVe043p2JE71AnkiGpX+Wem3YTKf12KedQJcQNr+SsGtObn2/f1YhzowHaVXognfEkrHaY47rK7RcnES6LeOof7rJPwkBR1J0fkisgL7LFp6OTBlaUcLD0mExE8EDSUVpisINFVH+DhMzigZLwqtbdWcI/4MY7b+i2Uz5Wo+TYYwqM2shqFHX45DPBjBFr0U9IvLDfjiS6y7uV3kJxzSg0AsrFBPaWZkQH0A4L8ttHADfax3pVBFFSL+j9yqnGalLHx5eiK+gvgeWekW4LbG9RtHM2RhF/cBUN37pjEfxLsF+ixUtD6HcZfR24IdnQVv6/7g/Z8kwzaJexv8fO4HAWlJSC3odwQU9Jis+OGiAsOFnvHmIgnJ8ATProU+X/zRq+39yJvwuoWBpEow4I42fm/gklJlXGDM/efuTJLkuuGqFI4jLVVmwaQcxCcuEYAXeFT3P
 08vdTMge
 r5fFfexYU3utFVVMHsi9licHEBnO/au0d7n49IMOWvwg3qLH/KUUtANJT4cBOc3yCrJUv0SsRaG6fj46QNG2fX85/mf6GEq79zgAxHcK59/fmhwgAkf6At3S5zDWl2q17QHXUKD7rdLKVzN8HNxBO6fBpZiqgcNsIbVAqeILu4ik4Xd8eVDdOaJtT5vqP7sQwC/iLj2Kd1g2dh4GR4Lpp6OszfcSfAw4r6snrxDdigD2a8gEAOsXBVSJNdQa0WliO7Ez8Z2WZQSYqjKHw+04f/JzNxCoFR1aDqril7txuPBjaW0cTE5csPBI8pZTRPFwgrVreOgQ4ZB3RzopVRke17/5rdoktkU3MmsonP7G+aJB1pnzbzcvcTvOHMXr+vdcIbfqk+txI3ik/MGAocFUu6an++sWLhfVHTj+qy+e5/9j4b9FbkGbN2PYoedS+3j4Fi76lADyg/2rfRZk2jYFSxBT8No6Id/bdOts00/T3fz1erz+c2njcN2Hj8s5nt0wnriWK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 811e240d71c8e..75635319314a9 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -1094,8 +1094,14 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
> >                 return -ENOENT;
> >
> >         mpol = get_task_policy(current);
> > -       folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
> > -                                        NO_INTERLEAVE_INDEX);
> > +
> > +       /*
> > +        * Avoid OOM kills, reclaim will fall back to other memcgs or using disk
> > +        * swap if possible. Otherwise, an idle cgroup at its limit can be
> > +        * randomly OOM killed from writeback.
> > +        */
>
> This comment could be a bit clearer by explicitly stating that only
> non-reclaim paths can cause an OOM, but since that's already in the
> changelog, it's fine.

Hmm I think the key point here is to avoid "remote" OOM kills. Reclaim
paths happen to avoid OOMs because of PF_MEMALLOC, but if they didn't,
I think we'd still want to use __GFP_NORETRY to avoid them here.
Otherwise, global reclaim can cause the same problem and cause an
unexpected OOM kill in an idle cgroup. Right?

>
> > +       folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __GFP_NORETRY | __GFP_NOWARN,
> > +                                        BIT(0), NULL, mpol, NO_INTERLEAVE_INDEX);
> >         put_swap_device(si);
> >
> >         /*

