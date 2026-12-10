Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C80C4606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdQmtB/A
Received: by kanga.kvack.org (Postfix)
	id EC2D76B0830; Thu, 10 Dec 2026 08:11:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E73C86B0831; Thu, 10 Dec 2026 08:11:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D62376B0832; Thu, 10 Dec 2026 08:11:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 698C66B0830
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:11:41 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0787F8070E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:11:41 +0000 (UTC)
X-FDA: 85528110402.19.6B6DA41
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 102F72000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:11:38 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hdQmtB/A";
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796908299;
	b=OfpMZ/bSGJtlyMTwzS59y5VRXYRTmHMLU98nxehAoFcTm/zOXKOLJLnIDGy9qHJ+2l090q
	UiBBfvvtdvuKgXdYENgJ/bMY9KWTUjMOaPi2DcC2mAzs1jLdlywk2az4SVN5f7BF0RAx5x
	Bx4fAYxmDc4IXXkn40Ce9Wvf46H+vaQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796908299;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WYFWIaqJqMx6hrcnJo6WxJHdJytEhfb383woT/2m9l0=;
	b=PA/VAF9i/70hnwITD0ikWLTJKggFNPQu96oJkaatdVOiMOGo4XwOT3yPIwZR7brwo7+8WB
	W7YbRCpTWgw2q6ZqlB5ub2ZLdx3K74GCVE6li+q3WI8iSptQLXd5v8mojUyUUEMNZ5QTNG
	tXzdoBle5wbtCme8eAqPo2AvvG1TenA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hdQmtB/A";
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4534A61169;
	Thu, 10 Dec 2026 13:11:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6982F1F0092B;
	Thu, 10 Dec 2026 13:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908298;
	bh=WYFWIaqJqMx6hrcnJo6WxJHdJytEhfb383woT/2m9l0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hdQmtB/AMpEAGTeIrdDa54FPyRCtdTzDE3VQJFJmkF2UykE8pmEtrf4DBZuSED3Ct
	 1VNWYhitmhONlnw8LZo83NN3Oqc8/Wi6bwCS1+bvA/tpqwbGGYFR54KmSG3S0Me6z9
	 dnlxuRlYV82vEpBt1GfVn/GjssjPaxfRyIbkLknNIU0WklPIFuO9G4uzNVUx+O7TqU
	 uaENT/QYDzA0PRmLoc99wr+MIi1aZiHksVcxnSkr/E06Nkp4QGsLXFY0yzrV6ze/ag
	 lfe4UNXDIOakW8Sii1QGyFcTKs1F5R5unr/J07dY9mXeq/QvydpgF4HQtynykNwk3p
	 Q5pKuPAgpRmzg==
Message-ID: <d9d380d2-459c-42e9-b0fe-7183f9674a3c@kernel.org>
Date: Thu, 10 Dec 2026 14:11:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/selftests: add a test for mempolicy
To: Joshua Hahn <joshua.hahnjy@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Krush Chavan <krushchavan@outlook.com>
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>,
 Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, kernel-team@meta.com
References: <20261210130042.3674640-1-joshua.hahnjy@gmail.com>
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
In-Reply-To: <20261210130042.3674640-1-joshua.hahnjy@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 102F72000E
X-Rspam-User:
X-Stat-Signature: 6376mfq53tckn4s9few96xsue6jpdre7
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796908298-230273
X-HE-Meta: U2FsdGVkX1+wCkQkJUrRs2gVwIVf4NaiTf5RF0KYgC99LLvzCyplVNTAgWRDf+MXzxXc2w6m7WNn2gixQiclJVs1YvtSge/ra/fukbEKB5Trzl9RxeAf4k/sUHWD9awFWkto/+3vHDjOtIhB5OAtCBI4NSP11I5qVM2i0kfxQ+DBB6tVmftWa6qOyWjJBmh1yGedl6sFCCTEYljs1zT4pD+2Wf4G+KDxQzvB4sWNtkh2k5/sXWn7ojqkz8Es9ZmxkQr0VPdlEH7itFg/+Z+r9byVhhYLXrK5sr1lNKm38PtuRmCIHwQTYRBgOlDYdH/0a8Ftx4IWlhRu/HT8e5GLCz5fg2DiS9BjIUgI5TD1fn2NRhRddD6gWD/SY33VHUC/MX9VmprckVTh5NGAI+lcteDGl4lZafZSmnRVU6M1hjCOpbH8oapVXyda9+5QEq2wLwxqRsYMgt44U8LjYtYm29qm/umHTluuTiqzxgHCMrO58tCYlUTKc2ksoiQEXduTAa1avsN1wTMxcustrSwjSxNdOxq9+yaKLKRcl+0r9o2I9Bs3YTtQGu7nmd1SJw0gAPSki7CkYghIhJ0EXWRKppEH9kPY9aNPmymk8/RsFyjqvBGVW3C4Qj8vMM4Y3gYfDuWcOEymP8h6ifsNFoKa5Uvsj4Pvp7xM096vvD9RNpIbbChGzHq+KAtujLZ6sUXvfUHnkC64HnqyVWgipKaAcUb3hIJnCoOkKho55okUUDTnmUdqLfH0qMboQxVViWqfRIrhFlBn2PCcxO7p5kYwdBLFfr90NY/YFgHt9rVzWIiM5fJ4es20M+16deFMYbCu2m9zdJkVrTTQgI7WZbNWG2Bnd8DL/TE2sWaiQLbd3wfiqqlcOgjDoUJdoKBuejzpiF3f7abUpDyVYoBLd9u7LiH7JKxl/B0SqskHhyqn8oYeB2lMggnkrtTCqr9vG6zF4GjlAaBKfGXQqi3k9lX
 +wPptdDL
 kGOnrlPuEuaOcPdA5ShJR94M8hq2jb+bMXHKiEXgZOOh/VFpYGylz40YwXso/aHa2ly/oUUELVi/PBS4hiOKwPArlSPzSjtPinX1dydKClljv2UQtjnmwm/1g8O+Zh7I3SRMzjrAvPyxHGQxtvQgQFgGEIS47WmUWyOG5nXZSseg+XUuZnq3N8V/A74AGC4dn+nHDo9xnHgZfcwRdg8rLNVNOiIb2i7cElE5ha88dJRz63k4Mt3j19rZHKeUKj0aBK81rNbSBHCjQZS+I+wK1HEEqRT/Wy++uPJ6YxTr7NIy0pPAMtf7IxfXTAQpoeC1YmOi/dtF8woQX7FStf+fd5+joqLuMNqyB330iM9V/OG6LULZCuZXFbcBxxHYFeGo2TWYQqzLT+qwg5sZU3w4srvf6LbJyTIOJBb/dp0LFdPOznHVGq9ZqfQLnQrNnHm9YnqxSXddHIhOsrMPN/pupmuX7nmcEf7fGC66U2PkS0nl+44MqrCyZe4aPBfr90xozK+PPZ7YS7fSyuP3sRtKvFKuLBq3qW651L1zkpBRBfBbnBSJV4LYJOzcPuw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 14:00, Joshua Hahn wrote:
> Krush Chavan recently reported that the mm selftests barely cover
> mm/mempolicy.c. 

Yes, I like that.

I'll wait for detailed review (and will review myself), but this is stuff for 7.6.

-- 
Cheers,

David

