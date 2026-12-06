Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2515B606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 06:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=G4m5Dw1n
Received: by kanga.kvack.org (Postfix)
	id 1EA6F6B00EF; Sun,  6 Dec 2026 01:06:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 19B706B05B1; Sun,  6 Dec 2026 01:06:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 063006B05B2; Sun,  6 Dec 2026 01:06:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C389A6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:06:32 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E734880380
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:06:31 +0000 (UTC)
X-FDA: 85512523782.26.2342F29
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf31.hostedemail.com (Postfix) with ESMTP id 22AC320005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:06:30 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=G4m5Dw1n;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.176 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796537190;
	b=RSlMvGwF9MBAF6o9nWhA/MAI8uW7LeUQgozVYdRrenI/vXXkRvYoctJEGzBlkLmjDyTMJL
	mnrb1mVNVELDxK4Xj9pzCiJCHI2ClkOXkQXrD4YNcYLrm0vHhOmcY2LvxmHkOTtyQJCzIn
	DcSvq4Wpc2qq1LyhjXmNcp4g3FMnrnw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796537190;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V6mOcTrMyo+qFJrHYt17LhPMtt8MBkd7TxL8D6khYas=;
	b=2GhIiMR8ZeSOX9IWPJaZeFjxjcovraBaL37vJJFyn+hLsJgzpnrvbVMh3r2Aq6oMLL8Xn3
	WJ/rPz0EyXtCYVRXty0fjy7B7MrLtjwZE/3bju6+iCzmzTAE7QgcpPQjgW9e5SrO3AS7Tk
	zXWE0ooRWy3WPOQt0wk1nX/oq+LeSDo=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=G4m5Dw1n;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.176 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso3342563eec.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 22:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796537189; x=1797141989; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V6mOcTrMyo+qFJrHYt17LhPMtt8MBkd7TxL8D6khYas=;
        b=G4m5Dw1n7NhE0mjO1VyrseMMiD1KzM4ClgvMaqqAd2We/YuIfkvKLGV0PyRmckJcfP
         zMYesj0p3CNtRGeUWpGbQbPLQ+ShY+Ii+M1AAxjEjUIXtxhL/Gr/pPvavY8TKVxb9xow
         BeLjSRdHdGqNMDnd/YYQxp1pjuWF5PbaRCOgE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796537189; x=1797141989;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6mOcTrMyo+qFJrHYt17LhPMtt8MBkd7TxL8D6khYas=;
        b=Rnb3EmF6v3B8NjLhhdNCMXfoZgdqbXOx0o8l9ofIlIzuUV2ejcs6nDtB38Yd9grUag
         6F5vukQB0abjT5olz+q6CMLCeBRoeest1v/8k+a8nAl5JasbvmzmwiXprGZQ28XcNfM1
         M+DAOgNz9ou5JpAxjsdiZOdk1k9i7vQYnFkja+ky4u0bZYJyB8gdkFk084/wDDSVu4QZ
         UCK8WXAhdLBNWAzLtZHsb5cLzwSRJaBP8xJSQiGYl3qHE2hauEkuzU7CxCb3qL2umpq/
         oo1sMSzSTqMr7jeDAlJlXnewbJ1TJtXAxMinzWEG1LMA8eBFT1Wg1savy22ob2O1BPuH
         1U3A==
X-Forwarded-Encrypted: i=1; AL+hErECDnowRgZta5iAOhAO6imnzQlnB5ukKusltRgbMvbbOLopgluZHvvsLtAufS0AyN7THcKJkCRr5g==@kvack.org
X-Gm-Message-State: APuU4Z+Wg4o6KJUVxzCSIOJs+FaNI5pNM/3J0UD15vV/dUSNVXe8m0J9
	5FWbd2yipvpkX6Wpk+iOEEpE2nxgta+X0EP4RzSUKaNsi+4fv37wL0eFe35YuH6ROg==
X-Gm-Gg: AZFdTZedXmJbOBw8uc6jTuOhTVyaEHWsunK6aAC+xiNbrsmzq6Quk1INNd0WW2EomdP
	bEzDCpGn556thPOE+MS8KWfWxUEcWl+pCBDrd9f0sZPeEe4g9P4EH/gdLTmAB+Su9j9WVWlP0vZ
	IosXWCmRIJlEv7uEkJYyxsxzMF8S9+wECpeux5EapO4QveIROykmLKtFLI1Tcr9woqTqQKA5Pm4
	hvcIhJtnIGekcZE88EpJdNB0ba16e9tHgnfWh9oHOW4bMp2X5KSzIqQrh8m0su/tzBE84zGBstr
	a95SQexj3vD7FBYFm510PL5wYuQwk3OoE6b3j8ROctH73jrbUh6MNJhHr3vecol8Xgr80E46xkA
	VPKRyLwA4d36QajRiTCQCrnLX/NH+JBGr+x2oy4uIUsY3ZhVBG7pJX7qoXm/2OW20sIzVEKj58X
	tXjl/qT33Rm3sB7trvw9ah37w9/wfYPOUxqttLruM1uO9RgeGvwoJh0BezsXQCWHhUJ6FWA8vf1
	mvC8j+2jirCk3b7nWBAc6QyuUlJ+OxBwa1c5t8bCeb6gVOEWk0Wasx97duEiky6esB3TURTRkjP
	6J1YVFSZ0cKTmfRFsvjsJ6AS9QvNm6uGgdzTYz9zNVgNA0tYmJpARLHDRUneKfB8iOfy
