Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87F8A606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WPY9hD5Q
Received: by kanga.kvack.org (Postfix)
	id 9DE946B05DD; Mon,  7 Dec 2026 16:47:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B6BF6B05DE; Mon,  7 Dec 2026 16:47:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F3266B05DF; Mon,  7 Dec 2026 16:47:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 71A7E6B05DD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:47:48 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0F6AA1A0996
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:48 +0000 (UTC)
X-FDA: 85518524616.28.97A1D3F
Received: from mta1.migadu.com (out-127.mta1.migadu.com [95.215.58.127])
	by imf23.hostedemail.com (Postfix) with ESMTP id BB75C14000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:45 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WPY9hD5Q;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of vineet.gupta@linux.dev designates 95.215.58.127 as permitted sender) smtp.mailfrom=vineet.gupta@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796680066;
	b=OfAD4esQLBVbj8oajnagYuxjE+ApcPIf5YIA+aL1OpuF80eO3EFsL5sGxdFamaQevJuQ8X
	WIGnskPs6bPGMj65kqsRdvqWwTnywITg1IZo3amK78+Xw2zqbwumTkF+Cp68hEsW8ztnSv
	WbAIw9MbcxV0uR1NCztubY1hip1AceQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796680066;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G+aalf1kOTz9HKMrVrCvEuOeRcQlbQ9MewD5X4kYblE=;
	b=U3nXLGgIhcYR0rgvRzTga1f33++Q0/1OFYyNBpSpj07ZypCappTxPQL8k9CzGwqRrc6Lmi
	BwYfGKSAQxob7Kc8xAo76Qe5IyUyt/wauvAVlx3Kb+xKwhykkJUVm5G6KCWR8xyPXZ8Dp2
	PZLIpxXzgrAWxaeoSzU0evVbn/PKzew=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WPY9hD5Q;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of vineet.gupta@linux.dev designates 95.215.58.127 as permitted sender) smtp.mailfrom=vineet.gupta@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=CiTYk3KHl1QJifOh0Qbph2dZLa8fBCarZpQ1h7pgMiU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796680064; v=1; x=1797284864;
 b=WPY9hD5Q2W904wrlZOiI0ZSRoT3D2O364cUstHXb0bRpHk4YnaOuQ4NcOMgmpAP9HeF0V/W+
 OzESm1o1UQASdnwFSmh77JP6cNXVKNcF3DV4q4IntorfzRH5kn90k1W8UHpyw+l4b2NHJoyvlg6
 JUw3JJ2WwlbOQIt3KIbFi49k=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7f5c2678c9b68755;
	Mon, 07 Dec 2026 21:47:44 +0000
X-Mizu-Trace-ID: 7f5c2678c9b68755
X-Migadu-Flow: FLOW_OUT
Message-ID: <18dd786c-87c9-407c-88f5-51b6e6303cbf@linux.dev>
Date: Mon, 7 Dec 2026 13:47:39 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
To: sashiko-reviews@lists.linux.dev, ast@kernel.org, andrii@kernel.org,
 daniel@iogearbox.net, bpf@vger.kernel.org
Cc: dennis@kernel.org, tj@kernel.org, cl@gentwo.org, linux-mm@kvack.org,
 akpm@linux-foundation.org, chris@chrisdown.name, acme@kernel.org,
 yonghong.song@linux.dev, eddyz87@gmail.com, martin.lau@linux.dev,
 nathan@kernel.org, nsc@kernel.org, linux-kbuild@vger.kernel.org,
 ndesaulniers@google.com, morbo@google.com, justinstitt@google.com
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
 <sashiko-outbox-254975@kernel.org>
