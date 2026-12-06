Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C61B5606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 06:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eIAZQuh9
Received: by kanga.kvack.org (Postfix)
	id 67B876B05B3; Sun,  6 Dec 2026 01:38:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62BCF6B05B7; Sun,  6 Dec 2026 01:38:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51A586B05B8; Sun,  6 Dec 2026 01:38:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 163486B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:38:05 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8FE59120755
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:38:04 +0000 (UTC)
X-FDA: 85512603288.09.1DA4B1E
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	by imf04.hostedemail.com (Postfix) with ESMTP id A904840005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:38:02 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=eIAZQuh9;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.52 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796539082;
	b=GS1VHdgAF4vhDORg01lG15dM5IytMx367QSe60HHrBRpKw8/MMB2OZudgUZzi6U5YJqtnX
	+/J9mipvnIiWnaHryahK2o8SD2KiAmj31vcI/6UwdpXAAUOlgrc84ZaoVVS4t0fgGOpMm6
	s+m28DgbfKCLx3cSPrRAuMWTAd8ZVjU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796539082;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DJuH8gs0YdnBgZp5EGUcKq3rW9GZx4YThvG3IKhZjRY=;
	b=ologPNgd4ItO3VH7HAx5YBbWZ8J6v9ObXL0+LwivHxPLO/WW7I47m6wpiUro2O9J5YUgF/
	4FdloZhpZd4sTtpUDGrCsvVbxsSw4BEagmfuonHu0uXnSywbRdM1S6ZLswJfKwpt7OPyjz
	pyb6DACX/ejZE5kbqzE/suu35UcstD8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=eIAZQuh9;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.52 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2370599c88.0
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 22:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796539081; x=1797143881; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DJuH8gs0YdnBgZp5EGUcKq3rW9GZx4YThvG3IKhZjRY=;
        b=eIAZQuh9Z7A4muOG//Ugafcg/UNfs9w+kMdTBlNWekDMh/O6PbxGCsL+4RHKg3u0yw
         MjW2ZNYL2cvkkn7zqS0lpivzIkk6xEqs081oIYQWyrfGHrfHRtleOHjYFLwRuK0Ydwpn
         UlnCAByk9MmBOKAIS8+5NsYvRYDgmqcKzNOgw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796539081; x=1797143881;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DJuH8gs0YdnBgZp5EGUcKq3rW9GZx4YThvG3IKhZjRY=;
        b=aXYtspYLAPQfF39pQLubBp7uVGQ40jehmVZjIBlJeokFBb8dDr58K9mUuKDX8jvgh9
         MEVnXoj2riF0Qnu0stqiDLSR5IrNi31AbccLgNKXzdn04vzPdruszqlOROhwQxTR6Qu9
         irt6mZEiCtVlyjacI07DLu9S301m/cIKU4sHEW2i44ebqL9tQ5XvzeFtVAkEqlJTd7/J
         1OSZgSFyD1jbdfuQsAwar6kl+bsxr1oH+wNi42gHrBYOQAtx26fFyNs9Lnp74sF2+DJW
         H63SjxRTtHb7laI4PlSrkOICp6PmyBsCw/mdZSegmhNeGTabXsfuoT7iGDNaPXnk4jUm
         v9iA==
X-Forwarded-Encrypted: i=1; AL+hErHoymfLG9XoQMQ2DZDB+/1QJbYP+kFTy+S8CS2bmV/aRgbFL8WQiHByriu5ue+bMtQ8F0LhcO8Xpg==@kvack.org
X-Gm-Message-State: AB4q+uF5ERo4JCiSLRL9OV3Tm4jnpaxJMPsbwLnOLSeAoLf7j0pgRnSJ
	RSOFQKY7q7F1EOF4D/T4z38taa7x0deYkNjA1re68pBX8EGHbEofwmaMWHFmbRg6yg==
