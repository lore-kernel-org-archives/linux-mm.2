Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E7F2606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK5ZU8YZ
Received: by kanga.kvack.org (Postfix)
	id 642D96B05D8; Fri, 11 Dec 2026 02:23:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F4456B065F; Fri, 11 Dec 2026 02:23:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5300F6B066D; Fri, 11 Dec 2026 02:23:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2A6E26B05D8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:23:47 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 185D3A8664
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:23:46 +0000 (UTC)
X-FDA: 85530862452.20.2BF69EA
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf24.hostedemail.com (Postfix) with ESMTP id 47713180008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:23:44 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vK5ZU8YZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796973824;
	b=H4+fINhO0mbBDw0eAbSSMzHCrYcL4ikx9izpL0Ukp98/9p5EnvwTjXz+6eHQ8Aw/pY9PKd
	4mwZmTP3vgvc1J8ru82U679CBfLS07IpQud3FAGE0cxF+dwn4liyVpXshZbGrKxT7p7z3G
	SEipOOi4KAOSInF/d0TwERw3I81fHGM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796973824;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rqB7UqBibRupqoSkHr77Io2/X+iFMxLDPEvQgN+0i1c=;
	b=64G8v5VOU0zQzpKxD/YLFmEEFYGwdHqINZ0MeIG05M8mvKlUAcZu7+zFIZnARzFWlRt3Pq
	YzcDNPUVhIUPI+/pgHr3nsjpBqHkgGlufY1tc7fkjqXnO0bYGr+Xt7tB74OaxT20Du7t9A
	oXF/OUfI9frqbvHrQT0WcfCXJPijcTI=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vK5ZU8YZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so4571225e9.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973823; x=1797578623; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqB7UqBibRupqoSkHr77Io2/X+iFMxLDPEvQgN+0i1c=;
        b=vK5ZU8YZ4llPkObFJQYZu4e7sZDQXKohY6bMScntJWXYNDniM3+q+0ks1axrtO8wUN
         eVAaCU4LfLPQK33zP2ydEWkZCqCTGDoNBNs1baxgN/0/VhqQwfbYbgCmoZHn+uJtc9hk
         DLBZO/IDmEGxw661jIgzNQ/HPPAnR+47G4FlekNa0vap90aLaRFnhMzwRWyGKdaZNEh5
         DtJGbYBzjDMpO4RxrYHUyjk2xxBOK7cUJC0CgFnC19OucCHV4iokY/qQarojL1wZxiNP
         5ab8zJ22nisKr/XTxttAWyG/ZszfdwocR9DfBSzAThZQHFhbmUyIIxswakgve3PENg0w
         RcBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973823; x=1797578623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rqB7UqBibRupqoSkHr77Io2/X+iFMxLDPEvQgN+0i1c=;
        b=vX9lHio0EiwD/O8p8GwwF+D1CBbQ6kIC6DJQL3CeLyL+luIkjL95ItYvrklzrvKe90
         cyd+Qcn/gabr+UhpGjqpKtGabwYD1h8JmLIha2omesMmVzO/a6edJza1BjWzqTKK5Bdr
         A69jvSK1zmvRIpZ0q+oucNWRHkJ2uG8KLn5Ivlx3GhzaXnGz10pldzttUcZ/nQr8bDmT
         S+BCsmRFJOVixgVUNfAZjBGBaClmIVy4+OcQ3jjQNfuDOCoe8XxWji3Qj+HkoKsjvU+3
         G7IpgZ2DjmVuU76KxRDUIIPO6EufFPx0iUv/qTQvNxdw0igOhacyBhXwJyJN24H5IWpC
         1PVQ==
X-Forwarded-Encrypted: i=1; AL+hErEnoKO7+BMTfvpTHCguETbDjBRBW9+o3M5D92ZTdK8MFf1qkfYYjQzpAgqhB2WR50+31N2636XtBQ==@kvack.org
X-Gm-Message-State: APuU4Z+6+yuTedJLPVW1fLhGwMiwE2ipMQvmyha52MkroLura+eksMpa
	mDAwCe+YNSX9mc/m2HJ9Ekevq/x9VuZLf30NFu/yPCijetPrQvFzexEuKQKJ92cD
