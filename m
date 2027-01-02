Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78BF0606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 12:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Retxcvn3
Received: by kanga.kvack.org (Postfix)
	id 2BE406B00EF; Sat,  2 Jan 2027 07:43:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26F846B05B5; Sat,  2 Jan 2027 07:43:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15E906B05B6; Sat,  2 Jan 2027 07:43:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E71B36B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:43:28 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6F960C0572
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:43:28 +0000 (UTC)
X-FDA: 85611501696.16.FCB139D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id A137418000D
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:43:26 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Retxcvn3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798893806;
	b=oXo76YBjqq7zs3sDEK/Fhwrkw22vowUv3K0aBYQvNWTZeL7jxaeBUgps2cUT3GLFVkW8Gb
	ry4eP3lP+M/XK445vp9z4KQltWl+HiUdXKn5KM5S9ff2pBsvUn81FORCD3vWwJIGDC4n46
	+67kIL4e/UtRTy1WbFjYZ0mtT9AuoxI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798893806;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QOl+F2ehGpxdWB3Wt2aokXMC1D5Q5/RpHIOo4tgvRJY=;
	b=0hepXU2RqleeKY0wxLaTHeOP5j1wkCGOR/+wnwIY+XR4QD8yGRiDxm4KOZR3TvZrGn7bN7
	imHD/Strw879iPxihL3Os8gZwG4yMXNLLP7KLCH7ZkmTQlQGbUjGiMkZgzP4/nJth9U6O/
	r+KhTD55Xm5wZL88KwruKKiFxDHhgr4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Retxcvn3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C26D94433A;
	Sat,  2 Jan 2027 12:43:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525611F000CA;
	Sat,  2 Jan 2027 12:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798893805;
	bh=QOl+F2ehGpxdWB3Wt2aokXMC1D5Q5/RpHIOo4tgvRJY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Retxcvn3bdBYvOlvz/Xa7wgjzCVMVmnLVz/o0tKEdSYN8Rzzn/SEFxjA+9mwK5I/L
	 JGl8LggliBk/klwaIJPDf6V6Stsbkt16R7HfCRP+MpOSCEmJhqzpFj0LH4fnC7/3F2
	 Deu6y5mDB5A+Jf5ZJ1Za0u5olkziVA/nTAJwTsSnIfyOvq2lJOAU6xUtLzZzRQsk3h
	 hXiK9z1GaVTS8GpsAD92JhlQXejmdxjv9r3V1Bdn4GPg8BaBcASKQWzRnTNmCSkWYV
	 hg3oTTdrzLdMLPPgkt8kfDLt7jYiyAE0822T3/uudk8dNbLW65LrvIixzxg1JD+y++
	 qiNqjzIFNPBJw==
Message-ID: <b73fedce-a049-4826-9d46-d3834f87261e@kernel.org>
Date: Sat, 2 Jan 2027 13:43:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] tools/mm/page_owner_sort: fix memory handling bugs
To: topalemirfaruk1@gmail.com, vbabka@kernel.org, akpm@linux-foundation.org,
 hannes@cmpxchg.org
Cc: caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org, audra@redhat.com,
 ziy@nvidia.com, surenb@google.com, mhocko@suse.com,
 brendan.jackman@linux.dev, liam@infradead.org, rppt@kernel.org,
 aquini@redhat.com
References: <20270102-b4-page-owner-sort-fixes-v2-0-98ae62354c64@gmail.com>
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
In-Reply-To: <20270102-b4-page-owner-sort-fixes-v2-0-98ae62354c64@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: g7h6sqaundtfm8pzhyrb1inhuxe4oz6r
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A137418000D
X-HE-Tag: 1798893806-406728
X-HE-Meta: U2FsdGVkX1+YOK797UF9aiDkm2DI2pDKaFZgwOgtBMcFcvUKi2OyLc1KkBqVv0p9u1KmsfZ2s7NcDSBrBXCtwVVFddkQ3lGSRynmo9AUc2pvMpSM90I5o5ddLsi7+3qieRzJFXko45+8mMt+V19ZzU51TOTejulB9IvoxCky5KvUUB+tqiF40fBhAGViYgU+67MP+vY/wwaW20Snmant1j9usT8P3uZYpMooKpp3WPCeAtczOkr5s8J994vLlw0eV6xzw78uMOFm8dWdweFG0QfYtaV/mfDRIsk1zxySI3fxFXnP+om/RKE+n+pRUPg4JhobnyylaJEAle1JS17O7foKaz1uilLsUSg6N15eYuqxThMx70bxhI++1s4zMaJ3dAULoWBdokuTNdgKDTRfIwj3Dutkn+vIyCqsdU/5lNZfF/WjAAPVj2Ou79jaESjJjvNuaQypLyahqLajfDAFAorPdwY3UFr5Q9+Tv84hUTGgTMwvQrHwvL0dSLd+VtucwwLo8jM2R0YXWrNHz8qOZERjiXtTm+KHvGqVM735MiUggzNsXV8J4tHAwPDPN5t27qSc1CVcD/F/bdTGhbWUmLCx4tUMiXUz4uzO/zLWAE+xbrqQ4RVkDMpobc7GTRifCKWrZSP4ZHp0+xGs6fzns72ra5NbACduyjPw8M8fEHR157rA6N8rPMCJgcrj5NWtDdPn68s+fr4ypOfeO2vq38GdvObCUP+sqpN7HidQ+TU3AyzgweuMAfG9N5/JnHf6a2edMYvMKQ0lefzF2m765fWUZDoVjngUPvNWkJCv5t3CBOnU+zVuuKfbdnNyjvxcnEUfgX7Rik7y1rtYHPdPItZH62JiRGTiHRd1H+wl7W7GvrhaaJrufzShgmtohEbUZ3g65IHZN7B3yo9kneb7s9x3/S93Cun/zlMR1A5vuK9Kxlzsl1eCuHFVB1M43rpqX/sLTS30j/mUjWddBwQ
 UHbtgcos
 TKJ8g1Gpdi4K7smORFz54vjsvdfixM6GsTPgQgkF306SIxXlrD9TI12w24idJiJ7m4IPOqHI+P2Cy9oViP0GZToPtM3O9VUjT05jMTL/zEEaarBotEKL3NMiXHcir+nx5kc4NqJ4RJPwOICARdSPuI7w0KpnTVBwDnaljuFqQtTBN9RgjCZTu3pSTXZxwh4rw9FXVdXJeqN2IkIL6aAm3U/35NWrcA0TrD87sc20dzfH5GXBXafxrqNmmijGWAqOvLvCdUWFOdLMCuL9Vf52J30nyNwni91rg6KkXa8at9XdbL96NgGM+Q2o533jfFMb/fvgRgf1Xv8SeoLdsYzqyVLC2FzjG+Wzi+/USqRQhXgZviHl819VQdAgNW2IzxR4BbFdGJXU2HJSuuwl3WUt0ozMRq/p/9OKA43eSXC+666y/crJVrPgDYwsWp846V1JX2SmtS2HUlTfIlDOfrzDswW+DmEBkRntmpEHf+fMXeTTvaG+DCsOItMaIAfoXLqcymNzxQsmZqjfZpYbTpDHmxQr+AMmR2oVAx3DIK+g1fCnGXHPGf5onmnmCJbvs+Es/lIvted5luTxnE+bGxvbLoiaB+yNusalscSIi0NQGb1321zdyUoSZQyAjcoBAd8aVfa5aCgWkX/6BcPX2pgxerrVBCER3kI44gD7TVrFG3sZyhqe1XGvQfXepMQjxiu4dirXu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/2/27 12:45, Emir Faruk Topal via B4 Relay wrote:
> This series contains four fixes for tools/mm/page_owner_sort.c found
> with AddressSanitizer: an out-of-bounds read of non-terminated record
> text, an overlapping copy when stripping timestamps, a read before the
> start of a record in get_allocator(), and the use of stale or
> uninitialized data from ext_buf.
> 
> Signed-off-by: Emir Faruk Topal <linuxgundem@protonmail.com>
> ---
> Changes in v2:
> - Update author and Signed-off-by email address; no code changes.
> v1: https://lore.kernel.org/linux-mm/20270102-b4-page-owner-sort-fixes-v1-0-ba4f7c687623@gmail.com/

Please stop spamming us with this half-baked stuff during the holiday season.

There is absolutely no need to resend this 3 times before you had any feedback
from reviewers+maintainers.

-- 
Cheers,

David

