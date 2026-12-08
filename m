Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8880F606A33A
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=jqH04QTZ
Received: by kanga.kvack.org (Postfix)
	id 8F8006B05B1; Mon,  7 Dec 2026 21:16:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 881FE6B05B2; Mon,  7 Dec 2026 21:16:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 770166B05B3; Mon,  7 Dec 2026 21:16:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3C5C16B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:16:00 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1CAEE80B77
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:15:59 +0000 (UTC)
X-FDA: 85519200438.15.7ADAF9B
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf08.hostedemail.com (Postfix) with ESMTP id 56B6D160006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:15:57 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="jqH04Q T";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf08.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796696157;
	b=IqK1pC2u922SYSRvXWPQIzsbmnb3VbKKH2chKdlVnFuZBGWK5G8cmGNp/Nx+JsGhAnyUmD
	OZMCpLkW8Uopd906gRnr0DhmnWfFRA9ppjzPupX63npWxsclZVEOVpMAD7ZJDlq5yd+j4m
	xJLdcnsjMoYNRRAu0rPpsdfG/f0yXfQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796696157;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ryPLQ5jxX0RxUos93GhtPoNwsDuKTzT2/2o9tjbmQ/c=;
	b=yi3m8Z9sh6NzqX+Y1Ot0n2lkHt9mB5FP2+Al4xD0E34bhU5yYgfy5TZL8aPbEPdWZShyR3
	WI38mYtggdzpCjH++5Skgf2cfnXBjwIKd/S0vEmyedPl/NW1t7nP1FpdSdTbKrC0UOY+b2
	Dc2U2DRQr3T4rnIDLMaXxt8TBU2o7Cs=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="jqH04Q T";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf08.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=ryPLQ5jxX0RxUos93GhtPoNwsDuKTzT2/2o9tjbmQ/c=; b=jqH04Q
	TZdlQRl4x02MO4llUfHozhoqlTr8hTmOwWEI7jag8wOdK3k9M/d3S+k2nYoeXtqx/X49ZAVMWiwsk
	nFcCW4ohjkrMHnrJrunJaNqIfIIVX/eE52wlNfjeA/33VqU5KFB8k3/5v14aiXkVaHx0v2TX+WBfp
	99PsgfD1P6i6kxTF4KRC7xuu3s/oKJ8Wd1U9cEZlTstbiqKlM6/1FycA5PGRsVHYgwXMYIHQ8cZBg
	peOPYc6mGhWayDJjhBjV1OZzk1rLz+38iOQ+sC6CZnZeXUy7cW6sK3Cqi0Szi39PB0UOSzIRZhq+B
	eNEQ84nukOki0TuksIASAwTbAewg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xakj8-00000003FL2-2AHE;
	Tue, 08 Dec 2026 02:14:46 +0000
Message-ID: <f0cc18ff64a00c5fd305cefcde463811d9f82555.camel@surriel.com>
Subject: Re: [PATCH v3 1/7] bpf: don't let the task iterator reach freed
 tasks
From: Rik van Riel <riel@surriel.com>
To: Chris Mason <mason@kernel.org>, brauner@kernel.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, 	linux-kernel@vger.kernel.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, 
	akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, 	tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, 	yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, 	emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, 	danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net, 
	sched-ext@lists.linux.dev, linux-mm@kvack.org
