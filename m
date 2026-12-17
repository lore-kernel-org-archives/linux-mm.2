Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA3EA606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PQwQckT4
Received: by kanga.kvack.org (Postfix)
	id D2CA86B05B1; Thu, 17 Dec 2026 02:36:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDBD26B05B3; Thu, 17 Dec 2026 02:36:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCB006B05B5; Thu, 17 Dec 2026 02:36:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 949F46B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:36:49 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3762412021C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:36:49 +0000 (UTC)
X-FDA: 85552668138.27.0737B9D
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf20.hostedemail.com (Postfix) with ESMTP id 42BA61C0016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:36:47 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=PQwQckT4;
	spf=pass (imf20.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493007;
	b=py0Wygt32Xsmg3U4PT+EoddZEOLk+MXgYXtGr4eJBvUTjEL76jwdDV+iDNRUAN4RQDXJfU
	m/flGpJPAwIGX8lovy/goR8hpJeHVWfS0s20FqX2jPyw4wYIvAnQv9LBt2JJq/SiHEPQsP
	ygDCMsRR1XE3BQpJ0YVeYaKtmcaLij0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493007;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dliQSXsjHKN2onDx2sEfWSTeG0xBpeENRcyHfuNdeFE=;
	b=7kfKK6GkPeOG/wF/2Iy81xHi7R8SLMZD1IQV/quJnktFycg8TiEGw5MG159gNFVehI16h3
	oN5k20zj/YX+urX/5r71O1WiRf+5DQ6E3Iu5g/QPjxj/9FtPmYAFZg1FnKweS8iiK9i7NX
	GlbCNnQmmdNz+M55UVC9YGTS3021S6I=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=PQwQckT4;
	spf=pass (imf20.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so1133475eec.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797493006; x=1798097806; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dliQSXsjHKN2onDx2sEfWSTeG0xBpeENRcyHfuNdeFE=;
        b=PQwQckT44dJne2RnZTxDyjswJ0rJXztglztn+HLhy7/Z3xHEr3PSs961ABwZ0PN4II
         a0eyPBo6zLCAlcx5n0m+rL/CDlDKUaOFDElrnympKnk4lEKLwHY3V5R3VF+T4PbkZ8+I
         tG/L/9lZYol77kais43Js9HhQp1irusVxcgV8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493006; x=1798097806;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dliQSXsjHKN2onDx2sEfWSTeG0xBpeENRcyHfuNdeFE=;
        b=Kc1CQ9RDH6+R58IPV2869akcQ+FZ7smy4h9RWnnplWkmqwYiSfuozBqbdn3WjsS23p
         M3VOUN2gZGk97/zHfjk7RjudbIPb5WYtmzAGU445KGG7ON6hKjigICYpzDUKBm18fQSs
         Z/U5Vh1JlFYyMTQbtPEkc35Ln6DHNc17JGUIiS8vcjQsVBSGRwnyQLyxKJ9L7Z1XNKEL
         65LTgIW9Ezco9kwItF5wl670e+2U/GbLTWRmW8Y4UsHNKvVEwhditajRwB9Vvcg4n9Vj
         xl0tsUdhbgl3VK54nmkWeTBvQs8lde7cAzK/ogLFKkqKRjB3qq299cPqsGp4TuykCfeS
         iqKQ==
X-Forwarded-Encrypted: i=1; AL+hErGRHsFI0dwBPuEs1nwrXwjoruRNDBTXgc+P/sUEEhQg/R5KUGERCZGn/HEES/fuGhP+OMElwJbM8w==@kvack.org
X-Gm-Message-State: AB4q+uGWx5kCdT1k71ZXmJxuyb8II6K7BlwrkrmxT3Ak1GM064EiBIrF
	wZ2yBqe4YItTz6YqNCHfFv8ToZW9KSKkfUZSLD4mWlgi94svD2m73XeoRW2Bdwp11Q==
X-Gm-Gg: AZFdTZefhzdOltyZKDCwlzeBTkf1xD6nngleC2PHkOxMXt9uX8AEf98Zld46Ui9psWn
	O0vwIev5eon7Udc05nuyMCT9y3Yo/4bYOaePWwTaFS2PWCIxiFXLYpW7AmdKgJndOk32pdsaf6h
	9X8+hjYfKGeMDUlVk8AeeyQHOAtKR/qKvs8aGJf+8LccCQ8+DyVSXGIrWp89L0Dudby2tOACi3t
	swP3PSerbDcsUFgp/5rM646ynlxc0ywt0a+L9A494UDSGi2Y7oSLxIJlZz9WwXYFn2HOyDWKzGb
	mjAb7gfHq7lu2u6LL6Q6Q7RfWZ7pvHkL7+DtysnWl7l/IWsBNVH7GnDNvBf3eYGL5uMdgKF//zd
	Mxji4njyQic6JwRYi4aqWhwi/7iln+/xn8bCKJbRKodJwmqe/ai/V5YtEeEoqEbSXpq7qUi7MgL
	NLlLSG2f9Xx7rlG5WSQHZ59yohVvIE8n7x6CyJxGoW4cSH0acaVG5cCzB/5cUjBEbY/jXQ5aGmr
	oY9zOeiFqHNlSXsz8me5mxUvs5Pc96kglnX3UuWiXtGkthcVtIy1JM9QqeOEEfjK9vli5Upxs0C
	ifonqHUNJr1VJT2Tf3dzaOC9WL5H4EHFiLavpRWIhctIpHiqbAMX3gM3RhaKmPEpPP5txCn+1Em
	I0ByImEmL9rX615U=
X-Received: by 2002:a05:693c:2d94:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-38a7262aa18mr1276649eec.27.1797493005468;
        Wed, 16 Dec 2026 23:36:45 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:d977:9565:d36c:70d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm19397568eec.27.2026.12.16.23.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:36:44 -0800 (PST)
Date: Thu, 17 Dec 2026 16:36:40 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yingjie Wang <flashhhhha@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Brian Geffon <bgeffon@google.com>, 
	Richard Chang <richardycc@google.com>, linux-block@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] zram: fix bitmap size truncation for large backing
 devices
Message-ID: <ayOPfobfGBWx40aq@google.com>
References: <20261217052442.223608-1-flashhhhha@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217052442.223608-1-flashhhhha@gmail.com>
X-Stat-Signature: n85mbed5k19izejh5f3y6xyt7tj7kx7g
X-Rspam-User:
X-Rspamd-Queue-Id: 42BA61C0016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797493007-578310
X-HE-Meta: U2FsdGVkX1+bWJKJxUCtIgpQ3avD/TfDtHBXM4RqVeN4uLl2yJJ/3/SBUdPH2EbbFNp7xfx7dp9VzoDA4KMdxQCSxjXJrNF66yVh+9fl1qKEwFwqUcwYJF6wQbCKPgWYAGSrB82GCTP+yx/mzQzchYnzlZDlTo39E0o0EQZ+xEal+24XIPeCGQsQd27SbGr6zHoBPe3m/vjDy3lfFIn688NutN/kgTY4YS6N1gBZjuBNCKrHbrUR6U8kfnxot/ZfS/OK9FUfFSAx3Cq37BVomNK5QY2YsiALuMVHF+q5BD/MLSxUCO8fFbWaF6vSoar7I2RXprVqKO4RqdSpbinkRkQ6wB8+Pr/IGxY1qs1I4BwaygKYfQeWgzprdyKf8iBf0mJHoblhHC7y3ZGYTnubyIyyhcsdCvMv9w+ZkrCnYnGxjC8A86AAErpF8kfVoeP5G1u04b8Ihv+Qcpap+LblKh5e2viKsqWLL/jLNimHUAf/75ElssI4RDwfcVrx/na69ZVrC9PrWlDcqTsFfAlgD7xXTbpOjFVHA3yzsRWUay4TVa8PY3ZPFr3aX9SLWXUO4ZGI/fFn3ycbPxHdjxypLPx+d+HFJaLi8+Qciqsav1jnQkPq9M7UWq2hfMEYAau731XZcP68Rhgg2MOlmcmv86gB2pkdu86AhCAC0UXEZDvK7GfhymoWjbJQoiPgJg07jpiTUb55nnG2AGXYggPIHxiAbgwKsTzMfdboVpRJ3ID9vISEcEMg0ZZIvYdTVK0f0XNP4juj/JQQ/QyOf1kVcuJKFIeV+AjSYDPmpSX1INeR2h2beWHjnTtr6fxnHVT3iAw0w1E6mkNcuNtr1x9H2GBzywWLO02vGA9v0LUz3OfEuNCcpLHGrG8Uto8M+pLesLjcxL39zjO9QBWnalf93KV6TJBrYy1VBRXk/x6mBbUg4r3KHWwTYSfoV0RNl28+t8ilDDqbAWTUQMB41Wf
 yKnMweNf
 8dK75Mvy0bdRmzNsQHCEauCif/aE79wfacGHENK85IcLkLbjwTyHiyuC6FCYJrGZluOGVWjVvP6YYNKjHVikz3+jL9k9/QXCsgDVw75msyea876uMIgxt8PuTggg5zVpWVVZoWY0Zu7oSTB++ABK6AuaPmycAnIfPbRS4zs4JcupCY+/Cy+bnl1JmKzujVSt9ONXWw3FNVdVEp8/EdfiA79snnMeUEMaM5t4QqvLKTT+oMWzLnbQOpcaE17fbLaeE94HBJ8XrMvLdHo0DnJf0bJdTfaZhIoQkYKiiQTfEEq9FoHO3cmD4kPiZVJR73CubeofvlW1VRCTncaOISnfcETpN7ltc0mfDOXbVkED6sUg75JBA9llL6WsNy/mZrWL8JjTRlrhquZ7nyhp7Og/M2amZA56iS5AYL+JU1rFL6WmHVKKEf/rLCp0x4CzmZfqqTGfmgI1e4la3KKlHlmBAfAUMJNavey54vR0XfU+NiilfUj/hx3j3uYMN8OB4nJ/8h534RvKUd/aRj2T/SMWhN1+uplcZWXD61ut63pcX8ZCx4BpyLKMQAcJ2yB/FkUdEAF+B/5LPyIdL8x0dWKXnCzBnUon8j/lvlk/3pfZ3yslzPYs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/17 13:24), Yingjie Wang wrote:
