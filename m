Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE50B606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fEr07/p4
Received: by kanga.kvack.org (Postfix)
	id E41AB6B05CD; Mon,  7 Dec 2026 16:42:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E17616B05CE; Mon,  7 Dec 2026 16:42:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2E0C6B05CF; Mon,  7 Dec 2026 16:42:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 62CF56B05CD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:42:34 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E599540B28
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:42:33 +0000 (UTC)
X-FDA: 85518511386.04.1CFE5CC
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf23.hostedemail.com (Postfix) with ESMTP id CF80C14000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:42:31 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="fEr07/p4";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf23.hostedemail.com: domain of ndesaulniers@google.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=ndesaulniers@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796679752;
	b=F5HNCWc67KmNTBdmPohTRyKU1LAOn8SDc4kSQ7ZYvPQ2CyViT19NGm/JJlMl97JSDNQOv5
	/1qej2fh1b45tgJdK701T+WhiyCEy+CHL0gwhtnYlga/5vJg0Q+LH3M8MC7Db9ivxr3mIg
	0s8hrwgJDJrtrRX2j34y2bJtKjN2Gu0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679752;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EzJ2I83j2EO6JvCLWnH+VewTc1RORkIQ3YBk5Q7m5Bo=;
	b=5b5anIES3kodlFTCohpXZdW32kQzmXwr1iH6Virvgp0WzYguvZwoxZ1yZlxK7HvmCmtrPi
	AvmPpZi96ZNfhOuujYbPsmIX9qBwAGIVG3BmUdpqrFMhY5tenCpRvXra7tWNeUgWaUrTph
	JNJByvXFhMEBcbgRdd55FLa1cMp+tyc=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="fEr07/p4";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf23.hostedemail.com: domain of ndesaulniers@google.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=ndesaulniers@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48dee593f18so3986635f8f.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 13:42:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679750; cv=none;
        d=google.com; s=arc-20260327;
        b=Ct0Ks2FndlnfTZfpQik1JkvsSvzx37ezwIIAeqfdE3hRRQkXzen/akM3kA9iLyHgNY
         EVV47vLPNnZJWVoLZMstmhZOksfpF6dvB1yaM8HKERnRk3c3ltQOQLS7GjqpmCgEI5Cz
         oukDP9ZfaA5G1eymVyrLlEVx/7TB0dOfWoqcUEp/UclmdPI5aUGPYycISHKfQciCK7Nw
         /YKDMBJx+jGFk6FLwgM5fd5DD8WrgQqf4mkmzbxuEOqPuRxmHS61GUgchup0owtAkiYe
         pNVY8BcNogxn8eoSOs3zdn21m19xRXBF6huFADSaVYQraLHLSiS2/PO9BYAbPFuGa+PM
         4kKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EzJ2I83j2EO6JvCLWnH+VewTc1RORkIQ3YBk5Q7m5Bo=;
        fh=OZB/Tm7Y7i0RR9Su6j8EZ04x0fB6oEwuaSR7t30Neok=;
        b=aRkJ4fitdfQh/Xe38mEs3V2tmkwY7dDaF6bRgJ0Ec3TcbyRf8vPH32JtwHFbqTc5dd
         uq3AfTAmizYnEz22JF6v1hyVL0vL/Zj7/IIKbzlkkUa1Ljz97zcRu7pluS+geZittaXm
         1asgs24ZuK4dJB77cpxJK5jnGIgWwkxdy8aE58KSL5Qt/BiyPjvFHYnejsFilnDniGdO
         UpkdCQMnbkNBb1hgTFYRtFhH3Qo2qse0x+fXS/ByHzv0eZ7KfJy1vqQh2BKzkNWf8dpi
         Rhds8T6yuvamEq8kVgbSdD7DNhn6vRx9iSNb4drYboCb58gOObEXTXMjJ/vBjSpzwFb5
         GmZA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796679750; x=1797284550; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EzJ2I83j2EO6JvCLWnH+VewTc1RORkIQ3YBk5Q7m5Bo=;
        b=fEr07/p44b8KLvdFmCPgKWFrDBdIp1kq6RF3fVYifZGqF+fXtkYgL5dWx4kADy4qu9
         AIUdnaPe93J82moGBpC7mrX9TpK5xu50/6J5r+wWhIDJRS/Yod8t4d1zjVv/0XJBGd+h
         0yvI4o4qXX3EJRPdvxwX7cBI1J7M/4udLAfXzaTRCiW+B3df55wJw7Ux5LzNSCB8ari4
         WhvF0m4Y6Ag888sU/as185Gka+gW8VvOKOFSHTbYoYGKaQ0VP2dQkn1tyh3iaOKiV/ai
         1Ct6/R3P7c18q+2lK2hCRW7ljNvFQYwL6kRE/09kpeSDhLfK/laBa9oXhdy516LsaYbe
         uM5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679750; x=1797284550;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EzJ2I83j2EO6JvCLWnH+VewTc1RORkIQ3YBk5Q7m5Bo=;
        b=lCB/sn47D3cPdhqNUukCz/B3ztV7Z9jvoFuICsPb25EAfPxjHiU2O8WXemGz6JKvTM
         kXa4Bi7rm/vNbAbd87LtDV+v5kBwESdL1H3eWw0uekGoUY+j+RoFEBHNkp31gaEdgk1H
         psyt6jugzsnmJsidj/V87dT/QAFUHBBMjggusZbmpE6I71xNl+pssnP+sFE4AgGrJAcv
         r6dmHXyaWUGIbaId2m/5cDDjMZki1RI8JAr/tUToaLa5e0BQu1JToDZlRvWWlt8BGLnV
         Dn9k/eCwQVp4fXQLieuh0IIBV3rV5tNJiCLpQ/fclwRNDGxknKPxKf51qaQLJRyvpSvK
         DbwA==
