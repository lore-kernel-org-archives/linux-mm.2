Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C557B606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kpObvLBm
Received: by kanga.kvack.org (Postfix)
	id CD04F6B0639; Wed,  2 Dec 2026 12:29:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C81446B0645; Wed,  2 Dec 2026 12:29:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B48A06B0646; Wed,  2 Dec 2026 12:29:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 959356B0639
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:29:03 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8CD281C354C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:29:02 +0000 (UTC)
X-FDA: 85499728524.25.0330CEA
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf19.hostedemail.com (Postfix) with ESMTP id 99EE91A000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:29:00 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kpObvLBm;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796232540;
	b=VoSu4vZBP+N1S3hFqOEh/YPBf5zKKnHmYwoL2UyGItF3w0jvojnBiG4QbOLT1E+tLwwAOQ
	ILTdRRKDPIUkL5p04GI68k8u0qLAkrg5ViEeMQJBLpRrtLskXwZ/EeNrc2Y2jR14/V8p3t
	7XilRJd5FPbIgs/N5EG93KyjjX+6KwM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796232540;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
	b=oTpqxqvMUQR893ZCjEv+nJGm5Z6pZtanW1M7SrRKvcBNNjlMnT4jv001JdCmki7W5UmOx1
	yy7fYSmnFLkRxrGKEDFa3utXULa6oBLg88+2AZ9DIBz8ZSGmer4Lv3XU/+lVHwNAgzj19n
	rwcmicze2ixD9Af6SZ03uPUxOa+RAao=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kpObvLBm;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso135947875e9.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 09:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232539; x=1796837339; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=kpObvLBm/XCrn+EDGU0HUcwDe6ejOYLTxL/VbDjMCK9nBAIcfxRadtsgnvXsX/56LG
         h0Fhjmw5rftXeJ7+DL9/bbQmMxjPy6wRGZ3ClLGC7K1HhEv28yuREpfNe4O+pcAAIkou
         RgcB+yYFZ0U6yLEUhZF7u5mI6o8TZMh4xr+orSjdefjI0MX4BgW1FEuBvsFppEocB9tv
         L2Bg/E0uJ7SIJRrbE0FrOwqOQ4BDEdtbqjbhmOo0oXv/D7sgAj+mWAGIMQC/j6sePCS2
         rzlNsxUFLRdJWgnnxuRM6h0gHEjIcidtGK2AEFMwHMRKwjdDnT/p/RHq1CPwSRTwwRh/
         5k1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232539; x=1796837339;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=xqS+NilzFZSXxd0mzzMq3CDWXTNFWZ0sDgSZ3dtPuWLH4wsD3WlBxqn4uRNswDomrz
         RKH2fsmsh6/Dx/+qHlCCueeeEaNUPJ8NHjRkqnvQXv4yXXT5frKPKaQKeMTnq8g3E/Ed
         iXDnQDTou2zzdzjjTbOlQWsyLEtQKdqvJKgaKWIbwxisx1iDMbMRiKcB4FUW5+ZAdzcp
         Z25iiJpjc25kASyMygHNgZh2SVId/qqQRbdegrbpMxIL1C8Ecv7ooSQBRVraeD5lB38G
         +kwJoq3r1axS3v5Y+96fIQAeHfnnKZT7sqnNWOo9njDG6KFnomn++unubzIViDQHRIH0
         6Uzw==
X-Forwarded-Encrypted: i=1; AL+hErHQyqTp5hOjGF87XZbofxy+/gNgi5GTVWRbm/WxcFd1NE8Mo9ukU44yXmWPd6eo+vHaAnr/IL/B4w==@kvack.org
X-Gm-Message-State: APuU4Z9t39PTCmp6UkQ2CxMZxVlfBT+hM5+rgcZGIo/ShDGusBVjqSrH
	qftBS2s9+qnhUrcq9fbZiwaTgGDekmx1Q0JlYLpHcjhYbwMVRlYwmc/r
