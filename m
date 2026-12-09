Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA8AF606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gst66xnp
Received: by kanga.kvack.org (Postfix)
	id AEF926B05B0; Wed,  9 Dec 2026 11:54:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC6636B05B3; Wed,  9 Dec 2026 11:54:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A05C86B05B8; Wed,  9 Dec 2026 11:54:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7A5B46B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:54:32 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 18A2FC04AD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:54:32 +0000 (UTC)
X-FDA: 85525043184.01.E78BBDA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 534768000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:54:30 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gst66xnp;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796835270;
	b=67paZkrDtiCZvIRPhMO38ECognO1MfL8TczRBQGvYN36J6BIYcCopbvZV0Rg3G0v2RIH6w
	hEXb7PB4FfpEh3tSSIlXK2J3hrlnx1ImgjW6CxKVz3CdOiSpOKHy8j32QWvZA72faTn3f7
	spbpnPXwNyUjJuLpg+MOr5kbY9BGpCo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835270;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d3LTvYt6vWtRRuGSA60XLQOj1VcDzAxGlSPdDA3hRdQ=;
	b=2DjuW330LVI1qsaFzbUEW0TJ9wiue81PKeeo0c4/ZPv/tT7mq/2u06imLLZa6GHaBctnVm
	gQemnPx+VVQ0/pUuOSoYQ85WgML5WZxpkko1Klx8KxiDQFnkgi9GKTWB0R+z1p7ndpt3v0
	l28FG4Pb4/Pi+AVSlulfu7Ws38PzJqQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gst66xnp;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C50446260F;
	Wed,  9 Dec 2026 16:54:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE781F0092B;
	Wed,  9 Dec 2026 16:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835269;
	bh=d3LTvYt6vWtRRuGSA60XLQOj1VcDzAxGlSPdDA3hRdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gst66xnpICLpfvfLjurNXl7Pk5Wj29nQfXtEHkOd2/I/cNiw0skls0E0r1xW5R3HX
	 8BDQBiObsy2dRmeJozBdcTXBeReIV7NNleJRjSFvT5YCmtNVv7iq1ebVz0UkwXjGuT
	 g53WsLnMU2B8nbOy+0n0xwWpOIq4Lv2AQNtoYUPkR7bDXlV+5jHl1ktW9/nQgqu44Z
	 uBLtwQFcXHhyU+uApacKWST1oHf/cAlYIhaPvJd9v3wYjq0qx8dv9dUE6SBeJgkpUp
	 AsXofr0vpSjtO0ueKVja3WZiXBx8cA7yHhqSXqGMKRK3ITsUXw7WGWYO02lzqnUzuS
	 5+zaWODCEalcA==
Message-ID: <sashiko-outbox-259200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses
 without an mm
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
In-Reply-To: <20261209163830.476066-9-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-9-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:54:27 +0000
X-Stat-Signature: 8shs5c76z853bjfk4t7tywmoaab4crcs
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 534768000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796835270-307562
X-HE-Meta: U2FsdGVkX19s/EC4mywm2ChmiP9hUZYNKIfSjUkWz6AHh0Glwm6Au/2bQ0X/ulxSaXeZwJXKymFs7LACKvQcsOghSOdyoTNVj1H7yAP7MrGgHFxX7oZFkhjWz7PlaSo+JFE4PotqZSGJnehbMnFIjvA36phU4mHl+2OSe2LhKkUr3/WPOfEeFJX0CBrgWrtAeFJIc30Tn/FyB+kVav0Dva3/cNAjZbHSHEuA5Fsudng5u5OPMVhDWY6Wa3auiRQa+MnLEHr5p35g/aoJ1273fYqJ+Jctlgfz4lfFYgpx9Ts4wL8aMDqmH2y5Wj/O0w3zbOSoF1BRnzsEP3d/G68xf4iKbJGzoNuBt8d7OCxiGg/8ybt6tYrugp0s1HTuKBSMVF3Ywuqf8oNEQYCLG2upgfdwn6GXnhZGsYC9MfpF8ATTtIhTjMeK3d/aWzpJds63q+pHKSh5rj2AyWdOdZ6UDQvhVMIcj7QPJ4BzX+blk6oSCYCD2ydkBcLnsKzUrpmWT3B85/s7l6shYTpNT1AUqRWi32WCY2CxFbPcZ47AQCJPXgsocJcTIwPUFb8Vhd4PEQ16TujtLP17N5PDr95g0q1MMulaTc3e6dl1T7Kt5sCYV5dgqxqPsxj6xwjqDvqPSsnDdLIWayLyC72R9srJmVPLiPKDE9lUXwqvpMCLcHmaD+E7mFV62TWKx49B/OD9ZyLlojsZxVT8MoQK+bfSc4Yjrsy0CFBW5FaxchDG+ednwCuBLYDjDlPrdTf7B46OsP/mch1Ixy3sS5N3oJAaqiSMu4FuF60doGrBOjhYceG9OkkmxZ2mKbK4iG/RpWYsFfxM9EX3wWTkAfILvBN+VWUI6yQcnffubW+Hec5tkkUHZu1Tf6JNqEYzfvDTYqe4VJGsXmJgmKnsTRIdl9L50RfpgUvdY9DMYlK6BOLj3fxgIAWulXRm+NBLHaN+0ef1FbPuHFKKMbvv62sydYR
 Hf3W8vDw
 I9UCNqdFHpBIOztZrMH4mL/GLQMvJB0BI4sfn2QwMa0qqMq+z8l/8GoGtc2/XiHPgVznEBYjst1zGNUiKLPQmy2vLcdNcCkG/ovKa1dslV1mEez1QrOFKqtcWhX1kFoGhZw4odymq4Ea+P9NDzksxIRO1SD3HNG+kOWpd9YdeQwKCEnpYPsTmj89Wbl1aCIu1BgzoFv2AYSM3Cc1TuA7V4kLnho2epFv3iQWyJI8TUl/Ss1u414xt5RXyFVrsO1M3nY/j2ric1yRHI5g45sv1uf7D/dHHVYpqaceExxqvuqGmKY58YAYQOxYfULv62XBXaolWu841kCfHk5WO0NtoRSARWXcEP2Xt6CqyeVGp1Njw9D8AC+EJ8/MGLHctUkACqeq6k9P8ZTDxGWXWWAjE3k5wawLCyySKt4VWqqEcmNWU23A4aIR47MQrcCy6YIetZcc6QjkQptAIok75UbBc8VrWyMdLswE+JOOmattgCoWNYFYraH4pkSx7up+3M+Kx5ZCHdc0ChCzXIVp5mhcQBQLsAWs5DiuvQr0cy1gAi4NiePSvqpnhBXvjREuiKXzW7YReSZfrf96sh9SPKhhpzoJeZspjm2Jtutj1TRiyKiNePIKoTiLGYRBPlhvQ7l9fRmlB0idXANBJo6EFBqhumJehcc2JvDaYN6npG3qHRXFe7oclbcRropoG5HdfPPIlTOgHcFK0phVOb9PLd+KOorBCMKM7GrF5HrlF3YoTsiwFFGDMpWIp7dARwe+2snQ0xuo9ipZepUbgv+w0pTK5L/CA5A3JLaM84kDomCICcsmL4L48zV9JWq5lVVeF4KQo8LNoCWqVN0S5l+JWWW88z5yVEM0zEHXXSg2MQMaghMJlmuNSkCai6BYIAm6BE72c0HkL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] uaccess: missing uaccess_without_mm() in iov_iter csum user copy
  helpers
--

commit 8fcfcc51ba3a57d7c9ce7ad32ca5fdb886abcd66
Author: James Houghton <jthoughton@google.com>

uaccess: Refuse and warn on more user accesses without an mm

This commit adds uaccess_without_mm() checks to strnlen_user(),
check_zeroed_user(), and four iov_iter user copy helpers in lib/iov_iter.c
so they warn and fail when current->mm is NULL.

> diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> index 61055cce3f421..1738abf9a6131 100644
> --- a/lib/iov_iter.c
> +++ b/lib/iov_iter.c
> @@ -204,6 +204,8 @@ static __always_inline
>  size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
>  			    size_t len, void *from, void *priv2)
>  {
> +	if (uaccess_without_mm())
> +		return len;
>  	if (access_ok(iter_to, len)) {
>  		from +=3D progress;
>  		instrument_copy_to_user(iter_to, from, len);
> @@ -277,6 +279,8 @@ static __always_inline
>  size_t copy_from_user_iter_nocache(void __user *iter_from, size_t progre=
ss,
>  				   size_t len, void *to, void *priv2)
>  {
> +	if (uaccess_without_mm())
> +		return len;
>  	return copy_from_user_inatomic_nontemporal(to + progress, iter_from, le=
n);
>  }
> =20
> @@ -296,6 +300,8 @@ static __always_inline
>  size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t pro=
gress,
>  				      size_t len, void *to, void *priv2)
>  {
> +	if (uaccess_without_mm())
> +		return len;
>  	return copy_from_user_flushcache(to + progress, iter_from, len);
>  }
> =20
> @@ -451,6 +457,8 @@ static __always_inline
>  size_t zero_to_user_iter(void __user *iter_to, size_t progress,
>  			 size_t len, void *priv, void *priv2)
>  {
> +	if (uaccess_without_mm())
> +		return len;
>  	return clear_user(iter_to, len);
>  }
> =20

[Severity: Low]
Should copy_to_user_iter_csum() in net/core/datagram.c and
copy_from_user_iter_csum() in net/core/skbuff.c also check
uaccess_without_mm()?

Those two callbacks are the remaining iov_iter user step functions that call
arch-specific helpers (csum_and_copy_{to,from}_user()).  On architectures
such as x86, those helpers call user_access_begin() directly, bypassing
copy_{to,from}_user() and uaccess_without_mm().

As a result, passing a user-backed iov_iter to csum_and_copy_to_iter() or
csum_and_copy_from_iter_full() with a NULL current->mm will neither warn nor
refuse the access on those architectures, unlike architectures using the
generic fallback in include/net/checksum.h.

Adding an early if (uaccess_without_mm()) return len; to both helpers would
make the coverage consistent across architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209163830.4760=
66-1-jthoughton@google.com?part=3D8

