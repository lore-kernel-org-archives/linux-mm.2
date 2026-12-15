Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 783FB606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 06:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IhY9eDaW
Received: by kanga.kvack.org (Postfix)
	id 2AE826B00EF; Tue, 15 Dec 2026 01:49:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 25DAF6B05B1; Tue, 15 Dec 2026 01:49:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17AE96B05B2; Tue, 15 Dec 2026 01:49:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5F626B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:49:48 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 25B3B8062E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:49:47 +0000 (UTC)
X-FDA: 85545292014.13.C8082A0
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf07.hostedemail.com (Postfix) with ESMTP id 2B9C04000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:49:45 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=IhY9eDaW;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf07.hostedemail.com: domain of sarthak.sharma@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=sarthak.sharma@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797317385;
	b=gm9j6cyGbeWmfiWNgLxT0DkPKpN66fbUct7kxFlCXa5UswF+0nEEKCwOmFptiqJ+0UgLi6
	UHfmC2WaS16SmqTuSb5uUH5siOAM9EAAojyWl7uFFOM+QbVVq/z+GEUcDPFhSG+4xgNl4W
	hTbCIEqg+rLVF9WqYRSszgmQFaN4bds=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797317385;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aPFg1wJEOFU/RQJRKpG+LCDpBHu0XD7hqzXmwacf8CY=;
	b=daQAh5S48gDIaDoGorcDdd8GXXJxz8W2itSMBpRP7dhrk5YGrxjWqYskLuAioFRDhDvwrc
	vhGSzJwLswczcjcVKAkcBb74SBjSI2PI5v+KS8FXX8B/RIodtFbt3VSMhI3+8E+zQ/L91N
	Oz4wBjrTKLwISCY5VfKYdUbbeAV8Mro=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=IhY9eDaW;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf07.hostedemail.com: domain of sarthak.sharma@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=sarthak.sharma@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7685A1477;
	Mon, 14 Dec 2026 22:49:41 -0800 (PST)
Received: from [10.164.19.84] (a081061.arm.com [10.164.19.84])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CC0493F86F;
	Mon, 14 Dec 2026 22:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797317384; bh=9nFD/uLT8QMrlf+tZpUf1H0E2Dpd3bWd9db3qK2vZWE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IhY9eDaW4KafiuLCqMpIhutu67ueYAZyXuILc3Msuvj/ubXHRD/HJdiBC+MpkZG7x
	 RgdEWfkEvv08Alt85B94Ym1aSOdOSqaQoQKw8LKXg1Nbjqx2dzsnZgKiqqClBiMewN
	 uvpiCWpXtuFnN/2U2z3d21BbrR/6+B1MlQLHlohg=
Message-ID: <033d6ab1-3dc7-4f82-911f-3fd8c38e0962@arm.com>
Date: Tue, 15 Dec 2026 12:19:37 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 05/12] selftests/mm: mremap_test: skip test when
 userfaultfd is unavailable
To: ndokutovich@gmail.com
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@suse.com>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>, Kalesh Singh <kaleshsingh@google.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>, Park Tae-sun
 <ts930@dgu.ac.kr>, linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261102100211.141831-1-sarthak.sharma@arm.com>
 <20261102100211.141831-6-sarthak.sharma@arm.com>
 <db0b648f5fdd7fd798ee9fc6338b3cde.ndokutovich@gmail.com>
