Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8A79606A689
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AS1GBH9c
Received: by kanga.kvack.org (Postfix)
	id 07E336B066F; Wed,  2 Dec 2026 11:41:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02E926B0670; Wed,  2 Dec 2026 11:41:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E39196B0671; Wed,  2 Dec 2026 11:41:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AC89B6B066F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:41:21 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3A534A03DE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:41:21 +0000 (UTC)
X-FDA: 85499608362.08.67EA099
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	by imf15.hostedemail.com (Postfix) with ESMTP id 3EC27A001B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AS1GBH9c;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.49 as permitted sender) smtp.mailfrom=jthoughton@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796229679;
	b=pibbza+p+U34IvS5qGs4Kh7SLV6JDXHmmTsg+kCNHZxVKREEsqSA8fhUduKFTj/+w09YNe
	3c775QljqHK2r38V/LfQb9YUuHXjBWJ+JiKa8ZzsGnHkz08AepPfOi8aasoy+RC+XBnmyn
	MGQiZ8gF+aLWlkQbRFBxE+u2Do3NjW0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796229679;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	b=AvMge/ciksfx/a/b6OvEQ3XjVvls1s2MAUcw6fwCQXUlG6PbKd75Q118nPr24I6tMFG/SM
	VsnsSKn9V3X08vrcur9h1KZku5ODR1b+mvEnz+wXEUP9FAbZtLqOQ+rx3ERUIbZ9rcQaul
	Z3W3/hg2/j7+OOqjI7sG5wEcEvUt6F8=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AS1GBH9c;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.49 as permitted sender) smtp.mailfrom=jthoughton@google.com
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4395d31228so2330977166b.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 08:41:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=RwCCYX/zLIArcA4+iCcboeipsjYKwZ1V4ppTEwFsIZ6tKxilqpTjuYl6bU0cixBOb5
         9KHLZiEfNFd4bfBR/Gmfv+iiLMngq+GcZ4bWimKEdniq46EtnSEXI4Ivfq4zQoo7Rfnq
         puiL4p1cKuoLDdOczVvDHN8CSW8viGvEph4RHn4bjfkPEOwBLj5ihBoJe+zqDGi59xrZ
         8Pe81RPDa6DDSuKINBtbWYBFUp9VQcociynVTxxAQkO6CUVVlbAzJ5g6tVKVbUByOnSo
         vsDFg7jQMwyEYQTGZ/NTx2zDqm2LEZalxxooy28BCl6SHfpHrFxJv7W5cFGnE7WKaY8z
         YpLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=aohie7emzAkdd+0wVJlTIY1172LNzWwdyG3/i4ZTAnE=;
        b=L0qIu8QbtLLHAYMTPLOWN8FNjPtXu8EDt0kUofRcYw9haPj8M/yspUKzaUpbc+z+Nf
         ap/eoVPZ4v2Zl28onl0apf2lb6ZiRMuSTdQuiisL3AzvcHLSQHvwnPzsLPloDcc8FCd0
         zi8XXcfXR+JRIgoJe5XFUCQzjD8lJoH1YeXY1louTtzTxn1AA8xgPMq1adVOqCSme8sU
         A21ydHuOhRU5hruZQH/SSRW6Q66L5PyVR0x22SYtTVOePtcFuEq6MEN1RPOLS74mZ8aT
         ul1fR7e9HRea493GMtjSmySkASh63Daxsul+IoY0vXHSoZmt10wAic65jv4/K97F3UhP
         3KuQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=AS1GBH9cKCnHJjo2o9r5NfdQy3McqrrCW/hFlFNAmmOR5Sjqb1SNLBmcDkhZAlF71E
         4zc+V87QflOrYMBP/Xvr4HsyEs8VZ2h6T5BWNXJkqFRT28ine4W7rqQEmkF1DBGW1qyq
         Tx5P6C3x/CA/GsIiBaT+YZjHmtysJlti118TsnOibN4rA9+3f/tka0C07+Nb378XT7VI
         kmGhcbCzFKwm7DfTQKOnLEoH4Wj1kJahkPkqthBdd2gQMoYqsJkn2OAYTeD1yZXPG2eF
         NFcPO0kSPyI8j3VoyQKpbsur3yesqgm4kdMWtmcY60w86KmIru8X7lhIbS2M5mwSM78a
         iAww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=tu5W6oDOmn9dtmWfZBmr4b4aRpRjwuqQlsmquLN9CJH1OffNQSJ8I5SrgrD8gCTYFm
         Ggb+TSVAP/In/kxe1b9CAEchqaYb9sbHlg6kDsMKSodANHqMWq/dXhtlLLf5KT0jQFRu
         T6kSHxnohYtiP9bdE7PJh5c8GJANTKXjscC1NL6RGpsTv2u9v0vqhfbr6WowSGAtyoAi
         UuZYN4IS7fRE5At+y3I/gemHjri4dKf0c7fgOV3hstAgBDjS1CSNGzKPmHJ1QuK2p4+o
         LjJ35bd3Z7vlIzciEyM/FWtRCPdbbbo3ZN8UAJdWxnDGlgMeAKmxDVAgVzgvJCgt1/IX
         YL5w==
X-Forwarded-Encrypted: i=1; AL+hErEjgdjpn5U+t0V6ThxwFXoizrNjOaJqy2aUXsBJ1/W5/zdkYCaloIoyKXH4xozosTSED0G2u5UMxQ==@kvack.org
X-Gm-Message-State: APuU4Z921oxBcZb5CFysjpBfAlrBEZBKtxtP0JyApe4AJq5ioywBcWTH
	5nS/Gd/lHk5ODVBDttD+ekvk5bPyZogCaYeqno/yEJG2n2Eba2LV2HzQ65Y1gS8f4F1fnJhbhqk
	TyRgP1fcltovfaoAvb1UBqTEtvbSOq0/vi7c8Y/fa
