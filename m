Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71BAF606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6RS5bma
Received: by kanga.kvack.org (Postfix)
	id 5E6426B05B1; Mon,  7 Dec 2026 04:55:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5BD8D6B05B2; Mon,  7 Dec 2026 04:55:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D3286B05B3; Mon,  7 Dec 2026 04:55:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1B0A26B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:55:19 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 00FE21C4324
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:55:15 +0000 (UTC)
X-FDA: 85516729032.25.7F54943
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	by imf05.hostedemail.com (Postfix) with ESMTP id 264C5100007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:55:13 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=m6RS5bma;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of zhangbo0325@gmail.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=zhangbo0325@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796637314;
	b=eSgy/K+nNTcEV+cyZxIhOqDzNsurlZBTG8trSUmebarAx+FNLcRupgjGK20F060v2fiDmE
	1rXBFr2a8HVbQI8e3FjvEf+fE+gkO5NJOrWQJwM2A2k/RPP8QLxG9ZT1yGBW0Bqg51vpLu
	pukhF2rCKvWMWWYC3JPMLHPdlWBxz40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796637314;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JVFvJgq+cmOVrgh7mol3ldFdSDrc9zmT56f0+zDxgnw=;
	b=7GanRTZmZdIWvPxpZhqA433DaO3kxsYvxeaCBfAjd+MBdEtSISUvoCc+y8bHk8XM5CQ4Na
	KtrTJX94MjcS4y9n47bX2OdiKaTuOvqXeYba4sIU/M+NLGQu5Rca+4Y1rdOiUk26ICbELq
	TTpm5edh269+gW2IeXjbI8Blw23jxro=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=m6RS5bma;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of zhangbo0325@gmail.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=zhangbo0325@gmail.com
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0464dd6b6so18889545ad.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 01:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637313; x=1797242113; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVFvJgq+cmOVrgh7mol3ldFdSDrc9zmT56f0+zDxgnw=;
        b=m6RS5bmaaF2A1tsgU2PGUWRXn4xyKT9OM06rzq0N7ILdpa1tOl8mtNGTi7egRtZ7hU
         kyh8tVQro145tyyQzJ13hYGgJyHtTqJUHJ5tdI2bbZA0wUVWiF+HjqQOdJrJeL458HtW
         WXLnUdnulExhIV5Uz49ys6NGtcZXTt1fUVAFYfxrJOeG8KyzhV1beiL0XJ8Qg9yiuoOq
         iDiTucyluH72I9UocCKV8H2ouL8xYJr7rBCBpC4rS8bmQHiy4+fcYNdhIadELQBScCxF
         LTo9h1BOa3aG2mJ6KWXRQ136aLUqqcbfLkeMY46g52EnTh/aJHn5eWfAh39AYfUpEYXF
         JeGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637313; x=1797242113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JVFvJgq+cmOVrgh7mol3ldFdSDrc9zmT56f0+zDxgnw=;
        b=mOyPhwTeCBFZqdcLf0uVMJea9/IpmsxQuOh6tBaF1ektodyqlB5XEapDRulXO6rZTf
         MX+UfNujV1z1UreRNW39z7NfRLeLwpxeT7t4UT3njJcD3i7syfj23EooK/ed0o2liXC3
         978hF4GRMJHeETIFBGGyvmDeJBWEvOp/kWO+pgoTaVRGAXG1dM9eDi/95hfW/2NbfO3g
         fe24zDBSPIlX+5turQ0tNhU9MaekVy2iwZ42LYCFLqFWkE0FMIwva5x3rR8syvW2I4Ze
         1peqiNs9whJzagdzrNZlOSMJOb/KjHXFLJ80Fjm+3s9Ptw/1cWyVgK1di9R4XnpDI5M+
         D0Bg==
X-Forwarded-Encrypted: i=1; AL+hErHoJAXxIQev2xnXbAodwBa8dptAbRXzSk4jHBX6L3AMwfuyMsy3OX5acCpfwWiOuTmu94u7QLSW6A==@kvack.org
X-Gm-Message-State: AB4q+uGNxxYv96jtJF1E4mhimALCm0HIvE5lODmC8PpN5P/PMv2m33C8
	W88NUtC1rsIo6KRktB37xhB8a52ZrEsXaeQoX209Dw5h75kn8Op26fcH
X-Gm-Gg: AZFdTZcY0fsLzwuHgase5H61MrblCBPbn/zSZIImNHDSRuEoRDQLgghB6DZBa8DBDey
	94WrNcVPvKJAQw2cUnvZIqVf8qauafiiQHwF4waOcjqiwG4rt7tfxGurPclP+jRPiM0sGAiFgUu
	XCssHkv9uIQxj7jAfCUm+yqh5ErpZDjnhi7RnJn+kN9sxvGk4tRktPSQIyHtItqCKnD6xtOg/VJ
	XrYVNfrEVCGT2wy9+RANmplCYdhXm0lBZfEqtCCC/GRIPkj9wOiUoVhv+yDOO9nbIbQ9dlX4Jfv
	S4YCUR3cPO0B4rKj1AiDNhxf4ynpsOKfaaNPipudooJKhTJzg5R2HW0eAT6vCusqbSg8UDR0I6g
	hSihbmk1+hd/qv38dCy9PGvLYshSK6MKjaGwm/4kB+ea0oflf7WmnlZ0gVOg7mUPzxuRkzZx6Vp
	NZSVzX9KLAzc4RUCh273wdLN+vu5G0fpwxQvGjaTHpJJ0X0PdplBJecQugVSp3nQq8FTARSBomv
	xQyBZ2ijb95ELA4bqBOyIegQflO4Y+AZdd7byVwnBpvaqmBaovTmwiyp30l7zyqNrbgsYY4q0uB
	W6FfftkKha+7BKFdkJGCh2GGq7xor0vDERBDXCyZh9haF+Q=
X-Received: by 2002:a17:903:2f81:b0:2ef:e285:7085 with SMTP id d9443c01a7336-2f1ba1c0fc8mr103760485ad.44.1796637312935;
        Mon, 07 Dec 2026 01:55:12 -0800 (PST)
Received: from zhangbo56-PC.mioffice.cn ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm46410065ad.25.2026.12.07.01.55.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:55:12 -0800 (PST)
From: Bo Zhang <zhangbo0325@gmail.com>
X-Google-Original-From: Bo Zhang <zhangbo56@xiaomi.com>
To: zhaonanzhe@xiaomi.com
Cc: sashiko-reviews@lists.linux.dev,
	akpm@linux-foundation.org,
	axboe@kernel.dk,
	senozhatsky@chromium.org,
	minchan@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	nphamcs@gmail.com,
	usama.arif@linux.dev,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	david@kernel.org,
	ying.huang@intel.com,
	surenb@google.com,
	ryan.roberts@arm.com,
	kanchana.p.sridhar@intel.com,
	wajdi.k.feghali@intel.com,
	bala.seshasayee@linux.intel.com,
	terrelln@fb.com,
	baohua@kernel.org,
	zhengtangquan@oppo.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RESEND RFC PATCH v5 1/4] mm: zsmalloc: support objects compressed based on multiple pages
