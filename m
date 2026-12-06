Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3B17606A32F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gqM2Wg8+
Received: by kanga.kvack.org (Postfix)
	id 76E6A6B05B8; Sun,  6 Dec 2026 00:34:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71F496B05B9; Sun,  6 Dec 2026 00:34:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60DFC6B05BA; Sun,  6 Dec 2026 00:34:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E06366B05B8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:34:33 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 83B161406BC
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:34:33 +0000 (UTC)
X-FDA: 85512443226.23.90F781A
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf27.hostedemail.com (Postfix) with ESMTP id A583F40009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:34:31 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=gqM2Wg8+;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf27.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796535271;
	b=ZOfRT2a4u3I6/lw/iYgf/FwTw/GF4Q8ac0yDksO0Eornru2AKRLK+m5gH3D0KFDDiCrJeF
	ccOCTDX6yfJLZNo5YZps1fk/sgFUr6hZVIKN+ny08Xp/oU74mXRVTMb4IWkqwgPbw798da
	XQmR0riGq54t5E6VoiUIBVD5sTMkaoU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796535271;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=isZomD8BdqnJ9S3gwu1VpeUyZo+NsaPLnzChpI45QEU=;
	b=0c8gQC3WXqMx5+pgjUdJtAHGwx1dpwqHlIdIRmT2araZ2ftd/Y3AlhE9N71hZOGM0NI1OB
	0Jq+HmpXWdtO9s7pcZjTdybLOYSzXEyrhI36OdIeoU4gOSaj1lN1cpIwjX389Lb9I9Ncy1
	Q+/ri51KpXdhoO+eQgibhiv26KadZIs=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=gqM2Wg8+;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf27.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so5714028eec.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 21:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796535270; x=1797140070; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=isZomD8BdqnJ9S3gwu1VpeUyZo+NsaPLnzChpI45QEU=;
        b=gqM2Wg8+N6op04g0GNu2iczpy1ObcC1C//RP2C4hNf0E+YUz9k0BlGbdW/S1tfZ1NB
         mYXVJLJhcVbiOtq4I9xMHjxeQYTxlkkxn6zLXDneFdZcfB1uS7rQQDnP4KxJaBaCkYPW
         AEB4Xcq4crergWu5b2PqUvml6pLJCy7s5O+nI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535270; x=1797140070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=isZomD8BdqnJ9S3gwu1VpeUyZo+NsaPLnzChpI45QEU=;
        b=0aUUiCl6J6N3v5gEOBc1rMxnaE8zHRxbmY3IJyMa6CcAosTTC4j+wWgd9Rp4AkVpv4
         xUupugtDj7UOn5ANEKysefbIoM++g4GuhMyCuFIz2sz4aeUwVmuBous/coB1mqpqDode
         3MsCgxu37lG0PSIcPSlETw2aUUQ/cw+RF/8w3qahl97zIiAtO9U99dvx4oEJLDPy8CoG
         Ur8W5jwQSzJgKYplf+Jp7DNCJIx+BSO+vi+FLsDYupmVC0g7Z9VQMuXg1r/ugxmeMCBB
         cu1mRty9cSfrLFz+9LfLlKNiQUGX1SxPlldMj8hLznuOurCmRUpSzGyJQhmS5223EidT
         +saA==
X-Forwarded-Encrypted: i=1; AL+hErGePbRjhW5WIET5ZNASrmHl0kPy8qcwJ+xFzsB1vGGK5U2VLPkFOEOkUMU0nqJfjJGkUMGkFl7iDg==@kvack.org
X-Gm-Message-State: AB4q+uFkqYJGP+BGq9qh1EN8XPIEhbfXHpJM74Rh9WzkddQkv6arEM0L
	gn6KTQo0qYPXpUTfQCu6WBW3tyVvE166vjIRx0anu9gZH43vdp3cIye+sIz9j4UcPw==
