Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B9EC606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfAKOr+X
Received: by kanga.kvack.org (Postfix)
	id F03BB6B05B3; Mon,  7 Dec 2026 08:37:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB3D06B05B7; Mon,  7 Dec 2026 08:37:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC9FE6B05B8; Mon,  7 Dec 2026 08:37:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BCA5A6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:37:54 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5DCB41A08D8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:37:54 +0000 (UTC)
X-FDA: 85517290068.26.669E9BB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id C55EA40008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:37:52 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dfAKOr+X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650672;
	b=X/6J0CJ1EX5shVLJ9QgdwaGeMOaw81VDb8+VXXwOMDN2/lGTod3rMLq20P2uuiEis9s9xM
	RDbTEP5pt1dIrSlIne3LmP1e6lMRNRUoTWlNYKHa0NOYggfGp8jLKIA7aQYHbPfpbMjtKe
	ueJ7v0X049bJuwYNrKS/3pCezFk50Tc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650672;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=94WYwKpKr/MWcRBdxNw61kr7nwIp5IM0V9kf6wqUNd8=;
	b=S8LMD3TaSDM8ihbGyGcsDNnKf1RglnOpsNRt/MT0Be0gor45vKn3vMPvK2SLJ8WP1dm+e8
	rQdbKHbSo3M79/tBu0KT48BzdCM/9Kc9gWtixFCYUop5KftDXp2OikGPKBuN0BMa1BOmTd
	WCj8Ea2dbotbdP0f7gKczBRT0ICDhng=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dfAKOr+X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5399C6184A;
	Mon,  7 Dec 2026 13:37:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E9201F00A07;
	Mon,  7 Dec 2026 13:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650672;
	bh=94WYwKpKr/MWcRBdxNw61kr7nwIp5IM0V9kf6wqUNd8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dfAKOr+XMpGMJzKnQNKmAv8Lk25a9h7KnwhA06XBFrTVvJjNwWTEhIyjqdt2oy3Ea
	 SQAB6glFXTSvWke7Z/VaR1wgn1jZZvEWgDuonCvyCBLosattRTa2yHBfmaXnslw90I
	 bovL6j80+vY75byqOb21FCEH1/N1oA8XqGUAqC7VJfk90d4uzZFzcbm/qG+ez5cfMD
	 cnyCSL+5yN9IMn13mUvAuLy6YTEPlpdqCIAvfbGCD/PEuEE6GHh/mtN9uX4QSzPLZi
	 WeERFB9S6h06xdIV03/vhHHOGaAEQr7dkPkontZ33xbALMdO/rtHM7kk9HrA2VIgJF
	 dgWqpUhRivOLw==
Date: Mon, 7 Dec 2026 13:37:24 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif <usama.arif@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/mincore: check each page's own swap slot in a large
 shmem entry
Message-ID: <axa2X6pE4bNgAqWk@gremlin>
References: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
 <20261206202147.45452ba4fe03ab0cd5464718@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206202147.45452ba4fe03ab0cd5464718@linux-foundation.org>
X-Stat-Signature: rz3bmr1dd4p8fd4cy9yz575x71xbktid
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C55EA40008
X-HE-Tag: 1796650672-715805
X-HE-Meta: U2FsdGVkX1+Xnqcp9gg9xb45Q7XpLLMQo6pjRvpSSqC7ex2asK7QCprYpixHIebAXG5KHYiJ/vsi+2zHz++jj2IWmE7x8VTvnBpLcboR0XNn47yLpxp8xI7NOQLjqVwQIuxbSOnzI4rtMWvX30ZUtrKtpEf+4tEhJAr0BhiKREeZUgfXKNrTqdPKiPY0AWJzHfyEXS1CLhf3+oJjaHZ2/RMdyWCLW1HEBie+W0oZMUNrsZLKN6y3BEmRKhEAsSzRDCGl97Uz6L05BnlJuIFYoK9V+H1fdVSVn7CAIyPfDC4dx0jOai/wda8i+zK6K+Jd63cT8BSghspJE3Ng1YIIft/4ueV9Xg/iUKMf8b3NHAwtaEqH3IbEpleOEuLyeTUMC0is3s87MAkQ53Z3zpieZLWkqdFDH4uylCduk+r5eNef2IN9eDkK3kDtNCILrRplHbPVHrQfKNljCE0Ha6GM15AIt5Cb4VVXY08ge/5EqRx5tkjGhIm5v2eP57ffUqZx28Qrz97uyO/9bjmijA4ojXbp+KiYU5xHVffrgYoEgJ1+Ro5j66MfOOnxPrh5NaMca7Nb3wDPoBfyuASsMLZQYW40Prihjqqetw5H182hecgB1jLfRwOhzac4W2DbR5KmGLhDgeG44cxstlzKGo3zBife91vHHFAp2fvCB0q5soXI12i5ISdaRHDf/AeRnwh+lLEjVi1t79b0DJhta/fQYoqwB8H4d1lXmiMASkNINaYU+X0aVE/XkMvcjUKKBKkmpRSIn7FYXdaJ6jzwfy5RLY/p91PqLug75jZO/VJLBtVDtP7ln5ho+9eZfh+KCqzlWID5uFciBFUeFXi3veC5V4W9+vUumO7AaHS5moFNJ2dlSlXy8iRyztCct8yBGmeknM7GuPn7Dc4h27Ok/O6d9odtIk40vceDchWGrafGsY7S5J6l9THm20w8LDSU4aVplkg5YiH4AZ/2La6v48f
 UQuBeWHg
 HFWvcbPf/Eha2fmiwQjsSWoDcEAkCKzllsf6WLZSLCeQ8VXEe+i7HrETC2n5GvaQXRj4Bz/e5ACrOCgaOHP4PFPvm5enDUQ1t4lDtioKubDH+RI99/J0c8RZmEbYan0ozwjy4SF7tawQU0MQYnYyyJ4qE+jfEWElEj9u8iNLMaFULmrtXIRynCXIiED0apT3jLYQKko/j3JhPuXJ2TWIY105Uom3thoPVGahtR8oU0VLmrVaMTqsUGmtcmpVuuLPiFog56OL6sFGUe4c7EYfLQp3cwCVyRm2YcEVXiQ39IHjM8OhtwaIvsJiquKsqu4a8J7dtXkwryuiSVaeJ/kF49YI4V8q6n0vpBJIY47ETvOL0PZZJ54ctbJfPxyGQBzU9Xa/EiQzyvxNNwpZc3tx5cqh+nhwkhdF7AqVa3UOkES73fzwwXkQoxAljiMd0EzBbVkKnDT01FHB7gk1VYhxytzo0lBLEyJZTx4Cfd8EFRGswPJXn7BfXokWFuUFfCu4AqbqQ27+8C2E3De9ZtdA2/Dg9bBVp2mb9VSJmMkyXDd5yhu4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 08:21:47PM -0800, Andrew Morton wrote:
> Your fix lgtm, thanks.  I prepared and tested a 4-patch series:
>
> 1: add selftesting for 2
> 2: add selftesting for 4
> 3: your fix
> 4: fix MADV_WILLNEED
>
> I like the selftest to precede the fix to make the fix more easily
> demonstrable.  This does create a tiny bisection hole but nobody will
> care.
>
> The MADV_WILLNEED fix is somewhat partial - it brings in the memory as
> order-0 folios, which is current behavior.  A later optimization could
> make MADV_WILLNEED use larger folios.
>
> I'll send those out now - please review.

I don't see anything? :P I guess got delayed?

--
Cheers, Lorenzo

