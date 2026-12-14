Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39BA5606F0CB
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahpU8KX6
Received: by kanga.kvack.org (Postfix)
	id 500D96B05B8; Mon, 14 Dec 2026 04:09:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D2626B05B9; Mon, 14 Dec 2026 04:09:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E8CC6B05BA; Mon, 14 Dec 2026 04:09:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 16BAF6B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:09:06 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AABE61C300A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:09:05 +0000 (UTC)
X-FDA: 85542014250.03.3FF334D
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	by imf04.hostedemail.com (Postfix) with ESMTP id CA4C64000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:09:03 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ahpU8KX6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.54 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797239343;
	b=n3BdyX4VvLnjlILyeFRVEBhKFkOQpETz+YNhFCnZkIdHNqCvK9tuwK+/Yy2easdbKqJL0+
	Kbmwk1zZHQiwEr180T6hOHonadzy/isM6xR258Gz0Zb6XPQxDWUnjDT32si1A2vI6Gr8fF
	pfg/aA33ImtTpt2S4Hp2vHqhTsCtnJo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797239343;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9WJtFwVjNspSD1Rzx1jVuGg+HsZ8dFN+p7/35VYqS18=;
	b=jgrEO9oD875jMArZL89iWlpCmQadGZLVIUzFt7+kCGX08mmTVmKI5F3rb2S8PiIZvKxUx6
	ltXkn9tx5HNa73euFJG1TOBDiIlY9jMN8NODJIDC6mLi9wCXcMtjlKjSNwzmES2is7memD
	oHol5plCh70PoQOKQmuvraNMiITP9Sc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ahpU8KX6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.54 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e785b41fso346123366b.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239342; x=1797844142; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9WJtFwVjNspSD1Rzx1jVuGg+HsZ8dFN+p7/35VYqS18=;
        b=ahpU8KX6x6C9LRYKuxoBNklR3ugFB7IFd+FjSBLnWbDwa7u7M4vdX3WPlXIC72/h90
         afwVKgAg+9Y9jtwtoFJanpHFxZctOsqMYyW5wPKMb4b24Ttaf5mazdI/np2a/ob7+Sri
         Y6LL5XzoNi2N2ZbklbXdMLBCfEuJsgFqgaolTPbuZh0v9DTWTmIWCNEPjwH45cCHZ8Vl
         tT6TgtCeWRy/B/qxW607REvSZei/BE/HUCcCfuAHLwC/RX6s7FzCckneKdRfc1VhbdLZ
         fu7Rt47ItaJQnHT+Ro2hbZks5wTej+pBcV3/lJ0nELJJCgjz7nzLNCh9ZI3IIsoYa0va
         CijQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239342; x=1797844142;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9WJtFwVjNspSD1Rzx1jVuGg+HsZ8dFN+p7/35VYqS18=;
        b=od8gHZlUm296Ql5vZGOuzLB8kWAV/pOW3vtfKj4RRe2JGgmfgRpGSZSylKnhvQt28i
         ne4L2gmdPuiJob1tAG/4Limi58dRtrEswrK3zdaFYjSCDj4xRPOIQQDgq7pgnziLvFhe
         2yX46LN+lPIjeHHOHbbPm7q6NKKbqgc0Oo+xM9UH4WH9S5r+5OQvPIKaJqkfljRiws47
         /1YK3Tgq6mXdd1YitKM9se6ABK/8uu/TysXBKgtkLpAnjvBPVT8R6amYA4DZxNQNABvq
         IGSgV3epckRw0y2O9yTHvs4mtvQe5d6oCOyNymwlRXeuNCThKU081YoFaalfDs0HXjXX
         byeA==
