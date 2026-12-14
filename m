Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5618606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6PNPbkJ
Received: by kanga.kvack.org (Postfix)
	id 6B9E06B05B8; Mon, 14 Dec 2026 11:37:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6522C6B05B9; Mon, 14 Dec 2026 11:37:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 566BF6B05BA; Mon, 14 Dec 2026 11:37:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1604E6B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:37:33 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 626801A0449
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:37:33 +0000 (UTC)
X-FDA: 85543144386.24.092C8D1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id A05578001F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:37:31 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z6PNPbkJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266251;
	b=a6Rk3qWVgBBhAYDXztbAAdT/GRspf4hzy+29EkryMRUuVLdzWxlvtqMsESrKOf4WgAAgX9
	EBK496qAq1Wt6jGe22oRht9hlwGqxDb+3MzKhl9tm4Ee3uaIqvoUXzU5MFzZuKO9g1/Pty
	xz7L8et7UfjSDr9KTtGHOjvO21rADeM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266251;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FqKqw1ofXUawONwUiO8OpDITIZVNV3Y5itC/t/ArIaY=;
	b=eaaw9C1MaXWIQhuR4g9MRl5pZxPU8f9Miv3uhTg4BSuhUemBoMiX3gMSfZ5pJSfGRdU+Lm
	s1J5Wl8jyO/d//x0j7Y1+U7jRyX0HrMZaeQ58Wrfc7h4g5roTWrgtdKczM/uguERVtb84/
	Zjv3kXNmderDaO+NcS58vlhV9aOF6zc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z6PNPbkJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B40C61DAA;
	Mon, 14 Dec 2026 16:37:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06E0E1F00936;
	Mon, 14 Dec 2026 16:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266250;
	bh=FqKqw1ofXUawONwUiO8OpDITIZVNV3Y5itC/t/ArIaY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Z6PNPbkJVuCEAaXQuGH34HLKqUL45w7gKlZKOd+77pxvd9EyP1+zEm1AZVHsKEHj2
	 3KacWOTLDEtANgufiQr0DmPY/JBef7x3WzHePCFYciZLk6DoRdXxPsdyj+ZZt61ket
	 mVrcTNteKKbx7RXw/XPKTNLbGeDqH69LMMXABjL8c2+lJ9hg3/N8jR1mwWle/k0h31
	 aoUZSvX07JfGaYCWkIae392H1MZmuTwtuQFH8xYkHNuuO9+yssbKWezLYoedI8R74Y
	 /3jwUE96PdNi/ocmIPW+4uuhQG8Ap8B1zk2OMS6i53VS1PY9C5lBLzhI+GIOvOSlBj
	 xb7GCj7GpORVw==
Message-ID: <381ad59f-fe30-4889-8267-13d25af2d0fa@kernel.org>
Date: Mon, 14 Dec 2026 17:37:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] mm/vma: do not drop the RCU read lock in
 vma_start_read()
To: Suren Baghdasaryan <surenb@google.com>, akpm@linux-foundation.org
Cc: ljs@kernel.org, liam@infradead.org, vbabka@kernel.org,
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org,
 mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org,
 wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org,
 ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org,
 jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
