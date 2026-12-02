Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5677C606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I7xsMs5P
Received: by kanga.kvack.org (Postfix)
	id 28A686B061C; Wed,  2 Dec 2026 13:14:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2623F6B065D; Wed,  2 Dec 2026 13:14:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 177D36B065F; Wed,  2 Dec 2026 13:14:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DD9086B061C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:14:48 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 750B88040B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:14:48 +0000 (UTC)
X-FDA: 85499843856.06.DDFBDD7
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7ACFC40010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:14:46 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=I7xsMs5P;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf07.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.48 as permitted sender) smtp.mailfrom=jthoughton@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796235286;
	b=BreVm/rsEoldy+gd+24JjWYfMY18REkF9WQhHd0giAHjHDMy7KIaW3I5B0bNtYxImobCo5
	O2Z4nR67jB9kChdSZcSf0+QKPWkQkPRJ0nvJaJABgfWbj8VW9ikFkwfsGJkXcMyqQ4o7MT
	YGyMictY9h+DKv/5Esx+Ff1BLU4ft74=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796235286;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	b=u+X8dArXVQUBWyxkyFVq/c8BeiYq7Rsy078CS+egcgj29piAXB00dWDJRDusw2rDpwTTWQ
	fq7gkxkiegvkkSMxpD/X+4pEseuOeIYi2M2mgTjeJMU06QKY3bZ/1w9Yldv8L+6LA9P9GQ
	aw+ihDoRnC3Oszj7XCe5y+8rdl/KLDk=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=I7xsMs5P;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf07.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.48 as permitted sender) smtp.mailfrom=jthoughton@google.com
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2283468766b.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=cRnR6X13E7L9t0HhMi0IUjn+YgDFu8h0pdRq4xIlFFZ+miOkV5eMEpbmkoBElP3Rro
         Rz0fOfZBvWp8jutpvW++W61G1f0YUm6JjnarTCdedAp6h9gEIyzlZWzrMcxYvmTlv5ms
         o8MGVa3GLXTLHbkGFZ897epxzDqCNP9613lcjPP5gUXb9/8ue0g/xqDMTQ3/dx+vO/29
         PmxAiCUJZMnI6I0WTHUrvlYzUCsWtZwL7RIhBZc/SeOI74mB8F1Ll3olOWk9LPEe/kIJ
         SkA93wq7mIWaj9KEWiiQeu/xdepujXasZworHdwZvzs0uYOloL7zmJB5NCchUu0YQyQz
         7yWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=bbpwrlOkJAIDiF5dexCrWMgtZIi7clv9eTpw8osKxRM=;
        b=GifU6L8/WgAjWlQ1FZHMt4hAYzbX3d/p9WHfu+goq4VXMoi7d0881UvybVzASuSDNI
         gEcbuT6lgNw0Zipfc2Jw39JLSu1t2xlJHKzyNvE5FQvRTU16QRMkNCLdz93bbiL+Pzxk
         x262IdEXcw5a7RzGrdNdBNZRCee+J0f9JSdOiuYCDpnSkS1BqsWu3+94g71MizlYodLX
         4mQEtQcB9VIuSZawvl/c0eVrZy5KS7PkzMH6Avc8NrAA0QpYoWVqrrJPTUGVn4caMR09
         lIYR2zv6rZurW+z2xHFZ4wgNidG5aGP4Y1f+9WxfDrJQgSLKMVbdH+tax6WxgvxACMyr
         Ryig==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=I7xsMs5PcAoNyddxwDwIgO0PuJDSzU9TX5dw6j6bxEf0BOVEOKiLJPoZYLExQ1m3ya
         MCAQUvEaySvsIFZgDetSLD2nPQ2iu/cukkbuaKJUAdhEt7HsCDSsQrSrKO9uAzKpVIzs
         mCvZS0vePW6accSbfyMqSSpoKeHJ8Qi2qcut3k9q3RkBHxl2fRam/RUoOeSILA3VFNM/
         oOqwmKJb5K/8vubSw88i++B/tKObetLNwPYN4d7slq6NkC5ikkZlkTJm9BsoRgbKdTa/
         5ELy4JzxZ3yUo9y4NUmsghejSvyyuFzYdxZnn0a5QClZapIAbyISX4DWC9OCrHMrK0Vc
         1QHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=IEzaW2wDfr60NZf7/txkBLG/Y0MAheo0eEp2T8+Wt7hTwCsrhQabxIBZkyDPVl3ev6
         0L9b2j+QVtRbRZRd5SXGzsTwaHrR+4wuzuV8IcvWKXUbal6YSb9z5b1PWr15WV8MHo4A
         BDxUR2DolsQwbYJW/r8JQCok9tdwb1LFM2Mf99BSESsSF7t4oNagktHJRCOQidS5bHP7
         mO3Yy2H3De24Np5oWiSoc1DUhO62jcFBVOvjAdPpoNDNY3LBiNni7q/E/zqfU8WzPgnK
         F6/72BIdLxGO6ljBF/PonFrK4DsdSQgrARfsjirz6UvZywPMN8AVOxuvAkjxFY6fkdg1
         CjLw==
X-Forwarded-Encrypted: i=1; AL+hErF6MLQfyFbpfVBDJfzI/wrpsDnjye/ntmvNCH/ip2JKImWaBByjVi7ysZ5sslkScG+BCGL4DgbTTA==@kvack.org
X-Gm-Message-State: APuU4Z8F/czcIIAbfWxSGEHkaDIXjAD9XeVw6yA50IyF7Mf25qzJ+kId
	Z2EDwgMRDGDna62HkfS8rymnEeuSxpDo07OSrNcCfjD4f1Gvu3TRKA9+D0kg4vL3io55krDY137
	mlSZAuJN4U3WOkYSNlbBEOXcUHiAMKY7Z/hAA+sSB
