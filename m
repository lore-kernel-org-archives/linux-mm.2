Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB8CD606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 01:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d8wTOdeM
Received: by kanga.kvack.org (Postfix)
	id 0064A6B05B0; Sat, 28 Nov 2026 20:13:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF9556B05B1; Sat, 28 Nov 2026 20:13:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0EFE6B05B2; Sat, 28 Nov 2026 20:13:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7B6E46B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:13:14 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F0C6E807B9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:13:13 +0000 (UTC)
X-FDA: 85486383066.17.AEBDEBE
Received: from mta0.migadu.com (out-47.mta0.migadu.com [91.218.175.47])
	by imf23.hostedemail.com (Postfix) with ESMTP id C15E0140006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:13:11 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=d8wTOdeM;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.47 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795914792;
	b=rj/Gzuj5YMJZ19NOWBPX78meB7seAskWKW/XZnz/U/DG4XxsY+PRIaEqOFxIzDcUQGONKZ
	cXOoiMMdYXfnmcIsJet0ZHymBZreZfKg15scWPi5wUo8QIp/dIkKZ5hsMsIE+DV9JX4kUF
	beq3/YvB0+War/dB2k7522gKUvSIBTM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795914792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FA08FudsSlBvMXS2C5u3gqcxR5w25G1xTlWLqc1T86Y=;
	b=0uRQzzdrmBQ5arushcu6yD7SXj8kg3OhQ5yl9zDOtT1fIruKnFOTyjVNQRyo45UZxZoBJQ
	kOHNzskS5t2rv6SZLxuGQ3ezw4U+QnoQQHo+wu1MVaiyn+D7qiFg/QfZ4DVTLZpf/j/jRv
	jShg+uFh5OnJ6Jjgi4rVC/HFGDz/5wE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=d8wTOdeM;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.47 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=mhma8ZMVPPr+dNRKcO2MwkEVx2tao2QV8hwAmznu09M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795914789; v=1; x=1796519589;
 b=d8wTOdeMLT1dTreRaA8/3QGnX8JAjVgXS2dRo3Y6pYMt5meutnqlX/Or8yxfvTva23rBkWOg
 6XZWpUOgS7zjlBWfh5D4OHRWdXiYlMD9mucJ7yuVs1g/6meGo+LJmFVquUSXvzeILbmfK+34zji
 W3vcHSBb3FmhBNqs2eEO9JYE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c131e3c24af56867;
	Sun, 29 Nov 2026 01:13:09 +0000
X-Mizu-Trace-ID: c131e3c24af56867
X-Migadu-Flow: FLOW_OUT
Message-ID: <2b430f0d-a330-4c90-aecb-170070071bb3@linux.dev>
Date: Sun, 29 Nov 2026 09:13:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 3/4] mm/damon/sysfs: use damon_sysfs_cmd_names in
 state_show()
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev,
 linux-mm@kvack.org, Lian Wang <lianux.mm@gmail.com>
References: <20261128222959.585723-1-sj@kernel.org>
 <20261128222959.585723-4-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128222959.585723-4-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: C15E0140006
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6xgq5jeq159ob6zumt1zeymj7fyy3eo4
X-HE-Tag: 1795914791-663452
X-HE-Meta: U2FsdGVkX1+Dw+taOSjaITHcZ0xuoBt4eG5Onn9ufytdqJSJZwz3c3n+3Od97cfrA4Lsy7myMsLE5nSqMGWnl/ZzCM8IoNRzm4MI4gcko4dFgGHou0v8MrSD+7zDvwRBDlo4XUYC4B5do+4zmpMOnnZ3uIImAdlz0JNtfjCIdJ/RfzdObxE6q9PO0FoYPN9KzeQkBkNaoKi/fVk+xWQ+dQqtVVjB8OOr08HNNR/wlLjHEbOyoEA2LmijvKFgdZCGisi7ULtQpNMeGb0Oq6+ozsgYgYxP25ijhiM4LoTHoBBe1FdOmCrq6fehD7kDmkLJKve00zIaLeOUHcKSMDDCN7tsxPbeBV5dHAyOKhxQsgj9BvTYdOUdjWiTmLyqFifhV3a192AQCWmFaJlIZouaYpxDFpD0AS/eTEtMaxPagRcDgxwiAH3LPvZqWNop53sjdR3SkBIGZYCU7pQRhUkw8dpayh4DlXaAq2qLmOWgcCXGl2gSReuOF4IT7WZyWQqnUSqNjKCmz06hNnIbAJ8zjbgjLgZpGCLBSLP1gCk70KaW7P5mVI3qDyTFO1kbq7iq7+O2VMpbxq+jV4cD3a1c2i2MBKrO6W9Eh8/Y6x1yi1zrf3q8NXvMGCFjra4w6yOn2oifl5O7ieUvEktEFfJGMwIBcoB97O0GwBYPn+8qik0t/uzAc7Dzs2sQzDSsQVk80MivjzYI3u2Ln1R+H04syq6tbIWo5Z1ewWbTsguR/8uStmudpGYAdrW5WAMRkr/I2LbHxwRs5l9eEPPMcXVsRtEvHZjBt8ZbJp0VEi96VykkGzXv9qWa9N0YqCm+Ne8vkfh65wNm8TmwsjjpaJRKzmowruKc5UT8KeVMitHqhRziXlrOb422EPrv8ylgi+sLS2F4ljX8upMq9nE4XFH5aF3IbcELqcSVP9AgZpijRAKkZNJP++9Z/wcLOlpt42ftxQ9E8d4VQDvQM+D8e0Z
 4y0m7vXM
 zLVX/IijTpLc19NDKqGKr921sCPoDWKpm8EoGqdBL284Vr8A/7qMEfh0vHatBl2B3AIyZFi9VfxiEsBOezPTBFsYhT3YEBP6E3dUw6LMWCwq8ZAgEc6mpYBkW6TdVDjNSBuFtyMZ660hf9/EPXc4D6kOEsVJF9LwY0miSQu1IEvDl83hstjE/gsCUWLwuaNBlZdoW1k9HDJfmTJnC9b4xT8yrOqWWZnAxkUzHtchCJkLHIdyHpGAlMKmp3IEsoTZ3nIkZanOCQc6MfEUMPKOnyXjqlfH3KnSyAFeEPcNjtXm3XzIwYOtgwUobnUFVGFGHAgQubNXnjG5sIJ9Mzxovhuh19d8yv2dx8G/V56ZFtUiMEW2At+l2mfJIDDK1D3wXtataSwzyx55FSdeZx4hMqn71fCKkkib7rtHbiAVbedfCQW981OD6WlCZe0ZL9ysqse0pB24tongpAvBgnA223D/rwWLkjwhi5xrjcFPooaIu5trbKwaUY1Uh0JOd4YaDpPzkXQGeAf8+XxEqDivISV4Zzm2Uc3jiF2GdpdsnCs8x465g7Nm4hBU8exCN2mB8oz0NYx/PZju5qZqz/Zp1NDSYKstksMByg20t1SWiH7XNhVDCahfS61RGH+ihwyVna53GIrr4FT5R4Y8HELdhB7qlQF/wPcFy2qmPY/8lhNzu8lI9A0z0Ga8CwUGzDrx1AAAj9Nyc/OyVcdt2z0XxuqoxuaECCRi9nqmUQ4lIamZwZ7npAHPQ8zo0yQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/29 06:29, SJ Park wrote:
> Update kdamond state file read handling function to use
> damon_sysfs_cmd_names instead of damon_sysfs_cmd_strs.
> 
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze


