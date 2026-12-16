Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27D51606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 19:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FdkubHld
Received: by kanga.kvack.org (Postfix)
	id 1C19D6B05DC; Wed, 16 Dec 2026 14:18:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14B076B05DD; Wed, 16 Dec 2026 14:18:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 014E26B05DE; Wed, 16 Dec 2026 14:18:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 89FDC6B05DC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:18:14 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0A7261C454A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:18:14 +0000 (UTC)
X-FDA: 85550806908.11.4D7ADBE
Received: from mta1.migadu.com (out-83.mta1.migadu.com [95.215.58.83])
	by imf16.hostedemail.com (Postfix) with ESMTP id AAFEB180003
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:18:11 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FdkubHld;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.83 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797448692;
	b=F/G383ABsCjVBvV2sc/b1nTPcpzixFLnaPR2o3gtawjhFDO3WeeKkx5jwZVjliWNlsvbmw
	9LrAunE/1v8RaJUu4I/j4BRgGyY/eVo3M9Sq3uYHkWxCOurW3ngo6OENvwWc4Vu4mYDAaZ
	aVwbrNB+PpX52PpYO5NzPvj/lv+HJpc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797448692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tSa4VM8zOEV2YQ+OTS6OmVCwOJV/vaHWk18//zM4Ibg=;
	b=Asvi4L5DwI8+xqFhAqFaK10jptF3SWKVjDdSwfs+I1GPF1NwkNlU3NRy83c8cvp7LQMQYE
	4zZv9ty4ka4cFqfn6LxUX7pu3fzkjLIEvQtxBGnvA4TyQDHm+daEq7pC00KrgHKTXoIHTM
	9ipMSDQz8lcPvapnuWFQhQPXLEZ06hU=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FdkubHld;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.83 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=I7n0Gb1hVA9JR1qUUqf2XYPX1Vwf4F4qkiiXI/MPmfc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797448690; v=1; x=1798053490;
 b=FdkubHld0pzELKWXn33/Zgd1capZpjM4Ya9LIEoM/dR3iQ1oSfczahfLlcZ6Fd8s4P9ZI0SU
 AQX+IiTM0xrWQeFuFHPv9rHi6pbIqCqnKx4xkHzvnSHh3hj8REj7XDiVy0Jic1RBzQJ5ZAP2XJ7
 XDSsO2HiCzhFYvkzUtjpMZXk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4b986c6c1c5cb23d;
	Wed, 16 Dec 2026 19:18:09 +0000
