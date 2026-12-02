Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99187606A686
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AREfQEVW
Received: by kanga.kvack.org (Postfix)
	id BBD706B05B3; Wed,  2 Dec 2026 15:04:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B95096B05E8; Wed,  2 Dec 2026 15:04:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAB886B0629; Wed,  2 Dec 2026 15:04:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4E55F6B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:04:18 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E8305A7EE6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:04:17 +0000 (UTC)
X-FDA: 85500119754.02.2CDB6BB
Received: from mta0.migadu.com (out-92.mta0.migadu.com [91.218.175.92])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8357A100006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:04:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AREfQEVW;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of vineet.gupta@linux.dev designates 91.218.175.92 as permitted sender) smtp.mailfrom=vineet.gupta@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796241856;
	b=GcNCuLccVu5oJjBeRNPUePTSvGJ/gIpefuAsIR21KlU5lGSjdqU3ti8SDsE0SZaRrHMWCs
	lyMS0zyKjEDAE6HPGO0STdVc4TFUERgKBjUhplWs+WW2j5DhyeWfDGKj63Eo4lqpTf3R6B
	itIwkDzJ3XSzNdwkSrk7PO10ampLU+A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796241856;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x4dQZv4LjkDY43v0bHF7iZT7xdf+UeF9gQyp4hk2zH4=;
	b=t7SeJRHJq7dsGDT0Fkylalr/F2fjI9tSzquQXwpMwNTv5T8VKO3YzYfP1LYxHGA+gRyj2y
	YnnimbKuP9IitDMZfwMWzpRJONOrZkFXc3cpZyJOV2YjDsAceHM2435pyY8jqLnOGZ4EeX
	CALTo+4VsgDmYahGWF9meNFK5As9X6g=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AREfQEVW;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of vineet.gupta@linux.dev designates 91.218.175.92 as permitted sender) smtp.mailfrom=vineet.gupta@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=nM5+A1nXjSLbz5ntLmIzkTF8X+TAQ4v+s33UcKxNLbg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796241853; v=1; x=1796846653;
 b=AREfQEVWJN0fzrEDOrFAXyOFZyv9+Git1Cx2T7ojjkDYcWk97uGG9l3Neyb+uGtLnSYBCtcx
 wSyxidP8YHKgWgncOULd9vMgzOfqq4KK7Rk9cXeNqYgrwBTdIBfLqLrHbXfdZWJE2sWOeSqKqsl
 cNjplMZzcqZ51U5uN0Sb6jsc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4e23c070cac7c424;
	Wed, 02 Dec 2026 20:04:13 +0000
X-Mizu-Trace-ID: 4e23c070cac7c424
X-Migadu-Flow: FLOW_OUT
Message-ID: <71419c88-4411-4962-946e-d01968e44cfe@linux.dev>
Date: Wed, 2 Dec 2026 13:04:04 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: dennis@kernel.org, tj@kernel.org, cl@gentwo.org, chris@chrisdown.name,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
 andrii@kernel.org, daniel@iogearbox.net, acme@kernel.org,
 yonghong.song@linux.dev, eddyz87@gmail.com, martin.lau@linux.dev,
 nathan@kernel.org, ndesaulniers@google.com, morbo@google.com,
 justinstitt@google.com, llvm@lists.linux.dev
References: <20261117220824.609017-1-vineet.gupta@linux.dev>
 <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
 <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com>
