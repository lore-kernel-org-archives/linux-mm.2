Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A117606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 09:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMLFbD6Y
Received: by kanga.kvack.org (Postfix)
	id 982916B00EF; Sun,  6 Dec 2026 04:07:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9591E6B05B1; Sun,  6 Dec 2026 04:07:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 896846B05B2; Sun,  6 Dec 2026 04:07:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1FAC86B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:07:14 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A3E361C417E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:07:13 +0000 (UTC)
X-FDA: 85512979146.13.7833049
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf08.hostedemail.com (Postfix) with ESMTP id C4C90160008
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:07:11 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yMLFbD6Y;
	spf=pass (imf08.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796548031;
	b=lbamjKocVeMskKQr9D/LT/QPrDU+OE6cMz9AfOF3RYNA6QdQSZL4Cf6UF8SgbLfGJZwowA
	dX1qQXhTuND2QA+6Fby+PE7tW3qDsBh6MMpZpEOX07jJgpZiqvy2zdKt24zy8UOo+F7wCY
	Ow4MxIyLbmOshOIBeVPPiNhibABPDnY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796548031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WKF7hnaVtkagd3UNXHyg2bGy0TScvrVV4YqS/U9/Yzc=;
	b=HW/ibieq6kJ09pJyxEAowlgnigLE7uFRxxRH++uC/QxfCWtGCXxic7c0jb44ZnZAuHRKYe
	J6RXfbyNRzO6zoYa4ZJEI3falJMzv1ADuq/zyUuDY68utlOPxMGxuiitCqXGs5GfuzLeiR
	6usd07+u/PIU6mdFp7nX8tZJmY6+h+Y=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yMLFbD6Y;
	spf=pass (imf08.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so1863321f8f.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 01:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796548030; x=1797152830; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WKF7hnaVtkagd3UNXHyg2bGy0TScvrVV4YqS/U9/Yzc=;
        b=yMLFbD6Yk8h1AVgbwWW+sXdDQ4S77MBSM7QkTIg92woSHrM8wxF8ilebScoL97I42R
         eDmPcgCHLOj6Mm9y1BPmb1xQrN7XvzvKI3KNKf+WJdzB6vlnk34KiFEp1S1nDf9OQTPr
         riou3CjcbXZN213sFChJIpXpBjLymQIreMlP0pnuWi68qAtcdAiPoFU5Git5tt4SsSkb
         EO/2BPG28Tx6+Kn3vzZfqsKV9z+tmTXm0wOwH3mZVJXmzb0aZs2Wa1WMvG8j8mniXxqs
         QxnTTcslHwDmxskHFK7K3hWkRnOAS7dlHe+URKG7mxk3rFAYWl6IY1qS6bxTwbfYSUFn
         sEkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796548030; x=1797152830;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WKF7hnaVtkagd3UNXHyg2bGy0TScvrVV4YqS/U9/Yzc=;
        b=V/SZ96DedyQk0HzeOwm9oW7ZDDtUoX2RQLVkZ9Pq+UjuwKcxHTe5qlOH1IJnqUgdRm
         jwV4N9J/JWDExN+apjRy5HGVHz7L9KN/oJxWKdamj3EK20ew/74oyahFH/LfBFsUlCz0
         knviAkcDLJ3ZQmZe8sVF81frBbsdE5uoi/V01IGWfDgG1/cBbHZWgqS2NBPFSymTozXZ
         /RZLpnlOtasNEtm2Ckft/bh7HKgdd8LoUHv58LKFZhd8LRwpjZVfjsdnojYBGWgxiwvg
         MdflA2JuEYAHAGabFAP3/1J1KX7IHr2WPoZofh3fAKSjpLSnrW9I7sH/BMgZwzlA2u1H
         3vAw==
X-Forwarded-Encrypted: i=1; AL+hErG5II49MYH6nyrRyGlno1iAUjBuEUxy4ElSbSYI0ddCRmTc4Q79RRsbthSY5Las178G8fyny/nFjw==@kvack.org
X-Gm-Message-State: AB4q+uFp4+jvj3bokipjxO8RrrsZHQXzX6cSCiMq4evgmIPn2FPjI/vn
	QqGMraT0AO6R0QRWh4/DeGntvYrlAiUqN6G+GVgW6Rga3IMdFc+xen3J
X-Gm-Gg: AZFdTZeJlJlhuAGRw1PyWzEWlWxAnabLdmf8c1E/+HLxz6dNzgKbJ3Isc+tCebEFIQP
	JowcKZr4090vBivWwfXo3IFNKidP8eGesgW5SdARCsy8OHw0KSjAv5nWXuSgHwFfR/ot5mJkxTi
	J9I3sSjeTbZpqh11Gmk8XHrBhyH5jeM/wu1+JOmxmtCgrsNeHgOTgQQ+jJHaHbbGv7XTkhGYTwx
	wA9CV/gI00WhGCI1zcC8a6hwW94QTi2mrabWDCxo9WgufLU/9bNZ0aJYCdlLwp9P4H2PdTFLT4B
	RPZ+7dghTThzAT1+B9Y2spOOgXOkKTu2UOYZjzSLqz3le9i+1bwaVnbdIKuRrOXyiJQn3Ut0k2b
	/VhGpGcYtdnLIasZD8XglyJSPd+56A/hbTEGvyx8yRy8oXeme1D6tvNW6+YZwtVo5uIjm9d2XJ6
	6nYpj/az5Rt6S/BD6IW/6AYhsVpyKTDEWyvxubHLf6l3GBDNoqEwfZonyJJlJ/RkfRivGHwatYb
	GN9nv8hKXF3dwUUeLCAyBW3AeuaF8Qi3+R7PBQfNNPjKzgPZ372wdDlTVE8xMwk24uNrwucf23H
	cMXg0BfUG/+TOoYulIkbjErssdq+VMI5pSKFFkNLgXyzVIUrUimiIDud+8IQ+zaEF4PDSymFr2G
	f
X-Received: by 2002:a05:6000:2012:b0:4af:e519:ccd1 with SMTP id ffacd0b85a97d-4d1eae45707mr13783081f8f.49.1796548030114;
        Sun, 06 Dec 2026 01:07:10 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm16689711f8f.35.2026.12.06.01.07.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 01:07:09 -0800 (PST)
Message-ID: <f6ff9bfd-2653-424e-909a-183dc7fa1464@gmail.com>
Date: Sun, 6 Dec 2026 10:07:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/shmem: don't allocate the replacement folio with
 the folio locked
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org
References: <20261205165318.114891-1-azpijr@gmail.com>
 <af628b36-422e-4c06-b5af-cc96fb827556@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <af628b36-422e-4c06-b5af-cc96fb827556@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C4C90160008
X-Rspam-User:
X-Stat-Signature: 7m7i1zokk1w16c6jo6p3h8qhmcsjhcb3
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796548031-508795
X-HE-Meta: U2FsdGVkX18Y7Wfg4qemcr48hKPOWOovQHAkKlEr4FLCrnboByo01WzXokJrw/NZqB//QFb8XyD1g9DmGdd+3fqlKC8x6NXIIgYNguywZzclgkKUw0GwuZg8TFv9yfqxbKEdnsrAT+vGgEuAwGaxLOM0Y2QUtyUhCZ9tl1E1gBgUc7qUvmoMMxGe0pOBd2AodDFWGD0T4ryhBKWdQRtoi30IT/2KTA4SJWLpVgqjPCCLQFR8w3CQxy+Qq63ayWuinGAvFYqQ+Jp2RimzEfw/+C14v+kHHSzqN3bycuVMk+cBJ5ECrkGCl7nlMLs8K/uVqixlttL7je3jC4KLjJx++m4fkXOEIFWx6Bkhs1Ah+2MAc/uLQHwzsH5VzXxXGNUyOJ7xhY5++N7WGoOoMIYTqf9rA6R5Aw7dTBLlUENYPo0kHWubThfQyeT4R2U9oPB3zpjKLb0oUzjbEOWhhbi8xxpOTnmuzZ5+r/B+1N3gfnl+j4pd6zYekX0EyFd0usfZLNUqLmkNbZlE4AkD+1tJ5c/xVLiR7iGtvNOxtL95xn6/G0l6GIOZUEZHqK6wPlJW/t74fsogb2cVsJnpdjJG/eiTuSxQM78owuKYohev8VzaeAUuhBHy0iOujT5+QWBYQOSaEDwSBrHthNbpjqW3SS7Hx78682cxDnt5RIP/PCw1ATj8PvMrmIFrdIygHyI6UUcqgAjGaKGLwc3zETauI9gbW1bTfHpSFXpoHEs1BQWMyHov6aRkXOY1R2ZPiVv5fehW/nDHlMMMm2eKSS/+c5PxOWx/x1a8B231vDvPTiqpcmGMVmUG2Bw+A9ucm42O1USXltOv8+z8NisvTv6cuXsk7fczh6r3+fXD2hKyBu3DzkjNGUw7gsUb7Df4gAgumPONt584EPG/ayibNLDxazyhxyvoL5eWF9YZ4RaN3nOE2U0K40WprN1rHa5rokn3uKg3xa+/JOm6l6/J8G7
 RRKnVuKB
 +XwgtF0+U7m2V+Bqf3AlnbJqC9NU3aip2nWCitp1ys2Bo3PjWpk1UUZogxyRgZotkmD1IpfHgcAHtZVDW9x2CWd9X7ZhAVjzAFclnP57ifSgqFoUpZRWEs07LwFs5DHhg72ynjIfanVkZmN34VPvshFsHeK3UIhEO8TieiLktLY3tI5mU1m9eazt1++f2gU12nFKtfuUhSlA956Xuc5em7Jh8ERbyQwUcq7WnMz1KShMbGKW3jh8MLDfK11CUB2olYmye8TXCKhj7KeiCAvk9AJPeW5S54dttMgS4OGKvHrpHyrkU3vKVCQc9zjsECYrhZa3sTFva9XbKwKSxgvpp9czmcibXk7nDnRf0b/Jq03wizPDeGUdyZ+TqCOEb7u9o0jLxZgYlW/PbrujS/XH4NWuYnJ8HuwEQp5hgJWKg4W+dt/n69X/yOw2B5ApJ2pxXqG93PLXEFTkYSTwoBnzdllUsIVPZH23A5MOTak27BfwHpZ3dKzB75sZv4IXMK4rpRLEY+g0vh+pt/yQJ/tY9BTf0xKhAqke+V9W3TQti+XGIP3DFbdRXUCfM1/qunoRDG46wEL+vDiPfYBp5JxQq1qOEY+SO+XGFtvqw6heeySJkzMZhixh05+Nn/TSrBXu4r0DMetazlEhzk5hpzE3cSshioIWVj/rJfNrSmun9SyTWcpl69lhaUY3JcL7QRPlrBLI87dRdXKSzQOQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 6:42 PM, David Hildenbrand (Arm) wrote:
> On 12/5/26 17:53, Jose A. Perez de Azpillaga wrote:
>> shmem_swapin_folio() allocates the replacement for a swapcache folio in
>> the wrong zone while holding the folio lock, usually with __GFP_FS.
>>
>> The zone check doesn't need the lock, so allocate the replacement before
>> locking the folio. The folio can't be split in the meantime, since we
>> hold a reference to it.
>>
>> If the allocation fails, shmem_swapin_folio() still returns -ENOMEM
>> after the swap entry checks.
>>
>> Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
>> Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
>> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> 
> Thanks, this looks pretty good :)
> 

Thanks! :)

> 
>> +
>> +static void shmem_replace_folio(struct folio **foliop, struct folio *new)
>> +{
>> +	struct swap_cluster_info *ci;
>> +	struct folio *old = *foliop;
>> +	swp_entry_t entry = old->swap;
>> +	int nr_pages = folio_nr_pages(old);
> 
> I assume this could be const.
> 

sure, will do.

[snip]

>> +	replace = shmem_should_replace_folio(folio, gfp);
> 
> Could we calculate this above and make it const?
> 

the folio is only known after the lookup, so maybe just declare it const
right there?

> I'll wait for Baolin's review before applying :)

okay, I'll send v4 after his review then.

-- 
cheers,
jose a. p-a

