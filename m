Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82E1F606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 14:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YUady55W
Received: by kanga.kvack.org (Postfix)
	id A10966B05B4; Sat, 28 Nov 2026 09:30:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C1326B05B5; Sat, 28 Nov 2026 09:30:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D7016B05B6; Sat, 28 Nov 2026 09:30:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 223D36B05B4
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 09:30:28 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AE7A3120680
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:30:27 +0000 (UTC)
X-FDA: 85484763294.01.CEDAC1A
Received: from mta1.migadu.com (out-178.mta1.migadu.com [95.215.58.178])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8FB6AC0012
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:30:25 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YUady55W;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of enze.li@linux.dev designates 95.215.58.178 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795876225;
	b=X4Z2cXbgMFDvd036DT2ef6rX/xGlQPnBT3zItIHZ3vL/XmHxo32ko52jRThYXyy7+oXRDB
	fEDMWFfKbUdiOw72TPYOZnSS5l9VPXfWWmtBZASw1eQv/86mwX5zn8MrxGQfcPa0+cMkET
	TqeaKnnUbFE+O2exIZuoB9ljvpyXS+k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795876225;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vq4q9cwRtuK53vw3iKxhgmryKRcqIdb6rrnEW5KeXZo=;
	b=icVG1E5ugJR4bAIayFfQ+BEURD3XjXjaDwp3V0tFJbw+/Ok674eX4H468CDnLi/fQNJGFK
	UDoy3LKBfxqmHevNhi9zj9nfOJJqXTH76PXz4vGn5JiLDF6JKdOyHtFnVsxgzWeWdxtPPm
	hnyv4GUBhBzNB89yVyPp+rGLrmhsMAo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YUady55W;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of enze.li@linux.dev designates 95.215.58.178 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=de2c8SqCZj1+J8lbc6AZ+V+T6yStst8q4RNxh77dvUs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795876224; v=1; x=1796481024;
 b=YUady55WQ6cZ/ubKTDJkV/pHBaEDVBaqZkrnCRnunmPHapsTyPVD0REJMV3m8YQJQ+PowP1n
 V/zN2g+yLCWCXpPnFsQmgJQMnHqRP8yrfaffc6SrmehRS3b+/Hpf1Pc7xUKtMAfCA425DPuqgtD
 KoVVW2/LbT6SU5Tfb+Amqh98=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 52ed384f59dec9ea;
	Sat, 28 Nov 2026 14:30:22 +0000
X-Mizu-Trace-ID: 52ed384f59dec9ea
X-Migadu-Flow: FLOW_OUT
Message-ID: <506cec51-53e0-4e0e-bae3-b34dd231ce7a@linux.dev>
Date: Sat, 28 Nov 2026 22:30:15 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 17/27] Docs/mm/damon/design: update for report_made
 probe filter type
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>, damon@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-18-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-18-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 8FB6AC0012
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: rzi9rf3pg8akxnps913bgcwf97i74ybn
X-HE-Tag: 1795876225-160643
X-HE-Meta: U2FsdGVkX19sz1NSol0iRXHDo+yaEP+p7M/Ysz+BJ0V2v2fx2drRjD3N7Vra1fWB4L3QQKpCCirusOlfeZaMcluFFexcsQ/eD+937cQYGcBZcL0fNaKh6J5dURsWtAJYkgHhnuS3QjOGPfIPjrrdpw+mEVm3DHyExO74aAP9tq7AfURHa6K8C4DpnY95qkWvcb5wxtnk7LeNeLwZswpnyKJY570+eGg8Ve/aDeH5CC5kia8O0fj5/Afp51LzPVEXqY4E9cIa+dFXIeOOFlGEa0SclYPZNiRhKLCwNK3+Wu4ARBDbdaADMKfxpHGI/vXUaiesbRwoBGn71o1aRxd8CjOOo4lJzi+scJiUGu/Bc76nEyT+QrLVzHhV4nwbt/nl4N45ah68lQw5PZDd8RDYfjdJeK9fhz2hxh/sKA4+5VQ+r95qjTmDnGnNZQJ10xIo7D4kszJq48CAS6zBgsD6RSN6AQN/EQOWuF3qyh8TI/yYf36u2ZylK78qFvGVSNQ531xZleffLyZ6kGBA+BQyr0rIoI0FwKPndfG+VrYt7iT7dv9ffWiZk5L94ydfEsFb8oZDDNvnx7eMjj4UjskhxUw3M/a51/UfQIOzU4AK7buQ43VQGWXkaWWtppa4I7XbD34Yh3SDJPWTLWexarsXpcpteQbR1GnaKDQpuAAilPK7mMEa9AIIeA07EZMaiWovbqNA5/LcDIA06o/EasucBrg/A6c4WVhBVSzlnhe5y0j1WEk/bxJnylKuf0buJ4CYuupPUvm6bCa1zV7OIsUlbvIVtykkQYFGP+OJEbWswtXr70DcEbeDRyZT3uj1NcC+hskr8ObP+NWs/06pLGuz18cneLqgVPHiqPFDNLIk+OiE8FfICcHp4sVC38beL+i/ZRv/2Z01uzu9NFRTdQAmSPiTpeEEiyMmXabXATkeNmWwxfYSt5RsyX9jB1mflTSsflTTLzK9RFG2SJQ8oHC
 L4Eo1Uow
 w/DHJIT0xmGhJuKRaNI7+Do1JglaAagmGbJd1P2TJ4Pu6uE3AyC6bIrJ1pGCf66HpvCyZEA4Ka0BV70wOoUxdVmAhflHm6U6zllrPiU3oUERZED7ay/UuAEuKW6ZYtP2zUY6MQRhMKDvL+IV9ramqdG0nIrZpx3J0kJj7WqBE22HzDgF/eeQI7bxvJy6WvXT87B3FksyZ//QKwSWOOFK3wHj9bDcQ+6M2gTrYlfV6d0v1uGKxhGNR5d7Z7B/hS8We4jkFiQqVCM55NAR7u3LgtuZdQhihOsZkF8iV79xAM5Jtc7qIJrtITNwGC9yrlHMmJbFJBXYteem4D6xowaCEApTl5ZN9Yq6Cu9AAz+SGbBDQBOcGs360rtvZ3kXQS/DSaEzpK/uSqynotaVSgkWdGihATIDBN+nFYGipNuCKWWB+BePxx6T9TD+2cBXi5eZ3AM3n6ifJfMsBTMCEk2m8T3yZ9QmDO3JQAdy7huFlCowJMaLQ5KZi9S6lQGavq3PtlJCLUhvcQtKTyNLOv4h9ed/PWZ/GEUpPuPVphZvvqa4Be+vwJ1uoWATqK5yPK7TLY8hpT8URmhvXRnvlm1xynpaU+KgPK6cIIk6EXhxd8OBkmRlDN9izG/IXAuccyGSy9ozz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/24 23:36, SJ Park wrote:
> Update DAMON design document for the newly added data attribute report
> existence type probe filter.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze


