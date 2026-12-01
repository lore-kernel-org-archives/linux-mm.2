Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63A4A606A32C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IdMsDqjJ
Received: by kanga.kvack.org (Postfix)
	id 84B9D6B05B3; Tue,  1 Dec 2026 02:06:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AE176B05B4; Tue,  1 Dec 2026 02:06:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 650406B05B5; Tue,  1 Dec 2026 02:06:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 44C836B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:06:28 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C8A1AA7B15
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:06:27 +0000 (UTC)
X-FDA: 85494530814.03.FF7639F
Received: from mta1.migadu.com (out-150.mta1.migadu.com [95.215.58.150])
	by imf16.hostedemail.com (Postfix) with ESMTP id CEE7118000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:06:25 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IdMsDqjJ;
	spf=pass (imf16.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.150 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796108786;
	b=gccLEOfITOZPX6zCuMUGNoNfv289KTzqOjgec4bm2LTUGeudnKG91+7CveB3dP55lzRZx5
	0s9xjNLeEFzeMj8StSpYjRrs+qqlO9woEpkVpl9C0LKX4ssI15j6WzURgEFQSOxqWAjNjk
	CMDE+uqQkJYQFQkG/NSon+hDCoEDdeM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796108786;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OHYAEpJ2OuCCILbBVI0jVkSD+gC5Pox9MAndUosxiwM=;
	b=OgWwb1fHE+U1G3pzA0OVi3dJWkWlQiOB/8CFej+hj88G71l7e4JPoVFcc63SRkkPDyLJ3b
	9e8CYBNuS8WSxF4A45xRf0kn5g3QrNsIq44xYh10plZpk7p1YKJAev9+mQEYkJhbWfPDB1
	tJn4QwlbqtDH5SALTpkXqj8cXBjPsyY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IdMsDqjJ;
	spf=pass (imf16.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.150 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ZyOU735lYU3ovIYXRq+2W7LI4ewU6Yu53JkzfuuViu0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796108784; v=1; x=1796713584;
 b=IdMsDqjJ2WztjreeY7bXXd8NO1yMxGQlbnZzmemdtLidHKPpqkZ9EQVZx/9lKBWyaTPFxfOj
 HF2GcoAyDwzFXjwp6UUQQ2ocvGPd1MTYv2TiQzKTkA4iMNEwR7+ZTq2e7OjUcrxPHvsfcW9QECE
 HVfyfroZWC0+Ce3kV/fStzl0=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 2e727f4e6a06cc5d;
	Tue, 01 Dec 2026 07:06:23 +0000
X-Mizu-Trace-ID: 2e727f4e6a06cc5d
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: ndokutovich@gmail.com
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	rppt@kernel.org,
	shuah@kernel.org,
	vbabka@kernel.org,
	Xu Xin <xu.xin@linux.dev>
Subject: Re: [PATCH v3 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Tue,  1 Dec 2026 15:06:12 +0800
Message-Id: <20261201070612.517724-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130173950.41003-3-ndokutovich@gmail.com>
References: <20261130173950.41003-3-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: CEE7118000E
X-Stat-Signature: 6m96wfpoewk5518cij86dgx5ybkym98o
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796108785-389668
X-HE-Meta: U2FsdGVkX19NssVRYp6cdEfJfUFfNkP5378YL09xRrW/4XPLchTZI1HcBcSK0FbXe0tGc2P8ViIE5qnKbGwUW/CUaf2RW6eGtCHH7g58WFNaPsrgh3XyzZs2Td05XIxTati7G3dSAhUDxw/Id2osr3GM+Valt+yf46041yETOax5w4yzqmO86hu/Iy5LBQQNSsPDX+bR6IWDZ9mOiwU9oN2Ylz6DQSHh98/Hx8JePIrJg0kauT8bIfq2foTJ01yDEenD6vx63YcfySOiqgfCys1pJct7K2sSYYapCZiLkWQ2cLAdg15eVRwSvffbgyM12Tdnjv1nkw0smiFmrLnurh+J6ZC+me5/B8k6d8oI1kXcxfnqC2ufou5f8Vtcq322bULooZuyVUnn71rK8YZXwgEaNJU/6KlePhEOZGBVJ7seI006XyruyP6LrF4CYEAoaEp02t4y4ion0doDGS7HQ3I05KYhA5fHphJxMF+mTctPhKuXyfNqxmUmn3A/6Jg52BOD/HUfnvvmaMMd12YI9TKs/eugmDRL5sdDpqvnSgx8AzTVWgF04s3zGIb2ulpvYB9hJ5jnNc1qTKiyYfsPETT1efns7fqcIOKICo2ysfO/DnbToYDEeISzCcCrVtcUkeIJnSgBmGiitWx+NziZw1+fW1mf3l7qU+R6oqS2EK1XbvF8QgFlgQVt5xufAouBXC1ISmBz5Yf/VMvRR5TiL9+Qp1fC7wuH4D6FyHXmIz6oJ6A3k2+Ife9D2dxRhXYya5Q4PhzaYTzJEAZ6ijvlp6Q3lE8wuReWAzcSdfrOg4GDuevAKf2bJu+3bawcf7ViwRXHJe6r+QFzUm65ULdS1XtJMQaBbjqJbVfGOcyejTbT0grt1yZlxTNPDMNUmaQVjxYDy0Uqzdx5LAgzBf9ZI+KD9JiZoSNnv4TwXZIAkP0WWpKm9KueG052cD+bNqkob/ocM/HpCqahV00Dwe/
 6dvvLnx0
 wkABuQkLSy3LwwKOhlcn0r1AWzOstA2M31ew1IdYm9Y9EXA71Xj6VUH6IyqE5p4vEdD7bqsY/AL1El2FwdtxaI7l5uzr5BKjRU/AoIR8ycD+DqPWQvRQUM+22VoSV0Vw7IwGlHrUTk3KvmSxp55ZZjsfHEABU6Ch2BVELRxq03Rv3hKwN8zk9Imh/+q6qhJ07atiss0I81llAMNsUNKQSJtD4+wTJ67vh1PSfqNw3uYTUC2YSf6yr6Z/IleLUv8cTqp3XI8fqDwohLr+SRU+tyeNue0rHKJ86XQtJBxuZy5pPP+P3RHf1QA1udtPCaCeLjBuTRAiXPJNWc0fuiDDDosTNFArz7XxA0AjCPwCB2uNxbPzWPomz6kLhTQT8/TOl5I5fAPdKWTd0cDdfLgQFbltYHTC1htM+aJqcVQhkiv72PW6l276STwTCy7hwgPtKD3sCyjF7Ely4DBhsCj5Q5a6GYVfBKjGRFwfDHfr+CMefUk/21epTnPKLEpSnCjMsHCSE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> mkdirty writes through /proc/self/mem into read-only PTEs and expects the
> kernel to force the write.  Under the default CONFIG_PROC_MEM_FORCE_PTRACE
> policy that is only allowed when the writing task is tracing the target
> task, which is not the case here, so the setup write fails and the test
> reports a failure instead of skipping:
> 
>     not ok 1 write() failed
> 
> Check the permission at the entry of the two ptrace write tests and skip
> them when it is denied.  A kernel built with
> CONFIG_PROC_MEM_ALWAYS_FORCE or booted with proc_mem.force_override=always
> still runs them for real, so a genuine failure is still reported.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
> mm/config, which applies once that fragment is merged into the kernel
> configuration; this skip additionally keeps an installed binary from
> failing on a kernel that was not built that way.
> 
> The remaining subtests do not depend on the forced write and keep running.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  tools/testing/selftests/mm/mkdirty.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)

Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>

> 
> diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
> index 68dd447a5454..333d450d4ff3 100644
> --- a/tools/testing/selftests/mm/mkdirty.c
> +++ b/tools/testing/selftests/mm/mkdirty.c
> @@ -91,6 +91,11 @@ static void test_ptrace_write(void)
>  
>  	ksft_print_msg("[INFO] PTRACE write access\n");
>  
> +	if (!proc_mem_force_write_allowed()) {
> +		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
> +		return;
> +	}
> +
>  	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
>  	if (mem == MAP_FAILED) {
>  		ksft_test_result_fail("mmap() failed\n");
> @@ -128,6 +133,11 @@ static void test_ptrace_write_thp(void)
>  
>  	ksft_print_msg("[INFO] PTRACE write access to THP\n");
>  
> +	if (!proc_mem_force_write_allowed()) {
> +		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
> +		return;
> +	}
> +
>  	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
>  	if (mem == MAP_FAILED)
>  		return;
> -- 
> 2.43.0
> 

