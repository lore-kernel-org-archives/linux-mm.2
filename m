Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC259606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKmPvd+e
Received: by kanga.kvack.org (Postfix)
	id C496A6B05B1; Wed,  9 Dec 2026 06:05:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C22366B05B2; Wed,  9 Dec 2026 06:05:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B38166B05B3; Wed,  9 Dec 2026 06:05:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7D4316B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:05:27 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1D4F4160357
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:05:27 +0000 (UTC)
X-FDA: 85524163494.09.9FE0AC5
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	by imf17.hostedemail.com (Postfix) with ESMTP id 3A2D240010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:05:25 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PKmPvd+e;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796814325;
	b=8b84MW+/rr0S/6DbLZpsxA1jVUVQl/FEljqkB0hcgZUZEWxegQ1/uitQr2eM+peMi48kY3
	rJ2sEL/4DXOGpRjkymjrGBS+4xfVLaM/MWK70Pepqff8AMZ5i8kkkAwFociKHTWKTlFS+E
	chCCDD3Wc9fH8d8Gg1uBqC7DDq6h9MI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796814325;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6+gM4tSGND7maQcU83J2PJN0tLN65ma+VkTGu8LABwA=;
	b=aKn7w+vKs7MEvW/hQEKHSIrQXC4MjsaqfGRqfLLq0ah2NzJcgJSDD6AyUjEOkayZZpwmxu
	G6hOlyWwyEMY+Ke9EQ/tG5cX271JP57vAdxJtqxlRjXCzN3bpUKi1K71TH2/BcLgtABh+t
	PQqhUmvm2XXKuGtFOmqOcLLGNESPZbA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PKmPvd+e;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862b3a39d0dso443348a34.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814324; x=1797419124; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+gM4tSGND7maQcU83J2PJN0tLN65ma+VkTGu8LABwA=;
        b=PKmPvd+e3Kh9ve0FTxrA4b40P9lq6F2k/Tf3HwRL0S7NjPcbThWOMv/z0mi3XTfGV4
         tycXHFvrbeUZyi9Ft+yD6qMrO+RSCOv+2+oPXQUM2BvMVbhz/q+R0nVeP+t5cWo/+8U8
         yjDlusAzwlEaDjReg0icZwuheyW17iK+P+tGricicRoJ43v4vssJCE6s0UimIKHvg4wB
         EISIsxvbpjdJ5g5XTY2GI+uHx9/qPL6X3pjSc06FAk+UQrorb9B0qbfDZhwiSlhMT8Vw
         AH1oFJMT4eo2CY3hXMS0n+8GeSkInzae2u++4er4avYKsvYbZHjV279DBxtupNkIvI0B
         DCqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814324; x=1797419124;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6+gM4tSGND7maQcU83J2PJN0tLN65ma+VkTGu8LABwA=;
        b=ywQYZc4gqBm3IyzvPySa6gXRA74H+aQpef/snNIheXc2lize0g1NNHsmVe6OPOUDmm
         ztt/ZrNSeElIs19PqPfHYFbc5nhI4BVZKpRRhqFLBA+CAbP3F6wPyUFk3GJRXN91Bfif
         ju+DpqVo7tz8YGZR8S6rLSsIZU5+iWo9UEgcZkMGvtfv/8yVxBZPEm2lYyL6SL7G1nrV
         tTzNAguu/a/Apg0lkS6glHl6BYjWK58D+p5YhKxrDHxWHFZ6cT6c/jAPJSqVc8hpO8hZ
         JNp410NdmOXEEBljZ7sWIMykJgY+X5kxJznGQFuOMc3vMfcFr1Ne2+oplallC14QCDk0
         Z7tA==
X-Forwarded-Encrypted: i=1; AL+hErGp7JfEM2+4lqXRoU294sFQIODs4qKqHylc1msiwBazSkaux0N/Y40wdobRblll28LMAhfVCLi/1g==@kvack.org
X-Gm-Message-State: AB4q+uEZAtPkcutl7ujZgm2m28Syqds6tkYXQvfY2KigUWvYAbA1wNad
	AnwblvOBEfKmbY9v3P4k0B+lZvG7l/3WqNlyU23umcfUQNQzNIwLliFH
