Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFF91606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=euE86cq8
Received: by kanga.kvack.org (Postfix)
	id 057046B05BB; Wed,  9 Dec 2026 16:25:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02E426B05BC; Wed,  9 Dec 2026 16:25:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAE696B05BD; Wed,  9 Dec 2026 16:25:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BCD506B05BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:25:14 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 423EE160160
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:25:14 +0000 (UTC)
X-FDA: 85525725348.10.6A253B3
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	by imf02.hostedemail.com (Postfix) with ESMTP id 48A0880007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:25:12 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=euE86cq8;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf02.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.170 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796851512;
	b=TMopCF0psJB4jDJXnkEtxl4jQSmRpcIc9snIBu+7+KOX+BxIGhpXftOkSneg9TkpiQr4Dq
	Xd1BbTSWSdZrFx67dp9Ox1srOCKyBcyagk0ZzTDXOWm3pxBWtbiDEqH4GsQEzM3qKJ9JWl
	3L6R02zt4XZEHIesTGJNOqwslE26Xms=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796851512;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1iOkD42AHGZUG4vlBt1YaexkW7wGkecHdfYuxCZ7wmo=;
	b=HN+dL4bkJL7N9tDlN1oJaQ4lsUwSivAfwMEALI5nIwGvP60WvswD3hmm61WiJw+6F+Uaa6
	xg79kc2+/MDdoKblLsVVXinNCqy7nuvrO0m2OyQs96nHhdZwhdUY6O/wMZ0OhdXguqDP6y
	TGGtTi2AgSd/7oDM1bAu6coQT8TyRjw=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=euE86cq8;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf02.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.170 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b0d126f631so13493357b3.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 13:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796851511; x=1797456311; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1iOkD42AHGZUG4vlBt1YaexkW7wGkecHdfYuxCZ7wmo=;
        b=euE86cq8+knAdDKWWq8NEZ6EonOPLQZDlftDl5gUmOND8FNGuorLzHEg7HbxS15WCo
         oRSRQQI4q3tmuO6nEdSuatBwE7bafGt+XzYl/+qW8DsrEPlfUw33DjaqyemLGo4xDF4U
         p9M3XaOrXgqb5DFGezK1jKLcKND9ww48v7rW8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851511; x=1797456311;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1iOkD42AHGZUG4vlBt1YaexkW7wGkecHdfYuxCZ7wmo=;
        b=j0OluFSMaZWxuowWe5tn25/ZOivwq58ZrBKclk8knu+XmZpMubORYnOmLasONEgx+P
         xbK9VOUGdHGP4aJfRxszVnY2AWUlZBwKhAEhfepuZVZWngw/kTlJkziywHfFYd0YXjJ1
         4t4xSDtYcY7MAB79PYUmVXfGJ7Kufdoe3GjYRo0X8CakzzR+Rx4c8FhuGPpdt3PNU2CL
         Rwz9rvzsuNlJqo3suPG2D5pPnFlyL7B1PqBhTnJogh5YomY7sVO4JVuNlGCvy4FI9umZ
         Q8Y6OhKJLzkKY+l5z3eGmxuGQQefi0tP+I5bYMsVRazKG7KtazZcSi5ybaFU6aax/XaB
         l8lw==
X-Forwarded-Encrypted: i=1; AL+hErG6a3M5GbFyIEvAwir/qkVoStReC1BMkzJU59DzpE8dmtKi73Pds/MNKRojUgFcqR5wvEgSLrXNgA==@kvack.org
X-Gm-Message-State: APuU4Z/vWeqJpWzf1i+4V6Yo90oCsBdT3Z0V1uIxygE8GyP14ApxljeG
	NmQBU9OJlgM80Emls1vNFjviieGTBVgK1OuS/FL1XINdWNo5K9W8tI5ALPfuYo1lHAA=
