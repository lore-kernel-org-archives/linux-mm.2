Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8AD6606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 11:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvD6Qid4
Received: by kanga.kvack.org (Postfix)
	id F31B06B05B1; Mon, 30 Nov 2026 06:13:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE2966B05B9; Mon, 30 Nov 2026 06:13:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DFA366B05BA; Mon, 30 Nov 2026 06:13:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AE29C6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:13:05 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 408EE1C4400
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:13:05 +0000 (UTC)
X-FDA: 85491523530.26.5513049
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6E074A0013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:13:03 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cvD6Qid4;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796037183;
	b=6jUIjhMH8ElAuStkOG80CbaiaflSwHic7t+AxUKNMjSFPmO7q69eeMVUbwGs0OGY1jIKWJ
	VPAvUKVxb7qHG2DTGZ3OYCW0QGFNfaqWcU6527Iu0DWYuhPkVt+lrFERMq4zLVYkMRIbhv
	MeEq2FL2rVcgG0HJtN1sm6Prw5m4kCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796037183;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9untXeFUAyaxVsIjLujhhrBwDSA9Laa9Xj/qCA2F84I=;
	b=8O2OQbXi+4jo1g4p2WClZUW21LCZamvvGeNkWLr1xBtO35J6va3V9nrNNodfLNOWUeD1sZ
	dU2e3IRXU8MIazbEIz7zRtAV/1MErIbp9oxop7xEpsi0PzhFJKh9D3ClkBsjK/A+tmS/fd
	Jwl78Gvo/ENm79nYNQjmVZcAumJv++A=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cvD6Qid4;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A03AD411DC;
	Mon, 30 Nov 2026 11:13:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99A151F00926;
	Mon, 30 Nov 2026 11:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796037182;
	bh=9untXeFUAyaxVsIjLujhhrBwDSA9Laa9Xj/qCA2F84I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cvD6Qid4TTpE1+jWpxWD5sGyNXGS2FQCWDiqr31/AOkbNg9Avwr0qCrCvR/6/eLFn
	 9PYTqG40jaQsa2b7ip7f83ofwkgUUVeAiVT1FElAsvln5MoKkDFKmDkrrOeyLdIx0g
	 kzSvcRfBbtTZUNLPgDCMtPPZpU+StNtquILZvJC7aETpezCFDHMzhIlbH9SqGI9Ik0
	 hjyfxfoiq1ByxmxWcFvOPWDCHnJioQYGZ8UmYaqA5zj/FLcYCGj4HWWvLH/CviyETl
	 Vu5bKoGNIX4SYbsH2MFoko2eEyTDyeeyHGhUss0yDlvjqV9KumPMRTzUc6G0bKQWvj
	 o9kG8t66r1tMA==
Message-ID: <8c078bdf-6c85-4dce-b2cc-fa282f1bfe97@kernel.org>
Date: Mon, 30 Nov 2026 12:12:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] selftests/mm: improve memory hotplug test reliability
To: Rama Krishna Katta <ramakrishna.katta@arm.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
Cc: Annam Sai Manisha <Annam.SaiManisha@arm.com>,
 Oscar Salvador <osalvador@suse.de>, Shuah Khan <shuah@kernel.org>,
 linux-cxl@vger.kernel.org
