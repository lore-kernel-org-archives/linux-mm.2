Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2883B606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfpZFa+N
Received: by kanga.kvack.org (Postfix)
	id 441086B05CF; Mon, 14 Dec 2026 13:28:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 418C06B05D0; Mon, 14 Dec 2026 13:28:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 32E996B05D1; Mon, 14 Dec 2026 13:28:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 089986B05CF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:28:10 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9FDF51C3D64
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:28:09 +0000 (UTC)
X-FDA: 85543423098.22.41642C8
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	by imf05.hostedemail.com (Postfix) with ESMTP id B5D21100004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:28:07 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZfpZFa+N;
	spf=pass (imf05.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272887;
	b=uenYF5UvyatIhKLviownZ59hLQ1MtEo0yOgkccOFUkIF3OkQ3I6LdOFF1ELw/qfFEDpYac
	deWVuvmScKWztet4gxDOjHupiLJ75X2dkdFenXeZkVCUM4vWMLiMSRTOpalEcsXllAtrar
	iQarqOiMHi5S181EC9D4HPTtkkAOb/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272887;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
	b=bjCsGi9uygfmoaEIFsGXvjYs/De7KmsuT4n3g9kl4FBOjnjGJ+EoAsRYcVlCURNknsDznu
	qmxiI/d6FoY1x9D3Yp7e5zoNsQ5rdgUGrbZI3FCwDmHDCCScxOyrs6vrwmVoIITXvFGcFS
	d9Tuj/kZMGmWyYrLz64SUkKnL1T/U9Q=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZfpZFa+N;
	spf=pass (imf05.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso25942335ad.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272886; x=1797877686; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
        b=ZfpZFa+NGjktdyRcuHiBwX2JyIOCsNqj/b+bHkdhtWivfUMcCUIzkikp5jiB8+lUNl
         qd5xPJYTU7E63Wqon7IzOQSJNfUmrcw/XqpdaTX9ev9+8FoOyI/uYnXB3YLs7VadOEk/
         ms0W86bn5F9AKSamFSVTpluvP04y3XinKLnEzXk47KrgS/CmdXw6naLfRVEZBKl9Jvn1
         yvKy1eH4CxskTcUeTT+IPLR+7BXSTGU+fs4oZ+Afy/Zj3ggxT1M+ydME8m3SCgaE8tbJ
         pYvQbdNd01Umy2mqNmi+5+Ku86u1m9XOkB4jJzSNjqojgpEfYEfO/gqWA0W2MD3nLwHe
         mHbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272886; x=1797877686;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QlvhI+nCr/9H8SxZdlh4JDR+KYmhQrpE6haRSic6H5Q=;
        b=WxXFcj1inCDX3qRiLMrAzgS5vrqjugSPzm6VhHO0VgQBifuPI/VJky7F+0xV5IWQC6
         pQXdsHcDFfaFkoNn77JxprTJl9wCpB2OhXtPCw+yxOZoFiNgok/TkZZ0sjsclUSExDu8
         NtuEVHaGQp8WV+gI3gu3/01wVFePL5jrriObVdF9sq3ippumFNbd7WvPkxgh3KUaj98V
         ZGIk8p9rLd/m/pHGeHoaziZhU1Pn9ILdgWInRSGkhFXfX1fSy7jYk3pZg3rUQnHCrQPG
         dUg5W8Y77ojL8Szpv8S/TfOnOzoYteS2+Txq2zpB6xHmYzUDyLd0kER217e4yhE2c2Oa
         VLwQ==
X-Forwarded-Encrypted: i=1; AL+hErE/eEORJKRCUD1Z2moIU/44zWyOfklBviuA/caRAcf0dV/HPk9Ctba90JRKpFiJI4xD3EmlaDnHng==@kvack.org
X-Gm-Message-State: APuU4Z9wlzbmzx1d+FvxGdFuPBIbis0oni/vddykGgFTXOWNzMd0ysc8
	ECKrATXgQERBWFj59aSKcvOxK9IXKGRAWZOntjPYxqOTnu+iO2YgFrxa
X-Gm-Gg: AZFdTZdJ+LRt8NLafvadEUWG6DkAz+2Bly05FSO4HKUUFaEgb4TDlvMGkE5R8X+RruN
	ONBWp1C06CLOCYyP9f3hHV3p2h/HNA6QyaMVV073VIKuqSR9q/jEHRSNiBuadZhUZDYEpyCHqUg
	Uf2Ocb6QMFlT1vk0ynVO5mEL0CP2S5f1hxEMluAcSa3zyOJe1PrN9ZQLsUKePUuJ9gGTDhatG0d
	uWjSurKYHLbsgnkO2CY7f3AKXaGfpv1d888zO5xombbnMr9A0JktKg6gHCmQW7JuuX+3/P4lW22
	I5zwjjsCpCRClN3YzlLcIHkJkjA/fVqXsPlaDSq/eZhVPJ0zsKwQJYey1t4B/ebR4wL+cIpdA6R
	wgHi3AhFebY2HkHQYhhjM5E4RAcyuiG+lQQYlgLaqHugHIdYLRfG+CVXj2hS7TFJ7xn49SpZiOD
	oTf2lDxUWw/h/0nezxJHQ0/6QAf1kLMFHA3IrpP8EMBTLhkUZIT3nqaa1v3WoiYZ3OMAFpfpwao
	f1/VvrJ1HXpvXhfk8qpa7WZRC22sfqFmTbVbd5/BPWuKJClxOCNduTj2hxohfRgjF1FnVb7BHWP
	ztQcKf+kEfzYTUIWQ9qoPorSYZ3ZyJB2/pGnnA8ixjHw68ZbRbuLmNMaQZoPmKYBlPRX5kltUgv
	jZHbnGtfgMWHeGX+MHZ24ur0c/S8fAu9dJNRLxSWSeqk3D/mlMbmEqT1+XmPPxg==
X-Received: by 2002:a05:6a20:e210:b0:3fa:6e4a:a31b with SMTP id adf61e73a8af0-422f456e630mr7548119637.51.1797272886431;
        Mon, 14 Dec 2026 10:28:06 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] mm/damon/reclaim: use age_ms filter for min_age
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157016.113.17343371785811521288.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Arijit Desai <arijit.desai@crusoe.ai>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <shuah@kernel.org>
In-Reply-To: <20261203153215.733163-3-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
 <20261203153215.733163-3-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: t4iow1anjfk5i5iwrts9xt3s57a7pcxb
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: B5D21100004
X-Rspamd-Server: rspam01
X-HE-Tag: 1797272887-175042
X-HE-Meta: U2FsdGVkX19RF6xpkr822oyoa7IB3JUKWkKyPnuLQAuM0R97tnd2BHDNnkR2i5Wc8Ue8t+yhrHDLRXGHXWErR9QfWbCEgswXZBKYdHkM/eJcogcs+HQg0oeqpAPnlwceyiGOGAEzgDtCpo29WkLHB9d3MjOli+jxW9zXc07p6eXBAQBh7RV+Q+UFWdELvZ7k/vHvRJbmOcpWrknzHDjLoS8zkngKv5fEbhNzWgNaG375NJ1AB7TehSYmkZEO5y7QjIEBfZUwFyGMHyH+g1GEqd34jiTohbdXImbfjRfe89Un45nt0qStVrKw7ijikU6hvkAeU+ZSAYR4lm6gz1/cbQeN8g+Pb1FLYdowlqcZzAE62IRCAc8xAYKEN4yvrceBFjeUGA3N669KsKK7mQ/DCBivGWhePkDC+KOfhZFOHgSQhF/E/ZrIvBzrgrOIKz1zQhREruEv3iwI2M5+IDVU2mj4M+6WKO0bZZ7RWrIvztwnJPm4dBdnS8eNGbzIL843lLBU7nwFRkU0c9L7byBI7rrb5E26f8pfFRke7y+/9AhomB+MEsTV8J7pKNVyWdwA0Rnka5KHWMfPChraVQ7B79O0SlCUQB0h0set5PcSq3h4AneZ/G0IH6fSmk0DVziACJTOpJCJeJfxJmXUmYT93g9UI7BY87HCaMhnm0i5zMBtAWqh4KJBj/oeVLED0RGpeG7AQ6NjCZB2nR/d+lXqvyieJNaElt4DY/0LYTd2XavxsdzgFF6s4eVB0tsjFMosLDbnnKo+lnyJeM+HaYbZfO8e36TgbCZwan2jpr05rdArPU1v+DHNkt0I8CZAAYw45MwuA/DuC2nHkHINjI0FYNbcw9hmmubc+GDqLh3G7fVhYuJdmV2VlO7WG25WotHdGjX+GBrphizTkegmAcCy1jip9Y/gGaGdH+aujCeT1JUab5l85djWWW/6C+4iFDdJXi2XLVT8+y7tvsx5POU
 liX+CbuF
 2dE66Qu/7uNzHhZgDESfaw+fRZt9Fbb4PWk2V4wqXEEw5Kty0IIb83Pvey8Y23cdYQ0ToJeFFRm9LcZpR4d4MtXsDxKnFNULqY3jekJWcrkfTqk9W+2Nv3BWpzrjd2m1Jh53OeUaE10nTq8UAQkq00CmB3Zq5zYkP6xpPszch96BSqfqFsc+PcPGPorCBh/cv2arNg2QNZBu04N8w6FuKylOsoa3qmPKCnqZLKp/UBqr4hmx3hftjMkiqOHARxv8nO1gG8eUCOhiR3iftfERa+x5xymAJZyy50FkGVcNTpq4iMCETrf2USJPUq3DZpZEli28nq23nVFmoqhctDJWn3dCrQtUWQ2FeB/okqpeuG4J8+8J/LHIhdftYehFG9n/NO37zEy3mDSNRyy6dKkTzojOL91APZGpt1oEeZu7lz3e1+6bEgvOUOXAOM6RD4cprz7n/Q0tEiPa4MpjLiXRBvTKVnvcYoxiBMrtelm0HMdptcNvBkQdzPmpXmzQDfoUgaUtvgzO2MFAO4ApqmHHQIWdWmRB3BpCY2Sym50f+XqsMVhTj1Om4gQy8WMqpi/5gwZ6h4JZ4Q7/9b5p6V+BSo1oSmsRWSpeBfNhfoZWixF4I8E/B311IsEAiBLVqo+EBg7XWxbWeHv99r5Dw+kOYemwAQ3iNOMhh3oEhZjDxiaxUFQiZ9BB+G8tl1ciD3kTRHYdCfJ1ciisbswmC0uubJWzhfV8xOZzLuRu2yLPV9C3uixbuj70QTRVrUg5Lx/6MvBJn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ and Arijit,

On Thu, 03 Dec 2026 07:32:14 -0800 SJ Park wrote:

> The filter compares the region age converted with the current
> aggregation interval, so it stays correct while the intervals change.

Makes sense to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

