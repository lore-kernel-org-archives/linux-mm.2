Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01CD0606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bm4wUmi9
Received: by kanga.kvack.org (Postfix)
	id 289D56B07D9; Thu, 10 Dec 2026 07:02:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23A706B07DB; Thu, 10 Dec 2026 07:02:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 102406B07DC; Thu, 10 Dec 2026 07:02:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DCD4F6B07D9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:02:19 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6F8881A0690
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:02:19 +0000 (UTC)
X-FDA: 85527935598.10.081F434
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id BA10AC0018
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:02:17 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bm4wUmi9;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796904137;
	b=6CC2WTdqkAgJyQkg5yll+c2TZ/T0BEq1htVRhgXTVLSLPg+gwCpSswnAzDWHcAff0ccZdP
	d6S+VH0DFTyLSnZcmiYrKTQqvEhZUtauEAZ3PWES3bqII2Q4aFkWAQtaUUpfyiPGskztSe
	sUJU6iYMb3p8BhYOAu1u0PKZkY5UsUc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904137;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yKfJ5kxTgoU/kzuvw5kLSWt90qFql8urgys3QxrQaKo=;
	b=usoWQKFgju3bb1nhsAd2H2g7ypERzidaDsHCl/g6ns+/VmMJU+YDB8zbftnrjz9cLEfLuJ
	hGZ4NCmuKbWw+ricFuYnhHcsODnfrLaqNX5FGgMQlvvOUVpopoLhdEW13t2wfMnm7s2Xcz
	fWiMFRvNrIg+UuzNJ/yk4Mhw9K03h7o=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bm4wUmi9;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA81B43C25;
	Thu, 10 Dec 2026 12:02:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944481F00A07;
	Thu, 10 Dec 2026 12:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904136;
	bh=yKfJ5kxTgoU/kzuvw5kLSWt90qFql8urgys3QxrQaKo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bm4wUmi93AnvUuvApfDufnYdETDVlgPSMb7wqPT5f3MDBUiWLHovjjwDwatOcsKVw
	 M0BrcTMC8YJ1d3PjLAvUuXN4OOQgJYuuoADcSpFAY4Ez5Mnc4nfLVfOCPQ2vK2COFH
	 MCvqPNqNjrrdwpDIAdGVjNS+U6r0FDL6YfYBu7LnRVI+MxxmCXOBLjzs3cXuwdAs3R
	 CsDi0ptyQGs6MHWay9dyv3ZnIgL9K5KNZ5VJ+6eRSQWBChcxvh1nGoWEwOaIwTR7PL
	 KuzONXqsv5k1vSeSw7AwMhw7mEZGAN0JA9Yhtvafa4i902Igkm2gVwke+QM+a9TLXt
	 kdFuaN5BTD34Q==
Date: Thu, 10 Dec 2026 12:01:59 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>, 
	Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <axqUSAgGO8BFUKu3@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: BA10AC0018
X-Rspamd-Server: rspam03
X-Stat-Signature: a89x94e67a7ci769j9wzdqzmc34fet1u
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796904137-908348
X-HE-Meta: U2FsdGVkX19+OlSI7P/ry623pfsm6RAkby0d1G0go6nGHTb2HeeC4bgSz8noVAVZZ91ZuYIOWdXG9zhCCQvNEioNz0+bsvlankDmUFbKpNnbZ59w1iUO1mUP952vAUx4YwBWmMmIFHXwVdGXWBF0EBkPcBIUUWvPrz57Wz9kiiVIKRTjOcxpWm00LCpNDdTnyVgifkjnipj9pWYq/qZCOnCwshyMCCmqCX8qxLtNJ8o4x6mrnSP6C0r32cY+O6WGmJWh81OQuaS2OKTazjoxNozFetsHTCbWwhoViRE+xtMBUbpL853a/OQ4UJEvtUh1Cc2/kJYr29ZzIgCz42PvwjfANgRyeXmJp1W68HJXUU/6FVGXU060aYPu0bGkdSnDYvWLeIdtcOMUvAHYyeT5mr473TBsCTuJ3yc8/atY9BoDUMigBM3r1zfIXJZvfMpWOtJEnlCGHdhKJSBxZo4wWuQE+nkDGw5Z4r466kpnNYxT/NXdti4g4GsNhRG/8htAZE5AftJOPqLT8+0GD7GxBV9OnIjNUAh011ybvWAI7rYH78rPcd7Bfd30KEgZz9KS8r+pcPoDuztppqXc1/oiH3sxwy7m/h6JJoswWvJLR3CzB/ghy9i8nhAVhy7kOJ97Ooxv0sB8HDJ+UhKa9mA6nLtGrYhQYMwGgM/8JgDsfH8w10TTqxHDg1wqxQXpxxT/iN71MEKCIGOvMKfAE0Zb30vp6P2BuduaJxMz8WL6f/7Qici5foV/Nr0KuNP/coFCxf07FkjqdgJrXWeE8H8KemAGt9pAkzVHro7gs+vFExCekE5ERZ8o67TmON45Z61pj19dEJsigpy1iOLDhsdjWMDC089mUsJRL9UYgNgi6gj02YB+pEAuitoCbwQotCEb+Y3Yg0xOZzglSM95isSXH0gN72m1A5Qiz3WKKMB6fIUWs/gJPyzhHKis3RLn3go4MGZt7xHWJbZtPlXq5OH
 jAwFes6p
 c+dq3x+RG7BsIUxGvp9WsMDdSY4kyaw0EUDBeGAam18fzBSVMMpQzr7rAOtEwQoFDYUie+JuUJiNmqFf770B8kE9e+v7T/XCGjFyOqv88pqRcmdgg0gYFsqhlagdQyPABb1S7hJpc2yL90wq8tbge1T7A43cPe/XzpPNJs46Jwpvj+cmm6auRCjLId26WEIcGdbXL9QDb8KBRRaJZtI+h8z/wUba8qgiZD1o36bKpWoiDZsC+8pTJdVDCZrSaOxTt+pXZlYDK21ZjSyhXS/+KB05uSTK5U3Ex6DQd+rWAdZnLs/BUXMMmnFxdO5CLRDm2LhS8Ay8+j6e2kUpASi1yk+GoG70vHeThKRFNw3xUkX2NyM26oQYf31EcjXIGU5Cc6yPDXLW3VS5VuZ3iBaXDDsXj8RDdpM4j9PUCSu39Kwi5BTV6RnxPZ13RE3SAFOO2jnXxmms6DIgxnbV0H6/kfpktypXd5nDyhSS3bufAoqLMWg8arvj4QkthGA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:49:45PM +0100, David Hildenbrand (Arm) wrote:
> On 12/10/26 04:06, Borislav Petkov wrote:
> > On Wed, Dec 09, 2026 at 09:57:10PM -0500, Chris Down wrote:
> >> Anyway I think I've found my first kata, and it mostly involves sitting on
> >> my hands for a week and staying away from the send button :-P
> >
> > Oh, look, someone is sitting on his hands. How about you do some code review?
> >
> > Just find a patchset on lkml - there's no shortage of them.
> >
> > Good code review is the rarest thing to get in the community, the most valued
> > one by maintainers who are drowning in patches and the most unthankful and
> > most important work at the same time.
> >
> > But maintainers appreciate it a lot and reviewers learn a lot while doing so.
> >
> > I wonder why no one wants to do it but they all send patches and constantly
> > ping when the handful of drowning maintainers will review theirs.
> >
> > Now imagine if all submitters would review too...
> >
> > One can dream...
> >
>
> Amen

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

But to be fair, Chris has been doing review :)

He's also been gracious when I've told him to calm it down, and he took my
feedback on this series well.

So I think sitting on hands re: the send button is the behaviour change we
wanted, and please continue the rest Chris, it's appreciated :)

--
Cheers, Lorenzo

