Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B30F7606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XPzLF/cx
Received: by kanga.kvack.org (Postfix)
	id B2BC46B05F9; Wed,  2 Dec 2026 11:23:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ADD426B0667; Wed,  2 Dec 2026 11:23:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A5656B0668; Wed,  2 Dec 2026 11:23:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7764A6B05F9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:23:49 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CB939803A0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:23:48 +0000 (UTC)
X-FDA: 85499564136.20.6E9C0A6
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	by imf30.hostedemail.com (Postfix) with ESMTP id CE3BD80002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:23:46 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="XPzLF/cx";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.42 as permitted sender) smtp.mailfrom=jthoughton@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796228626;
	b=dAO1xdAMxB0csAA0MGvQu3QN//6WXEWSaRKTnYwIz3brGxk2K504RQOJqgAp2mCytay8nM
	kzL1z0xi8BHXxKRw+SHecErWQ8hxxN36qt7fsq7i325kEmTLR8GWXS4U7HGvvVyL0Pe5LM
	w5f+mpesfkuSnL2wQBV/MUlHawl26WE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796228626;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
	b=30lKt3zCAu08r1q0z6luGQfgwZW9wVnRPQ/7xauJOw6IEU1CgvsdgkAQ/XsIl+6cxrR94d
	Vq7BdRAQ8k8cTKoDZqC0iqgMMQ9VpLUJdU48HW0BXvM8kQPtSfaSgCJ2q16QpB+xLmPvX3
	nno1Us/smBWL4xV/UaRSKXyJiyCmnHg=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="XPzLF/cx";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.42 as permitted sender) smtp.mailfrom=jthoughton@google.com
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c523e545e45so111367066b.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 08:23:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228625; cv=none;
        d=google.com; s=arc-20260327;
        b=adyKw4cSXPltTmKatYPqKJmMfAAGn0j7LdW5dxvo98VabFifEBiQ4nq/tT3YM1vN7U
         lIjVlLcqT0b+S7mBqwHN+lrw3IyEENKGbXohm/jhpvGkIytJJ1AG+Cq7XGEsErgLE4aR
         YfDZSzEOSIT0XQjmuTOxd3NrIK5AJup5czbfFgPl13CC6xJDutEaGbADzgV5AkmbDxZA
         mgVnKw2PVbWN7lWvJSZ+hxOoRBryFK4vISGTlRTC5HFz8eQPVYLLLMoHK19FlXfZ+uBr
         y6l4yHMYSVMeMH36z4+sozf05XRGGcdms6MDmJ9yfRDX2Wxk6bqOu/UTOl8X9kYfBciu
         pBVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        fh=9nnoAohCiE7WIUuNWkDednHJ0h96fy6ZDpCt+K5kUAU=;
        b=SlicMR+/oBNJ+0Fvzv9VfUB1NI5SUasL09Fs/+SizGvKtyC9HGLo3pJz/JnhBrUU01
         D2iWoDjEE2OqiSi5MKtJp3HyFRr8mWNks9igtqnKBrtKEN2r6h9wtG0oLxvjqEODYYXB
         g1peZrhTf4Ezb4lzaW8lxPRx7u4d9l29f0sbBZfhR7jar0Kjc9nG7JMNPdaJPEmw1m+H
         NgdfYPtkLPv3yfIdt//yRmTLzf4jG1N5kFnHKli6fe59Q/c9lZmFnlPyfmIqrQDFkCny
         Pvo7dQQq3rWo1TllvjPW5cIpw1gLJKPC82WGPVktWgcpZy+SQlwE5lK73nPbJMeJ0rD0
         rsLA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796228625; x=1796833425; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=XPzLF/cxjo9kEQ2lZ/BvFcjn7KdkkZc+e5c5e7koZ1ck1oJaX0eMfZfjJh4lzyQFno
         f+uH8QDb+HdhLV9TKbTJLnhfbuEAYnJk+cGZT/ZfUx7ECK8dpfl7wd3ZHY2M5GsWOmO6
         EBelQHWcp80kLi/9mZZ43RNKq65Ocr1kfDt+d/A62r6FulPlG80inUbu7/C+Y17jN67y
         OsQet8+abZz3L5boLTtXDHlOWuJviK9b36xz+JoZgI6/QsXnv9a2gO6rOVRCowQlZdJC
         ktJmv3UnGqe8hqiGQF6SJhHaTqyeAuAtpBy6VYldE2+60Jl93n+ILxKUwP5B//aR13F3
         CH0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228625; x=1796833425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=eQtb37D72/YZPNBZUzXZ8lnPu+0/OnZU87EGGZ0Xd3pzdbPDzHcjxmfslFjB+Niiym
         pfO8SJ52vnpFr2snZbj14GXoGEmzBIEP8gbNodKk9dnA2W4/AF4BDqHi4+aXnKXmPBT7
         e2cuun8wTr+l2INhb3u/odEFqA96CAs/BrtPbhOogH3CT4jVG1NAr8YopiKoc7XCmOXC
         U8+5TjhviWB0Qd5vBT7BLs7vPRuPtEkwSltVzHJklWW0tBELb4w3p6V0EDSd3XFf79Ck
         6Y8J+S9IpKQB06fpzBq0p+i9gWwWLOWyDN982xikm2cGFRHCO2APljC+wygNQhiUniHC
         w33g==