References: <20261129211101.3568096-1-ramakrishna.katta@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261129211101.3568096-1-ramakrishna.katta@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 6E074A0013
X-Rspam-User:
X-Stat-Signature: qfw87maoa1jz83ow5q1akfqxbnaz97ma
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796037183-519280
X-HE-Meta: U2FsdGVkX1+uysqzGHXdoYm9QW3RNTcWKeH+xD3GT21FgaihRqTMormcTbq+qWorYOtreugphTWCv6ktOkWH26zjffWa7/+Hl3dWKNUtvstYou8rpeZiKl2w2ulOKXgqfspZb6bmV1KE4/Ci/rVUDLfMojazVH7WyW6yNAndlTKw+JOFeWBqGI+OA++UrZTK98YzKaSgGhlos0JlsFJ05SUuP894rgS2rIBMaONFgxljWCdmVcSx5QKOsm7vM3UwGvcnIe5gQTU5IyOU+fqodbdaTsgRE7o3AjYubkeikkfZjqWw1WHu+54GirOL7P3DFXGYEA5+0TOo3QANQfZFGb+ZPkQl75c67ycIQDkdxfQe1/6Hw4hJo5lkuGrF4x2q0UyaAhwk8QB9YlygF3OGhIZ6vG7TCqiB21k9WC5eSV/csD1SxgPwfgtrI0N2xkM/+9yc7Iw0NmDv3CgLqGw00qYyJbdbzdwQrulNSIJNi0MBR40hv8djQEWjjOY8FXDVe9KZKds8KxQf8pXImHvOBB7kq6GPVCyLxn1OOj0qTVdqF2bCPrn1nyqDlx5xDFJ+3dyKp4I/W+Nax3zAEmXQu4nlWEvWUD6V8Luxv5yyp2qXEUpxgxx6Ps7owUQ94l9Dz+ckW9H3F7o0kUi7h4ZqdiyAPfnWMzpOBT0ezT+7a9UVg4SolnkIUvuIs9nh4lTZAkFu19wkVlwd+BxWw7lY3EaM1ghQ0l0FlInbttkaKSJtc5smIPah+EF+YRvhCG3ideVHMGuCx5swi1Mflucf9oi/sY0k3aVYZqiNqDWeImRdBWG34xi8x/DwNUAAGHDHycDYg6xNGPZ9MRRA+jI4amd+ZADOXRz1E0pbJOemF11a77vcLePxTfuhCB/5RRoQMlo30qSuPMaKglAlt+cYn9H4/khcjvinokWT1OjkalCn3M100e9tALIPT3uA3+LoV8s0vBttVeriZAaOWUf
 6jYPgdyk
 lFnHm6+Mbd/86C8i/XZ7Tw09d3Uq7XnN4S6VgJGaZPjFgd92QvKBNkP0+k3psTtjXZDEiR4GIGmVqRvRDdBMd2FjBg58movsNdarfK9UgGDEQchenNh10eqddzI0zi0tyRnifOH/vsVl5tHQCPGoxianz39yNzqZahy2GBGIoDn1Ini7CRuiIJeSJSlq6YqqOvQvGRn1uRXC0DzFaq3ZIal+8mclnm7uM4pGVdNDK82N9yoZskVWWAPY0xo1gSjsRsBxs5zGG5G5fj4to/MF1BdYlWi4pmRM3/Xpm92rBDHtAWChWgX6EqR+gOFULmIKspGwdZr0jAcgX+UNzl9U8uwIRgylF05U+lLSvz0lkJRwvpYYVAxiTr30W38r8sPuFRmm7qOQ4qLUJgwnTR9DBMlm0MlFuec4swWBSPGARu+2Ebg9l/7HU4bQzi8f82CEpgsDKibi5sTa3yMbBufGPlhMi357tXWcQ2VLsQS2PL/f0kFgslZDp8F12NrR2pH+QXrxU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 22:11, Rama Krishna Katta wrote:
> The memory hotplug selftest relies on user-supplied parameters and on the
> removable sysfs attribute when selecting memory blocks to exercise. The
> attribute does not guarantee that a block can actually be offlined, which
> makes the test unreliable when blocks contain unmovable allocations.
> 
> Convert the test to KTAP output and select a bounded set of blocks by
> actually attempting to offline them. Limit each offlining attempt to 10
> seconds, online selected blocks into ZONE_MOVABLE, and skip the test when
> no suitable block is found. Exercise notifier error injection when the
> module is available.
> 
> Preserve each selected block's initial online state and restore it at the
> end of the test or when the test exits early. Limit sysfs discovery to
> numeric memory block directories.
> 
> Register the script as a regular kselftest program and make
> run_full_test an alias for the standard runner.
> 
> Example test results on arm64 vs x86:
> x86:
> 
>   TAP version 13
>   # Trying to offline up to 4 memory block(s):
>   # 1 is already offline
>   # Offlining 102 succeeded
>   # Offlining 105 succeeded
>   # Offlining 106 succeeded
>   1..7
>   # Test scope: 4 memory block(s)
>   ok 1 Online memory to ZONE_MOVABLE
>   ok 2 Offline memory
>   ok 3 Offline memory with error injection
>   ok 4 Offline memory
>   ok 5 Reonline memory with error injection
>   ok 6 Reonline memory with error injection to ZONE_MOVABLE
>   ok 7 Restore memory state
>   # Totals: pass:7 fail:0 xfail:0 xpass:0 skip:0 error:0
> 
> arm64 (no suitable memory blocks found):
> 
>   TAP version 13
>   # Trying to offline up to 4 memory block(s):
>   # Selected memory blocks:
>   1..0 # SKIP unable to offline any memory
> 
> The x86 run passes all seven tests, including notifier error injection
> and memory-state restoration. The arm64 run skips because no memory
> block could be selected; it does not exercise the seven test cases.
> 

Yes, thanks, this needed a rewrite.

Given that I was involved in the review off-list:

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

I'd appreciate some more review, although it might be hard to motivate people to
review memhp selftests :)

-- 
Cheers,

David

