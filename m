Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06494606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 08:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=XMoxDGej
Received: by kanga.kvack.org (Postfix)
	id B316B6B05B0; Mon, 30 Nov 2026 03:17:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE2836B05B1; Mon, 30 Nov 2026 03:17:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F8206B05B2; Mon, 30 Nov 2026 03:17:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7D90F6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:17:06 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 59349A099D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:17:05 +0000 (UTC)
X-FDA: 85491080010.03.7FE81ED
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	by imf09.hostedemail.com (Postfix) with ESMTP id 2C7F6140006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:17:03 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=desiato.20200630 header.b=XMoxDGej;
	spf=pass (imf09.hostedemail.com: domain of peterz@infradead.org designates 90.155.92.199 as permitted sender) smtp.mailfrom=peterz@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796026623;
	b=hMBSO44La45bRZYSFPU91QGHaPTUpGpfWhSiTfZ4lKU4iO6Lj2PYkRQPoXe+Q5rLgiovzM
	SphQQpV6uq25Rb69kkuZucT/srXHy1t/cWsE+jzcDMlnDJjq5OVP0n0CXwc1m7AKu4HkMH
	fnQpgvwIf0F70J9C+WJQxkvMNUbtgEE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796026623;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U9rcrvXS8Y1Zug9v/kshrXajSIZjIbxuCXbqZ+cw5Uo=;
	b=RwlXBh3YciumnI9XZNUYbbqfYaV7XBjVyAhv9vnN84vuncJ95ey2n2cLOrWM6wAC14cpsj
	W0cCqxS3xrLB1ClzrVgDT3nd7neeRqML/A7pChAr0K+HM4h0GQvNTYN0/ZbSVk+PqSodf4
	QYoxCzFgxD/6hV1glpbfvQKPhulED4o=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=desiato.20200630 header.b=XMoxDGej;
	spf=pass (imf09.hostedemail.com: domain of peterz@infradead.org designates 90.155.92.199 as permitted sender) smtp.mailfrom=peterz@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=U9rcrvXS8Y1Zug9v/kshrXajSIZjIbxuCXbqZ+cw5Uo=; b=XMoxDGejfbROgEeMm2PO3U1j2O
	OD0OSpyPm9mahE1f0jVsoxwpThCrb0JF2taH6ql9ATwUhOnbmYgPZt0MUh+mHZPah5lOM3wiMPDAB
	HmaeGYPuFEvHVxVLZl1VaqyfVloOACX9Nqs7YyHuaxJNGai6d1btYWWGEOS9CDhOQdguYzaSVI9Kb
	ugSC55/J5Zv9xTR9isTdhAHRMLbDFnehM/QWXahCfukZp8FofgAJz0au96guXowKBqqjbvedqEZNP
	YXDnGlKld23Zm+p89SDfhhm6nxIjwIPVRsViWGfZApx5H3GYOvnHguWP4v1R4bf7bsxLxopa6u11g
	gLuObBLw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwZH-00000009emZ-2nBh;
	Mon, 30 Nov 2026 08:16:59 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id A38623011E4; Mon, 30 Nov 2026 09:16:58 +0100 (CET)
Date: Mon, 30 Nov 2026 09:16:58 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Marco Elver <elver@google.com>
Cc: Chris Down <chris@chrisdown.name>,
	Alexander Potapenko <glider@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, kasan-dev@googlegroups.com,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, kernel-team@meta.com,
	the arch/x86 maintainers <x86@kernel.org>
Subject: Re: [PATCH v2] kfence: don't allow static keys mode on x86
Message-ID: <20261130081658.GK2668804@noisy.programming.kicks-ass.net>
References: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
 <CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 2C7F6140006
X-Stat-Signature: ygzuy53ybzrxms5x4ym6d4oyb9wkarno
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796026623-759832
X-HE-Meta: U2FsdGVkX1/1aplvFFvYSXkSLPVAjL4etZ6/EK4xcaeR3XnLrNosK2kw1IRn02COPtEBsMosv+EfSK6uHSv6yQh7gIggvwXq93/kzj9tdc0hG9TB184m3vV6bJ2NTgHj8Ar+jr/xp1WpGZYEujFaLM3/6BBc4opfgT7ewSrCqqvwbgfw3z3bwaUkSCbQF9b0PZ0XeWddaDK49UGKN0NJnJUJPL4TgokkCNY/6zq4TUP4RMONstDguVEJoAmyKUnI9XcDiQ1fbhLQJziNTAaiQfwoDUPOJJK0R1vwe5Sdc3UciP9SxlFS53g1qMq+TQ0AiYXT0Sr9qtfI0ZKO8JwW85J4xSpsExckRGY/eoX4KEonBX/hmjSGI2SIjLey5frLGEgxt6rGUx7SfWctFj5RTtoqLFXVAUxr/4HK2CRxW2oUIJ2LS/i07wPEbpDw4VoQBZno4kuetNNK08TkpD3RwJVMxPrmx9sTBYsvqDd+99LJ2UF2jL7yar8cLwvOzp+PvyfrcJTjaZE6z4k933WxN34zB91w5a15MOh2w9Hb3MBVXtWt4G6RgJkpQRXSkrEzxPEAOjHep4K09PPo4bqShPcOlW4CxDf7i++uz4e0WdT9dGUKMCkz/0FntrBBZz1w4Gxw1tFN6Bw5iwUXdTFHRRgIILfPhjAhiWvEwdGSugQQPwvFFG3KPjRsrOhipIwE1vUW/w1/hs2RLwkACrlmoe2oMWqpma2K2pxfwTVEICg+sTWimXhVFLJ5bpdkBzwKZYCE+pHHI6GspDcFZNVTde9iowWd9MisP5Kb8abXF1FPf09tq7Lzo8x5Xzx+uZDnoxto8DaapCY3DsEEvT8Z2LeAyTQztLnBZwBEz+S9lt7AuplgRhkS/llw7UZioMIoIDD8Jah91IXbEE10zajDJRYYsJVoEOWCDEj4GmRNepCwi3qkT78XMPKTZtUVIE8FGdV8ZtsemlARyqqEn9B
 QJy854x7
 M8JeQylxLVz4NiBvc5Jz2UtK/+DFKqlRYJ3X6fC65wY2iINN80/CG2uUNvc9KikbFCHb1/c22C1hBurwikaMXHIyjsfhiKuCASyiJhpdQl54FxVRSzp85+P5DxZtuxtLoCweGr4Hlo9i9EyaB1yWbP1UUgfU2F8wiknCk8IYj78alLBf0m74Huxu0Nrs4nJfuDFeEq1AV7QOo0VtU49hkUrnp+gdXakdFv5Uf/MmaItHE4SHMiiC0BailGPy8fu0GiK5TUFha8asC07CREhdQkQFpwovb1SG7hYSaaZ9ISl3coPP3Uxc5OFXZ6Tw3jXVRTCmG5bSf9RbIDS2VaunC6ifVHiv/4jXBc3bB5tdEh84O7mo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 12:36:35PM +0100, Marco Elver wrote:
> The main problem is that x86 systems that are used for testing are now
> artificially constrained from covering these codepaths, to the
> detriment of other architectures where this option is still valid.

Yeah, this is bad.

