Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BAF7606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGlfF9/t
Received: by kanga.kvack.org (Postfix)
	id 2A3E36B05F7; Tue,  1 Dec 2026 21:49:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2547E6B062B; Tue,  1 Dec 2026 21:49:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 191306B062E; Tue,  1 Dec 2026 21:49:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A34C26B062B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:49:09 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 98B0FC019C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:49:08 +0000 (UTC)
X-FDA: 85497511176.10.B1011BB
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf14.hostedemail.com (Postfix) with ESMTP id BFEAC100005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:49:06 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="wGlfF9/t";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179746;
	b=p+bxGwcDMzUVShOOpw04TP0IxzjXhEHnmERk8jpb+1fUPTroeQ3cmg2nXbpUY65YLFCqjE
	TsqAIIGKl05GoxxuCdR1nSZZOgd4B+/NldDAcQE7KiP1Ho28TQf3TPa55JkFXKxFtuXnK9
	cqnF3Xt40q72sUaxSyrsh39vQzDrPgs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179746;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+VX6o4yWv1zjpUfnPPQ2Gr5215d8sODKmGqMb+9yanw=;
	b=mh8LXkSP3roS8/18B0x6KP/UcdCVoCn1DXkGIAthpIG3vPv+dkw1im+6pL4HPSo6sKJtQd
	7TqUzXKrwZh6OZLJwmx81Rn5/V9BSsgl9PEwAV9ubOMrtwSW3e1oUATnJlY920BzGyEbur
	g7HE/lE8g1YblpdHil6rrtRnonjbWw8=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="wGlfF9/t";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so96789155e9.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179745; x=1796784545; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+VX6o4yWv1zjpUfnPPQ2Gr5215d8sODKmGqMb+9yanw=;
        b=wGlfF9/tyBGKQ5EgdX7r/JpCwEkvz564BIKLfsDtCROiRHaweE0+vjHZD2j3Y2FpfC
         qUKKvhaYNcg6nwS3fSc3pSQptejXJw4hsRUZ3tQ2g46ax1mpsCIS+SrWg/dzOZUYm4lm
         y87qO0cDi27UTa1GV3nsoR17I2qFoObWKYmA0Z9QUu7Bwknz5q6FXtUOjO62M3YZ9JyF
         OCDBBc04p3Mzlg7IgOUUcAMZhwkAHK40uojpqIgtaHw7/kAIR4iLjHUsTdinb0vGe6l+
         tUsnoaJKGzjszzlSIBegqiU4IOBFhEvWyBOs5UQ89gqi7V4Seg/EuOI+nd9W45A5h5Zp
         Wv4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179745; x=1796784545;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+VX6o4yWv1zjpUfnPPQ2Gr5215d8sODKmGqMb+9yanw=;
        b=fzn+HDJdKNt7HFA4hmRnVt16rasz5gGtLxlEUscv9M2nJYTf5FL5rtuvWQrJae8OBM
         lz6fVTlVpqQFcX7YJZ/Xzm9Sdinjx6yfwSh7OmO1tp7x9z+gH8IeXeJDJhpGEjhWuupW
         ootNpOWDYurGChyJyefIBFnPbrYZWTtg620hdq40ildjTpST4hNEeIG4DJ/vIbv1RraT
         o62jj3+4kAICwLvR5suK92hBMNtS3j1zKFP0TPVJY6LCJwMv0QrJkmKThqS3jMpUgPaH
         di0W1BlVwzpm1aoHOQg2S7I7eVqneIPmPh3vHXYsdV2w7+XFZnZutFNXoOlt9Kcc81nu
         /B7A==
X-Forwarded-Encrypted: i=1; AL+hErHt3gB2D8BdSsNa6NrzGp7xncITt7wbwdCO5vKepBqgWNL2NcWTkysomg3/cH8yrWrGJhfMmiqLRA==@kvack.org
X-Gm-Message-State: APuU4Z/hq6WjiQm1bsoavFWqD69fMNG35dimWe9kpKSV7YkZ2+poJ7UT
	kgHZ5qnBli9ywIQPd3qW9PImKU9lrWCh2HBeF4iI0b/QNjje3j00n2Gk
