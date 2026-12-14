Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C20D4606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 09:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=h8nrQWg0
Received: by kanga.kvack.org (Postfix)
	id 8EA766B05B1; Mon, 14 Dec 2026 04:05:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 89C6A6B05B2; Mon, 14 Dec 2026 04:05:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B2D56B05B7; Mon, 14 Dec 2026 04:05:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 549B46B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:05:27 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3EA261402BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:05:26 +0000 (UTC)
X-FDA: 85542005052.18.F8481EB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 7C9AF1C0018
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:05:24 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=h8nrQWg0;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797239124;
	b=Jh7uifutb1bbm0SzITr/hk8NgOYmYh5gJOUSWrl6BqxoYLdHS/DU8taFD7/INi4g98OaQ7
	RK6Dhf92i/pWgBUaGlfpXA+nyK7J+1X1TYIJ1RiWZLGYIM1h6eX0HeERK8MXJUm82iow8k
	D2z5e3d/1iJ5NkmBhoQfeRT91iyw+eA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797239124;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xiQAu6iIKjOSsfBNA73YFcuqkofo0HN6VMxXKIPaaZA=;
	b=RPWWJusc/2St1th18blA/C2djAv3YQaksZZ8FHKtK5ZQWn7Eb7w6rKpy9rjwPH8l6AwdaP
	s63WvbqRyUYmgNke00n2G/9sqkFzZY/9dVjoTJ2LPwg4/n3rmFNAECnzPtSv+1fqHb1wVE
	l1GpC619FZA598Fvikx7SkjB6Z/YdMQ=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=h8nrQWg0;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 24DD0618F0;
	Mon, 14 Dec 2026 09:05:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9141F00936;
	Mon, 14 Dec 2026 09:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797239122;
	bh=xiQAu6iIKjOSsfBNA73YFcuqkofo0HN6VMxXKIPaaZA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=h8nrQWg0xdEKncdXtRXEFQ46NkiQhk0XFM4ZYq9yPYblriup1aCd0iSqTG2MDcOEr
	 CU1EM+6BqYxoRIlrLLUrioPUXC242xAkB0rLMJFOp40ZbSDLdtes9v2MvBv20Oqon0
	 WfkP8qTNusFd1Sml113nqiFnWhQoj61anS66sM6o=
Date: Mon, 14 Dec 2026 01:05:22 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Uladzislau Rezki <urezki@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>, LKML <linux-kernel@vger.kernel.org>,
 David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Suren
 Baghdasaryan <surenb@google.com>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping
 failure
Message-Id: <20261214010522.1199846f5db546bdb1d50d04@linux-foundation.org>
In-Reply-To: <ax-uUDffJGQwyyB0@milan>
References: <20261213181635.2596444-1-urezki@gmail.com>
	<f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
	<ax9q5EhIm12jEM0_@fedora>
	<7413ccf4-eb42-4d89-80ea-e72a033b82fb@linux.dev>
	<ax-uUDffJGQwyyB0@milan>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 7C9AF1C0018
X-Stat-Signature: pih96zxu3mepj7et7rwihxyip6ebn6xm
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797239124-136148
X-HE-Meta: U2FsdGVkX1+AiLBq8qqpUB1470kEpLMq+tGjvdr4nqlljfoOHTu4ofK2xcjHZGWCZWSscaTl6toxhUKdG4IrzfeF7W7tGV2fDytiifzbKg4me0dJYLzkHy5LWKq1dJykrvmuZUSZ2mkeAEQD48EKlPmjKjbaMLwHMZFu15PO2aTspjr+kt5aJIoswKuLWAZk/mYJqFnHuhGIU/2JRwmiCMpRCPA1ZiU8aDxf6UdfTiREUssTVJbsvzBs4JZRahcG58hLCpd8uPP61vC4V98H7FnFxt6SOuE5NwbzumpvM1TArfhH6qCu8FuLB+cHjMgetsmAeiBgNEpMYQxO60gsZKl7XHf+4gxtgqIiMfkXaQvUjyAcZUuZjp/ljF9Azi80uN5f4V4Kit9IhB+8ytQebyYwdTIe2d8I7OpQQIeFn7er4rtgo1UhidaTkHAS/1ypROx2oI4MvWsdC2sS2qj/638G8LHaGzB+JRArMYkSrhrchKyqcMj2Q8y1SYy/SbFEkSBr0Z4pRTAPy9aEvhtj10+QEf/Tl9WbQBnbPomNIr1RPqQwVXOcZOjeBcFarAuVeflO/2K6yKSUiaSdHxbTvXXOf3varhKipFh7D3NnmGTvm2ATs6K5DZ9+m5CKkVWuQYs6cNa56iLz7CntQPcencL5zVizB+tKlheZJEjsxAP8GD+fSCu/F0NELezFNMsyCujfaGE2ifJyBKA1rTVecZt3Ytg2z7r0Gehod77M9aK+4tL7tsJJOEzUybA3WB9NnuKr5XvGMqLjWgL8NT2vXY1tzXBTshx1zFCI6fwsg10yhaJvUvZXzz32MpYZ+SAuADfBkR+QdYuef92J8+v4zn8SrZSnJmTfn2aHlDob4ewV4FS7HcJQyM7H1e6uxM3J1i+pPjdLJ/g9qFHke4a64eCtgTjyAuUuRv5QfvJQtnta9mFdujTQDgNUyE1kg4ulN0rwqEPhaI+cAct/fTl
 UCUgNgs9
 iMraCinrCIHaRVVqy0bdp3Bmw3YkKobBzSKZr1ejORdA3mGjg2iHBpjJOqh34Btov4aMVxvxcrcuXnZPAMuQaMjo+nO7rd11gbhjwaZpDgFcobF6H7P5cTPsFYz9qBqn4dhzMHWuHc6t3flfroQXYAk3lY5IsGzkbbczd4mOk9zKd1Fa3xeHru90xA+KAG2Rf6Fc47lAje2eFC/GE5HEtW9/PZKhIrVLnJeSZTwn2KMwjrnMUtDlfTpI3k42bhfO6nTFHmREWhKBAmaZBNn8M165BfjO2c0OjMDMHEaIaQVQz9XrZ0yZ5tfs/ORFZjIDcSiZ5EfZxj9MbzZ3yJMoKuMiZAFzZPJUxBGOOfaeoPiH2Ecmojn7vTO57JXu5CpvArJcV7H4x8D14nzK7JzA0QWtdvpYCN0sBS0VQU6XKbGACAe6+u3UltObSaCl/JsHyB+FfrDDayzQthzmMNjji7GYhKqDpuU4r/Dox7GP++fTC03BeNtgP8IbVcudGXQRbzfrmifVOAjOP/OrNcxuy5ViE3ZG4DqIJg+d//KjOlzjmHT4adbQEpoGxfYKTkBCkRmycAVk1qixBgO+ydBMNrGYoesEqeX/fWDyyae691JOHUqc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 09:52:32 +0100 Uladzislau Rezki <urezki@gmail.com> wrote:

> > If that is the case, I think we should add 
> > Close: https://sashiko.dev/#/bug/linux-a99dfd25-ba6c-40a4-94db-2046a2d97d70
> > 
> > Reviewed-by: Hao Ge <hao.ge@linux.dev>
> > 
> Could you please update the patch with Closes? Or should i resend?

Done, thanks.

