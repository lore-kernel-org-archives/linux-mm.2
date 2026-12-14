Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0845606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvBWMdH+
Received: by kanga.kvack.org (Postfix)
	id C11CF6B05B1; Mon, 14 Dec 2026 02:50:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE95B6B05B2; Mon, 14 Dec 2026 02:50:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD9266B05B3; Mon, 14 Dec 2026 02:50:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8351A6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:50:16 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 176541201F5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:50:16 +0000 (UTC)
X-FDA: 85541815632.09.DBAEE46
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf11.hostedemail.com (Postfix) with ESMTP id 374214000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:50:14 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pvBWMdH+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797234614;
	b=8EKFgqYgDcUwGjFSkMF+9bV9+BJTBriia8RFJZVElmuQIYi+JRF5ahNCFDCaV2DYqZhgoN
	xlPHSQm1I8CfEiZMAQsiLNGDpBggFT5DSa5MOmyqCk4AXrtkOxwHWi2vIObuQBFB78gUY9
	QNzVxsneBRZr0xV4u8OcFxJZ8V0xdYI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797234614;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d2RvD4+BkvwZocnvD3WiRQlI8Z1JQACHgMZYedURhQ0=;
	b=Tx+PhJjsPQlwJd7Xc7I26c+/BTi8ulQ+aCxmNf2gnRUU6pQ+yKQWt5E0df5Eu7Ww+fWfNP
	nHgteCMaVpLXIvMZs0pGKLo/tSPoesVpCGEaAH6DIDG1YNxmpK9HnXoOV+zAZ86kUepmyT
	Je2mimtT4H0TouBJZd3iGctK3w7ascY=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pvBWMdH+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21317155e9.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234613; x=1797839413; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2RvD4+BkvwZocnvD3WiRQlI8Z1JQACHgMZYedURhQ0=;
        b=pvBWMdH+kdaYFNSEWsA8B4JuxL0snke6cCvVWnJHNQFZ2ELn8V8I5w0NRfLvGKfQRH
         lD+iczverrGwshqbBtY4HUM7eBzuB2IgGbKj4sbWtk84Fd1iKwGx2NA4U/8vWMJPuIeX
         v5oCKfLb0OKOMVkqWmC8njuRhxKFmnJQhalt/u0qj1uwSefhOv3KM6zJ4IxPROpcIiCa
         Hv2kI4I1r99B59tk1SEpGkWEXT708F6eYT7slO7D1YELyQ0ko56F9lIjyLArYl5vNyI0
         EpByqj0TYfAFX6RXpNtfap4mX28sEmf2AZ8UXwtSYOzcmXskoYfHryn1PPBpAHB96YJq
         WzXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234613; x=1797839413;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2RvD4+BkvwZocnvD3WiRQlI8Z1JQACHgMZYedURhQ0=;
        b=Lfebre/izrDtKUa3+fPbRvhPFwyF0H0yBVg3fY48hBCi8DdNK7wOJMKZ6UJ+wvIePc
         3d5iIOybL7WVm7Wtv7LbTHBKw9zZaX7bpkEvKLoLQTCvHCPJfXdxsPH2D6sRs3u/M1fq
         Mihypd+6xytnzsbl2cWUF8gQSnXduAYiaIehxNtBm8bLc66zZ1moN7PGslFyiBvcygfY
         Bw/jZduAvRP0VaqAG/OTmm949ikZ1YDmGS7cKsGXJEN3TD4y3jesFnb7F1Pkl0GZzgLL
         9wY44IUf/7jrj1EsTkAJ04WoZ18Gqf+JW+m+zvE5TGixG/79bH2AziYSpae7V4kszKkL
         vU8g==
X-Gm-Message-State: APuU4Z89EKbE+R25jM16kOOjbCE1CDtN+PJ98exyGQnpZLxfaq+q5JFs
	XAIUIT3H2behV/gAjDFsxxNlhKSliSHVMXLHubzcy7NlWPPAZ7qeWReH
