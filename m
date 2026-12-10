Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE247606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXuJp4Nv
Received: by kanga.kvack.org (Postfix)
	id C8A686B08C7; Thu, 10 Dec 2026 11:46:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3BD76B08C9; Thu, 10 Dec 2026 11:46:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B519F6B08CA; Thu, 10 Dec 2026 11:46:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 85ECA6B08C7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:46:37 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EE834A0809
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:46:36 +0000 (UTC)
X-FDA: 85528651992.25.77590D8
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	by imf24.hostedemail.com (Postfix) with ESMTP id 0E70018001A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:46:34 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xXuJp4Nv;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.42 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796921195;
	b=XiTGA3o/2S0+zDyFuijgobdTNPfiL6F72/cTon/pL1mCMpMHnk3r7MZHFrWwvpruueKPPP
	f+ExNFCkTIiOPhNzW6wS4dDv5qcA3qg+FVbYCxQ7rmfAlBzXbPGJIvnBj+wMq9BKiTwU5Y
	67sfON8iVJcn4R6z1+xc6zMk0NkpB2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796921195;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GInzpIRRZbIrVCueEGKje5zFWWBKg79xeXiekIhOcFw=;
	b=TJm+2s8fzd4wx1FJkmwMx7PlHiLclrrGqB+rcrKL14lRZMDVfJ9S1Gk1k7s2sr9RUj0Bjg
	Rfdo3eLUCww/vmr4eXibZTee9vGa6gJg28nHjazdcX/yXwAmbqi6/2ErN9k1p5qhzgmgHj
	vU0LRyakwwAzI3D+H3R02e9Mi7c/I0M=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xXuJp4Nv;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.42 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71b0d330acfso7654eaf.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921194; x=1797525994; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GInzpIRRZbIrVCueEGKje5zFWWBKg79xeXiekIhOcFw=;
        b=xXuJp4NvX/Z7WzDnexTYU3kFYYckyZAu9DGzzhx1GJrkhbTSKIvcmy+++eBiX91yfh
         m1Qsiba45EMVZkC8dGNWGp/SAWIt1x0vC5uCxuciKuPTgRCaDAn7DdtI0XOjewHTpt9k
         QGdM2EkpUyw2AiUNLD/5whyaWy30X79raqkldiDyDlBppMlQ+EWIUloqsMh9RHYUo5dz
         NPGGk/9VKbdyJU+JeqmJw1mGPFLH1eA3FMdT/nRivq0QBnc2RcdDClhhbZQHrDknavRq
         eYS7KbWkS/m9qcx3Z82r9KXgkRRkDmzoEmqMElrK4zWbRjRUwf4dSMbXZcf8yUBzQMbe
         i/5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921194; x=1797525994;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GInzpIRRZbIrVCueEGKje5zFWWBKg79xeXiekIhOcFw=;
        b=wbiE8rwGaVxf9uI7ss+/FSGhi5K8SJvfSp6qFv6CMIhKPQnwI8QrYi8aMgQbWVFEsQ
         /oTb7PFybFfeaoxPC8tvl2XgkOZYhuDNCtgyJG9OcM1yZnTslTYIdqFJF/M5zGqzDyCE
         VI1iubEoRwqS4rK5BIueG5H5OKc5CL7IVxLwchr5kAKrsT/twra6C1tc9XS9Gctu90Yt
         maY2QffCOyOWQnLT4UXH73BU2pj4h96ZJcDx80Fpofe0P/dcyD569/JnilBS6wxe4vYd
         wKw9w7T4yXG8GTABMsd+HSQAXChzV74G2Joc2Bcs3RuRZUf8qu6X4Wyo9I4e5M4IrBtI
         DkTg==
X-Forwarded-Encrypted: i=1; AL+hErF1PBPpbtIXWyXP8BsyJmf6sYFbcCWkbbYg1A85PH+1fs+PJ3xyYscIHp4kh96TOGVE0Y3IE3nrkA==@kvack.org
X-Gm-Message-State: APuU4Z/3Zkfh19cfVjlUfBMbnX6TMXLGsScLAd+F6HLWdPfMjwsTa9Jf
	N/Uin5m41Rax9nqAczLThHO2fQWgcFgno4KPkcR5wfB+8W6/3TkHJinJ