X-Forwarded-Encrypted: i=1; AL+hErHor23FTu3igWaV9WdaX51GntiAyCsdFEWEVkzAYKdhIU++i+j9JY7TrKseRBY6b8dIgrYvIjnPGg==@kvack.org
X-Gm-Message-State: AB4q+uHXw1OPTgdGt6Hp4hOovVT9vzhOB4Q0NVEn/w6TUSFagHUyjPeq
	fKGH0XHihFG3PnxUUDabG3uZrzr2WFe4y7b5yqxjTPexNz8+rvnGc8iRrohyLpqn
X-Gm-Gg: AZFdTZexsltQI8HKE+byRoF44b1TngVi9/YY73VgcW41rfD1ZJDAPtGm8mhiAHmGCdF
	9fmn/MqsPAikuZ0gsDumfcBaIWPnzTgGOHgtDh9Tnofbei2l9QP/Ntaz2bhqL2VKBnphuVhqYq4
	VxPQbg22e4gt2r4VIIBJM0eMqI6qksSYXsuiPXBVwaDc9gHM1knYnWk2JiNYqzu1okt6/B1T1Ph
	nT9wz741tzbbwRhJ86ZgILx+3sQaJQFMqSmeTWMfhd6nNtSl8kCddYltOizMGDygp8kP6uRZ4VL
	Fe+gKDWCGeJq3o6LIuvYoS/lnM7cZtICDmVIrH47h2DQ6BVDskdeqWA+aqD2c/c/GWFuAszYDI2
	+KRZnKyaEw4f3cJVbZ4kMunMwIlRAuQdxDB3K2jwcn+yNMWAZ5SCtTJs2WyP8ze56JZvkl3cjHM
	AVzrVznHwbF02i+m2VTFTZIGJsCKVa23MAUKj3Z9aYNWRAspiZWWqhAQlZcCrz1w9P1AoUE1m+r
	Y6AMmSLtcba/LzEVPEQo2hGzHJxatrUj7oYKhfs8BuNpx0UJSsiV4e0O4e0LuxfREopkg==
X-Received: by 2002:a17:907:9408:b0:c55:8b99:e60b with SMTP id a640c23a62f3a-c55eddb114dmr390080066b.48.1797239342270;
        Mon, 14 Dec 2026 01:09:02 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56011595a2sm156147066b.0.2026.12.14.01.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:09:01 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Mon, 14 Dec 2026 10:08:59 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	LKML <linux-kernel@vger.kernel.org>,
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Message-ID: <ax-yK28PiiTyRNcI@milan>
References: <20261213181635.2596444-1-urezki@gmail.com>
 <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CA4C64000A
