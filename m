Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70790606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAN3EWG7
Received: by kanga.kvack.org (Postfix)
	id 741776B074F; Thu, 10 Dec 2026 04:03:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F2456B0750; Thu, 10 Dec 2026 04:03:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E0756B0751; Thu, 10 Dec 2026 04:03:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 324C16B074F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:03:18 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B5C991C3EC5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:03:17 +0000 (UTC)
X-FDA: 85527484434.21.7EA9247
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id EF99840011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:03:15 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jAN3EWG7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796893396;
	b=ruMVr5F8iQKa8bAg2yOluKw8Mwym+4B0VC+IQ9kkOv850sFJd7z2VWEwic+g4oMM8FHvKq
	U66e1MWIkD1RzweNgCnrRf4VjJHyUOJobhxtlJHKok+AuqPZlw8iWsKoLUOhN8LioqgJJJ
	mH5459iH2w7m1wj29qpxIQpQsIjgWLQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796893396;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=skENtwr8728C816gJdrFjSdVd8kFU8fMiOIXjUD5V3w=;
	b=Ywx5eq4W4DLJhnLWDQEvlaZARRoVGDKIfjBVAL/RH8LiAs+HW4VSWXkpn/swC1yzFeGCN2
	klZRjmnb81b/Kusy4A24hFRbowEnyeaMLr/j7muyMsfQWB7Bub1H46hSBL5JRZl4C+24bK
	5v6RNhOZz0at8m+tdVRrqoBERHz/Qm8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jAN3EWG7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4AA06140A;
	Thu, 10 Dec 2026 09:03:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338351F00A11;
	Thu, 10 Dec 2026 09:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893394;
	bh=skENtwr8728C816gJdrFjSdVd8kFU8fMiOIXjUD5V3w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jAN3EWG7EchloOPB8EPmpVHJONHlKu/EcIJ+LZXdY41uC5eZKy9Y2CtY+B8RuaqYD
	 DzZMHXoM8n27eDtLLzhOdV+IKSzdFXLOB4Cz/hHTGoSygHs1rTqP90dkHO4WeFJmIZ
	 DGthD0zWA4LWje/Dh7ZYhL0VFgAui1uTbfiogtjyYiqjG6fKl01X3ttrirwp4T5kxn
	 F8tCFXo4iV1DMApeQ0d2YQWY4//omL3uGRieVEysP+T7tY5ZPPI9bGr40EtOapNGN4
	 95sEmcPo/tUWDFBG6cLe9wVM6vWC+gtJ57C698tXE6I8TccugC4oOAZ3G8UGwEmc1+
	 T9sNxojQrtCow==
Message-ID: <d9c6e399-1ab8-47cd-9a43-c7894b1b490c@kernel.org>
Date: Thu, 10 Dec 2026 10:03:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/slub: cap the number of sheaves in each barn
Content-Language: en-US
To: Hao Li <hao.li@linux.dev>, Junseo Lim <zirajs7@gmail.com>
Cc: Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261208140254.6380-1-zirajs7@gmail.com>
 <axggXZKGbHx-nUXi@thinkstation> <axjpX7iENU4Dx_6K@srsys-zirajs>
 <axoo1mM5wfP4HA31@fedora>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <axoo1mM5wfP4HA31@fedora>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EF99840011
X-Stat-Signature: yiopiier7csn6g8qitwyhhqszzgqjzd7
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796893395-624767
X-HE-Meta: U2FsdGVkX1+IT6pYYYHDQafB+5PHSUbG1PJwA1z6LibzOzod2Lqqa+EqRtxPwGZqB9mKgzIh63+OyOsZ+2Qz5WBPdYpO7PcHa1Y24Lki+UY1ghXtvMzlwIDGcmCQK2gRIOhiLc5nFLqg2c16NY7GTQxsF6XshY+7iLCCgb7eft6pEgajncdXYJlHYKVftG6EjO2C6KlfaCWdK+WhwfIbl0seIJtlp+Xy8ElRFjqetiDHrcHPJabIkUVp13UWx70kBbP8eEnGQyRH0uraTSkv4hXsm2xSAAXk9DrQ6KpoFNidIA+9OqxasOeYq2EhHf1UxwEhWXkrhxngvU5IyuBfMIM6HHDsXfjZhvMP4fQ/zHFgzg2mtK44oyVpI63BtXEE6/+rt8D/DTxXUgYdy5xLtRLou7PU0A7+bvFyPqhwm9wqIWME1bG0ORLnkk28ISYxGMQYmxJKmRsfpyqAKiguDcqEZFQkxOSzNB0hFCvkFyL33RLLiJM9NjZC2MMc3NKKXFzqTpcq9aH3BvUir54eWhv0fypWSQFMU88dTPtht+nepP3k64tdr6jnga3g6O961m1n5yZ3ALyzCrdPFWz1MWaP0jmFjN6BZarAFa/j5nc93LizcSsBXNvzRw2AgGAzyNft12t8OHrdAO/mdJUH2whyv6ZI45hpOMn2kQcvPz5FPrKaFd4c9T3GJpRccY6DmNoldCtP1pwMmgvQtSovwOc9KBq4HCDZNtyz+VrpC+0g5ClFPaczGvSQMbUKgVzsU+pESdnHCJ700lib4EkFTDsJ7I/CqyHORNcbm7/tHnFjFBNMXDkoD9fKGzw+vT1Xx0QMjMdA8Iv8dIAVbXd0YKeW8/R+/sVtGPz+QfGKIscZgZj78Cqj6U9sXbaGBnNsAor1c0Fuff5qaHEonnTdrxUm5EpKPZXaKE7TOkMTSFKkk00JUzPpRB2wwXpufARdWrfyJWcQ0V6E3D8O3gm
 dCfLfctS
 EuCcZ+hgdqNN/tAKwn/+FjXuGdnug9CYH+Gs8Fz6TeYe8iJyBsv/Pu5vuXa8tnf72LlWTRGSLEvN/F4UN8booAfouxU/r5ZrS4KDDq1a8eA/mE/V6iynL5CN7SHGOZBDMfzyjT5sjIzUMGonlSnAAEiDcrCzaqC0nlCBS3VYAceaXEQolhX2GfHpua9LiG/pBVhC5qyiZfw8Vv7PwIP4DNetX+MyyELUfwlHd8HC8P5LzIDD8jieefFXUlaEDnJl49vmw9LoRKQR3J36UFbBgZZoNq2/WDhLBLnZE7EIZb1dTrSKodOcC4k7yKSul4WK2vhuIu69AAN6OBv6XPf89BTOkpM5CSYD94FA2RD3BSAtHWFEGZkd2T2N7qYZMA4irSaKgxkwNznqZbzu/ZlNfFAjxmqxorB5fsYLrnu/XBl1Hx73iaUP6I6mdELoziUnatik62yyA+apscd/s102kS5XRznAKtdJ4A8+N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 05:36, Hao Li wrote:
> On Wed, Dec 09, 2026 at 02:40:18PM +0900, Junseo Lim wrote:
>> On Tue, Dec 08, 2026 at 04:00:16PM +0000, Harry Yoo wrote:
> 
> [...]
>> 
>> > IMHO it's enough for barn_put_full/empty_sheaf() to handle this by
>> > racily reading nr_empty/nr_full to solve the problem (just like what
>> > rcu_free_sheaf() does now) or am I missing something?
>> > 
>> 
>> The problem is that the task can be preempted/migrated after the check,
>> and other CPUs can pass the same check concurrently.
> 
> Maybe we could add a MAX_FULL_SHEAVES check inside the critical section of
> barn_put_full_sheaf to keep the full sheaves within the limit. That seems like
> a simple way to limit the full sheaves.

I'd try some approach where we allow full/empty sheaves go over its limit
due to a rare race, but check and enforce if they are over twice that limit,
so that we prevent the adversary workloads, but not pessimize everything
unnecessarily in advance.

> (There is still a corner case though. For example, if the barn happens to be
> empty, one CPU might end up adding a full sheaf via
> __pcs_replace_empty_main->barn_put_full_sheaf due to contention, and another
> CPU could immediately replace the full sheaf with a empty sheaf via
> barn_replace_empty_sheaf. That would increase the empty sheaf count by one and
> leave the full list empty again. If a lot of these sequences happen in
> parallel, the empty sheaves could go over the limit with no hard upper bound,
> even though the number of full sheaves stays within the limit.)
> 
> I feel like empty sheaves have very little memory overhead, so maybe letting
> them go over the limit would be more flexible?

Maybe we could wait if somebody manages to reproduce this scenario.

