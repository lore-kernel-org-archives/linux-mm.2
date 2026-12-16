Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37A7B606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 02:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlXgGxKL
Received: by kanga.kvack.org (Postfix)
	id 10ADC6B05B1; Tue, 15 Dec 2026 21:52:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BC556B05B2; Tue, 15 Dec 2026 21:52:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC7466B05B3; Tue, 15 Dec 2026 21:52:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BFD406B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:52:42 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0DDB6160E5C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:52:42 +0000 (UTC)
X-FDA: 85548323364.29.EC17674
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3140240009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:52:40 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dlXgGxKL;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797389560;
	b=qFRNip4uDayvrEoZgkEhqDNMpAIV28rO2f0C1wa3Lc+6K7U2GvvD6FYnL52vBLbMuUOnq7
	gSx/3pXCqB+PUHWgQpDmgDVOaY0BE0Aya/QI0/kZc/PGk/kgxm7r31kWjRnrxt5HypIAJ0
	8ltlwndVNOkD2dvSdj/QupPitg7FS2Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797389560;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RbXLRl54FGT2KDcsggAUXGpW0dJw8Y5/JwYtBdGZK5Y=;
	b=JP2Bc9L0YF/O9ColIoUfrPSHzmG5G+2VRiSimLTeRxtwOGDmwF9HCvHaoQWO6zeDvYnkt8
	UCTf67YabUzbJ9dov+DMVvK6N4t7b34dfcYwVa8igU7U4+k2VCSt35jScZQB5ecVCrLgwi
	byN2d30Gnf32JJF1OBhXkUsI13WbAa4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dlXgGxKL;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f045b921caso9040745ad.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797389559; x=1797994359; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbXLRl54FGT2KDcsggAUXGpW0dJw8Y5/JwYtBdGZK5Y=;
        b=dlXgGxKLyZbE/ZbDh5ABx2bHnJseboHQjQEn7BQR3GVCZnxzzSfnXMMi5X1mVkGz2S
         tV9m5gmB1b8gisBcNRDPTUR4+gc+s7MartL5WKkA8opn0sK4+EiYqdEdZX3D+nZybnZA
         dxS3MD/BPgBFTkUaekWWt75leDXfnH+6rUqtFt8rgaUVXKIoxHXPtf7QgkerxviKrVvE
         mb2pvbt5Ina/RUAzhYPLRvOuQLIeDh6KdEeHCg88uMg4RlhZEHYsuH31zl3rTRYJt1SA
         h2WSj6xjyIeLfcWyIFVJ7pzy86N53x5E9T530gimPDCtEZlH6pb0gil8h3f/yt1nxoKz
         ERQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797389559; x=1797994359;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbXLRl54FGT2KDcsggAUXGpW0dJw8Y5/JwYtBdGZK5Y=;
        b=VoCau4KIqJVs0A/HlJ3TDJU911riKGxX2QMS3LEjanDdlR+4NDXav8Bf+VmWmRJM4V
         D6QdBipvXkQ1QaFnf+ya0QFCAZTKm+eWKr+7NGvZsA4m4Hd+KknBCGBumg2y6WXmmLSk
         B7urTDeUUA4TQtH8zZX/YVxHLYQWv+ucNWQZf97ReKW23pKuMnO08wnHdSKOPP88qPu4
         rFdOTmQrNzwBRIoKsNv/Uauv+QHpoyiIveGlkI+F3G+RcyGF5r5mi0eDh5DEMvopmDOw
         +pVb4cyX0+4YdRaE18vf9mDh33g9SaGentTRQt++r7DztfFy/joxkNazqmbv1ZpNLkUR
         BxdQ==
X-Forwarded-Encrypted: i=1; AL+hErF1sE8fAc6mnFQZUOprw3WOMBaDb0JAUFg794Xc1J+n4Tz0E1Qq3jGmtu9ppJcwDS5s1Xt91pLnzg==@kvack.org
X-Gm-Message-State: AB4q+uGCxzc70pf+xPukzmryWFyf+kI+YQ2/VHPF/6IgT9lEbBqYTeX2
	YLTgju3XR6WpFD2tto2G/ibB3DFQaLUs2KjO0cdjvDWG4WkbtYWZprO/
