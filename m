Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62444606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQKwAILZ
Received: by kanga.kvack.org (Postfix)
	id 19A046B05B2; Wed,  2 Dec 2026 12:55:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1716E6B060B; Wed,  2 Dec 2026 12:55:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0879A6B05EF; Wed,  2 Dec 2026 12:55:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C00BD6B061E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:55:27 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 29062120430
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:55:27 +0000 (UTC)
X-FDA: 85499795094.13.A06F93E
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf10.hostedemail.com (Postfix) with ESMTP id 421AFC0015
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:55:25 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VQKwAILZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796234125;
	b=qDPGcGPa2PilQajCnEuXHoH1O9lNkoKutGmAmYZXJZYeO2BAXDypNBVwqgreUeMQkiI/IS
	AY1eBU2THSi6T8js/m0y6BoNgcuF4Tk+mBeB+6M40CzQSAB6UfgDvhjtsHp/zDfWWMtKUS
	G8gG4fE9icOCgP5WMjvIGZcH98etOi4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796234125;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
	b=Hz1J9xznquiNxmdphEcGWWFTy1p+YA8kKyX9dGNB0bu51x5KTnRkU0x0PbkbPdYBuIKCqJ
	xB7bJHjovVP3HuYMwUNQFLJbK1O6OXViRLcN9pGvOOJAkN/IxhUPp5YVVriIuiLi0qiDxY
	Lftv2OrJrEQzrqtpmRJK5LYYWPHtClI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VQKwAILZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7570088f8f.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 09:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234124; x=1796838924; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=VQKwAILZ7vaCeawRPHRXn1rx5tmlG/BLMFr7emt50FkPpEsGp/EnrpZ8MDQJ1sUpcm
         GTQQjCtbYZaVujP9APRmwPtvsDSBMK5idMgcSLV6/bbm8SFUtb0h7hZjGlCMhgbIqQZo
         CbzF/HBakOckWpRgxFwWrBRTbWjpW5VQmqqw6YZ5beYIXY+dpBuOXixq4Voy9dUDMpPx
         prZUZPlffL5a3qRcEJ4YdReS5HH5dkUZ6CKwzUlzoSn6/4EHBYPKwFh33mfP7j52K9ol
         nJdAFs0fVixta+XA3E8TNPZrfm766OCq63k5Nsef/KaiG32OMI99B39eCrA1sjTe6SwV
         ii6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234124; x=1796838924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=zZU0RcTPmAutwUW+yK1KjmihXKq7XyhGD9FFUAqPttkVEt23Gc9YlBHQ7fi8+gc20u
         FhByB7k0reiZvySyM29o7+f6cay51x021YnP48uglQitD5DX96rQ9Lm+Hqf4maXsr7gH
         OlkrPb1RC6NuolhTuFCcFB2mqplpi4lMdb+0bCVw9bikkvvd7HIHoKoAme2fPPqgNN65
         eUDY7wtsd43zNCpQlZ0Ko+GR2u1Y90cgY9pOESIXWAW5SMrbfVyHGUSE9LM8GAzVQOKL
         ZFYEl4WAUXHnMu89JQXfgHgttBvsiqHjkN2jrqqFRI8mlGhq7N51i2/ugGebVVS+4Afz
         5SBw==
X-Forwarded-Encrypted: i=1; AL+hErHOSUfBKnwZnzIwJoBgC2ReZPZPCcOppDh0onscvHHbn1324pOd0f3aIhQ1ET0cQQJ4cHSk147Klg==@kvack.org
X-Gm-Message-State: APuU4Z94ucP/tmaP3Kc0Il2T7HbGxicZSMmgC799J/xj84QIjWxQOIJJ
	rMgQGOo/7FN8EnvnhcxebKkG9sUu//76YposvEpkHlT0V7stc6PzMTno
