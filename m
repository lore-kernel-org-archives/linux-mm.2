Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F53D606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WSPy7Yhd
Received: by kanga.kvack.org (Postfix)
	id 6B9946B05D3; Wed,  2 Dec 2026 03:14:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 669CC6B05D4; Wed,  2 Dec 2026 03:14:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 580136B0605; Wed,  2 Dec 2026 03:14:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2BF456B05D3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:14:23 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BA2EDA021C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:14:22 +0000 (UTC)
X-FDA: 85498330764.19.ABF5374
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	by imf21.hostedemail.com (Postfix) with ESMTP id E20521C0008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:14:20 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=WSPy7Yhd;
	spf=pass (imf21.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.210.176 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796199261;
	b=xANjcHAKcFurTFF6KARJmGepAxLv0a+A9/qddfu82AgtGmSknnIyWtijxexQid8ISo792o
	E748WgzpviHrnbYwrQhVEkY6+7GeHeV08wR0rsCoyO2qT9jlX5cQOp48Xe+hWf0Dw/+FvV
	LT3iGwoBI5mcE2sCXjo9SiD6fhn8xSc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796199261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8dFqyYK21wUfoKyQ7oHsG9394dPnY4YWNELFavfg/o4=;
	b=YmYS0zgINEPFcEQFUYxsQyoL24Dw2yD75RVQPRk27AZnXkw9q6xitQ4zMhdoCK+dQYISk8
	9U75vwmBTqFzmii0TmNkqdDVnnYe9KPVXhbio4vi+zvDXxomFtPu5CcpmxQ9k+qzpplidM
	v9o1jUyFP+xx7nxa2f4mwT6jLCSVbxg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=WSPy7Yhd;
	spf=pass (imf21.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.210.176 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b2382bf051so6628695b3a.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 00:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796199260; x=1796804060; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8dFqyYK21wUfoKyQ7oHsG9394dPnY4YWNELFavfg/o4=;
        b=WSPy7YhdFBvw/0ep7DQk5hzGA6yhPMUUOx5ZQeHlQCYCH0KkiIrSbVZSfv4DZNeij2
         87qr2OSGlhqORRFPwbyglHddmyAZQO0o9/0LKNCdxV2cNpQMzJVJlhddYCvgdou+OFVR
         JyFPhdIxsKJdL4DjW7n+cn7b3zDv2UYTXtKrg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199260; x=1796804060;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dFqyYK21wUfoKyQ7oHsG9394dPnY4YWNELFavfg/o4=;
        b=LIsAwR/gOAS77RERy9kGmRfJB37HrJ54uor2y8jMW4MLONpLm/zYkE+Jm/MJLCoPtu
         r3ksFEb3f9Sux6Eosl4F+lobnML87oiieEyKNOLZCXWaf9usvbL1jzg6gwuPg7Ed5JJT
         ga1Vmkbqf2h8nPZYrJNx7G4t0LJyp2GSQsvVGLW+1BKiuc+8D8kRg+QtI/XkBqI2s8TR
         oMt8y4VvKJ8QmHIC6WLilc4eVvrI68R9FgrmSs2RCRwXGTjYmatEq6v1hL5hCdC64FPs
         PLQgqDWqpCoC1D1BHFxVfnZAze5r0liPzJD1NH4ACWE9yZvstBXFH9+Sa5qgRQIcU+VL
         g2dw==
X-Forwarded-Encrypted: i=1; AL+hErHm1XbON3tImxFcEnmIlNUMiuWepB8NIomuKO4VcP/kx/XQHwgRfljA5v3r49vl9lp6txpiNTCjRQ==@kvack.org
X-Gm-Message-State: APuU4Z9TUOA8RdUh7HABDvsQ5PK8OqaFHE9QpRMYAywrtkgAMUP7fm5l
	IBD/xrRfxV9JYm7LYdop9T71yFHmZLJZvLI9MJmPz0ESMwRr7jbcIZ8Yk7eLgIt8ug==
X-Gm-Gg: AZFdTZdepkgSE+IbBXSTlMl1aP2WXmonuFeY5wb3OKj7sw2Eh74jellloG6fBym83L/
	dOrbCSSGRp1b9gNILqIY7JQJTk3k1J9MesZBbO4XzbzZXf6UJuu5VvUO70CporpyrgEy5uHNOf9
	038v7YwUAND27zUCyBEE473Z8GE5B3s5o6ETN8asDoeJwAaAlYNRESsj9sHDduQwBh2Ry/vg+Ha
	LCN4BT4xe8lhBni8P9cgktWXf1xf5uOFlWzE7YC1tDCc+QqP/OOx5xlquJE8GhICU/HyIRH46gG
	U+U0FO38WiMBhUx8ZVPdYsvKLj4vh/HQA00cvXNOepypDj33KKctdTrcbqqfAckWcVY1oNegFE1
	EB648F5JdeLo9WQLzRWMRPykW6dXrwLXVyUiI/AbWJLHe1KiuIvTLd3P/sgidIirKiJOs7Z/nAC
	xPsIzgDhRLYnI3VT9w/frQr+pBCgAuI/KxssRi0/nHjUaYkueyfi3L2czhb/Em1v1fG3QCuW/Ev
	BEwDl7ZkhdNcoNp2OyWQwThS8FX9MLUYa5sul8te5DhYYOuz/J/HghnbusyyaNdhdQj3YsdId8S
	TaB1jI5r4X9m61g/s3JJ+UDYGGpLw+vntkb3hb1CuuF3Prvt0Fsr/N2V0/ef3EZ2GgA=
X-Received: by 2002:a05:6a00:8c81:b0:87d:e8a0:2389 with SMTP id d2e1a72fcca58-8cd83960b2amr20088007b3a.21.1796199259646;
        Wed, 02 Dec 2026 00:14:19 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:8ebb:4c5:27ad:b8d0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873442863sm21640199b3a.43.2026.12.02.00.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:14:19 -0800 (PST)
Date: Wed, 2 Dec 2026 17:14:14 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Chris Wiseman <chriswiseman@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <aw_SotsMY3wHiNcQ@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E20521C0008
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: ykbths5c1uf59nfx9dur79xme9wkhrrf
X-HE-Tag: 1796199260-568165
X-HE-Meta: U2FsdGVkX1+YaUTdf2p7DCCgtVIZbGzc4qTexxd/+AOmjfN9Ptn+Ufxs292dAKWocXhBw8J75Rt7zH4SJOzHRBwIVz7olZa0sDiUMM3zwGzFYtAkNSTlahEj9atdTcVeN1V6a6FNahRbN/2NAtiWFg3EAKVP1vM7eosPnEkZxUMi4rh8/FzoVdwnPHJjI1vi6UBENs3sPEf+8ZCek4SKyhETlrrHRCIMNbRi91hqaA337G3xPIHifgiFMPIMPYcLGSoO++KST6cQuZgEvsmaiqEv5vHVvh0iMad0FzKP2p9cVnW8Sd5NUx7CibGdc4O130kSj/xGtyK9r5bVT1t+QFgMc2/oBnCXxALOIs3dbcGh0MOnJRz2NtL18qI01PyQ3YsUKmpw9OCDokWyQPcBL53EURrzWeua7s8bgDVvwcU+aTcY07lC7Pj2/FtemkR+PwqG2cZl0z6UkvOjj67ctsF86UGV1W15QTy5M4/y8K8kfKzil4PawrA2jgHGRPl69G2VzcyaRQYMkSbvLCzoYu3Yu66bV4PvbN1eHzXiHer9E2nceP1egcvfWpwkgxpSF275dhPGAicgpM9Gdyy8cmFTv063cb+KBWpHBdwdLeKMSqSTG22IREVTqfhKZw9188uSgrgtNCjTCIO5t0hPyixj4tLtgy/BVMF6qFkWl/l8spsInumyO05mtf8C7SxMly5vxMJMLeIbBauwWvXzqbg1euBIKl4TXHMUHyj1+nm7SUPwGuC7zXceeWPatwmbHvKHlqu8Pk8DiXcnnJqg++wM/JiIY+iZUBAbXzuEBS1bEDWnEhzXC7kg7zGZrEdIGLctmn4mve4ilWfUV2Te0mGGq5Ve5kwRRSSf8h50XTWbJ8maRF/fxdiHgfh6uaMGdthRMCbV7Pq/A2uDHhXRnBQCnyOIpWpPNqR6h2qPADQu1Ad5hn+kSxysO8mkXQwPHjbbe/TXgn4dcetsW4o
 CNz9QNRP
 8D9DtQqdHrTVbBpGvdTxSnCwUVBiiTpxRxL7w4z/lPv6douXCk0uYbsE9fdBCIsiODbd6leGRIcpAq5QpxxKaBniFJ3SSXrsxj2QJ4LSq+LQz4231W23Fln/RzBqkW6FMd0xZemzEhEmbMOBL6hBTv0aWFBP934+poeZs4H1aZ9dgtuAl7ZW0RPqCp+IZ22avBFVzN0Oyt0qlZokYiCkwLOFkw3HLQN9qXlZSs2CegaZguQRuhEaqzzxQglcNGOnquHpQr7qeRc+ZCsObP330Y/1jKnsDi7j/rTiulsFxs34Pd2UXE9x1dzVMgydlMlJRQQ0nLdugw7sMx1E/Y2fPUKGhicuuXcur9QpQ6tVt/W3DnRs7a9i4kFEtw+OJx65OmHDEdGF6475KtcA86wu8DlpdTsvSVyuflGBbHSNrD6VaOt7chrv85uERfs6dJ8tKslYb3ibElLjtcK7546XDqhzXwhVWK62TxHXmipQGN+ojDAPGuc6XRWeDWHWndo0bVj44vNmVLF4f3IfBxILovm4n5lYCP3p/jE2AhTSaYHqkjilNjtB7W/oGExhf6tfFsypUZRlzdJwBbfKmL+1ajTAFvuUVKLH3I9itUdBfSRbmTIpWRtIZY9/gz3cHViTKBR/U1A8K0652DTYpRbnXpdqL5w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/02 15:04), Barry Song wrote:
> > zsmalloc registers a shrinker to run automatic pool compaction under
> > memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
> > ignores sc->nr_to_scan and compacts every size class, taking
> > write_lock(&pool->lock) and per-class locks (dropping them only when a
> > destination zspage fills or pool->lock is contended).  During active
> > memory pressure, swap-out allocates concurrently from the same size
> > classes, so physical pages freed by mid-swap compaction are immediately
> > reallocated.  Incoming swap-out refills free slots on its own, while
> > shrinker compaction contends with page faults and swap-out.
> >
> > In the RFC discussion, Xueyuan Chen reported compaction stalls up to
> > 269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
> > QEMU shows that removing the shrinker eliminates mid-swap compaction
> > churn without increasing active pool memory usage for either zram or
> > zswap, and cuts zswap page-fault latency under active swap-out:
> >
> > ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out):
> >
> >                                        Before      After
> >   Pages compacted mid-swap              2,218          0
> >   zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
> >   zram mem_used_total (post-compact) 111.2 MB   110.9 MB
> >
> > ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):
> >
> >                                        Before      After
> >   Active swap-out pool size           95.9 MB    95.1 MB
> >   Active swap-out p50 fault          3,262 us   2,414 us (-26%)
> >   After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)
> >
> > For zram, userspace can still trigger compaction explicitly via
> > /sys/block/zram<id>/compact (zs_compact()), and mm_stat's
> > pages_compacted now reflects manual compaction only.  For zswap, the
> > shrinker only reduced pool size after new swap-outs stopped; as
> > discussed on the RFC thread, reclaim-time compaction hurts active fault
> > latency without reducing active pool size, and any proactive compaction
> > interface for zswap can be evaluated separately.
> 
> Hi Chris, Xueyuan and all,
> 
> Thanks for the patch and the report. Just curious, do we need
> userspace-triggered proactive compaction

Wouldn't hurt to keep it around, I guess.  But maybe can NOOP it
in the future (removing zram device attributes is a bit difficult,
we usually give around 3-5 years of deprecation cooldown period
before removal.)

