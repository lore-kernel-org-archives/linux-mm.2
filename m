Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 344A1606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 10:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Sg09yh6+
Received: by kanga.kvack.org (Postfix)
	id 458EA6B05B1; Wed, 30 Dec 2026 05:31:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 409C66B05B2; Wed, 30 Dec 2026 05:31:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31F316B05B3; Wed, 30 Dec 2026 05:31:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 07CEC6B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:31:01 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F3A5F40B33
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:31:00 +0000 (UTC)
X-FDA: 85600281480.01.12A8160
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3A74880006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:30:59 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Sg09yh6+;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798626659;
	b=P4QZzwJFO26lApGiijMnVL70D5VpgnLyTmsQoInMB7wPJUZ49UyK6ZLAsSOq7OeudQEwEM
	rOx4fJX8/RTC7sAB6COJEmMidHI58FOYPpWmajcqB2q3BvT5P/1mMYwSafbpHb+v9R9OpF
	wEHNQIwYkZiWcwgfmqj/lZElY6JxFmI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798626659;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YMfCXeLiLa/QEhmvnVNwFw9h65/4SimjxJXRPoRqWKk=;
	b=IQsUDfKIaOmesmPJdIanWYTJ0ubuaMMSW83ZBPzA/eD7u3Z52/44v0/9HNNeciWJRZU2aS
	kVDJttrKY+p3mLmrjROUTuKtVQT+aUPB9w54EEC+awBfUVJlbileZoWJPA9J+VzIni56RE
	3PRwlYWgUyiK3OKrKlXvkjrDmK6EcHg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Sg09yh6+;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66D3E42DCF;
	Wed, 30 Dec 2026 10:30:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04A5F1F000D9;
	Wed, 30 Dec 2026 10:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798626658;
	bh=YMfCXeLiLa/QEhmvnVNwFw9h65/4SimjxJXRPoRqWKk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Sg09yh6+H2c2Q1zPk94BVPCEgHil1TGnLUV+TKKkq5/CZ4tAkOFS7gWMhvUC7tSK1
	 EqCvvuSCxqSXjdetOLWtrkTJO/c2TF2O/e8/gxFvtPewM8OW629OQdUnAzxHQqx9iH
	 KMyE1NYWwHv0HBohxQh1SDwgqF9K6ZvccymiPojU=
Date: Wed, 30 Dec 2026 02:30:57 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: <linux-mm@kvack.org>, Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt
 <shakeel.butt@linux.dev>, Roman Gushchin <guroan@gmail.com>, Muchun Song
 <muchun.song@linux.dev>, regressions@lists.linux.dev, LKML
 <linux-kernel@vger.kernel.org>, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-Id: <20261230023057.7c87a621dae0c664ae272de7@linux-foundation.org>