X-Gm-Gg: AZFdTZeqidnMGBmaB22idN7BmqtUoxJzOSucRipI/ieNWh5QCrWJfNPPbKPiEIlkvOQ
	E4He3qpgCc2+uRsBUIaGOUSzFZb71QGcHLb9BV2MSDoaRfax8FBJl+aPtYpFXaEGadAEh+oOXGf
	9gNvCY1N6W0lQQbIjy+111YrGE69TO3hceiIe/udfezIV7qSoDfzJ9lVqgiXI7a4HlCqncnEVDT
	h1fsCmLII6uialy5YeL5OhUfXglvbpZrb8nEwKqW+mUesJ2RW3QT3qa/XNTuuDbTB/++5R81SDo
	us1ulX7OVDYtSeDOaKfnTQUVaeB1jWDEgceFqsrxSdGCMl8fO5jU2KXbgwaO2pfiTLr1njg2Xcs
	bSRBDw1O4EjSVgn+US4OFTBYoH4p6o8oDfOzzMwUHRqTfX7CM8IUzjCUFMoTWNEwbK4axozoZlm
	D34eHT4cOfkzyPy0nQW85BLaPlSq5ry9y/BsgnfJZ7w6BwsAIeCdKlP2djpY3pX9BmwPyHnQpJL
	CWZgBD1vQePYSfHI/Q1XCNbRjNSV11nlV+O+gnMS6hdbszfx2snuBiqyQwzad/noGfzcnoLFCdi
	7W3ZFb5Uyal6bixZ6xdgDhxWa51HIhLEkKyubfLd/YRBJF9sqHx5D+EJ6J61JjUtVdjdZ+RNuLi
	JCu+JlIcSTw==
X-Received: by 2002:a5d:5887:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ac085bb48dmr76337620f8f.45.1796234123552;
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm137461f8f.41.2026.12.02.09.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Date: Wed, 2 Dec 2026 17:55:21 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user
 accesses without an mm
Message-ID: <20261202175521.7e07b477@pumpkin>
In-Reply-To: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-12-jthoughton@google.com>
	<20261202123552.32c99eef@pumpkin>
	<CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: hrhmzh77ptgacn78kujwuxom3nuqnyup
