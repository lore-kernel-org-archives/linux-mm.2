Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93754606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqyDnlIO
Received: by kanga.kvack.org (Postfix)
	id 4C8B06B00EF; Tue, 15 Dec 2026 06:30:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 42C676B05B1; Tue, 15 Dec 2026 06:30:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31A976B05BE; Tue, 15 Dec 2026 06:30:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 084CB6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:30:59 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9476DA8F5F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:30:58 +0000 (UTC)
X-FDA: 85546000596.18.3B496BA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id ECBF51C0011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:30:56 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JqyDnlIO;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797334257;
	b=4B4V7qiCffD96DLzBw9D9qPhwkxku/xWImRuJzVS8m6eHrHMNJ1KpFIBjPXwj16bPdkOvh
	5gnAWofjMMVlRLCIrr0b6AINNKSjNRebq3x/OeZfI5SIcYAaqbp+v7Lkt20UTsKhfL5Vnf
	/ZC51cFDTDhLBG4w1yldGMBYCD0KOX4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797334257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=dYsEBJG0rrHpBT+TZytTiZ7RbFRkRz9Anjolc7JLQgw=;
	b=09C9akHamgUKTybRfo47H5WKSlxW+ZUYjwdA77BaopJcaU2+eTHxHFoahxJ/QoZa40NPiV
	Wz9XkWdZ6MC3Iq/1ZS67pDL0atKeq1fuRwxL3aTZk7Oxv15f4ac0CskJslOgsVyL0m9i+9
	cstYrsgIiw0o05LX5JDUbaUwVimU7oI=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JqyDnlIO;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5EAB36141B;
	Tue, 15 Dec 2026 11:30:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDF421F01565;
	Tue, 15 Dec 2026 11:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797334256;
	bh=dYsEBJG0rrHpBT+TZytTiZ7RbFRkRz9Anjolc7JLQgw=;
	h=Date:From:To:Subject;
	b=JqyDnlIO0MfL4hdMHFJmiSsv4sGNchwgUPfwIoLLTe49JZBXxqls5TiKldabQgsrL
	 kjy2Fse1Ca/ZJraB7m8qPL4lnhTfMWnB12QjwAJQGIgilVnfM4mpuzooxgsTiMCj7j
	 CLycR0k6tkn3/ewzO7oyVa5dF8cxr2DlcISj1VHrquNFyKhckqxT6lsJf9X8jRUWWs
	 sV7e2Z3UuXEKemBkJFEeWJ2/CSKxT0T5UTv649fPOZiFczid0ENKxRq3V8JKgs8tvl
	 qVZffbdi+xhTbCprQA08GNRrXP8lDu9FNQoIoHpV2byvPJjtSQSmfPsGXTy/sL2KEW
	 QGrk3trT+6uig==
