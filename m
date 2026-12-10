Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9549C606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H5mtyycN
Received: by kanga.kvack.org (Postfix)
	id AE2096B08AA; Thu, 10 Dec 2026 10:55:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB9606B08AB; Thu, 10 Dec 2026 10:55:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A8726B08AC; Thu, 10 Dec 2026 10:55:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7A19D6B08AA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:55:52 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1A1C51A046D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:55:52 +0000 (UTC)
X-FDA: 85528524144.23.9C6564E
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1DCEFC000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:55:49 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=H5mtyycN;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796918150;
	b=kZ3k+n57CZv4yUXjH1Fd1wFOR0EOROEN0hZhaaNxa8GhNPBX8uUqaze5moIPMirNEsD2yo
	/UGExLg3rPd/7sRipPSYYdAM8kEk1XQOox17b31uotBrhn9LGFEn3HlQ/3qWxvESpUIbOD
	zVH+lTSnwX7UnqI5YWa5Dgyk15IKgYM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796918150;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
	b=Zmxke2gsNGjXZOnX32KqovGwWg59IxTJ9D9Fb1vEC75B4xpOp+45GgokHTqidsqAeIwik1
	Dr0H3n1P3YNxIpLPkpcwo6ZA+uEdJhjHm7K4TuaBGaeRzajX0gAFoYtywZS9I5h8t+iGTP
	SHbSprEn4ZXVorwkwi+fJfQOeqbalsA=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=H5mtyycN;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5235be7be9so328263066b.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:55:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918148; cv=none;
        d=google.com; s=arc-20260327;
        b=Nj/72fKj+h9lpZ8oqiSGVAAI7hb0j3DX1thnq1uken2/DKxbxDX2tSNOwzb8bEAGmf
         lEbYCHloWzG0IdfB0fMsH6kV4ZeYvtRjw+hqvxb0UF2JmFJzNBS3hVh7n8Akxb58XqtY
         awW84Z8PUelM9dGv/SJ8dfUql5C46boCP18ePYtygjMdjnVLtiklp6b7LKHRhzAo3c+m
         16WvZIl8Bgom2YUrvhvMUacebhgb0UoXK81i/LSupf9e56xTOZUKegwfMWOjpi1l1Kzl
         jUz0jqr/goM4uWpBWqD3xPO7PlpBf8U41SuHPxjPF65Q4f/0IawabIqkJBhVP7Wjbpy4
         1UVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        fh=niL7vt+03enD5pe8cjdhvoxRubriY3PYbzfC7O0dnj8=;
        b=MMy4l9pUYcgeSo4/TDo9FmhuskUPzfAhsjDIZ777Pcz0qzwnqBpfDM+u36XZgsBz6h
         KdeXBlq/MAdKennbjkApdfUHlqJSIzQ8se3V2RZT06JI9P+MmkMpxTV+zldKMwYHHL0X
         teH2RrNFM154NRsDq7AtNiUUhuIlpwxUhkcYkf0ydaRQ4vP82hq1eWhG9iqvM9wbr1t6
         VN1Eqo2OCl6yQty3Kg3zq33G0OKjiI9Q7jjNLcPFKl7Zm9HfLpHKRSWcRif5R9ALtPo0
         H8SeyAkOyQzp5xL0fNecD7WLtrhyDmFd8Zb1Cit1yixuFKWUwB56A+PHUVqTjckdI5hZ
         L/cQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918148; x=1797522948; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=H5mtyycND3f1TDoYbeCeZgQREq4ryDPPrAODSB5VzpTfQl/ZYXWQqVtsNplDRB48Kh
         ZQuI6KbF72DbeYIyBIjYbN2eNySMun+kXA5QoRXvNrkVfBOESeCW9r6jUcbWQHQpgfdX
         rIiFo9VbiUFM3T6W6gVyoQ3kIsfIsUAmIExTuty1DoHzxGG0aBhRb9NGY+zieq8lSDQ6
         IkyhqrJwQWQ86bN78HI3giLVfvCwPkEqDQu4le+CzZzTwwjJqLVK4MAtWyXqMWQ7NuRB
         ixJ9Ri4cziSvgCdQ8//1IMBxcWohED6E6KUHI/sKbS2DT5v4VzCOd4qCeTOVu2O0nYfz
         yZdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918148; x=1797522948;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=YV5Yom/4MDWagCg9it7Hw4pDRXeovJ/Zb5I56w/SLlahFBnMb53slpnBftXwKwnkUJ
         B9sBDbkKdj/y7watl/5Cn3wzFZkPaozQNHq0bwEirOVVT0UHlwBRL+1MMlOWKGPSmrgw
         mH12SEjueCBJHl6nmYn2Sa+VCRXy370a/A+979N1/7nKH0oWR2nx5Y6kG/w4xCBU/V64
         BY+C+eUxrcS/HGy+9q7aN7e1XPbIS8WoBuy/8KUxfyycR2JPa3irhkj9WAT+Zk8XnB4C
         Eyr0UqssyDZgLsKr6gQxKv6bALTCDi9BBbR982fnaXDUpktPPUmz9DBDpdHwNqDvPeGe
         LX8w==
