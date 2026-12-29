Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AD76606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 12:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWKPONAA
Received: by kanga.kvack.org (Postfix)
	id 632346B00EF; Tue, 29 Dec 2026 07:47:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5DBE26B05B0; Tue, 29 Dec 2026 07:47:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F2456B05B2; Tue, 29 Dec 2026 07:47:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2727B6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:47:35 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9B0681608C5
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:47:34 +0000 (UTC)
X-FDA: 85596996828.08.7515BE8
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	by imf13.hostedemail.com (Postfix) with ESMTP id CBD5F20005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:47:32 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cWKPONAA;
	spf=pass (imf13.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798548452;
	b=N+a69I0VW40SXAG3ow8bZRoQ1QcjDNqk4wg+lMzw9dWAT5qm2sn+aQIyo6DfV8a7uux7vX
	gMIjsFSN1Re5VNSsWvzrkZvi5okDgvRmYGMGlM5aoBkDMH5M2UhX5Jx5ANhgkSYmoIjWf5
	iSkJm+ne/m5ClJ1BvXb5je4o6TRvS3k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798548452;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OY8Eulpv6lbhzSR+BDqUHRNw4mve16AnuRKweUTWxzQ=;
	b=W1IkUTnR/7KQ7Xn28EHV0Y8xVQI87kwfgeDHF8HZPwtowXG+aOKIoDIsQiaF3P5RWQxNJj
	okw4ReJpTIz+ZV7RlPzy6Gj7GUKMsc23R01owOOEQSwP7IQI3zMwQLiGw9yqy6139AE5p2
	wLTFxk4NQxQEKLOK4s/p3s5hGTfbTh4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cWKPONAA;
	spf=pass (imf13.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f8418cf993so7777355ad.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548452; x=1799153252; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OY8Eulpv6lbhzSR+BDqUHRNw4mve16AnuRKweUTWxzQ=;
        b=cWKPONAAJ5URYpEhJCexw551pLQCls4FuCf31hnUKl5Ki2gea/M30dztisI4IpTvQP
         AWN3L5lc4Z+G9LbeN6ti6HvdVUuReMI4dbSFt0G3q9R5XpwujKCsLxoHcO1kp5CxZQ7U
         TQzpfHnzqrTKerLj5HL/am1pfT0cBKD1sQqcM9Kt8ymG/a9gMwLgKE8SCCieu7qMVTuN
         9uLA2hB9tmb+R/ywQxvnz2vtOhVhEUfqRADsqkswvF4zarQuH8L7/oI3LvyNyUFY407Q
         6P0YW95LrCWHw4ppUviUtfdex/9ErFWvR+HKPTSbHiOf1rTLiLPR5H1efhEmR7ADawge
         7L8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548452; x=1799153252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OY8Eulpv6lbhzSR+BDqUHRNw4mve16AnuRKweUTWxzQ=;
        b=q2UlTbBoITMMzFDUFQDgAUoratAkJD0mWKFudnd9ITEafe+Vf6OUlOxV72TlMs3oDw
         8vTh7Z45yLx0BevSTw/VvjPp21JYCoDk5Vi/PAqSO8lGPFrpcWTwKpAsQetU3KUvXBu/
         K0yWSpavG4vvFIa/X+x4Soe75s7XG2PCye64x5xKSgmzIKvgxX6B6hDuWT1TysPzsusw
         n3JwwM4nFHWCXb5sOQw1CVsg4y1aEt9wx6RWU3+/NafGW+DIB/1OuSeTPkaGKRUF9E2r
         NBw15aU8TG98Qnfpm3FwBenwcS3JYEvAl9/y84cElCXBBVjK6L7mwZ7Z0ptk7z4fnKOF
         mn5A==
X-Forwarded-Encrypted: i=1; AL+hErFKn+mkiqGHNX5tvXbI+9llFJQzhXyzvveVURpxFDnNlxYETQIKvmGcokeB9zlf04t8YVbhYpIMxw==@kvack.org
X-Gm-Message-State: AB4q+uFIHZpwNGum+tVhQMA4R65uxNEqlefsmAgnbDKKL4inRwDoh3yL
	V23zGmFtTxq46ZJ9WhRJvbuZQeJJwjnFxBj2/1caBCExf5MvWIEFItNN
X-Gm-Gg: AZFdTZcGwNEYr1iz/8WAyQc8LCHXHkd1fVJzCH5/QuoPwnJIOu8a2Y2jlRRDWH8Urn6
	aln1xqwZIRC4UrFXrmPqWdq2g8KELlOmKV5rHdaxCaAl1/X1od8uUNzg52w897V3r7KFe2BkiBU
	25lS1aPgVqpg4Unb1iItQNY+GUuf4r6ymsjigPkioVprk7wkJQVALHV5X0RQjGpCeR1m50Im4Hn
	WhLsyMa4RHgQRmWCMdFL0nVhKgmHqY8hUF3yujVPjEwUvvzLRIiDN7dzfKI8rO8fnZmYOPv1e4z
	Tj9CcNhgL8lq5/lAcLsqxfjgBrb5D1Qck1FzpwJogd0B8egpRDKhDXxYQjE+ejhxU+V/HTthWrg
	qTIu5/pkblpFl0J7eWNd5q1DMDYbU+2FEylp80FrkFIph/TbEx15jibsIIXJk+kmjhDhYI79BGU
	2/NTpkT1oba2yHHK/W1NNnGNRXHHYhzE0SiykUm8uWwDH1NM3BRV0rQF3dmS9+o007DksB4/eEJ
	HvsUynSU+mFi85GijCwWiUQxGptxCqkQHNZbYlvH4ilrSRs3Cp7rtenWGztdCA3xNdsFvolCp1I
	bLxpycO0GppqZJCKJ0PO/syvHkAcv0BceTpVgsLNcJZuFViwN4TSz+33D3/ZlH7CUlZSJsO5r8L
	YasprsAYC2MteVylXKKyP3tNiC3o0rLvwZ0CiFzGieJWL6WN1sB95WFIveqTfSL9tCAAwwM65qb
	WDpjARyHf9wD0gCssAw/mvQo3tHlJ0m5QPb+I=
X-Received: by 2002:a17:902:ea0e:b0:2f7:551c:349 with SMTP id d9443c01a7336-2f77210dab2mr186639965ad.5.1798548451362;
        Tue, 29 Dec 2026 04:47:31 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm193229115ad.39.2026.12.29.04.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:47:31 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: riel@surriel.com
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	baohua@kernel.org,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 2/3] mm/mglru: don't let a page held by another CPU pin its generation
Date: Tue, 29 Dec 2026 20:47:22 +0800
Message-ID: <20261229124722.387713-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <fd518f74155defa2723cb6f5e6d4ce4d9545353a.camel@surriel.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-3-matthias.goergens@gmail.com> <fd518f74155defa2723cb6f5e6d4ce4d9545353a.camel@surriel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CBD5F20005
X-Rspam-User:
X-Stat-Signature: grahcygfygdn5scraed6dx71xznppefu
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798548452-125176
X-HE-Meta: U2FsdGVkX19uTeO7S4phI9CBXj3t1O3hcvq3DU3JYQ6ac1ujdPMlnMpoj89KUGEaGqbZbM0O+wbZpDIipKmn5d1kdjP83tZsuZWebAlC2jglFivg78DWCJ8sWNDd5S8UI0fl39kGfotXCKx60Vh+UywT6pVoBijPjgA2XkfdUqXV/e5TuQT/Hur+nwqaEysdcsnTe0wDbbOEFrAUX/7OAG4RsRWlRZJiRcENdzlcw2T+JYrxyQzCT+LC770ufcxB9dZ7+S1m4FRvfVR5zBWBOE9LzPNHbeG52EhB+9cOJN1wZ05gm1sYh/C+MRQ6n3S3DPtrTeH/VK08UJWE1dDoQ0OZmFDLlh4eOPqL40kCFfrCOTlGtUVuJ/FwECR7qZAjuWyg1U0T2x1rWUlvD9CnDcVeGkZAz9hd1IDNQwqGyQkiaidzy0TmysQFh4HVjXGEdQggUCXcfKUJD2DWIjWqsF7XUau8QcXj4r0tohkWtss+U7QTbod4KT1heyuQwiOaVrafEWiQSWzyXoQGgeaIrCaZL4860rmjDDx4VeAfb5nZWOwxY4DHC8Dn5n/+Mwf3fqlyZgJlwaA+1aZgtLwsebKVVTom/QgBTxfoN1KiAiVwueM0XZzPl+X/mGGeJtbZonnCR7LLCGUK81ZVL0m/IAM4Owis/iUY4u9oCzttGsPrmcWjj9kxkwPyLyjrhaKqMt9PROtzrGhr8BnR9aF3kla4Zoz6naLBuwvyvW2es9Wp/UGNdY5ka3AAcAhJQj+MMG+crQeGd5QNPixfdH4vUX2SAurHn6NdVZRteiidqwp6sJPE9yAZ8018wqaJ5YPxVE+7LKjc1crKZxRSfCu0KqNLWTjJGnfSMrNYqAnpkUKSti1BnwC+k9QiLrN7v/Hr2/zpz18mNXqYEn4kSX0UCyX00OUmMKRveOPkRQeJ/oD8679NXNIOyQIEZCHcixwld6D+6HIXmk5ILkyFhYh
 N45BYcxL
 6EC5w1h6HNpca4vJTh/u5Ryed5dPus0f+yVebLKri8f26g2BHZYgh9hHoNoslL1Vh9HUyrslbRCkrpfbwqL9IIAQBWLmKAUtxbtVcYeaN+jNIc2H7csHZ2huZB58modiDCXiGLgPket+6ke2+aEs7B9JtWLuRNPOKjhkCvJUCPrVeMXPqInI0z3YQz6DU8+mWyYlhWKY0IuibeCEapIdEYhCqMz46J/MPxgH0+Tt1ifKUY2WgZg72ARNv/VaTPT9B8zP1+zR3gxqeBbEf5gsok9kGuzA5yAnSrHHZOp1vv/8vy85N3tTyzSPFhS0h/oA+d9FnZMJSYRRlHVA2fTakIgyAWzN1lOCBpQeo1mKOTJvmIMSWiu82bHOkndZFusS8HyoQCjqJmvbHu3PTUvtkLQ+m7sG+hPBgun2Dc7lqi9XkBz5x0PYz5i6q4sP5IWoscWOIE2xKtr+skVGuAmU9rBAbcsjXVikDB6gZiRXkHKe2Z8goxVqyDZcmxRBSd1rKE1RNmga2tNKKkG503GmEiEvJ1hxzmRPHtuKFxm2P4FZALy0euIitg5mbOBMmNqS+roK6+Lm39eP8d6YYywRaqBn20fTjlzDQ6JgKb5qoRh8UgGQBlKd8w1pf1Mxo1Es97bqulEDGsKI5eQ8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rik,

On Sun, 27 Dec 2026, Rik van Riel wrote:
> That comment could be more generic, maybe
> something like this?
>
> /*
>  * The found page is in the middle of being promoted.
>  * Reclaim from the next higher generation.
>  */

Agreed, mine was too specific. The page isn't always being promoted,
though. isolate_folio() also fails if the page is being freed or if
someone else is isolating it, and in my tests it was usually on its way
to the tail, to be reclaimed (folio_rotate_reclaimable()).

How about this for v2?

/*
 * Another CPU is about to take this folio off the list. Until then,
 * don't let it hide the younger generations from reclaim.
 */

Matthias