Message-ID: <78c81b25-b867-4825-babe-329090390415@kernel.org>
Date: Tue, 15 Dec 2026 12:30:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
To: "linux-mm@kvack.org" <linux-mm@kvack.org>
Subject: Happy Holidays: we deserve a real break (too good to be true, I know)
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: ECBF51C0011
X-Stat-Signature: jjf7783qds4wizpjxxardfr9jxfs8u15
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797334256-123103
X-HE-Meta: U2FsdGVkX190HEe/H8gy4rsRVNAy9wHi4PdeW0DDShyLqJk5nnU/2zYOvqRdqmzOHMHeKCe6WQgMLDZ97ofI4gtqDG35wrOZZGeEI8RYapY3T4pByHk0ZnTm9+oWPmwGD6zvcxOGK+Qtl3WUChF6n587To0nSW40+OtphuFn6tgH2yRMoo3W8PYasQOD9brsYR9npUwicZDoT9yr/OgSsP2dk2ZgCxGxJeUGntqhuIFSEv/KLDbuwCYbfpuISnIr7bHUzQCEjgxvF2fyeHfNJoo3c70/pAgVBAqL+bn1RdDVTcBaEP3KZwZ4DULCfiXqQoPVViWkw1XvhL70ug30vvR4p5NkHQemdUhgwJ0f3hqpV4xEdkfYxlthHs3CgCb8N4QpXYElTvf14gAOawhLinioxHY6kqmlja3oknUup/7hQRJDqEJQ2zd+VQGyYWNy37ccjNLyoo2bjEIPjpQYRNaLLRL3tTdQyV1QH6N4kymc+GG3/rY36Fwq/qJ67d7yfVVhFv2+iCVxlnBgqCNN2YutF63s4Fkh/SlgxEpeam3oBh1jnBqXEQF075HKiMYZlq4416IvCVC1n4gunKZ07SZpR6/3QBIBR00mr+WBVuTgLuXSu6XjW1kgYol8HuJcjDhPSzy3U+BCtw60MSLA0uEVoUp4OhsLr2+zAqyR4J6VjcvtnMWYoZ924H6EMOW9XaQOBBJN1SsAlBH3/zQl1nSmZjIN0taXZMoWAVU0FZeFRh5MhOOSaznLv5bg123X113EK1W7gG3DlX7/d49Hl/2KGtfQ0DvB5rU3OkjoSpacw1HvPFLDKsf2KnNYe5qaDbHwSAN3nY4YjMlN/d494epFvETh4HAb/BzfbLYb784no82TpLj7Sf/I9JEba/RALVavvjWospQCYjWwSumJb0I8Vn9W58tiBwlWxnkOv14sZpHgB+sXCDSSvKVbFmyuLY30wPiUc+ptZvKlby6
 Z5PFo6he
 zLneanfgFkcN9OsKON8oj1FYVrcfupB3fGQHk1cY2hDRY0ScpCo+2PeZ37wZS3ZveKLRif8U9CDRG9h0NLs9guc9znT7DChoFfwVB5eU4DP371ReulEKd7sCiLkUzTHfRBXXGjemSO562DSjkzPKtYZgBIFp9A2wLDeGN+lRwX5R5wjdzdp4++f70elaSRyLG9tsQTAv2D0HlvxAAWhP4TSxKj4ueX/40+6h1ocAjEAM3gbU/OaG3+JK+PhlSBKVLbg1wQRZChGLSLCMTxCRDGlHjoxm2KAVaICF1maZrgEyei0e38V+Dk6t2tqNLt0lB2ZsZCXyYBpxPqj8NDWr7bKBsqbz7kWeVa9agZN0+ggOUhzQ99FrrdoJOJAb+vEm+BFuEfBB7/D6WXZPyXUTz5HbWYj0bph8xwXvbIBmHMw9+nsTMhnUs8CmBPYhDG2yyG76TuO0O1F+Cg9wpP9v9llJp9h/yhihweVLMwKSgFwdA729whAmTgiYJE3bLzgwd+Nmog3isi+CznwB7t35oYv6bbHJPyMl9uUrOy0Ef7KkpUYvOT3mif1NEkA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everybody,

the holiday season is approaching fast and this cycle was rather crazy. So many
bugs, so many fixes ...

I want to thank everybody helping to fight the fire. I think MM so far is doing
exceptionally well dealing with this AI bug wave, thanks to the exceptional work
from all of you :)

We still have a lot of bugs coming in, but most of them are not that scary and
mostly just fix some low-priority corner cases. And most of them can wait.

It was quite some exhausting work.

We all need a break.

And we all deserve a break.

A real break.

Not a "let's flood people's inbox with new and unimportant stuff so they hate
their life once they return from what was supposed to be a break" break.

Like Linus said [1]

	"In fact, just ignore that LLM noise for the season - just delete it.
	 No need to feel guilty about ignoring it.  The machines will happily
	 repeat it endlessly later anyway, you're not missing anything
	 important.

	[...] the holidays is not "two days around Christmas day". It's two
	_weeks_, for chrissake! [...] nobody should get anything done late
	December and the first few days of January"


Dear contributors: don't send in new and unimportant stuff in the merge window.
The chances are high that it will just get ignored. We don't need RFCs,
features, cleanups, performance improvements during the holiday season. Not even
fixes for low-priority stuff nobody really cares about. Ideally, you won't flood
our inboxes immediately in the beginning of the next year either. ;)

Dear MM maintainers and reviewers: feel free to just ignore unimportant stuff
over the merge window that will fly in at this point until we are back at then
end of they year.

Ideally someone will reply with a simple mail link to this mail saying "we're
closed for everything except urgent stuff during the holiday season, please try
again next year after we had a decent break".

Obviously, there might be high priority stuff. Chances are likely that even that
is not going to get merged before -rc1, but we should likely discuss some
selected ones early so it's ready to be merged soon.

So happy holidays everybody, and thanks again all for your hard work!

[1]
https://lore.kernel.org/lkml/CAHk-=wg+YoaaypJr9FubZPmc2mfMyXKQ3jd1hxu28ZQsH9M5QA@mail.gmail.com/T/#u

-- 
Cheers,

David


