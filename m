Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FD18606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 08:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+fFdQnZ
Received: by kanga.kvack.org (Postfix)
	id DCB656B05B4; Sat, 19 Dec 2026 03:01:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7BEC6B05B5; Sat, 19 Dec 2026 03:01:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C92176B05B6; Sat, 19 Dec 2026 03:01:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9E8AE6B05B4
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 03:01:03 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8F3CE40BDD
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:01:01 +0000 (UTC)
X-FDA: 85559986722.09.A5B1C14
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf06.hostedemail.com (Postfix) with ESMTP id 9138C18000B
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:00:59 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s+fFdQnZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797667259;
	b=IxDqN52FYWdgVE+LoA32z0S8fGRnHwWL0jYiWOstyol8MnLDl104u0VmfhLMBG+aXLpxMu
	KkBWjlKAK4kuf6r2efFK3KRe6O9rSMrNWjYq/sba4S2fuqYL84ee8KKL5XHa17hVmAR2Kv
	DiVgD3Kn4QdsfZdn/npGjKcSwynPFiQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797667259;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bCHxhrC5fKwP2UR81QeGhTMWq4bMzV05z+dNq+GH6n8=;
	b=w3UIT1M0CpBa7YzN3Q3JC18btnkmi5N+0sljJLHygaIzsKN7+yFu6quQ2jhV+pUBG2+9ta
	vgFF/oSFYicnT2fVVFlV2V+umHHToAp8elzpoys1Rc417zH4SWatp7av2cuQV2FEmtgltI
	zuyFqaFHDGwwjsMO3j1TWEC+c4yZ3Qo=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s+fFdQnZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f55f911e36so9648705ad.0
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 00:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667258; x=1798272058; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bCHxhrC5fKwP2UR81QeGhTMWq4bMzV05z+dNq+GH6n8=;
        b=s+fFdQnZyI9Py/6sPiM4ETb6YmzerEEEW8/rEiJsq8Y/hDACcAQLn0eSYaamIeznYU
         k+BqtbEo/HNHFzLGhPKvry+H2cCC/C8G+mJYEvD8d7geITfousWgQfFhS+TZWL0F+npV
         IBTUrEuBc7pFDcrAjR/x4z/fA30O2Wh2086y5FmOGmCwqLzEwdz6h1yJ5HJA+FLuGOBj
         +8AV9NFPLozlhstPz6oCk9pTkz40BXdMQtF8PeuL5fzBqVj46D9TX+jb8AicQQIfBPkW
         09m7o7Vqm4VVR/AbLuXjRia2iL+kRcOrHK+CFDPvZYlKGK0hs26DtIfRS6En7Xs7HM/p
         ywRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667258; x=1798272058;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCHxhrC5fKwP2UR81QeGhTMWq4bMzV05z+dNq+GH6n8=;
        b=pKvWftJakiC8CTYIcmjLocORB5dyMXPTl1lm1fYv7bquoR3VaalOp/41cKCSshyJ4y
         L4y80vD/p/508xYcUg3n3qWoWQY5C8is8d+I63rjJe+o6IeCCkWSIFKn0TFKP96v0Yfz
         ByKEqki8AwcXOO568xWp0I0ExSqW8wfYl+hvZtJ8CIC25VNIwiUZRTSOZ6MosefzTe8K
         dM/4UTSwzpoZQ767VDMQTcrPV8Z2QpMKDXhOLIwZEqnwOrEQir0JSSG9SSKjHijGh6iP
         ben8890GEvan/iUoi5Rv6tfPp0xwhnwsitPwCbqnLulvK6egbzNu1QiwFxMy4uL6gv3p
         6XfQ==
X-Forwarded-Encrypted: i=1; AL+hErFOLXLgIL5QN5gOuwRF40y+UHtdnR9zhT7bbLgOWGiaNXYn4umQlIOivNMOAP3lqBYm7YN5xp5Cfw==@kvack.org
X-Gm-Message-State: AB4q+uGIG2MdP8G6XW/hDHsvbBBcqIt1CQUbQpCe7esYQh+zOUlVZrTw
	uOcXnLslklPwA8cPFcCemIZMK7PoUeOZH2TL0tIG78jTzLYjRSmPv2gi
X-Gm-Gg: AZFdTZfZ7spWtl016c3J7DaRt+V3xaz/0Xup4ns9S6lpG7X/2tNAvvxf1k+rrotVJ35
	RGmchdYaTYBCvIMhGdregqQAYdD0PZXV/odpEaLMMKktauQM/GD6GnuM+E38pTOGT4tJPPEM1Us
	GIeFKQafnFT0aVm4fulOFEUdn8CvAmAswxOl8XbKfXFMTJihG1XKstgzSVWDO+zYk1xgiWBtQCK
	4x1YmvHNdwENl35D5+sm/ZeaUMnOqSjeDE+fq6sNxe/HIu3dzEkNm0ujevnnHjfctpUdyFdSZrn
	z+YIStj6UOb3OO02tyjlym80Iel4g14ssy2EgDfm99whOnzru4MPc9xEEAiFiDEkUHxEEk4QTez
	qn/P2PhxeM+9wvfpvbFLsY71pXROFH7B9VqsGxC/+7COfnZVnDlbT0YHL0NyNaxRDA7WASssJO7
	HNUhljSr35sIs2pORLlzhJDXBObOn/vuK37ejmHwwq/ed5uwJdrTxRqmq3T9f7chNztqmiDWhyI
	In7QZKZk/IiRseFD/Pz9/iSxsJWtSMvWXYur2SDOGAfOQc+4laKehx06G5WXL6b0Cgy4iDyMkYf
	64VnvNdAvU/TK41Eti4/9SuCf80lMOgKYHrpKClzXNakqPHDJiABuHA1l6WaT6BOwpOt4R6I2ay
	uuu8ixw==
X-Received: by 2002:a17:903:1252:b0:2f5:3199:472f with SMTP id d9443c01a7336-2f580875474mr15772625ad.6.1797667258314;
        Sat, 19 Dec 2026 00:00:58 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19d09asm6850355ad.7.2026.12.19.00.00.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 00:00:57 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Sat, 19 Dec 2026 16:00:22 +0800