X-Gm-Gg: AZFdTZc7k0j03FkKeqPbYONE2+wscarvZEbfL0tloij1xaZ9zTczRCdJAXmT3VFhwhx
	n7+UOaJcl+NqyQwOK2K5+XMSmftsH/N5m5Tbtj4ZhDhI/a80LeUTuQxVPDkQEIOk1PcDvrK0sFs
	rgfa3XxwkZ687ftRSU1fEAbuz65fi4pQFWOYCrQu+eAQZj2Qkw+7JCGXIRuj/jJPLmTyZ4vgYG0
	mkdYWypjoIf/GKFO64lKKWg3mnjkYPoRF/uwrxkPPzpeXou7FvRPlMPus1Lv4PI0w2gQ6ortbmT
	Shhu0BwxFZVIsrky2WqAgZXUQwClS0ovUgkEJvQpUJKLFoIZpeZTHkkBY6wCO50bTkRinedbrTx
	8rnlcaafh5rALSu/YdNbB/ZlsC2zSktGoiLiCjt2Ncxv91Uls/Z8qN1r8wSY91zYc0Mh9e59BhY
	Vacx+ObIu5cTZR9DRmtF5OSBxxWKkGemHTAuf7Mwi5qSEIhRlcPIqesHVRjmC9hMm3vN1fmHK3H
	ASwuaLW349Mi2B+dSlsu352wjEW41GQ2qbxwpejVWtOOHAqukhpjGYkNjjFBfKF480727VnswU6
	zgfH3bdO2/96EdZ3pIyxyzAnBeKh+bKl8Z2y2lUI0y0sZKrvmXl/hsYi
X-Received: by 2002:a05:600c:4ecc:b0:4bd:812a:58a with SMTP id 5b1f17b1804b1-4bd812a077fmr45997285e9.3.1797234612431;
        Sun, 13 Dec 2026 23:50:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm220251885e9.15.2026.12.13.23.50.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 23:50:12 -0800 (PST)