X-Forwarded-Encrypted: i=1; AL+hErE9irT1sdKv/stk38UOl828ZaGj2v8tgQ/+OTvgB4j56+6Zoy9rGb0JUNM4iLybH9Bhs1nA5KI2rg==@kvack.org
X-Gm-Message-State: AB4q+uFoYNFqfuSnnHbzAwJKhcW4fIzJvLr+vWHCg+2D6yW42p5mH2/A
	TXf9R+rn0HqtdIg5bpelcgu1cbw6ytNfzpOKvoUWASTZabEuHKmldSA4Wmhbmix6gfHXpn5O9PK
	82LP9nOlGT10+CrL9iLC9elcbgrh9S0e1LkB1Z69J
X-Gm-Gg: AZFdTZfrOk+qtkfyJnD8XBC7KYH62DfyOeZzB1t5IBEkTjB1CjfTIXNGRXD+w2DxoF9
	+8u1cUrRTqqiD49vvSOo2f0MkSP4RhVZ3ZQI1W9NfUqrNfAdV52cMN2EIAMv+YWigME4fHCdL9n
	p5wLhBBR5valrWbnWrd+tIqkcdOANAA7eFMT7z5jC9bkGs6LjNSeW2tU4WAyzuBhFlM2QUmAzwT
	JCvG2sSXmzONQR3+kGBwsemZnG3HjczMyXYqW79VqiT/MonNYKG7FjXGyE2zLxnUoKoDMyMrZwZ
	cpTw45OnatdyCQ4eL4CXUwZH+PHb+8C+QRCCNZ2mn7BMvFiy9NljGPT1SNz9G9Dpbv4lEVkuELB
	aklRuiZBtI9bAFE9TMwaMQFcaGQpJ7UrB/VqvkeJIzRsAe5LzWgj4YfecoAYSsQ5CU+jvqSQT/d
	cPXWmEs5rZ1G1M+YmceF3MIGsADKNFNaD9mQCaWRzeX2jibVLRfhB2Oodm07RgpvmAtf+onsk5o
	iUjHe7nINNtGTzjwLXffXZHpsTMpt7Mle8Jqesl
X-Received: by 2002:a05:6000:3c8:b0:48c:67d6:a87a with SMTP id
 ffacd0b85a97d-4d1ea4b3ae8mr23119278f8f.32.1796679749650; Mon, 07 Dec 2026
 13:42:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org> <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Mon, 7 Dec 2026 13:42:18 -0800
