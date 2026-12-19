Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12FAC606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 10:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BCW1KfYJ
Received: by kanga.kvack.org (Postfix)
	id 0C90D6B00EF; Sat, 19 Dec 2026 05:33:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 079476B05B1; Sat, 19 Dec 2026 05:33:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED1196B05B2; Sat, 19 Dec 2026 05:33:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8FA056B00EF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:33:57 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 02844120C31
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:33:56 +0000 (UTC)
X-FDA: 85560372114.26.8F59980
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id EB75616000A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:33:54 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=BCW1KfYJ;
	spf=pass (imf08.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797676435;
	b=TQde55eImaQsz6TTPMED4g1YuF1aKKAxb0gNTYapsJkvUB0Pxj1449Znut2IO/3Ly8OPP8
	5iVT/ZTTfQsxlfX/2SuRFr845W2M5emS7Zac0MVnUNl620tQMQ/C1ypHM2byWvwhS3S53D
	RCJPYJma9vmN+oHxfsProU920lEejxo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797676435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AM5oKAxMEkgSo6lueSjOb2TMdxhiRC5V+CjSi2R2vg4=;
	b=XrbdRhXwpW/3/gf+1zsNF9/zqtWFfKbIsXEIW+pzHCtwltr97O1gOs0SoB526v6Rd1qBDG
	uBkqwb4svcG446bi2qmKGVBijhD7d+WHf56eJs+a/93wcYhxXwcZX0aYlT0PcKqW7JNXOR
	K6PwtoPKem0lp3EQ/S1jwh9twMyQtjc=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=BCW1KfYJ;
	spf=pass (imf08.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2A2521570;
	Sat, 19 Dec 2026 02:33:51 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 16AE63F86F;
	Sat, 19 Dec 2026 02:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797676433; bh=5tOKWFYSbJz/I61v+g0ipYzO1bF7bVU2J36oVjQyGBE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BCW1KfYJflGg8aDYrYmJvO71/EVEsqpl+i/keWwg//LdsOuWyhtlEJTQmjpBUTqj5
	 zjeEipFW3Ub2VxgUw5nlMY2PJ+p8H3K6icBLZWpiFYFbMKc7grgf+NFJTDw/w3iwJI
	 TKlM2MmAiLex85pOvTS3Yi+bSS43RrGQORu4yK5w=
Date: Sat, 19 Dec 2026 10:33:50 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: Breno Leitao <leitao@debian.org>, linux-mm@kvack.org
Subject: Re: [PATCH v4 1/2] mm: kmemleak: pluralize messages in dedup_flush()
 and kmemleak_scan()
Message-ID: <ayZdjk5tf21eogDT@arm.com>
References: <20261216133148.213897-1-dmantipov@yandex.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216133148.213897-1-dmantipov@yandex.ru>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EB75616000A
X-Rspam-User:
X-Stat-Signature: g5p9fnb1zq7au7qqgoo8r1xiid7yn4dn
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797676434-50368
X-HE-Meta: U2FsdGVkX1/6lqI6kDjm8iZ2Ge+S5xcGONcnEd+zRorRq5tbTLqAXigaw99bVhl1JGy6c5S+kPyFZddh8dmJbTeRjPzv/xD3+6dPU3tiE26SrAT79SXvjSAg8+OffhDpFmrDs6ma0hlVXJHZV8ttHwwYVgV9qFd2vbMI3nicvg2huhK3ecD6H8xUq9mBvWUifVTSzzESsQjI+8T8qOtkgpv3o325ZqLRlaJ8Zoo6s7xjwqhHBUe1+5dKoI6/g2Qs5ZtJxNHi4yFIPfVkVGtL7Ij4OpBzQW3nY07TljkNomK+X9SgnNs4G0E10eHIgeqoUwONbQOL+nFN/TIhN3MsEu4c6psYSwlhdKitR8kaHu+uH9EaxCZgTZzq33q65YJfMoqU5WfzZfM98SQA76mU3eQ9LqQO7k8gMwg8axLlq8s3TgR+zisZTjT/mNECBbPIgcsQ+7QbiCjw88FNJH22PbUKxqd8X4T/97nbNKTsTajsJumYW9PxIULQ59az4SQZBxv6ULuHIoRqhbM31nqavy9M4zIeumLz0cjcq2WfFGb6rdIeoMk3TlPZBv1k2MkkofdKNANAzUUyHaXUrNG7SPm1cr3uqncu/5DYujiKhamPEvHN9Uh2tBXMI9eZXzQSvkl1Za61SlDd7csOh9mgKaX2EqmtXsHBbtxiZxBa7T5rem7WirE+MGVREi9cZ+BR2bFXc1C4vGDmScRyCRsJPN70j9QBTBv7oTjE91Mb6+ULlGCadvTTpzVN5xXRGKQsl15sutnVtXtPXkUC4At3rJJvqwKZM8iftqEe/7YQjmofORRFpn0OusN0Bod2+BUoI/hJ/vTCqwdv0bBtAXiVTvu6WewqoI56KRxean479SowMnBJaLCHJvm4BBfAPAfCpwgXjcGXM9e1jaU5LWN7bKcbzSaTRoKNttEOFmV+8MbFrHbRcrDjt1Dv3FG4FUoLzcLgXuYqUF7M7YsrqeP
 akDxeVXh
 pC43dp7sPPNiVsyZK85ywlsB1WrAXpjgHAFoRY+c3c7uA+V19fiVlB4KYRAb8oRhxPd2cQ4L4bn8cwQA68bgF2NN1HHA5FET5dumwxQn1W7VzS2+an34XUSRe43qQ13wVyjr5LzD5isk231+NR0s8MT0oUB/s5ZmOzfmZMgpeKoYsTa/iWrOwmDnHB2+ecGjn8jdhycP8hZfEc70JMxbCDWbP6HOnNorEKzerveraprVIIehmutbykkn8b6m8OyU0gOyBiDLlVoRPAEyihNC3aZ4fD3BdYikjS+gNu0cJL8NbJEWx0E4wcvZPJOBPpeLjJ7AMCFaiA9hUzbuukHHdePjDYZ92v6uYOuC/0uksu135TBKjW2ZJ2rjUHSAPXJYkjYJ/DTslaIC9c5PEOYdAeYFfrvR/IXckM08yaZPR7NARZPQ40wRjqqV9TyVBMeux/ioDXHhOApbQS128RPekypYqa/ijmnodvlwpk7Fe1JRx2NDqwZWAtCLKBURPxKV52ccm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 04:31:47PM +0300, Dmitry Antipov wrote:
> diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> index 20c0eb41c873..d73c922854af 100644
> --- a/mm/kmemleak.c
> +++ b/mm/kmemleak.c
> @@ -89,6 +89,7 @@
>  #include <linux/err.h>
>  #include <linux/uaccess.h>
>  #include <linux/string.h>
> +#include <linux/string_choices.h>
>  #include <linux/nodemask.h>
>  #include <linux/mm.h>
>  #include <linux/workqueue.h>
> @@ -1848,8 +1849,8 @@ static void dedup_flush(struct xarray *dedup)
>  
>  		print_leak_locked(object, !coalesced);
>  		if (coalesced)
> -			pr_warn("  ... and %u more object(s) with the same backtrace\n",
> -				dup - 1);
> +			pr_warn("  ... and %u more object%s with the same backtrace\n",
> +				dup - 1, str_plural(dup - 1));
>  		put_object(object);
>  		xa_erase(dedup, idx);
>  	}
> @@ -2146,8 +2147,8 @@ static void kmemleak_scan(void)
>  	if (new_leaks) {
>  		kmemleak_found_leaks = true;
>  
> -		pr_info("%d new suspected memory leaks (see /sys/kernel/debug/kmemleak)\n",
> -			new_leaks);
> +		pr_info("%d new suspected memory leak%s (see /sys/kernel/debug/kmemleak)\n",
> +			new_leaks, str_plural(new_leaks));

Thanks for the patch but I don't think we should merge this cosmetic
change. There may be scripts out there parsing the logs and they already
follow this spelling (the last one is even documented in
Documentation/dev-tools/kmemleak.rst).

-- 
Catalin

