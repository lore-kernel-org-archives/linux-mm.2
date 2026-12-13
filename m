Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01BCD606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 09:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PgN957FV
Received: by kanga.kvack.org (Postfix)
	id 25FDD6B05BA; Sun, 13 Dec 2026 04:47:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 210646B05BB; Sun, 13 Dec 2026 04:47:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1265B6B05BC; Sun, 13 Dec 2026 04:47:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DF8656B05BA
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:47:24 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 651861C47BB
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:47:24 +0000 (UTC)
X-FDA: 85538482008.27.30BFD68
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7BBB9140006
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:47:22 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PgN957FV;
	spf=pass (imf23.hostedemail.com: domain of aliceryhl@google.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=aliceryhl@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797155242;
	b=X2e7ra2qAhjGbrrqh6tJ6v+OIi8fXcBFidgn2gJtnLPZIlTr7svTlL55xF4Mcu077V5pez
	pYrlmh/cYtT8v5AarXO6JNuX9JI5nD3O0Gns+CdnxNxE1FKEIRmA3sE2shHscpT+Qqmh9B
	xnRVImk0ZoKgSE7QQhV8yAH1LHfEyg0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797155242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
	b=4MckcQ59j0M6yVFJK25jR7NN/+WdJUH+VhpfZKkVCa29btl0sZ3jUl/TLyr+V0bHYOvigH
	zWzw6iw9wVHbhNnDlKjp843wdvpE/mzUKnRTLCGE4PFWLZjHZORheIkL7i3uYaiYkhxiAE
	HspcjmTsU29TCWg8Kj87V+F4GflC/GA=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PgN957FV;
	spf=pass (imf23.hostedemail.com: domain of aliceryhl@google.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=aliceryhl@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so10001955e9.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:47:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797155241; cv=none;
        d=google.com; s=arc-20260327;
        b=j1GDmNxU7e3KoE1VI56dVBm92ecVfwhJ9xbOJZUuvjCYg6smVcmkZT6hQsVZ8nuezI
         li55k9Tp6tjMy1Freq9cwINlNiZKxstvYHyplq1cA7LBjCc/RnOlzvnLddkJIe06jaTW
         NSzrB/a1adLyhMpQqqTHk7bHIjtn/2T3DIGJtSxG8v8bL8BVoeILTeqO8KXf1brVWGwZ
         2FuyHjPx+3Z4ZBPyNYE5nAUQI1LbgukqBL+Strg5a17XqEdqKRXqjizw7yNKcnePBwno
         /7GqpzDQ9WweIHM4G/W3FMqBhZ6q9x8lqDzIKyC2z7XwYKwpZbQIDLJTNg0LEdQGOQ5U
         QSkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
        fh=H9zfQaO0JVDJ6BJPML+x5ujQ0rrNEaycF3G1FmvauF8=;
        b=cjhHSpTD56e35zxQobGEo7k2a2zHaAGqTGmkSYPCMeduGIRv0jWYg5HhX7KTsTTo7G
         K/ePPF/Zc+KWwGHyxQeGKbex5YhkwUuLSpW8ZWChiFP6Ye0CW5VxCjCSbPUskB0+9OQJ
         H1v4KhwHweaO4z9OTg7BqaU6ABedfKBAl/uIyGArARDaukY/qBcOELf4ftlL518Oh72G
         dinPhr1Bq7HlxFbTpYdXIfblWbSvEH8+q4sVL03oaEZk39E+kMav44cBL1WaHDl3amQH
         LuTtGQPdzoVrAQR22yybOPasUr9nqArlAhu81X2Bvwyg6JkUhae4oLV14OBfpX2vElaq
         IZlw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797155241; x=1797760041; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
        b=PgN957FVzEFl3paty4DvpD+aHKebRwxadz0AwpshXV5zEbBGeLXLTuBw87aWy4XnKF
         8HTFZI2kqrWCNR7/5BwUMZciq6inmNqpN1a4DTo5DehM0ODuUeAY86uoSHPIUkpAQT9l
         wUMHP4Yi/IQUxTrVxmL5Ph+VoPGnQ4WxGCqDAloy9syKJhP9SWb9kta9hiwLN9QUMEdR
         ljKqJuptB2Gp/tie4Q7bYQEMGlAw7sGz0gJvIALguY+pXDQdXOscc5tf95cGKjXZMrwa
         4OZERME7iZpo263pUiV315Fy5pkkWfZsruEWZQbohj1iTGSbnBLaAViqNzqIMxJ9dwiR
         KCdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155241; x=1797760041;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
        b=p1+4PnJSHctBwVTvJMwDnm3UY78g5mCCXFXeFNfaBhjBGK7nCSuuFz9+6shQ726w+o
         hwiBEQDbG52MSiXBSj2ZrRQey9akPPvtrUO/BV/vQ19CUUL3AFfA9iLBGtGbbGVpQ+/g
         273MWw340oohCVsur3mZG06iOkaGfzhsdYdKd819fu4h6z0LmnTIH+lxioxgbiaPjBsp
         z3y/pgOrXAbQlIiadR43hucG4omTaCcmfVgJcdDU5EmLweslowitc0/kZMA4ZFMaL0FZ
         eFhhfB68GvO6yf5TKYaPs4h3dPHYt6fUe8Rugf3dUrdOWYvM9fQ67wE2tatznUFTwRsK
         aGfQ==
X-Forwarded-Encrypted: i=1; AL+hErHszMYUGfeXWMBQMBDRReY8RfM6QqzA3QICbAoKIGgKjFN+yh1ntKDMS1vJZXvxmxzJVXTRKDXsZg==@kvack.org
X-Gm-Message-State: AB4q+uHL+pUXbyNJUlyX5V6MsT2SvRR+vD4z4pu9EvQYlBwVeQ5qLtFD
	3UUcit62DIl/5dIvaXHvzRqc/DBYnpHRyO8EVF9AH0fvBpaMZoFANJo1P+l9qjekT9NN+EiDWbM
	AfdQrj1pNzdZyw2UuybZsuNtmctIH7x8gDFBgPxQr
X-Gm-Gg: AZFdTZfXUGkxgemzTU6bG7kvxq82rsNAUdq+zcLD7B+saoLQSQpExfUkqkPMwscWdEP
	FcZFwdjZBAWkLH6s8RTv7D/PxYfabhRsJVa3gfcZobdwi3UAvxk+xBZzMo1gcnNW6VM6rPL6ynp
	tr+cmEu1MtIIxSK1W0apmBuFDlsDLb0U1p91nZkcuJtFjRc7gbcZ89YI+Whe/A5fB3eCYyX+vQ5
	OTQcMrrBlYcdSgaHIUVeFcpDIRoKNxzb2MBiVcEArscrUJSAmjBFTCgOk4DE3l8Pwlg1P/8pnCi
	k8IZy73b0c5cq8kt/Hjie7Pscjg0B2vUTRgdj2V+PjmZZFJn8Qsigvr4qMQbT3shv9Wm4WrinuJ
	hRWMFaCuqRfi1zPpFd2D7IPeBARFn9Eel/7saTntvR1Sh3Ih+wffQZ97ECbpwAD7cTo9stKac4S
	8klvRer/3SHl+IAtr6GNV7JbHUfobxDY3mYw==
X-Received: by 2002:adf:e19a:0:b0:4a6:d298:832e with SMTP id
 ffacd0b85a97d-4e4e5e271demr6609836f8f.45.1797155240490; Sun, 13 Dec 2026
 01:47:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261016-binder-memcg-v1-0-d659b8ae088b@google.com> <2026121206-helmet-uncrushed-fb78@gregkh>
In-Reply-To: <2026121206-helmet-uncrushed-fb78@gregkh>
From: Alice Ryhl <aliceryhl@google.com>
Date: Sun, 13 Dec 2026 10:47:07 +0100
X-Gm-Features: Aa3M54oiUMAIw0RPwbXZVWYqempElWD-1u9ePZDt2iBhJNZph_XDN6icIj37Z1w
Message-ID: <CAH5fLgiMVGJriauvK_M+4eG4MSCcgETx6iAutabhECxt2mvqMw@mail.gmail.com>
Subject: Re: [PATCH 0/2] rust_binder: charge allocated pages to memcg
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Carlos Llamas <cmllamas@google.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "T.J. Mercier" <tjmercier@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-mm@kvack.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: qkm4bmzwmxdbqdkhkebxm7i3icucdef9
X-Rspam-User:
X-Rspamd-Queue-Id: 7BBB9140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797155242-853357
X-HE-Meta: U2FsdGVkX1+bspWcpLQrMZbtnTQ6nNZyGpwXAIBobiCqt4KaRpYY0T8fSW29qP8qTxG+b9NURYpLf+pVzW/D27NI+R25+maNZovOWvyuzf6XuZWjzcG/aqSROPv5BN5bVzDXYOM9nDEewblyp6iM5cxy6xkCNn4L8Er2qySFzbyY73Zr4n4PJji9OwQzjHq3u6BBlAKIZZpd6R5SX6dC1bCR/CqS9OkBl7mO08a7gZWBxLfolknIYToGOaM0KuJUJpTNgc9A+nZWWHiphe3a/NntwOR9Y8ptJbA8L/fQ7lCX++ma8U8cCrIy0OAxP6MiMMbhVxhXxNlfm/sH5WHKH+HyO51TNCrl7O2YTxymL0wj0gfuxX+MmKEp0AN2OmcLeZ420PEkdN8IkMsehOia4DCtBVwsF0hdz14nJ1TDUx8AEtQzMSwFIb/bdTgKR8F7qyfgFIZ480OuAERCE/wNVQj6iKbsMtMchqp25zh96O3A9zJQoVA0eBuGCD+JT7ooAPL9M2utjyJxAvCRyMGt3Jo4hv3VKEyV9GxbALLahB3IfKmyc/ueSM9zJWirDWQosOJJGPdP50hGIOJWa5L5yXWL+5FDp6xiIkekdnYkutgX/YafKcjNHxz5MS26WgUIOc44ImpDvXstWJbgxlZAac1aUbZE9GQsLxKxM47DRgsnGLAg+aSLggiRcvXKu6M7u5Uf37sbj5dx220ONiRzvBS/M6skS5ffB8CWDd/ZFR3Rr7xClTqs62OXdpv56NgE6TavcyRc0eogsmpKyd+p0Mv8euXgwchdqkK/Up0+PGMXTbvm8mdCce0zGkC3CSpbtckG8TkEdV2LhgvIQoN+vaXjDI1xNryCowkt4PJ7APYv1MLlPz+oCGM8ggYmFWXqMSbkdYcK/KZIJFZ03nSVjnopqLYvfEG047VVysX4Nida05NQ9plTVULrHTkkxbYuGeW3pHlDS+KadsNkABf
 3FPiCCnv
 dm2QQ90lzHLawcW4P/Gkim7+EEeeUH9SsDbIY6/i2KhvUjUDXoMeYlJ/i3zxzcPxDLhzHOlKyO9Dt3JkImW4OJ4jDQdmsAP/uxQzMgdkTiaCmwfiHN2XAy+q76owXjhjc3g0aETW8Ke5bGyWVaxJztCXHvjey0wGmcsYoxDUATF1ozyTAoONDRqwGojYigf8k78OxsjPZdEFfW87hBiuw7B9SqTLD0cY8i4iwE1OyTNTShbRnPU/weVw2CxhnJxVe1if+TVRWFDwT7qV/ACY/AORCV9ltZWH3KgSw+cmHQTnjwDkp8LEKRtr251A/+zqfnJkIZlb50n/CqXm2VEg9D0tGEYxBNFaCio+pdhYTQUH+nDfnaluwAJe8WgrZxSXvCYlB/gjPVgYJr3IFIp/b0eeCwybAlaJyHdd+OCGgoX2+SpPU4EHwNaaUt6Wku/UcSUg6mjNWlrg8d4Nl8z358i1ug70S06HpxWQF9lodf83gRReCeA1L/jRKuVzEQcdYuxJlurlTd9p7QraYa4571KUqutBMlrdpQuJ0X/jOH8kAbqajK27nDzNE0vviaAP2jn8ypwMQ23G0nb4Ke2bnsmFohA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 8:06=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Fri, Oct 16, 2026 at 01:30:15PM +0000, Alice Ryhl wrote:
> > Pages allocated by the Rust Binder driver and mapped into a process's
> > VMA are currently not accounted to any memory cgroup. Add
> > `Page::alloc_page_memcg()` (using `put_page()` on drop so folios are
> > uncharged when freed), and use it to charge newly allocated binder page=
s
> > to the target process's `mm_struct`.
> >
> > Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> > ---
> > Alice Ryhl (2):
> >       rust: page: add Page::alloc_page_memcg()
> >       rust_binder: charge allocated pages to memcg
>
> What's the status of this, can I take it through the char-misc tree, or
> does it go through some other way?

Hmm, looks like the dependency is now queued in mm-unstable.

I will send a new version of this patch, so you can drop this one for now.

Alice

