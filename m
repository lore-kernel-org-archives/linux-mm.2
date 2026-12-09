Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A9CD606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 23:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DVlxI7VX
Received: by kanga.kvack.org (Postfix)
	id 2A65A6B05B0; Wed,  9 Dec 2026 18:12:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 256C96B05B1; Wed,  9 Dec 2026 18:12:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 16D016B05B2; Wed,  9 Dec 2026 18:12:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id ACD5C6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:12:53 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3B8144024F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:12:53 +0000 (UTC)
X-FDA: 85525996626.06.13F5BD7
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	by imf18.hostedemail.com (Postfix) with ESMTP id 239C51C000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:12:50 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=DVlxI7VX;
	dmarc=pass (policy=none) header.from=kernel.dk;
	spf=pass (imf18.hostedemail.com: domain of axboe@kernel.dk designates 74.125.82.51 as permitted sender) smtp.mailfrom=axboe@kernel.dk
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796857971;
	b=ABbVda/vmk640TK/oDRUfFVP163xTW4iDWCmVt0DzPf656G4FWKzOS6f6eQeHhIalqYlWw
	DmI6TcSWzI6Zfa0LJsU+A+IOfkbEYArhHB3J9etPvAhLP0D71Tud9GnMfXiyD2X0PrQ7Za
	+R7EGcVLQRR2N98wu73EiPYYanKpKts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796857971;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=of8JFoAIH6+acThUwIXK1knp3LPhK118xEgAq9qwvvU=;
	b=76TWRtR3FRVekcj+jkO6i4yCOi+PygQ0yTg4WJIuB3dSu4YJYWyVksKVxMPWyir/2NRyi/
	UuvhjOYckH9bPqVwK1/91xgbVimehRhROx62rIlNCZwoETF5KKAOkoOqVvXmg2EEjvCc7K
	9e2ckNqD/zyWMV/tqQaXpVwtIqPDkOQ=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.dk header.s=google header.b=DVlxI7VX;
	dmarc=pass (policy=none) header.from=kernel.dk;
	spf=pass (imf18.hostedemail.com: domain of axboe@kernel.dk designates 74.125.82.51 as permitted sender) smtp.mailfrom=axboe@kernel.dk
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1668618c88.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 15:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796857970; x=1797462770; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=of8JFoAIH6+acThUwIXK1knp3LPhK118xEgAq9qwvvU=;
        b=DVlxI7VX9qaz4rAu+xSswrHT77N0ZNoTPp/4MtCPBXsJ8TQdY+2Uuqzu0pEZNRf0yl
         M+TCODIaUvKfntat1ihPJsON674GJ1fDlVRS0hdMA1yY83QZMCWTXkk7nGSOuUhMgAxj
         5OVRgLXFhNhyrc8KBQa/XL/7Iy036+2hrlRLiAowb5weNNSGBpaPmBL8Wh5gaITGlymZ
         8Rz4KwXU+69KZvO1FJtYnsjwVfvSpEcsmJkog/47wm8WTk17aY+KYW9ZCs5/Xo9dSpCI
         peLvZvcjZE7l6CvQL0+oHjLDwb0s77/erdaie2pyD+OPaHlxwWiLhJtoikYC6PhO260W
         TWgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857970; x=1797462770;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=of8JFoAIH6+acThUwIXK1knp3LPhK118xEgAq9qwvvU=;
        b=DSXvuoshFrYoHlFcPHcaOJLs/UVNT43z/tBf4TfaKBakRugweQ8M8HGqa5sMquz2WL
         oa77uqlb0QXM+9p0pID1ZZ9Ifl6oRpHSRvu9Zy08Uayv+uTUZgkPyJKHZ3mzINNwn5d6
         mT/PxEqXrdMZJpn3SJTfVBH95kHZQbRX4r8f1YYsIgOma+OsJ3VKHfvaIUh3sX7d73+x
         VJXz7UWJbyjx83KkDZD62C9kw1KetGY3KnWc0HJU7lX5Wq25vW1jBM35WbyZeOdbO5LQ
         c0dgcZCuMXFpTjX3uB8V+Opn3FSpuWhzABfP0W/0o/frz8iOTa2IFKLpgTWiEPIgyaEG
         eUSQ==
X-Gm-Message-State: APuU4Z8MyIXqumF0kqeoH8LT1RgNnyPugKiriRc8Zz/N0NVX5Cop94ll
	YjbvtQk5S//lffC7WTIxGCh5rdkJRMWHExsuwcn8RQ5BwNUAccjsRDPTx9CbW1C5d+cDFJOBAjl
	/b13IswWD6A==
X-Gm-Gg: AZFdTZeNm1l3J+055LndVdCDOoI9Wgc4yYFEi5qKVrA/2kI1yucmeaCGZBirVgZG65B
	EGnrooZ8U8Uk6t4Fah3cwC7XioLzsH4XXd+WrePHSfhvs2CVMbM3i/KSsfjUwy97/JsrQ8sN7vI
	Gg0u0EF3A5QF7m3seWELZXzo8BZplCOOGRNUJB6pHt/Oidw1AUSdAlr8NHYkPs1tZ7Qrc2e8LZH
	JoryoPRgsFuCJBqUB0hb/gBPQIY3O2TsaJQWC0S0F4lwJBPhjoo8RZtISdMX4mE/s2jYpsRpXRy
	WTVrJZZ9xI5U5OttK/gMJVrspBHAwRKy0X/Ag58t1GbqtG+srXyHevMAE18BtTYRkQS4fuwZehI
	FVmF2nXJPV0sfvjy+9D7nnDaHD3ZxTK8M9qMJ33riKe2DZb1zOM5akUUfMNjOLIzmxEL+tk5xMf
	VoBrhw8aMxpoz/591V2okrCzjpe2fwy6IMML0KsQOVcoxULhMM5d4gWVT4MLRqEStr87+Cb5m/t
	NhhOmYmrN2fbqfB13tP7SsBZJo0q/1ScMnV54uA9qYb4vgxv6HSbAN8kkgME7TT5iN2nSbSmJcE
	S80XxjOzeVb3RrcYF1fTVstnOUfBl87p5B/9Colk5REDXxGEZonZYA7ehclQbg3vhJAjo/pfhB6
	7S6ussAuEznuUz3kSYHoQk2qnVoO3UDpJm6JcRjFlabimipE=
X-Received: by 2002:a05:701b:458e:20b0:1b5:4b48:b9ee with SMTP id a92af1059eb24-1b5fe8a39ffmr3558937c88.26.1796857969662;
        Wed, 09 Dec 2026 15:12:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm11871581c88.7.2026.12.09.15.12.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:12:49 -0800 (PST)
Message-ID: <5af87881-ba04-4711-be8b-a206e4a3d7c3@kernel.dk>
Date: Wed, 9 Dec 2026 16:12:48 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] printk: Convert /dev/kmsg read to read_iter
To: sashiko-reviews@lists.linux.dev, Petr Mladek <pmladek@suse.com>,
 John Ogness <john.ogness@linutronix.de>, Steven Rostedt
 <rostedt@goodmis.org>, Sergey Senozhatsky <senozhatsky@chromium.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261209-nowait-printk-v2-1-8b1c2ed4c4c5@kernel.dk>
 <sashiko-outbox-259533@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-259533@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 239C51C000E
