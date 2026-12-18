Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEFF2606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lf5qiOew
Received: by kanga.kvack.org (Postfix)
	id D58616B0631; Fri, 18 Dec 2026 14:53:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D2F4D6B066B; Fri, 18 Dec 2026 14:53:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C46256B066D; Fri, 18 Dec 2026 14:53:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5F3266B0631
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:53:09 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D88E91608E2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:53:08 +0000 (UTC)
X-FDA: 85558152456.04.7DDBE5F
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	by imf09.hostedemail.com (Postfix) with ESMTP id E53E314001A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:53:06 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lf5qiOew;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of ackerleytng@google.com designates 209.85.219.52 as permitted sender) smtp.mailfrom=ackerleytng@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797623587;
	b=PsJ7PDsZay8cQ01dc9CsNalAgm64bbIXWQC0OaQIrhAf+Z13GOGsoxsCVBG12hiYX6ZKRx
	7pRnOUd6ugyUf/FUCxgu6nm09+IZKgBlr91/cwLjE5hzeMzBYdvRgkiOnbFJ4jVoMYzRUO
	eQEdnVhVm0G/f1OUxarjcrsCetaMHwU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623587;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
	b=x64TJQ5b7dwpqzTd2RtOR5kyWJyG+UVMPzv/3IckbHs9dkWJoAiGidHIQlRW7OTl1to+e/
	lEsXnpiUGITziRiOA5cZP2TAE1wCF5MtrxveO5kbl/fuErm4CuM8j9pjlPftGb/0PAWybL
	kPevH8SczXC1haKkIvWf9kxzpL/snmU=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lf5qiOew;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of ackerleytng@google.com designates 209.85.219.52 as permitted sender) smtp.mailfrom=ackerleytng@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-923e8083cc7so18002106d6.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:53:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797623586; cv=none;
        d=google.com; s=arc-20260327;
        b=k7IAPwTYzdJySdAtdZ2H3rQqzXygWQDjSqGjGxsnKMW3O62CnlhZU8x4os77aW8Dce
         W/Vdm4HQAz1FBshaKxcF/u9XpOFAPlcLDcrs1MnHfUsgelpOhbi7BE1x+sbhb7rQukJ3
         AGkvm5MgN8Sz5p82xltWlpCPlTRMPc4L9Zw659wiQm3CKETdt2VxXCL8wduBE/MP6Z3X
         Qcv/WEbhOvayz1kcqUyROAFBLx+JcE8fpzvHeA1meHFmlJruj5OvCT2RWsFAyvy5Uovv
         I9+/ZYjHKCdVqTqu3FimGCOI/QrIvEgyX+EL8KZ4nEFoTciuRqelI2eUDExE+kgF6Eyb
         +KmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
        fh=KjpfhWHsZ2ZXqIMEC11ob+oVP3h1JnlJuEyv7iHbGKI=;
        b=HkQJ6yZTp3nvE3gXkA3oCx25K75x9J/qqcj4OKbAq/JEnTJ6nenA+VSH3r6Xs1fX8s
         nCY8HV4XkMktADA0eCKHk39lMzSYY2n7J5G9G9kFxPIpsh6yw6SM04N+exOgSxCjl9D7
         O1qJ6X2I05qC2Qolbzau8+oCa8IeLyfDs3e8p2SIsGraE8OPS6gLtbV8nwnT7T+3Qaf7
         fZ8qwwcmHNjMis6aR3JBVkQo2rLX5/0fxEIpuSwhrXhs9tybYaaq47VZzLVBSMzBL7n0
         H47bMhYvzjzeA9OTtFnwAej5Dce2ILAgkr4ERsZSLALcNpoUW6YqZFtxElTn8JuMYJQu
         0GVw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797623586; x=1798228386; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
        b=lf5qiOewwmmU8FAlCGvL8MAWU4kU2yLSWuGEeRNGa7Vaxkz4DM7Z6t9LmaqdscSEcl
         kDIAIXbOwoT1yQWGlGnR6LxK+Ub+m6ftTYDWI2fRnm+Cae7QULgRj/wFIgexUmoV87Ak
         LQ1Hjip5MzQ6dDnxFafq3/zkCSfUHnRO7NqvXd4EfkQwKTYn4q9p7NaxXWr8vIjt6AFw
         trJTFK7roPhLsNVm0dGmswd+X5y1Kq3I1ZBUbALLNakE1iI7jeiQ59U8kwfmqGH/K3nF
         liwcL7CnvptmfdBaWrXf78nEuJZPi4Hxkt1OIUphsOObKuP2LaJjreQVAZEJHXUDr+yp
         y6TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623586; x=1798228386;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DR1BtXMkFBvlkFMM39mn6D+lt2Vy04858+sDPBBy/Ic=;
        b=U1Uzwbco/L/EEjF6Y6IO8ERhfn1QoX74M2qOEUBWSgovuJRfDU6ROAJuyZW4Lmg5bC
         73LjqK04O5aPRI4n2APLO4BQwmSiMTB4p5GUssLqpGRMbOOj6wmE3quf0QNY6MlJeY1M
         ztI9z/NULxo9TL5s9alqLRnEe8UgK3CFP4xszNT5BQJTWpi0mb9dsYMIy4XUFNgb0w7X
         eUeKzGGYQ+NpzxkjntvP8QXyBfahzjKLin6OIPLZ4dR3OiSX0UCbyI6p96XQ2RiFP98y
         2vA1M6whu004xLOCi0ZUdADJcfayCgLCYMMjhzKpkNOdKFt0sydnDb7pkAmbfdX7Bld2
         Mu0A==
X-Gm-Message-State: AB4q+uEICyEA416jDJwgwNkjc89T8C009njyzykWkz7T1llg9YZfwjV9
	T8h0MQkNxL0qi0fxP/IK1EVWmBFsa1fzX07RBlkEriWXnd9oMIolmNIq3ZfulgqcvO6CxPc3IQQ
	G2BciuvnGGE8amit2c6m4rTQ4QKR1kpuUW5JilN0HBbP8/j9mvaHjMoGT
X-Gm-Gg: AZFdTZew4Unt3JTxye/4NZIuCQErAqFlFVIvWrAaRQ00O4ExvhCXE4wUueFOYFi1bJZ
	NkUOQHhQvFgYoz0lFy+PQSTkom7Yt7N+yzi83oS30Li9xDodyOOvleqyWT4ENdkfjsksaPgY6sH
	pxIH+9bh824WTm3FAsp1VydNEfzMpYcOglVJbvcaY17gz8ceHHhT9G54hsQHR8EKXCFZMfIXXF/
	t75W0I2IbUQ+IqZ/ut9T7xfycP5hEALRFmSTxGevRAgeT84z9ey/qcKeoPpU/L5Vt+LGruAXsLH
	by0rkVDBgLS54DMd/t1YX3hjF3veyOb+Rgn5AoAfEdHhZyEtlKEEWJinV789tsACqTTS5hpPG5C
	a9vnfF0M5QDiVOyj8WVq58Iyxy/lBC+2PQaIapUsY2OJrCc3nBzuORNsaC6mv14aDVyatp3jw1D
	aUjMbpjvN6PhTpoemWZfHOW+PcTxg46pOYiNBtathf8LKU
X-Received: by 2002:a05:6214:5913:b0:921:69ec:ebb1 with SMTP id
 6a1803df08f44-9246044a5aemr59897586d6.12.1797623585272; Fri, 18 Dec 2026
 11:53:05 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:53:04 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <d3326f16-8703-496b-bd98-30c30bc28ed4@gmail.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com> <d3326f16-8703-496b-bd98-30c30bc28ed4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:53:04 -0800
X-Gm-Features: Aa3M54rq6GyVmhWFa5ek2Rl1qplzP3LoWNN6v6Q9Sqwf4oftX3sGufSsk9Am9HM
Message-ID: <CAEvNRgGM8o2s8xrvzQH6tp_CsvRV4ue_ywfMJ8YxrCXRDcCR0Q@mail.gmail.com>
Subject: Re: [PATCH RFC 21/21] selftests/mm: add shared unreserved allocation
 rollback HugeTLB test
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
	Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, Gregory Price <gourry@gourry.net>, 
	Hanxiang Xu <xuhx@hust.edu.cn>, Hongfu Li <lihongfu@kylinos.cn>, 
	Jianyue Wu <wujianyue000@gmail.com>, Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
	Josef Bacik <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Kaitao Cheng <kaitao.cheng@linux.dev>, Karl Mehltretter <kmehltretter@gmail.com>, 
	Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
	Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
	Zhao Li <enderaoelyther@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 1abdaypbbt618o4b9ijb7hockeuuuxhu
X-Rspamd-Queue-Id: E53E314001A
X-HE-Tag: 1797623586-921796
X-HE-Meta: U2FsdGVkX19lXqR/TUNC167eal9PWv7A4tLBwDeA4J2QVuwNU+ZFZbn1iJm20xi/LMiYdhEO9yfFzXsGnTrseEiY7GOOr7W4u1AR3FxM5lFqnHDU1czFStYhGakVUh3Nl3E2tUz/whRbK9DbCUq8d9bmOAk9OwicgkihOsxq5Fj50qldjA/JzFpy813jfafILUbYVxF1CvwbOv4pujBscQNAxHMuUlIfnvaJpDHKXivz3usNOCDnrXLusKhzBkwKT5N8guI6+99K0fA1VOsAu7FgBtLVAEJeAc6g1nnytjgcn8raOtDRvo71jNfbh5X7biiw7NEnxvVnWQgQn+X6C52qI2uXJliU4Yvxj5d9AYLFrDciRc/FGSW86niMqvmCw9oPuUymutZuG9ekHO/OJvIatFMTzPjA4FMwgrluwZp4MP8PvZZjGRxZfW1aruXK/Mbg4If3zU6HFft9GAOMJw7Lidv5LsOp/YIwhm42ueIa7+hrCzlv1UxJFDReihWEaSDCHFq3eRoddL84tUZY6yIh+OCzJbpNRZs8kam6hsZ/XzgNt402GaNf/+0ZHh/Grom8tg4U/ELq74XiTfMHtF39uOWf7lm0ez7ooWSmSD9sF/w12lUcSU3OWMM498xuZDCMibJp2NQVE9mHkl+TxpNQAWQiWefyfUDkbZ9tV0I0T2D5sd6ZnCI8+GuIoYElNnYHeN+pGYkM6beEmgyRSMsFyaUR85MxQJN45XuPBwxAsbJ+75cHcXKv29EAfus2dpWvtvIdZg+Zy2qrSjWpBTr+F45711YfIQDDySNIJpltjO4Ck/VkQZlrUI4IWrJp0SYUL6iY+LFCeHHVU2uOPEZbIWewDCXeCxImn7qTRnma0gMbbABzVb2FS8nQTZVlxx6bETI9sLoKSB2jL0vpiiJhSvwR66XRdhYrUTwadZbz6u6TnjPUZs7dvd5kMgZuDeJV88ZcP+KNwXTPVnk
 HBEBHtkU
 lImZEfKjU+hoPmQSfpwm2u9PqkremKhw6kSCY5rumJghidMja3edm5DOIHmIL4BAi8GLKMS5O+6nTtGWpBhXRn5Ki0ViLqI03/4H6mkqgbQEaqfQjjjAl1O5Gz9ALe8SEtNMO7ViwCK7LDp5SxYN01zw+hroA9dNNd+nvR+tZojwYsWHmjTGvoZJ6LBd7422cp8yygAoJshVcbUCGpQUKCLwnzZnq4QauulMPFAktIbrmiRqDKqGjksRFCMNQ8b8KNNuS/Ftfa6DN//H5AklIgHxMF2//u7i+UKUHmewLH2kay0a13ySw4+fH7mQlcRQX1eyMgp+27eBOTN+qmPCvHPHPwJT9wW34ouVlvdz6IkNYL6MuCAXUbGYd3pYVaUG7b+953WKiA+klyXto77idP0MjA7QpqFebGcg9nCRObQqPm0av/bYCT2pyaETCsHwG1jm8Uxk1SkshdsRBeXnAhcrN5JMGq6jy+BzRaU/1GscuupKG7EXZN8FmuUxXw09KGLuEsdxlh+xXr0bED6p/uYY3wUelu3J/Askc0kFMXCjhwcGUJkjRKefkt8kJDoeZ3JHKmjWC0IWLeanvgdfa7wg8aWM5xZ2quHwT8RC/mHt9iLA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Jose A. Perez de Azpillaga" <azpijr@gmail.com> writes:

> On 12/14/26 3:56 AM, Ackerley Tng via B4 Relay wrote:
>> From: Ackerley Tng <ackerleytng@google.com>
>>
>> When an unreserved shared mapping allocates a hugepage using a subpool
>> minimum reservation and then fails before instantiating the page, the
>> error path removes the reservation map entry while leaving the
>> restore-reserve flag set on the folio. Freeing the folio then
>> increments the global reservation count without returning the page to
>> the subpool, draining subpool minimum reserves and leaking subpool
>> usage and global reservations that survive unmount.
>
> if I'm not wrong, with the flag set the entry stays in the reserve map,
> and truncation gives it back to the subpool, so nothing survives unmount.
>
> [snip]
>
>> +	nr_rollbacks = variant->min_hpages > 0 ? variant->min_hpages : 1;
>> +	for (i = 0; i < nr_rollbacks; i++) {
>> +		uffd_copy.dst = (unsigned long)addr;
>
> all the copies hit the same index, so the floor never drains and
> min_only passes even without David's fix.
>
> maybe use a different index each time, min_hpages + 1 of them?
>

You're entirely, right, thanks for your review!

Even after hitting multiple indices, min_only still passes because with
min_only, statfs always returns -1 and doesn't expose the subpool's
used_hpages state (which is what caught the error for the min_and_max
case).

I'll be adding an additional allocation so that we can use the global
reservation count to expose the accounting error.

I'll hold back on sending out the new revision for now to get more
reviews and opinions on the direction. :)

Also, actually imo this test is a little too dependent on uffd to
exercise something deep within the kernel, I think we should probably
use a kunit test.

That would require more refactoring of the kernel and the accounting,
which is perhaps the next phase.

I'm thinking to use this test to check the process of refactoring
HugeTLB accounting, then as part of that refactoring, also make it
testable from ground up.

> --
> cheers,
> jose a. p-a