Content-Language: en-US
From: Vineet Gupta <vineet.gupta@linux.dev>
In-Reply-To: <sashiko-outbox-254975@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BB75C14000E
X-Stat-Signature: r5k6hqr8af1w7y5whwss9ambg6kkuj3w
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796680065-602490
X-HE-Meta: U2FsdGVkX18qK22nZkwXDUHqCPuyxEIdruT2BqC8Nsrgnk0PI6sAbV5NscJa3xmBH4XbFNXujZYUfyI+36x3zkd/GglwFYNeqcBjCKbzXuXU61HyxdHiOZX00trfJn34iHHgUztZuma1Et79UZfiBCdBb4a9C+00+okDAdIdekloYvxwJ+9RxjvybFhT2TURQtTWqZgpGybB6+GwaN7YQ2JIH2cH96/X09AGiII6FeA9YwVR7IjqOJhq0VDC4MRTmfrNaLc7pRM6AYpjjFwxVp9bF5dbhaU14EDYJ5SeCUufSZyblP3hK6zRaHdo8pHsIwHReODLWwcajueUiPpwtar5Ly9EN6B9RsV8bjX0WBXleWgmbZ/S12tz+DMqNqtkk7XbEb0qz1Q6zQfSj3LI0waLJQmKibaJ6LLtdLHjEYzgE9h+GkxM3o+egTxCcAJWO5Cs6fvq8iuIDJN2eOeIufaX+QXjdgi2+pV8yK3PJPeY6IyHBTIlkvQ6U8zh6lzysGwxhR0xvzD8psnMa+rfr1ReYm2JROm+U155MATKwVGfjVmOiKKV+wyBqoJqO0UvCGMextIyq0sCXRE6WobUwLA/xDr2B91d3t/x/Z1v4HpWL25g+JxVvJBQUZls0Md/B5mH79lzoYOTJfBI5vmBpWuPgBquQooDIfGgd8wne/2M4Tv60KArjNmZ/FG1Of5gd2NuuYd4KMA0RYf6VrCo5dCdIinp4d8VhcDb4Wyi0Tjc1bY5iMczVwjJ3TepU5cn7p+E2FLrvc6jWBNJsdRl5BvM76HqSlPRBdc28rqqL4r32YY8/JgeDy6QO0eNX8N0V72Yp8lpa+fVdRvinAUoszUx/3RD+TQXF8awTOJL8B5u3Fz2lEJCt/D8m44A04G5PvVUj5T1yYw1Kbm7IiCMwWWPgbbRa1HG1gKXQwDGGzi5xb97wq1Vir4EGcHaU9A1sCbnbAC4gVndQpsSkbC
 VjDM0s0b
 k1c8tYXYz1r8ZOyF6TnjlcgEApHm1H0E+BRYo4Zy/MCZiyJn7d6tHUHkncAINn7xY1YWzE26+4IEibToaUuj5T3mU+1Ut2cOzA0oas9+GtzoYdYAV9JH8kxws7aEZRWjJxMabcgO6dXKmYGvRtV3Uxq4WJk+ogHAiLgjaYY7Ekxsk6mZR77DARqdN9QRJACPT+slzQ7fENIJJ7R1IGv03rCblB2Cm4aLhZ7Betb8UV6+pLHX4yZJ5HURZFLzMyeITKd5o0fOM3FkeB4JqpvrJRytx4xmTBE40cMMrCSLX2iFtcLOzm7SQy00xGKxBIhFnA8tzir2h2uhVop8ezEaRF5jUIjyXW8KompjspNPAOzNZQoTt6m1fyIaGKxfYlvmg9OySn6XjdAQ4RBsjqfazVWCnOpGKQwwR38QH81hqmF5w6xfk9CkIPPnGe8FU4OohQyU3CUmH3sptsU2GdRA6E+jjoxOMZwptY7Q5HOnxUxiPgRfodz1ay2UREX84TRUUVyhKxOCpRHm5dQS2mq/JEIE7S1jXjgjLbN/FWAcuVpwRhx6WR2PeWxzDequpxrZ83D0h4exaGN9jLaRl8emps4H9+g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 12:08 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] percpu: missing Fixes trailer for commit 9216c9162378