Message-ID: <20261219080037.83640-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217114002.82045-1-lianux.mm@gmail.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: zzgwzbj3sp47y3c1c68m7k1pseichsx4
X-Rspamd-Queue-Id: 9138C18000B
X-HE-Tag: 1797667259-135605
X-HE-Meta: U2FsdGVkX18dzimTEw6Ne+Th3xeRh4U5U17yxj2dXEw/kxO3466VaB5RGOOqVexm0wmIkJAzLcx0okbm+qh3pDG9V8g3lNTysx05dFQYp5wyT1HK7/LPojZcY5NOjLXDu466vcG0r/kJSehfMhCjt1/Cm3OVB/NyGuQZNqNsd35rQ+WIMa3QTbX71y7vKT4njywW/emUt4mKFgKzqVYY8Excm1Vjhu51jPFS3AyM8hbckXnTFR8PY+Cki3x/ilxjijPiuDafW1sUComR/vE5B4BV9l7EHlZaiQBnnVySE90QbVe/FxjVsMtRbuWO6CXycQzh0MjeFGpdHfrtAA6oLPboiaVzYYzDjmcGMd0kcp16qT63Ay4ITwjJjU5vOttczy3ESo3J/IepPuCvHo4wx+nzQ0BVTIM0JpQF55S+tgAiDb2BzV9j0Xa5hL1icx50TWxpSH1nbtO/lV2tcvvZ8PVgbVFpPwo2wtdH2vwl1oos0mTRRLfcD3imulwV8gQZfa5K92RM3iEN3gqCffyzo2unQOdB0AZs3Ve5OJ+mog0zH7uMCso+BV3RFrZ7uCJagDKShPD7gbCkG+FOmzZd6XmapESORYNQyVBvXfiO5jO+NJMVSYDIZAboehGuI7A8psj+3eU5u787wQjtkORAGXLb3BZf1RAOMrUygQQK9zi3jYTtR46dPUnwTjzRpJAYyJ1tPwwR4T9VV37zFnQS8BnDN1WmG2F1q0CFz6zCRJGy6vylF/aQys0fLZpgHRz+afPP6W01jJQ9PqYjmzGwu2jpavIGsyyocBImHdKe/GhY1ELRpqM9rBPNnaSt/OxcJ0n928NWNwyqMBOWU7EVLwu++ZQpLJ4XRj45OAgXFUDeGMj6qtxc6uU9ev2yasaSRMapYhoyCeeX6h5EiXvQbC/Oh7J05te2gd3shVMSlPYSf7OlohPlUa5xakMStZp1EhkPFDNO1g5g1Wvf7Sk
 3cO+mDqF
 MtpJgx4rDRvhdWy5i4v7utuBoVTmRCiHNFcudEHoR/x1GEFA+/sO8IlkwmON6EGenMcPuUWgDazZ4MwZQvc/8dwK5Rbtphyl5N7ivKh0hm0HBucWZmO7r16bjWE3xUyqyZaYDsrg3Bv+g/oLwnZzJLgstm3bRPqq3Y/Z3N46CL5dgok+o9aSj9JGHpGMKqEhs4ldOdemwwv/xRxTOZqNMhFuy3qWV5gR+fkRCr1zoXKy7DlwCbNCHfAMBY8B+FbFFewZiL2V+DRfDAmZU8sIOflOZhxR9SSgxkmR5CtaacXnHdCzKdXibgSJVoxkgW8BYyILMg/oCkuXMq/+dtTei7XPe+P538D7nzVdR0L1/HJ+RG0m9XNgD1BEwOMkguYdbuFLw/bxe70sdOq5zPjmzEx09IGQZw5CHgxE+AlJY0tMi1t1JcVeU1PVXl2tRKfFTJf+1QbHO+7nVk1TAQk/J4NAIxdwopnOqFNZcLGb9h/dNrw3kkeJ7sq4EV/plEnWE569fR6DwF61e+alfxIDWF3phU+hFZ1Mow6mPh05M5rPq77RCBt1BLm1Y9ZOMM1YPB7TekuHzxZfoADFHemzcGJ13aoBWoVozOLje/dDNkLngblnDPwCrhbAg62DLHbHHMwx8/AUzySnNuad+wCR69ChrGkEatmJFPu57
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sergey, Yosry and Barry,

On Thu, Dec 17, 2026 at 07:39:44PM +0800, Lian Wang wrote:
> For each range of slots being freed, I'll look at batches of up to
> 32 objects and count both the distinct size classes and the runs of
> consecutive objects in the same class.

We collected two 60-second traces of zram frees across four devices
in production. Both runs showed similar full batch coverage and
similar estimates of how many class lock acquisitions sorting
could save.

I reconstructed batches of up to 32 objects per zram pool within
each swapcache_free_entries() call, with and without requiring
consecutive slot numbers. The numbers below are from the first run.

32-object batches                  Consecutive slots   Gaps allowed
Number of batches                                263         11,317
Average number of size classes                   6.9           10.1
One class only           (A A A A)             29.3%          22.3%
Multiple classes grouped (A A B B)              1.9%           0.2%
Classes interleaved      (A B A B)             68.8%          77.5%

These results suggest that interleaved size classes are the most
likely pattern in full batches for this workload. Almost all the
other full batches contained just one class.

For consecutive slots, merging adjacent frees of the same class
would cut class lock acquisitions from 32 to 16.8 per full batch
on average. Sorting by class first would bring that down to 6.9.
With gaps allowed, the same comparison is 32 vs. 20.2 vs. 10.1.

Only 0.56% of objects were in full batches with consecutive slots,
compared with 24.13% with gaps allowed. Including short batches,
sorting would save an extra 1.06% of lock acquisitions in the
first case and 36.83% in the second.

I haven't measured the CPU cost of sorting yet.

Thanks,
Lian