X-Gm-Gg: AZFdTZelj376KQArXDgMR33kaHxoWnvLCY+xItLZxA2oXAMG4dzuduCIYmOYZvF3vpn
	aD3dDpDxuemTdp5Jnh/iArZnXV/AMrXz9VaOgk1o/rFogIoII6VUBSOgO8jbIqckHW1bTZ3j1Mn
	0qjXwk6RQXXUb1xwxYSLUxWVuY2slBKIopd4YyaXBH9YLXakZ32A08h3aKBXRZE10iDDhAqpur9
	jSKAAU6DdLUeW927LpUGLeXJ0LUrZeYiVZvRHxq0m6kOURGJE0AU1C3em5RJA/xeRTKAamrYCQT
	EneWt3QcU8nyay1sX6vZYrzDzLC16nhDEMreD5qHpLUGsSpw2NkxOfLLtRO55F2yQ6EuaIv3QqS
	923LGwOCNlkLWrZh44sXZkwwyrdZkUUX1DeWYb4xVB7lj//3npk8BAEUV2FFGO4qCKppDX6x+vD
	0nO1oMCgLDmh0yDBRJ/wsXJMrvn/itM0oBd0Ehm7llE0qFFKjLxOK1sfCJmgzNWMH+kjN8gXqNP
	VfEzpCQ8x0Rpznh4eMA912mGa8b8UTDD7kNjoKUyL9gLrCcyKoYRJCQxs8Abeevzk0Ik/X5lEHP
	ZndXBcXKFEKFaE5RrKNJBj55Ob2aCDNxDYYCpRSJMANKZ8Bf4rb0k2BRrkxTDGNUP+0ePkjHL3f
	gCTXq9Mxb0ehXDhBeNThi3CAsjZwXAwyC/ItH2FxiwCuSuHZB+BK+VSZY2XZscY3iQZBLkV8rbo
	m06y8DxFpeDTJCGNRrBDZcJJwKdau1sFj+QuuYKlMKdXt9zSZNjN6/FDA25zzhL+Fjh/c=
X-Received: by 2002:a05:600c:468b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bb8881b511mr796344035e9.18.1796179745354;
        Tue, 01 Dec 2026 18:49:05 -0800 (PST)
Received: from MacBook-Pro-von-Karl.localdomain (dynamic-2a02-3100-a5c9-8d01-34fb-c870-a93e-3922.310.pool.telefonica.de. [2a02:3100:a5c9:8d01:34fb:c870:a93e:3922])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm613193065e9.1.2026.12.01.18.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:49:04 -0800 (PST)
Date: Wed, 2 Dec 2026 03:49:02 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: tglx@kernel.org, peterz@infradead.org, linux-kernel@vger.kernel.org, 
	mingo@redhat.com, juri.lelli@redhat.com, vincent.guittot@linaro.org, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org, 
	shuah@kernel.org, kees@kernel.org, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	jack@suse.cz, oleg@redhat.com, bestswngs@gmail.com, xmei5@asu.edu, 
	xujiakai24@mails.ucas.ac.cn, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2 00/13] sched/mmcid: fixes for execve, mode switches
 and affinity
