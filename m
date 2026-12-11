Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A07D7606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6Nqhfdy
Received: by kanga.kvack.org (Postfix)
	id 6C56E6B05B5; Fri, 11 Dec 2026 11:50:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69DD96B05B6; Fri, 11 Dec 2026 11:50:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B2CA6B05B7; Fri, 11 Dec 2026 11:50:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2FE946B05B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:50:09 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C7DC51C4539
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:50:08 +0000 (UTC)
X-FDA: 85532289696.05.B558249
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	by imf19.hostedemail.com (Postfix) with ESMTP id D6F591A001F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:50:06 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=B6Nqhfdy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007807;
	b=01uACir3vc6lPNbNSZqmd+C+GSZT8y7/RjSS/NnOU+h51AQzYk85LdF1h36ocG97fa/+Dn
	Vdk9cmke4Tl1MWYtwUHhPP3RTYhWcjVi0gGzakPiudKrg95AmBRfYxM2/jRx7dTU2o0WAw
	kqQ7U0wWYh80JLXzMa7ye0FWFouhacY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007807;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y/kp9Om4O1ywvLzUn5ymy5buiLlhrQ1jWQDZShJhsQU=;
	b=C/NKWdw6dJvY0N5ZSlzd4mb2TTcjphCwjzZQ799sqzgvpX3q+wInX+u39x+1ukCdf8Qc4F
	6uVLniun0+6CSgcmF89hTjlGxE4QpTPP/q6xEBG3/c+bt+JZqBWu71fLv9XgmixUA4vfMf
	kowqNifpmo0OyBrGw/YhI2vlt73sYAA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=B6Nqhfdy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-70b875f6f13so1272852eaf.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007806; x=1797612606; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y/kp9Om4O1ywvLzUn5ymy5buiLlhrQ1jWQDZShJhsQU=;
        b=B6NqhfdyoBs0hzS6I8PBBFHJ6hi87qDVLQZEi+hr531+z1EDZUW4nEK9Qc2l4nESKP
         BRavhN1ddlagH2SereUgQIgjC7NBhnwTOHTlyf/3etjN0LzrF5gUeqqSG+RmomN4yJZ5
         cvhlxM1maVTDCSnLe1JCherPYwQRLVanSQoHMqKvJC+P7ZbSqSMYEtflrEl0Nok1uD5N
         O7rBm7qDOeADZw5pdAEyF7TTLZ1fJPKQpnakbVSB0jEf7iLqK9NftnhlE7It+p3xWjkN
         qndEnpdEzhHe6e/C1onwy3bm8fRBguiTOew5FPqjgw3seZ2w9dBbQ3QrI0JdqhRJOZMW
         GmxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007806; x=1797612606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y/kp9Om4O1ywvLzUn5ymy5buiLlhrQ1jWQDZShJhsQU=;
        b=tN0Tyb++JFJmBiXoCBHjo65KV0V+UJJ45zksfKQWvA87qcFGYstr9+TYSwncRS5hxe
         Ih/yeGAkSS3mkMIATeAyrSLLsGHkdmNTztFKc7YVBR3rwXeIEC14PhIWO860dKzdyKJh
         FRMSa9nh/6nATDGx4K6N3onLxdcGqid+Itw/d0TucDeouAjsf8+Dml8fFrvUJM0WnzUC
         WAQ98fFKSkR6/udTgGj5ZX5avlyNZv+r/6VCpW8K2MX6Kp/YM8m55aRYygUM2cifWG8/
         vPsiV7Ase0VXBrRIrdBLgs+FzZGY5uolkGFuCF1cule/U14/VbI03K23oKvqyg/8bfBk
         LFgQ==
X-Forwarded-Encrypted: i=1; AL+hErGKd2aiUsxq3/DbzjQNsVmA0VNK3apIw8kdBPebbAunb045FSFnZL/7ieNj6uCeRMaeL0KVTbwuXA==@kvack.org
X-Gm-Message-State: APuU4Z/Gpi6rC/t7/c4wJ1bYf8dlnUw3bOLL4yUYJazhbVhRcHob5you
	fQBOiJN44cO2qq0m/bg//YzFX62TKojZrKQlByaSh74TOIQPuM7VADx8