X-Gm-Gg: AZFdTZfFRq0ufOO6cW7at+FApYBn1kxSLQLu2klGfDIpAkIm8lBeCruGKWvPdhKV0TE
	2QsFInI5dscMDLqe+HEVE4jhJZU5g19UrqqZhs5bKou25Ygs7XWBQob4P+pFnQOgAo2H0x+xKuu
	t3VSw3wPMLFG4lhW2fMEYxwzN8TGHiPywSf9Hp7UpQqICE6NS/gSKp98mj6RobNXja2rBf2E0fg
	xdbSmNfRAaANABPvCk8e0UEdq1x5DdO1euuAAduim8NUEnlHoZ1wp7ETe1AQcYl7r8rogghR+qb
	Pc7gCNC5v8RwuVCytDFQYAjRgng2s6xYkh7YAK2E5MQPsGkjkXHNKhz3fr0HWZrhJ6IFfo3bjfQ
	PxMsLa1bGrV9uh35buJfcHoKQS6afgv2TRWsCusGpkpeKWV4HpUnf0lR7x80GEAU8mDJE7Il95V
	SdqwMFYEw5YETrAn9osYC5Sp/ZfxOP/DJ/77cI+R24n+aXLiMWnAhMquYIw8sGzx7BbDm9yv+K+
	Xqs2d6n+jcwJU0ZDsUOjIM3bcBTE3AF1/Gnqzlq+7AU9bR+GultHZY01XjMZGvl14M75JQ4OOV5
	UgKhJOnsdhVTdS6h+72wzJt8BhJL+PswjsvB3b3rwto3ZcKN+QOIOoW8HKUJSfjDag1s9+E8bm6
	+MJgcEzK4x5xuInTNFmge3D/l3kuMTTwQDGqOV8pAgTBAznXJsBhXVbcx3BJ1tkopHAFT9WXlQ5
	CjMlLuOwiZJ0fQstGF3kXecxGx4YDFf26TwbiMAyGwu/lRb8Vhvj7yMoMDq2VGI0VTcikwOiHsK
	7Q8M/3135FaCujS6Ts=
X-Received: by 2002:a05:690c:81:b0:8b3:5eaf:29fa with SMTP id 00721157ae682-8b735b6d011mr24970397b3.55.1796851511308;
        Wed, 09 Dec 2026 13:25:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364ebe11sm15159057b3.3.2026.12.09.13.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:25:10 -0800 (PST)
Date: Wed, 09 Dec 2026 16:25:09 -0500
From: Chris Down <chris@chrisdown.name>
To: Roman Gushchin <roman.gushchin@linux.dev>
Cc: sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, axboe@kernel.dk,
 urezki@gmail.com, willy@infradead.org, kernel-team@meta.com, tj@kernel.org,
 mkoutny@suse.com
Subject: Re: [PATCH v2] mm: page_alloc: support __GFP_ACCOUNT in the bulk
 allocator
In-Reply-To: <sashiko-outbox-259330@kernel.org>
References: <90c77ebc66d42ed2f9a1a4991409db84bf27f838.1796837105.git.chris@chrisdown.name>
 <sashiko-outbox-259330@kernel.org>
