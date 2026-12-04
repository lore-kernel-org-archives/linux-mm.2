Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05A13606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 21:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VN914g41
Received: by kanga.kvack.org (Postfix)
	id 060AD6B05B3; Fri,  4 Dec 2026 16:07:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2BE76B05B4; Fri,  4 Dec 2026 16:07:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF3666B05B5; Fri,  4 Dec 2026 16:07:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BDABC6B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:07:52 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3C88C80607
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:07:52 +0000 (UTC)
X-FDA: 85507537584.20.65CFE4B
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf28.hostedemail.com (Postfix) with ESMTP id 67519C000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:07:50 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VN914g41;
	spf=pass (imf28.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796418470;
	b=W5eo1HkYnrgRf60n99XqXRqwP9srHxTx4+I34+fn0dAzlsEp4bwmmrf6hZDj+7ZGKiqcyl
	h+H9JFMe0h6Uezp04I+EwUx/cdWroo4LY9WiNVsYehPYuhGbGs0vqOo6pio5XSe23fFZHH
	jLQ7cgosCFAWWQnfpmOI4AocXmCCaRo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796418470;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
	b=ON+sQ+7Yb2/5NER3ce7H5y92h3wryCQ0XpcPUxwq7+8abPrqRuqE4mSbcgcl3LbiOcrjJ0
	xcROGEjiTI9Mty8AxrqVVMva0qJ0sEuUeX5WLhk/ueEi1eZ6gIdvsINCR84qFZwAmyqIpW
	/9qVhPDwLIVPBfTy8Nb7BnC350FDw9g=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VN914g41;
	spf=pass (imf28.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a9f9473029so829351b3a.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 13:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418469; x=1797023269; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
        b=VN914g41PA8mDbe5WhpnqF71Vu8CEwlvbmyvcQZaZvV6DFGvbGoxWw68WdtyAJ15fb
         ykAxkwf/Yzi2mbWvOaorfRTSieSJnPNSkeFfGGNZjZMIEoseEh/QBuPwr7eizgCJcmmm
         L195YvDK+x1+B10LU1JPls2oj/XjI/ggfJQxBG42OOi2ZXPTgoNWJVcsDfrbQJVB+r5q
         IYtJnhFk1wPMkV83eBodLDgh6nfR8v5MbnaTMTJwOpPJ3/RRUWg6cF1D0Okd9l0wTpDC
         8foLQGDbhG1A9rSLHhEb/mQe0jxP82SRIG6PI0Ck5V3dNa4Ns9s9jsOmRZDhpic5xzBR
         ayDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418469; x=1797023269;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7W3rAHJEsS/5rAyB5OkFWxHPIVGDXzLcXtZD90gV8VQ=;
        b=WEr7ix7RmdxFz6HZFA67V361A/us5xZm60alC/lS6RPuZyVGfqckOa8s7OZb81kRb1
         ZOrsLO88ACUvCQfu4bSI+zCCsYel6Zaz986uZHNz0/3GG7vg/qgvCouy/J+i/IR4jWBF
         GCuoD8lDBjDnGzT+J6EQmzaDHvoEZgBV+5A/4wroW0oNuya3zslazKYDLFRn0Og2gTTO
         XT+J1BJnEl1xbYrkTO84TmRKiUozNCDvPtS3oHojIkOaM+kOye7XToHCShmCH0LDWNIy
         tYM5+j8ovFaECltd+C68CAMSa/QX4RvwBHmTsCLt2HwDmxvY49ym9aeT92AE7bP+DcNX
         9+VA==
X-Forwarded-Encrypted: i=1; AL+hErHrZ3tOKJnA9M58zvbFKxvut7R6thCZkL3pAAKLDGbVIjybx4UcgR7Kgtvt25vnKq31+W/WLGS7Gg==@kvack.org
X-Gm-Message-State: AB4q+uGW6GryYawVkcCcosv/zV0fqoUyqCJwJmSuQEWGmnnlV5SUHEX3
	5eqPHlSJQwZQkQUGDB/KdKxO/7sfZyFaWcyubJmKYCi6NcMwiF7ciC9a
X-Gm-Gg: AZFdTZcSONY2kOxiETiH58+fRQ4lpUWZSSOu2YpE0Xu4kIDvNnWKxT4bF6ec5CpUwz/
	PATb+JlXxMFBB8m4iF4axdLRVz8fszN3JfvRxTy3OxEPPdxckZNKMS+mWf5l+IEOoou+izkXSfu
	2KRtqjwax0kpThbtHY6E862CMXq+XAr1DqPeYhFWy1DVLof6wm81HpJPhlXvFpYcJ4HCbHgwzgV
	G2M7T9wDwRnyEpDVJ3vUtwykX8bG+N1LNsnzXTGR52lVsKbSL7R5UimISVTK6zmbZhWlTFxlsZB
	q+2HFyGGlifR2xwtcRnMDn6TW3IaG8BLCCcG1/L1T2nQbVRYNIi/9lg6KfIrtyLaq3j2y9M4Skm
	pp0TWZULKtrZKGAA9BrpWfzjtXdJLyfqcVzUvU5q9oGk6MSJzoVGqdhEnwRSpeL8frIiul79fiv
	e5hce2rhFYf+99O1hDjbY44+A3kxRqRpup4z0X/nwmeWbk4L7lNIWrdomhCfrAoQGrV7Ed4xpRC
	0OZPWKF12TPtxRCFNGoxaUwDQ5cqFVkT5ccVQac1IDp8rU9YAo5TROn7f42TAvEF3yXbd2s8+dY
	kDuX3lod9CEU59X0MNA8fqH6BrGSIBDEqpAZQrgCZnbgFJQO38k2v75RTIVIuqq60ezv78hiWTX
	JuZjF6ezKCGVNtEtuy5AeX6MxOWP3IZ3YwcQ=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1aec:3a43 with SMTP id 98e67ed59e1d1-3b5e06628e7mr2672453a91.25.1796418469228;
        Fri, 04 Dec 2026 13:07:49 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm2267834b3a.48.2026.12.04.13.07.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:07:48 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 21:07:48 +0000
Message-Id: <DNC977G2R8GY.14RSSH4WFQYS6@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <chris@chrisdown.name>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, <andrii@kernel.org>,
 <daniel@iogearbox.net>, <acme@kernel.org>, <yonghong.song@linux.dev>,
 <eddyz87@gmail.com>, <martin.lau@linux.dev>, <nathan@kernel.org>,
 <ndesaulniers@google.com>, <morbo@google.com>, <justinstitt@google.com>,
 <llvm@lists.linux.dev>
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, "Andrew Morton"
 <akpm@linux-foundation.org>
In-Reply-To: <c9a5f5ba-fa01-4dbb-a60c-f93abc5da909@linux.dev>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org> <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com> <71419c88-4411-4962-946e-d01968e44cfe@linux.dev> <DNAPMU4HJ0JT.2GRZYJ1G9KU29@gmail.com> <c9a5f5ba-fa01-4dbb-a60c-f93abc5da909@linux.dev>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 67519C000B
X-Rspam-User:
X-Stat-Signature: hi7qosmim68k6477zsewunpqnh71sppq
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796418470-794139
X-HE-Meta: U2FsdGVkX19ys+JMNt82c8GSlWeI8/Vao+m0KrLosmWjZ71/eG+o+FTfDJpRTi9yEJA8+a0eVbcik3bdxSG+OKlbMRSZDX3L1gQVfrQ0BYmJKIGA4+sPRHETMlLGempg/Y9XA8lX3QS+V1WYHEcW5ysv63HjLrITTSPpM12YSZZJF6FM+KD7tnTy+A/cRchJhXviFTWvEKZXEdDYIu9k08ynqpgVHH9glSO4ZobFrsq0OJv5mLlEqcJEkZD5n7fxzBJLdJoFiDLDvZ1q7VWizIiVzebkEfPND8zO8Ankh5tpD3ES6kQHMrJhsgPKfGEbd1IUKNPU7F9Y0AjQKEz8pVriTA5Pk17jfvIfem04k1zLTd+PgPREFke6+BTGCWr4phki4brQQ+hz4QHNLaxoyYEOx2s4jZ5tBhOaiP985uSIpahoav8vTFw7rMMrk1lV2bRT0gkkRPf+6kQBkzauyS1EVICYjLl+JXilo8a8wPCDXNkNco0ouHUJAXC+WjSsX+0bXu2wdZfTBSnlHxZ2E8CdzIzm66BWEHd+1EXgR5Ta0UIhASEoNPQCzuKdSAWw00LuRoeq2CJtTKTIGKscTvku6tBg2nv/rMmASnrUAUeO3QxcgRCCmW/PiLlkqY1gNKyN4QcwE6mlVmSRxc5LZPVGJPWWjw6ON68AaWUnQn/Cp0puDix6Tc+X1Lgv+Bs5ZdoiI0wPqWxYMsLvVwE4+KrGXGQQEqI4OCx5O7u5zR1Ajvrfxx8meFEBqnfcyIOCLtoZiOMyA67jx04FgupRlXAH5Fc5lOl10OwH5YEoooET+xvlS9aDI3fKto/tmK025tNupS0Jf4AfFy8JpSUseEiVTBMqfo+nUWbU8tWurlMP1qTo9aWXFsiTvWTbhrjtwVluCG5teIcOIHB4kMexbiHYK8dZx8REJunFTA9/FM1MgcxE3AIrM4FneFv13nhkY40Cl51AjfXod2FB5Ii
 wuwIxGRQ
 jWsjPdqPd3v4t8Muv/Jh8SWXsblQhmS4evYmmGonwsCmmZ1U6NyckvmJK6qD8ssTG4tXzSVysM4E5xT7Zp9mw7RxHmK6mUJv8ewBk/LT2HrOdQtXMIqNBR5QUOhIclS/GmETKJiYNgfhONdUIC4EQSaHyPXdtwUyp5lRIuRYt6QQRQYgPfrcvBIzWlVhOadzqRz6YZYeafH+t0oFn/7uleh/JpM5slIXw6Pv1jefGi2ZLSZuaRGIOA4E6qoOyNoO39teKdBSaF8ZG+J5k+ddREuZh8O6Y8m3hUGqMvRTcRepm3sbpIFt+NDbfiSfPSb0jmnLOWxLc00GyX1eoTpZ9Fwz0cIpJjRGoUGmgP062rQCf2P3pBd/XMDnFKbfXwYWjyhCDZm/MGkg9lE1icsG6e+17dWaZaK8sGQoVF6GVBW2cpZicGdSwB6n6SgIsorNoARQlRK6hdgb0jp/l5ed/OazC0DJ9492R8IckDaTesyENW5X06h8Ln6Na/UKxKghaMdb+L+udQCU3cuvalpgFHJvkIuniasaQU1U5lF/oXP+P6D/oJi8CVH49Ddxt2rb+Ga6g85zyDxd4xD06abB8qwg+7aXJgO6LT79OFybfqX6qaPobGsEZ1xvxAhf8Yu6VXh/VGpm7/b14+USpTS/RaXKKeBjuAp5dz3Sao/JFdh1ll592QnZX0XRm1evfDc74Vjj8P9eaQe5Slzg+FiOuGYevopvHY5kPDRMhxvNH6heLV67VKU1OZInnWO4W3zDc09tfFPU8Ku7pA98vQPe41UyiT4io2j0alEuC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:00 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
> The verifier would not use them anyway. It finds a per-cpu variable
> through the .data..percpu DATASEC, not through a tag, and it reads the
> percpu tag only on attach function arguments and struct members.
>
> They come from typecasts: the accessor macros cast to the type of &var
> in __verify_pcpu_ptr():
>
>      const void __percpu *__vpp_verify = (typeof((ptr) + 0))NULL;

I see.
Pls explain that bit in commit log.

> So it would have to wrap each per-cpu declaration of a struct or union
> type, about 650 of them, at which point we might as well do
> -Wno-attributes for the whole kernel.

fair. No pragmas then.

Pls respin as [PATCH bpf-next v3] and cc build folks.

pw-bot: cr