Date: Mon,  7 Dec 2026 17:55:03 +0800
Message-Id: <20261207095503.2811143-1-zhangbo56@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-252066@kernel.org>
References: <sashiko-outbox-252066@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 264C5100007
X-Stat-Signature: x7npbqgcqdqrppc689xb5wbtt6gr5muf
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796637313-999773
X-HE-Meta: U2FsdGVkX19Hchdi4ZxsawxpaDpMClmGyTqf09WpK2/pCdsaZi9/SYmn6quZ3CGGha53Zj3wPSqLQjyU7MTVShCy4iBY4fIqfcxdqtsFNmpDCq0jRWC4LRwG5aXZrxJxMXtsNW3g20lGFYLwJ1mH+ZBuBdErnx/qu99uRW23B/yUsZmbcJpfUP2t8XX+0VCVfw5PMq4BI8NvqqQVYFYWHcq/I3IcOry7MHuYcXJcxEGNMGSVocUVHkHczqR1ISGqwZmuHEq2AmwT1mGbB15yXUzB5eOz1GrTa2LAWF5GR77y42VfaQmC+eaSmu0Y1DNe2Qe1wTS3l8UH6tYZWK0AcOrFlPi5XqQ145vHELi9zFRmX2XVkKFnpQKSoIMVxHxhFHRXtgkKU7UnxE2+kBKlfOjfXzN2QkUkmc+AhgTvuqv4IQneagDGGzF1JCD7NTn05fEDyB1XBQXtnhW2iqH7+4gJGGHFMkAxGUGNz5OhUypoC/bLil9INILFSO8QRJtcs/Hj1kxHxVxUNKX6PkckPf5Nahfydcka+KBClIMMl02lQF5iUyClFis6u0alfyYQ9B1BlF1MKBWFffMvheBQLl0tIDtny6hjP23gK391fJX+MgG7uciau7x5RPwa+BLWSMvNJ13J7ZTNUXuzQzl+RTO6EoZq/IXHpteKCK97+4Y90iZ2AgR38aBP2kUbZeWV56qhqqEzR0eX3OUWdnArYySuc0AlUBS34BGZe+PtUCOXWuJi4xja6f2uZ3UvJ8Y3kVyD6rcmlVfZ9Pl01xtK5q3zAGza3Nz0No7GFelAlGun8GdGqrChkt0m3ZTh/ZrYDSimkfcpLM2MYOuE6pJlia5IG01UvvZDFGSpn5GCdZIjYSauuPR9mWc0y2kAxD2R5BzkUynuWYJI/uxXzEzz4/sDbkbOtu0YUF93TdgkYBM5IZfFt5FahRdEQFwKCz3LOdAwTAC5j6eR2cXvcdQ
 tO4Iam5n
 p7//Oe7F8LYI9XoZcJIR7fTqi/8d0OEcMUNGnqa4OeXmAsedzMT9/AB8qCAXkFqXmUI3QWjKE67PsDF4A4cRasc/vVZUeLhQ7jn4A9gQnAzDJeyx53C6lOPXRZLqqVZaRTu1NtGKUl+Gsbhc9spf+bEPSCg5Yqy4vFynI1T6BkqMpjKVNNvYTzn0FuGFSJbYOSv/2yNb7nnMhtsZ5x5KYqX6EYqdWM/3b7q5l5bIEpyfwh3wcDVnpumJtQD8Szwa5MFJYz5/N8YtR5PIB4lNjBkzV162DEbxizBG2XS56bhkzPzksPB2ioXmRoM2mkV8ZQhXEdSQpKH2E1tlq0DL/StYyBVHJA/YZOEPxp70ROOa575Xa8eNOxipZFQYbES0mZiAbpH6FhBcDEWTp7/nZzVA7WCd0QJTvYbXjSkDQTNasbkszLXSiDn6PhC1O65wvrolHApm5N7cSjIlNfXqFw14WnnL9/LIYotBj3fgPGrmTGpK9MA3Vv47l9qDF/ppkbM9zrPfN5j+TSKdbGnUiIb+pmPgUjXsgGVyLymFNAhVcplNCvrlu5hBVLdtoBvdZe+Cp55Ei/CdZLOnS9/IjXejUUxTU+kpiDhx6pJLrw+gXNws=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does the opening paragraph right above this hunk need to be updated to match
> CONFIG_ZSMALLOC_MULTI_PAGES?  It still states unconditionally that zsmalloc
> "never attempts higher order page allocation", which now contradicts
> alloc_zspage() allocating order 1..3 compound pages when multi-page support
> is enabled.

Agreed. With CONFIG_ZSMALLOC_MULTI_PAGES the multi-page size classes are
allocated as compound pages of order CONFIG_ZSMALLOC_MULTI_PAGES_ORDER, so
that statement only holds for the base classes. Nanzhe, I suggest:
 1. opening paragraph: "by default" never attempts higher order allocation,
    with CONFIG_ZSMALLOC_MULTI_PAGES as the exception;
 2. second paragraph: limit "0-order pages" to classes up to PAGE_SIZE;
 3. multi-page paragraph: note that these zspages use higher-order pages, so
    allocation may fail under memory pressure, and they are not movable.

