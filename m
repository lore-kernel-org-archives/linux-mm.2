Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1E21606A33C
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 07:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6gkfvQ7
Received: by kanga.kvack.org (Postfix)
	id 003016B05B1; Tue,  8 Dec 2026 02:43:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF6F06B05B2; Tue,  8 Dec 2026 02:43:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0C276B05B3; Tue,  8 Dec 2026 02:43:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BDCB46B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:43:53 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 92888120BBD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:43:51 +0000 (UTC)
X-FDA: 85520026662.01.B53EBC6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id BD4B91C000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:43:49 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c6gkfvQ7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796715829;
	b=PSBHwL5hJfr8pfwTHydiZu0tYy5yNDZ6xtyWu2prHNbCXPCeljjnes7eUiU2iIs9RkdMNG
	1FxLq7CwFMaOkahKLSBTfTLqij0HX+T5UfHMj0IJtTXJ3puiSt2Zf0fYkzI+UNYITTYwTW
	r8p7gYi0Gpfm/TF6s8ezuFVJavJQ9vI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796715829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r6k/nVbHimyUXK89LBxw0RsWXBnKoX317OEs1GA4FGQ=;
	b=MeCBY5ou1dzFnoS4I58i97USGf0Qpim2IQZCsME2yHG9uixNWdP2zSWCEqnswj3FEj5d7L
	+hkVLUBSkyztLswVLqN70AV+s+Jo6bhkAd+0OmlONV2ozhgSJKTlUh+JrAwO9R48uCEGTb
	W+JOgu+3rmeqT10bdRd27T0Y0zG5zds=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c6gkfvQ7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C4040444D3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:43:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A82311F00A04
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715828;
	bh=r6k/nVbHimyUXK89LBxw0RsWXBnKoX317OEs1GA4FGQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=c6gkfvQ75cy9sKLkKkW4f7HusFocyjGNgGwcRwmxT+v2ap4QeXGb2v0H/5xzxea4y
	 HTb+2CemW/T5LDtLQO+LUsbDmDNaud9o00qAGd0XyhyXwFdMVj/Gsg2xO4K+pd4RLb
	 wLgwbgIVWHdPyq/UzJoC/Nbi2Yn7SwyrNJz8xpxuPeJpVH7sOLcYqCbdrYpscRI5FR
	 JPBT8DmHgQM2pYSAeXz6T1nz3OxNcbrY46RTSqb7KwHiSxWSu3IQNqpbC8mNWrl3BK
	 RNquVRllZY2OeTE77YJ7+FuOiycPrgNP9PZSxu6vBNf2scmM6I3pQ4GHc3+dFBLl4a
	 KR8zxxBXUMrRA==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55429585ecso89002166b.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 23:43:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE3CSjQzdAlnFEFPhUsvGM2TprSEuGrOZ2QOuLzDBHKHdv7mzUMSf4tj21awKHjf0fFnHVNOUmuUw==@kvack.org
X-Gm-Message-State: APuU4Z8oj4GsNyaRyNPqqKaYkNO9q2Oo2c/yXRUPn6u0Az00kXTd05FC
	ZqAOj0e7PyjpmY7AZlP9OVfzSCwkos3/w+ypEQL5LL4NOwJqfVb5PGu/IS5SU23LrbOE6q0eVG4
	SKV7t4S0b/NalSGGDqEMWyuLqW15Tjrg=
X-Received: by 2002:a17:907:9689:b0:c55:7261:595f with SMTP id
 a640c23a62f3a-c557261617amr153055266b.41.1796715827630; Mon, 07 Dec 2026
 23:43:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 7 Dec 2026 23:43:35 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMbdO7_U_dBYCtYzP7W=+46cQEtT_31MKco5VqD=YSTDw@mail.gmail.com>