Date: Mon, 07 Dec 2026 21:14:43 -0500
In-Reply-To: <20261207195925.14861-2-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
	 <20261207195925.14861-2-mason@kernel.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: g3qjakhof1yuhhs9xyxm8r1wsx6nhybs
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 56B6D160006
X-HE-Tag: 1796696157-119134
X-HE-Meta: U2FsdGVkX1/0AjbOOJsYIPi9XthWzQFv4WA+59YTqSDqkwimijkFpGTrS72zU7QNWqvmMLRM92cjuOs6PgvlF/C8iGQb2ugHvfSd83ROOyomieWvLwbJHp0mkl5lmJp5HfI8IlkJwH31H3ePLh2o4UKsqpHiVlRyBdiZZa//WW4PTjF+TN6q+oC6i5lZP2Tg4UgeUdKf9ad+RSsddEG52emlxy+Sobhl4IPWtilEczHrHfeaceTCv/oqLA20d6cWVPayp6KFSdkEKw30U++LKitzxwUiCh9zJ3v5aCb11ntVMeuRd6KwXVGXWm+RgUU4qw+1DIdG5fIwNq6A1K/fRQ7hyq+2kvDUYcnN6ocf2Pvw7+xCj7HTNvxgJHkqzim6pwbndsDa8k2QoTOSM8K5OZAUk7CQkknUwHaLkphskoJ14oQEMCfQs0t2rB5uVCXgVEaq90JZEmTQG53nFCYEc0rilOMtRHyvnPB/1H+DLtNU2RwD+BhaZum0hLUmGLckqGoCeu+UE/JECADp+00MCcbB+uahq8xJe1wJE8NpIrENBfgGSz1Re8hV4lTrDN7M03Z01onbsMElTGhUVVd81wJtHvqmsdLqoY58E+2cjTVylC6kPhi93HL3aJJMsuppHPXVMWV1mDrRYQERP8LFTV/XyoT4+0/gRVlOc3caICYZfjf5SMBxrqtYYYzkZWam/tWYwje4lEShJCxXj7ndPGwPvV/+d8uspTfB0OlV1j2Y7WOweIO3M8bsnoU6UxuOeT+x0lZ7LqJM8Hsb/kpJfAhOBowuOgrLv4xL92DlztcnZBBXbtVhukTo0mLZEjj58u/7zN4gDeKuGgvVt33UXLpzivHhUsNxGj8IqznCEVnGOrq18Ns77UIW2rvu7GHotYiznMNSvUHNiNe/VFjC0fPAORWYvPUUQZ0x6ob+ZG3sOCsBY3yQi9fbFW/EwDAT+oN9+HI0BsF9Nee9KVA
 7xEXInJv
 REWDdYpJR0E0C8wMc/z+vYVfZSW0KlUkURWq5cXoUaDb6b3J+TF9RyFvZiwh8lH+TrN9YrlHyWXj6fmfeQMkg5AnbuemX+oB9j9cRqhrU2GrVJqHulehe2S932itw0HCCHrPLkKfEILa/sqGM+Moz4T+QcKAnfcCjx/9kitiKG3AX46hhH60XcwjKVWmX4UTxhBW9wXnJkqFKGKmS6waMrSk2RI+kwdqkyfxdWa6+Uhif4jTNXs1FM9Haz7+a/OFDpDLhdRvMgCtA5Fp+9qP7M1N9GMxtdpXbpEUE6es6wayj6OwPpL3FVCrCU41YTNkI8xkFBbpToddzI7b73FBa2rtDQ9/pHJNwe4mvgdz+X4a1Fbdqbpc5FG9TQaGJ+ssvES+C1Z/WQiFR6hagnOi+xY0+uKAR1kCrjNn/RnSz+j8OXzX/U+YUyi8i+ATgnkDXBQxBIcappWIp0Uc3Gb5UCLdaswndYbZjo0AjG/3MX1Zsl4ZeWzf0IKhXot1OAsjNvqRp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 16:46 -0500, Chris Mason wrote:
> BPF's open-coded task iterator causes a use-after-free if it starts
> at a
> task that has been reaped.
>=20
> bpf_iter_task_next() follows that task's thread_node. But nobody
> updates
> it once the task is off the thread list, so the next thread may have
> been freed. The same goes for a new task that isn't on the list yet:
> its
> thread_node is a copy of the forking thread's.
>=20
> The fix used here is to return only the threads that the process
> still
> has, or only the task itself if it is still being forked.
>=20
> Fixes: c68a78ffe2cb ("bpf: Introduce task open coded iterator
> kfuncs")
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