X-Gm-Gg: AZFdTZeqYkZ3Znmv1EFqNX7G7Fpt8Hak49hZPnwgRU7kKr9PXbIcuL0kwEz4qD9myIj
	z5KH4HgdG1Pr8SlF5cwDaLlKS64xHTi/iUOK6Chjp7Rkeyz/XzrRehPYtIlCjPTksWh/y2Z1rHq
	oHk8VA+m/8GLGaVPH3mR1Zd1VOz1RMj7v3ItOo8KWdPVyw6krCKaqmQ9YSH1g3NvdGkr3qUFAtd
	CbWPuEBDYF4XQGV68TmnpuxegI/QewoqNP0cP69gsijdIPbNaqXg+Rs0HwPgzXObUShdyAMOIZu
	V8qR9pEte0ZNhJM1WGZRxvX2EUKP6DKvSUcPTXJBy6c14LcLWSDXkBQD1Hsbtr4K/yPI0Xc8i+E
	lRLKg3lUMFAzZUrQMchLEQT54mFEAOaeLb5/Z6TCfHxYl0YJIoT0aH8QP8Pkcxqb8vMj4aPB+ZJ
	lCWge4TmO3J0o6GCGRyxCxhEAtj37gw1Bc0nBgthnYIrEnef5AVHYs4hOhvI+EXOK3/9+EaWuT0
	iiCgZRVGIks6oEGTbQNLxk3t/NeNjFEKkxxuYixZJDuSYfT1+2JQ2X+4+RuPbxA3gOWaJgqGjUK
	lC6sz2nN7LY+ZAVwbIQJquKU+mX5bxRyvYRTiFY3RzhQYGou2cxoOrhYGEy52q+WwdhAs7whrVu
	ztiubjpJdfUGQOg==
X-Received: by 2002:a05:693c:2a12:b0:387:4975:eb1a with SMTP id 5a478bee46e88-387521d3b94mr7424922eec.29.1796535270429;
        Sat, 05 Dec 2026 21:34:30 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm40280702eec.10.2026.12.05.21.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:34:29 -0800 (PST)