> backing_dev_store() computes the size of the writeback bitmap in an
> unsigned int, but keeps the full page count in zram->nr_pages, which
> zram_reserve_bdev_block() later passes to find_next_zero_bit().
> 
> With 4 KiB pages, a backing device of about 128 TiB or more needs a
> bitmap of 4 GiB or more, so bitmap_sz wraps and a much smaller bitmap
> can be allocated.  Once the bits that fit in the allocation are used
> up, find_next_zero_bit() scans past its end and set_bit() can then
> write there.  With a 128 TiB + 1 MiB null_blk device as the backing
> device the bitmap is 32 bytes, and writing back 2048 pages triggers:
> 
>   BUG: KASAN: slab-out-of-bounds in _find_next_zero_bit+0xe4/0x110
>   Read of size 8 at addr ffff8880100871a0 by task zram_bitmap_tes/310
>   Call Trace:
>    _find_next_zero_bit+0xe4/0x110
>    zram_writeback_slots+0x5e0/0xee0
>    writeback_store+0x785/0xdf0
>    dev_attr_store+0x58/0x80
>    ...
>   The buggy address is located 0 bytes to the right of
>    allocated 32-byte region [ffff888010087180, ffff8880100871a0)
> 
> On 32-bit, BITS_TO_LONGS(nr_pages) itself overflows when nr_pages is
> above ULONG_MAX - 31, for example with a 16 TiB - 4 KiB backing device,
> and the computed size is 0.  When the size is 0 (also a 128 TiB device
> on 64-bit), kvzalloc() returns ZERO_SIZE_PTR, which is accepted as the
> bitmap and dereferenced on writeback.
> 
> Compute the size in 64-bit arithmetic and keep it in a size_t.  On
> 64-bit such a bitmap exceeds INT_MAX, which kvmalloc() refuses with a
> WARN_ON_ONCE().  The size depends only on the backing device chosen by
> the administrator, so pass __GFP_NOWARN and let the store fail with
> -ENOMEM when the bitmap cannot be allocated.  This also removes the
> warning already hit by devices between 64 TiB and 128 TiB, whose
> bitmap size fits in an unsigned int but exceeds INT_MAX.
> 
> Fixes: 1363d4662a0d ("zram: add free space management in backing device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>

