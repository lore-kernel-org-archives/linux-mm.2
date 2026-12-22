Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 123DD606A338
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSVMcF4x
Received: by kanga.kvack.org (Postfix)
	id D9EF36B05B1; Tue, 22 Dec 2026 04:08:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D76596B05B2; Tue, 22 Dec 2026 04:08:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8C146B05B3; Tue, 22 Dec 2026 04:08:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A422F6B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:08:04 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 29A2EA0232
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:08:04 +0000 (UTC)
X-FDA: 85571042088.25.0313C9D
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	by imf09.hostedemail.com (Postfix) with ESMTP id 4E4DA140007
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WSVMcF4x;
	spf=pass (imf09.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797930482;
	b=X7oRWig6DdFOr0BPBPW8DdcC0G4PGXatIN675QP4MI0Q4YJ8ci4Jd5Wb5E3ZNo4OPme0Ru
	e1ZcC8Qxyhb5lMCNrbKEnSE0sC+CZUFXPGLnI80cM+CZ4TMh4X15+f22huE5XNyR03zeMJ
	sX+MDUhoxDiwDVBSXsaNYhflNDdNoxw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797930482;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7Trao/QNXZVTJH3gzZh5LEcFUMQFvu+/lp9zAm46bXk=;
	b=Wm6bzN6xK5wV+U9ugQrf5+O7nJ56itG1k2ORwdn1YJKEGzBCOuLlRTT8ykjaPlxN0Vgt5I
	NWPLSuSf6QadvAnKPF0WCEjnEVtMtLiewI4W6nzKxmJqlCblgxhZrwVfemq1jvJLamXSx9
	Z/I45dR9TCuAjd2ugPoSwogI05lKyFI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WSVMcF4x;
	spf=pass (imf09.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f23e273f34so282051b3a.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797930481; x=1798535281; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Trao/QNXZVTJH3gzZh5LEcFUMQFvu+/lp9zAm46bXk=;
        b=WSVMcF4xyyBpOQMczwvfMECmH8jFAI9ILEbi39p3ETl0tc2RRS1qCewQBggIGCTAE4
         5ehpWYkZisJzgN67Ro9Ei7TRIorxA6npyo8EZPG0aIkVV2JytmGFPuNLgYsojjn9Fosk
         PAAipG35xu38XVjwt+4x8BZDseMo8b0mvyQMWZ308UKLEE/z5mVxFnS89Je+OU5aWLjR
         gBCsjWRYD1beUHTDInu153PvvdiywolJkeNehJVv76Y+hzPQ+5JGvKsuZn0X3jwBFV38
         60vvkaRUuatuNcnqb/Ct8mPMOjN0phKATyPbrvZr5uyHsBB9bREcFBzS/xiuHrws3hGF
         1a4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930481; x=1798535281;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Trao/QNXZVTJH3gzZh5LEcFUMQFvu+/lp9zAm46bXk=;
        b=OnD0DtXUWi7GwOwJ19F1BRIud+sJaYgnLk6DRf3EzZx7gbvG9gJxblcpaC7OlZuDsV
         IgxwDmmL0TgtzFYOkNn3RlG8E/st8YTU4wXkpy/bIVnnSwTzziHRF/Dtdb5y/UgTbsHj
         6mXMbF3+jzewyH+kjeR1bGVQJwWXRWD+a1A1lVjJRZf0kuNm6RsxakN+E0RSzgzNsnW7
         2Y2BzhBrg7mNhrHsjbl88wc/TmjpUiACFT0Aw9qr1nfnF8KPfpFvm2mvRN9n4L1T1N79
         J6s/G0Hmca2JiJFqJNHxOjW9ptIpRnmTxlE+BEAr8QkluTtN3XjkSz2WDvysvFEXvWKT
         D5zg==
X-Forwarded-Encrypted: i=1; AL+hErHwfWDYAwKC9NkhgiUgpMPVGFb7LJ3mFb1RZ9UPl43U3U2ppUfpsYzsSy35/4AhaVKkZquEkwJNMA==@kvack.org
X-Gm-Message-State: AB4q+uFK/0ep2sh8o2ZLBJ5ufzl44+QjaIv/pIZ2c3cDIOEFGGNF39Fa
	UW85yyMz1p+uvOFd5Qe1w78JBmhyt8r4+m0APo7LWCAF8wOGcmekWFnX
X-Gm-Gg: AZFdTZdFm2QpOhAiOck2+1HWpQVcNlwH6hF+VjMJm7iQ9p/KS92LwUBC5qpPcX1ycWO
	zuy32JPlWWwg3DZpdEictqAkDPNjqI8jkSvgVKcod5YJqfjvs7VAyGFz4XTAzijZGZnMwlD9n5c
	oHLMIJ/LgKPP9hKuAy27qJl0oYmFohXpC3TtB2Wej0VsB8+cjzAWFlgggqlwNq95WEuUSqBNTW3
	YFr6rWeNrRy69tRcLo5m8OgZwUunqExw7EO2DmfVsYko+bi7MFzjFs5GRsQ6wTfqM594gIgZjHJ
	jQwlbQbWSqkiNIac4YTGjp6ViKhLNfjoFxRHKr2iz1cvPpsBA1mWUAaJlopWgbE3AEGQesDMGG1
	z3sU/npl+SacjWDcE5X5LeS8vY9xM9WU/d2kL3Edb+fJ+lYQp1VvBoBxnYLMduEAx5uWtiPlTQt
	iqnLqaszsTz+zmfF3pz/0fS7GNDyOYSCf14MxJPXZ/d0fCQdNEAMd8oTMpWpoRS18kChieTEaYH
	nLysqzo0PDnoJE5hm5mQL4xvSsR3Zw+ua4PLd+NUm2r+8T88R7Du8nVeEsav5wCOR8XXa3tVUBy
	FB4SzoKmT+YBwpYjY6p/K+GH6to9VoaVwI9gx5QEiqqCQPTYUCLDv1lhP6JHlL3IL8363iKajyP
	c1KNDlPg=
X-Received: by 2002:a05:6a00:3d0d:b0:8e0:a955:34ec with SMTP id d2e1a72fcca58-8f274d8aee3mr1250720b3a.44.1797930481045;
        Tue, 22 Dec 2026 01:08:01 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.11])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm7759640b3a.29.2026.12.22.01.07.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 01:08:00 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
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
Date: Tue, 22 Dec 2026 17:07:44 +0800
Message-ID: <20261222090743.24057-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222023229.57936-2-lianux.mm@gmail.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com> <20261219080037.83640-1-lianux.mm@gmail.com> <20261219103917.15356-1-lianux.mm@gmail.com> <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com> <20261222023229.57936-2-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4E4DA140007
X-Rspam-User:
X-Stat-Signature: dbzxyqsfjgpgb1tsdjtmu49u635b166t
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797930482-895506
X-HE-Meta: U2FsdGVkX1+D4JIyGJoJcAvWHfAKC0qcAjX+xdgeZL3KkrncVJQj4dpTAp5GghVG9fFHQVzP+tYIm9FFclHULk3y45OOn5Q43lowmDb8dtvdYSCzjPBrh2zeBzHscD9WKN46pZEbng9P1If3US3WAPEAvj4g31Tytuvwhv1r1fKhGDx0uRZ9mLGhrQqlirMMhWftI8XzZLDyjk1dMsOGztgaUjOHfnCn9ptJywbPAr4TK986OsAf9lHniNR8vOgkmCdhD/Hj+HLvwWatLUpFie13Q1U1mrxaHCRMQmfN1kPPXRq1jrL0UzPnVgfS+PEvwnM0IU5+5iKJSTyelLuYiBYHno9O/5ehQ7tkQFjfYbs2YV1PBnQbHQ561MzaiaTCWs+AY/iIAdyGzofTG0BKnLy49xkg0am70dLgcye4eFBgnYpGH6d1Bxpj5fS43aKReVPn5i6AMHptTXGNPKvVKa2cj4jYCI0whKYa78MPN+QSN+J50auYE/Z+W3OL7XUdwraYEVDl55PJ7o+fRxeUhZnQcsetlI7ma1NXZCoq1Dt0z6DGur6sPX13JNQpO9tddwhaipLVyElDPZf9waLhip5LPwiucFES0ZY/u4Wz8yP5T69i4q8mtZuTWA9p+4g8goJnk6ljToO4Dmz9C4SqoV+bvyL780yw7rWCgGcN6I9bHGD+10RN2iTNCFSunoMIY0LTPMhlc4+hUyPduqZs4SAQwhc/A2hVmHcZ6Uj4pvVko3en7aFkiUsyrhWkSYK8z9WKNzrvCZN8CspO3EWOFxExI05jUKD2t9cYDqqAbAvGp33GSbK6dljmIdmoxNd0UlOPxpvXVvug1qbbvpHdCxAEqumr9vQzCpHXJ66EIVnlLuPtO4hlJ16+Kyrf9MUpcriF+wntqDi+MOjvoo0bev6mZHQdxL7mEWZ/1j8isASY3yzh1xhzFDgmo1QyoV0J0BUPUtHiRK/37opc6oq
 4JhCNwv/
 u7NKu4JpSWxYY8C3P5Vj611KVkLiGOOq52cbmPDMH54Z62gveHENeyH1q00/fEAViOMzPOpZcgZCy0mjq/luZtTxPbtqe12DssCNLLWJe/6I860cP5jp+E20VdExYHP3Ov99+4r+jePpR2sHMlBA+ph9tRxYtaTXG+e6uF8ZFV4/Vd0mX6LKNICL3Bl3PqP/e/imYtw9Zt/pokthsh9KOxqwTSObFPuqJ47Bz8rfTzQfNoxiZ5M65YigTcVB2rM6GlWDVI2LTVgjgWXpv+6BGWBQtoJRuzlVBB2UeZzeiwFCytsidi1z5gvLfA1ez2THnOlGwwo4BYzcEG6+UGKmZwJuWynkrlIkVafRe1tHwOVY1LZBMigTq6bkbUDn4zrfB/Eo8jLQRsFpiiIB/kZT/womOaz+bkBA1kEER+K1rODC/hsemG8SlO1dq1SKUxCUy3dCI3oj+DNeYEg+Qj/z/EGScq4DDxJ/pFG+m/ckTHkBFbuF5T3qSpf9G0HvnuhOJsAPLAAcCSjkXurSRGXUENKStw13Ad/b9Uk2lr44aCsxf3fFcSlhYjr7jJbCx3BwMsFwyBuNfx5hAap4MSTm7Z5AzZTAIBSoO9naBTBy4Bnwm81yVlwwDEqwiA7mRjI2yLnZwmJOUEglqvfKs0ngtZ6BZz0dzwubqiTiu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry,

On Tue, Dec 22, 2026 at 10:32:12AM +0800, Lian Wang wrote:
> I was wondering whether there is also an opportunity to batch
> frees across non-consecutive ranges from the same pool when
> the caller already has those entries available.

One important detail I forgot to mention is that our production
kernel is based on v5.15. Sorry for the confusion.

The gaps I described were observed in swapcache_free_entries(),
where the per-CPU slot cache can collect non-consecutive swap
entries, and sorting by swap device can further disrupt their
original order.

Looking at current upstream, I realize that this particular
behavior no longer applies following commits

  3b644773eefd ("mm, swap: reduce contention on device lock")
  4f79384a25d5 ("mm, swap_slots: remove slot cache for freeing path")

The current freeing path already passes contiguous ranges to
swap_range_free(). So my earlier numbers regarding batching
across gaps are specific to the older freeing path and shouldn't
be extrapolated to current upstream.

The question of how often size classes are interleaved within
a contiguous range is still interesting.

I'll repeat the measurements on a recent upstream kernel under
higher concurrency to get more representative numbers for
this discussion.

Thanks,
Lian