X-Forwarded-Encrypted: i=1; AL+hErGEdqzTg6tCXOmfKx0KelrNNlSS4amfYYUsT9YGCZsN+xxJaGgnGve91F4NE5Crq0pHAwb+9fDSsA==@kvack.org
X-Gm-Message-State: AB4q+uGBF+E0SxFxy5IeiWqKE+LBZCZGNC3AR/UD8OoxzVYKtYa9z34F
	LIsDSwNUuE5yA+/790Ed8LcTTZ/m+20FmZ7bSPRgIP/3m/l5XtykTfZwJIN7kuFpkRaqZXN781z
	e06KG8qC20wcos5buWsW9/1o7IjQO5ftwgRJzwqEx
X-Gm-Gg: AZFdTZeI96AsfQf4FyY/ew7glWJv7Dzxih9iLkzFylP1gqA0OXa3Ob1X7cv5ZkLQEhp
	u2vsm5WNGJdxBcxQ4h1rFberB6d3N0y+OBijBZPcCGgG6xXGRUt27rmqyE7HTK8IRBDA1ymBzqj
	d7zTEIKbP+LnAKZLrgT7o+ewdGEvMDcTVidMGQyTPWgy3RwUYmo+lZKArtNgeZqED7T8PXCyIwz
	QeWQsQkpTIrY/AaH6Nd/slW7iHZe5EDQ2ET6OjqMQ4YoQC28IS6ybX6qKd/CslZdIM8bKmfZPHU
	I6hGPJ0FYOf4lf9UAXwjfKw9dRSn+dh7eDw63jrDLS70/UBzqGdaHKBSI8McSd1GNF8l0DkTlQD
	kgyjfw7S/qnMycP1F1RFfApi1X9T4qK8TlU4j3WKyVpN/DEfA1Y0t8DQsSC9QTKVJJVZC43CZkp
	cJqeC6Pjt+Oi2fhrpWCA7qPDIp0K80Q1UynG7HvALVrXiSFDp9eFsmyijmUA3KpnugOCM+u/Zxz
	v4Gbr9wjREEnKlBX1TFOHWgo3BHubC9mdq3IdLbC96LlF8X/F7cqes=
X-Received: by 2002:a17:906:3e11:b0:c55:8af2:d1d5 with SMTP id
 a640c23a62f3a-c559647436fmr348550666b.39.1796918147961; Thu, 10 Dec 2026
 07:55:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com> <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261210101100.143fade6@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 10:55:01 -0500
X-Gm-Features: Aa3M54q-4iNP2XkXZGRjHg7-dh8gFNsZnWTufnG39vMD4lLJPSxUc1Iz4nKsUCY
Message-ID: <CADrL8HXiSc-xi1Ni8vE-Ds+=zNtLM0LFy-125qgYW72rT+m_iA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: bzdx1cbdomq8ersnnnoix6i3gonjcn19
X-Rspamd-Queue-Id: 1DCEFC000C
X-HE-Tag: 1796918149-201756
X-HE-Meta: U2FsdGVkX18WfwcdMgw5C7FQCvYXKIvWNSX1kc6eNJMr8buVdeDO5rEKIsBQUsrckLsX18J6qzwJS84Py061F/GcMWtbR/6ohEd7jtOpifFBujb9p6WpmRGRMsHo+22pzeoJ4fbnuIRVUY7dLeJM9RqUrdqvrNrLSIT8PbbtMl24sA8f1tDPf1XRelTitHL9vJX9LCu18xA9il2TNutuA6oHNQRJMpkURNN/R95bGcb1YUFIFYd4eaSHl6CZqP5XM5DNj2cHq8Hu2RWSRnxXkcafjJ2vXAquwuny3lqB+U7NeOoTgciBwpxzbDw5M8U2BGjLbpu46vMFX3epxKHxcMkAx9X9b3VYyNPeh0X4n4QdyQUVuTRafJt1IzTRhHdvrwqect7hHogY9NBfr5hHQCZgIAi/ETikgaefECljX0ItrUwip0vE+lw9UaxXJ6IkyiE5CMUiPHQGYdZiK9935wLj1hji9O1bu37jsJLNqoncTC6MZer43tYf0+Jdok3Kse/tVGK+6ArBP8lysOuQEFcKWpUIg3Xi71Eh26MEv+fMBKPHEv+2kIkZvjwNTjRDEn+82+CMsbNQ58n7wIAGKXe5rgXi6I9hWCkGL822zjQf1ASxiPfxThLGHs82xJ5a5jgKC5OFbCwQ/Ts3UmxBCvG8ezJl2YHU67M9paDs6OwSBweibEmT3l4L6bUbrithsx5u9pWeuvIXZPtcr1QRQFOIIDkoDUNoe01A74xjqzi6jUkHzuOOmRWeP5C4kVuf4pWveJ3cJo8EMmALZvD2cLfYhGO+ljwctozM9+5tvZqJ82XOTVtmkiUHaDZ71k4/x2NoEkNwVlocG4M9I956nf+x7/K1Ogg11wkf2UaVuZPNtwqZecODozXF5r2gkBCeB46D9y6+YKuq1YDDL0bpuH8iFsJvtBI9SR1/b2szthGuctO2+vn1HbjocAM7mEbw6jY+fa+/pLf6DePtZyc
 4eIvGDqu
 vA2TapMMYemIJ5mPazFg1j49U4Mwpq6dc254jISBvWKyI6ulUCmhHYUdZQUl4e5zCwISwcVLGXnqETEgBCsbm7/nhnOJW4HD2pSnTLM7aMA4T6iF7rVUpm7YJR7YXpe3Fh4JLGOKkGRwYmjplZ57gSsCSNNzvqLjLRmFXW3ggQJ0gMX66LCKGrO3XwcB/vu710Tl3m93fmLNWJRD3ZKLk6jO6zxACNdG/BLzS4H3gmRnez7v0KKj1QHkK2u52tIVqnpYJ99BGwQu0UZS+64v8cexBQPxkfsHyJqPb1sh1glOyoHT3poFrPb9PV7rRultg6i8fEVBtVXWnpGzXLd+I73GPXzYCLdfR50a4/Ck4EyMMx8/ayMyd05lKyUl9pLyoUeI5ndjjwLXumccLa1vGvTR1rjKIZiHZvdm4FnzNq0Vmx0PEM4ieVN8DETQlhy3vu/TD6bPCVfksZs1sB5PdAUwwj18ZhaodBRY6+J7Q+qieEXGKlDpkPtY7z3JtzyyzGldJa+asM38KpxYGJubOZ24brJEmChdU/nDEn8ndydqHBrZosgQayms8miWVqO1huvTLyBLRQI5gAfiFZSEJ2oAgYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 5:11=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:29 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > uaccess_without_mm() is inlined into every user copy, including every
