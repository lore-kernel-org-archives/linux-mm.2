Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33A62606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 06:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=avywCuTF
Received: by kanga.kvack.org (Postfix)
	id 18B6E6B00EF; Wed, 16 Dec 2026 01:11:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13D3C6B05B9; Wed, 16 Dec 2026 01:11:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 02B016B05BA; Wed, 16 Dec 2026 01:11:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 912D56B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:11:40 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2632240398
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:11:40 +0000 (UTC)
X-FDA: 85548824760.26.C7252E0
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4809B20009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:11:38 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=avywCuTF;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.181 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797401498;
	b=3oOCOIQ2FUah1NGqYvToN9jEtPsAH65LBpXCLOrJ1IFxAIQSWzZBxWcx/5rHRNkEMFfN2i
	jagQ84kwaPnScy38rKsfJVy72w647pKLbt+tb4zfjG3dZvQz0dJpIwTgzWTeXTiFLKGbM+
	LTAOrRklm7UXlaJHw5Qfqcp/U3+d7n4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797401498;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nORAx3ppkszsEQVwrW4lb68A8N7O5rD8XX3cKZca+tI=;
	b=3+l6Nm/GobeSDPyNVwlTLySG/TarIIWpfoBZcGtOzA0LreE8YPOHfLa15cFRZ3QtfZcgWB
	CYyIbKQGRcpvWdfC8DDKSgWTwdve3AUOQVuXg8gTevoXpv8I6NVzuIeWCa0z2UXXtzs2xw
	c1vo3pEA7fjB9fGdtuXV7OEsG+GBf98=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=avywCuTF;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.181 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2962342eec.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797401497; x=1798006297; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nORAx3ppkszsEQVwrW4lb68A8N7O5rD8XX3cKZca+tI=;
        b=avywCuTF7URrjd8ZFqLq8Zkw1BKM/Bx+8nskE2yuJQS9dLNwhxq75O6CCX0fwnh61O
         7s/lY6OwvXRkwfZvtq8edIqOdHTPZ0ikEcqKpcTNDDB7FRDNQtS8kycte4Ij+3Dca0gs
         CIeZhIo37BlfcG+IX62iJwjJ4x/kxiiME+rTY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401497; x=1798006297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nORAx3ppkszsEQVwrW4lb68A8N7O5rD8XX3cKZca+tI=;
        b=WIDMbi9bNoI2L0bmlSX7BMn4dOUR5qaOQDuLC8ZQymx58wS6hrtCswe41r1bgZJ7OG
         Y4fOaBEHEp2+xGt7ols9dNum8A7+/T03Xcf1GWGpHUVPS06SY6lcauCOvupumJPbAZ7w
         KwOijE4lrpu8TqlHPyjr5SGY7XIQEUIzpCIboGrAInAAeg/Wva/+b8iptdDVWw9M6o+v
         QU9qOVLgZh4G1D4tr7bLM1c1VmQQEJNKlgltmHSmO9PS7BPsBW6acwOTH7wQvCryn5dQ
         z+yIkrciSr0H5kWATHANlzdzDpHkQ50m9dfb04OHJhu82NdazKoPdEvkWkdz62Gkhstm
         x64A==
X-Forwarded-Encrypted: i=1; AL+hErEp2vbhksYKOF8oRJtNi4m/OZLJYzD8NPX854nIbggkKNg3mMZMizTsxKrTB5nwgF8GEXrvn6rauA==@kvack.org
X-Gm-Message-State: AB4q+uGV7XrnmI1v5QoSJtXQ6j13kSr9dIGVZAmSIqqlLGersUXv8otU
	0LeUuLOmLaFW6FTpI+7gGxDjxTSp6rL/zW84V4hXmG12Sb5Ill2q1comWLw/zhjMLw==
X-Gm-Gg: AZFdTZdlcD5o42C5jKmXxuQ4qFfA5M7c7AYP6THSGT0qu+YLrjx83NeEDqeukXd/p3w
	nzGnOUZiXm5efIA9ZxJ3lPIQZThafh2qkRQluo53/eAhsb0t/Q3bJ1KRWJBxZ81pTn8RPwQ/OiX
	SPxRzOX6rk32ZvyBGvX6mLIO+Jm+GqoJlYvAkPcNZXhS5PTiOhafZOqNRNVL6ojYC3QQiri+P3r
	2Zt1vzs2hJCUq2dd+zZ+dsNN3YlkI94zPxm0ZdeJWWLbeeTkOrKRrpkj2MTkgpAYyEjrfVQzFlC
	LbFmgrw94V/uYgap8TKNi3Vcv6vN5J1b6fIFc8Be+RVUGtEzvIY/huyhKbU/Z4PKR2PNsIomgnL
	4MROHgxt8DfR2/yXQIH3rCNoH1b8NZd9ej7/gNAPcArMtytjlYwOTSwmgJ7/cdV+49esfm3VyVN
	eGIKqrHQRb/qqtSf5RQYG9agbD0ZTL28VhxvTgORuqG5JrV70FO5iwcfGS7MXz6i0Z0PFFZqBCi
	Wr19NvGmhIzZCfhiwoxmTzwhHq9kDRSX4/MENNjthdQoj8f3GiBqddVpN+BYBD9wyBir/YDwNbG
	TI2ywwL4t/Lz2X/qHwQvINbN0Vskoy8LOm4urNCZ6D2YdNU/1uirh5e1WE2Cd1clTvRlFxbwI6H
	1IeEOR3o/dvA7SA==
X-Received: by 2002:a05:693c:2205:10b0:38a:5954:46c0 with SMTP id 5a478bee46e88-38a59544e81mr742683eec.8.1797401497039;
        Tue, 15 Dec 2026 22:11:37 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:ae99:68d9:847:1034])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm2188748eec.18.2026.12.15.22.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:36 -0800 (PST)
