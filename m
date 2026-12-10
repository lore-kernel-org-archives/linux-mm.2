Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7E4C606A6A2
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEaeBQ20
Received: by kanga.kvack.org (Postfix)
	id 8B7A76B076A; Thu, 10 Dec 2026 05:06:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8696E6B0771; Thu, 10 Dec 2026 05:06:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 756F56B0773; Thu, 10 Dec 2026 05:06:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 488A66B076A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:06:42 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C355D12067E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:06:41 +0000 (UTC)
X-FDA: 85527644202.17.597767F
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf07.hostedemail.com (Postfix) with ESMTP id E18A940011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:06:39 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IEaeBQ20;
	spf=pass (imf07.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796897200;
	b=DLlzZri0dzGNI7ERJukANXQE3noWIbgVLjawsVqw/+0gk943jE1YLt0ch02DHYNhHIoGzV
	m7y8Mlsoij4/rVJZYMLYGwCNM4eQ9NErsbsCIu7BnY1mWEyEsX+t4g82ck2ZdIBUs+Aiz6
	Rc9UcoDRPt+7ezJI3xOnWmYN0CqHTT8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796897200;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hmKEUNDPTdb1EieAkWxGv9jOoTA8mK8sIlOZbtuRmPM=;
	b=WlmPgNOTcC0sO6Bi+Vpa08p5fRxvxHH5YnS4f7cSiG3718alelEaTSL+wH6h9g7ragNW5e
	KDbTNhQbAHzlJwaLi0WbiQOde/uvdH9HSDaiwlLKPWJzbVY8aZwFwUFLqeeUO250MFkB0q
	rQskrd7TJoOJXa20yYRD4sab2w4XUqc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IEaeBQ20;
	spf=pass (imf07.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so12012255e9.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897198; x=1797501998; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hmKEUNDPTdb1EieAkWxGv9jOoTA8mK8sIlOZbtuRmPM=;
        b=IEaeBQ20S8bL0k9Oc7jeVHp6fLnXj9on0v6zIP1//evucjyo/+ZFVL4Blf8i1Cvanb
         cd/on59sEEs18dVd7IHBXTuUk4lMO0ygevjLp2O8bJrBVWkEg23ylrI7Lt78lkQfhpp2
         tLRnYmqI4G4fUX+qumo0d8NFLFJgQhl0NlSLs1cmKbfN3UT5jFmSZP29hon0dEdSFtKM
         oR7HzB9zuQ1f+xXF91U+AGhzDYrqUsdgZYAkStXXTX45w93W96eGuDqJJzur2nqrICF/
         WyAFeHUxCP2dQHoSC2+kK04PKnYW+InGr1lChMJWtXsD+jY1rNGyiai/Pzdg5x5P7nZ0
         hBtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897198; x=1797501998;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmKEUNDPTdb1EieAkWxGv9jOoTA8mK8sIlOZbtuRmPM=;
        b=fsqm06kEC/M7hZ7SElXi1x6iIXFVmm9nY5TrswHw3uAWcyfnOfGmMtbHgcyWCPGQF9
         RFHLX76WoQOGF2gw62msBcxbIjjEIKIGWWb3IQl2RzJgYHglxsctbLu64FB/uAf+DUpo
         o2sgiP67nhgj+h8brjNfqfsRriHOncja9O7oo2PNEg/J9rfgN0dXf2TVUq1P9dtXCim9
         MsXdy/88k6p+3yzyhMEpB3JFbYyQfg+826JqucN/DwoelZRzjqmyT0Aip1KX1Oxa3FF0
         jiklWLypsuXm9Pmt1zv6xTqVCxKphRfyxG6kuXR05T4z4WUp70PqN6GHLMzi4dC2PLsa
         5ktQ==
X-Forwarded-Encrypted: i=1; AL+hErFECrHPYoRVl3LK36VcgURjNqjXQJ7aCK44HhD8axh3u0IIn7Ui4uhtQxAe0ABJ8BdLTmAl0n2EpA==@kvack.org
X-Gm-Message-State: APuU4Z9ej9dCCEXODM3eu3cg5NXu4gRzGV/Qamvu11mi5/VDO+cDWnW1
	z2R/AguBIpR80FlLDFYxYVJmFIilqwne17pnGsSLuANzmLUDU6dAWJWO
X-Gm-Gg: AZFdTZdOd3fJWkIJcmlOZ2Oj5WM90vj5jT10+DHzHgEM3SZ9C7XamZwT9JQUNO1HVP+
	C422Yi7yCFF92EX04eElXtfrMUe/JuLiDGRApCYG7ZvfkAr3rsuu3ET58PnpYpZShiRpiIlWAOL
	DJhLZUU+HnB7yXqf6MnvPFvVfZo0JFOJrMnKqBuwZ6l6CypruWMSZ9wMiO4WAD0w0dddFokVxM4
	Px/9Llh3C84bHHgKSHywaTochu6BZXBcHUwxnYqtH+clvpgTjs2DxHHkVP5plH2PI/baMtLW5Nj
	apsGinxsqvx1A5hiIzIuIT1gSV1gIK6TtVTx29MWq9tOmF4+9KZ50+9UCYBeH6NZUfwJnNPK3uf
	g0xspnavHNLOMGf3JGc2tgehU9Xv7WyHHbq5D2L6HUorfNd2zQHcwv9H1XgzWYSoliQV5WAfoe5
	6OgNrK5SY+hHpeBSIz9XFUuW6s4Mef5tV53iFVrnYJFC1m0E9lsxdIjsr+d+0nCcd5DGQB4Am6R
	acOmpqc9Hk3T8pLzK275GXj8pmo+qjXerXB+QQveqNpkIMqmfobIMkoiaEI512fEznugaO5uKNl
	UQZ0VzDLn9hWGI4ZWP8lRPKfLYLu4UjD7GuVHRNhyMP2aR9tVkng55X+6a4XovYz44LQ3HaOYe4
	8uoUhcjq4/8Y=
X-Received: by 2002:a05:600c:1d28:b0:4bb:e92c:f0ec with SMTP id 5b1f17b1804b1-4bc0ed26b15mr91429975e9.19.1796897198166;
        Thu, 10 Dec 2026 02:06:38 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm40366895e9.13.2026.12.10.02.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:06:37 -0800 (PST)
Date: Thu, 10 Dec 2026 10:06:36 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand
 <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov
 <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
Message-ID: <20261210100636.08ecfdc4@pumpkin>
In-Reply-To: <20261209163830.476066-8-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-8-jthoughton@google.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: yeah3akfqn4jfe9db4m4z6zjmm7x6x45
X-Rspam-User:
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E18A940011
X-Rspamd-Server: rspam01
X-HE-Tag: 1796897199-533727
X-HE-Meta: U2FsdGVkX19fWXb8B1s/I4zn64ub5bhtWixT/lAVRI2B1UJTPFUGCz42FAYAu5QiPKLOac7oj5KrW+n/9vQf1dHVX4FESHoFRQkwrSoUsCX5tZ3Kun+qsPI7Hb1Znzd+9vxsz/eyOkCJio+aaXWxUzj91fzz0T27ALuiZNOs2+7TeR5UUH0jw13HtbE96ZRFC/F9Yhb18II76ivppAW4FKmbv+Oeq06+8T+xWkJd6GxaNPVYZdkrDY1pfvL2DdMAJ+E7q5mnkmlxN5iELKblmCckb8Jv1kVUa5wGawUPPVrBPOtrmSayjpFxRsnL1sF/NVkDI1xsiJAol7+mgEzywdtPB64rUnIeCqHZe07wbmPrRBJFOETcfMWlm6mHYOWdCbRVeu7GMb6vAmOHt5MvGR1Ld8YFFMJ177SyZMmHunww4IviAPfuLsJrxIMlsnh5Nm+DRNpX2ckKClptjw8OMBQraqTFwR56VwXeK+0/PhgeXX6y4s8zga0BrnOHJAKrUb6ZgpfZspwPEc5/qvwjvuXdQuLIfgksBYB5q0EhA/AlpeifTOx1CRqd41vXVWxojQlqoHbHkgrTCFGWdHT31BCJDluGsBo8BYamnrISqVKwhGK56gt11bOIxZsaR75lzk8suhLoFoDv8V5PIJkOHVnPBxpM2vmgsqC4A2pSJkKcvmQ5foe8BeQsuDqfWbWAHr8xiHKWg4E4QGGD5Re1CN+QwaRExkbnk7pXswsFgFFDbnbzBVJsNjOiB6C9vb8NGhDro57dFjAKWnjOrwJofcEklq9PQCWafMcO84CjO6H5PsL8i8G6zw3K1CSaCyHzN7OOeD25zXk/YBHZWsYm9d7IS8Q7r4qeB41y+e1XrHjoWZmuHgrJ6vPSqP1l3HO1w47hbEqxfEb8Nn9apik0unf3u+MxZk6Qa4yzQakSsom1JE6aw4r9JC8u54T7+lmucZ6yGMEFgOd/O15dngR
 0OjsY8Eh
 YpuWvyQNPLhnOnn5chlOalenXlr7/jZHzr1qFajG0pcK0oQNMwhWqq8rSwYrmXlpvpOhRM9rmPnDtEB+OH4ky8Cmp7YJMzDOdYxUGOk1PT52QIOu7cMwPhrD01rEQAI6/j4CjYsVvEN4BtKk7bpwZt+svHBQciUJALVVeWi0wFgqJMDOagW0UF4TBR7B68PAyirXgvB1ZymCEi+WFpUCKs8P2FYZR1fB6VINgCxYeaPx2Bc3Ucd7SosCWaNL0iL8Dd+UbWqWfVrWCHtMGLEwHKJ7VpXzkvFHKdFKzXsJFOfVm5nfMh0Yep01x6zu3SAdLhJugvaeg4jHlvvSS7aizqZgvUIr1MJ6I8UdDE3YDbISbzUYU+XzO/zj0jBU8IlNU+fTELRqbaKTYj4Y2dHhxQ1S1XSBRyyQG4FKMRH/zSwEPnHT+zLHhcI/4qddcYB2tqwj6tJMT9v2u68fZu9MQMLAJ1z13pZu+BDUpDWW3/zLg6eINMOb664yd3mC2660nEECWaOx46D1lO4RcLOc/+STuaL67mLaQ0ujFw+W6P2SVSkgBVZLqJHzgUDmuGS3D3Zj6t4ZUwFdOOg793kEwWORcF2oR8w0uqadZEfNOGTqqWhM2P4M4s9n3fLcNnUbre2Ha6ELTBKJxRs/1RqTx57LjQV7hrveNtU8XEWxpJ5S4yI8378QrjmLWd5Sq2/WwXyoQTw2ZS7xy9wLhLVjVgUOziw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  9 Dec 2026 16:38:27 +0000
James Houghton <jthoughton@google.com> wrote:

> Accessing user memory from a task that has no mm is always a bug. This
> can happen from a kernel thread that is not using kthread_use_mm(), or
> from a task that has already gone through exit_mm() (e.g. when the last
> reference to a file is dropped from task_work at exit). KVM has had
> bugs of exactly this kind, and other drivers may have them too.
> 
> Such an access does not reliably fail. The user portion of the address
> space belongs to whatever mm happens to be lazily loaded, if any. If
> the access faults, the fault handler refuses to handle it and the copy
> fails, but if the page is already mapped, the copy silently reads or
> writes another task's memory.
> 
> Add uaccess_without_mm(), which warns and returns true when current->mm
> is NULL, and uaccess_should_fail(), which combines it with the existing
> should_fail_usercopy() fault injection check. Use uaccess_should_fail()
> in place of every should_fail_usercopy() call in the user copy helpers.
> The copy is then refused as if it had failed, so no access to user
> memory takes place.
> 
> This covers copy_{to,from}_user() on all architectures, including with
> masked user access, the user-backed iov_iter copies and
> strncpy_from_user(). It also covers the unchecked
> __copy_{to,from}_user() and __copy_to_user_inatomic(), which rely on an
> access_ok() done beforehand, possibly from a different context: e.g.
> KVM checks a guest's memory slots when they are set up, and then
> accesses them from whichever task happens to run the vCPU, or to tear
> down the VM.

These look like hot paths that really don't want all the extra memory
accesses and conditionals.
Remember should_fail_usercopy() is almost always compiled out so
can be ignored.

I'm sure you can do static analysis to locate all the places where
copies can be done that aren't always in the context of expected
user process.

David

> 
> __copy_from_user_inatomic() never called should_fail_usercopy(), so only
> add the NULL mm check there, rather than start injecting failures that
> some of its callers don't expect, e.g. __wp_page_copy_user() warns if
> the copy fails twice.
> 
> These checks are only added where a whole copy is done anyway, so they
> don't affect the cost of access_ok(), get_user()/put_user() or masked
> user accesses.
> 
> The user nofault helpers fail quietly without an mm (see the previous
> patch), before getting to these checks, and the generic user stack
> unwinding entry points (perf_callchain(), get_perf_callchain() and
> stack_trace_save_user()) only unwind the user stack of a user task with
> an mm, so neither is affected. copy_to_user_iter_nofault() keeps calling
> should_fail_usercopy() for the same reason.
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>  include/linux/uaccess.h | 41 ++++++++++++++++++++++++++++++++++++-----
>  lib/iov_iter.c          |  4 ++--
>  lib/strncpy_from_user.c |  2 +-
>  3 files changed, 39 insertions(+), 8 deletions(-)
> 
> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 67cdb0a4f583..067f919e4732 100644
> --- a/include/linux/uaccess.h
> +++ b/include/linux/uaccess.h
> @@ -9,6 +9,35 @@
>  #include <linux/nospec.h>
>  #include <linux/sched.h>
>  #include <linux/ucopysize.h>
> +/*
> + * Return true, and warn, if the current task has no mm, in which case user
> + * memory must not be accessed.
> + *
> + * Accessing user memory without an mm (e.g. from a kernel thread that is not
> + * using kthread_use_mm(), or from a task that has already gone through
> + * exit_mm()) is always a bug: the user portion of the address space belongs to
> + * whatever mm happens to be lazily loaded, if any, so the access could
> + * silently hit another task's memory.
> + *
> + * Note that this only catches a missing mm. It cannot catch a valid mm that
> + * isn't the one the caller expects, e.g. when a file's release or ioctl
> + * handlers run in a different process than the one that created it. Code
> + * that keeps user addresses belonging to a specific mm must check
> + * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
> + */
> +static __always_inline bool uaccess_without_mm(void)
> +{
> +	return WARN_ON_ONCE(!current->mm);
> +}
> +
> +/*
> + * Return true if a user copy must not be attempted, either because the
> + * current task has no mm, or because a failure is being injected.
> + */
> +static __always_inline bool uaccess_should_fail(void)
> +{
> +	return uaccess_without_mm() || should_fail_usercopy();
> +}
>  
>  #include <asm/uaccess.h>
>  
> @@ -100,6 +129,8 @@ __copy_from_user_inatomic(void *to, const void __user *from, unsigned long n)
>  {
>  	unsigned long res;
>  
> +	if (uaccess_without_mm())
> +		return n;
>  	instrument_copy_from_user_before(to, from, n);
>  	check_object_size(to, n, false);
>  	res = raw_copy_from_user(to, from, n);
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
>  
>  	might_fault();
>  	instrument_copy_from_user_before(to, from, n);
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	check_object_size(to, n, false);
>  	res = raw_copy_from_user(to, from, n);
> @@ -138,7 +169,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
>  static __always_inline __must_check unsigned long
>  __copy_to_user_inatomic(void __user *to, const void *from, unsigned long n)
>  {
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	instrument_copy_to_user(to, from, n);
>  	check_object_size(from, n, true);
> @@ -149,7 +180,7 @@ static __always_inline __must_check unsigned long
>  __copy_to_user(void __user *to, const void *from, unsigned long n)
>  {
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	instrument_copy_to_user(to, from, n);
>  	check_object_size(from, n, true);
> @@ -167,7 +198,7 @@ _inline_copy_from_user(void *to, const void __user *from, unsigned long n)
>  {
>  	unsigned long res = n;
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		goto fail;
>  	if (can_do_masked_user_access())
>  		from = mask_user_address(from);
> @@ -195,7 +226,7 @@ static inline __must_check unsigned long
>  _inline_copy_to_user(void __user *to, const void *from, unsigned long n)
>  {
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	if (access_ok(to, n)) {
>  		instrument_copy_to_user(to, from, n);
> diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> index af005ef5cb82..61055cce3f42 100644
> --- a/lib/iov_iter.c
> +++ b/lib/iov_iter.c
> @@ -17,7 +17,7 @@ static __always_inline
>  size_t copy_to_user_iter(void __user *iter_to, size_t progress,
>  			 size_t len, void *from, void *priv2)
>  {
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return len;
>  	if (access_ok(iter_to, len)) {
>  		from += progress;
> @@ -47,7 +47,7 @@ size_t copy_from_user_iter(void __user *iter_from, size_t progress,
>  {
>  	size_t res = len;
>  
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return len;
>  	if (can_do_masked_user_access()) {
>  		iter_from = mask_user_address(iter_from);
> diff --git a/lib/strncpy_from_user.c b/lib/strncpy_from_user.c
> index 5bb752ff7c61..565b3125e752 100644
> --- a/lib/strncpy_from_user.c
> +++ b/lib/strncpy_from_user.c
> @@ -115,7 +115,7 @@ long strncpy_from_user(char *dst, const char __user *src, long count)
>  	unsigned long max_addr, src_addr;
>  
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return -EFAULT;
>  	if (unlikely(count <= 0))
>  		return 0;


