Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CF5D606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzeMAOUw
Received: by kanga.kvack.org (Postfix)
	id 55BF66B05B4; Thu,  3 Dec 2026 10:42:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50C386B05B5; Thu,  3 Dec 2026 10:42:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 422FA6B05BB; Thu,  3 Dec 2026 10:42:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D1B446B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:42:20 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5BAB514078F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:42:20 +0000 (UTC)
X-FDA: 85503088440.09.B5620A5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 76BEA2000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:42:18 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UzeMAOUw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312538;
	b=e/IFvQTZKpGwKWp2wfKE8pZf+AmuiPQKfy6IrDJBl8YW5Wrft+BIG/YbhLVG+OiD0GT3Rj
	NMN5guCz64wvZzRdmXgDoKSZb1JJxO0TlXq2048f1qjpNf8KNOEGEsm+R2fUbq8CeLdW2l
	KqwzXKmXY0B2ZIuAUoPLtgFUR5PUJj0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312538;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=itTSkLcLalQyGmipoM0JUzgZuhb6yWp1EHcsOjB8tZ4=;
	b=2QHxoNDYw/roLkAL3m4WoudbYYMaKBQzicbQsnhxYhTDSdIf7LMpuNCE8ATbUfBv8j+4KN
	498YZxR6cATGYfwzHpoKtTQqTyKQ6U1l+SprCWUbyS04bPiGLQGTYsT0St8gDssYsuSZNY
	kxTJ6gpMvZ+F88RsVtmTkHWQfh4/vIk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UzeMAOUw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A4F3741420;
	Thu,  3 Dec 2026 15:42:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23F421F000C1;
	Thu,  3 Dec 2026 15:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312537;
	bh=itTSkLcLalQyGmipoM0JUzgZuhb6yWp1EHcsOjB8tZ4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UzeMAOUwDKTt9ZwJjpI6E7pOm5qlzhZURHYRGpZ8B1HeF6s2mBv3eXtuTozbxr21+
	 RtNpwpmhOTkFRGaK2aA4bb6QCW3xtHsFkswBYnDON+UGNDkKCfZTEFbWmCiZO8Zxxa
	 7j9q9SeRs3k1fzm4je3wKCa3f33gi4SoktoAu2MgFDmCksT2/hnEWWepHjTPOd38mJ
	 iKrXeTn1YbNWht0AEfBEagn025h0f9wH8KG9h8UJJX7hWW9f7LCAVrLnVAELxHXTUf
	 69fYz/Sud1KVngb07UTpp4ZG+mXHbIHOqWbrKr6IZORml49TXKiPThrAiyzXfin/aK
	 VwyCMdbxFVR6g==
Message-ID: <e5869ab9-b027-43c0-b42e-4ef835bddcfd@kernel.org>
Date: Thu, 3 Dec 2026 16:42:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] selftests/mm: improve memory hotplug test reliability
To: sashiko-reviews@lists.linux.dev,
 Rama Krishna Katta <ramakrishna.katta@arm.com>, osalvador@suse.de,
 shuah@kernel.org
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Annam Sai Manisha <Annam.SaiManisha@arm.com>
References: <20261202204303.2777765-1-ramakrishna.katta@arm.com>
 <sashiko-outbox-248132@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-248132@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 76BEA2000F