> > copy_{to,from}_user() call site on architectures that inline user copie=
s
> > (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> > adds either a __bug_table entry or an inline slowpath call.
> >
> > Keep the NULL current->mm check inline, but move the warning into a
> > single out-of-line, __cold function, uaccess_warn_without_mm().
> >
> > The trade-off is that only the first offending access in the system
> > warns, rather than the first one from each call site. The stack trace
> > still identifies the caller, and the access is refused either way.
>
> This also adds a function call to a code which might otherwise not
> contain one - so reducing the number of registers available.

Yeah good point. I don't think this is an issue. Maybe I spent a
little too long looking into this, but I wanted to be quite
comprehensive... :)

s390 is the only somewhat concerning case, but I think the text size
measurement I already did shows it isn't important. Let me explain.

For architectures that don't define INLINE_COPY_USER:
 - `copy_{to,from}_user()` already calls the out-of-line
`_copy_{to,from}_user()`. Perhaps this could be inlined with LTO, but
my tests with CONFIG_LTO_CLANG_THIN=3Dy revealed no inlining. (Results
below.)
 - `__copy_{to,from}_user{,_inatomic}()` on powerpc/riscv/alpha calls
out-of-line assembly (like the non-s390 INLINE_COPY_USER cases below).
 - `__copy_{to,from}_user{,_inatomic}()` on x86_64 is genuinely a leaf
function right now, so that case regresses, you're right. But there
aren't many callers, and I'm looking into removing these entirely as
well. (Perhaps this line of discussion will come up again in that
series.)

For most architectures that define INLINE_COPY_USER (arm, arm64,
loongarch, mips, sparc), notably excepting s390:
raw_copy_{to,from}_user() calls assembly defined in a different .S
translation unit. AFAIA, the compiler will never inline this, and no
forms of LTO that exist today will inline this.

For s390, raw_copy_{to,from}_user() is in fact inlined, so we could
genuinely be losing registers here.
Some .text size results for s390:
 - Without this series: 21,008,672 B
 - Without this patch: +46,195 B (+0.220%)
 - With this patch: +54,440 B (+0.259%), delta: +8,245 B (+0.039%)

+0.039% extra text doesn't strike me as concerning.

For completeness, here's the __bug_table size:
 - Without this series: 178,480 B
 - Without this patch: +19,152 B (+10.731%)
 - With this patch: +96 B (+0.054%)

And the x86_64 defconfig + KVM, CONFIG_LTO_CLANG_THIN results:

Non-LTO (LLVM=3D1):
 - call/jmp to _copy_from_user: 808
 - call/jmp to _copy_to_user: 660
 - call/jmp to uaccess_warn_without_mm: 54

CONFIG_LTO_CLANG_THIN=3Dy:
 - call/jmp to _copy_from_user: 808 (+0)
 - call/jmp to _copy_to_user: 663 (+3)
 - call/jmp to uaccess_warn_without_mm: 55 (+1)

Thanks for making me look into this!

James