In-Reply-To: <20261230095927.237372-1-mhocko@kernel.org>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<20261230095927.237372-1-mhocko@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: rijpf8yknid94xqpjdw418ap96pfduwm
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3A74880006
X-Rspamd-Server: rspam07
X-HE-Tag: 1798626659-407710
X-HE-Meta: U2FsdGVkX1+gmmOH1sHDEsfwJlJNdeq3lpaSRcam2OnFQlBH7aaMXOupb2eBsMgABXmYGNi+dkDZqwfApth24U+I1P7vpNxMixVgJzVgtTYe4hLZjv/muS5v1CJORytA46NpMI7rS2/dkySX5MIgMmkdw8R3H5jZAedCrhUh6A+dsr+UWhGGI02HmY5nvHESfVze8pZ0/PbEVKWKEPg5fj5kfqbR9X/464tSzBiknHJfU+uTdN0iIz3iBkHGZyx2By68IvhWwQjUbfakHue6FWm99ruFpqHRtHTlKGVF27BOSGxDTaTuCRx3/kRLQU0ue2somTviTeQn1nIqu+7oiuZA2vCsED6nXiBPMPAtolPyoR9DNznbqy/KieA9ASVUGeV5PCYFazaob6svT1N37gyWOZ1fdKmK0zMChlfKBQZsUQCMOoZdANpWzKzQTo/2LsIuFuW8Fq11X9TIEwKchQTFngRDEsKp2ZggkOIkdDpcuT3X/6g94BvVrA395EGbV2mGlzWDQzq5bkxqiKb61yhX1wqEB8AFOk/pcHhTrXBgQbvMYWtsqsBpvEh2JERUNnJ7lS6Ps0QhgaGMGtfqbypCC7R4iE7KJVeSiMgWBY4Y/7nosymza66lUWMUnmyes7cn8KWYzwSPbnNXyw7qj2uurbELH6KYKlJZ10u293JcWllhSdsD3sGWHSzW+rswhEiUEitbeb3XZ+id3wtnDHdLmO8GzdGv0MtJxgx/XQ18+HlgqWyKpVdxcCXivQE4YQfjKdZAvgDuAwKeOJrlqZtsFmiCDOclXYvaDjd3g9A3XszRYpngmebtHEd9L51mV273/1/fZb/TYI+HU4CW2q5iGVqP89OaQpCkBVPQffetYuw5/VVAlthwrH1jAZl0AYELWKcg/IqZYV1g+Ie4JQsjQXtueHlZoswtsctpI4whqtzM0WZISY5mlvzcDR6ZSPL7+y8AEg45ltPMKdX
 8XE0h7Rn
 ww7J1i1vABXRTSpUPzz/LPcTv+2GHbFA97WtkDiQMj9O1uVDWqy574YH2pc4UM3cXSlAHI16q2E2ZHsmBRgeRsnz0oYd5ahxkGs5KMC2A5dHlWQemu47Myy0a9sN6nQepihbPp2c4t6Z4+zTttmfhmy4Vgs2apKZnWQzSOOjthiwoAArx4dNFgHyMRnvPj9FsKodlohP7BvA8ghWMdhWQ+xxY9ZP1SZtl6pIRSO/vLvRQabq40/tyi0oi7tu3/rZBh19AskViMcEA/r7W0tPSrC/tzHf231YVhDDQ4jHCLg6muqcqg5Eg+bMhJsLI3If/7652APthtrHFYJsZ++kNgV1nUfNB/p/vyMK5l+003f8r0cbsUtVyf+ZYtEi7ZstCGeDeT4odndKt5ksgoH8JI3G42vmECvLSLluxcNcbeJRZGTJ4am570xDgGswRodhO2FYq6VHsFtlr7r+ovX3TBCirPMzQ7fYz8LDDob+fPMm8DvnxvZ8YwbWLU1Z9DZtg3+bQxspbuZ2ThNKukpZbUJXjd0OnXHbzjMC2q/8phkxRqAA28Sl0xDIFXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 10:59:25 +0100 Michal Hocko <mhocko@kernel.org> wrote:

> From: Michal Hocko <mhocko@suse.com>
> 
> Robert has noticed that their arm64 systems with many cpus cache
> excessively and this is especially noticeable with smaller memcgs. This
> causes a bigger discrepancies between memory.current and memory.stat as
> well as cause early OOMs.
> 
> There is no specific reason to cache 64 pages. This turned out to work
> quite well on typical 4kB page size systems. With 64kB pages this is 4MB
> which is a lot even for systems with moderate number of CPUs.
> 
> Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
> current 256kB size so there is no difference on 4kB page size systems.
> Long term we likely want to make this more dynamic.

Converging!

1/3: I'd still prefer to restrict the 256kB change to charge
     caching, for the reasons mentioned earlier.  I also see that
     changing MEMCG_CHARGE_BATCH will alter the behaviour of
     bpf_proactive_reclaim().

2/3: lgtm

3/3: lgtm also.  I like that it also handles the limit writers and
     avoids the unbounded reclaim loop which I was concerned about.

     We can still exhaust the reclaim retries without ever
     acquiring percpu_charge_mutex, or before the queued workers have
     run.

     There's also the possibility that a charge initially fails at
     a child's limit and subsequently fails at an ancestor's limit. 
     We've set drained=true, so we never attempt to drain the
     ancestor's other descendants' stocks.

I'm looking at building on your 2/3 and 3/3 by unconditionally
performing one final drain scan immediately before the last counted
reclaim retry, bypassing percpu_charge_mutex, then waiting for the
outstanding drains with a timeout covering all CPUs.

I'll get something out shortly.

> Cc: stable

stable@...



