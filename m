Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67D61606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WUH1yz95
Received: by kanga.kvack.org (Postfix)
	id 508206B0661; Wed,  2 Dec 2026 11:54:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E0266B0662; Wed,  2 Dec 2026 11:54:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CEB56B0663; Wed,  2 Dec 2026 11:54:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C69E56B0661
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:54:25 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 05987803B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:54:25 +0000 (UTC)
X-FDA: 85499641290.25.FEBC279
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	by imf19.hostedemail.com (Postfix) with ESMTP id EEF8E1A0013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:54:22 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WUH1yz95;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.45 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796230463;
	b=p5aSUkFz3GdqGK9vDmMTbu4DfikA4c4XUH5KnZZGZvlFYs8u8HqOPjqeQT/Sw7GTJ1qf9y
	tpbfw17z3lc+wJ1kP1mLiFfl1XtnY0EDJ5x0fU8b0TrnndFByIOapGq34XB1SXAU1czrTz
	U57TaJL9/c5m3ihIqu9ypLjIplentgA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796230463;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	b=59Q+r8xEUSLKTjN+Z5o9zmK3KnzpwslIXzNF+Dr9CGrp4qZKGXGgZ+mlkNqrK/lWeuE3KG
	9g02XdPODadezPWyzEHlWXbFo9+10BBPED8wL1xLyePGyTOYhU+pgogF2jjbIJeNVdZCK7
	GCCXObyQ7j09pt9OP6TLFxfY22woEuk=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WUH1yz95;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.45 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so2125359266b.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=lpGWVZkId6nrJd9c9SvAInDa0RXWp6UF6QtfYrfjl+OWrUnl+rzHlFdORDlXYbG4BQ
         TJULZ25ASw2MF9lwIr6T9wpTiK1zC9L0v1vOAnddn744XrkCRc4UIj6aySzvKcu3R99C
         Zz1z6c26Qcao/lS7FxpzEscPyNxhdYCatIlYKVpOtEAmJhrYLVPmA/zuKgc6UmBPJvsG
         dz0agSNuMeBb5sOwLQMPWf6XTa3hWGbX42RRFFWedCotetN3hyicJ6nz7CLDjl70XQKK
         4Sgv2aWSXtV4aZxFoYEAtUWDkq49moj6qN4Ff3Ms6v2XVHLEDw+qyHhmNAm7HGn9wGku
         nxxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=WpbGt4HzrG6MMCang+FtYshlu5zIYHwMwOYenhgEh/0=;
        b=atm1uZsvGSDukL8tuvN8aITUhW3ijISiQOXyHV/5rRByYZIkJOExOrpAVKPrCRs5wT
         pS/+F2OSXA5SmyUtoXPBXYwdKeyM5uvwS4r8fHLpqPc+uXOgJj/YCCboUrxofH2V4jjf
         Sb8bpwU5PRjhCd+6rgxKFlNyd3vrF5jxLTwSqEHSL2CK/qTYI1x8TXA6U3kqp5AjegPE
         hp4Q/uT6zboQUFLp85Iw1hhtasAKxtlHBTrx8BkZuUMZVpnRAZr9FgeNJ7IurBtRoyZ2
         Sq1/VOc4VvIxwZVa2RtNFgTH8+C12mDpU3c9oSshO05WQO5oq81zhFX3QksWc9eBOn9L
         tyBg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=WUH1yz95wY90X3hFHwpQGFEaNCskDDWM8PYqGwlPG4j/DBZ9F4mtgmZIQUvlCxXfMl
         RjLcHAvZ9twSLi+i7eIWWv/pBLBLLpYdx98Wb3MUqphgv0ytmenQP1yY640R8mJDvcj7
         oOhpyV4KU7MTgpB96LedFyIDUX99hViLjkG+2S85/KsoA5PrScsSJzf6dtdC/YlulPe+
         hQw6L88CZZH39PGFAPnyR6rtdnqRb11jhn3hl3hKa22ytzrhytar5S0KyEpSEpo4J/PJ
         TqXFHivE5Iwr/Ml2V61/FNzhMWGbAVyi7h9HIets8405zQHnSHitrGsn7TrdGUQFrR9x
         omfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=zBNSO3AqsTs4NyBbBq7Jd5+IrUgLwmVNdqSJ7N2dLEnp+PyIUg7C29L1SQqlnF5KLo
         /ZPOJxdgxcNLB2zeUTlPCe55mNxuZyHIHs9+7HxJ/+F5f8g5fKoG/2tFrf+3dbvviBUa
         Zzkr+qIeH68yMdpC4Ur+1iw9US/UqeQ1hNUeRbiImCXbyO6RGERKIfzreojqMe5N6rLu
         huks6bbvTpc8viuJuWlF/lW/ctPEGqyurH7pFBu2dT8+tgSqL3yPuNqu28uoCA8Ap7TH
         RSitRzDEBveU7dLxFuVKe1ZIJSYOLM31Srt7ahWkCRdit2lZg9GR6YyUdaZ1pZgmF6L2
         9Pcg==
X-Forwarded-Encrypted: i=1; AL+hErFjhpTMauIZDpi8a3Lj6VG2ybFHe6PnF7tBeTHCSYbIE25DFK/3r5LuHV7OOOXSBi9ApFIxKRwmyA==@kvack.org
X-Gm-Message-State: APuU4Z/GSe+79BKRFxfVKwg4Y4os+18ciBRcUR80QWoEltvovVkIMCHv
	g0Jru4awHBYe3A3xYOlDY0dj496vA7i6zVqJBeQxG3p6yrhPouXnAJ6t6XI9KpLCBA3thPmSWFi
	nepF+ZGGdKKaLYyXRGgFkBTl9k0HDZy0Nfx9cp09q