References: <20261214022125.150073-1-surenb@google.com>
 <20261214022125.150073-2-surenb@google.com>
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
In-Reply-To: <20261214022125.150073-2-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nxph4nhtr43q1y6a6e4za3ufa3p7rpxq
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A05578001F
X-HE-Tag: 1797266251-240782
X-HE-Meta: U2FsdGVkX1+HnbuubIWi4arMNlxS8VdzAQXc2HWZ47osu554ag1LedU7NFI2hNQ0TddNG2kHSOQCbHQODN43WVHxlyQK6tfRHnlK4gqA1URf8FCJ/Kv/slS/3nLK2oqU6m6QY73UYzmN6+sdrEXX+TWWJ+UkEHlZQYV5DXjciaPfL+xg8ynoxGOvWriPEhEWB0fljiHffzE9BFtmyZATGjih1/C5ySn2aY0buY56wFrkLZSKF+QBSms51kVoaIOaCliWRopCWZt255xuFfQdRYWOcWTSPWemcRSGQJKqmsr/jFChf5k7hFvvul9U0UwvzzbT5Va7x2SgdGDTY2fN1hSxiR9Q7lOwD1TT0EDy3pM6g4R1RKrqvh2BAm0CE8XqnL5BPrv5KPPS+gyx8reMF73f7b91/7uHybWeM2f/8s+BFa7olKKCKll1orZ+wcY3vtesLhOKgdsE3eq4vzysiFn2QMYTPrCpTG+lsNbNdWzLPYHfYPl9LS18YMN5G+qkVdF2tJXjn4LLRaXUW8nkrXtwxVD1WEupGA+LhunLawl0s8+KSGebYH63XN3SjsgIzskI0rBJtAZND4enXmX7WpIjINCUcWRDxAVAO80HCj3ASXxDhu7S0/SV0SniuTTYOy1TCJg7q5+lkz9DiK5hOgP25PyGpfDIw7FN5rx07mzPYQxnXyQISOlRwE6d+lzyGQgqeAAMfRfX6mK4Iq/e5412GNlJ3/X81K9G5YBzCCeHtoVkYgLudWjYJwh+tOsCnjRksOi/GRuh5fzqIZMVGYu8xpzKFo8QHlsfmDg0peesmMy8rCBLBahlaohlOmY0xsbbTSWAxLzln3WlWUr/8TnlHTWIxgUnwctnI3QTORdWTMKJ7OXd5xHWsp+MIYNH3mzgmmkdjwgkgpNPcY7TCbE+zYPD68v98/hr1gyEghpCVbsIFfyXRLDNBdmZX8K2fqOcnLbnT5l5fyCxrAe
 pR7bF9L2
 Z4Di778L3l9KRGShaldJCt3Go5sFZnpZnD/VNELjK0rPzOwwyYed7VO9pUuUz+/DtMpnT3VzFasbx3Ut38vFI2rS6fsS4Fkkrxxz44kBdwPxrm7PYl577MP/7qLRnrOcJlRj6rVlYQ+jNAf8oM0Um5dT+PsCPAl29lq2JoKAmi1Ro27ZCCh+KpnFkSdv7k2adfSMR4Cwtt1xXzLppFCnZGwTcwq0ju8j6KPJkR3vu9cnXvo3lrXlp9InIWEm5kTZIBsnaLpZpsG9wZSo8qYNsIQgh/PdHbUeQuROJv39aizXru+yJXEj9Mp1xGg9DXNLjD5GXwXyIuUQ95vXvJMkH2LzTuNtvOn1P9Xgga6ft2uHUx5Ob55kS7McEJoHXClAWRqlk4WktnigaqcKA/tG6cHy8FwAW+BVr0Bi/7yej95COT9yd7FnT3vaGE4QYE5aW5ZIFGB1PzDqwmo1bGFrCeAPPQJfmWBPDbggm9f6CXc/IuLL6EcRzVN7+bVYr0XRfZY0UjtG8tpqzfcwnf1Y18EQV2r3f7gqMUHaHteVIgDKvLfvEc+4gUPe04Inad8O0Rn1RgDt217W89ovhKhdoYU1lUcJLG9vdDYuyV4MoexWljCI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 03:21, Suren Baghdasaryan wrote:
> vma_start_read() must be called with the RCU read lock held, but it
> releases that lock if it fails to lock the VMA. Callers therefore
> have to track whether they are still inside an RCU read-side critical
> section depending on the return value, and the two callers compensate
> in different ways: lock_vma_under_rcu() drops the RCU lock only on
> success, while lock_next_vma() has to re-acquire it before retrying a
> detached VMA.
> 
> The RCU lock was dropped on failure by commit 0b16f8bed19c ("mm: change
> vma_start_read() to drop RCU lock on failure") because mmdrop() had to be
> called outside of the RCU read-side critical section. In the current
> code, the mm is dropped via mmdrop_async(), so this is no longer needed.
> 
> Make vma_start_read() always keep the RCU read lock locked. This makes
> the locking simpler. Simplify its users.
> 
> No functional change intended.
> 
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> ---

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