Content-Language: en-US
From: Sarthak Sharma <sarthak.sharma@arm.com>
In-Reply-To: <db0b648f5fdd7fd798ee9fc6338b3cde.ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: rabjoh9fb6w5i3pb81ssfc67eiresq41
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2B9C04000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797317385-701666
X-HE-Meta: U2FsdGVkX18tGutlzejTMFW8+/KCtU9DBr4pEEBqHPGddRvq/lHVAMXNviBSWBo5m/piw/txiyI5NMMjWewX70BfQN/wK92/MWP08GDAAq64jPiVybH16zDhkJeWOcWoxHCZS1zWBB0ZvR9oxPO1JvRJhyCos+eKXfG+kXa/bXZbFmTklyEdUk4GlDBp0Jg2GBbMj0pxm5aaOP1BGnEvC+TeoKqrNGKLqOh7EAU33is2HugmoQTb7oTwVOPUINA/Ws92N/b+f+cg28Csk+zIEemWv6TaY+wHczuLmJit82tiq5zNmx/oEfKkWkkhz73r8xmTBDxEjv0SEfcOG89kgwkJchSDW97jYWj+HpwZgOzTSUE7fXqnN3Y/Z4jUgvwjaehh9aoopQb7AM0ejr9O/Y2/v3cu/KyEfJ5lk1lPoDsST1Mhn7uCCM/TkRSNwoGfKVa/xAviD8/7t25wYPZOn8LxLdFusMPb2odL6rfpqEqAsxvu6b2eO0eUJ5xnuwcfvXXG8Wv/esPjKSueibMrol/dsZ89pVwUeGr/0hndVm8jLSGZoBSPyBCAD9Ek8dmSb0C5CGX0QnGx0yBc6Zq65iHSLj/SlA90Ka4czz+YPikrO2BbrhvoTXVK+XDVQEsOZOlrbClZchW0RlKOlM3IMqNNrZdSX/4NEiGF6il0BSu6cAIKU1cm5b+F7xRtxCHm8AX5SqJm7jjdcdOTwmvZhJPHWcHPWtxoihoKsQrXRCbOKx+SPyG0UsAcVgPw8okBljtDabp/Bk+zUAQN5eU2jNlAZ7Ymqxye/gckaUgHohB/LJtEzn3hfdvRS3cMA7DuQkJMm1SNUXHzHCGJ2nT8tZXr23EQaJc6u89GUx0Tg/2Lzd91CcFv4HfvFzYKjerO9F+/BSKuICEcc1zGsdh2MQJ/ZPdhUmKKpaVfYhOELjLN6vxgLkDOsp2ufXe2DR6NEa0Jp+ZytN58EwLvHjq
 r4neFXGI
 y72LFvrh9wYt0oSB9LDfQnolD2QOFYsJCyE5LXqRviZsHQuvhtbiw3wYpUFp05/v9eHDSSg88tJhPegriVAQ0ZRWu73qBGbFRBM9DYiOcwE0edCsVWDPInWsslq43eF8ydS665Gxp31r+GywfHRU/UcXPaSpV86UijvJiHmC0Dqyh6kyYqhrua857A2+TQUOlYhgpYY0+fH17c7Qrkt1ektaWEAu4NRoXwERqVMLh5C6gHHiSB0E7/dg/4pxd5Ttzv89pq/a5c+UAdNe/OHeHgm95RUbbtbBb4Ngcs8EJHih4wJf4tS7KNRUwPquIxju0SWQfgiTpWQprcDfa7jt0b7a22Y+OMx6OU8p193U2UZjKesFCiHtJ744wtoXdRxjYW2Q4aeKNaqJCYbpue1R0/FIepM7PiGzg1SUQCnO4hpiFL8X9yMS6RR+dDc+xglgp2iAg4Ia+xxFWsSse/B3PHvL+Fq2yuIH5N3JM+NP7gskTZA/wqOTBlpbu7aOqOzscHovgJKEzxkxVgO0wGjgi7Ac2FA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nikolai!

On 12/13/26 12:56 AM, ndokutovich@gmail.com wrote:
> Hi Sarthak,
> 
> I applied the 12-patch series on 4ec72f133408 (mainline, after
> v7.4-rc6) and tested mremap_test on a kernel with
> CONFIG_USERFAULTFD=n, in a 4 GiB guest:
> 
>   mainline:            not ok 26 mremap move multiple invalid vmas
>   with the series:     ok 26 # SKIP mremap move multiple invalid vmas - missing uffd
> 
> That is the only behavior change I observed.

Thanks for testing. Do you want me to add a Tested-by tag here from your
side or not, since you haven't added one?

> 
> I see 05/12 already carries David's Acked-by, so the only thing this
> adds is the before/after on a kernel without userfaultfd.
> 
> Thanks,
> Nikolai Dokutovich