X-Stat-Signature: axhwh8h1yfhnuten3d7jp6r97ygnmpdx
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796312538-700615
X-HE-Meta: U2FsdGVkX1/LalT0BDi94FnDNM9Atq9mXh8vflhcoNoqlb/OjKzRBSEAWA3+OGKAmngQPzkbAbEG4WH0YwTMxIJpTXOFr7DUHTLMAqrSS/OuItLUzeTsg6xbpO2YyPXFKDJLcYCx1vNilXRPvBsRBTXF+kQHc6bGpkgYZ3Qe/4XQRFgzhHxV/xE+iNqCDFiabREbD/KC+zqthI19EgvTEKcNSeNmvSVWspQ9qjiGhlocx9IlLk62L+8K+0ExFWbgHuXO1zyQkDc+E3xWwhD4PltIX3IrMFTJZg3MlcsnK03namTD9ngm3CUqp+T+TVPbYDALruxZZpH9U5zq4DyPH1Z+uKkFC8//BWQxe3NZNQGM5xmmoT4BVbi9yFhMLlZZQ8710kwbbGF3A4J81TMODmgHV2THfJhQmETgrHXpQW3Y08SWTJ7Z25YN/rgu2GfUOGqjIMM/ExaJTqC6rFk4ESlqkcysLI1H6PxngBpP2nwOVAbjtMhUFlwxpGVWPWCNRCPgf8HA5EBHBVCoHYZePtgyu5/WAn4/Xfx8g60fz0/5KQdY9zAo5fNSgcfAcjS9FsnoeNqCsVupzoFcLgNElu1CYzxb8PZqXjdK9bQW65ZLpIp1Er15iZf/DGqg9t0L2IH/F0UQGbnvBiPX4f+iLdVLpALRQ82YKzhMV5zqda4UYesrfZJTSef85VO9clhGRS6638O41ow3bsMOvqrSC7Uy1mL6VlbrW+LVW1+GOarMZeDhwa1Yy4Z4sT5h0m/nytUZ8Rda30C/2TDmEANy2L7sIYrqYzyAZQIX8nnoh8pVzFH0iBLOj/U14j2u8X7vqRZtcuQ2ebhepzaAkPeHmtaSpmqCzkPc2v9X+RiiojKfqhmL9bIDXjEzd2BeFgaKRO10qcOUSMlpJgQavG7YRiu9zhKlhwtQShFwkekC5Ox8InSrXLFqI6GHqrdR65poDcWnQLwqG74vwaIKOeK
 KpVgA24N
 BHbbrpKI8SRE2OhSsIAk5CNh2Yfq9i1TqbrOKB9OO1Oj6ZyKfiPULkK6pjUQQXueL28rNT/2T/cN4u3537bDpMi/V/L7VXJ90wIqzJHSQMs04pRYmgvcPTGI4oOolUw9nvNbnaonR+vzn8hXBWLCpHFaSGDHYXfo92+PC81KINOHyQLksvovWOwAzWXwWXIXP1HO2/jCBTpcqfoXHQz10h+TkmEI6M1JaIFy7K9cAEjvCmQFGZFNKuTgcERBnjRAQSk101E7YJHb6sGd6KPJKjZMS467nZaIGtSoRxMUU9hd+RpKHaJyviBwHepi5iNY2hd6J7FAJAQW4TYqV+YNeEtvnwiE4Iar/BIM6o3l4Qh+OvlpEotbp7bc4/WWEfh1FNTyr/HPHcFVV+kSJM8yJPSX+QogMJZ585sARP7jN9EnInNzm34sjI+fhptK5kvw1B53xSdzzuNrQglqMp07KIsVDKUfYgEhTOVx3gWWgk73BHbWFH1uI4lVHe/rOkWfgO71c
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I just released these from embargo early.

On 12/3/26 16:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] selftests/mm: DMA/DMA32 zone restoration failure in
>   restore_memory_block()

Nobody cares IMHO. We could limit it to NORMAL/MOVABLE zone, but I'd just keep
it as is for now until this is actually a problem.

[...]

> [Severity: Medium]
> Does aliasing run_full_test to run_tests break the top-level run_hotplug
> target for out-of-tree builds (O= or KBUILD_OUTPUT=)?
> 
> tools/testing/selftests/Makefile:
>     hotplug:
>     	@for TARGET in $(TARGETS_HOTPLUG); do \
>     		BUILD_TARGET=$$BUILD/$$TARGET;	\
>     		$(MAKE) OUTPUT=$$BUILD_TARGET -C $$TARGET;\
>     	done;
> 
>     run_hotplug: hotplug
>     	@for TARGET in $(TARGETS_HOTPLUG); do \
>     		BUILD_TARGET=$$BUILD/$$TARGET;	\
>     		$(MAKE) OUTPUT=$$BUILD_TARGET -C $$TARGET run_full_test;\
>     	done;
> 
> Unlike the top-level all and run_tests targets, hotplug and run_hotplug do
> not run mkdir -p $$BUILD_TARGET and do not pass SRC_PATH or OBJ_PATH to
> sub-makes.  When building_out_of_srctree is set, lib.mk's run_tests fails
> to stage TEST_PROGS into a missing $(OUTPUT) directory and runs
> INSTALL_INCLUDES with SRC_PATH and OBJ_PATH empty, causing
> INSTALL_INCLUDES to strip only the leading slash from entry_dir, cd to
> $HOME, and attempt to rsync to /.
> 
@Rama, can you look into that if it's real and if we have to do something here?

-- 
Cheers,

David

