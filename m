Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91C6E606A686
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 21:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YpDaQWH
Received: by kanga.kvack.org (Postfix)
	id 2F26A6B00EF; Mon, 28 Dec 2026 16:05:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C9BE6B05B0; Mon, 28 Dec 2026 16:05:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DDFC6B05B2; Mon, 28 Dec 2026 16:05:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E8E876B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 16:05:48 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 720FEA070B
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 21:05:48 +0000 (UTC)
X-FDA: 85594623576.09.C9350A9
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	by imf06.hostedemail.com (Postfix) with ESMTP id 63001180007
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 21:05:46 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0YpDaQWH;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of peder.bergan@gmail.com designates 209.85.221.171 as permitted sender) smtp.mailfrom=peder.bergan@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798491946;
	b=ZWNrD1L+a9AQCYO60zsZpA+7WCbmql1tU8S63lCqgAkvQLEdmqa0gNCWoJNQ3wFQQ108SJ
	O6Tx+2ZAJ276WZg3ETiBPlBl3tuLFv7lg6wmKUgHv9vYoF6pNOO67Sz3gEmLbgI2WVOD+i
	O25Rft0zvrtKwQQ+n6/GJdidCV9H/Bs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798491946;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MVqx07XjIVITjTfuplQMDfUM/HPLu+WsdE9KEV8bFok=;
	b=JeMJAvNYmRfeCngd47Q7X00UNVqPxVKQcC/j2ajcVj7o5cREQ5/96QvmhMOjIvkB2Yineb
	MahKqYmpbMLcnDgHJIoG+xAa87+7amw1fFYwcEKUmhWXw4Oq5Ov/dLofmt+E3I1zWhSoRu
	ZfvhhjlLdSPn5R4GR+aC//5jYekPIZY=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0YpDaQWH;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of peder.bergan@gmail.com designates 209.85.221.171 as permitted sender) smtp.mailfrom=peder.bergan@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f1c795bc47so2684945e0c.2
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 13:05:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798491945; cv=none;
        d=google.com; s=arc-20260327;
        b=MUfZT7jMYWjAZPe6xq7M5qiwGzdvUdkL3Na2a5iSIX1SDcFsyYwsnBcGR7XB9oSfHp
         WETpqMoObDdy2Y01X8ekQvygPpBAvbL08qkLEFb7zVkDGg8IxNKlWhIyJ9vdHXgDoVMX
         /QTUkVPDzYP7nHxfnDK2QgU9Bq2hzu6P4mtEsGiYFh9tq6kgH9cdJ+xB0RoxovS1kpbk
         uqjSnT+RGYSgXqU0/lk2OTV9ZriraDhbXJMCXTNInYgqxlngReL9c/jRmYD/OI/C2LHe
         UHdyXEDcT9bLsM7Mm10C2j3aqDi4CWEYWWtf3dhbutjrpVPAI5L4EakUD7pFTQqRrMuP
         x3Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=MVqx07XjIVITjTfuplQMDfUM/HPLu+WsdE9KEV8bFok=;
        fh=K00i70gOQH58uiO5iH5WjRzgmHfuNuhRt5pEGseKH+Q=;
        b=IaLuztb7IRs68pifRZZWd1rQ45bC2KcVN9J6M6l8lt01jMDh/z4RvGHLlYrgi4Vvl5
         gcx7d18YCTt0CLLQLcfiWnIp/Fy6+o4DfjcZVYcax88JVRjBYbU5Jz8SbkcDutG7MBu0
         m6gq5bWTix+XjUzVJLmeXnfBVUuPzwyJa8j6OOyslJoGpki4mC0CFobPgoFbZHQ0/LrM
         gYHzBZZbcH5FJx2pkYNlgnMH5ZUcI8Azq1VBZmXXe1/922XEz/mkmZASqWzmguj+7Zq5
         yiYSuf2GgFloIy5VJTh4zUktei+h9mEp14FuiMJiyoFTc9UIj/INladb6ZXs6Bho1dBV
         X39A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491945; x=1799096745; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MVqx07XjIVITjTfuplQMDfUM/HPLu+WsdE9KEV8bFok=;
        b=0YpDaQWHShcUzctSNKH4H1Zb46ZUDDJqEnOYL6gPcL0LPZN0lv+uq6YIE5N3wUk/Sp
         C8yP4ClCxcQXK51Qls48jQpy7rL4BgOUU7cyjWcWun75NAr6SN9YVGEXY9I3q0N7C6Wv
         A3/AZqYbaYlwIbPvtCgFGhrSealHBcAiJIIuZL58x0R3OB+k7FQFcxK+EV2vQ4s3bHDq
         YVJuYLwX/gpPUr8AF4DINhf9ggN2lCeXLd6/0mVbXYbNuAz2pnO0A/A/zWG7NfxnZAq8
         Svv/sUe1za7H++cPbANlJsYKtIOz+Jd6s7Z71B1wpITPk/DzZOdQHoC1XJBpThzCFcKM
         E73Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491945; x=1799096745;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MVqx07XjIVITjTfuplQMDfUM/HPLu+WsdE9KEV8bFok=;
        b=ZnRB08WywQxSX1BwCjsPuqNy72Q6g4E/SsfS/jQuWZ/RcWG4+T4WvGUF0hUkF/qiWy
         moPdvbm0URUSBQ+NVMgR4koEBSWNOOaG1rRNkKmprvFBzrvjJ4DtbU/RQYaDtybICHhl
         3f/S3Zzp29o59Lj4/Y69F9ggFBi0/r8Q+76vqR43Ypr3+z7vi5vHrkMOzyTiba/adUiB
         XsEjozamlXC0ffnGICrmrxVbF88PRCNHsXeg6vco+evwviR8fZ/j3cB5R2bH0fBS/GXN
         jK7t1SjG2EJUMAn4KKFoUkYLetd9NJuNbrZVLaiICHXnpZ5fLlVdxV6LH5FLEkpue4AN
         105Q==
