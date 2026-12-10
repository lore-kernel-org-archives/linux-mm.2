Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E99F0606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJ8rAycQ
Received: by kanga.kvack.org (Postfix)
	id 0323D6B095C; Thu, 10 Dec 2026 15:33:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 009A96B095D; Thu, 10 Dec 2026 15:33:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E39F66B095E; Thu, 10 Dec 2026 15:33:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BADF06B095C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:33:30 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5762B1A07BD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:33:25 +0000 (UTC)
X-FDA: 85529223570.22.EE4ABFF
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	by imf11.hostedemail.com (Postfix) with ESMTP id 753AB4000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:33:23 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nJ8rAycQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796934803;
	b=JB2uf6KLEEMPPRPYmqseYz8wu/5zY8wM84WS1GwfHUFQinE5dB0/So5uitTDF21qiKKa+l
	2F/mcBl4IarjqCJlUnXzDlcTRrQ9xtirmogj6MUN0eoVsnlIQ5pqq8UHmJNAVA7bHJc4li
	CSJiwfVCEKvQIusmC6F+obD++4Ix2vo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796934803;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
	b=JP2lgyfChfrG/xY8yh3zmxRKrd2YIaPntyQbs62UUp9fV6mzT6XBUeMXAskBEXnpxCf54P
	fou/H9/pTy6bkNoE1RU+zu//A6TLHV3fuF5OhMmLYpuk6nJ+ySZEYzCr9guFsfUYYJix7C
	VLCPm4rnb5jL8aPMdlRNNeaBU0Yh/9U=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nJ8rAycQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so75736a91.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934802; x=1797539602; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
        b=nJ8rAycQDGl1mRqi0AvnW1dZdx/q/i9M9QqjYc5+FiQbEZWJhySTJxwkA+LW5L0myG
         wPh9KNYREvGVoBAlHPkcB42h/YIHFoZ4fH4r7ztCQF01df8E43aQij0DrG3SpinRqYOc
         wowOVpGUkHuu2Uwv+cfgLS+K8q9tDpUWr9JWb6FOMteUqSPCKM6jYzgvLmy9kya3lOaK
         Rf4UdJsyUAQltQpQ6mDlVl0YlzDCcq130BATJtYinr8OfSxFpm1nxexEhZVNjwG6m1bT
         be5fpzwn3wTxC5VZuOIkFboIMr8p7rKD8tRLtmxJqWzo0TdBIcm0dG4n7o6PxLiao2Qe
         YcfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934802; x=1797539602;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
        b=OLjuja5yZfKMGsKJP4TkrQ+Q216PpFb4qZkXvGm3DCJlrp7ifgSJJPkIJlbIqwPx6Z
         TeT2ey4aNdBd4El68XDOif8Tq26qUGwieyzunprPDg1Ly6OM6CqYNa8Nv2xRye9leYZ8
         hWiKx7osEdm6kXATxq76l2BcdE2ztsyLaEha9ZjfHkTvjL/uEImvIdAVDcOLEkVZmg30
         XQ7U1vkp3jL2r863C0C/Lm87cjogfodGC/YWjo5wsu/EVD9VT4eWVDnniggVuEujX5cu
         2qH3BQhRhAqVb6fDtzCGJw1HN16TiPHiu4zPOm+qlxlwWhNsluM0yW49EYTLmPuALVRf
         lILg==
X-Forwarded-Encrypted: i=1; AL+hErGcOH4yrGtfyn2zqOdz89NNxWPiXUSlS86BxDGawoFMO4cf/eXCVqxH7luIQ9OyMye1ni8bp81iPw==@kvack.org
X-Gm-Message-State: AB4q+uHN54R3U1GPzBzRaSLEqPXbXbjDmynTL1uETp+si3XE3iL5lkR2
	k38lHn1tp1FS/sjQuZsGx64+kP7nqjY7j/1OqAMF1OhMN8WN8RwBxrlI
X-Gm-Gg: AZFdTZcZLKuQWlekk54GMRKskipVpMxsFl27Kx+p+dTE9HpMwLq501ruZQSSPVcisiM
	9cQp67+Yp17nJ1IGXJ1z4ig3L8GxleTOOVdZkRo+BZpDENTIsuTnuPLF0QK7lcLsSU+k4BzTEgo
	K1nVYaTwVpmZA3YfomDmg5+vUxmNgG40F4W1UZf2q8CtiyQH0bNdmjSZCFUj5pzma5QL7HSQLqE
	UN1bRRbSgM9/abZUX8Z7Out3WPmbYrmVxT5Jig6jChdl3AGFFj4RC2CXTr5Zb6db8IfPsxyiDLM
	28Z1EOe4Y3zL4rpEnQ2FmlScMt0GyIfBfZnFrDSKzjjcvi1F2u0RpEBbhZ7oLe0mvN7+8N1q1kX
	9WPiKWKvkmfJRLoiUiEIfpI/QqJxDoZ+Zr0DbUBDmDDCgK5XsUKOe7PywsWksaFwniQsSQ+CSsd
	+336w/LVI7rTeZ9KzZXQgR2GcJAnmJJczI5SVGkBvDu5MsNuOI4le4jIvMzgEGk9rIH7q/NGBtC
	pPhon4191mJZau9Nj/ldqKDXQFKLrAS8CuVKHXZKgv7p/GZzwfwdkFs5CclLKBbSbCO4LE6zX28
	8W0YyW49cLgwKYzwkNJtrdM4X9mPrSwkVwFFdA45ZiSGcAqc5W9quboqVp5nFHAtOU4LuamNQAq
	mUd36E/e4faroDyo8MRnEABqoXYp8g+AVr03f8SAJIwV7D/mMceku9ZqUVpmwaGwl