Date: Wed, 16 Dec 2026 15:11:29 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Nanzhe Zhao <zhaonanzhe@xiaomi.com>, linux-mm@kvack.org, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jens Axboe <axboe@kernel.dk>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	Yosry Ahmed <yosry@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Chris Li <chrisl@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Kanchana P Sridhar <kanchana.p.sridhar@intel.com>, 
	Wajdi K Feghali <wajdi.k.feghali@intel.com>, Bala Seshasayee <bala.seshasayee@linux.intel.com>, 
	Nick Terrell <terrelln@fb.com>, Barry Song <baohua@kernel.org>, 
	Tangquan Zheng <zhengtangquan@oppo.com>, Bo Zhang <zhangbo56@xiaomi.com>
Subject: Re: [RFC PATCH v6 0/4] zram/zsmalloc: multi-page compression for
 large folios
Message-ID: <ayIrAX0SYhv0Uz0A@google.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 4809B20009
X-Rspamd-Server: rspam03
X-Stat-Signature: 8u9uetathdz1c9h5rhsocfp9tw4gnowi
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797401498-868992
X-HE-Meta: U2FsdGVkX18v3nY2Lf2USvVzx5f4yFw2ZleOdIkJx/EkVqM4sOiIeXcpHe5P0bz677TLF/3mgwvJNRJLVIb1Kf98LOq3kXo1Z22QDfxFiz0Ehkiu/TfCaVktCbqpBo4nw9LVyv2VWyHtqkVSwlIBZYRHJrRIean18nS95CUyiTZ5T3ACqZk9hAd6GKPfYIrBOR/sbz6G+4ovu7jicqEuBBQvK2DcFp/mAInGMxIRqitAtilmFiyI7BRmRJy4rjxdCGpv3pk9l6pjOWVlozSmkOJGSTejkKdt3aAQOPPi5oHmn0HZyvsdMPCHiTrxQRQpFqr0Tes39px2YedB7SZxoO4WO0BuUUl8yDjMccN7GLnXG3/fz18j8GbLf22/IpupOiwS+Rpk1vgKCtjkKjljyrUXY879tLP5ra/AMNVh9U1EpFG+AmVusG8zjuM0KPiQxHncexU0oZWqPrHnBiIbwm7D66ImU1vz0JGD6XoEbzV4ZMjj/BtGZogfgP4oPGqQxT0AH+N3mjlo64mvOQrKevgYCJQFIQ6Ix4vUvcHjbXrwPUBpxRDFmXVGdB8hFREROR+mcyg5eh10TaM1y8+IzLiBgTnWXNQC5gj8vcNH0DI4wccVotwKyI602Jpm3ZA9T8cdkDP2PS/yJ8Ryn++ecvGZEDpL2EQbvCXsQYfscIWOiq6uWmec+WVi+InJncEgZtl4oJCdhtN4aDcx7YCa9IokiOLInmJI2Z5KvyDsPZhHbWemxYaiOHmuE8AZCUM17Kff8wstikTTZ6ErZylLE4Y30q/5UTdARYyfqYbBnbTBqLEA3zhQUQNriV5NSFsQvMlDd88xoj5W4Mvgc9x8HMLHxtnycIszSyK4sT85n7cGqQbSUCGf8AfpxN5aSR58KXLfh32fti60xcWS7RdHzCoM2Awq8H5u6bCqfqYija7E+zxQxKX3HtJaeDPs3XmUkwW168v0cwRTHlmMV79
 w43+kKmG
 Pzlf3zhibkEDrbhZG+At/F8bKHp41oZqtoanWlySNudrBGB8JvCjA5h47Ymkw73TP5//v7RB2vUZs+q6v6v60BnPdblvjTdW1wsMquU9z5f/DNKs6+sCohHrmO/8BAhN55NU8yLCSbQNKPsa8KtdrqLQ/QrvEQNcLwp8F5G4wMT7bHNC5cEqQfI1DikTb8zCBuRwygxBuVfTgNYsR09E/DFqY4fh3Y3ZQ/yuSnpjXaR3VhCUW7jN6nVpC2TFQFB6wlquw4mbz7c2/2KdTk1J5jNUzI6DvNLfKSKasoUznNqWUXyt4hS1ReVR6hU0EkDv5/fGfg1KsEGTzwhN5+Bdn4SSSO3rUo5RmmAr8OEOYuNKrIOhaWaShnXkDFTwS++pFwYw1/LKW7ZOCfKQ12bKaJZkS/Gz7F4bI86qRxNpyO7HCTFOJbeuVn6ZDvAUkL6sbXVsHYUz1zA+vV6nY8munFxQVicYuyMOVUjDh0JoO+bUXCOIKNnJwd9E7bHBmXY3ffCvGopE1/bwDpUPkWdyaVI+veIMbHjie4fJ2LfdCUJpRQyWeNJkH7UR9tuHchInO47GS/PTllxAmB0cVgZWUu7BcOE2hQTezCuMYmQD8vBedJzX9yIp1Mo9zQL0OTmvGJ7hVAJ9juRVfQm0zrdZXhFzgkg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/12 19:05), Nanzhe Zhao wrote:
> The first issue is internal fragmentation in zsmalloc. Multi-page
> compression increases the class gap between adjacent size classes,
> and unused memory in partially filled zspages grows by ~1.8 to 2.4 MiB
> across our tested apps. However, because the object count drops by
> ~74%, combined with better compression ratios, total memory
> consumption actually decreases. For a synthetic extreme case
> constructed to maximize class padding, memory overhead can increase
> by up to 5.0% under the default chain size.

Yeah, I honestly don't know.  Maybe zsmalloc is not the right allocator
for this.