Content-Language: en-US
From: Vineet Gupta <vineet.gupta@linux.dev>
In-Reply-To: <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: aa6387yb8dzrqnbh3koepqp3c73yyf4y
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8357A100006
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796241855-667461
X-HE-Meta: U2FsdGVkX19dEWG5WAYDoCwdIBUvJNhKX3LXi61Gxx9IufxakCh7Edueb2PPzSKb93uMKI/EtpbjrTr/TNCKq7rTqDAuRk0NCLhn6gSvYg5anQwHQ6NJ5uVQVOFsk5gZaAi6sQ9ql8ahSlR07cjc1bFidcVYmB1nvyCP5ZcNJZ/c3jPBnnV9D8AA9vxzJ+g3+O0zQn6hvHFeDJs7XIOhNSD2v+jV5eTnvr2jigH+Qg2zrtR0EfrhpwdrJo6oJlvyuPnYSmuTZpOuOcNzLm7a/2KumGZQo8UW0Zy84Y8U/3YWXz49vfoBJLjKWVyxsswNgtu1Tr9B+rWHnEOU56nnh8sF7VfvLwA+5LT/8GX8vyOQhQKddYmvunYoRtF9JZW7qT6es/qQ7sng7NaSSZUl/2rfBX+ihOu7AhbfvmrC4B4yid0ypYyAc/PkCOuHa79PRasOb5L19Q55ehUUFJC8OxCAwaIUZlWS5/wXS/pJrp9ceE3bUYxi+QSeVoEIeDBLo4yLSUJ0KUhiMBMeu7/fsvFs1rRJ55/WHlzZSAevBcmLM8ZeBp5bKu5l8hnqyQOJikf8NUfQE4tZ2mHRKpPzf+OOvlxusQC2UdN5sQmweL12tnk62M1Alqer2o7UVuxdMv3tvkt7lcNillQ0yeEBebc4mAC5mQAElE7X2nUwPt/IhMX+6U4iK+zlOWC54Ur9Vg60XA3oMLWdMEhiuWxo/XZyqJnAlr2qQwdsArGUUZx4rxxofFChzJXBc5WdbCIH/Ji35iZPucqRCQLhrpU0NCvKqcvjomfbdkQJH7FdwGsdNKyTsj5En/5vUPCO1pPYH5eNr1K+yd+klXuJB/geeVjK5kXMSZgQvx756HVn0YBjzDqC7wMjD/DTX+4j/8kNmJGyiFwCssSRw2DYL+k6EdyYxskpRIxwc//T4T3DZiGM2TsuZzwFIrdmm0NT7vqAHssq07/JQ7jyqhDktTe
 1zbiNAdP
 itYEI0MkHN6gqKICdiHSvrAs0Z5h73L0rXbi/USQPIM/H9Lm8K31KBGuccNcgNzVjPlG0OrmT1PXwm6ugAokFq5apCo0O5Tftr3OgvqGRj7zfQ2zo98GGpMlbSdAGJHzwfZrj9RkI6Ua3GJURNgeaMTCucC7sKsf79Ud2IRlcON8hNpWjEY7f2Lf2Iz+ga/FG2baBm+rxNA3jjYEN61ceOXfM8kFFxkPuk4rpEXzG/jEC9kd+EH3KNXxtCilHLgaaILuyvVJmJKchqsH4IuQ6Xs2Fx1kcyuOwJGg0jrSPQPngqQJ9133ijfjK+yM1aQHCc6T2p0xFGnSBue2MQr7wu67WAqxMrlMQDJbyAtycmtL+dLWolCX1ta+yEKwY90Q8WG/2PDJlzLltdF5HNg/gq3/sofZgOmeK+EOGEIY7RLuU+TwobCswZEf8eHreRFH8vbK04cwjFa2NKD9eOXUUR6KPzhXmX7QtLbl/CWXUnsebV10sJ84aLyeoKjxUNQl+Wro8aOlgWIT8ulk0tIt5q1gP1NRhI4esYz7CugZMs01vfMLsrq/FjDFuAvUgzuBfneYONWjkc5zYdxliIfHl8s+KH2vEzETP94a8FsgYBr0pg7PXiBVhxMPtzRCf/GWpf/CjJG7Fcx7RLS4ueGBm4M8oUw3nkcUdfIW+ySQlzTqIhzwVc4xBphGcYZdtXRbPEdUedg/MyW7PKcHdGlaOI28sAQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Some comments below, mostly for Alexei; Andrew you can ignore ;-)

On 12/2/26 11:48 AM, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 11:03 AM Andrew Morton <akpm@linux-foundation.org> wrote:
>> On Tue, 17 Nov 2026 14:08:24 -0800 Vineet Gupta <vineet.gupta@linux.dev> wrote:
>>
>>> and GCC warns:
>>>
>>> 	processor.h:232:36: warning: ignoring attributes applied to
>>> 	'struct cpuinfo_x86' after definition [-Wattributes]
>>>
>>> which -Werror turns into a build failure.
> It's a prep for GCC support.
>
>> Sorry, I've been hiding from this patch because I don't understand the
>> BTF stuff at all :( Would it be more appropriate for a BPF person to
>> handle this?
> The BPF side is fine.
> It's really GCC behavior. clang does fine as-is.

Because clang ignores the construct GCC warns about.

> It's arguable whether it's a gcc bug or correct behavior.
> I feel the latter.

A GCC bug was opened PR/128480 [1] to silent the warning but was 
rejected won't fix, for the right reasons.

The issue is btf_type_tag being applied to a variant of an aggregate.

     struct mce { int status; };
     extern __attribute__((btf_type_tag("percpu")))
            __typeof__(struct mce) injectm;

     $ gcc -c t.c
     t.c:3:15: warning: ignoring attributes applied to 'struct mce' 
after definition [-Wattributes]

That warning is legit: In dwarf, every variant of an aggregate shares 
one DIE, so a btf_type_tag on such a variant has nowhere to live and is 
dropped. clang just does it silently, gcc complains.

Thx,
-Vineet

[1] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=128480

>> otoh, Chris had a good look at the previous version so that and a few
>> weeks of -next exposure is enough.
> I think it better fits in Nick's build tree, since it's about GCC
> and less about bpf/btf.
> But if folks are fine I can take it into bpf-next.