X-Gm-Gg: AZFdTZfH4VaPPESZAXf3Q9PKK3Hb6DFGDuAhslSlqbTKbjiAsCAxyoEY444t1yrw4Qp
	hkih442AXJs1MYh/gPSJN5pyrSEVcmXQWSdVjlocWml0KOFMwHrEPvJPEkDGWSLEC21W4rfHHxf
	O75Lfae+QFAsm7/hR9bnkSS4fkqAmg10STRLW1vpYKTn/kpMUNx38syzcQ5uVY3kolaBynq/C7g
	c53Vt5oQMJJr2g7b5/YVMNpU1t02+Ywg7rCBX8lxUK5SblDFT9God1vOVjFoftYDcrrM/nU6Xtu
	6cI2d4ppOis7axdH0tIm+amn/UgRW/xEf21K+Yl+X4iz+1w15ghCg2luZH5KGfQk547rBGWx+SG
	yfCfAzX1Q4RRR2/+FzmqP9mzY15hU4Ft7rXPrA/kCN/Z0qtp6NdunRoM52/ydygaz3mVGgFBWol
	0u9sFWbazzGJm5ZN5a0au4T4ZFD6OKtRwtWCLQlxeh6D8+PPds4tGM7sGo70W9oemRdEbwLiVl9
	iPyKXqBfVf8UPY7vp5vO22voEBlcjrJmp+F08b8clKs862lXlwYZpHrUyH/LKfTjnDP0cfYH9Gp
	+WB4e8ZnapP0kxcirR3J0fM92plb1JpV9etUQexWWetmw7Qn6r6IqyD2N+6GvyimZPZhzZGuwCC
	vZCjPkI2Iyn7FOei5loQPDv0wxB8=
X-Received: by 2002:a17:903:2ce:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f5212cc52dmr8911285ad.39.1797389558700;
        Tue, 15 Dec 2026 18:52:38 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d02sm31357045ad.32.2026.12.15.18.52.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:52:38 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>,
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>,
	hannes@cmpxchg.org,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: Re: [PATCH v4 0/8] Batched zswap_store() framework with compression batching
Date: Wed, 16 Dec 2026 10:51:33 +0800
Message-ID: <20261216025221.14837-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com>
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com> <CAKEwX=MLrDn55wmVKKba5=PcU+qFpkEbMmN2SjGTfTBiFKX8cw@mail.gmail.com> <awXr6iHBR54wBB05@google.com> <179732683649.64448.17440753114125554794@gmail.com> <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3140240009
X-Stat-Signature: kdatq31yjmayjkgfijmu55kf6w1dfuao
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797389560-178619
X-HE-Meta: U2FsdGVkX19ABkOhKB0zekUl5VC8jRajIl3MVUqvbrLTJrXFqJs9sR65WelryL3ylvMrL33sCn6Ljn1i0cPjl9JkUWCWhKiWcYim4z2bE83MxDA19blqyUSBPcHkoeS0Z0U9tR1sh7jgxHgyBDC4lxSMUEC7CRcM1WFaNP5UHSFOFuEKr0HK+aq+XpIGaqjrmDZhWEbXwB8YKpbxwL+evETu1pByHMe06sw/rXrGlceYDgPmZp9OwNh8zKdAhf7nqglg6WQf+DwpfRUEEV2DZWeCu2ij3fVcD60eIc4A6zRLUP7hv9ED/K4fE5rVg4dmp+vrtpzal5PzIOpkRIyasIZu5doChVknIWjevhiE7YMk1RIWjARdGBfxwkfyiFGaXMA5eOUaxh3OO+HlhsjdQWjPfC4Bf5+U8n+nwQJO51jz2Vd8ajB8okZbT9nRDsrN246M2FrM6r/Jp8UyqzEiCmT4Vcl/fzCYir8tHenTSuRcb30wh/HfSrYWkAJqtdXwET9m5uMEgpeAuSrZu+mpMazCj83ii1+aLJWjBxErNsBdEnDxMguMg4CaH9gcYPlKJx0maZlmDGiwLSKekcBxUAihiPFGsxws/atCQyjKEA1M3GT6zxpKSKkAZQRlUdVhOS/sZC8PUpAGR2CNoFzDF9w+IcbGpnKZtZZ70YeOjCetxo/TIqoGscXsEmyL257mWqBvFwvGjCljioYeep7ZtuGklF0BRoopkZr+4zlGG5GmmgDr6dVvNMKWhNl1vwutxAJIcPxgA2l1bmtJjHTSDA/nJy6xcKlysYkp+xxsdEsGQz7OoeFLZC0gfJ409cq5nT3DILwhECsox7pAeBXuqQ9PcQtxjaBmU8RICyaBPRusc7uhgxBrgoIxfFqinwmIe/Q3xPp2JVpU4Syr5mvwrrP71idXIRMIoYZtimQYjjjTq8YRDXYOXDHJjTb6cY+jPAHzdgJV3J5NvIX85HM
 HGszTI41
 gHFJnD/gYUFXBLuI1XYCA7VwQm+HQbGuld03VcKrcFx+OhTkEgqXypHugb26XrUzJ+j9J+afgHUC9sKe9jr34cpOU1/0TulFWHZrgdA0NXjZoXmi/zNM8SjwQM1OpfEitI9zuaFXDZM7/aikdmZpJB+2Uk0Fkyuh8wgWM2WR221aLG/befky89FLDME9fFC8GOx185KRACSsAHRRRH7JD8MsWDZ+sGwXsxlO2QVeGvCfnP2N6BZTILDMEU6rvfCIGoBYc0+2+JBve73W6TtfR9Zd0Qd9pIdbGK+jpOVUV7qtydjj7PZamk/4LrD7l3YvkJjEwHFaXqXMc/joE439WJRvoN82Lapw+JAYmtLUpQz1W2ZGZodomZplrQKdAq4HVRhzDnrvlfsYfK6mml2zQtnSQrch1yb2YYC0uuYZ3D2C8ugSMobvskcXmT2Vb/3rxUcalxwRDl6wf2f5ukwY3L759982PL8YsIuhrY2BObowtfn/Q1/55QK1OYKT6qy3n1eTFKna/RafpJh5fN4N/z3nA7fDYrEyenuqPCdhE8RIH+5tSyZWOCOqUF2J0iovpyhGiht5d6D0JZfd33ACImbw5x3JBk/AuFCtkmJ3TRXq3YgwzX7tzPacqh3EaH2/dMAJ1vTO4ioU80+lp+WYC1SkWFlAOZB7FoeJVrCKXwvx2ssZtJBNk/0jauQdmMmQHbvDgfCxEwyL/9pU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry,