X-Gm-Features: Aa3M54oPy2yZVkeZUKbqGQT2pYMu9Bb7UXCQjKRIAqHWhjGQinmOI6kxy_WVR34
Message-ID: <CAO9r8zMbdO7_U_dBYCtYzP7W=+46cQEtT_31MKco5VqD=YSTDw@mail.gmail.com>
Subject: Re: [PATCH v6 0/8] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nmycb5tub8e337mjn6zmmatjg5c99st4
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BD4B91C000E
X-HE-Tag: 1796715829-635445
X-HE-Meta: U2FsdGVkX19A6749lTlC4WczArjAumZ24QaoguklWk3UYl5YnQUUipxy+bpgRT4h0lqz7ZDA5Sqtdr5U3KM0/cfrK0O/lO3hFmFrtV5Fd4gQPp3tycgo0moOgYEdqMxPuyUAJDhzzRDDgGy7zLukMHkFLQhKnTRQVF24tcWfdDcuIUVRXR50RowfQuQiKz34SYvapa4A6bWsxp/o9Vndkcm2MvHXqv661w79wQQIOrouY5rWoTKvLmmcjsvoIZutG1i76O0JssvHrPmLOgmkxeR/9KhCV+WARyn86V2snl6Tdktp4SzcJutCDTdSImZ2PTasq/nyrJPrx+H3J4mtOQYgEqeyzvtaZPUbvtEFjuYFw6Vh0LQjgbvYZLHsPxNXGGe7+eIvbLaUIKdiD9kpvCZFZcioLcO/rfzUCD2prtUCwP7+duXeDUZydS+eT4BHpoRbvDKbYXad4pkieGHTJyESGyThs5qbvREhuJI3FE5qOtnvSWti4w93XlV0dUJUSjsV26NrZhmgaj1+CHypx5eeeP6GgY0VEiyV+pbphuRHPEyv2JynElIJJLIvmSxlzsC+DRT0PinbhmATnko3i7xIEWpaTz0hbFSWQd6ybbTUKVPW5I0AY+W9dedUGWjmgul0rjHupiUrfjRFG2W/LI9w65JNiWoCL0KW2pnNoEOPSuRzcjJ/yLPpSWPSBlt/t54lOkTffBLAiCin0fn1MGtKJhilukyUObClhShvwYOjt4heGdem3OzYetFe+LOOKdwn9CQLJHr71IUiCOPnvZ4uuKkDYj/IPI/vmJGmsnAFZenQoGXLLGWLNbuoVgdU4OCABZMKmbbbSx5c0mIL6z8qSyi62jLGh9BNw/2vpAWVoQtK4QAwQIIfBM7kkESv7tcJRdkWcacJsqcz9eoh7DV3+o2zn2pj3NFJ5uS/yXzTT/Rnfk/bL9wvK/YX/N76RSJItC98a0Bp+Q4cyp0
 f5pwONbO
 rShRmtOwJqScI4UwZiQBr07bh3LfZ8/sNbi48l42FQxfKwsWAs5yUmFT8E3YARvAWh0HvnVDMbDjFB36OudGXSo5lac9XTAW6iOES/H1n0G8ulQeGf5H8RJW75U0KN7msNDppDEmkClXkji2hmrOD6g9pxE9QDag28Zby0Q4tDhAXHt/S+AvyUTFIEIi1YSJOsTlQvLpTBinzm0poH917gRCLkRMSkU5ftt+v07hxYqMsyYpW3rf/iEOaLyKxi4ESN+apGva+farlwAMdtqN4KuUMxRGGsFT5KlJTQWgoI6ufXbQoiLJ5RB3Iloo270c8w9P8filBBHVKmeXMmuGuE1w0omIBlBWa8JeHxOOkwGMIJX8gvD4xXImZVkoiFeLjxde54b7UdUwNTTLGY7g3iRLmou4qK2M57gy7an1Er4n7XmSc3H4KjV2nU7aazQHrMEQ2hu3ATmCJ77sqC+FzSjt1/LTWuecVmmDj827uviyPiPIO6i2tHd0pH9J9gIa76cSnZx8S4mEqd01fp04PwqB7sld8zhje10KKveUfx2aMuJQEbtMlSQjn+9u8T4bduEQ3ebjH3SnIXSA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> v6: Batched zswap_store() framework with compression batching

I am sick and tired of this. I spent too much time providing feedback,
performing measurements, trying to have productive discussions and
help make some progress on this. My feedback was ignored repeatedly,
my time wasted, and I do not have any more time to spend arguing in
circles about this.

Nacked-by: Yosry Ahmed <yosry@kernel.org>

