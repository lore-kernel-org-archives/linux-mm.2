Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A79C606A68B
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0uLKP19c
Received: by kanga.kvack.org (Postfix)
	id 58C7C6B05DB; Thu, 10 Dec 2026 05:11:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 53D906B05DD; Thu, 10 Dec 2026 05:11:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 405226B05DE; Thu, 10 Dec 2026 05:11:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0EEB86B05DB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:11:08 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0C70E1C4013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:11:07 +0000 (UTC)
X-FDA: 85527655374.09.C5E7F88
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf21.hostedemail.com (Postfix) with ESMTP id 2A3B11C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:11:05 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0uLKP19c;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796897465;
	b=kG3KnxaYOZsOxVPlDz7W+e7qTtlGvPnGl4/twWkfTC8edtgPov4pDc47ztYLv7tuLe860u
	q9JZhS2cBpEn/6YHpVhCqmBYP2QBIIs6Khbf4RW5E4ohvnoIIkO5HB3bVknzqxVwX24bWL
	batfENYoC3UmmmxPIIWtiWd7dEcBhDo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796897465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
	b=tkZWdK9cFGlXTrfGlW4AzYbyKZGSE7+6OB/FFjZ8EiYEFxsga2UJkqxhr06RhnAYtQCIL5
	NQaj6W/QQFB8oHZGnlwQ2Zrvw7qA+AY40RBXuNvTzTbJjwXCrIwzkQlha/m0/IUS2i7TPd
	iCYPt9bYtewcFXtGa7YkpNdhDnNuid0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0uLKP19c;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so3042165e9.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897464; x=1797502264; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
        b=0uLKP19cIL/X5Z+V4JmdUQcYVjwcyabHAmqGR4tqybjrn5Rl8AJJYSDmijXlnheb2h
         7138UndKIXe+FBi8jw5eMqzplNLuno9IIRiyov6AUHtyxyOm3X22wXJNIIf/NcqhCkF1
         Ox5rapj44rwmMvIfMiDdhMmUHsYAUlPDbUSDquZAJ9FaZG9uQJFL0f40PJchEfHHdUOZ
         eL4IRCRw/UfzEhGiUjF/e+W38ddfgck2F1bwmikikhtwsgFS/rjPu/f2lqj4w8hmXFE+
         ZRekTadj/IqTJ/MOwp2xoU+IuheNBr9Kl5VRN+DcW6hZuhZdSoRcTJrhjhDmqn+PfaEn
         /Ciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897464; x=1797502264;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
        b=ShWCGkoxIEHDisluWXUJMeGwtbwMvNrEA7hfXWPE/63Xsrf4Selo0HWx319yzY76Ay
         gYoIzSVj5R1qXgdqrAUvYWZju767XGn0hY3Cx3rvMns9U5Ylm08/+TLcCpNn41BdyPMV
         8Lrc6FToOr3gMfayDvL3tmeyBgDkIlewP5GvE0b6L8UkITx6lPgR6oJAlCvqE0/x1+OF
         ZnszGznlBw7Ce0CjeBC+kJIHSDAUUVekFJvNhU7+95BNY+AJRVR7xe+hKyixt8yL/mPO
         y+OrirstBuYxfj8Tl/4CBxlw6QpxROsiQkTqRLV47p7bN5o28c8lhdwjAPJGGYAh6jEg
         8oKw==
X-Forwarded-Encrypted: i=1; AL+hErHed+xi7Hs51BTfpDdQabD3EHnzmUpm6FH9N7uLHccyDnLebpmgHsYWiOBY9YIonOHatkVHntqM7A==@kvack.org
X-Gm-Message-State: APuU4Z80uly0m1+K5EZjusv0ahP+CFfb9zeh6+G9dKScQpaRCndG6V1R
	9ND/JrSIEskrO9+N0NnpIggDSLjikWjXfiY0q9WVvQP2ORTOEV63zDXS