X-Rspamd-Queue-Id: 421AFC0015
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796234125-351945
X-HE-Meta: U2FsdGVkX18ecvkmsENsVffYkyM4ogizEj3D+89HQ2jy3upjdUiST4tqq4ZNsqp2fHj4emrLglOLH1jdo+ZMN32YWvmUQjbs2+zhF++VHCxu6bWDdwQnZRbr3jDcdFsJbR3TiELEOTZGLRN2Wu68KN/9itRVGyGNOIE39+zlwJj6oly/YYl30hXHAb1EJ7VFM5cVpGU9VhjVtBZNcU1Wa8UANRgnqkDVClY9ZCZB0KwAs284sYtCyNGlBFrg/adqvVbAgau7kMxgSxkS7wu5AUEbtvtXyxxcVB+luqoyU6tjuMBbZsPfCQQQr/VVSOiUm/6HwVwyLAlJ1KlbOjVX5KLINQfA3lJlAIbXwzAjicOH3BbkGWuYB0i6oyyGCc5l61zFFWpNWYQIjUQvEoHozOvsRtVlVaCljcRO8S/YCTEq8gZWCgRN8jArjJvwO+iQGUUt6yd22VRRZBA/MErGJy6vQerSBdH1jWbFv6zP8kYhLISrLK8AdHn1scYCzFtfI6eNYrzEWg3YZfA9ZHD+bvmPqFkyq7BLmjxxA3VDfrdRWKJ6duiQNTWNtLdR7Dyqwf5/zKjzJnoAt+99o/MY8n7ILyP3rJfhXBeZvt8upu+4CFRjdXHYtux4wN/eL0s6bV+3708s+7rAFZfHnJLjPHJ3aDisNfgwwvSIJ7XtGVxub/nOOMjjRkMjtYKGtrkiu0CPgSRWXd0Hvkh8qsyTq46yRAGrB34w+O2pJcqiaTCxNThMxk8A8Zl4GYGGBKwKpY6zGfsKtnjgdopUq57A8+qM6JRutaCXNki89r9xz134YbLzNUvgzeWzbOyEGGkbxgNmNGyMQs+BKoaFOe5Td/YWrLg9sSMmEXd4CIY3makUK3+ygM7y16CnUIGAMY4VwY3KadtN5KT8aA4HWKmpiwzE+UtkuNmDqPQ8DhP0DXsmKEYuOtP89SaHymKyRbEQFlnYkYS47ekXciLgLXr
 Glz5s33V
 tM5/IwdcLBngDGjGr46NHeVseBUms8Qqt/I2RTYTr/e1rr7oILCgg1BFIJsY2kgNH4Z5mAA0CfDbXdMcU8bBM2N90I8L4fyHRaPX2QqCdCq5AJ2/6BGyDzEieFpAVQaTnScuw9oQECzSeMam4A5X3Zb5pCmKJDX7qv+gBFB/BqUd8LfQIDUg9ygYc+MJOrSrqGq98W+Wy0zzw+ikAwmWQx/eNSbSkmtGse0Pv4gxYYBTvWGf/oOKClI+jxcQSGJGaloR8ukE5Pt1b1c7Wix9bWGTxUprUTAjYdshq3XTnH5rugJNLYyvQDF4MUSrgQd0HCrUo55vPymwaJs7x+nCGU+k5ot3ZeXBx1oHvHMhT+L63xpK5BWYEH4TfhKiArAsGK30UGFMLAJx9vmrJtMEchRWrienDQl8U54VoPGDstb2bMCxHHpXIXvR7Kd6j76DpZYQQm4VQtSMGM74yaLdwIt3hrzisFIrcL9bXitTcyMrnlCXqWolBXRnvzm7vqI55pdjuhY6tCP6FzEhmSPiJeUBZE2QLiKe66IgMNl60Ka+6NGlDbz6tJ2r88F94p4zvcHgHFg0UW0QB4RJ474lhRGHG50fdQbTkAJH8PLJbj1HUAyyhRZR/ju6RdVVoZzp7lYxsshorILSgC1yDF6uzR7zF4sLs2kLOAXsTBEXPmdD4/4AoAJQ+Bgx3/tmbW23CPnrsiNywXo9DosxSpOIfseClqKm8f4KMWBRKLR+ncii4a6AQVeqvU21E3A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 11:53:43 -0500
James Houghton <jthoughton@google.com> wrote:

> On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Wed,  2 Dec 2026 02:39:18 +0000
> > James Houghton <jthoughton@google.com> wrote:
> > =20
> > > With masked user access (x86-64 and powerpc), mask_user_address() and
> > > masked_user_*_access_begin() take the place of access_ok(), so the
> > > NULL current->mm check that the previous patch added to access_ok()
> > > doesn't cover these paths. =20
> >
> > Ugg...
> > This adds a conditional branch to hot code paths that are pretty much
> > carefully arranged to not contain one.
> >
> > The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> > than others).
> > (The same is true for the previous patch.)
> >
> > Adding tests to the unusual call paths is one thing, but not to the
> > normal paths which always run in the context of a system call for a
> > normal user process. =20
>=20
> Thanks David, yeah I think I'll put the checks back into the copying
> routines and leave them out of access_ok() and the masking routines.
> Christophe and Dave had similar concerns[1].
>=20
> The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
> measured it[2]. Let me know if those results concern you.

Try one of the architectures where it ends up being a real call.
IIRC x86 manages to use an undefined instruction and then do all
the work out of line in the trap handler.
The issue with a real call is that it reduces the number of registers
the compiler has for the enclosing function.

David

=20
>=20
> Thanks for the feedback!
>=20
> [1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@inte=
l.com/
> [2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBi=
D4-AcysFkw@mail.gmail.com/