X-Stat-Signature: 6hswxjw91e9jb9g5h5scwg1wqwy6ecrh
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797239343-780726
X-HE-Meta: U2FsdGVkX19HLE1c9ZhRw4PvONGRzsfQiUdMoohN2z9OmgruEsOgZGq2oO28vCjciCQH60EQQJ/HZ/+Gbo7VcYO4bmdnVSnrsn/IoWiYiBpVHlWHtypXjz8RPab5QesokeLGKmXRQWTOwAJ1Gc+5Cxn2u8DAdx3CZlPLfUdHn4E5Ra0ycmFNKz2MizCzQ+z3rGNrwWs1oY7fZ2MD/qU4DOB6UJTApIRfS9Md4yGtgf0VqB1jFXZ5YLRZh6A8HFm09dzcGkgcf03eWHHU5GNst8lnneLKJs+tjiG/IaYJBfYw4jyj+ff3kFVJ6p9liWpJ/QzItZ7tVw+swEU+p2TrGg3mUmmEaZVR2ANJVX7EUNxXHYiYTfE+eRzgwCnSu54aH0IxJgPHh32RzR1Tvp75qT1Oq6J5ygTElczLk13CgJqpOtX1VQEPsPEDa4NFDK0+6+eyfwxb6ojSmDLEZdYjEEE6+bQS8tkyf/WHdn8/d76RLOHgeU3x2iBCDVf8DuMvoVOKubFy0mY5BZRjNarj9XdloXRZXhf3K7tF6TutXl7+CpxRyx3Nu1PyPOV3N7KR+8QJFJNMCT/NJRQ3mIcdhaRjDvqyk9JfJLM1rZ3oz381p/zx6qSaF6XYJ/iuonA3EiCw3BqPTIWW7lwYnq0+hg0RtqY91L6x8ptRF2vI62SsRJcRydQNtg1schsk3VvWigKMOTGOUv+buNU4aeuyKGmVTI0qOUzIsW36F7fxQzzJe+d0RoDXcVqT1PghMKKVVE8Hv9uatlzprMFcgl/3ku1LPISfThOUgdmzj5DthR068UUecC42sh6sYElVoY/Nu38Z9tv3gmZp/X1ieX9S4IeBW5ByFnj87Pu+ZvS1MYeZdJwsRTJd1bUMjn3DziKp1uG4GZRvpvsWPLUIh/o85EpbwGlsB4WffBT+w5+iZry6N0uT9zHWR26rJJIfQnLmEMZu3+N6k1yAe7iwwFR
 msQ6/ViF
 voLTL9NGVn8b9QAlgPB5B8ep4kpwZdu7ScEyehMasJ3NMBVX/1bkkhYgndelq41qc6J60PqlAqRF+6ZpSJri9n5MgXCcBY2HM2KTAiTb7lJmWyWkwlBhgXR8OHInLzcy0flQQAC9r1BADx0CeSKucZf71AQly7rJ+P2PuUrcQXClLdxm+xZM24hHRqbMx2Bnl/3pwovFkt/OhgVQbTKrAMJbavOqu5a9TpUvEDdhZz1GQg11eT/kS5TurXTGDrY8Mw5Ngn+yRHpAUvrSfCBFFltxXW/xjO2Czn+1DR7hhQeGb8lW6UHgxnuWuAtD4IsOWeLRbr8A+11lx+eX+Pfx1UPN40CuOPpqmap8UjysJVexOw1g9OZ3cnBc/Ohvgk+YArgjWwx9zNE001/yrW94GBoBRHDb/sOgnp7bVKZtzucZYulwU6rMCDk6LJ7YEWy4C/SKkSChFOq5jE1gyAlLe3m41xtgJskiI1zhlY5P8IBZ7eVs3Q4S0geZ5faZzXszX+h69Ylblka9IVRZai9lnB0ID0Yj7hUuxdprn0tdg79JNEz96RBQBUGbFmfAkpkaySg0yPUGmeDwkhqWRlZHszccB7XgJJM+triRpxQsHQT5yyETreKU0wNMaKA9LCI4UbveXPjzXRn83KPDq0TYm328o4nLau0NE5dA0chs+2EhSyJifgL5YdHdwLxSaOka6r3xUxzcsQ13BXDqNHTqhyc+FPjbKePV9xQdcG4IRYtps8qzcGDuIus3cDQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:09:53AM +0800, Hao Ge wrote:
> Hi Ulad
> 
> On 2026/12/14 02:16, Uladzislau Rezki (Sony) wrote:
> > __vmap_pages_range() may fail during installing PTEs. When
> > __GFP_NOFAIL is specified, the attempt is retried without
> > clearing the PTEs left in the previous attempt.
> > 
> > The problem is that, next attempt will trigger a kernel splat
> > if PTEs have been partially installed within the mapping range,
> > the __vmap_pages_range() fails and the retry loop never makes
> > progress.
> > 
> > This can be reproduced with a map fault injection:
> > 
> > <snip>
> > ...
> > WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
> > CPU: 33 PID: 2091 Comm: vmalloc_test/36
> > ...
> > <snip>
> > 
> > Fix this by calling vunmap_range() to clear the mapping, flush
> > the caches and TLB before retrying.
> > 
> > Cc: David Hildenbrand <david@kernel.org>
> > Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
> > Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> 
> We are still discussing whether __vmap_pages_range should perform
> its own cleanup on failure, right?
> 
Yes. With minimum changes we should add this support.

--
Uladzislau Rezki