> --
>
> commit 2d0a97d09df486ff2765c2d9c7dd9d96617fe41c
> Author: Vineet Gupta <vineet.gupta@linux.dev>
>
>> percpu: do not put btf_type_tag on per-cpu variable declarations
>>
>> __percpu carries BTF_TYPE_TAG(percpu), which records that a pointer
>> points to per-cpu memory. __PCPU_ATTRS() applies __percpu to the per-cpu
>> variable itself, so DECLARE_PER_CPU() and DEFINE_PER_CPU() put the tag in
>> declaration specifier position on the variable's own type.
>>
>> arch/x86/include/asm/processor.h has
>>
>>          DECLARE_PER_CPU_READ_MOSTLY(struct cpuinfo_x86, cpu_info);
>>
>> which an x86 defconfig preprocesses to
>>
>>          extern __seg_gs __attribute__((btf_type_tag("percpu")))
>>          __attribute__((section(".data..percpu" "..read_mostly")))
>>          __typeof__(struct cpuinfo_x86) cpu_info;
>>
>> and GCC warns:
>>
>>          processor.h:232:36: warning: ignoring attributes applied to
>>          'struct cpuinfo_x86' after definition [-Wattributes]
>>
>> which -Werror turns into a build failure.
>>
>> The compiler is right to object to a type tag on the aggregate, and the
>> issue is fundamental: every variant of an aggregate shares one DIE, so
>> there is nowhere to put it. clang drops it silently and GCC warns.
>>
>> The tag is meant to record that a pointer points to per-cpu memory, and
>> cpu_info is not a pointer.
>>
>> And this gets worse: for a pointer-typed per-cpu variable GCC attaches
>> the tag to the pointee, so
>>
>>          static DEFINE_PER_CPU(struct bpf_hrtimer *, hrtimer_running);
>>
>> comes out as PTR -> TYPE_TAG 'percpu' -> struct bpf_hrtimer. The truth
>> is the other way round: hrtimer_running lives in per-cpu memory and
>> points at ordinary memory, while that record says it is an ordinary
>> pointer to per-cpu memory. clang emits no tag there at all.
>>
>> Add __percpu_var, which skips the BTF tag (__percpu under sparse) and
>> use it in __PCPU_ATTRS(). The cpu_info declaration above becomes
>>
>>          extern __seg_gs
>>          __attribute__((section(".data..percpu" "..read_mostly")))
>>          __typeof__(struct cpuinfo_x86) cpu_info;
>>
>> The pointer spelling, T __percpu *p, is unchanged and keeps its tag.
>>
>> A side effect is that an x86 defconfig built with clang (not GCC) loses
>> 140 TYPE_TAG records and the 140 pointers to them, and .BTF shrinks by
>> 3360 bytes. The reason is that before the patch, the tag on the
>> declaration also tagged the type of the explicit cast in
>> __verify_pcpu_ptr():
>>
>>          const void __percpu *__vpp_verify = (typeof((ptr) + 0))NULL;
>>
>> clang records the type of each explicit cast in DWARF, and pahole
>> converted these types to additional "orphan" BTF records, not referenced
>> by any other BTF record. The verifier uses the percpu tag only on attach
>> function arguments and struct members. So the loss of these tags is
>> actually a net improvement.
>>
>> Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
>> Reviewed-by: Chris Down <chris@chrisdown.name>
>> Tested-by: Chris Down <chris@chrisdown.name>
> [Severity: Low]
> This fixes a GCC -Wattributes build failure and wrong BTF type tags on
> per-CPU variable declarations introduced when __percpu gained
> btf_type_tag("percpu").  Should this include:
>
>    Fixes: 9216c9162378 ("compiler_types: Define __percpu as __attribute__((btf_type_tag("percpu")))")

This is more of a side-effect thing and not really in fixes territory.

-Vineet