Message-ID: <f1784232-8398-4201-b98a-080763b88c87@gmail.com>
Date: Mon, 14 Dec 2026 08:50:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] mm/userfaultfd: various fixes
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, "Pavel V. Panteleev" <panteleev_p@mcst.ru>,
 Peter Xu <peterx@redhat.com>, David Hildenbrand <david@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Shuah Khan <shuah@kernel.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 8i987p6rsfd11idubz8nqnperytbu3s6
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 374214000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797234614-736995
X-HE-Meta: U2FsdGVkX19IdvnJmlPJAGoXdLEhtGnWRrEHC4dVU4ftKkJBAsyUuLx8lJN88TOog902bLGYT8d6rtoRDVMFsgky7mdfO5mVuv+uHMxw8/0OvKGSynH3f4drCKA5I2xTH4gfMiqsFp/PMceiJfbYKjUXH5M3exNw1/ApFNxlDm/nj6bfk+e2pFfRDYIFwZsrCCy711WmbAfaPI7t9ruonamUYr+M/t9IDoAVKNK3J/B9vspbAr7QDO4+x3io6a4MYa/bvLEWWg05IcKmQfdTMNEnhIm00PRt9PfEhfSqQ7IKuQ/KjhRlDBXgyVDcoDrndDO4TELtF4M81WHy3Ijpkwu/2Eek2aSwjNM3cCdCdBa/ZY47ytLccE7/xA5UZQhkhop7UhEcAM374Oe2OnCqhqc5JzyAK6ggjyRuyFEiiUvLVlv2cPZP7SXNu1mCsi0eVVtDwSq2uWWlZkR3812IbopvDkvO3nfIVzcI7OutDFSTpfgR/5iaNESgdatVbW2Tuz1Q4iktP3TgE65Wu17ICqJjzrYL8BXos6wNSBLcUJyle/OQ33WQRtSv41OQM+ZVQf0/bLjJ9SePrNsTxaNJarG1yk8LUJW1iyYX5h9bEOU667xReKuHzckGY+aKmyJytaJzQXWunG0EqrMX2258hp2G/UOi3dlxAtF542xTTVg8AlDv/qwdPtDEcOCuHY0lCiNCwyw/Sp0xtlavcdNfPBT8R+hEEGQrOiPSbxkCXcTX3Kw9cmmakyLYxAJxpMs6zKk6SlqI1NgZMwh4wAowWKY/k5mXItv4Kg/lpu/4GeO3JwYQ8uKiweJfQO6EezAXX+QuzzxtCeLfpCxJBKhOByQ3B2UHS5SZ6V0Juw2iRmkhchFAtO7pIyItfh5TeaPsYwohNJoOAkB1l7XSp3Ko4BNLaeQvT5wHRNx5zGKFjW7oJL+kV16gfGz0G13RcUch81VTfCA8U2ZpZcJeTjH
 nAf/YLV/
 R/bz4T5otkjG5BcAwQMSu/h9L4cDMY610gwa0fOqncuhakrL5AVu+p0KZ8WPr8SYANciSnRAFOsjUBLjITn0H9O7cxSswzfQTiNykLnQKCVom8E483qkMaCPPXonZ40XXI/n+ocWl44igmSqQKGsNeqSASXEqrh7gDs4p4U4VO4EYDVOf5uHCNjXwYzZxIufGhcCBaaV3pGFIeCZ5HFXgn8DjpSbb70SYdW/321KHTAvfGIsbvh5mM+rYwypF1t0VGcxvxVEzbP4aCkQzRvh5jCDgcwHZlSnj380p6dD8NS19RdA6Phnua2mlaIuCFlcpDlp4u4VsBSaXDDDQ7fZgwbhrkM/3XWAgmz64Nr8UkrOlvZeHf3zXlQUBA6hYGkBH9r1zJXKi10t5QEy/aMapubSAo3cgg1Vm3TiXhwaktnDuvqoog7oUxwGF19TFjkfnCrjcprhOI25d5b6BxpAR0yIQdwjz7u3LpyKUl8Zn2nEpFJwbv9XTmj+cloU7r/ZPzWx/UWFNtD+1lJye0mVJWOB0fa8cENAowRAwoQR+7NovhcTFfId+o2SznngOuZy12x1YUExEJ430LDex0oZ4kNGMkOJdo9437/LJcTGqXR0HfupxuB2Uu8ctjlAh9THbkTeZUJ6Xbn27kPPj+h7itp742KNRo73PmnZGPI1cNOk3wZfVOX5L3W7ToA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 9:09 PM, Andrew Morton wrote:
> A fix for a race which Pavel reported plus fixes for three issues I
> encountered while working on that.
> 
> Two of the races were demonstrated on regular mainline code; the third
> race is so tight I could only demonstrate it by adding a race-widening
> delay.
> 
> Fixes 1-3 are minor and aren't securiy-affecting.  Patch #5 is probably
> less minor - we aren't doing what the manpage says we do.
> 
> 1: Fix race in the WP fault re-check against UFFDIO_WRITEPROTECT unprotect
> 2: Don't sleep on a WP fault whose page was zapped and then unprotected
> 3: The same as 2: for RWP faults
> 4: Add a selftest for 5:
> 5: Let UFFDIO_ZEROPAGE fill a uffd-wp marker rather than fail with -EEXIST
> 
> Andrew Morton (5):
>   userfaultfd: fix lost wakeup after UFFDIO_WRITEPROTECT unprotect
>   userfaultfd: don't wait on a missing entry for a write-protect fault
>   userfaultfd: don't wait on a missing entry for an RWP fault
>   selftests/mm: test UFFDIO_ZEROPAGE on a uffd-wp marker
>   userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker
> 
>  mm/userfaultfd.c | 50 ++++++++++++++++++++++++++++++++------------------
>  tools/testing/selftests/mm/uffd-unit-tests.c | 52 ++++++++++++++++++++++++
>  2 files changed, 84 insertions(+), 18 deletions(-)

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