X-Gm-Gg: AZFdTZc5016gRQmvzRt7DA2qDl13qiuR0kV2nhmmaPJ66w8warLgPS/sSdUruI/IC+9
	BQ0qiyb67tyaIbI+Y/pdEupLq32KvNzLXhdRiK4mKZdq/rS1IQsoZcFyJU0XudlnmNXlkZhsXqw
	EB9r/DUiivzILcRK8Agrin68UMpa6ge8Ydued3QGYPIPJN1LrTmllBTOWtEm4MiJbFtX7FkIS96
	jnaycVcjxX31EMDogmOUaot7c7AASADf+p0+twmYB4Fy9pHHV+U6Kr7sjYdbCMi971rYpTTtbyv
	PgeRy4mATsNqepaNnGXyF+h6bNSLtfJVPrn7FZuze/H7/D7ot/RroqOCps+KrhW+tB1NZL8lZQi
	6ZfLuEJIOcBG9fp6sgDVDIrcSr1x7kCy/Ycfutz7HvD0I6EndtVhPNeinkcSDbz/Thgcvc/4nOK
	nsCvzga4dL92L2fWBE3I2dz3wRya8G1WSuCJQPqG1DIUoc5MMnRs3/jJRzTJZW3O80uWFwEnjR8
	8WjhiK4
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ckh7awfoxrsxs8w7x5gx8fpsb8nckfzi
X-Rspamd-Queue-Id: 3EC27A001B
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796229679-995657
X-HE-Meta: U2FsdGVkX1+Sd8CLooL/KwkfeCCIeEE88FnwgR4sMaWCTSRz7QOBcbOaB/JJ9/KrOwGZGfaV7snW0k7zci6e+FbhtGTFHceJY+fXWkNLMe9XGDW8J0iolk8LQtBjBQaVyQg71dfy31o1wS3bDvJ3fPO+g/fS0y7x23t43ldcSceJuFymJ95EIpyUpTQGxJ8C24cnOB1l+iWXbBXIB6lJa3n3ki+o15mF6F8uAX9pehgMEdLzJ5oYfUb18KdFSqiEq7OAIrvXDyjYa+FZ/9jBBiM0fXli+pQkeNggvtThnMMECfmtuJD0m0g94nnkbpPn3IaX7u/c16hMdJ0+hEtjuzUuHdx5unCaybOXDtlSMoSirv06y3sM9hVgN5LGrM9jXk/RzGakKq7iouMEV1c2So5Q7nlHOMHySq/oYjT/4lhePfjC+AMvvDhNeHObXv0vHvIHGUPgSB/r2tAILO4IXKyaSEmZOIJpuUPF921GAIw70qAagMSGzQglj6lxkxsL3ckh3CrEcj6gTQ1uu+bnoeKak6ZHy3TEGseI3a3H+SxMga4z56eDhYYbzh9U8Lj+uKiaxQfo8RyE1qNYGVsVmva5oyYzHqccAQ2+yxJg3kSeea4IP8UfXsxe7y2XcGQ4HLKw9ZmWqc1Q5nuBRfmMts2iY/FK/FXtsLTQtD4ouSjYC+Q/JQvN7p7vAEu4JPdNaDHC9LeIsIdpB7/D++bQUbDSiplbuzEfdWb9D5caT/4NkBddjadzIl9K51oRjRfPL9Yz6XFyEIxxRZAo1jKup+2iowMeOz0F0HphbQdkezyxg4y5Hlzk+i0cpsLlxptjyULf+KJnH5m49uUfF2/RSVJQpqrh+/z0PlwdpULhG//1pMfI6u35bT2V/vbXmi3NiC86uww3uaGPJLuppSLEX2GRmaF4PGLHGdKq6rQwbIsRc2KRnp3CnmuvEcDybMQ08X11lEblKD7sdAUSzSC
 n/jL5BI4
 A8ccu2w2fWrOrxg+kCDq6yAlDaRpdPb9me3qmpxx6AfKyIKOGIOkHuznkENzdC8KJHkrEtbr07pZcVzMOHEzQwYvP1cr0ALpVYJJxzQelpp3hGGrAcUgIlKXAunv+ZhgvpcQ9+GsfE64DE1vMI2KAHlkpxN6UjHJvdDjFXuGLo3uISvGrnQN6M8oG7RQmi9EgOq3GwzJeP1NlR//IwfzsYDz8fskvCbnbwCxunk+1eCk8e1vDy0odbMqpxYJ4/5I3tGG943exCq/hq6LitbWpOG5Kapyqo5I2n70S9wdmK9ozOpkMz8Sk8DihbtAqAEoEikDaUHhdLn6wT8TbpEtmPElBUXNQKlx1rdGv0Pa6Y/gYevzWKdn7Iw3LAKMmnGUvy5Kaw+MlCvCjDO6MC5AWJxmK/EtZuuDMPwTyUwrMHew0820ZxFv44DNwLDyI1lus0v1yu+ujY1TSFClqyMGSBi6T0mA9vW2rB4ThFxZ/Ho7CAJY+Cv0O8b8U2vQs/o9pCbIyGN/3zsaMbiJAej0O58amsTe8JIwrW8cFQXje/DBkMbVa0Vzb0aQW4mMLLV7JKp2/m35F8RjMpROgl6t7g8finjC1RGbbL3IqnFSXKI5D13e87VxYiD0X6g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip

