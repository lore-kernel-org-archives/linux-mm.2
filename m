Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FDCA606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BEBCE1V9
Received: by kanga.kvack.org (Postfix)
	id 44B596B05B4; Mon, 30 Nov 2026 09:15:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FBC36B05B5; Mon, 30 Nov 2026 09:15:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 338816B05BA; Mon, 30 Nov 2026 09:15:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 111C56B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:15:56 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A195A120AB8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:15:55 +0000 (UTC)
X-FDA: 85491984270.26.4647EA2
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	by imf17.hostedemail.com (Postfix) with ESMTP id 5F88440026
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:15:53 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BEBCE1V9;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 3EIUNawkKCK8PaXRTgnWaVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--aliceryhl.bounces.google.com designates 209.85.221.71 as permitted sender) smtp.mailfrom=3EIUNawkKCK8PaXRTgnWaVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--aliceryhl.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796048153;
	b=sfHlhBamCorzLmGls4wb3R++cAW2nQkzd0mIGhFbaN7eXS84hCmLKSwPLep9rhebCiB57c
	anLjbZT+9yFiEIeE6h+Yc6Mgtjhab5xkmeC7z7IfIQAO7g0t/9snG77u4Hc0UFqCSe1tos
	o47VTpY214dTcS9yuEtUswfW1q03f6c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796048153;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PLl39tTVrDhqCuqMDLNKnTy4tBWMpO0WFmtdSNxv6Es=;
	b=mqH+NkDv28XRjs0CqgvkXuRuvyZsMQbSsH1z79F25w/IDSXA24jp+ZonehyO1aAj4Eepi8
	jlcRKW+JCGBKD2+vsuOzxuBpEzY2Dw8zigyfJRSluhX0x4eqoCr4O+oNOPXHorhqYNG9Tm
	EKl0c5Sv9LsD7F4GPbIFisN6DBDb2Dg=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BEBCE1V9;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 3EIUNawkKCK8PaXRTgnWaVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--aliceryhl.bounces.google.com designates 209.85.221.71 as permitted sender) smtp.mailfrom=3EIUNawkKCK8PaXRTgnWaVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--aliceryhl.bounces.google.com
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so6205397f8f.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796048152; x=1796652952; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PLl39tTVrDhqCuqMDLNKnTy4tBWMpO0WFmtdSNxv6Es=;
        b=BEBCE1V9rUP3/Ux2o5rpMX32Kq6WpBUWdosvuXDlGrMf4kwY1dZfmC47Sjj+zcwcCI
         r9jjMMdONuGPEEtsTxc2ek9WdcWan+pzLOsUzOiV6zlxnLNjw9wwLaqbIH9oScJiaHNy
         TXZsDc8lY5gRMj46p94RBAFnpRaFsBJdXhJ3omWzVOqYjBqU3qyINs2Q31hHw0A/xY7g
         XeLVIIRY4gX5qsCHKkTNLpy8AxHWzggqNcq1UHlyWQMNMdyUAQIZfi4fxQ74UuQWkH4O
         +nzjsVkTh7pLnIL3w6kr79OmBiqGajERs0cnkOkWk5nL0cPaqHC7gms5vtefKP2hp4yn
         qGwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048152; x=1796652952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PLl39tTVrDhqCuqMDLNKnTy4tBWMpO0WFmtdSNxv6Es=;
        b=Bkkgl/3ju3SV0tPr/DIberVmY/otjvBYdquG9mFRpYgi1WcQB5/mJK/ptUZnWhjn96
         BoSJHOjPb+GpPsoqMebIhDqV+muLYe85GE/WGwjVjia8p6Vyqd1lXQFyEd+xkCickDKD
         +DcTRdsCjZJ6zLlIDaFp5ywotJ1ubDfjq5uawu6V0wPWGjkB1BiLevIuzUgVJkubNDYU
         C70z06QbXFgfTJVw/lwXfNEepvZihOtzM1YB4BWTAOqfL/XlfcPZnG0JhZEuDf2Q0zBD
         HjqGnr0Py2LnZPodChSNdJsxCWLxXWF3z3G/h4JP9VhzLjS9MrD2YPcukNUz4A+coja2
         XW1w==
X-Forwarded-Encrypted: i=1; AL+hErERkSVgcpv4r//9pozzeWHaCP32UqILOaauge4hBCq+PerP+7z/ie3WTpxyPU+ZH+ZopU2PWkVEkg==@kvack.org
X-Gm-Message-State: APuU4Z9cOQmfI5zWimRVPLTA8RIObcx08gnk3yy6bgCvP5NgipKwCGNm
	hu24mlaOIvHe3tZ1hN5HDP3V3Tv31IRcSA3jd9x1BwTORugtJdXo7OCohBOCYlfzoZ/MoyhZT+u
	eHp6m5yMfDdB8u+824A==
X-Received: from wrbdq7.prod.google.com ([2002:a05:6000:cc7:b0:4b8:b996:1728])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5f42:0:b0:4a3:8b21:51c1 with SMTP id ffacd0b85a97d-4abb9de7e00mr72214761f8f.53.1796048144628;
 Mon, 30 Nov 2026 06:15:44 -0800 (PST)
Date: Mon, 30 Nov 2026 14:15:43 +0000
In-Reply-To: <20261126145257.192636-1-mbkchelofficialdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261126145257.192636-1-mbkchelofficialdev@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130141543.3699023-1-aliceryhl@google.com>
Subject: Re: [PATCH v3] rust: mm: warn once on invalid VMA range
From: Alice Ryhl <aliceryhl@google.com>
To: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, 
	"=?UTF-8?q?Nicol=C3=A1s=20Antinori?=" <nico.antinori.7@gmail.com>, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: ub7pcc5j1uentuj7jh6ximi69x56x3j7
X-Rspamd-Queue-Id: 5F88440026
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796048153-497555
X-HE-Meta: U2FsdGVkX1+5aFM1/YnRyQ60IGFpp+2WRKdmTgGckkPlXGFQ6pcaQjRfrxBbtfSRUCtyW/1e0mK9KpJZmHVRHwmbWR7VvLn0IR8XgSYbC3CENoZpX0Qwo1F0Ma7JmpcAeuV9pRWgxMOoMr8Cm89aiJNi7SH2CpJA+8lAglzVuZ16AmewgERf1nQ3xAsbBpDnmpWq2IkjsfyZ+rEQlgqj//uUCV8DEMJm5CQvaq213cgIE3H5CblpCzvQTCCsjDVcL4EBJEbcqqiBTI3frWIzTZdTHCn4S76qUxdjHlsHijOt2RrrbXgn2QwvPYxE/0XPIYVso/vVciR7B1FMv9V6Q/UK6EaxRyi1STjTxGdO+CCmyeCcp48OybE+E/vc4qrCQl9H97S75Rfw+71H9aB+KXDZc8IARkn4Ihg8Tl2s7bc8BLcIkKzgw/id/i+IPrUzQUy7EWgGGimUV3B7iod8rmX8lviBnS3OCG5iuFAISlA1SAjD4Iik7cgow1G6mU72ROGv8ybe7wiQ8Qy2gF1/kce3baYf+AqmEhzm2LZXdn4tfqwqbBkEJodloQc6S6HcBt0WhT/EJoK+j/aUKpWH9oGGi4xnyJIo2yqM/8Na/7aDyA4HogJfaFcMTti6jVrNQYlmGamoFTPga8GKEOVdyeNxx5xjRcpEZX1YJCRot7Sl6EXZ59hjXik87WK0lYXsZjxbyGjwDGvFKYmSn9GQs9Lknr/Yh+W8HmgzGDTNJQK0RuNhpCqsUoTmUX/ofjiCbHpAdt9LzcMAU3lDoHn4ui50GNIA9q3fx0TBKP1DiXnBUrth/bPP/Jb6VjFYcz5EPN1N/sdlZdSZEvfJlZXiC0JyeIp78LEP6A+TaCiUegOusAdT50l+QmXDiRo0+dblXdOw4+ll/7j4iM6JJJo6nyCWIHzUwaya+UfKT3jrqPTYBGXMF8bkR17op1GhFUAVY3huEZvEh09tW2MWfvd
 2Xfahs85
 H1kSPijmtgwfRyXNP0QBfuiHf7tsWtP25E+WHLfC+0ChvAtXog2NESsaMqsjj/merxPuZSfZlxNYhNFV9S3qwDbMyUfNDo1MJb10FAj/2tHRoiKcnl8GacLj3VNnTO0m5xcS0K2z13jo+UMF5oTos47mJr2kwPkft2QYLc2vbhImp/MWrNbajtFi8qlY3Z1SEIF8QtZfCVgOMh225VG6WOQhuHWfqkrvnHHRH8NcuKApZ4jIe631CdLKL0uuF17xgkxfzluUcO2H772w7/OJwwjO2DNsoh/d5a+lofcHRnxiblXUVYD4ndbvHK9Mp0Ak2k230YVMr0Phu+2P/USnEteytaRydsMC3k3J9fT0CNlESO7FXYbpwtl135pNbpGjwT/6MfxjqBcSUHIYIy+2AWuJWxSaGwsEgyRFkUZ0xW04C9CAz0B8ORRYjnWPKaP6ZtfJH5YTjIx1iktNBY1ThPGmr9/OduP0QaY7QYoIBgfVN8PLYKGIApiWINqwlpYMjyvFR6MommH0EbpJClnRojEVcI7X2zWzhIc0o2SEJUPssxwAiI2WsFBERf/+VfPjnUyO27RBH4swLDNvw7okx3z5i6NMtsnA4hv54Kv1/jMUpCM1go9lCCkpaN4DmjUVed+zY4Wg9ze4nfUOGFTYogxzsZJUwfKWVRVfhk7kYTP0jvynFjB9IaJnmj8cQnSqVccOlCxCm4FLCtRqbu6HxIJKlYAiPIYFbm79Y/qDTghNk0wYBj76srIX35QJGpVvRcMmI9vCVY2i9ZIfqZmOj65c1C+EIQF3S4GVLBP3hUDvBUG1o/TzbkZy1zGPrHdkxKn0N/C7FtvJDULpTNm9W2em93BIl9KDDQjXCUt8miIKlfHgzhNC1db0736o7qH5AAGzt52NSvLw5l5e9u/y+6KA32qsaNBxLIAwsb8C8Wn+CuSXaBy5VEXpijm4WByQBLcp3mas0/oFLUvJBmt3K532Pln8e
 KX4+xtIS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 04:52:57PM +0200, Ivan Tverdokhleb wrote:
> Use `debug_assert!()` and `pr_warn_once!()` in
> `Vma::zap_vma_range()` to report invalid ranges.
>
> Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

(Minor nit: the struct is `VmaRef`, not `Vma`.)

> --- a/rust/kernel/mm/virt.rs
> +++ b/rust/kernel/mm/virt.rs
> @@ -115,8 +115,10 @@ pub fn end(&self) -> usize {
>      #[inline]
>      pub fn zap_vma_range(&self, address: usize, size: usize) {
>          let (end, did_overflow) = address.overflowing_add(size);
> +        debug_assert!(!did_overflow && address >= self.start() && self.end() >= end);
>          if did_overflow || address < self.start() || self.end() < end {
> -            // TODO: call WARN_ONCE once Rust version of it is added
> +            #[cfg(CONFIG_DEBUG_VM)]
> +            crate::pr_warn_once!("Attempt to zap invalid VMA range\n");
>              return;
>          }

I agree with Gary's reply on v1 [1] that we actually want `warn_on_once!()`
here rather than `debug_assert!()` + `pr_warn_once!()`.

The TODO in `zap_vma_range()` specifically exists because we want a real
`WARN_ON_ONCE` here. Fujita mentioned on v1 that he already has a
`warn_on_once!()` patch that works across all architectures (including UML,
ARM, and LoongArch), so I'd prefer to wait for `warn_on_once!()` and use
that directly instead of this change.

[1] https://lore.kernel.org/r/DN59EXEWINPV.3UUBOIK6EROAC@garyguo.net

Alice