X-Gm-Gg: AZFdTZd8FGHzgmuJrpbDCw8nvOJXg9Z3NIRsCwPrjIifuNQtYkMiW3TL6kShrD/MgMV
	XQ3O5XxaZkBc9lwwpfZkgLtcMBTcu9ckry6O6wf0dqmuWozJ9s5g87ouUm2mSpMx/Pr3cH5UKXo
	XIRE0aGAptOKNCVNDHjcXwgUzXN/AqPqk7PMfym3HMMXqHiwqQViHc+PnqGaVTZToy8ssmo4BKu
	L5dRHXI7B7c653CZA9Iwgf2aOyABEIvrOtqUiCZ5U783wa/KDw29Ch57ioa0krkl1UYF0W2Gqb0
	BYSPCpGqBNayydCqnz/t8Mcc9ddD5HBzMuFstLObrM8TSmXY1EZ7yqRNDIa5R7AEJ/VSCSw9wx7
	N2sutk0ZM5XMRGljhsAvlo/Cqmn+mnNGggqLd05zVZJ6TdQYTeiM6uSlLg6V3kaA4cNFfkZMDAR
	9nrMDdBSIvbhKCK+qjS4xS63jyurMgYWszXUnGmWhd1vS7D9N/DZxJTUd9ZeQJPKFb4fZJCHAOS
	iEbJ/b3
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: EEF8E1A0013
X-Stat-Signature: ieeftdy6m3aw83pyrf793f6fmmd6gb81
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796230462-167432
X-HE-Meta: U2FsdGVkX197RDYA1N67nD7azRjMxU9bVaeVYPltKT/cHIffRuxDYldubnU41eC3CzbkilFmWphcCvhMrPaor2EitXnP+ZWxNycXjwvyINxqgP1SWk/NqfB2XW9qLdy55+7t4+cXiUjc1RHVhWdUjl1UYY+kMiDMgWOGG45uOGqBYdJhC9D8ZkrrMG1VlayR9BZcTSHEOm/neRpRribHzuEiRzih6qfCYMm46f44c+3qspPn/p8WgzlJ4+bpGEldMRRmBhvreJtEu3TFtOjv5WfSz4Hp27aVgXVUdGtAbmMl+PDfdRQ7UiPkr8/euHqJ6+vejaxGvYphmEHEzSisH4R8+9f9jvr13/lWwsD2HWNkQDfu11z2FdKSSSy7/m4Yv440HeqXwTh4eEzLA3tPI2PWHKqMpIawFu3GK5RNUiqxFSAsNLLUE5NfA7GM6sUU9wgvY72sZFgaOxH1Btg57OCwBz4uctIWj91XT7VxFDTn5+RBTz/uzj7KXdY5EZZldSbuwA8yZG4gNlJ/kiLpOLG2wgl3Pdb7bie0mGiYHdEdHCoTvj/BVOUX2d+yU1LDvwyzye/uJU0JpB+ccxMgPLXV32bN3WvTOwzfIcfQ4DQ82dvLvmAq/X2GudlTb4QY8MHPWq8RxEWBVaZkpPRiK5vmrwKHp4ROz70FOv7BjB77aJub3q3y12J3deB+qOqBWu8AWQq23t1853oQiyHzJLpAKgV8TYDdMS/yzRGUEE5mAajpW/zbASAFuKG/qkw7KnorS+vkipxf2sFCQbFUSYRcCebWOeVos626+ABFgNpcYG9fnpBEZAvCqlU+mRNDj2pWpOES7rWfkoyAO029WXwk0rj6bjwkU40clVgX+t+IzHm9Ttzi1ZE5W7dMtJmnytsfLXhAwDSFEbwjoSW7ep7xWPWoKDdVLMZK9eVvQ3nXVi9NSPi9GGoiX0snh9SwBuOIqUzyW2vRRNbyL2M
 XUG2XMKt
 z8aj2phkLayHymXRoGl6umTH6Rz5IzRMeBEpSJ7qtqjKsxkbTYqOchC4tA4I2WXSGEtfGkJR0Pscrpb/zwh7Jlu/+kNkenrd4HM3Kj6Oyuyavfzd/LSg61qDqClL2ajqi14OFGCUWLw6MSYBBOGhJdGZXvaxUYhspYS8h/LV/xMq7zCCK+s6Ru0rNZ8NV+ztBYgC5Ct6/orDWgDmD3UxFU8tfa90uZIOwICCjCPhP+UqdsbTU5hObZMbXyIMKrKptKvs1LRwLXGMcqJDfetIHnX0I/t8/2TlQesMzbSlmyla03kBkR/8WsTNrbwUAyEhqKvEqGX6lSsz8BSQXenb8CrsrzHBHx3OxNk8mNbe0nx+05VxSOpexwn1m5rEcn9CPpIKn1nIkEOCMo7RvUoFGQ3r0xSoAo+GX4+QMyKClT12eoAnCBsY0x5xQt4VaClDizZnoux3z7sx5LYQjPSI2sDR29b8pES7E1LC83S4aRNdrZSIdyTSKWe/lWyhzMZz5TX72b3NKEdcxuLpRPlkPeamrb/XQL/KNCn15yfAwds3fPLSRwU1KaXb7wWcos958XVN0UC6d+gwfnpfdlC6RYToxGCWWS3FuU/usOPLjVssu7uG97uOOa7Vs0w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/