X-Gm-Gg: AZFdTZc3bwXiY1SUDg44SOoIZuM3LM/pj/P6pOgBLFm96kTyhDxg9gb4VGcUV501B1b
	ig7K8QOdQ/4UvI9skkf5P1m4XS+iU5xUQMIlvLeR2Ezhjdrib/8KMWSWOH0Q/wBJEvh08IuGE4X
	Rw63X3MyEddrk+M0eK1Mi9YP+qNntZsl4W2wwYTvYg+n3AS3kqvcdj4sNXkk8draqVRZxvLToUJ
	b5Lv7uhA0PmFygXvEiEy2byDTHcyzqdYHTmTdssAgtqhQphKAEWdl0sMvfX4SMyOF4qD78xtyiN
	HVemV4q0uK60B0dAgcM3IqXFd6dwP72haFNtruGWwZtCTrzHy7cCcTWdXcB3yL2sakC8BVdoBer
	d8NOokaDz2iAm/dx9sEKeVBRM2BoYnv+HFkZ4McC9/jiBojpRopleWvI+XcjuTtzKqWv/WRibjd
	ngpYvrN2K4gGw9HptG6lRYG6AJZoX4iBKemVQFeXfkgxqSJby5tBSW8saq/TCn/hoQFqs3ZWXIT
	D+wiD8ZmxscuSpwhhNPJpCRFXUFTOggyBbqmfRDMx/fqDPdimqNBKcxb+qHABhLAaghhLk4SoZq
	+Hu9kP4jTfkmKEmOYTXPMN8mvIIsLKRcg3BcZosfL5ugiEQyXtdVmT1l2c6d
X-Received: by 2002:a4a:ec43:0:b0:71a:df61:2f8 with SMTP id 006d021491bc7-71c4cfd5aeemr2630786eaf.85.1797007805830;
        Fri, 11 Dec 2026 08:50:05 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:12::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507db1ffsm2236565eaf.13.2026.12.11.08.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:50:05 -0800 (PST)
Date: Fri, 11 Dec 2026 08:50:04 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/page_alloc: keep IRQs disabled across pcp refills and
 flushes
Message-ID: <20261211163622.3155944-22-joshua.hahnjy@gmail.com>
References: <20261209121436.2496758-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-261005@kernel.org>
 <20261210154659.3155944-17-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210154659.3155944-17-joshua.hahnjy@gmail.com>
X-Stat-Signature: wo16fpj51b38tdr8jw691irx3uy5tbp9
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D6F591A001F
X-HE-Tag: 1797007806-717248
X-HE-Meta: U2FsdGVkX1+Z0yYLUhEAJ9BtIKPG5WPlMRcH/P5pqzd9osZ1qEQfNhXYoC+nwcG1atbOiAm1mzI9/cBl8HYo+HZlcZ8C5wXgjmmi5eJuUQ3fhUh9e1cGxgpDZuUvnemCapRwgiU5CYbuf4RL7IeUqc/sNOZk4i+nXwOWWf8k7lQYraoTyl/oZORCPaWbO1vzEMJE09WT7T3voJBa00J/2/U62+NYngLz/cmVIpyt+BUMyN9ILY+hh+vtxmWyxwEeoAX3dMu9WbhAMZynYkfHMdLET13IXHnLPJVamzZTyoTFyoHM4s7Xz6MoC++NUu67XPFtKYMePBDQVvpWkdMI6RpRVsa0FxAu+m3AqaKmu6xJEgPNZqvbyNynWUUGpFLFN3HG0HojCNYT+7IY/y2s4Gsg4POGiAsVxy8ZyPCQigj2WRbSQhwraDcCe93i/qmJlN18yuSRuRRf4/LQOgoZSJZj1MNfwIyD3j+vrYLALRIWrnmE1APCxEagBKOUIhCnQLywdMKkop8L0/ALjiaafYlKG291Ygr7LpnZ1CFPn83eHr2EPJNCQhmB/IKCSi83tpfRzvmrrJgbKf6o7rTwVAKwhsNsqh55RCdlFCBDtWUQbUwWUPGjOuhS0Xn/Qbq934c4MolTRKfPW2LEAVnnPEzjPjk85AyW9Ubb1WhfsZhBGPvsI/WzRCv/7iJIkGxkkGQZjQKw2SbUEckWDGEZ4HuBbh1g43d9ykw8Z2yXL2D1Sar0eKK+0augdQC5OryTwcUQ2ArdEiq55uen0+3dBMjkrXrXrWyEfTvuoF/q9ZmPTtT0TEycMLWcovsKqt+mdFCYh962q5Akb3Z2/eqysyKKxn5usjlHpBg4FRP4VptPXRQ4uhj/MF6hnEbxlv8CWYeOjp5DR52Py0gWWuHX2NdSXoBeIucpkr5x+yVdsABAU2XMfQWfIcPWYTyvldlxd4tfgFAs9s+5ipBSZwf
 JNzxeMwU
 WXf5cuJwnViInmeEJn8Xyhh76NfFOuqdof9RVqEGcgOkRq1Qkd4vmuR4uGnDRG7nJCWiwjOV1l1WfQWXuv+P22NcUyltcooE3jX6HRjtzmmomsRgPHtAoVbsZzihgVjaHIrMDoh5LEt/84C+1ouJYyXYpXQzZKS+wIjbH6kBvyjxPsnCtR3J0YboSKAqxwzCJXetSxllfgVFb9d1pc2RWkYz82cGcPRAuYGn950Utkf2FY53SQFM4Ii86QOnhR4y8QP+r+n0In6Isx5fkl3r9pPvOBdXotPOzxbyYopaLrM7+ZX61WC2VMKOr/5e/pvdOHXqnJv9ysFnK93ActKuUEicv4ZTXKeeKoeB5R7lt0uxtFRw2N25nRp4bGKsTvUoBKe271DcFGdn57KkNgMTOEROEdoZaofVpvG6ssehYPYnAl0AlRznfu01BNgq80cVtxo+fK/56V1tKvD3RTPb1e45qvcdCLDkO247iT54HNVfHjwLD8YiCJQJ4yvdFUXdMXGN6DhhoqaKqBC2zVqEFTujmF/JKZOWKSAcEbS6Mb+CcSh66RpeAb39VfPllVq8P3HXkvWkMiBMDfV+/x7oZFr1KsDSEp0TMjuW3G1rX04QfnDP2ez7BQU/4KBQGgQ8e6gjHYuPFGThLPIv4A1Kr/+P1n09Vu45a8QY+8x98XRatMuuRcjwhoC9t8WU4QIy6FdgrQ3yK0eNiT0RMq4NGijP9K/3quQsYAvDnkpxFlvwZMBDkgVtbB2isMCGnbfFz/QX0vrDfXCQ7HAqR9Seiv/vSWZ7N1c14O6JC2wITZf2DGHulAMTvzs2UeLUTfMsSzq7AOrSHNi6ruPGYXz422scnWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 07:56:21AM -0800, Joshua Hahn wrote:
> On Thu, Dec 10, 2026 at 12:14:55PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] mm: free_frozen_page_commit() breaks high == 0 invariants via
> >   relock
> > - [Low] mm: rmqueue_pcplist() relocks with IRQs off for ALLOC_HIGHATOMIC
> > --
> > 
> > commit 26fae14f1e3f228032772bab36fb5c5d89d5e64c
> > Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> > 
> > mm/page_alloc: keep IRQs disabled across pcp refills and flushes
> > 
> > This commit drops and reacquires the per-CPU pageset lock with IRQs
> > disabled before PCP refills and flushes, and disables IRQs across nopin
> > PCP drains so that interrupts do not contend on a locked PCP and fall
> > back to zone->lock.
> > 
> > > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > > index aa1ed599c7c6b..b5a09f92be5ce 100644
> > > --- a/mm/page_alloc.c
> > > +++ b/mm/page_alloc.c
> > 
> > [ ... ]
> > 
> > > @@ -2903,6 +2943,8 @@ static bool free_frozen_page_commit(struct zone *zone,
> > >  		return true;
> > >  
> > >  	to_free = nr_pcp_free(pcp, batch, high, free_high);
> > > +	if (!pcp_spin_relock_irqsave(pcp, &flags))
> > > +		goto out;
> > >  	while (to_free > 0 && pcp->count > 0) {
> > 
> > [Severity: High]
> > Can dropping pcp->lock in pcp_spin_relock_irqsave() break the high == 0
> > invariant that a disabled or boot PCP is never unlocked while non-empty?
> 
> Yeah this is right. I think the fix is easy though, I can just flush the
> pcp with the lock held like we already do in mm-new.

Following up on this after thinking about it some more.

So special casing the high == 0 does fix it, but it adds another special
case for how the lock neds to work, and it requires more rules on how
the pcp lock needs to be taken.

So for v3 I'm thinking of dropping the relock and doing what the drains
in this patch already do, which is to keep the pcp lock held, and then
disable IRQs under it before taking zone->lock. Then the pcp is never
unlocked in new places, so we can preserve the current behavior.

And we still don't touch the fastpath, which is nice. 

I think this is a nice hybrid approach that doesn't touch the fastpath
but also doesn't introduce new pcp locking semantics, so hopefully
this will be the best of both worlds.

Vlastimil / Harry, please let me know if you have any thoughts!
Joshua