X-Mizu-Trace-ID: 4b986c6c1c5cb23d
X-Migadu-Flow: FLOW_OUT
Message-ID: <a40e3f55-ca65-427b-996e-10d1f9c678f7@linux.dev>
Date: Wed, 16 Dec 2026 11:18:03 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Test uprobes and fork()
 with busy mmap_lock
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: alexei.starovoitov@gmail.com, eddyz87@gmail.com, memxor@gmail.com,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org,
 x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <20261216034126.786115-5-jp.kobryn@linux.dev>
 <sashiko-outbox-272020@kernel.org>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <sashiko-outbox-272020@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: pa751q1tiyxz3aqjsy88wjdaj5ne9ccu
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AAFEB180003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797448691-792210
X-HE-Meta: U2FsdGVkX18ui80L7lmVz3hhAyphwURFsmglkS6E52Vht4PS7EGXHG6CJgeBvWDx7bp7o3b7BEmaLrlqjz3DxOqvWkcbP50gn4nkkNZAGHsOuAFvjoP2S9nn4c/qK/FG3IRFkqiXBfNHdQ1YeaPQw6h5cdjFPdJSljpLdUZ8fudneCSYm3PUxFCYoRIkPsBnsiWYGPOGuQwbWYtE2ukPLJvf8UyETKaEHhIudo4KsVNH4FLDzgLcDsG0zpIT5OLI3Pk05S9phrrEbXWmRZz9VPXEQbViSvBFsIDqIpeqSLCfyiFvZP20COStdZBf4mAT0V9Gyf9pYEFMXMNPrl5GLSErf/DpLu98SItuyE1eJ7maVNtVjiEWQTjSr2MhvAkUgrTjx04HOFempHO/v4CPQrDBjVz8tAUnxnLODg+d1K+KZligYP4QJYxiqc3WMV1lBxVvXmplDxl8Q4UmkB7tONvrKEQmjugVJ95HLvIYBbg2vnmdxF8yfVo2qAFWbHEcOCdvTtwxjfuV83U8QEfCIhmQcM+wHZTZvNmvQT30YRCBURGehzmDy/bcapNgaJfBH5ma24IoLfffdu11cn4YLBstDhj08Gh+L8ObO1MW2SkcCSxnH1YiYkKpsRDsgKeOIQxUM2MRwAAphjDQ7vx46V8k1SOFyjRHM1EM6H4VwMhYxXTL8p6yoDQkKQqv6FkK/pUJpnIh8mY+xk1QJpONjbiGU7Al4YpL0UXhaP82mJZetTyQupEQfqMHCiEaDSlrSeCaKF3trpVhjrs+xXxC3lzV1/6cyXxuDujGMkuKRdMP3irrou7P2JH7gKph99kzqGAXyVwxewPcoyT8SF0hAUoAf+HQhXLzE6eiCjowsevgfbnPWt8w6WmWtn5mg1NVyHv6EOYDr7FmHwyWWDa0XMCh4qYfBD2ifMLP7XhiyGJCstgo7GZg0yi8Pi+4MRWujDC7yhDJWGAiZET+1l5
 O17BE25A
 zfbXkxFzluMTAiw0mI5NV9BNL5DwI2RyFMQZ/mtEbHoPsoIX6b0p7ENsj+cgt/t2ZZOh9pAfFJtR0aHe/17c8ZjFcrDAheovw6hw3N3Se2E9PvBikG6Yco/bYm68Fh13m1bRYSpXVf5nSxxGIBf3suAr6vC8j4ee/tUDhVdxx3ZmL6tjNgwTE4KDP7yE5LVpzOdIYQx/p/0wV2Cu9ZIBhFKg0dM2ykBc2Nu/weiP6lKkb9C3oMTcibcp6DZBJhJTZg5msXEqCydu3IaJZ/kBRmPq7k8L9Kxr4VKehE+VXJW5l0yaMPLgHmWT+NF/mzJItkJLVQ0PxVbciLhjxvwpWaiYsomKObyUUwR/UJoi4kcUSzoxSaY4CHiuPohTgBdjABWXObDx5dveMnn/DFJJbAYMr0dgdCm4q9QTk3dvuReOAtxUhBZ6pEL1eO7+vm7B4wF2espD9c4WbjSrsg9S62dZ0XCNhCHru3MLYCbrUHCP0p9PqVHntmBf48yWXBrAqML7Df081P4g9TgsUqeOwrGQSKP9vzK+9e5XiOKXKXhuXJOulhmJuXLuANHbuwFJPwzyzDCFN9thbbjfRiE30Hhbi2cUMBSS8kj4BT+WfIcn/7TuKG3vtkVIZSZxWRBBjCFSj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 7:55 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 10 potential
> issues to consider:
> - [Medium] selftests/bpf: detacher stall and fork deadlock in
>   test_fork_inherit()
> - [Medium] selftests/bpf: missing MADV_DONTNEED skews hold_ns in
>   hold_mmap_lock()
> - [Low] bpf: multi-line comment style violation in test_fork_inherit()
> - [Low] selftests/bpf: 32-bit AREA_MAX and size overflow in
>   hold_mmap_lock()
> - [Low] selftests/bpf: unadjusted insn read in start_busy_process() and
>   child()
> - [Low] selftests/bpf: unchecked division by zero in hold_mmap_lock()
> - [Low] selftests/bpf: ignored MADV_POPULATE_READ error in
>   hold_mmap_lock()
> - [Low] selftests/bpf: error paths set sh->ready bypassing
>   start_busy_process() check
> - [Low] selftests/bpf: uninitialized status read in test_fork_inherit()
> - [Low] selftests/bpf: TOCTOU race in wait_for_hold() between in_hold
>   and hold_seq
> --

The potential deadlock will be fixed as mentioned in the BPF CI reply.
Most other issues seem fixable for v3. If any are ignored, I'll comment.

