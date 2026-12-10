Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CCB5606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxwkqJ/N
Received: by kanga.kvack.org (Postfix)
	id 979316B0836; Thu, 10 Dec 2026 08:17:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 951036B0837; Thu, 10 Dec 2026 08:17:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88DD56B0838; Thu, 10 Dec 2026 08:17:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6050F6B0836
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:17:16 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E3877A073A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:17:15 +0000 (UTC)
X-FDA: 85528124430.14.6363C08
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	by imf28.hostedemail.com (Postfix) with ESMTP id 18DF2C0019
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:17:13 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="bxwkqJ/N";
	spf=pass (imf28.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.45 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796908634;
	b=y4qdu3zkbLuH4hshwZlgfIOBoy+SLfXKyAnQQ5VRog+b+5Cj3VI9pvdgXzM2VWeSG2Moit
	XpSb/1ayWYtbeiZk8cMO7Dgxm8xY+QpvI2zlRSEn+vEQ5xrgEWsyAT8GUCLOF4LN9QlLuW
	btK3yx3vuYH0LmkPgLMsPCk2YxsPIts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796908634;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tM/WSQ6wXK6lW1yt5pqtUOMBgxmrMUMSeijDB0WA/dA=;
	b=lBcBjGoh+vfpcyA3JZaPqJf3Fsbr3ypohZmvqssxaDH0k42NLu57NDOoVORkRlTSeoQcSe
	tdWLi6epD/KBHiVsnorwsvhdaoUXM2eT0CV7jEf5d3nXY2GfScOsSlZwMNkGXb7crsgL6B
	cxcpPANiLvJ2ZHJgCdLqFyyH2Qp2haM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="bxwkqJ/N";
	spf=pass (imf28.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.45 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8629fc8ad64so298731a34.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908633; x=1797513433; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tM/WSQ6wXK6lW1yt5pqtUOMBgxmrMUMSeijDB0WA/dA=;
        b=bxwkqJ/NzbpYKo3hiH8RDkXqqk+WwEMpMNbg0r4W9vKtTKbb+0LI6f/ALSiLP0C2J9
         MoN5wSlYNPyaDxhhTP5yYQvwCql8IEj8rKZwr30/AnN/J4GS0KTRCkJPpg23leheddzT
         K8Q+BR9RbVTo/PqIU98xHVVPmvVAl1aODh2LWds821l6ta24gtipAhjVqtBMyWMmcMOo
         W2TQqayINd2Uos3B1EJqG5lu31OV+jL3pmadOigJfpQuCkOPkgvtf5O1BJee8Ol2nXC1
         TGzMJsFlxNbbm3RkeaMMPMgEMDVGyujbD5/QmSSgnmx2/6GnsNlL4fsJDcwhivuO4+Gp
         t7Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908633; x=1797513433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tM/WSQ6wXK6lW1yt5pqtUOMBgxmrMUMSeijDB0WA/dA=;
        b=YEfQOc1UK91Js3sjtRzhWw4crRuSE+FQ8XeRlsBVm25tLjehuu3ZsSFBCSSX6oBsPJ
         147+Lvze7Pbocs4Badys47lwJZ0BJgzoLYwjrVJjfWRq+gbVmqoNrVun4MJBhDTld3mI
         rAXz33LsBcxx62kahxpx45M6i3BQ9AzmQvtFyq8BXUaNjHBXCwTL05T+0vWTL7YqBAM5
         UbwCp1LT6kpejg/o4bBT4hVt9+Q04U9eWmW9az0l+ntsuHRPEPZKMjVm1ef/uyYmPOfZ
         o5a7Q1bvBiVBAB7QGcymmluZCAE8Si5eW9uHvipQsNNfILMT0Fr5hCQp6Czrk9rz9l9H
         v92Q==
X-Forwarded-Encrypted: i=1; AL+hErGHVhZ1eGX3zIypj02pK1zbe1e1rYzTXO6H/oyZ8HhmlH1to1lWSNm4mtz2cDYj4iUM2iyR69F7ew==@kvack.org
X-Gm-Message-State: APuU4Z/VJn3vXnffwpV1F9VwMQIwiytje3Wy9V9zwiqxijI8N3+TtR2w
	8jga2/6XzL0nkW5iDAuhmFnWJJB+BS5IdmNKBw6e4mBU6r8nqUiFW57s
X-Gm-Gg: AZFdTZfeXZRra0gvJAW23FNUdAlWtBUw6iw3RlsEhFY0KEOCfUau6zfbEShFqGyd9Tn
	LvxWyWXSbSEjHQelW1Ooj9KSokFrcdLsTZRpzmZVWsuC+BKxkN8wW2+JU2rmkZhyDS8IDvwiuzQ
	1THXerDn9Ibr3Pgx1/jNIsH7QVFkbcxwGJmRptHdJiwWKSyW7N7T79LFahTbvNlae/4S+sVKbw5
	WrVdlcwXSi+XKWc3E1ruEQoiYV9z6fnpfkw68v6xRqAUD/5hGS2Edbc4PHrBuO0CCM3UQ8SwFP4
	bUQJ9CjQD4eTFycRtjReM+fqiTv9ullp4//a3q4Yb/f7nNJF4w0REHZ6Mt6H8Mjlj6ojq4kUmxv
	/b9HuxvM+iTord43lNw2ceKlGhSVHO7+HFZRpKooCBx7RDvSrQKU654El6mrvGq4Nh69VtZyrOu
	TiL2cB+mQ1y+e41E+0zZXs/YSvrfqW9ruL95t7H2alGh1XYi3qBozA9xCF1cLFv/1q1jeiOGtec
	PJiYChl6eqQp1yGunMQzvA8mqRmlnIz1Ggd/0S+4RuIUAPhjrbEjZsaNC35JHYd234cSII0j4d7
	Ft9Qkv5eAWP/hYiZO37aRKeUy+K2NfWhT3ypdRWfnmgRp8nTd5Llno/hVoSYjw==
X-Received: by 2002:a05:6830:438b:b0:826:b77:adef with SMTP id 46e09a7af769-8643c3b1ab5mr5763186a34.14.1796908633011;
        Thu, 10 Dec 2026 05:17:13 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98032fsm5247149a34.19.2026.12.10.05.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:17:12 -0800 (PST)
Date: Thu, 10 Dec 2026 05:17:11 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Huang, Ying" <ying.huang@linux.alibaba.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
	Johannes Weiner <hannes@cmpxchg.org>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [RFC PATCH 1/2] mm/memory-tiers: move pgdat_free_space_enough()
 out of the scheduler
Message-ID: <20261210131124.3155944-12-joshua.hahnjy@gmail.com>
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
 <20261130215258.2202513-2-joshua.hahnjy@gmail.com>
 <179685702971.3270528.10469465011601788209.b4-reply@b4>
 <87o6at7rli.fsf@DESKTOP-5N7EMDA>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87o6at7rli.fsf@DESKTOP-5N7EMDA>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 18DF2C0019
X-Rspam-User:
X-Stat-Signature: pfebg1jyz94t18paudebabn56ctx65is
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796908633-965043
X-HE-Meta: U2FsdGVkX1+XAFjf8vAQzk4ZyWNUa3fd4ZHRiP1d/5GY1BjxLd/agbO6iYhQV8ypc7IEMqxqOgJEcuuYi75c42aHM/6OEnzoq1DXE9sCpuoPkEqJoKeOpuU+ImIWumOS13npNMx0CTQE9+CcrZGT9yge7DzN04l1DuqHYBZrYGYXxXY2t+bAaErQhwqoW+T+7i0qOtRVkSPtJcF9ZuubucQLk3oPhyCVuQD4Pz4wNrl7bWHAdnpV5HF9ArL8cBNwg1EHnxGwvIqsCPyH6bG2Nu1yL8QDYswHCRuS1fu+kBNDncdGuz0jmjgYdETuEiGRzTt53THkn6/LG8Ea61ew8K7D77B3klK4o3gEvPKknDeRR6+6zk3LZr5T8DQtmBBGe9BQMHRe3ix24LBrp4X77J7x3HdnBinz7BV73foRtZFCTeBveeQwp5ot1Mgad0WaA3MsWxw0MRl+NRz05KXzAkEKkRm8iSKbaw7+FaQwtKgDVzyRvLvUvca6hOu5bzJ2vtwbzvyofpLltqvVD4WcH3YpM9m9T6KyMS7NzmZd+R4Bgd7c6hFiTZIMiQqBwkvYPH4LdfsYOMHJ6cMND4chhhpIQDEYOG7wypPYH0tQhm+BBj8wXWMIUrUFPo09egLU3qGBL4MGBHTsoQPkcKQsyglLPE8R3Q9e/7Rg8fYrhsUsGKI2CPtECjg7AE88JAQu1ljYtUPcDx5KuNdgyfKTHbxjBjAMJs15Iqh36Nw1vkwdVv2vcZ4zVgVrQCjXmRgviqZi+kXGC69JbpYdcg3eBJThUK09f4/bb517i+HZKpoXcECAFKAdss1dTTCfF6/LsO49c3294m7lK7jmCwROsEpp9+lTErPWh44xcqk4QK2Tr6wG519VJsS0qnCw+3KU+RubTFX7DNzU8k4iX9lgPn8U3UjVIl8wurzr6TRBTncqgj1sVSwn+pYZSgfaFOf4jkq1GrP0vBAkL8xL+FM
 okwUTHPG
 7DsbAlQUv4k7Rq0k8ja835/M+qPbHeeIcCMD3WZVQMuAMGq9c5eJxC/PgBY2N3QJuzkdQ9Gq+zalT3HZmGtqNkLzrFGOnPUCN9IkgHTdItmGAZdBIKNx7knaOwPPhnU9n4nz75slnFEeSAE2x9ktsiS+iohYizAXOfnliM1//v308uDPQTNI/t4s2dKXDiN+2VNe+kADPX87NLysGQtG16B5YSHDk0uieCXvJkySgm9OHTcT+a+hZtyOiA4LYzzfvhgDTBhDfgNsrhjiAu+eFkvjq8Ejms/WO7cODWllotq6gZlSi4sa+5Wqd77i31MhfCzfcP8wtiqew0d5f6pYthMzP6Cksq6TYeU71ghQFsGe6207e6bx1m9KfVYSAapgpP1k6hUHx1StqfGjgVF3HAANjiGrRrx3F991lz0BePGTQ97fRO+SCM9NOxKvmrXGjTmetGdxsVYBTsbYYXRaTuOCAwdDklfZ1r5iJqd8HANzMYB6FkmsSqIeV7uYNtwodqzYaNPr675EFYBQHkh11FG+q0P0gBjxOgdfdPA99bWvUiv1r+3UvksXB7P53nQcyAC4aLpdPwLhoaB1/68MVfEkeHs+yCl7X24Qv3muswG12ZkImFrvKl1PQjt+YRqBouATAN9uHuPyhq58mKYqSrlK3tReX/Yg0/FJ5nP1k6DXFKNAJe/m1OVMIOj7PbBG5YXgAHnVt8m+ODEC98goIXsPSECdHmnKpgnU2212YtNmqSE9bXZU9VhxTQI059tle+52ZqvlLdjiOtnO4OXe3V875gJni/dTg9QaRae8dmYmi8DInUfSyFNqTTU0wpxtS0SW6b/M58BdapWO3LQ4vH5NNB/6JfT1lfg8QxQd/joBW3nhB9gdE0OlPr+on6REAy6hL9b9GR5A/eDE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:16:25AM +0800, Huang, Ying wrote:
> "Gregory Price (Meta)" <gourry@gourry.net> writes:
> 
> > On 2026-11-30 13:52 -0800, Joshua Hahn wrote:
> >> pgdat_free_space_enough() decides when a top tier node has enough free
> >> memory that NUMA balancing promotes slow memory pages without applying
> >> the hot threshold. It is a memory tiering policy, but it lives in
> >> kernel/sched/fair.c as a static helper, so mm cannot use it.
> >> 
> >> Move it to mm/memory-tiers.c and declare it in <linux/memory-tiers.h>,
> >> next to node_is_toptier(), with a stub that returns false when
> >> !CONFIG_NUMA_MIGRATION. NUMA balancing depends on CONFIG_NUMA_MIGRATION,
> >> so its caller always gets the real function.
> >> 
> >> The next patch uses it in reclaim, so that memcg limit reclaim and
> >> promotion share one definition of a top tier node with room.
> >> 
> >> No functional changes intended.
> >> 
> >> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> >
> >
> > Debating whether we should just rename this to something like
> >
> >   node_above_promo_wmark()
> >
> > or something.  "free space enough" is not very descriptive
> 
> Or something like should_skip_rate_limit()?

Yeah, I do think the name is not really descriptive :p

I think node_above_promo_wmark() is a bit underspecific, since we do add
the "enough" magic number to the promo watermark. And maybe
should_skip_rate_limit() is good, but I think it would be nice to add
that we are making this decision based on free memory.

How about pgdat_has_promo_headroom()?
I also like should_promote_unthrottled() : -)

FWIW, this patch got dropped in the new versions [1] but I'd be happy to
just send a standalone patch to change the name.

Thanks both, have a great day!
Joshua

[1] https://lore.kernel.org/all/20261208121446.2571154-1-joshua.hahnjy@gmail.com/

