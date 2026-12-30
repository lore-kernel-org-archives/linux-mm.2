Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEFD2606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 10:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LugYHETl
Received: by kanga.kvack.org (Postfix)
	id 1998F6B05B3; Wed, 30 Dec 2026 05:13:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 171B86B05B4; Wed, 30 Dec 2026 05:13:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 060636B05B5; Wed, 30 Dec 2026 05:13:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D0AF56B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:13:02 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4FC0E1C4594
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:13:02 +0000 (UTC)
X-FDA: 85600236204.29.A623B5A
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3734E40006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:13:00 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=LugYHETl;
	spf=pass (imf11.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798625580;
	b=Dx+1NS+iMGzdOaO8R/2pGNx95Isd0d1b/YV0xytXh7Lki0Us5yF92DKAhdlF7+d7Y/nGaX
	C+y6EA+xDKv1JqfUE5srC7ohZYEInIs8qtX8KbQrf/V/VrCgRVJlw5T73sb+O5IX4AyBUT
	yfACfICuJGX2YLsEr/6loYPGYcvQ7m0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798625580;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+iqbUkyOyjqueIYapSfObFtzPJFKXNdA0CaFJJkTngI=;
	b=S15zgab06dzOTb3RPWzmWuXXcZWxiO6G+N4wzelwccpOzE0tMOydFb40wEzOR1LMhkUdH3
	XZ5zxcn3lBJeuIXGEjRCqQk10Hi6noo8apGDIULY0s21e+CT0t+Db4sNL3eHwMa03XmNDY
	mLLD335Vq0cFbZG0h61XkRyV/XzP9Js=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=LugYHETl;
	spf=pass (imf11.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so4888802f8f.2
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798625579; x=1799230379; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+iqbUkyOyjqueIYapSfObFtzPJFKXNdA0CaFJJkTngI=;
        b=LugYHETlRJaKyiUWgzPGQznCMWUyWHtjLJJqJ4xJdaQN/OLLsPc7AdVDsXid5ejURE
         byvmbMZ6mkbu+mXrdMsZzwfFCH3GWVn2M7hd9X+5IEKzIuOGM/pQ1csFTVR1NNT+AGdJ
         yNI4lhoVcvXzFU8aAhDigcqGsxBw/WGMs5Z54GBbCYRtV7pqFYU+jEP7l/sWjXqAwnhJ
         ZjeGE8sADi2LuCbkZyKCvDTGaRZ5z5zOzws+CAV1zxOIyKY+RStnZaOIowWI1QzaiBjN
         3/VoxjrsWpfjZWRnUashD21XoP/5YtFkypdVydg/MR4MkQqc4XM+j+wmgvYcNXhfoVqr
         +ndg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625579; x=1799230379;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+iqbUkyOyjqueIYapSfObFtzPJFKXNdA0CaFJJkTngI=;
        b=giw/A3GoJXaZm/WtQr8tQRkte/+Vn1ik+cj5cTYhEOCcNa6UsrcUxhfykAzfZS6/XQ
         Q4Rpz2WDkCvFvfrSNtSJ8o5+5ikDH96dW4CVZ44nc73idbtR2e4GW2BC3bs4ju6ruW1N
         DgdJCp0VjERyPYoaurdiRDKDnZfAXMuKVRm0e0Zw5k9aZlTjpFHmw0q+KrHDCZQ41AX4
         2pa20legnRP5yHpoMZGI2GML9iwRvBQHP+i2LC5dlz35QX337wd/z47Xwaeawya25xwQ
         F045q5V8bJXrFhXKBvccE0CACMKpl34bSQa0dhRKx90nUYOd4Z2/IZk34ODRWhC33ecZ
         aYuQ==
X-Forwarded-Encrypted: i=1; AL+hErHJSh4U8TmFTyrd1LS9FaJRPcmERv0oC79TN2rO35gzgjdOZ7NwsWSm6zIxH1cjx0NLtZJZUQXxMw==@kvack.org
X-Gm-Message-State: AB4q+uFdFW/jOggi2JVIvJsak5Pm2wP/b6UYBERhMuq6PpHs5y48fc1x
	ZkOo7sl4wac4DmGlaaQOf93XYMtGeS/bBUIa62iYjJ9fOX/fbPtUArzjeXHI30tIgNc=
X-Gm-Gg: AZFdTZelcpCGmg1qw9ref62QoyqYdXJdusHNHY3hGxTkMp13j4MQSD5mw/+LfYMM1Og
	OSYuPKyVrwfHIhiqkeorCIMnWyUDFNO/Ck+EMLP0dnYUo2NUnjKOotS7Vq8DERXVmqbQKUjPx0Z
	ql4wHt7tGZo98sB0IZrJAJ5Cg/0kbRFXSluGGypFjzisUVmnGOL8dUYVoecdVenyoYp07x0QRMg
	2dI+DxvNvcat3NKg691QK1vQYrpJF+Ci8jOQvYx9ExTFaV1t+PJXomETxaX0SEJDVhWfbfgFjpJ
	r+GN9ld4JfMuqEA3If2oXfHguVZfoac1hweUmRoZMeeqpEixFkYjPnzwd9Con9WePyxQDfQziuD
	W2Sa9TNWsqadsvahDyOUQlzZqaRFEhsG5ajVJHxmEUYyn7cbbRDKR144TUkD/FJGmJExiQY0wUo
	15s0QrwhnBcmz24Fm0npQ4j5/Z/gPzqexGo+fWo4885ex57EfbBzy4M87QRtEViGVdBhBYd0pBa
	9rPfQBiug5cnK8yuMLo+JxTAp4BhEZAhOohYfitGvhiWc+3a5qUO3tK68TJv91YNR8Tg7/9HnUy
	+fxDJ0dHTyxPXTEBKrtInOSXuryrsI/Rg4+3ftzCZcQQtBEn1mkjmElIJJ6ekg==
X-Received: by 2002:a05:6000:41d3:b0:4ec:2bfa:c4b2 with SMTP id ffacd0b85a97d-4f005f071fdmr41354571f8f.24.1798625578793;
        Wed, 30 Dec 2026 02:12:58 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm64133900f8f.37.2026.12.30.02.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:12:58 -0800 (PST)
Date: Wed, 30 Dec 2026 11:12:57 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azTZKV97fZa93FeN@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <azOARAprF9M7BUnp@tiehlicka>
 <20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
 <azTK3GA1F9AVwcYs@tiehlicka>
 <20261230020437.500495fe17cd3269d24bdbee@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230020437.500495fe17cd3269d24bdbee@linux-foundation.org>
X-Stat-Signature: jaw91ipamek1gn5ucemygebsy4j3cp56
X-Rspam-User:
X-Rspamd-Queue-Id: 3734E40006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798625580-886730
X-HE-Meta: U2FsdGVkX1/ftY5Fay7tR+etDiiTVJfoAvto9mSXxZcHZrJUyyX2G1vM7/hLVnEWZwhU2MNtQwKXXyatdQUv1WHDKE3nODpzwXir3ynijQXgFWpSYe3CPY+r2k7weHp/+/DU8bkxuUOsKnOnCOnW07N2fy1GjxGfXpupZhRXPL2sVfIdl3fh95GoZMNybbcH1IuXm0CBR9iAaNPBmutq/q0DIt/5wa4n4xdVA+oDoZXPcbw0zhxnbhxRBfTgETLHIytKuZeWp0uvrVnN3MsZw/4YgOEwjMm7VlJcOAblieYKos8HC8obro18ggUlefZu2fMr488UY20K6YZ+X4SD8gypPCQ1RwpUN4DQm0q//zvfcy0fK5Oz7sHFrebtIeC1KDQKCm5Nw9iCKLmyMouKz8a38TdMjBY2AkFY4N8QYRnP/tFcYEbCJet///6tVUtxGx1LO4w+CRaS93btThqCdcJQt7RfqcOvnaMLrs8yR66/65msBMBLZjnY4DV3kVC1/Xz2IXtFOjy4p27Bgrb2xHb3+mTMHBvHT2qhE5vBQ8M9uM3Gz7xLCiuF48fFiAWWBJBvr7wD9u/P2tsmwB4A073QOvrgJ15VqhIevg3emMZ7CCT+Ft4sQvjR722otgSREjZ9bnOTuHO5ORJmjNumCpTj1Uvi3ST4knKfpgiQHgV76TbyH+WjI1trWpdCA8t2Vt8p95a8Qqliy6eZo7Wd6sh046/7gmKwtmzif7+puyKR3EjFWcXL+YkNFvw1A18OZkUw5lkJqoYa8+yCYRFIf8v5AMj1MT/qlgGNBH9zyhRe+lXXouWAuQ/zVyksewhdE4fvd4PdnlMFNInP24+ogFPXiGWzvEV1Z4ibsxA1AiCYO6TgRlMZoqgUNP8CWlHJDSSmgtznJ/sYwVAO7SZXnOxhBK1a9yOj2+hOxCasvsPYkH4QKS7eG4uRZBaWfuWmabPRr+iSWksJRmuY81J
 UqZkFB7b
 Bv6clUBIP5FPXg4V0Zss6fJRk636s+JdHWBqPtnyVmSq/FW4CYxV0t5u/+zWpg2IMOLVp8Y4ZPYcYXx+nVf+tsCi2t3m7AcnMNfZVFEKyPl+W36sR+AUQYz7WqL+IG0onLLqSTAv9PuaszaS/3gIx3dAhphhhQ3q9Ng7TMbagr5xEixHyzVLzOCC3RXgWRWSkRLmHXBwsXNc4sQx2l65vVOWhVMmpfcg1zIiI5Orf4dr8COxYABB6Q4llvU49N1Wc7CigNlkYDRjmsJRWEOP2pTuV+P0bmxohRJ8PikgtmCilMNv8hZFbBACjXlF1JDy9BebjIANLVkeNqcCdg94GoR7cWGIZPzRbA1/nMi9faezI0oGzdHIb52khQdlPcEZiJGdBESk8bbA42AfQcnY4whoCMJnDRobxDDIJ76PGJg4gSMYFzwt57+jqzN8/4vwMnDl+ahHdXAMENqRGmmFaJfUlzdqHpa+z0TG+0Tn8qfAjdrav0CxjqvRgnjqn09+JaHpJmnNekqPG3feSsJQxDBmv++3yTWelcZ7yi/+D+uhjFvOCpPd5m+i/IwRRl/x26Jy0RUIYGMOp0Do=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 30-12-26 02:04:37, Andrew Morton wrote:
[...]
> > > I reproduced Robert's oom-killage and when looking for a minimal
> > > backportable fix I came up with the below patch.
> > 
> > Minimum backportable fix would be
> > MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT)
> > sugested by Robert.
> 
> The reason I didn't do this is that it's too global -
> MEMCG_CHARGE_BATCH has acquired a bunch of different uses.

Yes, but they were mostly tailored to the caching itself.

> On a 64k-page kernel this would also reduce the thresholds for
> flushing memcg statistics by a factor of 16, reduce the amount of
> reclaim attempted by high_work_func() by a factor of 16 and alter
> both the frequency and the calculation of memory.high throttling.

Yes, this is an example where flushing was tailored to the caching.
I cannot really tell what kind of effect splitting them would have.
So even if we want/need to separate those I would rather make those
change on top rathe than separate them right away.

> In particular, calculate_high_delay() does
> 
>         return penalty_jiffies * nr_pages / MEMCG_CHARGE_BATCH;
> 
> Some of these accidental changes might be desirable, but for a quickfix
> we should separate those out - changing only the charge caching is the
> more conservative backportable thing.
> 
> > Now making caching more dynamic is certainly a noble goal. It certainly
> > makes more sense to cache aggressively when we are far from the limit
> > and the limit is large. I would much rather wait for Joshua pcp move to
> > page_counter first though. If merged that will change things
> > considerably.
> 
> Agree.  I wasn't planning on getting into dynamic sizing.
> 
> I have a 3-patch series (2 are cc:stable, one kinda gratuitous), doing
> final (lol) testing at present.  I'll get these out rsn, promise.

Sorry, our emails crossed and I have already sent 3 patches to address
other feedback from your review.

> Geeze there are a lot of issues in there :( Every time I fix one, 2-3
> more pop up, many quite serious.  I have another 10-patch series which
> fixes ~8 of the ~16 issues I've found.  Again, rsn,

Yes, there are quite some tech dept lurking there. There is a big pile
of issues in memcg/memcg-v1 we are goging go through early next year.
-- 
Michal Hocko
SUSE Labs

