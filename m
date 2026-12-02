Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C06EA606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KhySN2Ne
Received: by kanga.kvack.org (Postfix)
	id CB9536B05C7; Wed,  2 Dec 2026 11:43:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C43AF6B0629; Wed,  2 Dec 2026 11:43:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE3626B061B; Wed,  2 Dec 2026 11:43:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 84D0D6B0670
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:43:57 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7A10F1C343F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:43:56 +0000 (UTC)
X-FDA: 85499614872.28.8321510
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7885D120006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:43:54 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KhySN2Ne;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf29.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.46 as permitted sender) smtp.mailfrom=jthoughton@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796229834;
	b=ESkhFWL92yHruIJMNvtcTNmV/yC4OjPxljV5DzC0Gis0cjkEhFr6lOX/s8/0snWMVLfxlZ
	L6stLaKMvE8NLSYmx78K7tXJwha2AeFxdZp1gp15grx+mI7G+80GrK4bk7L8EL0siNtyXn
	cVZEcUbUIPUI6onayG6wevvx8CrotxQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796229834;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	b=UCry0+AlKJgXoNqsdJhnXk7AyXhrXOKWSMbeSjjCHGyN7m5ZT/2hMJyOkDRWKH8Mvir6vC
	5Jjl5jTWbkqDQhI+DIJTzfU6kZKYBM6rOOPEg/eoSzlVLN7coWRFxb1pxYCijqq0NwWW+r
	HxJwWMq+1ilI7B0Ak+0go7gE+YFyMfU=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KhySN2Ne;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf29.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.46 as permitted sender) smtp.mailfrom=jthoughton@google.com
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a1623d0so1722661866b.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=j4hPNY/5kfURc+AE5nUCMrMfS+UFUFS4gXD7hhhAUzc0h9yeSTa9cNSiAsFdXMAX85
         wmzJCZooo1asyw+CJNnkQJVcL3VNQqaw9vifNW9nhYe+YNLf8UA0AATXTQNrJyawss30
         HrZQ4jyRbcHvTOp5JaTwy6JtumCldrgT7+fTDOCB1K7g0ceNxTxGbzwk51tHksKIIcpM
         H3MQnYoMr9JwpKJSv2mjBTTUUd/dwMiTZIcWUfcLgLgBooR8TDLvxSHyM989JGcZOih+
         FEZ0GsUAlRLx6bYTp3wxNsp5+7R0nI51SdMyaKB/uSZiRzHtKkJSI8QhWp+kAOD21yoq
         sIIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=Q37M6mLCFFpI7iXEOCuwQjv/33BOXNjpEexFW6qg4CM=;
        b=q+OoN6R1cvMqe+un2ZABipdCO6UudvvZj112d7q7bTmYFVGrM5CIvuc1ymM0DmTH35
         tJ2vPIKnkYfF61ftz0xY4ivnvy0HTSHy499imiq5qEmdaPe913hMhv0ONSCNu+ePumv7
         C4eSCxhVKT/pg/Hj8oFpXF9gFVYqyCwFeZAQbRy6gxdWAl3RQugTSyEMK2DwNvhELOnZ
         nZfAN5Yq7loWCPvUcXjyQZZc/8rMH+rmtk0mzWblEgl+JXbA7jmeOzvx2KvEU73y5en+
         6pUnEqO93rT8hLMH5rRYDYnodXWnxbHpvS0ighJhD5QO9kIZZnpJ589PTNWqwg/ShzaO
         pAMA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=KhySN2NedYfrgz6rcI/vsfhsrD0Ww6nS79kkZMRvF5O6grZB1eC+I3A3DMrddR+YLJ
         F389f+t1wC/rzc6Xfmz/Ij53K+Iw/YvUuu2JUopfkdMozKJgvDXHoLP23VLt3Qcu1cWh
         IQxOIYIsufv3UNM//rCF2GmXtL3Q+ewYcLnWdbv5o+/HsHh1knRklVSm6GIBJZWUg7cP
         YRKInAe78HSoX/OuhiuC8eNq1IHNFAW0IAIXW+fsTEjGUrtYca0wzYtOfkJ4B940R6vj
         OkGQi9mR++Q6TeL3TL2QtvlKhKJ/9iOcN2kuwGb0UjDzGgTEMnrlvBford+yhqfIY+2B
         SN6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=sDigVWLwo4n8Ujj+vChJM7c25Xlgz9N2Ea2OJa4pkSnGFOIBCPzEFzkkvyLMzfKwx2
         V9yiPsBznV+7Oa/Oei57/4dk/qeqchvIWUd0WWdinIC3fDHIqtXqAChdK01v7cbc8r0r
         Ap92/wD53xm4IPXaq05F3nK8Za9fs2IW5zu0CYXd8XASV9cZ/EzNcbiNst8/nXLTH2Us
         IMZUzsEbwQY0UZVovlw0hxpFSzFCjYrFPjHRMzfvfnB1Phc8xNgGi7oUKY6iBQGAEKGJ
         ezNA0d9rcp2bXu6Wu+KDpCx9Qttr/9SOc5bJ4Aybi8yHnIhFgPNO4FEE5R6Fa4Edl/Tu
         CjWQ==
X-Forwarded-Encrypted: i=1; AL+hErGVFCLMq+IlYyW3ZRROhe6n+n4VS/uiQ2p+pLz9O84dOeIctoMHIusQXOUZMDb1IPB46teMvCTl0A==@kvack.org
X-Gm-Message-State: APuU4Z+3HGAqsulyOZWL5cdcXBkljY3hcFt0LVNWpLKCezfV2mulDOyG
	WNiOvmVniL4jl3jP+MJ3yRrbiRfqiUBETrIz7rlz9j9kLjbyEdIH/PvsGfqIzsM0PE8+N6mDHCN
	vumlPByLHvIwFTzQ7f34BmgkRMM1BvSBZOPJjRTVM