X-Gm-Gg: AZFdTZeulX6UiSHKHsNmBPRTq9o/nkudALar5/aFU8Uvr+5rg44Ea0qntcHzGIcRtUp
	em8JeH73gMr5EYdVj6UlmwhiZHG9UDQLGhUNKFSCkfQsssulEybonOUCTcR9EQbFpxujJsh3Sqn
	2MrWmy8b2UTks7q/Kg4yzN6sEZbvvHlPjic7azRRnWGUENmTMzbNHbRR1KRZT2511xk4CTnLNs2
	J0yD4HXAi4zZq1xl2RHk0Y1fPo2GNCQIhy8ffnb2tnBu9gUdVhQ62xR3M5Q7U5odBHXqEAwYRhb
	Fu3C3vp16Y6kr0euGQDm+LMw0J5V6d1AZp5ly8G7MeDWbNV+toAl/pBxBkQ8EGtFNULetiI3nN5
	tHq0gM4VgOdHy4hEDJkk/iRiLyjWFK5p50VMRTijSdKKqYwr6YJ0pqeswTvCewo3EEY0R/0hZ5C
	52Y5P9ZIzr9ZI5y8an/15F+sK8u9qrYYRQ2UIrFQ9BpMLO5soCwGfvvrgO+KkbetXh7cV1mL8B3
	MqMGHvROCiPDrSNDAPiqGoDH3Rym3wjVB7j9W1aYLl0D0iHHRM3hy832nKEt6r7XcSC0rzFs3iN
	LijdlLwAMe65QuJzHPngDTxY9nfxd90HuoP4wrqyz7MHf3cPVGIiqPtzkoBgwhI91shi
X-Received: by 2002:a05:7301:da85:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38751fc3beamr7663512eec.4.1796539081090;
        Sat, 05 Dec 2026 22:38:01 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm28297778eec.22.2026.12.05.22.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:38:00 -0800 (PST)
Date: Sun, 6 Dec 2026 15:37:53 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Xueyuan Chen <xueyuan.chen21@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [RFC PATCH 0/4] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axUBwGRik5EDBvGL@google.com>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
 <179635291992.1911544.5833379956441668587.b4-reply@b4>
 <axI3n-HQ6vKxRmII@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axI3n-HQ6vKxRmII@google.com>