X-Gm-Gg: AZFdTZeiuaQCGPYZRhHwz9e2xtPYC0mAUvi5ckekbWXd9s7Clqskz3h9Gop0eGOhwi2
	qUNK44baJ+A3VgkVGOMUor4RUeb/kfPyFXox8Teyf4ecqhwcS9yN6zlDYhuoC7oIC0k7l3SCZ9T
	NsJz13JOEB1Kg9kD69h+qsd6dIa3SnN6X2mP8DKM3f13bJ7hWROKnQo/r+JLbkcpCSIJZBp15rH
	YvCLMRXCe0nV5U+CRLubZxUnVMgQPHaRJe3MosBa2i6PFT+JTKydpSBUHCS7RDOKuQenJeWXVUi
	Isd4T8csrm9BcggSovm1PqyxyB3nI+eVNC7wp6GyfWnNutYdIR0T16gzjCnyia8/Fj9gj22VFtZ
	bfdNtYCECDejVKkmsuMwfCRO0Ss7Pobfm68tQF+tzYoAJ6gwJJmZz37/hY/HZ3OfI4rcrSbagHv
	Q6Nfvd+6Wrpw3vb/ioO9ZWb+p34Q3pzoJmHoJ+weVL9RARDg76IOPs3N4JNica6IBSItMx73WL0
	NsDefGE
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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
X-Stat-Signature: t7pca3byx1degfjrgjzy9xcuwdyfs9gs
X-Rspamd-Queue-Id: 7ACFC40010
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796235286-702599
X-HE-Meta: U2FsdGVkX1+N/6efPuWO+dYPi5tVD8AXpzmojzb0Ld1DaUGcPtnjtdEYGP6RZLsBXmvA6eBbgOsLQtBpbY+2ch42voWs1V7uDvrIs2ZPGRG9K8EP8UmugV27n9k8PMCXAsJCAD2uIgT9X2YlHt1OEf+jHePS/Sklh2j6Wur7tkNWmSTFcy3aQi82iqxtbDE+RacyfaljTeAiagY8WTmD/kkK/6nVkjai/3QilxHXyeb54kx5TsfNH8M8Zo4oFG5AlymMLoUE/zzm6bjNqLMG0wVDr1IiPUlLgS+mCjSw5/JStGkyme+OrrNcCUwZ4nX6OeCx9ojPmp96QGEUiV39OnVcG/1FCjcG0ys1+55UGrUR56y4e0HTgRfbljRzIPyIIpys5yfhIzpHJMbKfByrxJloYJpGY6HBtfHK5q6BAmYrnT46SwndrGya0wkYcH3tCTv96LUNqNhqBLwEIPSnnqjn3lddNST8lsZN8yOg4CXq8D6Wn+6E626muGEreD4nC6uaOyWmQKRkgrYr5sRSXco+4cO4j/QaNFP1vdMMJWBoDwmO8Jxy2RZaV/YfcZUD74TamSFDmSR7VYnJ2k1p8XDXwM/LsrG/GN7zpWvQrsO5JPHQXvslQAOhqOV+dFABlqByjwpPY2P10Wj3hVc794nXpR2/gGzhowNwyPQEgwhDqq+J6grmijh2xODLYHbD/9aCWAL+bvt3lpUNdzH8Ae3lLf+zkamXxdbQx43HhDWLLj/SXWbX+b9fP3T+ZZfpZdRQHZj7k+Uearyn61EVHMzPrVoXxcJmmEpY0cy/vUFzglQmEOlT+YbDkrebVrmi/c0ffw0vxbC9iBmXZpC9x26HiQ4IxL2BQTAzP/9qfgkstf/+USq4megZ236WEhAO/kP1x/Q8Vx6rZzmhseIVY1kFdoqFLcAwzqlSxvMtsXgw3f6h7R5Q4Pzkatum8LbdVWQltDlbKf4hL2CP30N
 7kJUmH43
 knO3KXqqTtckZ0aeI6oUW9MIMr3udgfC9mlgYS78haVtFCz/HC08FqOvHEXXv2F2gsxjlGLogGIwNHw6ot0tKucF6eZ99q/wjmxZ62zCWcupeJrP+H7/x7ugPWvjQg8pE5uvjqnLPhSLynGPirZ7TETD6SmODGWfAlYjes6bG4H85SPpIwPRhZVsOf+W6hKozHHrM5a+cJuJE8vyrAGcl/ynBJUDxIaqjOjw9EqD+5I2w+ff5kUlUzreOLmxg3OgcitLlaWzVfbzVQKinN2bsUjtG0kRXTpjzap2z/sZbs0L4jDxcdytGSdM1XGehA9RtqfP24f3iHA9sFCM3PE2gk9obq4OSJMhLIud9UbN2I/Sit1rZyThuFVXkJln1sTUpwGnsmFscxQgHzkdqa6YvomlT8gJAl9Xo1mLtHETv7XCVBzFYw4E1MZO7BbC0uRb5IgjW1wLkmAaBl02Rmqs5+ILjZ4aZJmMG5JoN2QalgRqu8ik4LAE7wVUOnb8NnDRNLJKpwKHm8OYgsXd4aOOlwx7xYVEtk3JsamN4DAdhf6piy6WJhteb7Fe2hgKy09LidLiMdEaotoxSRXxH+GhnVQV36tDsyT0htHg7avrQssRbNeWlO7f9kVlL6OQ7Q9z6o/kg2yNuFYESSuY8YQbxqqq4q0MqQGIZ22FV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!