X-Forwarded-Encrypted: i=1; AL+hErExzkgcpiSuNR5oI6YDEXBL3lKFQxQJ6kdHvatDLQSKKblkKyB/K3EoZyvReLs+Pyf5ZtrA23gQaQ==@kvack.org
X-Gm-Message-State: AB4q+uEVNx8utFHKEof3n8u+VQpDN1FDS+B/CTFxwphLADtPnwvrQDVX
	Bn+a7futvVS8UbMpFjls7mI8gqTiUeKBQoZXPFroiBzLfiYbbepgQfsTGiOfA0gRat6bJScG4vM
	EH79r/IF20bfCMgQjhbppgEkSRIjiUUE=
X-Gm-Gg: AZFdTZfACSjqzn1Wvj1ZvZ4zaTQ7P+6zdtgOEnHFRxFUxUngduaPL4ktJExECgEVY6B
	h040Bmuj1v2/bmSPqDscOu4rhlAPhgAbw6asrmbSSPtBAc0nHXYzsbdyw+LQhhsA1ds3uG67Q3L
	SxgVGfLXRHlWge4CnyiN1LTpZbMMWq0hhI5/GfpoUb2eHR7CJXqN6R9wnhUoF/xiYxrQ/1CU68q
	/aOGC48uWAw5gKCxmg3D7hdj7wsv0IKjRbcLMCIcF13PRt2vbVNwJeccUMqC9XvDU2edDO2pDJs
	hTjFiQgH0BiI6cMAyENmAiidf0KDmA+jrGAaOpSk/IoDiv2wnnmv/Z/AZhayDpb8eiMFNsHNxIC
	UwR0SOhn8BSwDlAFmkTtJVHEdNf0N/6uKHaanH7Y4erN+1ybIfjZt6Bf4d0D3HYUbARH/n6vqMJ
	IPiTKQA/icAiB15zaxtbEN5HFS1d9Z0aRXXXCjhd1tSxu87P7Vz246C5UiJRQPk5jPwP4L0I1+Z
	C0QQS47XpfESdpHXi0n1qWX0A==