X-Forwarded-Encrypted: i=1; AL+hErF5XFu8o+w4VsgBXh4z3qeXlKbRgy/4YvCV/OslJuSG9/4/ywRBCsXb4B7hAmAlfawM0iqzjzLpzQ==@kvack.org
X-Gm-Message-State: APuU4Z+Klmq7Cj5X+2pBHM4qV2dHtqG6rwt3VdIS8CA6WyYqIv/ntpkJ
	DY8BMfxqgf2sywYbWlj85/J+KXQmHKOvRWBzM5rGER3ZYH1YEdpz8cSqxBNOynKzV+epvUIE1xp
	xMEpoWP86VZfKA5X8KgRWKqiyNAsS0+a2cZkwKQWM
X-Gm-Gg: AZFdTZefTFt2yWrlXLsK6s++veOTkMjaramfn/aQkEfzgsZ7191GevmaC/Y4tIZsSs9
	A6nf73XzU528uUWPwNCzH9B9lnb5dGKU482uw5jcBFKWQejeoYdfi7BQIo/QyTpFtgTG47uww5q
	4B5Xp2uT08wVPIRoN/4prXOc1v5oz8pohTUInvPoOC9O8HXX4FYAM9UyZjt95wpjQ7OB58eOQZA
	HzCM+V4rGO+OFevklIlSWGH5Q4JKoui1bc3B161HX+ErglDJIJKyS6cMPxAGbv/r/+QfuhPFp3G
	JsY+psC4HPZVD+v5AsjgLSIBa+o+HTvOLT6f4PqiaODIurNCNF2D75tJamGmCppUm5bXpBmVkkL
	Gd1Rp2ewpilZ1ta8vELObGT43ZsbpQxOcG7elc0aFcqt3IU1KdtN6k9UR2P6K4924akECvheuoB
	t3u9zJXUyLSQ4w+INwlp7+Qmci4RWMBzKWtu3vHfd9IcHVX90F7kst96g8ZiOSBGzRsDmAQq7lm
	syYMb6f
X-Received: by 2002:a17:906:1d47:b0:c46:8063:220c with SMTP id
 a640c23a62f3a-c513a84df53mr1996816966b.11.1796228624521; Wed, 02 Dec 2026
 08:23:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org> <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
 <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
In-Reply-To: <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:23:07 -0500
X-Gm-Features: Aa3M54rEzvucN-exrgwhQS48oEb8NB6TYWHteVRBx0lM_B4ZxbNrnUKuFgGcF1w
Message-ID: <CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4-AcysFkw@mail.gmail.com>
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Dave Hansen <dave.hansen@intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: hx9d6mzmqak5fnafopc68tt7618u78j8
X-Rspam-User:
X-Rspamd-Queue-Id: CE3BD80002
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796228626-690228
X-HE-Meta: U2FsdGVkX1+g7kifFMUV59w6U3SOVv7ROR2h4PBbYka+BeZ1gmIRzakFLC+ESp72raDuRqjoEFf92kidoYRUZdWHmQND2imheVT0R4lREdNX0WZEHOb0+L+nIMf4gdb97qTxKC+lHP0oifEqpwkM8MicjisTIszUgLt6M+98aysl0k46AHKcYkoQbv9KA5RqFpowZLo1Zz4MtJHiT/wnPgDxMEloKPu8liapLjHXq9ipAzz3BamrzKWDzPMdgtFcqoIT+f1c7fs/4rM5ZnHOU0hRBkyMGnhiJjN3ODR52FLdD67NKaBef4F4Z9kuHEBaQ1B+JGcEXXFMKwzb8W4aEsuU4qEr0CtZ692VFhIaQv8mQBC7AtUA9t0W0hGI49XePyooSIzCBK7G4aoDRbfXnT5acxnnNjIjTxSdmnAO5RyLP1uGI+88D/HEyyCtkMDxW93C/cX4//e6gMLusq67m1BVHCxUfy4m8qrmJeCxKhE8Ahp8XaiuzlB1bmRMs+vrKNK7lwM0+3TiKYvtuq0pO32KmguAyZ2SL8r9EU3oYhp+dhWA3wwo4+5UlU4X0TkiG7JInGTujrSeI8jJ8fmMGeG6GTR4zeyAnokwVu2d0x+w9ylp+ujKnHyvPDrhfQ9AyCl+xzTaMncpO2A+cy3bvjDQ1nvAFhEzkHvCZgmtl0glBNbFyI4e5l5Nor3PQJ3+dNz+1xYAe+cK6+/UUXSTm7BCaaQgH+KXqlzHwb4W4fUlkflp2fN+Q7voUdoliUBhij9wbpU7dubzvEDTT9o1ovC8MsyS7W8k6Cd4APkU+IRsjOqQdUAulD9NhgfCtE2wt9f0yOucmE7JxCA70Sn96wDEx79mrp9PUk9vqly51vy/w3FI8YAZESfuLTULj/OlW39Y37pCu/5JFwnEPyWoZPord35pLzI8es58QqnKSJuFwPTNpBeE5LF5qeo9oxo047iSNtk8kyficPCn5YF
 yZhe6Eis
 rw6vUoc5MFGOtKZuaq+WuBYAz5QDS7Vvz//mAmzt8P2xcsLo4Lfcy3irNK9Ne3KOCY3rnB79CFjOFNHjHJx10kqIbGTA6JSHYnPyrENkEKAZB/nlDGLmjImb03S6Eu1OswEFxzBCxKJdlEtatTzd+pOvS37Pcls56WZpjAXVjutIieP/olhuXZFa7gKyjgLt3YKQTcj+JKuGxtvsYWbwmCYMOG0oUGB1AXGs7DKjZi4U6F9ApcwCCSi2iYnnSAAL4RKm/ILxYdhPGC3rEWw4Yd8J7crGr/fDM4puX2Ui1//wZK+JGPdJqq6kpTe/BL/g0f+yzhljvuSDPi6NXpQEUl6vNmpxnm6jreHQWvDyv3tVKcOMJoFxvOcULCdkUGW98HLHxqPuxOMGUQ7ZafjKn7BW1iIKa17sfCu3Q359I5CmYD16RJAIZ7/tJ9kRurdJmpMVKIdrObFp3T40bW+m4bd+6qsPy4PZFTBGXPj9Su6+fyCL5mRj+NyiLYWJDJLEcJIqr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 11:06=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 16:24, Dave Hansen a =C3=A9crit :
