Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8AAB4606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aH2iFrhS
Received: by kanga.kvack.org (Postfix)
	id 867076B05B7; Fri,  4 Dec 2026 11:04:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83DCD6B05B9; Fri,  4 Dec 2026 11:04:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 754B56B05BB; Fri,  4 Dec 2026 11:04:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4F10F6B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:04:13 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CF60C1604AA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:04:12 +0000 (UTC)
X-FDA: 85506772344.30.B6312CA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id CEEB640015
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:04:10 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aH2iFrhS;
	spf=pass (imf12.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796400251;
	b=1qpKKQ35x+3AEVWMSzuCaz99AEHOmc6Q1nQlGEEJVvolsLpK9/gZRA//3v8pCBO7XuybtF
	uynkAWhKK6BhWDD/wXped1soU0VS0lYjdr8izHFdgs/Gr4YfUpoPeq+X+uEHCLCRLFP4Qr
	JgbOpilIrcYGu6n4zlb+GkwoA8frHcU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796400251;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mcnANzSrd6qOxvhTVfrMZUrXCmEXOeEbnWEHhB/MG7g=;
	b=fiLdLuL9Luu+3wn9O7oadL4o8Z4RR92V1x4tgEHCmBxTjAZV2awPTIAda1PtM13vuWGdKN
	xYT3h5SADuqHop4MvCM6q94AjRcdxrUFpryZleJpU0XSsGaphbjJVowQ1rA834OAM2ZRLe
	sOgB1PAPahv5c/Q61iB1XDe4SXofGXI=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aH2iFrhS;
	spf=pass (imf12.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 05FD446331
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:04:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFC651F00A02
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:04:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400249;
	bh=mcnANzSrd6qOxvhTVfrMZUrXCmEXOeEbnWEHhB/MG7g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aH2iFrhS6Qh1msJoIylfRItfFkb+iIv3ryG3Li5gHGOd5ElprVYwhi8LZWdO3LhXN
	 ZhHGPMN+CiqyvujK3ZqNkFZ1yPDINztRjeyaJU/Tcv91GO3erut5zQcblWcfbLgMs5
	 2R4a+qzjhox8m0ZuZXtf77hzVsLxhilZ8QSvv1D84acEOj7d50VcYoegfEoRs6Xh88
	 t4Z0ZAXfU3i8yVX015mpuAQcAXdK5Za/Huvq+k0+H3g2xxdp/0QNx5QhT1iiEJ+f1X
	 UyHzxwa6DGDW2ir2fPutrGs/ZJU8TCJlxWDE1GK40x99S+BhWfPHqY7Dwe5iHZOFzp
	 XFYcBT/GCMC8Q==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c51d158acc6so230313566b.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 08:04:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHBtsbv3PpcmWmSwC1svZ5+VUb9P5Xa62oX10Sbmdyb5+1kE3jgE9L+B8POadqa4M5LnQYfGifp8Q==@kvack.org
X-Gm-Message-State: APuU4Z/FYBAB+348TturwbWg/zZReHLcJW+iHIRHL+BWDc4qkcn65mDS
	eQdQnODOAgNzyAXD0pbnwifiQs6jrrQu4TLckcBrvnZ5DblSH/azYigGNahTBORlgn0SYYB2hB/
	hckNCqCWl8ADBu/nJUqEX9MQN/urrkh8=
X-Received: by 2002:a17:906:c141:b0:c4c:b4fe:c9f1 with SMTP id
 a640c23a62f3a-c52624a4b62mr180101466b.35.1796400248719; Fri, 04 Dec 2026
 08:04:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <axLYJ4jGuzVBHqZK@gremlin> <20261204153215.3310837-1-usama.arif@linux.dev>
In-Reply-To: <20261204153215.3310837-1-usama.arif@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 4 Dec 2026 08:03:56 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMNJ8kr1a2H+yF_Wa7GHoZ6vdSCVnc1RPjdD8y2TYgL8A@mail.gmail.com>
X-Gm-Features: Aa3M54pum8_9eS4Ev8QuXAtE-Vo75rnqOd4WriDyd3L7jgHVVSlJWEmbY3HjTCM
Message-ID: <CAO9r8zMNJ8kr1a2H+yF_Wa7GHoZ6vdSCVnc1RPjdD8y2TYgL8A@mail.gmail.com>
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
To: Usama Arif <usama.arif@linux.dev>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, hughd@google.com, 
	david@kernel.org, baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, 
	nphamcs@gmail.com, chengming.zhou@linux.dev, chrisl@kernel.org, 
	kasong@tencent.com, baohua@kernel.org, shikemeng@huaweicloud.com, 
	baoquan.he@linux.dev, youngjun.park@lge.com, alex@ghiti.fr, 
	linux-mm@kvack.org, riel@surriel.com, shakeel.butt@linux.dev, 
	kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev, 
	dgreid@meta.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CEEB640015
X-Rspam-User:
X-Stat-Signature: qk6b9pbjfdzmp5nj9n8jfzncnojwfgie
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796400250-281117
X-HE-Meta: U2FsdGVkX19kdCWr491YNa5F3X8Xiv5X60RlY/3dcwRgFZPNN+mqr79x6JZ109Agv+QTwPaXla5BeshPTeEqxvMWtpbHP71J94SEk3SprDKdY1vPMt//sHrnenhqfXVxVBixb6WSTQyHVBEYwgjnPToX9M9pAhCzMLBUj1JpwqTp42lokm6gl/ehuiLiwyal7wOMuzZz2NLaMiZBP7XYN7MnjW0jg3vcuy/jQDHK5QTAjF8dxCh+6xsjbKXNdejMjRWBf57ucVcGz4ot6q6L4qNgfqMEZRerRC46RQYSYD8H3+ox6XDWSlla1qYuPD/1ZBtSnxqsu0oSAfAPUt5ATvUM++2CYpgHf+JaMqZplTVwwrkbd71YB6sqIAPYSxsp2lm1f/Bpm5JWUhkXsFUkz2Wi8NVR2NXtwu7YYFLtJtNRaAFBeT/wL+CurtF4N04hYx2Q6QNDJvRYMZcZWO+4bVujcsFVVhBtF1ueDa+EPUmSRzdp6pYruo1dhPo5rV5w9KwecRzTYUHRFEJxYUzCiWbjTYm+7dyRevM269f2s+c2sUNdg8RT8ILYydMlII8lV0NbGWNNxQ8PYGY4rXERg52+1hnSPwtt5/h5jJ0UDWZ6rPG3vLCIXaDgDTQYx+UL4yz/u54KESX0MkMH6YB9QlenzQXWwiia8qgBDZQEWV9vLDsbbxZcODg30M+ivhwEhvjelQr1kw8oHSaJ7tdxsWfueqwOYQgpqcEhoJJtHZqFexCBJXP/x0/E4klhddi+Tbm0FMUGhlkiAOpsAK3YcW87hD7RStOes+KZco1N2w37jIzA+lB3Q2blwrr33Bc3rJ+te+e+8S9BJ3QyQfDERFbZJN5Stnybnm1x1aUHoMUQXAtaeNR7EXYISjlS5DqLK9hCsKCcCCqnkZfKvftBc4aDg1zTiLbFG8wIhUc52HhqOyHBbI7f7ILRoYSFifG6CMGa8fafnBAt09qRrrn
 Ryyz3ZI8
 1fg2FUlU1aRWQCe/OIQ+o5Wm4q6Tc4yzIYNc+Al5xz7wylqT4xkAGA9ST3jnar/mgt6+nDGXhhaPhpq/VnQ1gN5u8LS5Mh6DCk1xdg/t0wnMXnM34OAVJcLrYSHE2kApKdXj8IVC0jtkQs5cDocLZLkbTdOptvgGCIS94TFE1MCjWUe40TWOICDxUjzMgIFx1mXXgZwwD4WJanUnP2RzeFwSu9oL5ePPR1H4MOOV2IHA2phRth0Lnxjhz+3g3faj20281n9qWW7AGrn0lVEcLq7ta/0wbrYiTiVZRI/+/a2acymw+wAhyuMyjRAw1IAvMJsl1hb+KlDdjqjsxqMuvldn7UZYj5wNOJtg4AacsKoearw4G9AU0ttbM8ksQ15ont7o85EYFryWG3UkueuoY2x9LQbaVOU1BstMMGcCqIZXM8gBoQ5i9n8SPxNYo7TgaS5wbbqfsjyH0NXOQXR+13enJJppHmm4H52vdlgTxckspIkC/2LUlKuDbizCLMcQPuUtfoIHHbqMpmg0PpvvQVPKOBaaUz1YVRIJb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Yes the patch depends on [1] that introduced swap_entry_synchronous().
>
> David and Andrew, could the patch go on whichever branch [1] went into?
>
> Also this is a slightly broader topic. I always used to send non fixes
> on top of mm-new. Should I still do this?
>
> I see mm-new, but then I also see feature branches in [2] (or is that
> just sub system fixes?). [2] also doesnt have a zswap tree.

Yeah I also wanted to ask at some point which tree/branch will be used
to route zswap (and zsmalloc) changes.

> Sorry if the above was discussed somewhere and I missed it.
>
> Thanks!
> Usama
>
> [1] https://lore.kernel.org/all/20261102144835.304017-1-alex@ghiti.fr/
> [2] https://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git/refs/heads

