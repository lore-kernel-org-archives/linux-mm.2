Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23881606A335
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxBadpgl
Received: by kanga.kvack.org (Postfix)
	id 4C4A36B0798; Thu, 10 Dec 2026 06:37:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 474AE6B0799; Thu, 10 Dec 2026 06:37:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3638F6B079A; Thu, 10 Dec 2026 06:37:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0FCB06B0798
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:37:10 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4F37EA82A7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:37:09 +0000 (UTC)
X-FDA: 85527872178.06.CEDF6B1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 8B6A1180014
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:37:07 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cxBadpgl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796902627;
	b=xLybPEHZOcFC1RE3f3eRWwRnNzXyKVov7/qws3OVVlkq+zk/stQheWVWLmPrxub1fc9pga
	2gT+EoQEEY8NriBpTibzpkRZbsLpSSpHsgr/KS6zRDCvpmMBgzFtqBj6eOuNHflPvOWw9Q
	gusNE6xPlCO/CuH36mGfe9RtUN5RY9c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796902627;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3imEYTjyiwZSfpJSS3sSvxja4t3wAAhh5WDOwGaHDYc=;
	b=Qd1hmaR3bg7Fjw7XAZsVwvhFSrrR2OAT6ccUvcmc/LRpGszghstaJggmJDyAit4hupKRp3
	YsdYPJJpGEYBqv10WCOXI9eUwIBc4d+2xCg43FTtc44eotYYO6T/7CzCVhBcfkCzJU4Yeu
	LMmEiswrVQID/Dfj8WpYoKg4qr77PCg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cxBadpgl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E7A1360A65;
	Thu, 10 Dec 2026 11:37:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5D041F00936;
	Thu, 10 Dec 2026 11:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902626;
	bh=3imEYTjyiwZSfpJSS3sSvxja4t3wAAhh5WDOwGaHDYc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cxBadpgllQg4eL6IIIvjwuGisLjkgpogrlSQyO+Ne374fmua1W9i3gRED1/EuWqbq
	 lD0yybrm5G5lNjAOrb8pXWYoDVmF6TkWkda4lJk7bFoy97Uxv3rSTqPnXQliSQAP37
	 4a4F3z3YZz+xIxEBoAEpNvejvQIFYULfmic0+Jr619rrmqw1hDbJbHlx+htQlzLbuR
	 4irncsE4OlwtHrRlZMPuo1pT0zgHwRMxfCyp5HvcXRH2rXIv1xZRf/gazQm5JMESCx
	 n58wG0S9undCZZ9ebtnNEdYxwYgPDAALM5pCPU8jxAYgPyN1rYhFti37/FScLWeyEy
	 tKH/o65v2zTIQ==
Message-ID: <7ea683d8-7286-4c68-9184-34cff78dc0ed@kernel.org>
Date: Thu, 10 Dec 2026 12:37:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] mm/ksm: use checksum to speed up page comparison
To: Vladimir Vdovin <deliran@verdict.gg>
Cc: akpm@linux-foundation.org, chengming.zhou@linux.dev,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, pedrodemargomes@gmail.com,
 xu.xin16@zte.com.cn
References: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
 <20261210101704.54507-1-deliran@verdict.gg>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <20261210101704.54507-1-deliran@verdict.gg>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 8B6A1180014
X-Stat-Signature: oyap5m83rx14u3tj9aat5zq7qm7sf8i1
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796902627-891738
X-HE-Meta: U2FsdGVkX19Q+yICZxjPY0Ro/wC+HnvPs0Ao+m5ojeHmnUzfSMuLi+U468o/1DeOYuaojancj+RLt0dIsB1u5K9oxerXSNQxO6KKP502Aeehwbtm6/tbuI+TRe0PbzTttK1M7YmyBSRCZaLlFYR7UsNZWAl5lT/rmRmwTmb8QZY4R2i2+VV33Vif3HxVE6SkO+dZsrzD8RToboUEnUeJxHJZHiZCtFdu+k1TzMotumsXP/7xR/q42L3G+4bgZyieE1jasCTx+C/NyYP9Uh4wN4UHl7bQw0eDa2X4svSz8QPRKBP6P/0RdAAXEEJfAes1xesFekR4kZDzdj1Fa3SPySs25ncaLwFXSEB7ddYxXRMGbhbFoajuz9kdsQbfi52GQhfE06RhGlSYylgTK5jNWn9nnRCJewniL2Fu5fMi1mk2LSizakaM6yfDVMjjMdx6Z1GzLkXycHYYA5e9bAmJJuwRPAnh4+gtpX006mqsXlP86Pe7fIIGMKMkphbk/iJw7opabu9wUM7P9e6aFbfP43ufESZG38+JDHOYSnVOW8QsM9Ul6/gkxVIYp8nUmZWQWERplQPPsHx9qZ4ayNHpuR7+LmTW4opZBIilqp/qWZPgleJofmCB6zZmyFWGXyxuirBrChtJ/3lbdaatAwzRApxk0kYeWqA7NBb5ak8OPWpTq4PQ2hHxb0sZm/9PXgYzTKOyOtrUtyYEIK2QNsJjK1W6bJjyLcUkOldmhTVGOPxyeSb41YNEkg6BExXJKuw10GF6kdeGdF20EKGX3IED2ubx9srKsDffZ7as6iCk935kgdS/OUA7trkjrNuE+bL9vcJvJnsIqv6RHttWcjECuQlYzZehmqH9sMzxa3znUVvJ+8lvBJdBZ6zkqfFb5EJnOLv4Eb0+F6kg18nev6cqgI1z0ulww6GYPaU2vlBXn0Uu2Vz7RGgrtIgtrfdVXzQBV26b2m1rICbNv6ymKFC
 fFjpcaai
 LNBf4V0tv4V3zYUcRomJTMdJcnUcDl/bNCgHqWSas5obSg/wGeTjikuQHt4RgUBDrpVSKaOfHQ7kyNZT9pszbt2QKVx8fgiD/vaHTw1eynXz4zxVoPdmbSf42u/obeebQBZTi29ijYWfhBpIfXkIhMvO75moPJhCKaJ7rBd6ilO/32RZL1iV+e4suBm5Pr+tj4klXW+YrbT7LMss7nCZqRgblNVhjojeoly2HLA3xre3g9b9/c24++++1CTTD1SpVLTWI+ZM9Pb2Z8+n5zKrPA1Trn86XYROEzAsChICwOG7PM++QLq7a+3Ykt9fH/gWeQSmblkSM2QKYqvkzKSikO8JV26Rfw/4yB+dNyc5ny+o/5DirKLb25B4z0AK6YaIrargKd/WydY8Th+9yx79NixBM4NOVzy6JuFNHuUGWLZfAiR+lQMPAMJg/iTfBW2wdmxPMWID2r5/pYvQjkj2mCV4w6BSp/LYiVkHq7PO2vBjlLXI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 11:17, Vladimir Vdovin wrote:
> Hi Pedro, David,
> 
> David asked whether the lookup cost matters with realistic scan settings.
> I'm not really sure how representative my setup is, but here are my
> results.

That's my fear: "ksmd CPU seconds per million pages"

-- 
Cheers,

David