> > On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
> >> Also about the masked user access path, the principle of that path is =
to
> >> be branch-less, the whole purpose was the remove the test/branch from
> >> access_ok(). With your new check it is not anymore branch-less
> >
> > Branches themselves are OK. The problem branches are around access
> > checks because they potentially allow transient execution paths to skip
> > the checking.
> >
> > In this case, the new check forces a return before any accesses happen
> > or any bounds checks are done. If the new check was incorrectly
> > speculated, we'd just have transient execution doing what the
> > *architectural* path is allowed to do today.
> >
> > I _think_ that's OK, at least from a spectre v1 perspective. But it
> > could definitely use some more eyeballs on it.
>
> Thanks for the explanation.

Hi Christophe, Dave,

Thanks for taking a look! (I didn't know that the masked access
functions were intended to avoid spectre issues... interesting.)

I am happy to go back to how v1 was doing it, putting the checks in
the routines that actually do copying (and already have branches). v1
also added the check in __scoped_user_access_begin(); I won't add that
one back.

I could put the uaccess_ok() check behind a Kconfig (that perhaps
depends on CONFIG_DEBUG_VM?). What do you think?

> >
> > I do agree with you about the code size concerns.
> >
>
> Behind the code size, my worry is that for a simple get_user() with is
> more or less a simple memory read, we end up with 3 memory reads because
> we first need to read paca->__current, then paca->__current->mm

For what it's worth, I did some text size measurements. :) From the
(quite long) cover letter:

   With defconfig + KVM, patches 10-12 grow vmlinux by +11,702 B (+0.027%)
   on x86_64 and +65,428 B (+0.15%) on arm64. v1's last patch, which moved
   he warning out of line, is dropped: it would save ~25 KB of __bug_table
   on arm64 (but add ~4 KB of text, and ~3 KB overall on x86_64), at the
   cost of warning only once system-wide, and of fuzzers like syzkaller
   reporting every such bug as a warning in the same helper, instead of
   in its caller.

I did some measurements of v1[1] as well.

                        inline WARN_ON_ONCE()    out-of-line warning
    x86_64 total       +5,884 B (+0.014%)       +9,714 B (+0.023%)
    arm64  total      +40,948 B (+0.10%)       +24,609 B (+0.06%)

I was quite surprised that v2's text size increase wasn't *that* much
more than v1's. I'm probably going to go back to v1's approach given
the feedback I've received so far, so if v1's measurements are also
concerning, let me know.

> Other point, is current->mm =3D=3D NULL the only problematic situation ? =
No
> risk to have ->mm not NULL yet not the right one ? Isn't it this that
> had to be fixed by commit 2520694e6048 ("KVM: Reject user accesses to
> guest memory if current->mm !=3D kvm->mm") ?

That's right, current->mm =3D=3D NULL not the only problematic situation;
current->mm can just be wrong. I don't think there's a good way to
check that generically. In the KVM case, the current->mm =3D=3D NULL check
would have found the bug, even though it was *also* possible that
current->mm could be non-NULL and wrong.

[1] https://lore.kernel.org/all/20261026215226.3713941-11-jthoughton@google=
.com/