X-Gm-Gg: AZFdTZeNCZJ3qoGBzAXdczfDre+WtjlVOouQUJovx4SE3umngPOSWhb5bmNmoyUUhCT
	W1HZcJHZzlZsPtvTvDJ9+yow62j/Lmc/qK8P4Kcg51HYazHpT+MdFDdhis7v0WnrdlAXrn9pc1G
	r1NxM4IKwgiWf89MhuBU93PQMwHEX4SnkReVROHUnwbSjeNMuLLgmgmNv95oycFOhxDXz8UfuEk
	NSZBQM0d9H8kqoILzllZsy1ceLZr/S7zyucKLOCAYXsyBnf28gpAB+LrHJ0/NVNMp1xm2QWZkoS
	puNQ5lEHwLfyIsU5LMyTADMUd+J/z3mQyM1TJ0As4oOdji+9wYoaQU0GVvNJqiegjmA3vDe0tum
	z7hdSAju2/dWS88uTh1oJ8n7Y8HJRGE7IHZ15zQ+4fZtkCi2D42gdhtzEgI5Qu7hPqxOJBPO0QT
	X43KoxcLJGEn66sagRUTuX5bwjbzVobla5BgCVf07NTh0t2H52bRmoCImWu0I6EDEkZHo5Q/k+n
	Ksatk2Zfdls7QqQvi8SP68GFf/fpr+AHXsoZC9843nxn0hpzzWEEfPIS3aQ3PRZimrEin5IAmzR
	3Sk0GnjZ6aYPYA41s+uuFj7ONuBDLDHjkEp906pbdrkrKjm4yOoXFe66
X-Received: by 2002:a05:6820:3510:10b0:6cd:3fdc:2668 with SMTP id 006d021491bc7-71c37cbc3e7mr1522989eaf.41.1796921194011;
        Thu, 10 Dec 2026 08:46:34 -0800 (PST)