Message-ID: <aw-G53yuwO8BNjZH@gmail.com>
References: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
X-Stat-Signature: 3mogsamyb3xpkbm5s3kk74dnaesmgrs4
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: BFEAC100005
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796179746-192428
X-HE-Meta: U2FsdGVkX1+eGZl60AlSIrkOHk3l8lVp767jJDelsH+8quEU4oET07kgDFoBKm7CBpIpVAzrQBMn9s0Smeyy6vknI6epoTN/azLlh0XxBv9Svhrm/CGgGr1d6w9Zg/BOfYq84e3S+WalAdSt4eOorzYhu2LDHWzyCHdhNJE1Xs0QrZPHEgoxhLqTXLDht2pi7Pw8xEOSGXOlJfVUT6iqBoBoV4aZIzNn26LfQNAD5n7zgCxYZO22uCeR3vIZ3QFL5sTvft4R2hbxQehTaBfhYOBX4sKq3mBshI5m4HJvMun39FpHJxVGTJxeTseF828DvDHrzjLC1a9CvXEFaoYb28YjkhAD6VyqF8KT5yxTG2OaxrNCiBWIkeaoCAhpsPhKcG5gdeKN/ixQ+r6Vl6fQa8S1ctU1snKfFIgd2WzvCiJjmPdZpea02iz5wmOkFiEZ2xZUuSHOOAxmnRl0C5WP3GCMG5rGplA7OCextPjO9++AYeuCdYaSSNxL0HcEosdg/P0EhUBgR2o28xlLIfeZKXJ7u0etBR4om1K89eetXRi1IsfGAwT+FVMonNbqrP72+B5bPiH3h1kz0kJLA+0Hf5iBbsgceXuZZTOl1IBhiH0qzm3EzBx3pXfsX1Hhu1XHsT7REKh6MV7ZknNk/eGV0p3CeZPcqqCB30sAwosqRgFk6bebPC0pB1swTCcMAcW+xuFir2VQg5RUfodR5OpNiWfWn4NngssxORAxnEHQkny1TDJGeVTwtBAajhB4L+xk3ChqR7lnzBowUOz/ZwZ9DfAhhH7NA/QJ4F3mSptwxmEzXujP1CK7Rwza94FPMJNqqlrGn9tyqjbIgdTJDX09lDNSbZTDIifVOJhgo3IOjuF5WqSHdgRmrL/Gr+mEuv4pTk2W2WUFVen5n9Axd5W0moXxdq9qXif/9WlkF5YKPYWqRyY4Iw2sqEgTl2mloFEDRhLVc6zEEMAO6PKeTA5
 M+ZYBC2I
 vDmyiXtfycHDq0v5HH9PrT8Vi3AUAnLinYm3SsZdFzDC8EFxzIQNkwqQX+ae++YIesnXVql8yk2+MVu+/0qkcUHqeLZL/Y3Qxm8r+e94zS9/KyJZTP5eowjSrTdesHICXvzqMPlOlmJ/77DMxTZnaJJEV6QPK/XegXY8M2t9pO+zzy/7s3FXhBVAdSnNrbQp8TFRtPSFv5ks3N6K5PYv/jBQ8qzIHx6wHXqsMsci5jaWp4B5OlrpmCAl8dleQ2EXwOI8kpMhrEdzKAFIc/FP/OLDnnw3UPfiP581VwsnHjsA5IQYw89jB5H/vrvfTrLQZze+kJHmQMepOPR7jciFHPKwlzMCtrK+N3J9LEru2rYINETOcpIsrMe1/+KBi8BtiFMIhZmiTWCkShg8ilo43G2TwPXtikMjJ6LW4eQlaLYwefpOXjCaszqJ9EsB6xFFJYhyRqMpk0RL95/33YZEfGWsJwHFCNtBuOuThhaWp+QxFlWthioHR/+7hsmf6rbBsnx2nGoqkL09cVchqoBXhDng3z+3q4Ats3E6MLVplTqP09kNQo2s/X3FmkFh3Trta1X3dgEKE5X0Dorey/jNm/z6RfFxdwG5sfAw3AiG9LwXWfQbv+TzkYm0GDJyPRl9tL25P2UpRkDuPUz6mJ/yUBCtXzbH9z+cqmdZMvz/Ix3uqDrhxlLqXZUdOUw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 07:27:48PM +0100, Mathieu Desnoyers wrote:
> Mathieu Desnoyers (13):
>   sched/mmcid: Move the execve() hooks into exec_mmap()
>   sched/mmcid: Add the allowed CPUs of each joining task to the mm
>   sched/mmcid: Serialize joins and exits with affinity changes by
>     pi_lock
>   sched/mmcid: Give no concurrency ID to user workers
>   selftests/rseq: Test the concurrency ID after a failed execve
>   selftests/rseq: Test the concurrency IDs across ownership mode
>     switches
>   selftests/rseq: Test the upper bound of the concurrency IDs
>   selftests/rseq: Test an affinity change by another process during
>     execve
>   selftests/rseq: Test the concurrency IDs after the affinity is widened
>   selftests/rseq: Test two race windows of the concurrency ID mode
>     switches
>   selftests/rseq: Test the last user after an affinity change during
>     execve
>   selftests/rseq: Test the concurrency IDs with an io_uring SQPOLL
>     thread
>   selftests/rseq: Test the concurrency IDs after clone3() into a wider
>     cpuset
> 

Two minor non-functional nits:
- In 02/13, mm_alloc_cid_noprof(mm, p) still takes an unused @p
  parameter.
- In 03/13, sched_mm_cid_remove_user() adds lockdep_assert_held(&t->pi_lock),
  whereas sched_mm_cid_add_user() does not.

Tested the full v2 series on edf8ee401674 in x86_64 KVM across KASAN and
PREEMPT_RT kernels (both with PROVE_LOCKING=y), on 2 and 4 vCPUs, plus
W=1 (fs/exec.o, kernel/sched/core.o) and CONFIG_RSEQ=n build checks:

- All five mm_cid_*_test selftests pass with zero failures (on 4 vCPUs,
  mm_cid_bound_test cases 4 and 6 skip because they require >= 8 CPUs;
  case 5 io_uring SQPOLL passes).
- CLONE_VM / vfork() allocation-failure injection, lock-wait signal
  tests, and ptrace SIGSEGV-suppression tests all pass with valid
  mm_cid and no kernel or lockdep warnings.

Tested-by: Karl Mehltretter <kmehltretter@gmail.com>

I was assisted by an LLM agent.

Thanks,
Karl