X-Received: by 2002:a05:6122:d95:b0:5f0:4e69:57ef with SMTP id
 71dfb90a1353d-5f1f4bc434cmr6570625e0c.8.1798491945406; Mon, 28 Dec 2026
 13:05:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 22:05:45 +0100
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 16:05:37 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 22:05:21 +0100
In-Reply-To: <20261227183714.6ff680df0f82a6f494bfcfb5@linux-foundation.org>
References: <20261221-perf-readahead-empty-batch-v1-1-70940599ad55@gmail.com> <20261227183714.6ff680df0f82a6f494bfcfb5@linux-foundation.org>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Mon, 28 Dec 2026 22:05:45 +0100
X-Gm-Features: Aa3M54qu1OFNF_jhxyBUe6AtTyl72XO3rjspffuZeJUaeUpf_OgMZ3fPPo1Hg4w
Message-ID: <CAKHwh-FrcrW2BAj6vhemz4BizjeXbjmMVP_gXKn+yBJe3Nxkfg@mail.gmail.com>
Subject: Re: [PATCH] mm/readahead: skip read_pages() on cache hits with no
 pending I/O
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 63001180007
X-Rspamd-Server: rspam03
X-Stat-Signature: waz5pjwkdc1b8sfsby7c6zsofnmtoqsq
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798491946-75758
X-HE-Meta: U2FsdGVkX19UF4RXiG5fPVOymjJltv6VII/yWYFnUEwLCgcx2vseDnuwX2z+AUXK6d3jexqGiJ1Pp/Nfy7mxsexPcz5ahFzHQ/muHED7jH3/x61yMdXK0LIxFFhCUGz2sIGLzU9AJXXvm6hUEc6KZfW4hbi0xm9kJ+zB6lBfo+xa2+qMNfYRYcQ/o/9GOmAtOdqCcIJyi49EBdcnxhQKwqxOtWYoIuE5r4KZUWr8tq4QHKyODPG0ZI/6BDFfSkmNjhqjBGxVuFyjSgxpQSr9a1L0yVJIA5yo/ycF8rJdVzBvzYCEoq2tqJpb1+UJ+isQRHkXY8NaD/jBW9tde4/KIAUp01K8/TL47YRSQZzjuml3mOFWRnr4Ino/mKMmu2qFTBJoJCjERf4P/6OfJIXuSujS4HxO2Tv6h8Z2U8O/+p6C+XTqUyf2SJcRZNvEwxUmkYBdC0J70Av7c21SQfEvaAmfaTDVdb+ZW5T88bo3Zyx6dDEkAYDtRgVmUVvCpBh4Y577NeiXiroUdUE0TPHZN4kTEDTQvcWuRjaPBQzAnf4jfL7SeUeUYMXu/QDXS72lHoSmh3VCOw6bQIfPGmOyqk06hMf9m2O2LNiGZzq+B/BnkhYYmtvwx77qWfP/dJqZQM1/k1SMFwoHDFZ4Lm4tNu9oC62JmKxD6eOjHQIf9Zamrq0pTHkjhTXxBfkSZSgTSfRckTkQ3z63Dy+YgVjIKHeL/8zG0s1IpPW9eeleSFMTvBDqD2aBSu07puzt+o01JHeA6O7n3M6YSDmvAgq8ExtwdZ+gzLtb+ImrVvN668/UUNSbgr/lH5pOM+ZQpYyu+On63QYsI5Hj0WlEZaXZ0a9URC4MsnmQi6SG038JaOOwFxooQSfRnjS1OB67lpaKVhSkDa3rSbP7NIsp87ZejXbyF/40aHINgiRiN4Z2ZralZDuQItV/MuB4E1UmWZX4YmUS/wQVtHZzRRTU15J
 0x4JIvgy
 LRbB3/2Sc3A9s8znsjANJy5+x+zEnMkc2Lznq1FOHjGHv2cyLZDZFFruyWMD6GRzU30ZQ1rga7r5IviTQ2UYDYblyzJhjZji9WjVD33AOHv4yE5MNgxWuknU8dfD/GNsB+WssEhi374p/IoTr7dXRQvYeGfN6bryBeqHJOOLVCSMTqRuWIxoD088bClT+/AX/qfBdNk/nZv31ycincExpCuV3uSEL+xiRfsIwmjs4ft5EeDTrUbYGXns3Yvh3j6qF+RImVR2221r2XUhLWSacspjFaxCfZIDpdIhzJry8Ik891pP0WmV1A0RnYkRVM4C+YLxT1rf4bla4HUV6/rTUaRYvNP/zFcUC9AnzTjbrz9irJxostCz8eXwJb+szTySIURiVQTTlbjFtwd3MJqje6f0C7miNOP+kximsj8sIlxX3V9SSFQdxB3gE9SrnXVT9Mzqwk81BoW876w9U8ZI/lV/u8eqxAqEyRIswMqos8na7A3xpxwOsqZYCX59Y7H+QcQyVki0Lnrczcy0o98cxfSg0m1t6xDTY4nRTPmRS6Fnj+UFLyPGEgeJ2GHkkOb2VoH8F3cGGqkMXbrme/3wyUe8rPrfQhJmpvIGFMVYRGuNGIaZE2N+52ti9Jm6Ki/3R8Z/JfRB/Jeo0JRx7L/JZOMa7HXLZPQFqcrGESUvIV/SyOjRPUwgVGtKNv0M8dIQb5MuxzMseYp0jW0lWBbzvr8mruL0g8kC4vdD9BEpXa2LeUp2mw2pIDGNMI9T+0MmJW7JNR50ZsYyR89Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> But perhaps this would be a better approach?

Thanks, I tried the wrapper. GCC inlined the check, but Clang 23.1
folded __read_pages() into read_pages() and kept the call in the
loop, both with and without ThinLTO.

With __always_inline on the wrapper, 128 KiB POSIX_FADV_WILLNEED
calls on a cached ext4 file took 164 ns with GCC, down from 205 ns
on the unmodified kernel and 171 ns with v1. Both Clang builds
kept the warm-cache gains from v1.

I'll use that version for v2. The check is in one place and the
kernel-doc stays with read_pages().

Thanks,
Peder

