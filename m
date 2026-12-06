Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0562606A326
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 21:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XjxtX3g1
Received: by kanga.kvack.org (Postfix)
	id 931D76B05B1; Sun,  6 Dec 2026 16:55:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E1B36B05B4; Sun,  6 Dec 2026 16:55:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D13D6B05B6; Sun,  6 Dec 2026 16:55:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5A54A6B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:55:22 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B6D0B80844
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:55:21 +0000 (UTC)
X-FDA: 85514914842.13.ADDBE6B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id EF3FE180003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:55:19 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=XjxtX3g1;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796594120;
	b=V0Zfiz0u3Bkc2WAtNPLVqC1HFKVRmIBInN+y8b6NSfRLJDfjx7J5Bx8SrJmT+GW+iIPK/A
	LnagjKsyCy4UOFePmHdD9JX08xKI8LBDpkCgj9AbfcC7B4a0dwFiz8zYjW6P0w5umLzbWB
	16el/joTT1pa/Djape3Ho6uPy8wtGPk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796594120;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RjjUsjINJMLDa2HqwUFudPxV3ctnTXk4KWmQrOgug7A=;
	b=kr7+kaW24wHyLg4g3ehIlJ8dID0KM7K7rJxQAIJeNnF3QWkDOGMeVKW11XfKRSF8YOFefJ
	EkKenrLH3mvpM7RaRWh55/D7ah0ZMBRYBjzAtDnZoRE6qdvry1KYuw6fReZZLAzXK4YfvS
	0WFDTad2V7XTzqB+M7tEAFmuqSVgNTk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=XjxtX3g1;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 322DB60F90;
	Sun,  6 Dec 2026 21:55:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02A61F0093B;
	Sun,  6 Dec 2026 21:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796594118;
	bh=RjjUsjINJMLDa2HqwUFudPxV3ctnTXk4KWmQrOgug7A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XjxtX3g1+rGCs1iNJjJCASy28/mAqO5+09VbQdSvzbJ6eE9PLo3wsFInuff+D7U5H
	 7M81A2uAqigXBMt3JP+mYzrzYIMQlt30zPgk7jyTr/i6AMaiYZxOSkZWyIRYDKw4js
	 MkMNPwxi3WrXw59f1ilLXbpeQNNF1aiDkCi0O/9c=
Date: Sun, 6 Dec 2026 13:55:18 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Jingyi Sun <1045704958@qq.com>
Cc: Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/page-writeback: avoid 32-bit truncation of
 balanced_dirty_ratelimit
Message-Id: <20261206135518.88d437e894637d2f449c2412@linux-foundation.org>
In-Reply-To: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
References: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: x9aun8z3ee435bzr1eraiojocipok4zs
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EF3FE180003
X-HE-Tag: 1796594119-322598
X-HE-Meta: U2FsdGVkX18vXuNzs4mzx4diOxEe3k1eWuDqF+DKpfPO9+NSlVJdA11YkM+63dvI0JK6IHYDTIMVvxTRWE5qv/md6krSVTkfGVatzOLyHwrwMUPfS5FvpUzEa7UhLxoRQZdRwGPLCB5Xt44tt4vKtoj+PSTfNi3+nNx83evFkDHF2EyW0F0qYMcWzAcgxTlkHswHlzHK4rJhiK9lBYQy9niZpwMUOjMOHclqeTsrbK3r0utaTrBbLPKZzgYtPh6UfncYJO0io86WC7s4A9AKnQUnEuAi1CBemoD+Zv3aNUgCYt/alIrhqYlrv3waSIhOZ1s0ufggWs/qkd4f5JlalC+1HlniP6VWjyCMUJ6ba0b6yuSyRXpbcUSb8Hx3NXXCuCZOGcYx4YgKFCD19lp92yDIojHsNhVBxLiPTgDXpvVi6z05aOZGHHq2qdE/lI5UCxJslW5bFKSMDv/5WYy5fw+/q4W4A+arD9kTRqFWObW+B0D4w4tHDcnwsxdoU6xh4d5EZx0z6zOI2w5b/3M8UFfoWzL9/L3Ngrmd5EXNwW/pjw34J53m2g23Lw+fMO6v/j+ovHBKwF0hlGyRS+mXbY0abc/6bMAXwfFVpItmRIySTDYD/qqrzW2V/bz6w1HqEYWyWvIvGbB46b5xgy/UgsRH8OONIhNg+tpP0yD3tkzUm0WuwWD7honwdIznWF/C99iSyJeX/lesEaSqIzuMbFddMzQhQTQZ0AUSehhOWVzjdfEVpVaWlB5Z4LvYheoBz72tDNXYeUe5nsIsV7AQ5SXRoCNAcJoGCX5XqIpgnZAwI4neZaEZWhhqpZh2lpMHjOj7IRdN42uaWlxmY7I9mLqy7zENTicnX5oR+PzqeYUuLOLMu9deY2rQGyMecsuBPQCSdbgEcETUIC0N4bvmZ3Cww4dYhVRGT+WBmQnZwUp45oJXhmpY82LUVn9daMsBBxeUQ7ALedOqimhSqk+
 DJ2EGSfl
 +nbfmlkbmJmHsThdnVdtSGtPJ5B7RzkTbH7vsGXzGKqq3jLqZ5kiqa0uYEV09MnltnYJptSdGpPEBoQj8PuwXHlY16hZd2lDFIocb7KJwO3jPE04wxGqjxo/e3+m+SX+h7WNky70vb3E55T/7yx6EDUtAcQ9FtgD5tCQ6AUd7h1F4sCNP5rk0+a09nwd9G1webRQji4f8mNavJXtW2eyIMDPHeLf+iVB6ZKCSdkYTeA0+OI4LhqLl28EpXk+PP0fhSTZMk+iDvHrFGGaW4TdTNC+2r668LD3euZ+ZRNO27c4bZ85BcDHCdF2o13MTu0Zid9MAhEboTNKkUxODM74pCCZFBzN50N7Wu4pciKoL+dSlyE93awiySq4pLLPq02BEQuGbF/pvylQzAff8y68xKyMAImD2qYR3Fl037R1uVLSjkUfcY5O1eshwPIljIJL/zVz+IyWchPYJ+6RzbgPjxIiBeP1EqL0JrFeuwlLQLdp/yH06P/fpSV3Ckg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun,  6 Dec 2026 19:38:00 +0800 Jingyi Sun <1045704958@qq.com> wrote:

> In wb_update_dirty_ratelimit(), balanced_dirty_ratelimit is computed with
> div_u64() and then clamped to write_bw:
> 
> 	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
> 					   dirty_rate | 1);
> 	if (unlikely(balanced_dirty_ratelimit > write_bw))
> 		balanced_dirty_ratelimit = write_bw;
> 
> Because balanced_dirty_ratelimit is unsigned long, on 32-bit architectures
> the 64-bit quotient is silently truncated to 32 bits before the comparison
> against write_bw.
> 
> When write bandwidth is moderately high and dirty_rate is small during an
> estimation interval (e.g. dirty_rate == 0, making the divisor 1),
> (u64)task_ratelimit * write_bw can exceed 2^32 (starting around 181 MiB/s
> with pos_ratio == 2.0 or 256 MiB/s with pos_ratio == 1.0 on 4 KiB pages).
> If the truncated 32-bit result wraps below write_bw, it bypasses the clamp
> and stores an erroneously small value (or zero) in
> wb->balanced_dirty_ratelimit, distorting wb->dirty_ratelimit updates.
> 
> This was verified on QEMU ARM32 (virt, cortex-a15): with
> write_bw = 131072 pages/s (512 MiB/s), task_ratelimit = 131072, and
> dirty_rate = 0, balanced_dirty_ratelimit wrapped to 0 instead of being
> clamped to 131072; with write_bw = 200000 and task_ratelimit = 21475, it
> wrapped to 32704 instead of 200000.
> 
> Clamp the u64 quotient against write_bw with min_t(u64, ...) before
> assigning it to balanced_dirty_ratelimit.

Checks out, thanks.

The changelog should describe the worst-case userspace effects.  My
thing tells me "buffered writers on 32-bit can be throttled slightly
too hard for about a second and this is very rare".

> Fixes: bdaac4902a82 ("writeback: balanced_rate cannot exceed write bandwidth")

"The Fixes: tag names the wrong commit.  be3ffa276446 (writeback: dirty
rate control) added the truncating assignment.  bdaac4902a82 added the
clamp, which is what hides the truncation nearly every time.  Both are
from 2011"

I'll make those adjustments and I'll queue the patch for testing and
for maintainer review.

> --- a/mm/page-writeback.c
> +++ b/mm/page-writeback.c
> @@ -1379,13 +1379,13 @@ static void wb_update_dirty_ratelimit(struct dirty_throttle_control *dtc,
>  	 * the dirty count meet the setpoint, but also where the slope of
>  	 * pos_ratio is most flat and hence task_ratelimit is least fluctuated.
>  	 */
> -	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
> -					   dirty_rate | 1);
>  	/*
>  	 * balanced_dirty_ratelimit ~= (write_bw / N) <= write_bw
>  	 */
> -	if (unlikely(balanced_dirty_ratelimit > write_bw))
> -		balanced_dirty_ratelimit = write_bw;
> +	balanced_dirty_ratelimit = min_t(u64,
> +					 div_u64((u64)task_ratelimit * write_bw,
> +						 dirty_rate | 1),
> +					 write_bw);
>  
>  	/*
>  	 * We could safely do this and return immediately:
> 