X-Gm-Gg: AZFdTZeFonmoPQvNYboJj7TK5Pv+Oc2l26xGgnUS7Tf7PmaR3afhOSiJ5GStNXLeYdM
	qRefhrAElmsh5JZ5xyCxGdivPlg18wla71sMWb2mytavAHV/2VlgasSAUxCGdHvwoJRqSk7PfWH
	V/ymsVphKpVlM9xbd6zXypFoAb66R0AVzq7vrauRE467x8s9ZUKquD8E5AlhJe2xLfHJmrLtCzP
	q3W85Nc589xTHb4y2cGFovorSlq1NuhZ1HpJeJrlzOkC+nptT2jadrSKu1jwsXjuWCf7vKu0NA8
	P3JVvFt25g1ZOLY8NATJ0eFCfzwiybtGehXyWc/cLA+Upf6klgPAZwgcl9l60IO5/qqRkRPNDzh
	mTmbhxjPG5T+J270ZG6QMtRU9rOm3FTMQqLthvqQSqN+Ec74pRT4ybIYSC3oUS4dRq2HZTAvJ7q
	5Tk31pTmV6HmaNF+Rx4/HxYTZg7U5GKJh6oeqPGDPLRWoBkPNXR12FuQ3vQB3kBdj5Y6LYmYCp6
	n3HQ7x5deqgO9xmjcyjzL3w4On6ATzWakHY/imGPInaVw/x9OS27TEVwH3XNlZAB28MP0KAu2Zt
	kJmfq1wz4wy/rOPFNTp+nCkLOleyQiDy1UknItygWxAwA1VKHGtwytZCU5U/xKtlIA==
X-Received: by 2002:a05:600c:290b:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bc0ed37829mr73997745e9.30.1796897463373;
        Thu, 10 Dec 2026 02:11:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc24306bf5sm2024535e9.11.2026.12.10.02.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:11:03 -0800 (PST)
Date: Thu, 10 Dec 2026 10:11:00 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand
 <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov
 <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
Message-ID: <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261209163830.476066-10-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-10-jthoughton@google.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wpbdon4proxkgdci8jqn8xbi4wo4xegm
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2A3B11C0004
X-HE-Tag: 1796897465-165207
X-HE-Meta: U2FsdGVkX18BnEfgYiKrH9XEVXI4rBdOJtEzj91ZWHp0qatFInRdQ3D1pdjzad++jl8Set05FOM7GoqFoMj5DLo0+17BGDXLwBQiND4lNsiSTdTKFfTl0Nxcc+TU4qc+6eumksB62mRJ26gh5Cy+ap1sVqfND+zTHBuMDB68YPiDOck+8GJA0ReqZ1HgTOTxZshJZywYDtu1hlYAAADyk6E3XuLk96n09P68BZkzOsP8pZ9ChRZjyfyXMMhRT/7vl5UtJlSaea3+zh5RkM/VMbGxLezgkOy4nxg3VHk+NBwNm3ef4ePJMNwAgNJWqpkSxBOmfYU+NQoeUv2wO9s1C0liP1YyCnNVsFQK/o7AbKTL0unC/90haZPVxaiwjHsymukkEdhcvKZ01561XCGUQ9FAP+GCdm/F5nPYH9QXWO7J9Rp18weUMNhOq/01aNubi4ShxJtPqMM7Z2QqM8Ave0k1BssV00+cQqmJ/5+z9sA45hYlcDHctJRZIAZNWBxQhi9FFguHq8ImmBXGa5XzQu20AuWMih+yBC5wYi+GDAy7INtCeXd7j9nA4chOhnANtfFwhSZ1m/E8CdLaMF05gcdNA6NEnMKkW7fxM3W0+2mLgHStF8pBeAe+PWfKhiPmpISqUMETlS7cPTW7Ka5BSVSi/P0Y6LIVkedHXWpTtUT3Kts47A4NgmRZDRQB/4TeDUjTEGNiRVIYUSTw6kJjd8Z34nPPmR6MgB7fA41oblR222XD3bDfAJX+OK5UbulOozJVj8BAQGSYFrc4y+Xa9Qfe6y3CglFSr0NecNF4PLLPxs7TIaadwRIBv3c/epBvUEDRAr4JutiIjd00HrJznVoJl5Mo1363UiFqFU2PFTZ8daUJ4zUIY2xq6AmlL6xr/S/lgWAOwd3hwodf1EGQU9y0wzw6zhbvaKYYmEfsXhG7fyLVZt+UgC7w3VSle1zXUUKAru1prcWCGy8w2xx
 06Yr1Sng
 G+OSlwPtxCY63YtfVm7yur9lbhva5mlMKvsTIfSG/Ra8+Kx0OYNNrAdVU0Hmb1LttBVfi3EykDhPn5rGC9xv/Z/oiwW12ezQ2LLSei1ZttlRkjoU9zmvbUWIpPuSIjepot+AYgauk2QAgSyj9jHrP4PU+nlgQo7ibc4oZFx4eLkpsTSZoBaWtUIPc6Z5ZlHtFHzrorgGn5w5vyhJjLtJSuQQz/UA3CTMa2lpETga9KRKhj98RQx4iBaHxslDQRhF3qDoKrFjkhdC/r2XytvdClAkg0VT1tqd83ogkLWN2Cw42JQImllsZ4TFvRYcS1brU8TJMbCltkgAYNvrmbCZ4Fv9acbKL2o10KYq9f8JNIFouup9lbyNEq3thZ1wJDPitdioZtmRjrspnclN/taiEpV/koNc66U6/FSHInKxWgEPG2aPHZB8Bqa5Gi2wwG0Je5WdD4wz5yadm7GiOloDykERxNfixfHG8rShJ04b6LK8j/TTPahi5nMX4HWqBG/Wwou78ikGTmJfw0lb0AA/KukvXSazGNngLogmtbtLsJPZGx5Z1E2hDWpwB0/C5xv20u3Ai8RAfp6i3Pn3V2jIntPUH5ah9lAUgU8tLQPQO3Nu3c914rqsb7Crhw5SILfz4nItMVNjQbdpXIXJgXxYMIiRQ6wP6okDoD/3IjuhOqeB2fFE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  9 Dec 2026 16:38:29 +0000