X-Stat-Signature: kg8pxscsp44dg4jqzoftobrtkwwdenm6
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796857970-553740
X-HE-Meta: U2FsdGVkX19iBPqN/hSaHashuuvrwaW7GY5vK6JbCW+1TM8fcR2j+1irczMAhXfdvRuUrsY/B5BR8JpQtUsGcpPWJUhNbgCjH6TrmiSVq38Ikf/6Am4Cqu8mLf0n5Q86EndgYnpp2rbVaDoIqR/Zjpj31tYSfW0wyJXWBGLOBWc3jqd3PG/npc6XJX1zf4hk6hsoGDmwtO57kp7hmR/xA0U6erx4KT4f3bppljiE0NYf1pb23jNJEm0eZNr/mzEU4/Jl/hLI/sqIrDxr0nrKOfmXC2NZJDKfJe13T1TKUPQ3N6KnnHKwUuhsS+xgJ8WssjV8zecjCefHOGjj6FkXEZaLVu9/WQhJcAg98c5v2Q/rO9uWDGCoXGjBkzQqex0QHOZOypt2OaC8tyXU/4eaC9XyIW+DcIwvfIMbJUiGFGhWr1DtdTFowTY4NN4B7yGj/iQMxj/gz8aJdyq42oOJsCAjK1t3MrCaZyIRI5VU+VEOWiSsVgkUrQK84L8t8MypO+Q0q/gDQE3pwmyAa+BfgPVGyUfVRyHi10cmXH+tCjJu2RLVcP4MeV7MjPOHePbmBwVMxfmnjhxL/P3uy2IQUReN2rWX+ODy0nZrTTz7T2NZPCafiP1FHPuQDdrU7xywu0J2DY5LYA1V7kB0RJPU5ThmbBxxY46I6YJ84bi0x7hvQnFHv/JWH7oA4JGh9gg1DgZa/PKJZu+WoCCvC7AI6UFQ5us7G4dTxgXRSLX65zAwWB7o72FZljnz0OYWHxfgjpS6B1h6VwwEibA/wS+XqdTMrYHRBuXUzcdrCj5m7qD3FMEIJW5W92zQslIqlAy92gJVbPv7wrb4PJFLa3jzWzsiJObJmCOQP0OfvjnCViX6EI/lihB+eXDkzCo7VlUe1LKMq8s7NkEYIxHuy5tFdwgIXlHEW9akf/9WsAfPBWLOzcFLBGaLso8rdR2LtQpEVuv42/j/dW+NOs5WJko
 M4e+KN0J
 OgtifOhWqI6zPayfq4H1Mv1zccomTSEYXGDMHxNzrziIyZBwZgXM1QbcsTEmO/KkSFCjihpY4pB8PlyVHFCjsZf1e9lbSrh6kYtYOfNnuqvGZFue0rtSX3RWmfQty3mGADujU1hIkVEL1qzopeZMlByckXkGKmpIiQ5tFUvcBPgZDLgs0Q1TgvvHJlAJronnNcw6wyTjy+w2EqM9lpEQ6BEmmmh8d7A1MTFKTQg4XXlVVZL8NJtnV4GUpWOsWpvPlI+V1vQRGLiwjOuLTfulpnj80rhC8z92nednhPWBHeHWBF7jNuvROlRBbz05Xgy3/+Hx3bOiaX0f8lUL2B35/2IxFN/4AkdkU3XLRd6psBKda4KX2/xnMztSzy21FucTttH7vrX0xT/9At6L2vT+2HzUD9iBrsXkMmNC0w8Pz+rYgmLZ1b7KdAnfLnwtXI4Y1bs+Mwq0x7LbBJkXhxGGaCE3WWs1NzLemNaHobaUhj6lb0IEjb0XATza4cb/SoLxEBBPNXNvYXDrWDgrVz4E/2wqxxxQeJOuI6DYxXFOyTZCKlkrtXhhoE+N9HEqGJCwut1W0/d0NORrMVXWeDEYETu0UgQoWeCjXwhjb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 12:44 PM, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can calling wake_up_interruptible(&log_wait) synchronously from
> devkmsg_unlock() allow a local user to trigger a global wakeup storm on
> log_wait?

Yeah I'll kill this wakeup instead, and then the exclusive waiter and
poll mismatch. Since this lock is only held for format and a basic copy,
there's no reason to trylock it at all.

> [Severity: Medium]
> Does setting FMODE_NOWAIT unconditionally here allow IOCB_NOWAIT writes
> to flush legacy consoles inline?

So? printk() doesn't sleep, it can be called from any context, and
that's what this ends up being. IOCB_NOWAIT is about not waiting for
something, not about how much CPU time the operation is allowed to use.

-- 
Jens Axboe