Received: from localhost ([2a03:2880:10ff::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4b0a311asm46774eaf.9.2026.12.10.08.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:46:33 -0800 (PST)
Date: Thu, 10 Dec 2026 08:46:33 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Zi Yan <ziy@nvidia.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Rakie Kim <rakie.kim@sk.com>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261210163132.3155944-18-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <065F777D-EA6E-4583-A673-00F562584988@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <065F777D-EA6E-4583-A673-00F562584988@nvidia.com>
X-Stat-Signature: i86kocgmiaie4jnki4dzkdsb9ifm6k8d
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0E70018001A
X-Rspamd-Server: rspam07
X-HE-Tag: 1796921194-122355
X-HE-Meta: U2FsdGVkX1/F7IhovfMsHVzgqxnVP6eP7S8TaYuske6s6a8m58uCJ+Y9KYiGlrbhUjPimlbHbsTGd+JfMUJ7fjRWllAT5jhDXOboMUtbK2zw+kPCkvqHLvx46KzgEmQIy4eUA0ChpZeCPClSPluDnGM4y6AD7/uec1YQmE+rTHNXS5DhcDeG1rBxky19NtvK7SDNQmh0T3O5m8Aa+kTAkiqvfFE/3OGTd3c8fqaJtiCkqvzBJNCf1lE7bdNV3nTYkiAG01teM03padDn7VuYfcgHqpekL5ETVV9Tm3dZJV5d2UHAiId3ivvCL083qycra7dDhST6YXgxv5QePxp9vN29GBtR42VWnAR8K1KOVFtOZ1RJ3uo5V5HL06xLywEKF88oGcJ6kRvTj522pjMgSHhoXBNt7iIIQn9LzALmCR7K1TLPuat+xGWtq4TAOrADj5sQUJp3aSdoyoSaPpSOFs3ChQiss6jYQDaa9y5YtnKuV9wzas7kEkXWvFRNvu0ujFkqZubu226KRAkNymHiIsk3qGhGxdO0OHdVtON3W9WowsCY1yPbhX7a4J2dBwCmew1TkHo+e2TfawDNbiJe+/iyIfcp1HN3lcfZ7aEalVlGlSu5wAlHVfo9r3zTv0hW4A2+WqCzjFFUPq5g1X9NkHzJ/oCmzW6z62qXNAs8hwcCxDXEMXHejKjyiPmkB1cusQNZzEKuxYnx1f2IaPBQJNgszf3ZBIfxNNbQd3qp0leqWgmXdph0F2Chx6u85oRfKh/BbkgPKQRrGKQbpALf0u96dUJavpbamGHFh30/T3kxYChZVExEfTKiZWF6pCS74uPHsLKKIw2lRerz6yvmxwg2oSi7JpqnmwI7sgeViljPRxzLTHzjF1XimOAaNxhsWo7jsGLFfQ3uLtccynHwHqE4YoH9shg1P5wikkig6ffO72U+qpvJcTyjTVzXK2nwvD8GHqo1aLNvQa8xvVI
 nJ9CpKRQ
 K01HkhjDiHys0LLYEgyHKkUerwc6SFhMSaxymWdyCwVq0Lwl2hj5SbnOHBIr9iFmfed4HUnvofM8MJCqfhjANS0bdjgxLMzcARolUr4j4pG/C3BO4Q48TqWYd7rwFqCkORt1JtLfj6aZFWvG0jbwawwv/RoeRbK8MdFdFbIte7/1B6vYBp2ev7Pvhenv6Q3RzUgk+BDycZoqCp8BjLtxfFunaeWyhWwjaDQIEqqYT6EjWFPOg669Hvk+m6HgwovCJXFIDLibNdPTqmAVVJt4pkOyVqzNuIyNFdKOTQo7JTpDALAFkN4DXSgqc4r3aFaOpqXU5Tygl2VDipBoJZ1GxYw2rPtbFC8cdTMnW+DowivKGzSYZj2tIz/G7meUDPZaUaR1zmrf+SJZs+GhZfXZbp6dRuz83WvfE9Y/hReVA3o7Dxg2BiN2dW7bPQ79Ub1bql7bGL7yCiEn3WPjnBV2EBSnMn8oFMuWvOk9/dOAUUelnKX2CoB0z6LXUKCAdTiGL/JuvZd9wlm0xz/aBgrjMIA8E2IoozB2kAV8bjEqr4KMi+K0NPis54moYJbF/Hq8dGN7aT0IZNwQyefr7KlP+XzwmQ9FdQ+nYGZoqKqwvKNc9Lbn9tCvLfP4Ww+l6xyuoPaXyPUNmMXg7e6mBu/8CaXFRBM7C6dOtqqGcFDoWZIHF0MAK3hnt/ApXh9krshtZMM6Beand6T381OVIwfG3TD0uwhATw2N+cWvnUPH++S4xeKRaWA8aO8u1w4W+srLZ8P6N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:11:16AM -0500, Zi Yan wrote:
> On 8 Dec 2026, at 7:14, Joshua Hahn wrote:
> 
> > When a memcg hits a memory limit, reclaim demotes folios from toptier
> > nodes and only swaps out the ones it fails to demote. This is so that
> > limit reclaim participates in the cross-node LRU aging process.
> >
> > But demoted folios still stay charged, so it does not bring the memcg
> > closer to the limit. It still counts towards reclaim progress though:
> > - try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
> >   the pages are not swapped out.
> > - try_charge_memcg(): Demoted pages count towards progress, so retries
> >   are not used up.
> >
> > When toptier nodes have room, this is the undercommit case that commit
> > 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> > describes at the end. A memcg at its limit keeps demoting its own memory
> > to the lower tier with no bound, as long as demotion target nodes have
> > capacity to take the demotions. This leads to memcg-limit bound
> > workloads on otherwise empty machines to run mostly out of the lower
> > tier. If NUMA balancing tiering mode is on, the demotions constantly
> > churn against promotion that then brings those pages back to DRAM.
> >
> > This has been observed in Meta production workloads, where we see
> > pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> > continuously being hammered while DRAM still has 60% of its memory free.
> >
> > In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> > node whose free pages are above WMARK_PROMO plus a watermark step, as
> > long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming in
> > tiering mode. The extra step keeps a node that kswapd has just balanced
> > from immediately counting as having room.
> >
> > The tradeoff is that while the toptier node has room, cold pages that
> > the memcg already has on the lower tier (e.g. from proactive reclaim
> > or earlier pressure on the node) can stay resident while warmer toptier
> > pages get swapped out first.
> 
> This approach looks like a hack to me. A proper solution should make
> memcg memory tiering aware and use a proper policy, e.g., counting
> lower tier memory usage as N% of the actual memory size. With that,
> demoting actually reducing the memory usage below the memory limit.

Hi Zi, thanks for your feedback!

Hmm, are you suggesting that we have a weighted charging system where
a gigabyte of real memory footprint usage in a lower tier is only
charged a fraction of the memory footprint?

This to me seems like a pretty big change to a lot of things, most
importantly interpretability for users in terms of their workload's
total memory footprint, among other things.

> Otherwise, someone in the future will come up with a patch trying to
> work around this tradeoff and the code is going to be a mess.

Obviously I am biased ; -) but I think the tradeoff here is bounded,
since cold pages that are already in CXL get the same reclaim pressure
as before (see my reply to Ying [2]) and what this patch does instead is
just stops adding to them.

What do you think? Thanks again for your review, I hope you have a great
day Zi!
Joshua

[1] https://lore.kernel.org/all/20260807202059.2620949-1-joshua.hahnjy@gmail.com/
[2] https://lore.kernel.org/all/20261210133942.3155944-14-joshua.hahnjy@gmail.com/