X-Gm-Gg: AZFdTZenBwpwfxBcN99v2vkj6xA8Osjz0fqpwz1uWjonYG6OFsUl5KFWPi7OVa7YOTC
	NWG3tdwQxpIDZ4Zzb51nae2cQ1To2bXSuUX6y+/ZHOhFk+6T3lH6rhehoAF3yTCK+Qj1qutlcKZ
	lnx7zIT7Rr0LwshDaHO/+BQLJx+WdO/A7509fJcICjEqSHPVhk3skfUS/LiINqsUMkr6fro3Kss
	YJHtfa1weI6Kn3ZNiVtlEb/oRrqC8LYIQBd+O8Wi13SIbw7W1wFepS8KpGu9apZBOBLEhGazr24
	wzhjzbRXmNV6LH7TBnj658Mo+k1XIK1fGL/I8lV/3h208Pm9xrJqncBUMFRnjTdT4PFcL1Tozx4
	XVpkpRSOFKPXHg8M00wgk5TuLS8UUvoXVn37CRQoPVl6EZ55jiKs2hJTrqwNFcmkjSiQ+CIC1qe
	I5R56cnooMyyoiPFNLOPL1Yg7L/zJ8wT7PAIOC1Kr1yMKO8zE4npDIx6Muo3V13uZNHRvlordxR
	t2oksqR681v/XeIfggn1Nd9J6hU/VoMDo93Pq5CaMQXX3zv2DQDAfL6x1tcpwlcENAhh2AItCFY
	U1lOGxxsLBIvgxJqA2anQQidRShHRBL2/zaBTmw8KYRK4Ek9Be4hGCf2cijB/bCY
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr834255755e9.17.1796232538885;
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm1882605e9.10.2026.12.02.09.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Date: Wed, 2 Dec 2026 17:28:52 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Message-ID: <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-8-jthoughton@google.com>
	<20261202083259.6a20484c@gandalf.local.home>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 99EE91A000C
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Stat-Signature: yf9gt3pn8zctr6i5jpfw4mn7jcfmy5ek
X-Rspam-User:
X-HE-Tag: 1796232540-666014
X-HE-Meta: U2FsdGVkX18q2qaTDgwjeiwg2iAsAcwuJFJwQs8xNgLzv8l5FpLmy3iVRIpmJT7Z7tQmdd4T9fAjoNynyWjKeei8DtOJArIJThQc0KSUo0Pb9I5age6aQpLmBUmWMlqV7Hok+i2PINgavaZyk6AFYhAb7h2Tu88ixYu6qf3y79EO0DjpVIIqAdLbvz8ULl3PoWk6x2Y2Ea3w1hKTDQjwy7idQQeQK8RrvR9hpCegJIq6e3+xHVD9f4+pAQf2NBUI4+uv40zHgh3jiz6yva1BSQgSynEAKSf5XmAhx50pl+TVit1whagxShRNqkSxAgFb2bH7ojaCkXuyIeq2p2gc7CgFxuf6u2zHmU2O2SEYVJp2tcHxvfwCSrkeF3XPED8cyx8MRqDk5DKO1GzkSBGU9eNTcFry2vhlhOqpjrL8wGkRuwnXcgAeeiK+6Czg4vtfjORqMLLvn6nnr7I7kdMi+8873tx+2rE2dbj4qWFywkSK0F9A8Dg1CVjM52Ll1vYXIZyl0/WboMRm/ztbQUucQvWgM2NQsdWdONZJ/D9jaMdwugelcxA48uBpWVuEFMBoyWsG4z2JO0dDb12nxyPkG15kD5IdaVtRkjsr2RE2HJSaxarqhZK547G5dtXwy3P7aRBa4iXjBTUniEtu8Ont7S7pxZEM3t6UO8T2YcHnPnwM9FQPY5YOpOlIhbxjMgoeh7olyCFQbvrLz8vZfQatEggWZk0zOU3q8oseAn3bilgg4SrAkfSEISo1Dfwo+sokHf6t/a19UhI/XwYvU0yjlQ/Qzlflh4lDNE4/AxGhD1OdbS51bUf+cUxKmXb2mFkW1yaQJpZKgrbDylhvrqEK1gd1RQUOwPccb/on1S3SnDqe30rnJ+8DITq9HsvU3OTlYvIvbybz7otRTy3p91Gd7HIcaDVx2C8tKQarkZUT3x4FLJm/hf8M8VixKo4OTptOcE6ACsaowU5q9TomXz2
 AWVxdKNp
 ve3n0LEmykYF8LnqBxCat4NPE2F2fd1n4O+9E3dF2OH4mF1JQnzsx2FOxfZg5Pt5WMKQLFsnKDKnF4GL0hzRXFwai6GBrqdZtNAef1JMswcsmAzoopErQtBrde0d68MLGuO1pmFaAFiGS6u0SITCRAMjR0we3KoGdWBzjkf/05OV4fNNXwq4Cyxao/b7bDmUYf9bGk657vdC7ZL7N8g8XaizqjJOLLo6zYn4v6N/b6kjYv8fwQIYH9INsvbGjlqA1v1rzU8aFHn3H0xSBGRkltduJN4bWSQEIFbxbkYLljjCkVatjBzOmq9HwMJBjkpTDRDLDtwxWU7VcxqKxjrozB+0VtrK+eOT23sIqi9dgzEgybuDumXh4l4oftsGwGjgJLAQ65TgqJHq/99nqKOXIpVd+/uS8Vi5EgThVQ886e5O0h87kaspOyqm2tbglu0MffcYBhDW2mvUGhpdtMfDOYdBjS3OeSGdh48zf4oWtLHUhtR92zTEX1+0P+Kn1PztAv26Hp2ewFy4hHV9M7nnZT9pbHyIp6ZRekzjoDKbx5kb3UYfvv+n6Frpp0JIPDxq9StuBj5EFFoKIFx1khj6qqKYvNsbU/v7n8EMJMlBW2K4jB+PbFgltRPo2VHzYI1/OajzWgw8F/SL+KDN2kXoyQDWUqnL8Tc46RR7Uk7Wl8p2qKndhPBWJC9QVOMnFIKMfO8I7cG8UmKUCHKsikHFVxhTaM4s1K3oWf9Mx05nMyMB8efw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 08:32:59 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
> 
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -		if ((unsigned long)str_val < TASK_SIZE)
> > -			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
> > -		else
> > +		if ((unsigned long)str_val < TASK_SIZE) {
> > +			/*
> > +			 * Synthetic events may fire in any context, including
> > +			 * kernel threads, which have no user memory to read.
> > +			 */
> > +			if (unlikely(!current->mm))
> > +				ret = -EFAULT;
> > +			else
> > +				ret = strncpy_from_user_nofault(str_field,
> > +						(const void __user *)str_val,
> > +						STR_VAR_LEN_MAX);
> > +		} else
> >  #endif  
> 
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you add
> a helper function for this?
> 
> 	strncpy_from_user_trace_nofault()?
> 
> Where it can be used by places that do not care if there's an current->mm or not.
> 
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Is there anywhere where it is valid to call strncpy_from_user_nofault()
when current->mm is NULL?
So the check could be moved inside.
Unlike access_ok() (and friends) this is a slow function and no one will
notice the extra check.

Thinks more...

I'd also have thought that kernel threads won't have anything mapped for
user addresses, so the access will fault, the fault handler will see the
flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
instead of trying to fault-in the missing page.
So the extra check only affects threads that have mapped user addresses but
don't have current->mm.

David

> 
> -- Steve
> 


