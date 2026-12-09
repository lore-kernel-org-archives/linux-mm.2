Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5492606A336
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2gZNUXS
Received: by kanga.kvack.org (Postfix)
	id 143BB6B05B8; Wed,  9 Dec 2026 12:05:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CD706B05BE; Wed,  9 Dec 2026 12:05:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED6C26B05BF; Wed,  9 Dec 2026 12:05:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C940D6B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:05:41 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7A04C1C345E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:05:41 +0000 (UTC)
X-FDA: 85525071282.19.683B505
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id C28614000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:05:39 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y2gZNUXS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796835939;
	b=z1vpHdbyb+FXFrN7FVXsTK87RoPawMAxiQ83e+oTQXIO+cjSyVJQmWO038/48BUXrE6wK5
	G4Khg8lcO6/Win05mcE6och7ZPCrt7Ph9gDwZfhODhCCJfOu4KtGvWI5X25+hDcXUy/4oa
	D5b8adbA9LufG+q81d5GnOjeLJuxFS4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835939;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vmh1DrN3qAiREkJjCVrtqlFQzkoUC8G4M20azSKJC0o=;
	b=wTXGtIbMDSswXqlOMto+nvCbqHPczhHYgdjk8T7YE64WKzjDSiW5Ds9IRE14ufhHhrqMKl
	2tCEdw3mghdjuZYEV5fwXw3HJiQ9bNYo359OmBCmxjvOJKEJ4+8Ht6dVY90tedB32yX5Kf
	Iqm/ZX62fv4CqHKFBAv11k7Os9GSqzA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y2gZNUXS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 508106247F;
	Wed,  9 Dec 2026 17:05:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94CC01F00936;
	Wed,  9 Dec 2026 17:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835939;
	bh=Vmh1DrN3qAiREkJjCVrtqlFQzkoUC8G4M20azSKJC0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y2gZNUXSzKAMHoLOQGkyhT7+PdqgPOcyRBXnKPk0q6krK4MESdIJLeE+trFI1+ooI
	 KDNqlxSOVEjLJKgf2ZB8qUkP16PJrEj//1LmQNrYCKCWNszdrkjQi5pIkHjCv+giDd
	 ZgoaoFfL/mGqdzJuqIMKWqzgK6LEAO0nhnXgUTLZ0i6EARugIUPLMWjt3cQEN2NGJD
	 RtJce04YKEsQQ6REXkAcHwFBh8T4nmMleop4DIU/dQqC/FI74b8Dk5BsRUtdo6hF6l
	 aMAwNVJbYiRfiedeIZxL5O+7kGxqYFuUIQS02lRJCTB3GuCMtVnd2RjC0J2dMpVNJs
	 zHXfOwIynfLeQ==
Message-ID: <sashiko-outbox-259234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Jim
 Mattson" <jmattson@google.com>, "Jens Axboe" <axboe@kernel.dk>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>, "David
 Laight" <david.laight.linux@gmail.com>, "David Hildenbrand" <david@kernel.org>, "Chris
 Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh
 Nguyen" <dinguyen@kernel.org>, "Simon Schuster" <schuster.simon@siemens-energy.com>, "David
 Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "KP
 Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
In-Reply-To: <20261209163830.476066-10-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:05:37 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: s7a4sb1jyqzbmrgf868t6xz5fn9qtzco
X-Rspamd-Queue-Id: C28614000F
X-HE-Tag: 1796835939-688146
X-HE-Meta: U2FsdGVkX19wMZ+Ww4TLMLFGYSd1AudmSujAUAYxhB4k1dxrIW31Ym+wg4dQ4PYqNuqjlenqlbyQod7qKMBcEaw9vSNCcHXAvFXJ0sRZvzJo+MOADJ+MXr/Ew587xEBKN4sHRuUVCiieu4ZretJqdvOiy6+FkfkHcf4qZ9QSFKCaWCYFrcNKzjZywGYsI6LcQE8IW9ygH2CEwUmZdqZ8z5plYU4iqn/GDnTYf9yGBdXrhNrSTqxpfN+esc+Wy8U3+vU/UTTTkrDy3rTe6e5GacOjJhCp9pbn7UMkDkIlBDB5foNe7tNl+AkChq3+sxjsjwkXOp1OMcmspw5IkI9s/LWi7Q7wZW6AHb8cRiTf84dKPojpSjCZha/AmZo1/FBBaGLVRIhZzHMlZ2tViMsBwbDrqRttcfmTusTeznEdS21pSsjwTFopfn4LQ1qXV7/Pl1SogMU8k/tA5dyFf1kP/aCfeJrpff3lAF/9pHUDkfS7dL76fdNjtx6Ej9lYdLO3taGNcwe0DXBKvOUMLbNkvDodIiq0SqglcT4FGX1A14enK4XlQ0yHR9NWB/t1ci+TIhFgBHiPbMThaJsfaKtsnPeSPxeVeR+txFFTE7IplPfLSAFU8JD93Lhba+/0g1tPo17SirDA0NHLUlkhkfCXn/Pw3yidiC2BJPJsb08ZP90On4OKD4zwKqc69dZsHdz6g0Y0OqTPSaBrpMCvS+/DntM97CVftd+xgzdjFaP1X1sC5QPX1UAHNI9NW9AXyS90PnZmukNpXMapc7MXAkUg9PPB2pbycOQzqSd0LepFlhp+cm0+DllKpgJJdvOsOnOBN3PKRXkEbFOEmRdHToCJSkXn//EE6bhYC602Vobjb4gbcSnPTVhjEX/R7fjF6b1OlkMuZrMdOAnMlc3fEP/AoMDdW2/Ulv/K/ns6LFpUypAAOPudsATDuVZhKqYk+Dxr5SFtKJUI3zQZ5shPqCS
 HLJV3MPP
 rNRRF7xLBbT2mtadU1RKbnkjTHrj7mcsE5JPu8iNjRIiaXce2ujsX7fk2lq5TEUTGUyraGobUvGtsX4xC45gGP/SG2YfkoQyCHGmzOi/Kx4uymOoOWrVfrh+ryt5qXydmjhJXAyhdAGO7d03lNTToUefka+FSxPHffSLJAkJDdxOxSxddqNq5MEqiSZGoj1/RE74UUA404TnambZZ+7N3r46bGn2Qp4bCOXaKTdhz0jSsbRnDMzWzybO03VlBpgbCtqfLg4QqDVc+NpzA1r/4Lp1BJBGbqtuCb5YR3glTVofQAdlHq8kYqlIiliyXhGuZDZuWyb3UQatvY0BAhvoYd+69x1VFCs0fVvcfqvoxyQeml6a1gg0EFDfmuX644SHVIuKMr00mmdZeEi/NS6Z2POGdiD4Lx0mKmuFKwu0493R+sQb+rbo3y3/C0B1xgPpexK6bT6vLw9KtyhfKI2DLV/LeQtgBVO4a0+3P9HqUjdJig0HJmbeR7Sg30kzk41R9ZoIbGjmiCu/0d3kMYpUFMXvRWn4+fuQHkQZq791KZmckb9vKhr1nHlot5cVjICvvQzlNR39IUyQ1JV/1qyJSeB2MeWdNohGmTiKuDtFONB/7KydelxgRlnepUqg1eP/u8+k8ggw4ZK9rEVam6AQSC64eJodd3fSIB28b0LwJFTiaD171PnKIONnCqewzz8+GFBtjQtVYWtcfG6Ow5y+U5MDylEYcnvVhG9DVdkKB2FRiylP5tSQCh9gE653nwLr6qW9QVpVkstt+KCsU4EpGdC+r5L7WHNQqhggdt7JL3R7JQPoVmGsUM9DurDet+tFNN2oIBqns7Z90QvX/LqszrfhoCd4OupIKUa1kVa3TSjo3WbW2HD/nLhX0j4x3WGmbcryJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] uaccess: uaccess_without_mm() calls empty exported helper under
  CONFIG_BUG=3Dn
- [Low] uaccess: uaccess_warn_without_mm() lacks noinline and can be
  re-inlined
--

commit b9e25d48705306c9b8e1e4c4d2f6844e35888624
Author: James Houghton <jthoughton@google.com>

uaccess: Move the NULL mm warning out of line

This commit moves the WARN_ON_ONCE() check in uaccess_without_mm() into
a new out-of-line __cold helper, uaccess_warn_without_mm(), exported from
lib/usercopy.c.

> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 067f919e47321..bb8f5a111b3f4 100644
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

[Severity: Low]
Does this regress code size on CONFIG_BUG=3Dn kernels by emitting calls to
an empty uaccess_warn_without_mm()?

Previously WARN_ON_ONCE(!current->mm) expanded to a plain condition check
with no call when CONFIG_BUG=3Dn.  Now every inlined user copy emits a call
to uaccess_warn_without_mm(), and lib/usercopy.c still compiles and
exports a no-op function and ksymtab entry.

Gating the call with IS_ENABLED(CONFIG_BUG), like copy_overflow() in
include/linux/ucopysize.h, and wrapping the definition and export under
CONFIG_BUG would avoid this.

> diff --git a/lib/usercopy.c b/lib/usercopy.c
> index 9146c729c47ac..3d547ecb74df0 100644
> --- a/lib/usercopy.c
> +++ b/lib/usercopy.c
> @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const voi=
d *from, unsigned long n)
>  EXPORT_SYMBOL(_copy_to_user);
>  #endif
> =20
> +void __cold uaccess_warn_without_mm(void)
> +{
> +	WARN_ON_ONCE(1);
> +}
> +EXPORT_SYMBOL(uaccess_warn_without_mm);

[Severity: Low]
Can the compiler still re-inline uaccess_warn_without_mm() since it is
only marked __cold and lacks noinline?

__cold does not forbid inlining (and expands to nothing on GCC when
CONFIG_FUNCTION_ALIGNMENT > 0 without -fmin-function-alignment), and
EXPORT_SYMBOL() does not prevent direct-call inlining.

Under CONFIG_LTO_CLANG on arm64 or loongarch, where WARN_ON_ONCE(1) folds
to a single inline asm plus ret, or for same-TU callers in lib/usercopy.c,
re-inlining would duplicate __bug_table entries and defeat the size
savings.

Adding noinline to uaccess_warn_without_mm() would guarantee it stays out
of line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209163830.4760=
66-1-jthoughton@google.com?part=3D9