James Houghton <jthoughton@google.com> wrote:

> uaccess_without_mm() is inlined into every user copy, including every
> copy_{to,from}_user() call site on architectures that inline user copies
> (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> adds either a __bug_table entry or an inline slowpath call.
> 
> Keep the NULL current->mm check inline, but move the warning into a
> single out-of-line, __cold function, uaccess_warn_without_mm().
> 
> The trade-off is that only the first offending access in the system
> warns, rather than the first one from each call site. The stack trace
> still identifies the caller, and the access is refused either way.

This also adds a function call to a code which might otherwise not
contain one - so reducing the number of registers available.

David

> 
> Compared to the base of this series (vmlinux total size):
> 
>                       inline WARN_ON_ONCE()    out-of-line warning
>   x86_64 (def+KVM)       +894 B (+0.002%)         +919 B (+0.002%)
>   arm64  (defconfig)  +40,948 B (+0.095%)      +24,601 B (+0.057%)
>   riscv  (defconfig)     +888 B (+0.004%)         +881 B (+0.004%)
>   ppc64  (defconfig)   +2,836 B (+0.007%)       +2,413 B (+0.006%)
>   arm    (multi_v7)   +62,832 B (+0.195%)      +18,521 B (+0.057%)
>   s390   (defconfig)  +67,899 B (+0.222%)      +48,896 B (+0.160%)
>   loongarch (defcfg)  +58,496 B (+0.122%)      +51,381 B (+0.107%)
> 
> This saves 44 KB on arm, 19 KB on s390, 16 KB on arm64 and 7 KB on
> loongarch, while costing essentially nothing on x86_64 (+25 B), riscv
> (-7 B) and ppc64 (-423 B).
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>  include/linux/uaccess.h | 8 +++++++-
>  lib/usercopy.c          | 6 ++++++
>  2 files changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 067f919e4732..bb8f5a111b3f 100644
> --- a/include/linux/uaccess.h
> +++ b/include/linux/uaccess.h
> @@ -25,9 +25,15 @@
>   * that keeps user addresses belonging to a specific mm must check
>   * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
>   */
> +void __cold uaccess_warn_without_mm(void);
> +
>  static __always_inline bool uaccess_without_mm(void)
>  {
> -	return WARN_ON_ONCE(!current->mm);
> +	if (likely(current->mm))
> +		return false;
> +	/* Warn out of line to keep inlined user copies small. */
> +	uaccess_warn_without_mm();
> +	return true;
>  }
>  
>  /*
> diff --git a/lib/usercopy.c b/lib/usercopy.c
> index 9146c729c47a..3d547ecb74df 100644
> --- a/lib/usercopy.c
> +++ b/lib/usercopy.c
> @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const void *from, unsigned long n)
>  EXPORT_SYMBOL(_copy_to_user);
>  #endif
>  
> +void __cold uaccess_warn_without_mm(void)
> +{
> +	WARN_ON_ONCE(1);
> +}
> +EXPORT_SYMBOL(uaccess_warn_without_mm);
> +
>  /**
>   * check_zeroed_user: check if a userspace buffer only contains zero bytes
>   * @from: Source address, in userspace.