X-Gm-Gg: AZFdTZd5DHQt2SG+23kzWjev+rjA/+dVKIgr2q/K0KDwZHSjyyzIz0Uh4zmq1gBOgmf
	y7QvwK4anaP9bzMdjNUNXL6R6auiS85L6/ewoBl6XL680GVyancjL3znqsBB/ksOFrgpe5lmR9w
	nFb1c0hzThTSKG15KcstcGUGKlGiRIY/7/a8qcS0nVlRSTNhETDd5hjR82xm3WhWMmEk7/VqWX3
	YCfRxp3+WjmqS1HbqZW1mePYIvB6q58dmxOTl3nLeC0qsoF5XuJSiBziuAeR1zrZeXLT5rwr+sZ
	BVRhgJdATJqEboG+osc/hBXX3KkisEcV5l/yxOrSYJUw8x+OseADB5psXzKXO27gTys7lA4o76S
	Kmg+JywpKTvlU25rkstn+Kd6Wa2r5lmLwrBpXVdivENy2OYrkVbMcivtv43r6teZphK96JwHx2K
	bp6+1pXwLOwq2PRH8Sm/34h2F4MbpCSDRrjEYt3ZpZTHSJkQKtPlt/rXQL+sh/wvynpw/HhGgaW
	3qWZcMM
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 3moakoc3mmiufw46qoppgjd1css3mbww
X-Rspamd-Queue-Id: 7885D120006
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796229834-769070
X-HE-Meta: U2FsdGVkX1+NdZ9QwejHiHFVXbeqB3jRruwSjRHbgOLA9XDJFcS7MZKYUfxy9IJb0u0q7DVJx0OrT9mEU52ccjW9DakddI2bEF3uchO3/OVUeVFCy70tUBJlZKZkp/8HbXRyc1zTn0AWQ0njBnt7uubs21hqGh6KtOFhnPe1Np+I4wva5aM92S1+mcucWg+VapRunr7WjPQjcs/U+Q4x0TDI1MB3F54jLkvTpdaJdZDtc/53Kb+0k9WjNZOGAdcEw7t1x4yVz7aMHwd3bbvtK8lEgkGyN9Td5T3Jb4rKDr9HFs5J6MJFlCCpv7Zj7dQAJAmPvoZIMDE9FoFBITbiTgvIGUCfNcLh7xIYgx7Y+H2loFsRmYLKbwsK6kMJkUe0Z1C5zHeAsaaXk7/XUBN95iSef0oXwKsmyqrpLhUcmmjvT5E9siUcdOVEYth0aBQsu3WMmO+QNswu0tixrBEd8N+U9CtlMjWJmfLqOT2W2T5M7kB7xkqKFaOPn/T+fl1JKBlT0ggwj6CHwJdhA+UwSHM6PGAuNB5KcnuwlNLveIJ9km1UHPbc2fmnEVkTFnRFuo4TvArR7XzHNYCZ9016Nb82ZP/6G4tPduqFomeY5lNuFAmP1WrBTUM6rfMgL0JdXe8xtnASfnJJrmV+nziUFjik0eGhOQb8hQdW2hstzJsELaJNRMZJ9ZdV6xJ8D37axEQtJhAHX0zqAmWdrQUu1HyWCd/oEgrcSV9YFVytw7+QUJHFtC2Dx0pbXnc89NMyeCrb/q4iPFDo+LjQFjrJTmmro3luQ4kKjQ1zX+QnVm6cw7juhVTD+fTlkT4viaMwXEwXhYXZUpv+Q1PsVltr6TFX7thrRX9EqlIgAc/tbnbfQPQw3zPf5umSuPg9Ywcc9S9Bfe9EPCRG/OvZfQy8ELIBFk0RAz9fLzm8+MjpNaay1zFIBp6QHKZuC45fpJsfxsymbZShke/+vNGe5l/
 wV6WaDC+
 tG7dSxC+LOPqHEfuvzTExXod3Vg1nKBeN1axAxDj+RARKrkQBr1SI/Ecf6V5/LHS6v61KJgY26CiNIRqaqN5Q9LnkwZ4m5/Qz18bI7kC14wdpmkzhNVbYHqcf0ytpkQacqScZOAEY/flreot+7uAdhhNC/C1AmT3djwM8vagyv2GtabNigS3BSePDOb3hATF/OEDGwV40cdvWjm4m8WH6aMIJGWp3s+i2DnDSRrTSLsL1yaiAgjmPw8UGpGgx+LXzpnb/aCNdAKJp89aMEi+QHeUjdgUJpoHZGWQu18wx/Rca9KRkNnNM4UE6gQBORP7apBmPoJvF8ofBTDfurgLbCJY1/cAM1OxvXMf1sPYSKh5XfnwHBxk5T2VMTa61tsjAnmTvHtkh6sSR7mzI+wz+HY3v1bQIu1lJazWmAM4w6HwmofKs2LEZii3YwIv3jVtoAkZqYW+3o9Kwj1DODzMNEdeQ6loyaYtI2MR4Nq5x6ZviprQ7lVS7Vl800RHku7204hByr7J7XYVoqQP4gf3s3+SvgLbO/PhCZxFOQ00MmBaffxbLuRUa0XApLIw1bmRT/rbAe2XqO7S3Dhdi0xKAjZvH6hbL0y4tD3Mc080BbP8zn7TqjLpEqaAARQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/

