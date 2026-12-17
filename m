Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF1FF606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 11:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpN/kgmm
Received: by kanga.kvack.org (Postfix)
	id 487D26B05B2; Thu, 17 Dec 2026 06:29:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 438BF6B05B3; Thu, 17 Dec 2026 06:29:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 327536B05B4; Thu, 17 Dec 2026 06:29:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 093166B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:29:16 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 96B2F402A9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:29:15 +0000 (UTC)
X-FDA: 85553253870.23.605DF84
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf28.hostedemail.com (Postfix) with ESMTP id B6573C0005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:29:13 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="XpN/kgmm";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.180 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797506953;
	b=Lvw600t8lBe0wcXGt9gKoxjxsD1ZQiCnyNXi3GMpodXJTsDXYWJgJKY80NB2Ys2DeJVxy2
	mXKz0RgumfUuFtk7c4wiGZMtxmVQWJQt7rxYlvxExGzmHqn+pYZsMUQcNGIWoubblqF2Ps
	q9+V+t0eJFKmkP8gFrAwIE2IFc00Q/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797506953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mRwUEYTwBitbZX0JDWNkzLHpACd2DzJRteADbBYNjc0=;
	b=aJJVSCB9XHaP8XHVRY1DS1YI4Dhc36OlEiwIJIC9lYTXEJk5laCQy7a/zVze8MCkXvUCiA
	sw1XxFN2h58r0OdbZ7nbkssz/NsJnQGxcPK3YhMrKOU0uTACamm6iM9JVoXaBauSpReE50
	X+mQ+RSqdvmFnKLgGRSON2L0GoXBxgQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="XpN/kgmm";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.180 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c91e29ebaso90279085a.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506953; x=1798111753; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mRwUEYTwBitbZX0JDWNkzLHpACd2DzJRteADbBYNjc0=;
        b=XpN/kgmmPr2n4q5JsWXUn3x9VZ93eFmNkJrbEuEn5vdwTUMLXzPrXzLDYvN2swdf3y
         mX2gayehfcBRuSCjk0uE40cDBxpLRbsS2VX+HIJk3kYY/CcJYRPt7dRozLVvMx4i/p5H
         39jY52LbbOYK+lF+hErkrnuNJQU/DQMT4Axc6C162Uad8MIHajo4GewBTlVdU6rwmCiZ
         wh+LPUIabpnqbK0/ksmokPc+ySuYOcDGN93TDMkYgI3wBnLMj21Bo/8FwwnxaCfftXWX
         3GuF7cAr14jqLCLn3jHmpBdYQX0UJQJt2FCjg9Jq805BwNrMdwW0H+fZrqBlbnFekwbl
         LnIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506953; x=1798111753;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRwUEYTwBitbZX0JDWNkzLHpACd2DzJRteADbBYNjc0=;
        b=d36r4/UKvIfMLajRr9YmA66WGIKSNwQhukOELkvVxpPHCFdcxjVf5Ny0sWk493cnee
         z/C9LEm+iTU0V20DG7f+/VzjyIIn0w63mgx5INKH/AjZmWI+iH7bN//iV86U96qONM86
         SMcv5MMYdFTGfCik3NVfqoti8TYECqTPovELexuj94Rm/leO5Mn8aIigOF+njOsAy7wO
         Omfacv+vB3EE0Ub8HIA9SVM+AdWDEc/VZSyH7hu7OpQlsaAA7lPDG0v3Zhn/C4aWrZGX
         tNVJcsY1imk+GK4+9yT2iNYCV2ZCMDLU6cUVZspZWuw4KF8nYDz9BEacEi6ZMfN3HY09
         uZ3w==
X-Forwarded-Encrypted: i=1; AL+hErHN8ZFSZ6rnwCYKvBa0mjPdO+/t1qFR3llWs9WgZe7SpFRU0fkAbTVyrYCHBUohBWhxsW4pzagOpQ==@kvack.org
X-Gm-Message-State: AB4q+uFlr3BJFgeFlMDo0nLOlLNFlvhHX7CQq8Twu8Q73tqjDaJDD7uf
	xknErJGWg1NA2mwcYXYwdp1GNYOFtYkf3Us0CkL2ESd5v/rmxKZfUuyp
X-Gm-Gg: AZFdTZflRzZBartOTyH68eZEavA8yLGfwHZFKfZm/rdoBVwFoyOHr5cJyzzPQQHrsaB
	k9hESLgv/kR2LeJE2IXxZzeLTfGJfJLVMFbCtsAdPk30sEkGQENIlqjIwKAZMxFkH/Am5RMrird
	WVlkKc+8apFa69O9xVkitoIxecnPj1LBm3+Ga6SIMdriFE8zWiLo7Gv8CpuzERiImsTmeymShcG
	pyf64BYG00pEdRHJ0Y+ylNrEIyIBCu6+Aj5DkAVrP2bdWjx9/P2xIw+r1RrIXyVnCVs26qR7nyt
	lyqes1Osoyrgnnq70Q4mIbzaCseOmiUems1VrwARAhygYUiodXd3nbpK57BdLPJ/4/2gvoeNMi2
	OQzRjfhtPowYvX7FCqny/35n80gG6b7CVVSZrZqKen6Njb3WbFKkygLQuWRjPYFtZxYpHqvkO+2
	N5InPurDkbOeFKGL4b/Kr/b0+7vx9o2pslGN2MM56GUGwQVJj0n8GFnrcwQ40kLCTJ5udLTjB3f
	OIsbjoX52QBKo6UGuOvrB3G1xPSLWY6+/sDz75wBqTMBMVOd9dFlpYHDBrwWVY7B1Ci/u3ui/0f
	NLrivaK6eiJ3ymAa5Vth4ZZwngEER5dVcNIq/wmWnpj8YGuhUNSRzk4GqIrrCE6gxkSyOmplDq2
	jRa2g
X-Received: by 2002:a05:620a:28cd:b0:94c:a8dc:78b9 with SMTP id af79cd13be357-94f13e1bf5dmr251998685a.74.1797506952611;
        Thu, 17 Dec 2026 03:29:12 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:2::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb8c53asm398106685a.32.2026.12.17.03.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:29:12 -0800 (PST)
Date: Thu, 17 Dec 2026 03:29:11 -0800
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
Message-ID: <20261217112253.500509-8-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <065F777D-EA6E-4583-A673-00F562584988@nvidia.com>
 <20261210163132.3155944-18-joshua.hahnjy@gmail.com>
 <DNH83K426X9I.33KS6PN9IK5VO@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNH83K426X9I.33KS6PN9IK5VO@nvidia.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B6573C0005
X-Stat-Signature: a9eayxw19smyw5uskk87zfhncm7gdeht
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797506953-392537
X-HE-Meta: U2FsdGVkX18k0v+H7FTPsfdQIpYmsUcwv0MVKbD5r904nW/DJhdFSyK2zybitQDvTDOUbXCTD07Q18pNYC1EEibuvSaScCVuokIiLwGTUUUhJV0Sg9gvN+dWDUrSwJ3Sm7hBTKwZaWeOEANyQY6QdWA66Cy3gKcBzjN8UX13sn0N7/Z6W+2em6JxJJtCX4N0MhjUx4Y73GLtW/zECHdwzezUsziyMsaDyG3ubEyAL5jygybUnGtdZ4odKQVMotnoBsQj+XEYIAnIfr07Jf8mHvAvYaKqlwuD8Wvr8YRlDQET44mqpVFDvdLSTPUq3v4OPQ0ujdBZRYdg96dwFkR/izO6pqcUoDL6Uz3t9AzmsAfXRJ8p5eue82DKhcEt9F53L/7xpBCVnFK857RIGsVgff/b+LMCOe47ezdy0o8XOydehHIHl3HoC3FAVR73fQlCOp9rGye8HCyoRQAa+WkTLhhovSyrHNM7nhZ5SQGEht2WrCKuRUDrJcdujdYLmfw95Aoc+zIEBzjnn+DRx4P1GN9WAX6LW9i13Au2Yj1xotwut/2b9rPYAynpUJtgSIa6f7yTGrzp2NidFdvhY1mWUVSr7qeml4oX52TdDTBTTovCRWEqoXQhN5kJC7IO4kdBOuINr8R6k5bWB+V7i35b+97iKJgfF+O206DjZ38sXk3wSGl74DFYttaM4NTVMIQIKwE3pKRfRrHrt7VCH9gF2T7uMD4pKmaAct6gmNyYsm/atNmKhPm94k4J8ZVg6B5ja6k32EBuafZUQnBrBpbUNAHxsnOPYjnShma6Uon4SzwsKpOI9EMietcLu94f5dMfphzAilkVg+pOPfb37pRgrdWUFfLi/s4HOEjoVDOaJyzcMWFXk62H1OaXQC/BnOYiaTb6dYbV+kuszRmAa45wtYfh8WY3sD1F117HiasMyKKHudlVlxmacLBklmpIt2Wk5UAxIEm0DWUnK00EeLr
 4cXnJ+9O
 RJyuLYNUTxfzF8ax2O7l9YkP+YYzYUFVCqL7KZBG/mhxoV6jC9mJ84Ls3NMfKVlHsMc2TnY6QRLNZCsiNuiv7tJTEIs+NOaSC38jihML5hPxJYyEEjlZOj4ATNwwfYGQFsZUi1witzOB0Z5g6ZYAuxtmlnUTgSISe/a+PQ1qFNwOPZuQNERZ/Zt3ukzO0kx45+kvBMUMIndKfu/pKwzrm3YJ9kMjNwLknrYd6nlZTFpHJ8FajeiCIOVcQKd+9n1sUSe1lEIIcpvl5vtO/4mRjTRaTich1V95I/MANEhr2e2jrBCgOJoxK4t/rZPnECWWHHVyHapxeE+GQSYQTafN1bC/sfvZDNnxAffk0VjX0bmsre0MCkNpVJjULGll936UNGfW+5qTPcgMRfbtsOG+FHjAeNF5SHMrE3g4b4Oa8h4ahufJbDIne6f055dlpMZUTc3FqiARQqCBfXMnXPWVX/81Zc8dx4Fqs20xM6LsKOKZrRUhcQDLEL5/xRNCNrzBl6yjMm5AccgycTSUqcu5Qo/S+h4lo1hV7RK9jd3RzgQiff1oDXPH+rGEQ9m38dICLX+/Cv8a5lF/JmWFH5cpUr4TWubCQ0da/H0JwlfgWJM44hAMQshsWa0t4+U95xtd+XOPyPD8bfVa308dzT+W9aiDUAlCAWJQV24VKaCOm0ho1J0BsTQQvJczfgG09noUDYZ43/J44KLaWF8FnGJjkHL66GnOJY1a+58t9roeY8I/plTKAFHpVh875DWaDEP3l1TxLQhcx2LjCLFtvivxwjp/aIw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:19:21PM -0500, Zi Yan wrote:
> On Thu Dec 10, 2026 at 11:46 AM EST, Joshua Hahn wrote:
> > On Thu, Dec 10, 2026 at 11:11:16AM -0500, Zi Yan wrote:
> >> On 8 Dec 2026, at 7:14, Joshua Hahn wrote:
> >> 
> >> > When a memcg hits a memory limit, reclaim demotes folios from toptier
> >> > nodes and only swaps out the ones it fails to demote. This is so that
> >> > limit reclaim participates in the cross-node LRU aging process.
> >> >
> >> > But demoted folios still stay charged, so it does not bring the memcg
> >> > closer to the limit. It still counts towards reclaim progress though:
> >> > - try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
> >> >   the pages are not swapped out.
> >> > - try_charge_memcg(): Demoted pages count towards progress, so retries
> >> >   are not used up.
> >> >
> >> > When toptier nodes have room, this is the undercommit case that commit
> >> > 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> >> > describes at the end. A memcg at its limit keeps demoting its own memory
> >> > to the lower tier with no bound, as long as demotion target nodes have
> >> > capacity to take the demotions. This leads to memcg-limit bound
> >> > workloads on otherwise empty machines to run mostly out of the lower
> >> > tier. If NUMA balancing tiering mode is on, the demotions constantly
> >> > churn against promotion that then brings those pages back to DRAM.
> >> >
> >> > This has been observed in Meta production workloads, where we see
> >> > pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> >> > continuously being hammered while DRAM still has 60% of its memory free.
> >> >
> >> > In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> >> > node whose free pages are above WMARK_PROMO plus a watermark step, as
> >> > long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming in
> >> > tiering mode. The extra step keeps a node that kswapd has just balanced
> >> > from immediately counting as having room.
> >> >
> >> > The tradeoff is that while the toptier node has room, cold pages that
> >> > the memcg already has on the lower tier (e.g. from proactive reclaim
> >> > or earlier pressure on the node) can stay resident while warmer toptier
> >> > pages get swapped out first.
> >> 
> >> This approach looks like a hack to me. A proper solution should make
> >> memcg memory tiering aware and use a proper policy, e.g., counting
> >> lower tier memory usage as N% of the actual memory size. With that,
> >> demoting actually reducing the memory usage below the memory limit.
> >
> > Hi Zi, thanks for your feedback!
> >
> > Hmm, are you suggesting that we have a weighted charging system where
> > a gigabyte of real memory footprint usage in a lower tier is only
> > charged a fraction of the memory footprint?
> 
> Yes.

Hi Zi! Sorry for the late reply. I sat down and tried to think of a good
solution but I could not, so I will just try to address your questions
here the best I can.

I am on board with making improvements to the cross-NUMA LRU aging
pipeline. I think I would also like to hear the opinion of memcg and
reclaim maintainers on whether it makes sesne to have a weighted memory
footprint charging system. 

> > This to me seems like a pretty big change to a lot of things, most
> > importantly interpretability for users in terms of their workload's
> > total memory footprint, among other things.
> 
> I know, but with LLMs, a prototype is much easier than before. Based on
> your patch, it is obvious that current memcg infrastructure can no
> longer accommodate the memory tiering needs. Instead of adding a proper
> support, it just tries to fix an incapable system.
> 
> >
> >> Otherwise, someone in the future will come up with a patch trying to
> >> work around this tradeoff and the code is going to be a mess.
> >
> > Obviously I am biased ; -) but I think the tradeoff here is bounded,
> > since cold pages that are already in CXL get the same reclaim pressure
> > as before (see my reply to Ying [2]) and what this patch does instead is
> > just stops adding to them.
> 
> Like you said above, pages in a lower tier can be colder than the
> swapped out pages. Are you sure you will not come back in several months
> and present another patch that tries to squeeze more performance due to
> this suboptimal choice? Why is WMARK_PROMO plus a step a good threshold?
> Do you have before and after performance numbers to back it up?

The real threshold is WMARK_PROMO and I used it because this is where
kswapd stops reclaiming in tiering mode, so it is already where the
kernel would consider the node as not being under pressure. I think we
can make the "step" a bit more interpretable, it's to prevent hysteresis
so that a node that kswapd just balanced doesn't count as having room
right away.

> Why not take a step back and think about a proper solution? The partial
> charging idea might be a big change, how about adding a mechanism to
> trigger swapping out pages from a lower tier when the memory limit is
> reached?

I have done several iterations of this (reclaiming from lower tiers
before moving to higher tiers) and it has always led to performance
regressions :/ I think there should be a better way to do this, though.
I think I'll have to think about this a bit more before I can have a
good answer on what the right thing to do is.

> I am not trying to block this, but since we have too many "I am special"
> code in the kernel and that makes the code not maintainable, I just want
> to reduce some of the new ones.

That's fair. I think though, that in this case this was something that
was explicitly called out in the patch that enabled demotions in limit
reclaim ( see 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg
reclaim"") ) where there may need to be a way for the kernel to bypass
this aging when it hurts the system instead.

I'll stew on this some more. 

Thanks for your time, Zi! Have a great day : -)
Joshua

