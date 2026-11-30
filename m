Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC43D606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pI3FTqEd
Received: by kanga.kvack.org (Postfix)
	id CB3C16B05B3; Mon, 30 Nov 2026 12:13:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C8BFF6B05B4; Mon, 30 Nov 2026 12:13:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA1EC6B05B5; Mon, 30 Nov 2026 12:13:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 87AFD6B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:13:16 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D220C8071F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:13:15 +0000 (UTC)
X-FDA: 85492431150.26.5F3B936
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	by imf31.hostedemail.com (Postfix) with ESMTP id E0DFF20004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:13:13 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pI3FTqEd;
	spf=pass (imf31.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796058794;
	b=q6nZDOyV7vecKzpSvo1Nkt1QwUUJ2ikshXqL77kmw4koTC/r3aIVCnvFK/o3OrGKxkoo5j
	/izx6sx3bimkOIYRntUJR1q3ktGfjgkjtp7sTFdxYEYP2xd9ZQBKat70GqRd+ifuTaXwr5
	1HWvPcLVoqJ1ZUejdtO7Yu/cdoyB5JM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796058794;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mME83NJ7KyEApLsBcIyF62UqTMBKt5dOx8Vuzhyhr34=;
	b=ZVtldNCSsrwHMIUcVi9D3y7CDF9RlK8mYPWc/Euj/710/YkVpZXjQJ0VLTqNT+6CKSlJ/x
	0Qox3eGBwOYLD0oUjEUi3xFpWHpDqlIk8CnvFg2TwdQ7GUp4Q6Jt+dgjjK8UQtF+J6bPRf
	cGiWdl9LQmlA7NoNkDdAg65MbFwmdIA=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pI3FTqEd;
	spf=pass (imf31.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c1479a959aso8464828e87.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:13:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058792; cv=none;
        d=google.com; s=arc-20260327;
        b=qPSDECqwtNg0nK7pTPAaLgz77Bcw9eWEbqKujDCg3K2Er5QU3ep8MhoP3xrKFAR4cJ
         /3zz27pSXyKHn6aK0p9Mg07zeWzD8olQFEOIWHqhdur4X3k2OHSh0nca1J83Zw+0VHek
         ggYF4pX4al0L2BDZH2p66es83NtNjUAgQUNnibGIJ7JhDhOOpJFX1HSwgEf1jfxGwJBJ
         E4TWfcm6mlGYum1qUCj9NM5dr1OcGew6EV4fjyh2wvpzUokjxaJmHcByygOzkYJ4jhQS
         iuePKXy/qE6TTRVG2+4ec/6nZiwgj+UX6mRKA/W9khNM441sVBul6W2xAhfdHN7tbxWZ
         8OLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=mME83NJ7KyEApLsBcIyF62UqTMBKt5dOx8Vuzhyhr34=;
        fh=adSjtYtWxhfNYYj954YcLtOM0pQoP0FoAAI4P6zFYtU=;
        b=TcK7MrzVMKCyrF1877yCQQz70iUp9sP3TBC8spWOy22RDCEhDXz9cIzKxVHBDyrDnr
         K5Yd4R8kDBdPIXLjnte/zfeIUOKLM37ZfVk5/ZKp1J192uJIqlftZUP0z8qs+a5+xVaa
         XmnBuR/KoK++V8u1tnRX58rGBG68ZrYJc+xo1ybOMFcEzHZ1H/T9V8973B/mXv7E+w6a
         m0VH8Ub8oHA9mwjnOO/ZtajNjNEECGTlLseAtioS4ZUK3BIQnQ3R3jES166IagAH16Yp
         7wgH0lTDmtXcGts6rhEQOTiq9VADh1gBdG2HoeEeIF8aiPauOv3zvnmmZfMQYv7S4qz3
         wP8Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058792; x=1796663592; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mME83NJ7KyEApLsBcIyF62UqTMBKt5dOx8Vuzhyhr34=;
        b=pI3FTqEdmKu4QWrUpePfmvbDdPJwLhFiCsVnwFQEQ7iWnewlFnZdP2A+NBmwF9wBzO
         VprRRTYT1WzeoxMdzLNjQbtlva1vnBKplpVMM5mfjhLAggB5dASokJDcBGgPyx5zPnqY
         dhRXJxanCRm7E8/Cpga/wW6z3dDTSKh5Se3igo/qRfq0aK6697jKeRpEGnf2Ydo+DrSI
         Te3fxpRKrMlxqkv0j4zksDM4k1y8351pXm4IpZMIyiz+oHuOk40GZcKXpgUy6kJWr5ZI
         +xP4TU+OkhtQPcde64gOS4RV/p5NMXJtJW5xxM/K2+WRfKAtf4bRbJGlbgJXMZEHKpF1
         +U1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058792; x=1796663592;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mME83NJ7KyEApLsBcIyF62UqTMBKt5dOx8Vuzhyhr34=;
        b=Mbbdl53yZMoZbRXFd+bk7bOWSoGee4rVCQFDEXhSw3B9JU/mZniiwFmJaXg4LOYVgd
         +M4Lzg6JZ1clQwCmHXrtsCbp0m7e4Z4xx57RYGxkwOMgHM/SFmlUBQ2RDJCjppRMO+ig
         010Putfo/A8pITpRzlfaJ9vAWlMfPN+AKWYplwCU7ax5vPEvNGK6NHhf/d/y2ohDDH/1
         bzT1TEDUsL1retOL1GQL08GGH7tJ6Oi8lWFXS5NjCZ4QJuZqoQTQ4LrpmfEoFha+XFna
         pFlZSjph+WpIEeMJ3sgA8h8eHBe4VkcjlHQwo5LeBaT7G6TgkUv8E6o3T8ZNkpNMRsOm
         0w8g==
X-Forwarded-Encrypted: i=1; AL+hErGhaFyQebEqoT3aEB22l/BmJjkGAHY0TeY1MEFqSescGdFHVC4tObAvKB59+Gutu3kZC/ckbpX/XQ==@kvack.org
X-Gm-Message-State: APuU4Z9kUvgLsUdksYa13c9Ucf+ITbGM3PyCKEoAMNV604a2zr3mo0pO
	sbvGJ9kqcsTnF72PxXzkKMN8xUvLOJTTnn2xTFaqPA41k5qm6FpjauGd9S4jVtYM+uj55pTdQX1
	nl/i4lPHWVbG8AuVRolxotiBnQnOF8WI=
X-Gm-Gg: AZFdTZeUQBEX80J+laAUeazpCbAdDhFqECFXrlnfWlFMEXNLtLdqzqfoWpQTiBV7Tuu
	38/T1O6Hqdq1w3vOtWytvaIWFlkKQhYIEDUYRmQs6cX3bCwmdDUGRowrJUoWeD+Ixmlf+2wcWbb
	Kc1y53/0ckP7pAsw4N+lvG/54OX6NAmK/bcunhZhf/BgF4zR8kOlKYgWCsl9oYnUf3Y6PrwLDCi
	6DbwZgmoXzBRcGhUHcPYP88MEX5V2BnC0AFYQvp6eTsmgmC4BF/SYr+shKNin/U1A4df0l7Kb3z
	ALx2LOc5aPO70vF2mZ82s86+pmFsCObQUNiW2HQL7gyZZ+Gve/6eNptOn2FqaTerSfgwf7j5wV1
	mbviG/T0o0811W9nc7lc+tTpwS3Q28VClbp9cHKS2T4WTQ6IY+rvhBAeMYTQOzO1zGQ==
X-Received: by 2002:a05:6512:3d10:b0:5c0:d7c:7a1 with SMTP id
 2adb3069b0e04-5c1bc7d0f5amr10809775e87.25.1796058791935; Mon, 30 Nov 2026
 09:13:11 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 12:13:09 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Chengfeng Lin <lin2530632123@gmail.com>
In-Reply-To: <aw2onPsw6K2r6Yfy@gremlin>
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
 <aw2fLfCw1k7_SUUV@gremlin> <CANGjgdkxcEXQY5ssDB6x9_VFFtYreUJYRz3T1wL63UAiUCMkgA@mail.gmail.com>
 <aw2onPsw6K2r6Yfy@gremlin>
Date: Mon, 30 Nov 2026 12:13:09 -0500
X-Gm-Features: Aa3M54rHa0HtplTjLP3N6XUV8g5NeY9mi-rIWlUTk9rGrr3QM0U68cT4RgAm31s
Message-ID: <CANGjgdnuD=f7M=pDL-0maX5jPdiJ_v+_OFoxB3hwPTTLxR=KHA@mail.gmail.com>
Subject: Re: mm/mprotect: testing a zero-offset fast path
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: Dev Jain <dev.jain@arm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: E0DFF20004
X-Rspam-User:
X-Stat-Signature: h8ftrq6res56jhddeypgrqxz9ikhk3sr
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796058793-822679
X-HE-Meta: U2FsdGVkX1/4rHhwSm/LPPN+Vxqb95VFNxqWmF+wVNiXFbj9Q1UOuDkKmCOz1ywsh1D8MS6lv9zQAF0sJj3yoEtN18UjhenE1I9XjZoikKg0vVWxof5AmPBhH+y2Iv1FfktuhqDWTl3R6ZpAtzSweMbpjCtvM1HEDh78tbNIKCwEqI1GeUnGmoSZjXw3oQpU+s/cHyQ8QqDcPx/wI5bxHH+jg9+Y5X1mDwxtjVZAcTzRSBLGGZtjoXVfi1FjRzobtWveuq9gTV99CWeyEjjz6ZsItIXb1CMW2j69Is5Bf979mgGiUv/47ik0IsSNIHXs+YSyM77c+VtUN1M7li8sgdC6fVM4Ca0+I473YBB+agjZr7C5pVAryAfENU9aZP6Dm5Afit2F3MACqHcN7CN12/ppTG7vrBMfCRRrzI9hpeOC42da29SKnd89xIvb724U+T2gPb3+/r4YY5byCjR7fyBy3e2ppNhXtiS6M5AmevDfCqXinR3XAlqc2E4D0FyRu0sPKrSJWO3V11ORsSL0ZiY4ybxbkVAEoH4Nsc/LHnB/ZvXaHqJ4EsVu4FTde5d4TVoCg+MPL2IsMgkjDI0WQJVffORHVtc/oPxiYSYBz8PkLwAf2qi+r8qYXcuSSOJn+bN+bljn1dK2KYE1t4/8/ITCrJ6At9j130C1LyibI33JErW9ijo4g39VwGHWyIKBz+kUg1HwnKQvDViAOiF61bDq87918nV4wfp9HQcyo5uxF76KxnikoVz4p7VMMvlABJL3BpSi/6eAqmSXUcv+pOtOvR7jzIPGNV0J1M22Sp7KmWxhaPMdnZ9Kj43jgjiLHVjig2Ns5Lh5qFy4v04J0ES7nUv3RRzQp5tr1++/dzrLvH3JmACHuHF5/x7khSnyfLLstMWxTZgJfMoo1fBKFSYGoqjFlGrl7EmQ4E3/0Il1Qq8rao5mgDspkEZSKe0vBDXbd5dsZeBOFKCmzMR
 uy7GpYCb
 FNy7lMNMUysHWcY+TH0uoC9CdZqTOuq8udjA3VkO9PmXPmV6fzz/LSXLm1w5fnz+mVQ1IH9Qw6/Lq/CpabPN3hvVnlDrY4P9gxMB/nhl+xP1Zfb73hE3+KvceYa6HE3SClIZnghkDxE6JCtYdQ7JrMBB/hSMu33a80IbtCUlhsGWMdgLocvzi7N3S0UlKkDJO0UgC4GxkBZwlJ6volVZiXqfx3igN1J/ny0AOo+0y2KjYz6f987xCmWWgYD6SUwUesQcnI4upqZtxzDOXv8280FML02P3Ko64alWVNa2iMYgsb45/C/t5l7GIElhEGFrmJy4z3JWdpnQUCd8MKPEGHoMqrJ7Vt1TnjiTBmbmtJKaKbUWXxqHDpznALmZXFhvTJP7C6cTAsQ0gld/czo1IhHejGmP8S8ViHdFlo98wyPqE7Rak6ro62prFCbjT6pFJDyfRc3hkAnMsxw0zbYB6sFjw+F9Wg7lGWbhMjdBLrYpCUzEXOWW/npW0JVdNVi+h2TWYUbkai5ej1Rh9vawIDNf2m+fhEEKM5R+HpJmccIch+DavgAahv5MWvZEQ3vaBRfiD5hnXXHDVo/6FtlFHr3xUhn8jpbd+kfhJjLpxLpd5NX8EaQQ/O+VzWFJH9QotP3UjUm3cZXzDJIemwIL9U9FCdV8Om5iLN1K9IOqq1QcV1/lAwOqlD+R0BmrHGqURKw/TaaVp5PBHD2U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

No worries at all, and thanks for the note. The [DISCUSSION] prefix is
a good suggestion and would have made my intent clearer. I'll use it
for similar threads in the future.

I appreciate the feedback and the discussion.

Best,
Chengfeng


On Mon, 30 Nov 2026 16:48:33 +0000, "Lorenzo Stoakes (ARM)"
<ljs@kernel.org> wrote:
> On Mon, Nov 30, 2026 at 08:44:45AM -0800, Chengfeng Lin wrote:
> > Hi Lorenzo,
> >
> > Thanks for taking a look. I meant to share a microbenchmark result,
> > not submit an RFC or patch. Sorry I didn=E2=80=99t make that clear.
> >
> > I don=E2=80=99t have evidence that this matters in an application workl=
oad,
> > and the follow-up test actually showed a slowdown when most offsets
> > were nonzero. I agree that these results don=E2=80=99t justify adding t=
he
> > branch, so I won=E2=80=99t pursue the change.
>
> Ack OK well I don't want to scare away reasonable discussion either :P
>
> Probably the easiest way to clarify is to prefix [DISCUSSION] to the thre=
ad
> but I don't think we really have a great convention for this.
>
> Always with this stuff it's a bit of a 'why are we doing X' vs. benefit
> trade-off.
>
> But do welcome feedback + discussion, sorry didn't mean to dissuade that =
:)
>
> --
> Cheers, Lorenzo

