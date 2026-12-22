Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1831C606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ1BIGXg
Received: by kanga.kvack.org (Postfix)
	id CF5996B05BB; Tue, 22 Dec 2026 11:17:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA6036B05BC; Tue, 22 Dec 2026 11:17:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE3706B05BD; Tue, 22 Dec 2026 11:17:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 90FBE6B05BB
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:17:51 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C41B280325
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:17:50 +0000 (UTC)
X-FDA: 85572125100.20.F930625
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	by imf06.hostedemail.com (Postfix) with ESMTP id E5FF5180013
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:17:48 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NJ1BIGXg;
	spf=pass (imf06.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.222.172 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956269;
	b=tONcSnlPLbpgt0y02i+QMNbmGKjcU0p+Ray28kX8ZJfjmjvAiLBwWSFeB48am7ZvTi+xrh
	X4BmzolT4rGKt1t2RSr7KvK6TnqTNUJ4n4S8kwIzijQtbX0JgdEQtcUjLJNGRuUMuVPOJP
	nhJ61T0p2kPNOzZHcETxz8pJLBecyYE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956269;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3Jj3vo3/G4AnLRP2/KSUlYpHQvpRie+j9GrD2k2vdXw=;
	b=StlrJ7EozeT+eWWRj8xswpPP77dsXeEtupGBCkU5bplyGG6XVlit/Um5hRAXkjH0PZkqCI
	XCK+0YiAe27aQzlmseNfOpuDnbl5BTiPUNpor3AncnY0Nf40StFjCeL/+2dw00IJGJaEKz
	kCX7u4JremhEPVWZWGq+MeJDeM1ms7g=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NJ1BIGXg;
	spf=pass (imf06.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.222.172 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c3441515fso102661085a.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956268; x=1798561068; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3Jj3vo3/G4AnLRP2/KSUlYpHQvpRie+j9GrD2k2vdXw=;
        b=NJ1BIGXgTsan7MMnbmmqc0zrim7yZKdP4F26RhpGhQ0nqBoucdqCthi/AZm50yl/9G
         ehW56fTE3W/aYZ0P6a/dQbEGhs+uV+mnlMVRcDPG2DmhGlCB99jWIcYJki7t5HWqV2wt
         e0bxAU9tfA74uT3HLwFj6Ck4jevrHAteAKq9G44QI3PDr/5jvLZ2g5pG9u5/qTATFMl9
         1T8whf9NaHwJMNmNLcxbh9Tgd2wvD7o7L/eh9qctTtlkTWfOae5RXbDqW5kMRXMJni/w
         GEymXnt4bF6twtsUIC7hFgWAbsyigrI9jpvniOFdY6Fuhh7KbFgYIKUFLu9vBX9XtUsC
         3uXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956268; x=1798561068;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Jj3vo3/G4AnLRP2/KSUlYpHQvpRie+j9GrD2k2vdXw=;
        b=0o0O1tf046L7lNrefSKGtYfcNo1HJ8YkJjFJsyF77HhmD5O1AQkytP6GYsV7brAZ8u
         kWGxCpHMXfHN9yFui10zTzdQG425u58SmdleJ7aZmNzamaulAwFrj4/RkjufOKLZr+AB
         sU/FOyBdy1uaaFCIZDC0xs2G47oOgs6lBCfIV2rsf20gH54sqCDMyPCJ2VPsC5vVUp/1
         iGkl7K8Ub7r7Nz5thwCrOP1lNIFp0Ucpkl6vvLbZQV1+5MZJMkwt3zJxliGyykgiJJTx
         dPCVU/Bhqy5AMR+CoBQycU7QlBGuntXEKuN5VS8JXf58+LjI3SztKzjIVcRUSrD9KpO2
         /+rA==
X-Forwarded-Encrypted: i=1; AL+hErHjWXiXZvlDRiUq+OpKtwMICWIavGmEesLAyhdZmprgG9MH9AlQAVryS9go2rxZ1W9jf389UVSt+g==@kvack.org
X-Gm-Message-State: AB4q+uHHzvvRIJjLqE0D7ef2va7h9xxMs9viEcw67XQP4MBsNo4cMEBW
	O5lZkc0N61KtfhwhHJTWerXJ3YvXwFtkVlx6U/LYBmMkSHYHykm1b8uO
X-Gm-Gg: AZFdTZdUEXglE9qJhVqf5wCYtVTuVUmXXhwdj1JJVonsvsSevZJoNotlRa1uk0lreiv
	ijMPAcvpARwFX3dbRByGzSiwVNo4u723ffybC29joIaFWPBiaoRW8OGRmF7lDIfDig0QcY7XEAM
	4eXWqAQc9py7BvHdCU+PvX+pzLjLrVTDxf+pd9e2lE7zG8n3CXhoQc+ZH4mRx49sFrV5hh2HVyz
	zlaDpvOo1nqZbZuMOwF0qS/P8hTpDGHTlwOA7FacTwMC56UMQJDYsE+RIa3tM43OlS5KHXJBHyx
	ZIA0gEneqw6N0vhWinvPMoaPdaeu+XuYc7Xxqzjl0v9wP3q2zyJbfw/AcmHAwzN566yhgb1GEYt
	IKUOGmfOqP0w65V0UromQvmj3SPWeMkjSD5a2StXEsQ1leXXvuzAFT+nCwM7kaHKON9FuExmpFF
	dH9FiH7zPU83X6xyZ8iY9VuljyXfSecjGOovnZsm9jT30r7R0TOdg8l2fFKCve6VMvAvwxI0+h3
	L8ipjOZQlHPCHoUT5L5f3YMf7ioQPtrF10/GLzemwDKZfr4IXhwJJQbx24K1ShmyEKOXutGgsNd
	j0L7zehHmmVWOj/vVdYz+JNgQ+rMfH7fAIOTpobwrK2Oj8xCI37vjRCC9AGLv6t3Ke5SRXCvdhj
	769uMn2mC5lCJCE1Z
X-Received: by 2002:a05:620a:7085:b0:954:f5d8:85e6 with SMTP id af79cd13be357-955a2067688mr755334085a.22.1797956267952;
        Tue, 22 Dec 2026 08:17:47 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249e3907aesm25732996d6.45.2026.12.22.08.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:17:47 -0800 (PST)
Date: Wed, 23 Dec 2026 00:17:40 +0800
From: Kairui Song <ryncsn@gmail.com>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, kasong@tencent.com, 
	hannes@cmpxchg.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	mhocko@kernel.org, wangzicheng@honor.com, ridong.chen@linux.dev, 
	hanchuanhua802@gmail.com
Subject: Re: [RFC PATCH 0/6] mm/mglru: allow cross-memcg aging and look-around
Message-ID: <ayqhXxGisAQkxQEb@KASONG-MC4>
References: <20261220060245.11903-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220060245.11903-1-baohua@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E5FF5180013
X-Rspam-User:
X-Stat-Signature: 5955r8zwjpbkzztut1ws31imscxjwste
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797956268-311540
X-HE-Meta: U2FsdGVkX1+4Ur0TSK0kLu3d6er/GFkrptjY8Epdkt0uT0UwFHwEFrKSyyGqrWQNpP749tBq9hDpYkB+9G2SmOTJd6vXdJ6IiskblLyfZJrSRYVxFg0CbLwL0IUxOzTEytC5ipCHsKngDiVZpJ0tMjuuYRaXckdMdjIJExUtedtFdL13Ti9V4tz7RFGle9Xrc+xZYThPJSsBCgN8YPaSTD3uqnDVFj9Mc7c4oiD6imwd5l9nxeyBegD8hB/+/O/YvMh6CTqSipf8Wk8jtJxY3zU1yx9yctWv2Kf3LfLQpUXM/5d6NjeIqVto7g/yWzba5OdVWXI9kzNXclFlVJsYzZ+vvc85eZ1CXdbRIBhYpYh851onTO2zSpimNUrP6Kob393MARMLOn7b2tePvyaPn/Jc5AOQnou/rZnCR4fwqpJnw+UTghGPo/Y0+amzoQLO8Y6LS9HHJS+8DPBGHgxe6NJKk2RDuL2YZy8kycgoo8lCBdvABSs1zohvknvTyRgBMgNbA264+aDV2fwSdK+b46/duNvcFMXLurZ6xwrzvY+3oSARv/qlbLo04PbdTKktqjeEo9RnO43Urv9adXzzPmMOx+E3DX2zhfLAwgkhAtb4T2Y77KUMhIxWVeVsw3HozYdqN9CtJiODCvFW9MOMl0v860aoK8OImXpnOhC681zYFqFSvcdnuukFkye2WZHHwP4YiYVoHruJdosDFEDceeeG3w4iwFiJRjeBT2QvJtI0Een2vBW48JDXxSTA7DjbjC38Q9XRlfYcxkDAX7JCgzHmXaNcZf5Fzvu1ZCcxbQRut2kXTpgYUxemSleUhtnDOOKW85GuuD7WJFKpq63pegCcgoG5xIx01Fgxkm0IpzIu1cryNu5qHaZLsOazYAjH17DjBIKqeHqHXIMcAAG3xFaivdOgdvSvVLVWQOPx04qy0E0+lyeKfaQEVc+zu/4dg+6sYfvprmjP9hZSBsg
 vB0uCtm+
 gzL9zLpQt5yJ3Iptsy1aQyHySSCascA+I33xuxuUa2pI6QUQBXNsKIJJnxzLF5OSFjDAjefM5FPg0sqn6jKJSzu6cYkR9lYFgVaX++HGqsFBcz4iRrzXdeV50Ov98rhei2qAWRk2+WHaXkVvSoAUEJRO9+jcAIYIGENGyQxldn0xrP5UqQf1RXDdXWeh8UyUBhZlk2hRal4chmjF2qj21kBYKQ/a0babxtz/1Tq+SAJa36LjJMU/zYcD/7KNoFv+xmVtr242K8AVZ6H8pyLHM8wn3snA61fLA7K2SCSXkelqi8D+APmnnIt9y5wycVbZ2V6Q1iVgFTByz3xGvtWKnDshgp18Q8Hur3x7bWyLxJ9vx5u+zx0yMpNNQ+U732TM9ihF+wzjxqYx6gpjdU4dULX8mBbg5YLYQaNOF3nvvDJUupO/3pjqQTq2vhLykaUVIp6vocnV6JlAA2YVqHotIPwjrfNYhwwhvNopBgF0zyD6WD8ms8K6SGbwJ3kHpfIOd/9brJzWddivcg7AAg61Om2g2jliYtuM70Z2R+DDdawC0VD9ViQI5J2jhtNdBEsFVLewwlhmRTqWITyYEIQJnw6CWPA3ApC4Wnh9nXmrFGOQkH6+hr6PX4wZQ0ZNvYMozJismc5/iz5yYRvN3HwojRwQFzA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 02:02:39PM +0800, Barry Song (Xiaomi) wrote:
> Shared file folios, such as those backing system libraries, can be
> mapped by hundreds of processes belonging to different memcgs.
> 
> Currently, both aging and rmap look-around skip folios that do not
> belong to the lruvec being scanned. As a result, even heavily accessed
> shared folios may remain in older generations and eventually become
> eviction candidates, requiring expensive rmap walks to discover their
> accesses.
> 
> Observations on Android show that such folios often reach the rmap
> path with mapcounts in the hundreds, incurring substantial rmap
> overhead. In approximately 98%+ of these cases, folio_referenced()
> finds that the folios have indeed been referenced.
> 
> This series enables cross-memcg access tracking in both aging and
> rmap look-around, allowing shared folios to be promoted in their
> owning lruvec regardless of which memcg is being scanned. This helps
> avoid expensive rmap walks for heavily mapped folios by discovering
> their accesses through more efficient page table scanning.
> 
> Barry Song (Xiaomi) (6):
>   mm/mglru: simplify folio updates in walk_pte_range()
>   mm/mglru: simplify folio updates in lru_gen_look_around()
>   mm/mglru: simplify folio updates in walk_pmd_range_locked()
>   mm/mglru: avoid per-folio RCU read-side locking
>   mm/mglru: remove redundant NULL folio check in walk_update_folio()
>   mm/mglru: track folio accesses across memcg boundaries
> 
>  mm/vmscan.c | 67 +++++++++++++----------------------------------------
>  1 file changed, 16 insertions(+), 51 deletions(-)
> 
> -- 
> 2.39.3 (Apple Git-146)

This is really nice. Glad to see LOC dropped while we improve the accuracy.
Thanks for working on this!

