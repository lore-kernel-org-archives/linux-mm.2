Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B876606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 11:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Afmyb2iC
Received: by kanga.kvack.org (Postfix)
	id EAEEB6B05B1; Thu, 17 Dec 2026 06:38:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E60156B05B3; Thu, 17 Dec 2026 06:38:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4EAB6B05B4; Thu, 17 Dec 2026 06:38:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9DF436B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:38:29 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0A9BFA02A2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:38:29 +0000 (UTC)
X-FDA: 85553277138.13.FD37666
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf20.hostedemail.com (Postfix) with ESMTP id 2E20C1C0013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:38:27 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Afmyb2iC;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.170 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797507507;
	b=2DN03t2FrvY03QYTu5HHXUst2qKJ+08PDN0Uw8hc11ZkNI0phyd3BzE3d9243Wud79dulQ
	gugT8mq0oWpqcsLRZJ2ili6ydsLc554I52w8HiIh/584Aj3OwLshdrsMzA/auKAABvl7OX
	HxFHAj+uOvUIhwobPtzl9N0MEBJkWRE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797507507;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dmBVeRagu5qFsu+EZHFhhQED5V0uUp/afBUu+vXkt0Y=;
	b=XM1sQrk09Y6GwoQrhZ4mPF0n8ZHsi/QYKRLLqTLRQzGmYs+dAH790IUyMMTQ4aOZVRxaAD
	6OcaZA4X1bovs0Di/4tSGh++rb/q2fM0IZ+H9CF7EEbfznCTipl5rHijdJjwrf2giII1QL
	IQUmLDl5/QSUAnWKw2JgXd5Rq7syR9I=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Afmyb2iC;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.170 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55e717f7c9fso7784951cf.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507506; x=1798112306; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dmBVeRagu5qFsu+EZHFhhQED5V0uUp/afBUu+vXkt0Y=;
        b=Afmyb2iCozFjUJmnDNevIBHo0EyRd5Zd3rFBf/l0ZyExmRFx1AR67vRNDCXzCK5CWS
         +3nZz4ni+zcL+Ml8VVP4hS9Ab1AIfrSJ8Ok2QMh/MId0JTWogHcP6ECx4oZQduj7CMnU
         UuHqSypS7wbte2jK9olozOk8dJPq/F7iXvFMiAi5QcyR3H67uOZp+voqLMNJiZh+qOic
         s409uW9msU/T8z4jeBOps4gIpdK6317s9Z21/YTMu1FrsCz5PYJQA9A3QGTHyQ4cjjDy
         HS7xB/9nDQcRntcDK3QawaOykXfFTHo2logLlFnMXodomglkR6/raimGBpLGiM81LAwN
         VNfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507506; x=1798112306;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dmBVeRagu5qFsu+EZHFhhQED5V0uUp/afBUu+vXkt0Y=;
        b=E+CNy3UwK71b4Cxi6Tl5rjG9Qn/3aDMkuwL9zQpkluppq6FZAbD5ztW4Muw8aQnA77
         uvslAqT1tLjgNkqD4A8MJ+7rJ15kbH033o3DdXQ7hbS7bnK0lP5xUAGRDN1BPGgvOjhE
         dRaxQXwR9DNALCskPle0VzIm7Ct6u5yhSO+geXcYW+DUZOPqVWo+JoywQqSuO2wVpdWv
         tnpjCDqMv2reC5u3Yq8GeZbv6zIP1D8a8OZww4pS0RLzTf2PhFcr0jFG/WvHoB/LfR85
         iQAcOEr3nntZn/ayAfvEf1VeuhlTQxd3IC3OzG4mrqpjdmVcZLvXMv66YnWTTUlF8vPN
         cnSg==
X-Forwarded-Encrypted: i=1; AL+hErHsjl7OaGsXRHKkZabAeUHQYnLMPPjUvLK3+1UjCKLgllWxh1XptanfvqobfnSyd06Oe9Un9HPjiQ==@kvack.org
X-Gm-Message-State: AB4q+uFXeQWAFKtVDd1DDvCearLEGsCcWQr5XcOiQ6JT4PXAnJm/9dBB
	+E5kQ/B5jrTVZTLIieIRPTMsoHJsP4Moo7EpAbq9wYWR98swvXIQuIcg
X-Gm-Gg: AZFdTZd1Po/g81PVl+axIHoSlBKJZUzBZxDSWlJYyAiLjba04sRpaVVrvvIqGO08ib/
	B8+PuHhBlUVoMqsva49tv6WfUxltp3iV0DkjqtYcyD9Nx05BM5wGM8BCIbiiLFt9ELVVVY0gqwv
	MI3kg4cf/WvQGpLsDXO8MISipJrMMqgwfRVDpTlbjJ3/7v9Qdk3t5EiNh0uDXuZStSczArAq+2l
	Q+D96V5S9McllpBglPZw4JSDNaazyFx75+YV70AxUmx6gMoTN+dChC4vgkU6nClmuqyC1Pm7vN7
	MHEYbxqkV+qmi5kYp+BeVucVGA8wLkDSkFVJzzbOVf9bTJANG4VTcd8bRQ/u2p3k8xvfIjAjkTZ
	TSEtwXRp9y97W1zrObMLIPC4ncBWhrtA8ibaMGPXj+ZAzwCe2HWHI4xo6LLP3HO+X49WeMo05AI
	5jE35AfVZHqdbh6McM30rc2puyydPM+bRjEQbpoblAIhL1ke6H6HWl14TJguT0lv4d7BT+FKleO
	R3d7DOlXdvMh9RXOcLyRTRmF7iW2cn+BUArw4C2gZd96BCvURzB8gcTDNy8QzkkJKBo+3iOMVLv
	U3BtBG2z4UdXsLAjsJC7yfZvFEQaqWR+KUizACcj+CGHwBz4M0PdF9NfvduV4CnuUxCPz3JKjj3
	fsvYLMQ==
X-Received: by 2002:ac8:6e88:0:b0:55d:6cfa:3e78 with SMTP id d75a77b69052e-56050abba83mr15509921cf.34.1797507506123;
        Thu, 17 Dec 2026 03:38:26 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243d9de52asm31766916d6.36.2026.12.17.03.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:38:25 -0800 (PST)
Date: Thu, 17 Dec 2026 03:38:24 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261217113031.500509-9-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <axrhndQ0Jy7qB0qj@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axrhndQ0Jy7qB0qj@linux.dev>
X-Rspam-User:
X-Rspamd-Queue-Id: 2E20C1C0013
X-Rspamd-Server: rspam03
X-Stat-Signature: g5ck5daodb13j3kx89tcmoq6xxbqm7p4
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797507507-929636
X-HE-Meta: U2FsdGVkX1/zHVKb3XBFZbkDn04MtOwirDoaF3r52bsH+oo6OPjKOhw5ZHR6gqjncR6uWFnVLFtL5jhcCwolT1gU3Xd/sBdxo3zYCEfoslRtq+nNRhMI0JzKsL+hsrkdjTBLNtzuqOdmOrCpKTEcG/f35OuBlGRD6diqir+KwTOfmOAVodryc1N30d7CwXETyCylze7tb3dkn5ig9v+v9FKBbqgqUdkEV1MF73DCwu++xfotRvWpsvyNI/zODI9IpnUOU+QIn9jLVEtmVaFBn67wKQQeWzFfRDpnciKiz7uynNT9fzN6h1FAl8QF4s0JDQjIG709jwhGlc1Cw5Ml87ooXFgaL6RUi9gDaSNMQ833FNEbPTkZQqHQ5Rb1brCKAimOkTjPJHVFqulamIk3h+G+Ze4KUhFga55dCSIpTVLMxmll+ZD4Xj3CeW+ge7monaKzy6PtWSlZJcYLx1IbvjvUjWyWoOmo4jr//WacwDbppnIRcfzWiukDr2NNluYpniLQ9+LPKfLkoU+eD/E4POQ92rNMAbKTLXcasKHh64UMlyFQmqeeYMccmyOi6two/d+aSPSod4kLP7/20r911KCyhigiJ4Fg3zedcCHshnY+mubeTVuOgfMIruLnhLT/dWpSDkxSfl4kP0O70qqaVFMfGFVkRQvMx86urrMupAPRVed8QfLEarioRv5M09m3yQx/VNMC2CTlc/uLfPtY6hlN3kFEmJTtqzSlEr6pgdwk09bqg3jdi5sHuVWfQRRKYsMuHX26gYNCBmP3Yt07pLyJNIujGErSXUL1amoWNQImnXG1eqS1YbA/olIBEY3ashO4olM65hCAhOeq/fx6DSAHkEMV/wJXHJ2Aki9elpA8wbMlzdrPLz6FSvaJ0Wx3ZpaFGChD8P8RaV7QAdG7EBDhAxOBNILjA762mfA2Ekt+JeUItF6QzkQHPkQR8HbieX2GtDZT4Mhk7EaVCY6
 XaMUAMzT
 bz6vK+4C5sUZUA2iiRdtM9v9xCgBSpkUqBawnH0d0v/DfW8+t+/Qb2N2kBQCZp1MyNSVbgpJyjypg+JDO1SCCHK6riC90sSoZaZOUwypl37diZ/vdg6d3yrz14KRFBk8ookv58MLzCgw61eIdHbzvw8b5YWNvrlygXlnR772PoGEf0lJxGWtfbnIC8QDMUWZ+sDWI/TkhGHrimFttVjmIaEPXSXkF7z3gv146Yj5qwidIayvhnAY5uJ/y9BtiaQoHLbsbV357QEIZjJFn0i1hzXJvOahMo084bHUF4T6TN6qncOUuNjfLHQUCNdN8POe7Rv9jNe6AJKaEOj+aymVXlAKY/rAWo9ZhRPvUKSsL2jQeL2xwduyVwHpmjZi8cpetMuDyN7rcAVQL5YKlft0XrZe1mPaCBBqcs3eqbvrMV/6uTEL66wzRtQIjaDpWV4nOQt8k8HFuT1ZqDcHw9+zlhrpPC9rcNTHPzh11tWeif8d7i1l7mFWSb9WBaHtWZrk1bkvd17gc4rdDblBE0WHAdtSc8qegtw4vLgBFCxm5Zhm12j6IJqhNWwk83NuLXmsUCnoX0ewUAtE/zs9KMKUEHtBO+/QEvazBEYG5I2AKK8sjDQkRKOTLC3/bmFIyPY1LmaZcHvun9AJ6Qf1WWV1nunYgkm6a6ZNHLgd7TasQQDkFzs95D1nPIrDhy4/8oMeFaHvV2whbMaWh40oip6K9Ph+5N5oESFr1lwTDs/uqN044MAXyAdeFkXsW/Fl8EJ7q81G4nLmhro1Yeoc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 09:37:40AM -0800, Shakeel Butt wrote:
> On Tue, Dec 08, 2026 at 04:14:45AM -0800, Joshua Hahn wrote:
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
> > 
> > This still leaves 3 participants in the cross-node aging process:
> > proactive reclaim, kswapd / global direct reclaim, and memcgs that
> > cannot swap out.
> > 
> > Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> 

Thanks for your response, Shakeel!

> Hi Joshua,
> 
> I think this patch is just papering over the corner cases of the
> existing reclaim code, which is itself very confused about aging now
> that we have tiering and demotion.
> 
> Before tiering, each NUMA node aged its memory independently (whether
> that makes sense or not is a separate discussion). Once we define NUMA
> nodes as tiers, aging spans nodes/tiers, and demotion is part of the
> aging process, similar to deactivation from the active to the inactive
> list. Johannes made the same point in 3f1509c57b1b. In that world,
> avoiding demotion messes up the aging, and the tradeoff paragraph above
> is exactly that. That said, activation and deactivation within a node
> are much cheaper than promotion and demotion across nodes.

I think that is at the core of this issue that I'm seeing.

The LRU is a heuristic, and the active / inactive split makes sense
since it's a cheap way to manage the heuristic. But when it comes time
to move the hot / coldness across the tiers, there are two problems:
- Demotion is more expensive than just moving folios from one list to
  another, and
- It requires an additional cycle to demote + swap out.

I don't think we can realistically make migrating pages cheaper, which
is why this patch tries to address the second part of the equation.

> However the reclaim code is still structured around aging within a
> node, and demotion is patched on top of it as a hack. For example,
> get_scan_count() computes the scan targets of a node only from that
> node's LRUs, and shrink_folio_list() treats demotion as one more way
> to evict a folio and counts it as reclaimed. That is why demotion
> counts as progress for a memcg at its limit even though nothing gets
> uncharged. This patch adds one more hack on top, which decides who
> takes part in the cross-node aging and who does not.
> 
> We need to take a step back and restructure the reclaim code so that
> demotion is part of the aging process from the start, for example in
> how we compute the scan count. I think aging needs to be done across
> tiers/nodes, not within each node. I don't know yet what that will
> look like concretely, but I think we should invest in that instead of
> adding more hacks to reclaim.

I think changing the scan count is reasonable, although I don't think it
addresses the core issue which is that aging is no longer a cheap
operation since it requires many more steps when it involves
cross-tiers. Part of me wonders if each tier should be more aggressive
with tiering within the tier, and be more conservative when it comes to
moving pages in and out of each tier. That way we keep the cheap
active / inactive management but become conservative about doing
additional work to manage cross-tier migrations.

Just spitballing some ideas here for better long-term management.
I think maybe this could be something that could be worth discussing
in the upcoming LSFMM.

With that said, I wonder if there's anything short-term that we can do
to mitigate the scenario that we're seeing here, or the special case
that was outlined in 3f1509c57b1b ("Revert "mm/vmscan: never demote for
memcg reclaim""), which is an underutilized system.

Thanks again for your thoughts Shakeel! Looking forward to your reply.
Have a great day!!
Joshua