Message-ID: <axnHNdDwZG6W_dFv@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 48A0880007
X-Stat-Signature: 1fpurs7dsu6n5ig387d8xsfwehsj37gr
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796851512-131935
X-HE-Meta: U2FsdGVkX1/ehVlZIIUDcs/7opmsAJ9xlH0CQJvDMnzh+E0gn/jc3oSm8cmY6h/ROFrwsxi++NFsRqd68r2JZ1HSRO55Dad/JrEd1yd5/xUJkDU7cKspVhfOTet2L3oVtDYOPq3jvn30QMhMQgZHvffZVOvIru6W+8PrpLV4WuEMKrffKUa0aeXuL7rpK+NsXwmw6qYc5rFDGXHYIr3/Ej9RtbPZ/4G0nHpB4AZ3wduo4rlPiJQh6/GXS2fj4bbU8zJAxMgNSAEJQ93WJC7pMJzaeTGia8S4YTxmpO3grydmxwUEOjDpIsqFN7qpnUNHIqErHZ3eLhZK2k5LnF3hbilOrxqFZIukl1Rbz37CRoBgV852mp8g9+ajH8FpsWSq6hGV3OKU8MMB1SeSZQ4mQ2CvWVwnmahNvjhWaNoKD0brgvfmsaL8IPce5SUbGKSPF4o25BMstb6HMX9YZSyemCWWiXg1j+W4dKKnNkiGyF2jlrnKm3goBqiL3sHGv8zJqeynSr0zlgWGlIUTOSSXh4874RABpos/ExktN8/q5ysS7uPB/shfB698IYiVMsyjbtUwO6eScq/5fDpIfgVDFsuAZUF89UVeUXRB5GeuKRi0//CZo937k6wHIoCqeOm9H4dSDJKzy4SbOS0Vp7D2K27Mxbts0qj5HyTiGfuZ4ZWklhaJ0Dpr9FscWrfOa55KIED71ebqH47hwpatMkMnYAQT2WPTn3tyiFxBbPyZcivp1mXoM9HFk/cfyLSNuDb4S7ZVUwDj5qHl+WYqPam+toN01QGCMElcHdfrfLUE23G4JCjqeMBsc56vZXPFBEzmEtdN9W1Xm+ASqfbbC9qNaz+nz/gSC9fPJshmOUzTC4GNBwAuX/ioeUVpRfNd+xzqmHit35D4RFr78iPIT2AhvDHmpHEzOhoIgXDujiNZTJ5jjhVnnn796weAZ0Ld5f/IgNugQFEO3iFnEY+5w9/
 4LYyhy9C
 k/0Vu1W/N9SCQYdL1jFIYvym+nLEmACEF0KxJupnWQmqqI6B1p8X+exDxmuUKKFLFKocy9dGWl+f3GqflLeRtdVyvCMthBQIjfDuDNbE9Cbaa1Qq/rsAtRdaDBRrOkHXAK2ZIotktj7XJWFRs4sGOOVlaEto4ysd9jII7qaXg7VpuT28DXgZsHvjhr4FsgUx8Nr4CD8xCnFfuZdL9vTrzo7iZ1bFq6qNkR506j3/9cz2SPVj/zaLqlbh7y86bX6O/1IQns4pxdd+RIqH0SMxOvW1+8N+yOUXcnPmx9V0qlRd4bNTr4bHBtgHfjb/Dj0VKTglks1pk5SpXrRz3Evcuvd+1WperOdG/Adav1zTq/S6ZBpKaX3SqaVhgQBmHqUFmebpGP4ZW2+yi8kim2xP7z9xTXwimy9zucCT42vb2kg9pjshh3ImNnUD0siPOkFUE/OqOYIjAXP2ofUzMd+NENc8sPZDdIrI+69nA4mHB7ZsFRnReRckip0rC/uhyXg0DopFzk3w6K7hin3o+B8aIM4RsPsV/16lHbvRdSKkmVWrnPJvzal8CpGxyDdGO4KhSQqcypzQMAibKyy9W4u958kJ3pLd1e0P9nca6bBAg/+aHEIQajPBRVJjCrjZ2brEMpnKQ00LWe1hK24z02ZfjXsVBnCyMmgYhMEdkjarRGHjuoyJjuMZHWNJn4QH1EywehxuZP+yR6NiAMRIrlZK8dUpvZ3QIoFi5HB1vGeWlBanuhzRmSSgTOyWtLhIE45IPPrce
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Roman,

sashiko-bot@kernel.org writes:
>- [High] mm: memcg: use-after-free on borrowed objcg in
>  __memcg_kmem_charge_bulk()
>- [Medium] mm: __memcg_kmem_charge_bulk() bypasses per-CPU stocks for
>  50+ page batches

I wonder if you have some thoughts here on whether it's intended or not to
repeat these from last round? These two are nearly word for word the same
as two findings from the v1 review [0], and I replied to both there in
detail [1].

I don't know whether Sashiko looks at the previous version's thread at all,
but should it? Would it make sense for it to not raise a finding again once
the author has replied saying why they don't think it's valid? Or if it
still thinks it is, it could say briefly that it was pushed back on and why
it still stands? As it is, it's hard for anyone reading the v2 review to
tell what's actually new (including even me as the author!).

(The third one about BULK_ACCOUNT_MAX_PAGES is new, and I'll answer that
separately.)

Thanks!

Chris

[0]: https://lore.kernel.org/r/sashiko-outbox-258040@kernel.org
[1]: https://lore.kernel.org/r/axmPE0p4ztR4jvFP@chrisdown.name