Date: Sun, 6 Dec 2026 14:34:23 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Barry Song <baohua@kernel.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTzkF6jZLzhC9aP@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <axTcYGKlBli05jpe@google.com>
 <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
 <20261206052928.1523132-1-chenhongfeng0212@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206052928.1523132-1-chenhongfeng0212@gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dx9xi7ufjccgok4bzqeh3w6hagmwxfjo
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A583F40009
X-HE-Tag: 1796535271-45987
X-HE-Meta: U2FsdGVkX1+8j7fvD55GZ2YGHdatyTavV3u55KSzxbsgTK/FzryRElDf4EChB2/tG0s6GzC9Q7mcolmUqDaKzG8/Cz19kXli9ilU3PzOifC6Sjgblc+Sw+MUcQXpd+F4R5aFAz+6d2KWQHbYSew4M/d+0p1IgyBT7d/PO6YaaCifzMWkp+LLuQ2Fk8t46ybrkmh9xSq1xH47ygNrJZkvFhbK6pTG6oFKmEuOVZMgyqeBSz0dPuWYx/PrAoMe1YNCAvYC+prLqZrmSr0XvZx2U1NVvVIPZZcrqfR9eyUdsV3eoOKj9nfx9CPOykZHKpSV9AX8wnBh1px/T7jqa5OeZYCMX2LfhgBfdx8V2qAepUVblsQHO1Qc7N4a4XPNjPgm7blr4MK76fzI/2V2djDuMQT4qVnSLGvyg4GtQeRVa4IVsbNxLbh9c7xZziOYyBabuPkW/0W08KSuWoHBEhZ3mmwT7hmF57npv1g7lGdtLlHxxqZ6Ds7UqiaDY3X9HoLQUbIAqAxoN4Kb5leQwd0pszFUjeTKAkmOF6jSNi6fUo4iGJRTmyiXRnq2Lnaz3Os5x7DgXFqS2+sP5UfBiLyk3o+/vjGqEC3WS7RoA3A7QA1GVDbvMDKwnfHF9OmePs5P5HABqtedshn2lmno5xabKct0YOgQsoDSB0bfeSFSIC1/glGXt6ogHGaarwKP0RBsK3PbxcgiB+ZXDH4v+G8wH9P/QBXIpVhzzsTvcTUP9+LpWZgGS8lG04WTqlVznpA5v2w/GBQrdLdEggvY9n8n0evFgkOSxsbHyuTW/OLIUp5zf8LnPgHs66FE40rN4sQIXiFJFBHRteBWhDP0mahSFAIGNaKNXx72lgZEsmJJAJNFffGpl3xSA1rzxCVa4sW20GUGDJfWjebtknVlxwRFsH7FZehBe7Me14xdfhBh1ymCry2jqCJzQ1d0LZEyqIn4u705kI4+fAGnpP8W8Im
 guOAr6Hd
 y4Sh+UIyr8Mn3Sk4xEuIMf0oYQvnn1zluiX7LBvZXALz6WMVi6Fg7ffR05lO33VkOHJqLJIaW/eE+hj4i39CPRG6VMwsvWsMd49OHD4PQClla4CsYPx8vcEgJBp6gMOx/qQJKxJOu2nfguFgs0oDeBvBhJOl1rqaTbhO/d66rGipylCDvz5mTre7lHilNoIzPR23q6QFp8u69WrTh8iN82BAUXBhvKYANh3OMA06PISt9OpviFR9BZV1h1xseMNGQYcsiDaXDkrFQ2Rv+bgZf/IybRnP6y1Rk0+Q6XO1w6sO9v+SdQJEX5n2GoM/jb7nhQecK+JhokSNcP8FjD/AfiwpPusJqtPrVSn/7swTloG27oEZuJOTeJmNylY9wNyRhc3aBTGLUZdFGrFP8cw8vZ6nhljPAbKMWnZ656yhOgIqT9C+spj6NDQVH7/EDvUDI9v8bdAwcpBHRJq6wdaIA2+TK67psB8Rt6b4l8mbJs5l18x9C6zQCw9t+o6M1elv8Zj6aJ/hkXJ85IgrAPcCzkg/gJ39aRGQbruU3PWPYj6wPwUU4aFZXShUNBeyJPUtPzvLeYfliJlallxq9kyRvH6oy4w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On (26/12/06 13:29), Hongfeng Chen wrote:
> On Sun, Dec 06, 2026 at 12:58:53PM +0800, Barry Song wrote:
> > On Sun, Dec 6, 2026 at 11:55 AM Sergey Senozhatsky
> > <senozhatsky@chromium.org> wrote:
> > >
> > > How about __local64_add() / __local64_sub()?
> >
> > Makes sense to me, thanks!
> >
> > > Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?
> >
> > I don't think so if there are cross-CPU reads. get_cpu_ptr()
> > only disables preemption on the local CPU and doesn't prevent
> > other CPUs from concurrently reading the counter. A remote
> > CPU could still observe a torn 64-bit value on a 32-bit
> > architecture.
> 
> Agreed.  How about the below?  It reads the counters under
> u64_stats_sync.  On 32-bit this keeps the 64-bit reads consistent.  On
> 64-bit u64_stats_sync is empty.
> 
> ---
> diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
> index cadce71c2d2a..820e693f0593 100644
> --- a/drivers/block/zram/zram_drv.c
> +++ b/drivers/block/zram/zram_drv.c
> @@ -106,7 +106,9 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
>  {
>  	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
>  
> -	local64_add(amount, &stats->stat[item]);
> +	u64_stats_update_begin(&stats->syncp);
> +	__local64_add(amount, &stats->stat[item]);
> +	u64_stats_update_end(&stats->syncp);

I did a combo of syncp and s64 [1]

[1] https://lore.kernel.org/linux-kernel/20261206052927.2499698-1-senozhatsky@chromium.org