X-Received: by 2002:a05:7022:e80d:b0:1b2:41af:c21c with SMTP id a92af1059eb24-1b5d711b4d7mr8961892c88.39.1796537188744;
        Sat, 05 Dec 2026 22:06:28 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm20528017c88.11.2026.12.05.22.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:06:28 -0800 (PST)
Date: Sun, 6 Dec 2026 15:06:23 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH 3/4] zsmalloc: add deferred threshold compaction
Message-ID: <axT6b0lHm44DuS7D@google.com>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
 <20261203101411.3609533-4-senozhatsky@chromium.org>
 <sashiko-outbox-249581@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-249581@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 22AC320005
X-Stat-Signature: recb637eonz1cn9fasoud9cz67qp7bto
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796537189-395661
X-HE-Meta: U2FsdGVkX1+0LV5UtXgdp+ElGdfj8pIsV16dE/VzDjMSgQsak5Zr7iAI1refQL8LRx+onHp8rYmEFfOBVl9zMeRnnaxQ+PHJYNt1amdzhTJ36WL7jWkxlRefGhLse3VfJU1pU5mv3qqRyQwuGyVSbu/ELt5uG2uU3dpK6aHcyZiGJQiheiinNWY7uKmVkEOfGXw7CLu/4Nv+UWk5+UT6HfD7X4aIzfTKlsijFgbwrFFyqqMpdBUtzwDk8i/QZT+ELVzTIum99i7kAFGWJ9uoxhFxRZ4dGrsK+Daju5Hi/TtB7hXml7QySKkMJ0QD0xsjJfQREm2wwP9NGDSbmQ7dWCWyHjs3NMdsv5lVGlFpMeZGrxQvc1gcoLqoodOGEVSw1cxvmsD1Mm5F+FUq99aS+aJSp2+wTVgE66buAc/yD7rEEB0rZ0VdgGURfPWCyzqJPosueBJAkIf3eBbsSc4lUF137J/LBhhJYnH7z0MEihqnv+VnC4lk8dJpCm99GsIkigpMnu7M5h8l00KvuvLTV+jf4g1m4f76uenIPIJ1tRlRsbCgiPlPMKsDX8eYkAM97AmU53voUIvSAK2yG4jqMiw6LuuULAvCQ7qgnyylBSxx3Ujp0FRNG0SqHa2tzgqvkh+dOMYsV95RuBz9tI59E557WrPurDhhIVuZO5M7q6d1hOWTuNSBDz5Nj0bxvMQ5CSs4YSjjjK21x+Fy9uf3d+ZIHlGHcPW5LzcfYc5sLbospWvSBkTwf4bT1ykgsNV6wylwVbJrNakrtfK8Vc7lrDadfLXFdxnYe4lF5jdq3oiye+u5MARe8ET2e2VtMCNlNiYA8M5yPrskSddbMuW9FEtO6Y7kvQBwEK7jUXqA3UmPvIqes//FrwMCuQgYu/6E+XEauRjeSCDBeiT7p1mO842bEnsgif5zToX6rn6X2eZ1n3jtUcsSqP2hgHuydDRx8VeIHEUJTvaoWnaJPYS
 mI6EEWXH
 O/k+wtzZ+nMnmbsR3pKW9ZQ+B2wHm5Cd1SeJmN2FYDGelYHZNtarKyEwDJjOa5SDiP5oXoD8hisyQthSGFx3556ZTuFFU9kuWhk3cnXT+/oiGfdA9lwkiguxA07gAwb+hFE/+aFWn09p3VdneZJU56PhqVk7FRL4VNB1q9FTISvjROYe5SA5Gx1JxekqpvLgE52BhDQxC/gOILne4ATcCC2dfm0Q6JBRyJbP1lRIulZ/VUDmvEqlJgV4uVAEb2bfTK4e7+Wh8y207oH3YMAzv4xUzdsMPiIGAksxkW/1JXco+Cq9YQapfh/SdZacFUaNrZtbuIBCfcXpyob5Zlx8Xxuhfcl+yu0eyeI/SuHCvCeIHawYvxPc1QvnVNF+7VgV9uOKxzTgVdMn+0ehcw3bXNc9yDfrzg8eoXWQHdv4jqQWII2616P49pjg2MufT52oSzrLZz0isX8/TY8g5yhuKFWxPpGduP1CtNDEt3ccXsNdI0koW3Tv75YyfPY7QpEHxy2vLHCBx7EuaSB9XdCBvXYI1eDCAuSPSA2ReDP1h2wDBpplpD/zD9eRhUswe+rc9q62f1Hqxw3DoqPXzH77vd1y0hrjCMZpycA6wCqK33gje3vwuDDgjx6qclo9xfvyZCUV0WT93687xeQN87QswNfUIzsnghnEh8j8Sqcm2hCx+p9o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/04 10:14), sashiko-bot@kernel.org wrote:
> > diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> > index c0bad8214853f..6c9211d1fae09 100644
> > --- a/mm/zsmalloc.c
> > +++ b/mm/zsmalloc.c
> 
> [ ... ]
> 
> > @@ -276,6 +278,8 @@ struct zs_pool {
> >  	struct zs_pool_stats stats;
> >  
> >  	struct dentry *stat_dentry;
> > +	unsigned int compact_threshold;
> > +	struct delayed_work compact_work;
> >  #ifdef CONFIG_COMPACTION
> >  	struct work_struct free_work;
> >  #endif
> 
> [Severity: Medium]
> Can placing compact_threshold and compact_work here cause cacheline false
> sharing with pages_allocated on 64-bit 8K, 16K, and 64K page kernels?
> 
> On those configurations ZS_SIZE_CLASSES is 256 (8K) or 257 (16K/64K),
> putting pages_allocated, compact_threshold, and compact_work.work.data in
> the same 64-byte cacheline (offsets 2048..2111).
> 
> Every partial zs_free() now reads compact_threshold and
> compact_work.work.data via maybe_schedule_compact(), bouncing that
> cacheline against concurrent atomic updates to pages_allocated in
> zs_store() and full-zspage zs_free() even when compact_threshold is 0.
> 
> Aligning compact_threshold and compact_work (or pages_allocated) to a
> separate cacheline would avoid the contention.

Ditto.  These claims better be supported by evidence.
I can run some benchmarks

> 
> [ ... ]
> 
> > @@ -1498,6 +1505,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
> >  		__free_zspage_lockless(zspage_to_free);
> >  		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
> >  	}
> > +
> > +	/* Created a hole in a partial zspage, check if compaction is needed */
> > +	if (fullness != ZS_INUSE_RATIO_0)
> > +		maybe_schedule_compact(pool, class);
> >  }
> 
> [Severity: Medium]
> Can skipping maybe_schedule_compact() when fullness == ZS_INUSE_RATIO_0
> leave pool fragmentation above compact_threshold indefinitely?
> 
> async_compact_pool() checks the pool-wide ratio pages_to_free * 100 >=
> total_pages * threshold, so freeing whole zspages shrinks total_pages and
> can push existing waste in other classes above the threshold.
> 
> If fragmented non-huge classes sit below 5% alongside many huge-class
> objects (objs_per_zspage == 1), freeing the huge objects always hits
> ZS_INUSE_RATIO_0 and never queues compact_work; maybe_schedule_compact()
> only checks the freed class anyway, stranding pages until a partial free.

No.  Release of a whole zspage is not considered a fragmentation event.

> [ ... ]
> 
> > +int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
> > +{
> > +	if (WARN_ON_ONCE(threshold >= 100))
> > +		return -EINVAL;
> > +
> > +	WRITE_ONCE(pool->compact_threshold, threshold);
> > +	if (!threshold)
> > +		cancel_delayed_work_sync(&pool->compact_work);
> > +	return 0;
> > +}
> 
> [Severity: Medium]
> Should zs_set_compact_threshold() schedule compact_work when enabling or
> lowering threshold on an already-fragmented pool?
> 
> Because maybe_schedule_compact() is only called from partial zs_free(),
> enabling deferred compaction (0 to non-zero) or tightening the threshold
> on an idle pool leaves existing fragmentation above the new threshold
> indefinitely until a future partial free happens.

I'd say no.  There is an exported API to trigger a compaction right
after threshold adjustment.

> > +EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
> 
> [Severity: Low]
> Should zs_set_compact_threshold() have a kernel-doc comment documenting
> its parameter semantics (0 disables, 1..99 is the pool-wide percentage,
> >= 100 returns -EINVAL) and its sleeping contract?
> 
> When threshold is 0, cancel_delayed_work_sync() sleeps and cannot be
> called from atomic context or while holding locks taken by
> async_compact_pool().  The commit message also omits the new
> zs_set_compact_threshold() API and ZS_DEFAULT_COMPACT_THRESHOLD constant.

Maybe.

