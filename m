Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7243606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=evozEnXk
Received: by kanga.kvack.org (Postfix)
	id B99FA6B00EF; Sun,  6 Dec 2026 00:57:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4A926B05B1; Sun,  6 Dec 2026 00:57:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A38C56B05B2; Sun,  6 Dec 2026 00:57:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 26FF26B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:57:22 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 08F95A8391
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:57:20 +0000 (UTC)
X-FDA: 85512500640.22.46BD5F0
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	by imf19.hostedemail.com (Postfix) with ESMTP id 324CE1A0009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:57:18 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=evozEnXk;
	spf=pass (imf19.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.178 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796536638;
	b=IxJuTUaqZzWkPy0ye5EXfmjAHt4ut72D46VvprJck2F0TXI7WRg7Uy6NjameKHqGvPe7oN
	0N9b76Bn0kpY2KTH3gT5JHY/f0bffJ9KFVgxbAoaB9F19VU5fcZIvL+2iGUwpfN01VcY9T
	llyLeBJ2LYG2xDUzuk6PeRzqA5KVxUQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796536638;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nbhFbJ7R252iO28hqAIW9GXtvDuEXvFdtRGHc18X/wI=;
	b=Iu/pqZttXwNUVpzM9iEZ9luc9X1O4eq7jq3FQl0TRz/dl9q+Ebg6NTjw05viV3aPi55RIG
	eQxK3Q20jSvbVyrjI+GomcpUV+hmyJkhd82oK7sTdcvABjcxwniYVF9Nty0gSJ4q9qzG1Q
	8F/Phwl2wO22pJtj/CxHKAOO4+tEd3E=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=evozEnXk;
	spf=pass (imf19.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.178 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so4128894eec.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 21:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796536637; x=1797141437; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nbhFbJ7R252iO28hqAIW9GXtvDuEXvFdtRGHc18X/wI=;
        b=evozEnXk/ldAZHdxNCgs/pzJI2xSVTZeEGbIxcwdkaOk4woTSEGGFh0qSEfVlp063a
         oR3SV6xkjJWosAht7n1f2lbtnjMweNrHmlDYHZdXV1q4PYJE0AUiw9DZ/7M9tY/ZYJI5
         nOnPvTlN3Bcn1Vr40ONElabpN2kLAzxAgwZ0E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536637; x=1797141437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nbhFbJ7R252iO28hqAIW9GXtvDuEXvFdtRGHc18X/wI=;
        b=oIMsfUMveVGHHb0L0+yOEHHzcddXRmqwf9tAAKz+qw0zYeD0oCxEXp0Rx26kBTRKHS
         kknkhv/E1rl571oWcae5QQBtyf+OeEjJgBBglcRweS4YNFdQvDV5LbwKy9y7ipczhvdK
         YSGCD7Aefl2bQOZWdn+JLpfr8PTX8M/At15jP+uum0mgTcUn8LZ0Rqws8QAyafinzEsR
         HHceY+ePCkSdEc+x3UM+X+Jf/oWlCkUOz58iu16FlMLcHVzT6goJPdn2FajJ528zdIeb
         YZZUKdUFsfjWn0ZYhfFlSdvX8LzUv90h3rDXusUHhQOsl/dtJnJkXaXK7ECe23+6ygTt
         XX6Q==
X-Forwarded-Encrypted: i=1; AL+hErHMB3IBcqJ98XSLAgx/2TEpD0q/oyekcGCqVYs1s4CcNDjPyrQ30GZipDzaHbHko/XNrXII+OzAmA==@kvack.org
X-Gm-Message-State: AB4q+uHawISM7Csge6VjB7Fj7W/Y7yJMJwZ8f24ZQwxtrQ/QTMQd1hjB
	dA6swVI1gLdz3FQ3Jm/9bW2LkHZ0ldRxPkwE98xdxy+UQh2A4PfRYqm6H/qcqTG4hg==
X-Gm-Gg: AZFdTZeAJOv1N2DbTffroxLkeOqMfj4UlqRIQOlItsFiavJeGdZJJJ8bG5QvnzEYGc1
	uyb7m6kNUrul3VUolrAhZJ75PLgpxHe2IauTC5nkPvL8tputIgFqL6XkS/Dr5ah+9sBNa6nJytA
	LZOj/1oP5Vbirk0VNPOFiYXR/qBU+6eOGKkUq3h4yTxrfFv83oEF3AXQjSMi5h5K1TS5xwzHxWi
	8IuGR16MAfTV4HWYNxl8+9TrVxrfa77rF/chdNxtKvzdB75hbBlOiKZeScsYL7JiMKim+bowFLq
	VOyoul1jA2h5A6OeYwcbB4PEfbwFuvwRJ6nXfgJvCkuIbWLU+8XqNH4AQLEUahR00pdu7gSnwiI
	Yh+TlFc6Yl0uVuC31QXtaeBZMUehqJJG14/5YoMSZ5j5O/XcABEsexdYvbQPG7tTfASWwIoMNDt
	NGMd8nsgm8E5DLVtZFPazV18l1VV2f7HhgilYqY8yyUnXbX7slluLfYwX7GtDhUOF5ceOqFHdUW
	AdzDfs6B4X6m2pIpKmoHvtV2OX0JKIytpdafWThYngMRLC1XAN935MmrVzFPRO4qWtDd+prSF0N
	6m45A8+Wv/3w1CswC/ZepDWbCTzegSz8OTrdttsOAAwbA1VHW2HRvTc4Sao7dB9zzJ1Z
X-Received: by 2002:a05:693c:88c9:20b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-38752127c2dmr7639110eec.20.1796536636989;
        Sat, 05 Dec 2026 21:57:16 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm43474690eec.18.2026.12.05.21.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:57:16 -0800 (PST)
Date: Sun, 6 Dec 2026 14:57:11 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org, Chris Wiseman <chriswiseman@google.com>
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: remove shrinker
Message-ID: <axT33BKUWq1gJwj-@google.com>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
 <20261203101411.3609533-2-senozhatsky@chromium.org>
 <sashiko-outbox-249579@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-249579@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 324CE1A0009
X-Stat-Signature: g7newjbxq8zfd7u1kysigotpsky6j7ep
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796536638-62072
X-HE-Meta: U2FsdGVkX19SXxuqMXkFv8zORtLZo/wyDYySgLD8hpCkGnd/HsZEUy8icliOENPEhaDGno8Bs39aJDMsvIHY9G++hwBHr6BgHEltpOkxQxKnzTXDea0e042qFgp4myVdpRV5950D7dRsOWR0gylBx1NFVvPUIeqIR/q+egWhwHK3ColYujVMQB6SaD5oJ1RMU/nEV3FE0gEHuhv/hKnqWDhgREH9X4dt+XVM38blfE7LPPq4PXmmdCJ/f3ABzXzcmgpfF6gMxh0smUD0N4pNfcWKnmz7o9+33c/T3mHXb7Q1H8nhNVEYeXrrCV+BB+Oo9zEwQXWkl0MLdBd/IHZ8wKUGLQOZ/N5HJVJ8zOVbUYNmilfpArP6QXgCrlACyqaNvfD0ZYKabkZTB8RZNrcYd3PoZgick93KzOS8Hf1yLd3OP60ijfk37+hG8oYwTGLk+xDmxmFmMNCsR7tvsUzNurmF8pq60bzpGrDWFX5CUOBY9QDJ1HEhbROltaX6hmZcVBNMGTPC2+jruc5jaqmgaczOHBj12PcPndCfcMupTQg9/t1SwoePMf3+IgSBv+FWXR+zqUEbpfHgIItTqKaxBjEcl2FgrYXJEoLae+CvgpJ+IIwDM95Vv2N/nbyU2kUImyotPbMw4pH2cEq7Yw4rH0ZF+A8gJ92WotzgEguIUodwv+EDqjO09BkTcfRUFjB1u0otvLACSUzEcbKxTMK5FDf9V10N3X9HVT+YL1vAsFeNzkNuq/a54Ws6XkkNOjs2zexOxqF+6yjI18hP0nV9kX8rbx5ay/n5n8c16LmUAxkE6ySFD4mv8vcDTgNu9ZNXmfgzlPOCMHesnybOxYRe5HlY2m05DVXeqNsuz96InZRFeEnSe4Mx+DZWLOP1V2NnWaBQqvoTRyrwO0jh0qk/aneQmmoy6RzkirQPIcWbZyr4z3OPfbY/WIGdCFiP2kG2gthLVYASEWAbOn/tHxw
 vnB5TI8U
 iYyAfmnE5GFHQwkJZ9IPsCJtW4iHwiiVNVtE6f+Y9Fso0YLbIdfX1SNrh+9Vff9exHuL++qvawU0WIjMPnh16YC4rnZ+4lS7/SnRzCACNLGV/VIwaRZ1E4UBhkWy9Yhfn85BwygLREyMP1uNjvkSRg4A8kSPNHgFWe3HnlX3mQ++ITlLc0uOO23vlMmglJQFNzGFKdFnA4WUFX/d0iZhzfkVf973WWXHRpubP4MczbqZ61qtjenf48rQHvpCeHCx3cW7uM5rDAQSLov2nfUS/S22hgGs3diyttAuZPPkXxNPp9Zr1MD62H4J2qrwYmpONlh8O66GOAfEYhE0TH6Fomg0Vd16BmoVM/+YECYSCFIRQrmT0s4qmrmXw5AqXyWs6xsJQdkO1yzNCkfq56FkQDxDll4BvZvJAaVRccCy7/Kozobqs9zjJMWsWHoLCC+hz3FeoUhaMwsNKL7azkadQ5gUP4HLST5krphh+sDvZgXc7c7r5dWNQromBK7CRIkZZzGjga6X1CIoCFAhRcTOc/9W0TDoJAZOMJu//iL2fpFmVcQJK8P3M8hGrsKYU250bH2t3EuwFTfewrJ2UZK+aXL65JXscPHDaZxOQRuJBZVRNuyPVvkojIgY1k5FU8gXkFhEyK2WFxIGlvI0/CyramIyJ0cXmr4JQhkQBFGRpNaGD+/Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/04 10:14), sashiko-bot@kernel.org wrote:
> > @@ -270,17 +269,12 @@ struct link_free {
> >  static struct kmem_cache *zspage_cachep;
> >  
> >  struct zs_pool {
> > -	const char *name;
> > -
> >  	struct size_class *size_class[ZS_SIZE_CLASSES];
> >  
> >  	atomic_long_t pages_allocated;
> 
> [Severity: Medium]
> Does removing name introduce cacheline false sharing between size_class[]
> and pages_allocated?
> 
> On 4K-page 64-bit kernels, size_class[255] is 2040 bytes, so the 8-byte
> name pointer previously aligned it to offset 2048.  Without name,
> pages_allocated shifts to offset 2040 and shares cacheline 31 with
> read-only size_class[248..254], including the huge class at index 254.
> 
> Every zspage allocation in zs_store() and free in zs_free() updates
> pages_allocated atomically, bouncing that cacheline against concurrent
> hot-path reads of size_class[248..254] (such as huge-object lookups in
> zs_store(), zs_free(), and zs_obj_read_sg_begin()).
> 
> Since struct zs_pool allocates from kmalloc-4k at both 2128 and 2112
> bytes, this saves no slab memory.  Marking pages_allocated with
> ____cacheline_aligned_in_smp avoids the false sharing without changing
> the kmalloc bucket.

Dunno...  had Sashiko supported claims with evidence (benchmarks)
then it probably would have been easier.

size classes 248..254 are probably huge-size classes with one object
per zspage (one physical page per zspage).  Adding/removing such an
object by definition results in immediate ->pages_allocated update.
So I guess that sharing is not bad?  The same task that added/removed
zspage updates ->pages_allocated.