X-Stat-Signature: t8qopnrxf4wnuub79xe3bypah3tkn6fq
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A904840005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796539082-80080
X-HE-Meta: U2FsdGVkX1/ra+sBskaBsq0dZiLpngJlhiZbbrgDNaaNMBiDbSz8pNvAfHFeRQ1rDOgBHwW3wI12e8kTZSCDlKNKo0q61FRGLRJmEDhueNDyRqQTT8n6wr5Crr9aRdHd4CnKCmlCVrsluLrR5kYC0c1qKva5wMQ136EW3BclNz7Z1AF/IM+FT5EWIEsYb8pwYz1rZaSmeT01en1V6XcwWWuZE1PzgzNQw4o9hCFiehPGljEJ+iuaW/5nl4JDYIk9nf4n+CB6/lbavlYLDPzQD+2CXOp2iU8pOoMwfDU4fits+KM0KWYS73MwNEi6XH3a8VgwkDnIxdO4d2L7HaiAdjf2kQMRF8Su0/+1278A3K2pWvPaveQzK6fQVA2E5Sh8WtgFAKO4hTbpIeNYpy2PMf1liL5cHAgNBu1/VqUIR73/F82YIjgTiiufQdWaRJTIFlDtODaAtlbJGpoI8oZOVoq7SdFRrOHWGIObMO3VwCZz9RMM8iXBH3JGcldqGnDbseAPkvIsLXaDd1E8LZM1RDtnyXKvXeblXrxchSJ0UTWYCeMKafGDp7joHsKpzdYqOVPAeYGyHvZ2g2ZpnV5jkRBVpYh8Vd+iR3fX4Jkso+B3bnoseVU2r+iJqX+lUN78KLR2/SeRhy7bAcC3TcJw4HRe+MAAmtQ3+nsWOsI/QEIK3T5O1SXpoFoLWjo4XbscPeQzeoAGpEgn7Oje4mMOdqnraNL395x6dyzlnZ922SZXEo0t1HUYjod7Fjl+Pw2qjmpnaO+oCd3GCvSXXPcl7Okfjt77YBviyjlv4eUVO7w96J9xuDWBkmQ/2UbgY6GoMhCXZrFvTgE6b4D58p458Eivc5L9Ee0Xpw7bhQk68bOtJCvk22xZIQRyV0cmcAV9oH4vffLQQ3CBz44pqhjR0R4gdDRiBS/FZEodJ7YtrweAEwwiss+YgvOH/anxXXAirn3flBK3psmi/aO5EDo
 lQtxRSh/
 QXF7Tttb5aeK+Vcjh+WaQ2Ae8hyN4++kceegyHAO0KSDpLGWNc2CLiCdSbkq6gsinjurx0YuUJdp6pgaeoVlHW21QQyByN5SO+WgloWxCgVBtuoGBcladeHDt0M9biCCXr4sSjy+Bp7CINuvqihWsTTuopB2slYwi6tsvH1WBW1hgS0r1doJukcgQGTAkpsKbXEl7nHYzS6zzQKIcbpAxCjVeS3iRxP8el1QNaxaIXogzy3x+7Q1CgzpArOcOxejKyuuv84oSXcgl9cE1iTIHr9X9UgTmtDxEaGp31mtiUfFKEBBwZF9sNDayEIVMLjnxb+a9tArokkBqmzqEHUUxjHnZXAsXHR4VyTUTj10w70WxxE3o33Q+loC6MaG9ed5BT88fvH4bbIOGCGqnD53wIvL+WB+WndlkHshQ8WkhD0yhAcvS4RY1WGcBipM1Oaap2kSQJWMEI5TcCkuXZTb/xxf01NGEsPyONC35xtFnjqqW/juKOfoJCTbt71mxbPcDaNtJTD93r44bNorZ4Q/LaOGutY8i74UY4DhpUKc8kN+jY9NFCqx62pcDBOKUOGHcNhS8sg2vVCtSxk4xOW2O3D2OT4JFJZE50RhuyZX3TgyO1uaRQpIsBk+YirBQgt0Si1NbQmKDbs+TOHWUQe7lqypY5A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/04 12:49), Sergey Senozhatsky wrote:
> On (26/12/04 10:55), Xueyuan Chen wrote:
> > On 2026-12-03 19:13 +0900, Sergey Senozhatsky wrote:
> > > This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> > > Pixel 6 fragmentation numbers [2].
> > > 
> > > Removing the shrinker avoids mid-swap compaction stalls, but without
> > > any automatic compaction we risk regressing memory footprint on systems
> > > that do not run a userspace compaction daemon, and on systems that do
> > > proactive swap-out without hitting memory pressure (no shrinker
> > > triggers).
> > > 
> > > Replace shrinker callbacks (now removed) with deferred threshold-based
> > > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > > configure or disable it).
> > 
> > Hi Sergey,
> > 
> > I wonder if we could also consider cross-class reuse to reduce the
> > need for compaction.
> > 
> > In my Pixel 6 Pro workload, I observed that the 2048-byte class
> > grew by 3.5 MiB within a 2-second window while other size classes
> > had about 125 MiB of compactable memory.
> > 
> > When a class runs out of free objects, could we try allocating from
> > an existing zspage in a slightly larger class before allocating
> > a new zspage?
> > 
> > This would introduce some internal fragmentation, but might reduce
> > physical page allocations and object migration during compaction,
> > without changing the existing zspage layout or the allocation fast
> > path.
> > 
> > What do you think about this trade-off?
> 
> That idea did pop-up sometime in 2015-2017, but we were never sure
> about it.  Borrowing free space from a higher size class comes with
> higher object padding overhead, potentially, so we never explored
> it in depth.  This kind of changes zsmalloc design, from being slab-like
> to managing free spaces.

The last sentence in my previous email can be ignored, I don't
understand what I was trying to say there :)

Now, back to your numbers.  I guess with threshold-based compaction
we won't be having a problem of wasted 125 MiB in some size classes.
So maybe rather than counting on possibility of lower size clasess
borrowing free space from upper classes, which they may not do and
then we just have wasted memory, we can just free unused memory.