On Tue, Dec 15, 2026 at 11:24:29AM -0800, Yosry Ahmed wrote:
> It would be interesting to see how real data from production workloads
> is disturbed across classes.

I suspect sandboxes running similar workloads often have anonymous
pages with similar data layouts. With zstd, those pages can compress
to similar sizes and put a lot of pressure on one class->lock.

I'll work with our sandbox teams to test this on production workloads
and compare the distribution of objects with contention per class.

> Do you mean collect the data statically, or dynamically shard classes
> at runtime?

I initially thought picking one class to shard at pool creation would
be enough. That's what my prototype does today.

What changed my mind was a test where four classes each held about a
quarter of the objects. The 1568-byte class accounted for 42% of the
sampled lock acquisition time during reclaim. During refaults, the
816-byte class took the largest share at 50%.

So yes, I'd like to explore adjusting the number of shards at runtime
based on sustained contention on each class.

> [...] However, sharding classes like that will often come
> with fragmentation so we need to take that into consideration.

I did see extra fragmentation. For the 288-byte class I mentioned
earlier, four shards used 40 KiB more than the minimum needed to pack
the same objects into one unsharded class. That's just after the
initial fill.

In a separate test with the 32-byte class, I started with 131,072
objects and repeatedly faulted half of them back in and swapped them
out again. On the 12th pass, with 65,536 objects still in zram, I got
these counts of 4 KiB pages (median of three runs).

                             1 shard   4 shards   Difference
Before compaction                822        953     +524 KiB
After explicit compaction        512        514       +8 KiB

The gap varied with the access pattern. Across all 12 passes, the
median at half occupancy was 1,024 pages in both cases. I haven't
measured the latency cost of compaction yet.

> [...] I would honestly
> start by looking into the current locking schemes and if they can be
> changed or optimized to get similar results without sharding.

That makes sense. I'll look at the critical sections in zs_store()
and zs_free() first and see how much we can gain without sharding.

I'll share what I find as I go, including any early results from the
sandbox tests. I'd be happy to compare notes with you and Sergey
anytime.

Thanks,
Lian

