Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64311606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UpW8+qTS
Received: by kanga.kvack.org (Postfix)
	id 69ECF6B05B9; Mon,  7 Dec 2026 04:50:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6753E6B05BA; Mon,  7 Dec 2026 04:50:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58C366B05BB; Mon,  7 Dec 2026 04:50:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 273A36B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:50:10 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B5BBDA865E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:50:09 +0000 (UTC)
X-FDA: 85516716138.17.A79EA6D
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf27.hostedemail.com (Postfix) with ESMTP id D3E1C40009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:50:07 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=UpW8+qTS;
	spf=pass (imf27.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.176 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796637008;
	b=nsKjlljE2zfCuSdXegAbRKn2vnJVHRHYFeWYnR4FP+JaTLtToBDW7qrbdqj5XiDTQnZQ0q
	QjBLGu7X3SU1k8fRSw8tW9E1KXFRiey07O2Nj3fATrivs2jNpgeTwMbL1FNnGcfcGl6UaF
	v6TVA7nzF/kOEaA02RW/bRUW0Ky0gqs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796637008;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zpJcmk0rVQkpRBe2jK2BRV/GIBusr4WPkjtHZmLVz4E=;
	b=dq0R/pmzeWGi6oDGSntuPrcJYPH34qEDaCuJzv2pgrdtoX3u6oupfA34DRLKjPLnWWRfwS
	f1uXXyzLQMMXJUBTZmMcjTAW0B6gZlXl8RRUpAYBm7m52wlAl2Gqrsxle1klzgHsrXiMt1
	Ur77pchryZh9TewhStumHXF6XMbWkHk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=UpW8+qTS;
	spf=pass (imf27.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.176 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so5047773eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 01:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796637007; x=1797241807; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zpJcmk0rVQkpRBe2jK2BRV/GIBusr4WPkjtHZmLVz4E=;
        b=UpW8+qTSPYvqPVlIAS6O3mengc3EYocNS5yQGSE/SehDrvaA5Sb7ktKLj8RW+Cfnf7
         NI6q+fKrLs4/5a/cxNDz6F+EHOQnspu6LDltk7RUgj1CR8lRWuV84I/LbIFS/BqIGufE
         75Pi7mCpOdvbtwOxc5hriZTBi1wg91enYNUMg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637007; x=1797241807;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpJcmk0rVQkpRBe2jK2BRV/GIBusr4WPkjtHZmLVz4E=;
        b=phYHf3ZkVt1J+e5SlTWTfrmfVRXmtENcFa8TUaeWljRrGJ+UOFt4IEs7BUNyRILAl9
         11zczGHLI4WG+otg+A0h3G/PGCJAhTmAKokAW9X9CcAQZYeRf/NNYzgimtxFpNAN2dhv
         hlTwIw9PjZHr38STxpux2ZXbfuqm+i7deEcv2PcqgjP3rpE3u2WEFXAU1pBIIBifb0hy
         T6R0rbpdgdg899oZTjac0OPzHBrzXNIARmHPU9nQzy9SwRvUEPe7HjsI5fj4rtrRKfvz
         UyVqNT1hdALy8Zv1WTxsBjvj1Ro0aIAjMUpMld3GfCnIoZYAEP01P0dk1f+jGsnLQ987
         Oc+A==
X-Forwarded-Encrypted: i=1; AL+hErFniKDyfadM4MSf/lmkpEXejL6VrryKUTL/M9h5EPVTqVgGzeyFzckRhzlJgxUIUIz35zTG/yxuUA==@kvack.org
X-Gm-Message-State: AB4q+uFcw8r9ERuxqGqRKeQF9rQvdpWd9e52WZOyGgbgv4752Ir4V/Dd
	nfeZ9Uta5D/WN4Kl0fhubrc0ic9c4BwdEvJJrnWWHZcSZTOKl+SzNauotr9v9PG0Hg==
X-Gm-Gg: AZFdTZdBBPDZuB7XWnhbZ0ch+YrPNc2ahHiFnUL6vOvp35o+cPQCvXuubHGugxpASwI
	RBmYRuXt2A0Nxfrke91eJXxlHMlLBwJWfK5SYwExaHrqsMIzcDYsrcfCvhSKYy+2Ylq20SCyXr5
	ITaTTZC6AnAeegN3JeMjwEoy0pHqKQENBCqSAWgEVeS2702IAnUzVl4oODCORs8u5V35S89A4NT
	oeOm0X1aQQ6bw4Jp1oC3A06g8eepMrvDpKwx1/tnrKVszKLFqgHMuP2HOQWlMncUy/q24BrpM68
	1zz7FNw1gB1TYi7GGnsrsaT8lyJ8F2WHmoDvZ+wZLYv32B0N6ekTNHPrivkky3S9cw0af0RUMHO
	ETQy/76CtMs0h3twlPzkkjMC3dR7FHcU7nc1g6rE0xebN4bBIuZWPyG6bHqp99ac3uu4ZmpmRTd
	Ha+ana31YnWekPGAcE3plKEB20i7d3fZCKd+8UOQM7fuJeVvygvgQD+wwabvhFazE1INAQa7tni
	IBwklbV1+IlbVzr2GdFqrXyQ/6Ks9K7c/MBYam2sLZ4D8KAtlwFAcZq2cfPytdv/ZRd0n3Ohsmo
	6x6z3DfrI3+3xSlWJI83IssKk2UnNj7ZqHLmmoMUq97hkGotF2gD2wzEJdQHATKED7AW
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr10025902eec.25.1796637006517;
        Mon, 07 Dec 2026 01:50:06 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm42456526eec.4.2026.12.07.01.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:50:06 -0800 (PST)
Date: Mon, 7 Dec 2026 18:50:01 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH v2 3/5] zsmalloc: add deferred threshold compaction
Message-ID: <axaA94JbzNofI_7f@google.com>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
 <20261206084905.2849666-4-senozhatsky@chromium.org>
 <sashiko-outbox-253625@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-253625@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D3E1C40009
X-Rspam-User:
X-Stat-Signature: w7zo3oyywcswu4dn941dtbs9dn7p9cs6
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796637007-908984
X-HE-Meta: U2FsdGVkX1+/H7LSZ2ont4ysIyzm37AmvTqj33zIPPPikc6vRQtWaROsEWzhUyX5AH4u7sNhLph9arKq9vZ5aOUbs1RCEgwlpZLCudA7MmDNszsNtDQS1VLAfAHX6L35s+lbZIbium5K6M7TIpmzm8FcX3BIdtxkZxWr0DGtJBtE7EvJsqWMc23n7fyaiLJZuO64ukiUP09+J+eU6YQkDcNY/TCIuIZgYl9RsN5uIEO/gEgeNo7ZkwzBRWY7hQlQaNhw928ljweqK+6LgRoN0S6ugZFetYGY9Q3BIe//b3tg/2HxiffX6NreHqAaoWEeUYoZM56ItFtMjeDXwIyO0FvPH0IL4KuJ+4yo78aVp+VL3lzXYS3N2yhfVEdKejvJtEj34TUdDalePMmGby4AoXb0meAyv83mXOfFQ1cidl796rfA+v2GJVe2ySucZ6YZa+bYbv3j2BaR5vc2DSvnjDcLOyr8SQURHlYesYtFQ44xvpAhshzVGwFs79UvaGX17BQXDAdpY6oY3/v3ykoiqjx3QONMdzjDuKXCCZKpJDpcBgScyaCPRgtxiSgABk2EwNntI+b58UMFbeYoFTlOTMj5KpNCyvkZx7mQLNn4GF2m45k4lEonT8mybHg8VyIDEDZPTLNtpI2+TFO/2mHMnsHcGxzfixZ35LsWvfJ9SMr0LR+SFQ+hoi2FNjDxZm+DGsycKUHnosLeLVOrZvDiZaMaiS/d+ZUrmPyK4zbSegHJOLdvg9iki8pido5XgEd+Wmd7xsDuGduT+bdQBk9zL8+pDSMct1TW+FmqxyQNxShKztMhAH81OfOOifkps/ptfElaqTuzNlyBdh4y6NydQcCdqbxqeCe32d7nr9qybg3xtVUYq41ofAYlIi069io3u0XVBLSW2eUYIZ6UHOUMzOOvc/qpRDbtMUoED+9BywzCWB3utqJSxQOPKJh6rusSVhBCol3F8NtFhNOpdIF
 mim4w05Q
 eDTkPmE01M043L35ORMHCmw4hnm5ybhUYozNogfDNU8r/kmh7L80k7i+KSksVCXUmwnJ7h/GICS1tL8AE0tLbBRZr4sqiHau0PYTL9TwuB9oM24vs5T8DyXBRLT53AQBkIsgPx3DbWPpMuRN9JrBNlJ5edB698TUEB10wBbLnM6pawy/ocb602Nq9bHNVKwFvsZIoHS1NpJKeNDqXzHX9PNCGwDTC4j0bSBEneS8z9CdZdDALh7+g1kStjMu3Zml6xiAdTvePiLXdgcMqwQpptiimT5aQ9yQjpYytjpXCb2QfPXxeCPJoTnQ5jjA5KGzGMbr1VB45pu0aYL2WcKQnVeYhnXYm6txK4CLCtrwC4EtQP/XNYQsSHupBd66+hqVKWmmcpLHryTp6e7aVn4k2w7MsXaYieArS72Iqk0TIvAuE7T1cb2dvVf0+jBiE4q7GpS8w6m2dnUF72Uiw1+IpbaZCHLH+xWYlPI3EH46IkJbuwPtWk7JNicWtiZAjHlCKEYWDtUZzVDTrwuAc3z9WQmfFThnD8+OxgCVc9blmt1Xk/8Q+YazYy/uC3NiObuzimooabkvlhWadsW0u3HGW2l0DpAT+PgbJDa2NGP9gya5qVADbdg2JhAj5Vb0FicAftscZipgv9+7O+DZLuWHLIxqnpUq/ejsc/MReMcckAVGf+w4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/07 08:49), sashiko-bot@kernel.org wrote:
> [ ... ]
> 
> > @@ -279,6 +281,8 @@ struct zs_pool {
> >  #ifdef CONFIG_COMPACTION
> >  	struct work_struct free_work;
> >  #endif
> > +	unsigned int compact_threshold;
> > +	struct delayed_work compact_work;
> >  	/* protect zspage migration/compaction */
> >  	rwlock_t lock;
> >  	atomic_t compaction_in_progress;
> 
> [Severity: Medium]
> Can compact_threshold and compact_work share a cacheline with
> pages_allocated on some configurations?
> 
> Every partial zs_free() now calls maybe_schedule_compact(), which reads
> pool->compact_threshold (even when disabled at 0) and
> pool->compact_work.work.data.  Meanwhile, concurrent zs_store() zspage
> allocations and full-zspage frees atomically dirty pool->pages_allocated.
> 
> On 64-bit ppc64le 64K kernels (128-byte cachelines, even with
> CONFIG_COMPACTION=y) or 64-bit 8K/16K/64K builds with CONFIG_COMPACTION=n,
> pages_allocated shares a cacheline with compact_threshold and
> compact_work.work.data, causing cacheline bouncing across CPUs.

oh my god...

> Separating compact_threshold from pages_allocated with
> ____cacheline_aligned_in_smp avoids this false sharing while keeping
> struct zs_pool within the same kmalloc-4k slab.
> 
> [ ... ]
> 
> > +static void init_deferred_compact(struct zs_pool *pool)
> > +{
> > +	INIT_DELAYED_WORK(&pool->compact_work, async_compact_pool);
> > +	pool->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
> > +}
> 
> [Severity: Medium]
> Does enabling deferred compaction by default cause compaction to run during
> zram teardown in zram_meta_free()?
> 
> zram_meta_free() frees every slot via slot_free() -> zs_free() before
> calling zs_destroy_pool().  If recent writes or discards (such as
> unmounting a filesystem) left pool->compact_work armed, the bulk frees
> punch holes across size classes and push reclaimable pages past 5%.
> 
> When compact_work fires mid-teardown, async_compact_pool() runs
> zs_compact(), migrating objects that are being freed and contending with
> zs_free() on class->lock.
> 
> On 64-bit builds, zs_free() does not take pool->lock, so
> rwlock_is_contended(&pool->lock) in __zs_compact() never yields
> class->lock.  zs_destroy_pool() then blocks in
> cancel_delayed_work_sync(&pool->compact_work) until compaction finishes.
> 
> Calling zs_set_compact_threshold(zram->mem_pool, 0) at the start of
> zram_meta_free() before the slot_free() loop avoids compacting a pool
> that is being destroyed.

Not an UAF.  But I guess zs_set_compact_threshold(zram->mem_pool, 0)
makes sense,

