Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EA9F606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 17:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AjAKpc5k
Received: by kanga.kvack.org (Postfix)
	id 39CA86B00EF; Tue, 15 Dec 2026 12:56:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34E3C6B05B1; Tue, 15 Dec 2026 12:56:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23C286B05B2; Tue, 15 Dec 2026 12:56:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EE72D6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:56:04 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8D3A11C40A3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:56:04 +0000 (UTC)
X-FDA: 85546971048.20.06974AD
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	by imf10.hostedemail.com (Postfix) with ESMTP id BD22CC0019
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:56:02 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AjAKpc5k;
	spf=pass (imf10.hostedemail.com: domain of rientjes@google.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797357362;
	b=UlVEO5bKrwJ4UYse/i//Jeldiau1e5gyTvQBJvZ2apErCwhj2g5onUoLn6DLU1TatOUNjD
	EwTl/VFLPIpJhwvNCXRFWx7JohXgWLLe77koahlZOr/Vx5W/ZuGgWLw7KErPNZRhSRnGXV
	KJixrzqpBdw5TdHCetizAx6sRTL7GTk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797357362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OLOFeYTMUkhr9UGvDp86Rs2OB2rzwVE6LXJfuPIgqts=;
	b=PEUTND7gcokI/ddMV7Wt+/ba+p4GffNIqGgAj9tasOWtDpSOFhKNnUUQMkstwyFzVdIhJQ
	qcLkFFYf/+RLP1ni85SQ9R9GoU7moySPqyV4fcIpMxz4OqyqWHvkeSyheWIRvuYnYPsPqI
	I+bVpZpr5mqa5lmdR/17h8fmFyofTYA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AjAKpc5k;
	spf=pass (imf10.hostedemail.com: domain of rientjes@google.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f048bc09d7so82865ad.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797357362; x=1797962162; darn=kvack.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OLOFeYTMUkhr9UGvDp86Rs2OB2rzwVE6LXJfuPIgqts=;
        b=AjAKpc5kkT4jX/hEu3ptkHA1tIBI9p+Tn73Vj2TLOKbwVqcnP7XSlwTlOy+2rKn9AH
         fNghQVRSpegAuEiuYa5b1eAgkWcjJ9FGFJ80IRQ1NmyGN+kTly0Iv5Gz5BhVVroJZSun
         8cf4pSYO6p9CbKguTGsYRH+1TMHoVEm+P5el4bywAu9cRp2FLAskYTY9t+g+YxCXIjZ2
         6g8klOYHuIP7Of6HlExAAhHoktqhuRePW9tvfjzPeb+kAD9dDNJz0Tz4/+6delDSzJZw
         4mfRYyMcjXAlz3N/YyHVoobwPBChC6riLWvgtdazUygScNbXqqqtvncgND6GxQUP/LZM
         KQZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357362; x=1797962162;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLOFeYTMUkhr9UGvDp86Rs2OB2rzwVE6LXJfuPIgqts=;
        b=OvheUtwLnX2D90oc34eUCirH7pKY8mvx9KpXiJsXzgYyKqBQw053eJK53iatFi/1zo
         FGsUF+83LHbgVdTmOkHfLlyPSUUHY/ni6+y+FRSvGX5Xy4/n4fDX0zIV7qL7rrPfWJt0
         fMkmChNbrveCBMid2ki7SVb8MpLfgNKJSuWkdeW/3t4m/5Xb0FzOXCKSKBwFXRqMN8v/
         Uo7JdbNA++GwUOKHWhCNVIxLe8gemM/ziKT/gCNkW+QbcLr1tl0EJqg7hK8RBc03e3rt
         RayQOLxzJj2BZSTIAOwrUBL0MiYgHnoVzmfJqgXx7UIO/Bs3U+ZJvBqcvFeTafnibn43
         ly+Q==
X-Forwarded-Encrypted: i=1; AL+hErETkRMCLmfzCWbNPPQh/jtYNqOCe5xiBD+Oo5RB5LJnDL0D5BbudWouypU7LDz69uUlGiw5MjJMRw==@kvack.org
X-Gm-Message-State: AB4q+uGgNWviq3mIXeOKL7CVvPjVtnHfX1KEP8tmD+0SvpVzBgnOPT3W
	kGPtcY5CcQyje022DC9SyQrioZioG03nK7vYP/9BCR7d3Q2lLaeD0dckqB55REDMJw==
X-Gm-Gg: AZFdTZe2xqPNnF6+9J0btYihrPF4e5rcjcDfzY8XcA4YXl6AcInyB20XAuC8Ll0o/LN
	2eydzFIWvC8XTpYCqukf5D0TuFcGgE6OPFr6KSDQIH4WJchTuoLcRYVoH2GENO6xmwZxAoC+OKX
	epQmzT6AH1Uw81efi3il6ssnJoo0dbEjmYHY2o62ccjOfWO3Dxei/tb0+Wd3LumINZBJFjisYCt
	2WlhrAslW/p6SjsUwr2e6uIN5FQhS/WgodwydTzA6kqN99pW42A2Yil8+rPGUx6ImJk5QfPPR6i
	aM34g+jb8gDgJ+rrew57AkB86X21FU0+RbHuzeim8oibtGl2PcPXH6FcOUQFHL/2i7SugGjrlFD
	ZVTd0YhAa9K5knjUZI8l0kYMz8Yeqnfvht5Fi+QFqjBi4yOR4EzZmyqnNH98f+LzI4ZixtiyY+9
	y7uBWv7wjKrKJ8ZawNr72eX2q6uOPO8uTQXvzVs6ea/OV5eqUGY3SIPmw/4wU0Rzzf/yiwPHKlo
	2dBfYi31+IgzfUca0XJET92lEiEnJ/IGEyszQ7LX1H5wQYUhpK1BqSyRkWFklLgbDXEbWN2LSyz
	pdmCP55WQ5EjaeHvE2rzCNr1ixZPLxy556oTPkwfl//pTe0OSpqltnQxWG7cYyDettiANhoiI1O
	vA9EAoX3qqFjS0JpOSK43Mfr2DJ9xwj8cTZ4nJpivSECLj6LtfV5gCtwEgpW90OPKO/4U5y5E6k
	+zNY2lFCZEyQP45QLf06pBJhGH3FEZ/ph4yG2/bR4mADAkbfv+RzD254KGBbPZzD1JbQ8=
X-Received: by 2002:a17:903:11cd:b0:2ef:ff51:d7de with SMTP id d9443c01a7336-2f51ec693c6mr319095ad.10.1797357360747;
        Tue, 15 Dec 2026 09:56:00 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:689b:aba7:7cd3:97e9] ([2a00:79e0:2eb4:9:689b:aba7:7cd3:97e9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm2711099b3a.15.2026.12.15.09.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:56:00 -0800 (PST)
Date: Tue, 15 Dec 2026 09:55:59 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: sashiko-reviews@lists.linux.dev
cc: Andrew Morton <akpm@linux-foundation.org>, 
    "David Hildenbrand (Arm)" <david@kernel.org>, 
    Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org
Subject: Re: [patch v3] mm: page_alloc_bench: add synthetic benchmark for
 the page allocator
In-Reply-To: <sashiko-outbox-266058@kernel.org>
Message-ID: <24fd9239-5c80-ba12-e715-f96a01eb6dde@google.com>
References: <f0b77945-c1d9-cdce-3c7b-0940a7432111@google.com> <sashiko-outbox-266058@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BD22CC0019
X-Rspam-User:
X-Stat-Signature: 5e6ds1rs31rqo64e9cepfmgw73u33zcg
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797357362-221303
X-HE-Meta: U2FsdGVkX19sYgqGfthKWzwIQieeI1ZJmawCNcmEo1yDmSssgThAre4j8YW4PH3mPAwzOvikibyVgy1PkxLDqEsrEQGIzxFJCbo/p4TGo07ikERd9Yc61d+2uCHP2BfQAIsA0bIOqN7yEc82WKbNUbA09p+Fs6Bnm9qnz7vUbEh3Vh/lQ9RYLnSr285qRiQE549rY3hU1setwC3TRLvaC02t9ANu52wJLmp7/UWfNo4CghveB6PTpbq1izfdj4/VsxY5GYLMzNW14TrrXEfmmR4qWD6endhq007irfEPc0DtZrSbyjI+1XnTXsykcZKAsPtMjtE6iUSmmsR1BW/7o6aKURevBDEGvt1AFKYKZ6bQJcj/rVA4C6mS21TGAC9gxDtjcgsYRtNr7wXfZWDoyItm/d5mS9vQ02DSIBUbKlpI4QgCYxFbFnsJrMWn/sqPwGeAFO3WVd7IBhGSKX33b1+xywotXJhIjb5CS1WIOBbbkDLDrljA+8jMJTKrf9g7ZnCC+vZ7MSh90lxwIqNPdXwWYfvMB6BcMdEyOyfnPd1B+lPZpGseQ9HxMbYrEIzVTBhum45pVPnu5uHIjMFxQIE0+/mynpUzIMOXCupRt9Aa5vho0IZsFDjAzxN8sXlDa/gkRB3uFTkNSpOi99d19vvLUR2wu1D+9JA/XYOtGccQN/lJdn+w+C4GccENUw4szYycRtu1xmEuDjnvTPHfR1h1y6kclDeWLM1+KNy/jhNNVkovMlo1rsYR9vvFC6xZpT4pgEge/i8H5pnbQr0ZdphsCSDEcWijswWerWLVNkTDqgaBLoJHOUbKZilYKCfsLUcTAYBGmGTLEhtpk9z2FTYVBdvz9zoW2vVEEnprVdpBIx7et7vYlfJDGuEAfyFNtDmXwLCt4IolB9HU2GqqBCagC6ZCrlF5nrfO3okVpTzjnh2hiKeDcOpu1wawlt+9BD6/MJGQ7x3RU6oPJJS
 fWTW4s2X
 k1Mre7d8iWWtnTkxeYdBO8lVhl6MbdbGmPlLGN89Kp7mEawA4hVJEuqxpoUTpy4Zw4zkPtG7L2OJ3yzytRy5hFDDJ8873Whz4ypNJQHXcRr6/StCzdMs/rsvvMgAUXvEGBGoCB/kkbc18QmXYD4SUBeNTVPzzNuFqB9PkbZSnfbn8X71z9BNmnbhgEBovXOmgkYeHg6ATTtMobwZlmGgVkSGmXI3vn7rLpjLgeKFpMtCklosHtry0El2OaKPi00aLMmf8gQb7hZpvoyQhqPjomiMm+mE+mVHvfbInHjZXXrhhqEVjBMPpGgmt11zAKI0CllUgvZgB1KZBi+oLYVroMCfu1Syxua8bO+fJvI7Bi0Pnl+wI1bE2yXJLDEbNTn5OKVPeCkZtb4JfH74sPLpEF6yLTkUrZ3N+7j4E01QoFiIbIh/NpCt1ruzKiuFFpCzieXdHYd5XCgnmuECKYQBM33vpaKlmOcltzEYCrgonkz2rxqvnNI4voSxu42TwKLYVtR6uae9N70iEsU1v6/4SgsR/K3uhQTKyMAEOo1jVwFmYdUZIJa/NmN4UWUEpERCpHQk0FK95ik3E/N9itz/mycLCcVQxfzi3vw6aXxBltLBLOiO/CCHchjUBhEUuWphcIYQl50CFxq5DFglowjc5zWBWvLX0S1GhOPpB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] mm: page_alloc_bench forced on under KUNIT_ALL_TESTS without
>   KUNIT_CASE_SLOW
> - [Low] mm: TOCTOU race on num_online_cpus() in
>   page_alloc_test_remote_free()
> - [Low] mm: cacheline false sharing in page_alloc_thread and
>   page_alloc_ctx
> - [Low] mm: contiguous kcalloc() for ctx.threads in
>   page_alloc_run_concurrent()
> --

This is all good feedback, will address in v4.