X-Gm-Gg: AZFdTZcAClpZ3YpATC9BXUxZIPf1uS4DKC4J+Xe/IQqEdE54BzOUJCWZ6IrZ4gKdQ0O
	6Ue6oBWgZKjjRPw0YeVRji+QisOJgvui1k8+PGx0StU5kT35/ZoKk0AuIcbA5CRohrthTyCI/PC
	THLKsUQ2Wy6ehX9YCq2xGHY8+yHIC/1cj4YeVCE3vHWmHeYM51dwQIPZs11C5iKVMuXEav2gIJk
	vOZBWWcyYvheayOZ4ddvC05lGpKIRgHtu4WBmsxdunC/S9+A5+4biNnkGcBOgHcmqsE7nPN3a+x
	V/IZ+2b7gdZBy3V27oO7rnJaExdPcx+q1ZJrRUrYRAd7s4vUgZULatiIVWSG/UZ28A9lGGiXIOC
	d7CYulwVhgxXLO6lPFq+EOIoArLH/OTQk1umHSLO/tDjlYgbVxgkUD47d1OG+lEQqQ3tA8ZhLNV
	hRluaWmXsVYBtBKdj2g4OGNKX2zW0jGBibR1ENpyVfxTYqcXo/nD8iVk5lU2zr4nrVp72UR84qU
	xBPepng6DoIQ248Zp7gbHsQM6YtyWjQnxuxLfhGf9DLJhB1nxOb3gw0YpCEFlRYnRJrCJfMqDdp
	CW9ibjGmyTud4Eg3FoKw/BhP7UTz5qN7IVi+ef5TB+3p+r3PGWSLMmL/5A==
X-Received: by 2002:a05:6830:25c6:b0:862:9e84:85e7 with SMTP id 46e09a7af769-8643c4e8f4cmr1556134a34.17.1796814324250;
        Wed, 09 Dec 2026 03:05:24 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm2061170a34.25.2026.12.09.03.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:05:23 -0800 (PST)
Date: Wed, 9 Dec 2026 03:05:22 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>, 
	Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
	Balbir Singh <balbirs@nvidia.com>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 2/7] mm/page_counter: introduce per-CPU stock
Message-ID: <20261209110439.3155944-7-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-3-joshua.hahnjy@gmail.com>
 <sashiko-outbox-256726@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-256726@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ks7ss79aqh1egdwj8ri5cgtzbcxuo9ap
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3A2D240010
X-HE-Tag: 1796814325-18298
X-HE-Meta: U2FsdGVkX19tcgjq1HnWVvU0UwcI/7nQR55lv3rZQN7bWv3rfOUzL6QoHHsk31VOCskeiPPi6Upr03UgnUizZJWY/6xL4y4pAWmsusvh0reJZAHXRodpzeQs+dyoEjNnWxvGsiEQDN1vFSFJwrUrWuxe0F/jrRNVAxi7jIYCZSuzIRYaRzhe+Xdt2oRPZ8WXp15J7EcLgc4W7e1B3C4cI3AYYESh+Z5ip65VzR5de09bUOdenzv2GH8vLnE3HP+uAaCb4LLwod8VFE8rP/4axDz180ihz3czdeGNEHRSlR022EH3e6h5seglvxMzb2EdElr+RCeuDsWuLwoJynGIvlQ9n7dpRxpRRvqeiHDw3yBikvKhu1odEorXJ2K3WVD+lstWBRHFVVaGJ/Slhd8xZfmr4fU1fIxy35yrp+NcfXZs2/uS0X5rT3/SFlW16uaoFnH9bA7pRDGS1DXNS1kYZknrKCE4MAYYuP8ZxvuQGCIyzTofpVSPvx4RzUjS7qJ+1WVgtHkbC1Ydw7L+jhiHl3B5Y9YelrxKFP9acPPNtexgHdpp4svRKHf4bKmHEpiO1Xmj5z1V49KzKjWf0RWArRef8BVa8Og6s8pjE+XHhwIIsTRJCMjMLy/HiSj3cX6OB/fHCF45AmU1ffydc7i4yYLGWOv/ZVKTVEEW1ZNjZ+a4ThC4aoKDa+o0Zk6Id5oL6atk3IMcBlzopKduUmgPRtcoyM6YLJkD7N/gNIXvdveOyJw6ic66hlHtFm2o9bdPTszw/RdL9nL97Ee61vYm3mTTqsPkpfJPCuMIWrkrGcrh5Aj9DVs9cukD+/eWs4pHlPbII/Vlqyp746vdceuew4NgrzxABs8ccDYVj6H/k8cbyjIVFRaCSSJ79SNKO4VgyDNfXUaDy88GuEH/uho+1atxqDU3NPjyJpEsAL7SQrWWLqh4cY5qTh+o1VE+9MeFFLAIyqE4DG0KBvH/z+t
 G4y6HX4h
 u1lGkcQWpBGVF7aczBiBuW8nQhfyddajU66bqIJi3UH1u1A+polz/NcYvOckpOXBrrCBl6uzygNA3Pb7do/KzyK9ezPisumd/UsB9SldUyuwMbv9Ua51XHQ2ZSyRyqGVZYMC4QqXmgT9dEWB9u9Sig5fTCDFUoldkLWuksAzoydmvFnE/3ufcMGu0ZL3Xu1CdGMKpekZ/j26JkwiAFxGtx5epuZT8XP64rpcmwewBT8c6atCvSLh22iHRIhicH4adhspRdGk6Vmb75z89a1E8yr5oBEFhMKynV8nYiS8r6vHHkWqLvivPdIg3KDgtF1W8yIcZ9RYTNPxELGoXsBEvpyPLk6RinmVANrF7Lywyb/tbL9a2a9WVconCv3sBO5fLu2NQDxn0wbkJOuLT9G5PCBaELBSIwgI/kv4NRCMQCkzKyyIkItW0o1XTDPqH4s5Sj27fgcDjcWRI7h4BP6XcrinQGP3oG8Ra1mbLPn0g9RAujkfEDu5ROtNG9u/56gfsP3TObnfvOUlBsUljLw140NJYPH9dYltW9Hlm3XmWeDP8LbNfP4mJ1Y6izEUy78DgqF5gjetDjbe+3D5vd1gEFgMAwIs1R54an3GZ3X0jhhrQpvlaREg1ktyb+ryP4jgjsm9iMVmFb6lQgskfsaUyRQmQyR6oC5Y7aWV8rWEK4vFiLvWVwDkYU9ywF1D0qvb3Eo646fHfHXnxmWQHrYBEnlwmCMeH9ub/Jr+EWXb7b9Q0z2hB43HvDQMAAZDlemrvesU7NPmU1S/Hav0mBaVJR+tgCdnMNlpnqjhTgeb8Ai1PCMhfU4+E8k0sEUPF5p5fhDrjYUYXvFsL6bE98JS3XnGhpy2R6arDKm7pwrVcwrIOrN6uuD9qq86P5XODd76f1fxIMXt1l3cQqJvN+p9wUlCiMEmZfLGNAav/XpMqzC3SDcc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 02:20:05PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/page_counter: missing kernel-doc locking/lifetime contracts