X-Gm-Features: Aa3M54og720sjKQL7Ap7Qs2FDOb5bNsZyIWbR4a6yDjb_qQQY1dj_MKjkBOsFRI
Message-ID: <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CF80C14000B
X-Rspam-User:
X-Stat-Signature: d7esqdf8a3xfhj6k8hyedu3tjsnnt9m7
X-Spam-Status: No, score=-23.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796679751-580575
X-HE-Meta: U2FsdGVkX1+3S1/LdXKa5uCOitRsyRnNi+AqjhqyCZ/xIFGTQp7S4ZkVP1kqoWKgVA1wKffx5TpKmBTUbveDMStbbtmTf5wtGmHJLCrE9RMhO8mj75KA4nnqlgVmk3uCII018GbFlmI+gi3pS0WVEp7jqc8jVC9M9OlPiTtjl2tQJwKzBx3Fpy5WsKYiQd/BY+rbgGZjGojrAUaiigqZtfeFL6zJ/2ICUlwoovTmi2MM6MHaIhC//5Oym3aeG6RBGDviJKA7f4FGQBrp6UiQOt6ZtjyoSFKn5GewvQA9AqM+9VULY+JZFAR9D/jHT+lrrYQEzkbIweWtUAblpHv40fuBNYHIME2p7uR7P03k156HHVlS+vH/tut2g8A0245+puD3Yre7ySwHerawbJzdUSUYrIiF0dwFu4S2I86jEp1JXNiqHvFn5Y6MbKWehYdULxwY8q8h6lzjEt5qASyNyWymC7cGjd9j9Vfncte/l/RxIWytFuOHEYRSmpxmVpeHuhACQeprRb9ZUGOj4I7lHINoYs3qE1MThUK31zNMbmMb2D4FdmlD/RYf1b2fdS52VThoraVzWuJRYzUZH0Hv++Hy4cXs09O59p2srfGDqAAmUZAri5d2Dc5PNl05ETSmFO70N2ZtL6X+CK/VVZY3md99E9DaOh/oDmODj/6jEAFNgEro2mdHQOIlSGGicEzzFqWo+qa3UyWPte/VrI0M594dS97PW5/dpN3wmRXgqZJAgb6tw63h2KNUPVtN+wL5ahxn5i6SedjrRTtB4phriXMwZXvVHjceMhF8mo4/e7bFRgQPFV7Tzd1Q8QVc6gQW9SdH0ygGj3hb/Fh1jNUqfQmILglpiH/Pcci1SO2sEK6BKQr4vMQJ8ESFmG4SawHNZqm4RduyOfJCRK3fudZgJUeNaJJFnmyAoRKQcndyyUdXV246K0g5I5JEG50Mu+FZ/9HW8IIynjVdDeqDSdC
 INvhcsZK
 yEXWV9bF9qk8MxIUPMFHz//2QaRVDOyl+fTTezk0xy4P7Ef+B5nh7QNeebzlBN2Ve7J8uEjW861eruhDF0u8Xkji8ceoGKFUXertawbSsTZiQyIvuxr0JX6/hB2NmEyYRCAPfuuZG0heHgWnaGDVnwjsEjoEHVMtdST7FBsk4Z9IxnwMZxsnD9r20KLuOvIwZxJapWw249wzZYVswwoVIpz16xqbMXQC3sUaGQxKU5SgOypSmz97/B1QxQT/x2dWDqZLLHF/osPkS/pep4rs4QrS7KdOzgDnFdPSy13k9BX06IvaK3N2zxg8sijoBbSSOphwOz2BligSYgUJdW5W9r67ea8Wc6tz/5J7Sd6Ihm523otMQVrOxfKVHdVJ++Z8cGlaLH/2Piqn3vahigWt7ICEhMycbSwGKFtfX3Q7mmm+nWDYzQURjsuyt1IBHXcA8HZFaMKj4AbWuXWRUyZ0vxhaXRexaf28pIBssRSSHzNlixBywBDnxddbbLHCyPNRW41eF4l1Q8kTSiG+7AETPpUPqcSnuZl36xD0Bb8jVubrJuskgCUQf7k0j0x3nP0cqahanLibXjZEmOrYOpm7Vxggm1xb/16RKTHdbpAGo8Q+dj4zAh0EE+j9jArTzhK6er1zf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 12:14=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> The intent of the new VMA flags helpers is that they are equivalent to th=
e
> legacy VMA flags interface, i.e. when establishing a constant flag mask,
> that the compiler generate a constant value in the assembly.
>
> This, however, is unfortunately broken in some versions of GCC where
> arch___set_bit() does a memory clobber which can result in generated
> instructions.
>
> Additionally, GCC does not reliably unroll the loop in __mk_vma_flags(),
> which prevents constant-folding regardless of architecture.
>
> clang is also affected, though to a lesser degree, primarily when
> CONFIG_CC_OPTIMIZE_FOR_SIZE is set.
>
> Force both the loop unrolling in __mk_vma_flags() and the use of the
> generic bit setting API in vma_flags_set_flag() to ensure GCC does the
> right thing under these circumstances.
>
> After this patch:
>
>             | Folds         | Full build  |      | Boot +
>             | -O2  -Os  DBG | def  allmod | Size | tests
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D+=3D=3D=
=3D=3D=3D=3D=3D=3D
> x86-64      |  Y    Y    Y  |  Y     Y    |  Y   |    Y
> arm64       |  Y    Y    Y  |  Y     a    |  Y   |    -
> riscv64     |  Y    Y    Y  |  -     -    |  -   |    -
> ppc64le     |  Y    Y    Y  |  -     -    |  -   |    -
> s390x       |  Y    Y    Y  |  -     -    |  -   |    -
> loongarch64 |  Y    Y    Y  |  -     -    |  -   |    -
> i386        |  Y    -    -  |  Y     -    |  -   |    -
>
> Y =3D mk_vma_flags()/append_vma_flags() of constant bits folds / builds
>     clean / tests pass with every compiler tested (GCC >=3D 11 and clang =
23)
> - =3D not tested
> a =3D build error in myri10ge only (GCC 16.2, the only compiler tried),
>     the same build error occurs without this patch
>
> bloat-o-meter on defconfig vmlinux:
>
>   x86-64, GCC 11.5  -8254 bytes
>   x86-64, GCC 15.3  -4986 bytes
>   x86-64, GCC 16.2  -5106 bytes
>   x86-64, clang 23   -454 bytes
>   arm64, GCC 16.2    +104 bytes
>   arm64, clang 23     +29 bytes
>
> Also update the userland VMA tests to reflect the change.
>
> Suggested-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
> Reported-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
> Closes: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=3DcB1Oqy06hiw7n=
F5L72VA0fh_HUjHQ@mail.gmail.com/
> Fixes: 1c628004e0de ("mm: add mk_vma_flags() bitmap flag macro helper")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  include/linux/mm.h                | 6 +++++-
>  tools/testing/vma/include/dup.h   | 5 ++++-
>  tools/testing/vma/include/stubs.h | 3 +++
>  3 files changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index 3826e51b1bc5..d0b304e69bc3 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -39,6 +39,7 @@
>  #include <linux/iommu-debug-pagealloc.h>
>  #include <linux/kcsan-checks.h>
>  #include <linux/vmemmap-optimization.h>
> +#include <linux/unroll.h>
>
>  struct mempolicy;
>  struct anon_vma;
> @@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(vma_=
flags_t *flags,
>  {
>         unsigned long *bitmap =3D flags->__vma_flags;
>
> -       __set_bit((__force int)bit, bitmap);
> +       /* x86 arch___set_bit() is inline asm, preventing constant-foldin=
g. */

^ it's perhaps worth fixing that. We've had issues in the past where
kernel devs thought "I need to go fast, inline asm is the right tool!"
then pessimized constant folding at compile time (LOL).  We've had
fixes for that in the past (they usually involve __builtin_constant_p.
Something like

void foo (int bar):
  if __builtin_constant_p(bar):
    // straightforward c code
  else:
    // inline asm

> +       generic___set_bit((__force int)bit, bitmap);
>  }
>
>  static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
> @@ -1042,6 +1044,8 @@ static __always_inline vma_flags_t __mk_vma_flags(v=
ma_flags_t flags,
>  {
>         int i;
>
> +       /* Unroll so the compiler can constant-fold. */
> +       unrolled_full
>         for (i =3D 0; i < count; i++)
>                 vma_flags_set_flag(&flags, bits[i]);
>         return flags;
> diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/=
dup.h
> index dc4927d26296..6d850a79f03a 100644
> --- a/tools/testing/vma/include/dup.h
> +++ b/tools/testing/vma/include/dup.h
> @@ -875,7 +875,8 @@ static __always_inline void vma_flags_set_flag(vma_fl=
ags_t *flags,
>  {
>         unsigned long *bitmap =3D ACCESS_PRIVATE(flags, __vma_flags);
>
> -       __set_bit((__force int)bit, bitmap);
> +       /* x86 arch___set_bit() is inline asm, preventing constant-foldin=
g. */
> +       generic___set_bit((__force int)bit, bitmap);
>  }
>
>  /* Use when VMA is not part of the VMA tree and needs no locking */
> @@ -917,6 +918,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma=
_flags_t flags,
>  {
>         int i;
>
> +       /* Unroll so the compiler can constant-fold. */
> +       unrolled_full
>         for (i =3D 0; i < count; i++)
>                 vma_flags_set_flag(&flags, bits[i]);
>         return flags;
> diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/includ=
e/stubs.h
> index ce5df2ede891..c56501e6e8e1 100644
> --- a/tools/testing/vma/include/stubs.h
> +++ b/tools/testing/vma/include/stubs.h
> @@ -31,6 +31,9 @@ struct unmap_desc;
>
>  #define data_race(expr) expr
>
> +#define unrolled_full
> +#define generic___set_bit ___set_bit
> +
>  #define ASSERT_EXCLUSIVE_WRITER(x)
>
>  struct vm_userfaultfd_ctx {};
>
> --
> 2.56.1
>


--=20
Thanks,
~Nick Desaulniers