> @@ -85,7 +98,9 @@ obj_used
>  pages_used
>   the number of pages allocated for the class
>  pages_per_zspage
> - the number of 0-order pages to make a zspage
> + the number of pages (or higher-order allocation units) to make a zspage
[ ... ]
> Does this description of pages_per_zspage match what zs_stats_size_show()
> prints?  zs_stats_size_show() outputs class_pages_per_zspage(class), which
> computes zpdescs_per_zspage << order, so the column always reports order-0
> physical pages rather than higher-order allocation units.

Agreed. The column is in order-0 pages, so the original wording was already
correct and can be restored.

> @@ -115,7 +121,7 @@
>  
>  #define HUGE_BITS  1
>  #define FULLNESS_BITS  4
> -#define CLASS_BITS 8
> +#define CLASS_BITS 9
>  #define MAGIC_VAL_BITS 8
> Does CLASS_BITS need to increase from 8 to 9?  Both struct zspage.class and
> ZS_OBJ_CLASS_BITS are sized as CLASS_BITS + 1, so CLASS_BITS = 8 already
> provides 9 bits (512 classes), while ZS_SIZE_CLASSES is at most 481 even at
> order 3 with 64 KiB pages.
[ ... ]
> Keeping CLASS_BITS at 8 with ZS_SIZE_CLASS_DELTA = PAGE_SIZE >> CLASS_BITS
> (and a static_assert that ZS_SIZE_CLASSES <= (1U << (CLASS_BITS + 1)))
> would avoid both regressions.

Agreed, 9 bits are enough: the base class step is unchanged (>> 8 before
and after), so only ZS_OBJ_CLASS_BITS grows, which causes the two
regressions quoted above. Nanzhe, I suggest:
 1. keep CLASS_BITS at 8;
 2. use "PAGE_SIZE >> CLASS_BITS" for ZS_SIZE_CLASS_DELTA and
    "ZSMALLOC_MULTI_PAGES_SIZE >> CLASS_BITS" for
    ZS_MULTI_PAGES_SIZE_CLASS_DELTA;
 3. add static_assert(ZS_SIZE_CLASSES <= (1U << (CLASS_BITS + 1))).

> Can zs_obj_read_sg_begin() emit a zero-length sg[0] with offset equal to
> page_size when an object header sits at page_size - ZS_HANDLE_SIZE?
> With CLASS_BITS bumped to 9, riscv64 with default CONFIG_ZSMALLOC_CHAIN_SIZE
> = 8 gets ZS_MIN_ALLOC_SIZE = 40 (an odd multiple of 8).  Class size 56 then
> places obj_idx 73 at offset 4088 (56 * 73), so adding ZS_HANDLE_SIZE sets
> off == 4096 == page_size and sizes[0] = 0.
[ ... ]

The arithmetic is right. It depends on the larger ZS_MIN_ALLOC_SIZE caused
by CLASS_BITS = 9. With CLASS_BITS kept at 8, ZS_MIN_ALLOC_SIZE should stay
32 and the class sizes should remain multiples of 16 (base) or 64/128
(multi-page), so "class->size * obj_idx" cannot be 4088 on 4K pages. I
think no change is needed in zs_obj_read_sg_begin() once CLASS_BITS is
restored. This is from reading the code, I have not tested it.

> Was zs_rebind_handle() missed when updating object offset calculations to
> mask by class_size_to_zs_size(class->size) - 1?
[ ... ]
> offset_in_page() truncates 4160 to 64.  zs_rebind_handle() then overwrites 8
> bytes inside object 0's payload while leaving object 1's actual header
> pointing to the zeroed src handle, [ ... ]

Yes, it was missed. Nanzhe, please compute the offset as in the other
places:

	off = (class->size * obj_idx) &
	      (class_size_to_zs_size(class->size) - 1);

> Does adding the multi-page size classes significantly amplify
> write_lock(&pool->lock) contention and reader stall latency in zs_compact()?
[ ... ]

Both effects exist today. Empty classes leave __zs_compact() immediately,
and the contention check still runs after each migrated zspage. The
difference is mostly a larger zspage copy per round, which I have not
measured. I would leave it as is for this RFC and revisit if measurements
show reader latency impact.