>   on stock APIs
> --
> 
> commit 6277a475ca37aa0c4aa34f7a5b1c5a4ba25f5de5
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> mm/page_counter: introduce per-CPU stock
> 
> This commit introduces a seven-slot per-CPU charge stock structure in the
> page_counter layer along with drain, refill, and flush-check helpers
> copied from memcg, without wiring them up yet.
> 
> > diff --git a/mm/page_counter.c b/mm/page_counter.c
> > index 5293460831f80..70d76689e3212 100644
> > --- a/mm/page_counter.c
> > +++ b/mm/page_counter.c
> 
> [ ... ]
> 
> > @@ -192,6 +219,121 @@ bool page_counter_try_charge(struct page_counter *counter,
> >  	return false;
> >  }
> >  
> > +void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock)
> > +{
> > +	int i;
> > +
> > +	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++)
> > +		page_counter_drain_stock(stock, i);
> > +}
> > +
> > +bool page_counter_stock_flush_required(struct page_counter_stock_pcp *stock,
> > +				       struct cgroup_subsys_state *root_css)
> > +{
> > +	struct cgroup_subsys_state *css;
> > +	struct page_counter *counter;
> > +	bool flush = false;
> > +	int i;
> > +
> > +	rcu_read_lock();
> > +	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++) {
> > +		counter = READ_ONCE(stock->cached[i]);
> > +		if (!counter)
> > +			continue;
> > +		css = READ_ONCE(counter->stock_css);
> > +
> > +		if (READ_ONCE(stock->nr_pages[i]) &&
> > +		    cgroup_is_descendant(css->cgroup, root_css->cgroup)) {
> > +			flush = true;
> > +			break;
> > +		}
> > +	}
> > +	rcu_read_unlock();
> > +	return flush;
> > +}
> > +
> > +/**
> > + * page_counter_refill_stock - return pages to a counter's stock
> > + * @counter: counter to return pages to
> > + * @nr_pages: number of pages to return
> > + *
> > + * If the stock cannot accept the pages, uncharge them from the hierarchy.
> > + */
> > +void page_counter_refill_stock(struct page_counter *counter,
> > +			       unsigned long nr_pages)
> 
> [Severity: Low]
> Should these new public stock helpers and the stock/stock_css fields in
> struct page_counter document their locking and lifetime contracts in
> kernel-doc, matching the rest of mm/page_counter.c?

Yeah, that sounds reasonable. I guess before they were internal to memcg
but now they're exposed via the page_counter fields, so I'll document
them in v10. Thanks, Sashiko!

> page_counter_drain_stock_fully() mutates stock->cached[] and
> stock->nr_pages[] without locking, so callers must hold
> local_lock(&stock->base->lock) on the local CPU or guarantee exclusive
> access (for example, from a CPU-dead hotplug callback).
> 
> page_counter_stock_flush_required() scans a potentially remote CPU's stock
> under rcu_read_lock(), which relies on cached page_counter objects and
> their stock_css remaining RCU-safe to dereference after css_put().
> 
> Finally, whenever counter->stock is non-NULL, counter->stock_css must be
> non-NULL, caller-pinned across page_counter_refill_stock(), and RCU-freed
> with the counter.  Documenting these contracts helps prevent stock data
> races or CSS use-after-free bugs in future controllers using these APIs.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207141943.3506310-1-joshua.hahnjy@gmail.com?part=2
> 