X-Received: by 2002:a17:90b:390e:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b8ba6daadbmr212437a91.21.1796934802141;
        Thu, 10 Dec 2026 12:33:22 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f293ad99sm115453b3a.53.2026.12.10.12.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:33:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio
 accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 07:30:18 +1100
Message-Id: <179693461861.2.10788659130882113571.b4-reply@b4>
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
 <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
 <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
X-Mailer: b4 0.16.0
X-Stat-Signature: gynjwrnc18rns64w139hf86qtym4tqb3
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 753AB4000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1796934803-411397
X-HE-Meta: U2FsdGVkX191eI7Ms0sqqNLhe2xy1zjbo9Eq5nWOgeueowB8YPktH4Zx8zUFO9z5W9FfCd6e+Onr+RhiCmSsS3qlqRIGclZZAwBtdo2Vr2Rmjze2WNuoR8vdYgmRa1OXua9tgLUpI/aQTEqeASdHIDD5cjHYQEXh7umqVfm2jhjFxcgTF/4rjZOYMJnojB6zBs2/sz5xM/R+ZOFcJ7w20+dYPepNLlkOx3vg+IhL45agvY3aIu6k7gUYVWUbjSKpPlTLC407oBoxoeReksMVjsUHKKW8utd3jenpkvqnGSCx0Fcv2sbOKZE+97dU0/S+9O8PpkmQuAtaQt4TZ5DuMNBSq3c5r3IEgV6Q2iEboGINY2pRqSHwhQPeXD379kC7uOYloe+TRjdkHHAtuQ3BnFTf4ccLw2zEIP479BNcDlO4q84FTZMymDKUKIrNI6PEa25ObT0kM0kqOELQmqtVINNYKFoJmQiN9rz+xiqVA4aLrbXp/GJw5Y3puAvtCs1EFWAJ2wPgHi8xxWFStulU4jvs38VVbv1FHixyDqqz6tb8M5uEv7lkunlYoE+NwzLdgdHBNiOfA25L9AVa7LE/dHKfqrxtbl4Oxne8vQZlJ01XPyLn0O5v+gwJgKSCUTe4+3YL88cKTqRDXJg4EKzYmLiwlqhEX7N8lXM1YraJS9InN0M1lka03wiJCjHKB6xN6rEeYbtcMJ/0YAomGaO10CfOLIYmxOOBfJnjFglVEqNjjCJaSVFJYdJO8mmRr8yPPM8iCpIwpRH2Rw+iVyXEPyJ+L+dFG9AvwdSDawn+dFYb01wIDDCj/MQLsyCbgNP92+uWNa/rmmBPYIjvBUZG2CnNcqjefPZR0nx4QdmAWoiegsC0iGWrHG3/4hZveRgUXNHK0TdWpEkNU6qBQJRgYJg2fmo1NdCn7RvQ0MSx7ocRcNtVsXYqOsMY2fndbaeeE3gEsl2hzMlSvZNsEwT
 I5j2mnlD
 Y6YjsEY2/6wQarsJtl2ii1SFMztboAvPe64zq4QEnLqq6mZxi9OHIYpiy27AvAuItSpEB/iryFoeUFIWsfm4YlTg9TB133DN4kVkaYp6bLYRW6f54DukVv+098hAgAMJEBmGduFhY58FG/Ft0DEt2VzLeFSH6+bMjgU66498SLjpuEJCMGa6C8zsMiwtt0DsMxq8ef5Nk18Cg9pGIonFm8vdrOYIE2zVV7HVgozmCFJRXIn1wYxvAk82tuD4KEgcrAf5FRdWMl9tR8i1cYYK2A/+vjc3Y9wU1QLTmttKJxt3w9c7Dwe+XiMLXMAmjU8Uv4pozyOKs12u3PQy4G1LReX31yrEMgbJ7uGh9FiCC3NTEWzgm6XSJeUTsNS6II1Tqd8MgZnpKizFajaj6JJCUnm5d1pgr5uSfjHt8jCrfaBrRAdYarm3e0Y6qHSdZ7X35w7/VxIxGR8kY8t544PDVMFPnP6F2i8qb7TdmaIb2EvSCnmQ1apk+vu4b7BBT+JcbfZaSLpKRDJ124y1EwT7SrUns1j2ja5QuJTuodGx2nLNUJSy0uT9hW0m4PuIRQbD30zCFmI65Qvygr5Tv7aEk/hEa+w0it1ouEngnfqCYTJb5jXPC7EF6vkwOMJFcpDh4ntzY3U8HEmD+irJuQc5AcVxKNG0JJC5keGukVCh5kFZKObY9oNwwtVdwaQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kairui,

On Fri, 11 Dec 2026 02:27:03 +0800 Kairui Song wrote:

> Hi, Aveline, I think we might still have missed the page table walking
> part?

Ah, I missed that. Thanks Kairui :)

> I'm thinking that with FG, will we be able to simply get rid of the
> idle bit, set idle will be just a folio_inc_lru_refs with a special
> flag as parameter (lazy promote that folio directly), just an idea,
> will that work?

One case I’m unsure about is an unmapped file folio that’s already in
the youngest gen with refs at LRU_REFS_MAX. If I mark it idle and then
do a buffered read, gen and refs both stay the same. I think I’d still
need the idle bit, or something equivalent, to tell that it was read.

Thanks,
Aveline Noir