X-Gm-Gg: AZFdTZdXuzvL3b3LgJIReF0yrCIMrd9XCVrKhmNxf3HnlfQmta4PapwY40jAU418ZUQ
	zKlWMX2jmEDjfOR6U8y3h9haRl1ph2LIqiDIFhdgfvfRsUDzZ0Yj4O0gBAGnmy6eh0nd6qkLUmN
	MEEbPKLOAgIy1l+IduJsojmCSPOSI78VbpgcUhszT58r2W4HfkQq0OBcWfdKyqNvvAwOIlGEZE2
	CAAeGpsDVb74McLipOj55rwczzRJiqCBfegIkH8/mygyL/Xo7hPWXOf5U01ObYKOXzDYf60vzUx
	cn67EU79M2vD59sXgfMJrsPUUlHU4DFxZjjPNehTxtLC8jxI+ZP9f4J/uVygoy8/+HBO5eAD7O1
	r5Ca+pU9foYxGdR+lNWnnsxjAyAQ2wvJvzaWmGUbSzWhdxpIig7Sy2k+kDc6zHiwiePh9m+huHT
	wbIB2nMgqNtbj8vMvj4lLTYCfo5OWdMnaJWgr3ZUzE1rikPd96vblJyEITrRnpOp3qBVUYkrHvs
	vfy2Js8via66Syot8QtNi3MFLndBPPt7/7jjHm3sY7DCgYACGg3YXe4ghew3g/tgckVEaoJOJf5
	nGTey2kq6VtoX8XP2U2XH7CP3E52OmwSdXn86wHHQZfZF4iBZg93nve/aLMiLg==
X-Received: by 2002:a05:600c:4e90:b0:4bc:2463:d83d with SMTP id 5b1f17b1804b1-4bc27a06ebamr29403245e9.15.1796973822672;
        Thu, 10 Dec 2026 23:23:42 -0800 (PST)
Received: from barros-lenovo-ideapadloq.lan ([2001:818:ea89:7900:5e73:4c2e:6c44:5c72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47e991sm21599075e9.6.2026.12.10.23.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:23:42 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Fri, 11 Dec 2026 07:22:48 +0000
Message-ID: <20261211072250.206907-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211014919.93383-1-sj@kernel.org>
References: <20261209192616.314864-1-bxrrosbusiness@gmail.com> <20261210021341.94285-1-sj@kernel.org> <20261210161528.13158-1-bxrrosbusiness@gmail.com> <20261211014919.93383-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 47713180008
X-Stat-Signature: y83sfns7ujwieu8to5f59c38de3p7ku6
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796973824-90348
X-HE-Meta: U2FsdGVkX1+VSKGTS7K+kDmLPD5UUPYw42lDGm+WYpAg1H4TSol6yddziuA07E809iUGvMbI2z1HvhP5JPMtW3ypTkc96gGUPoxRNGjHYnqLrNnv0tJANiXBCa2rkhUYZjsTiDSsVhuor2JXNPDdux9kGm6WU4A8ZbxivUNGthl4x4VWtyPGRCFwM/emSlqUJVFOpSq/57bnGevOf6vrB8M9XPsucAy/WX/qOSFeDFXMpzOWiJeAyyyU2xM/vm/H2328788wz3t2oSdDn+kSGOsbPyy+CYKNyqmdX1fpOAB9IaNGg8rwRQPsru+tNxkgt+VDHa3uxi+XRNTJcNqEYCjGDVvq8B4dqNTT/7qwRBN+hGrLV1NnTM3HEr7EEbyr3R/GIKMp189hD/LYIyo4Ktq2Spf2Ig1Zly1OeyO9MsM9o1oxKCgBy2C9PjiTOgY6lDwHDHg+TShl1QB4c4hCbASJyhlCGH8R0DHdHHUKZXKkkzoEvW0Bm59MAsuWbo53DgDEOFRRVKKLILNMvs5gx0DA26CLtJc6ble6lxruC7vrgUU2+KkRT92W9s/7Wvaf2YA4qLfkL650hoHtoKrZqVgUTxszlIJF6g3is1Qck60F1/Yv9l4QVnGYockk4gNRaDImYD0fKt1w3XC5ATblc3jCkPoWZeR3uuZK0UEfpXqy+IzCSpJZH9QfdqZgsae6kXs7xuoOxpzdajwfIeYY6h2zpUeQu+8qYbzXtDSrtQFhkRp3K0q1Z1bXPRP128Dr4AGMCe8p6X1zfNR0/mc/TJBwFwCZG0FFDO/xTy+FPzEsKX++FBypJf/V2Fl9m48wPCumD3Cn66vNV6GLrGJAb6elt5YyL2s83ONFqChGwr4PxqljvfZaLM8wroX4+aA8xScYOAmVuLZjLZcEx3iCq9JiJmepWksFjrrH2UC4cWNAD5LYrqZVgSDr85g2/xrQy7Ipx3kWuC8bu8V4NX0
 uY4rDN4Z
 9IogtHMk+6hpvUszztilLOfNdirxHZgz08tKRfg8Jr4tJHbjbGlVzaSXgY1Hahciq4QgCtV4ZXGQoZcwfZXMAxVnTQRctSqnfDzYmNYANTrVOGM1n+7/u9L5Xv2Zz7VRxguZCbjP6tIPrmC0BGyI+5LXVlcu011yZKw/0ZCV2hBn5yHE0y9/5HiKRUaiPLkQ/cKTW0/v4Iv5os5fMO3tvhLlnTfle4kB0EQloxkZxLivF3HKyj1MdoClMVAu3dbI36elAsd33/2UHhmJknZFJ7tQOEN/BlGztDmmdGEWwMFpD6/VAcPTsVVMC3m55Ry0uRyp6W1SGPOUVcfgfxWFK+G6QBD5bWx7VbcHCljlOjqVT8FAaJ7RudP2XSOETlkDYKJ+hoqNrWJYmr3xb8NKACECwd5vNPiJ8/FjlKRuA0xe4Hh+sI6HCM0k5koUZ7ec9nI5NTxJuVkuOUqKGDUGJYsy93LGQdZTwjazfoWnOwWuM/jdx0uB8/3HzkXb1avTtBGeERmGIBXgJxhxeyesWhz7bO2Ffmk6GPnLi74+cZ84y/EH3BFqMpJqFahiE+v9eg/MvjenGQXNLGASEizg1oS7pNuDCe5unWD+y+YaYuUkey7Y9SffahfjnA7/Ykqwisc9dxyK3qlhTXUQSnZ7eGsgGXPJSHLM/Zf269Cc4ov+gWTU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 17:49:18 -0800 SJ Park <sj@kernel.org> wrote:

[...]
> So increasing masim's working set size in proportion to the system memory or
> STLB could be one of options to make the tes more reliable.

The STLB is probably the better guide: even on this CPU the reach is
2 GiB on P-cores and 4 GiB on E-cores (per CPUID).

[...]
> Could you elaborate what exactly you are trying to do about it, and why?

For vaddr i would clear the accessed bits as
set_pgidle does, then call flush_tlb_mm() once per target mm per
sampling interval, outside the page table locks.  Like any prep, it
would only run when the user asks for it.

Without a flush, a hot set that fits in the STLB looks idle: THP up
to ~2 GiB here, and 4 KiB too, since x86 ptep_clear_flush_young()
does not flush.

Flushing per region would be costly.  On x86 a 2 MiB flush exceeds
tlb_single_page_flush_ceiling and flushes the whole mm (my first mail
wrongly said "the range").  In a worst-case test (6 threads, 1000
regions, 8 vCPU VM) per-region flushing cost ~10 points of
throughput, and one flush per mm per sample ~2 (n=2).

I have a prototype on damon/next.  With it, 16 MiB of THP goes from
0/20 to 20/20 and 4 MiB of 4 KiB pages from 0/20 to 19.9/20, with
about one flush per sampling interval.

Is this what you had in mind for DAMON_PREP_SET_FLUSH_PGIDLE?  If so,
I can send it as an RFC.

Thanks,
Guilherme

