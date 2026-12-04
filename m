Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E129606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyv6/qcN
Received: by kanga.kvack.org (Postfix)
	id 35D296B05B4; Fri,  4 Dec 2026 09:02:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BFAC6B05B5; Fri,  4 Dec 2026 09:02:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 160376B05B6; Fri,  4 Dec 2026 09:02:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A0E8D6B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:02:01 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 173CF1403D1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:02:01 +0000 (UTC)
X-FDA: 85506464442.19.2599105
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 709C0140006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:01:59 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gyv6/qcN";
	spf=pass (imf09.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796392919;
	b=ZywBInwuXMZ2c5aegr7X/qdz+HGlHpVcu79SEU4ZQM2TzYbyEZNwCJeTDQeEbOKJBGCaFQ
	569gBWdTX5sOeAL81+unXFC6xabEzQj9nzRLdepjv/6tnphSzd54VBT+iaWh8OJ47HOXiJ
	k2IRbb+aDrg53Q5SQP82W6xnwGOcAv0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796392919;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5NRx/e/jEI9M91VkK9DHKq6dRG/acnSX9QDFd+dSfoI=;
	b=STtp6A1BSUvNoyxJTGDdfqZ3rcddP4oTZSTxO6QblY9B5Ujn/Xtj3vRJmt7Rma2Rd4fcGM
	eLzc2fnpbHmh3g+VeUZeEvwqAxdlzGkQHpHuza22L12Jp3d/1LVJ3ZO6twByjolrFvptEn
	RGxuERHhxrKQPAEnaxupXN5TReH/GaY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gyv6/qcN";
	spf=pass (imf09.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCD0E60CD8;
	Fri,  4 Dec 2026 14:01:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0D61F000C2;
	Fri,  4 Dec 2026 14:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392918;
	bh=5NRx/e/jEI9M91VkK9DHKq6dRG/acnSX9QDFd+dSfoI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=gyv6/qcNWQkh4gGHWL0Tf1n6NtObDubIidvBgfVa6VYD7XvfcJZ/kwb8XoUvpbyHa
	 CjeEc5D8w4o6VXL137FhsCsOY5O/bCgq59slf7kS0Ppxq/j7zlXfrJU2405mY4vwFM
	 xtT1GH61O6tE2pbaBubQ4SOk97sZ4lXWGDCslvyy4AuzwQk9OPUkm2YApCIPi6XdC5
	 XJfW8LPjVBweaw1ToRS1++TEx09OuLS2VCDAaeQcPlB5Kp8WWULij5Ez+tmJkCe73D
	 D7L3zsvdDBq/W3R0tm6zuCwke9aa1+DBVMp6X1BZ3lMQQUhxje7bJfMw0Nh4hyuTlo
	 /1TuptNBAk7iw==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Vitaly Wool <vitaly.wool@konsulko.se>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Gary Guo
 <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Alice
 Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo
 Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>,
 Lorenzo Stoakes
 <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Igor Belousov
 <igor.b@beldev.am>, Vitaly
 Wool <vitaly.wool@konsulko.se>
Subject: Re: [PATCH v3 2/3] block: rust: add `discard_granularity` option to
 `GenDiskBuilder`
In-Reply-To: <20261204114322.243697-1-vitaly.wool@konsulko.se>
References: <FHA1L3XkvQpys1jd3WBYnIx90PNsNAh2SZg5MiiQpj31c5Agu7964PMowq_wrj8ztMcjmpv5E2VYjsx_RK-XVA==@protonmail.internalid>
 <20261204114322.243697-1-vitaly.wool@konsulko.se>
Date: Fri, 04 Dec 2026 15:01:46 +0100
Message-ID: <87qzfx5elx.fsf@t14s.mail-host-address-is-not-set>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 709C0140006
X-Rspam-User:
X-Stat-Signature: 5eupmypgtkm7iaxkqbj69xw767bkxhzd
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796392919-372344
X-HE-Meta: U2FsdGVkX1/oSCCdUndsSsGyuoeMBZc828VIEFVWYPxYLYySuh9tUiRIS5vDqCOy2yiBcSs1EzWaBcYgho44Muwz42xssUxMdMIgFXgkrRiOJ20DnG0im1TbcRPbAifw0JMTGF3csnXQPu69Im57paVkCZavoA1ZrGCLbZBKl3weHXGML8gs73ll9JSD0929lfPZfW3H7xKC4miE+JDHKTw4Ub1A4iV3lNlrwP3wJ1KX/9I8yLoLkZysKD13e1ZGFEjHaE/LJgg1/NMOKhzFOtYdwA1p+kdapuQaD4xEX/1IuUX6v03NL5lKuLQD2ZAoLJ8SIAz7OOSfYK4diI0CgaCSa1PVsRBrg45uByfoKpWgrd5kSQOOLqHh0Dlv//J1lQOrrrHIDQgrI/ovSjcaU2AGVaXRsYgHAvf2WC/UH4AyNbOsE8y+JVIC1dehbiiqb5wWs7CnSAMZn8j67wM2ljJl4IYzxRV81stY7RC1ur8L/bANjssXa8fKdh+/knwdNwlfN7G+FxYujqerl0wN2G6LX5QDQZ9rl/tiWXhe4LZH07jgXIff7RZMf4NP8dKbGnErAM1tmeUXXBhRYry8TwsXYy5TTtYzP1dp5x/pJymP+DI6h7xY1+rrlZwBPTZEDoGL+Orl9nYks2Ha3uhZ5pAYGSsfUain+m/PaeKiiwgB/2vY7TOULiQvPlawD4FQj3uY2Oqf3R3DmU1ofvhUWC0t1XwBCuLcpy3ZeXnaCJ4h6utM1ZlJHJ6Ywyn9T+XRPgYPnoCtszUgQj3yere2KVov6F0ZIdGrsYl6eBevoIhnG6lHZ2qd4qCTvECTzckQDQel9liD6RfU0iC9tYeOOE8Rv5R9iODGwPrmsJF5gGcG3Lcy2eoR93tMPyO7KBRCE2Glg1GV8q/QJQp3HXvL2e6yNz+KonNsNjiNqmMRS3Oyr+DrJZ/Z5EHhltcK3eNpXWtSvap0p7VoSTw2db5
 0plu3h7K
 4XGWIWvorjY30d3Nl9VcPtfzo/ooZrjHZftk4BmNF0NmP3CEHhMETNpBqpTJF6pL4cauDB9TH0ep79CIypihi2a15x90LrzgqbSXDEMHGUwWSZQBpfEFI4/32oj1TfNfX7zouk72WXoi3VB0MpzOQCAuSVZKC5C7HA7SOqKgyRv9zmpIhrGnpwPDc6CexLvPvgodjk3fP491AfJov0o5fE9WY7/dhIMhAdJxZBgikrQsyS6cDCSESVAXToxrqYdheuK2TslmWL0J0xelYkMDUdpIagAjNLWP+d5QY2jMqqKymjtYJmJUN47vWsmiwBlsQQ0Lpy8DOojdJlO1LD0Nq1SwNlNqCSIIwHHU6G54sIY3jiVdE6QeSlTx9tock28jaT5wHsKNAcjHE8UEnF1RqkxWpx/btQlymRjZvPmU10QHaTPxeeUl7b2+0uH9u5hw2kfgc9Ws5RpZhXkd1m6KBUsAPdbG/jD/lHsPQ/VPHQH3EoEBmO5+9rBXq0EtmFH9kPEqgrcKpYbpKwLvFk7qqr1e0yl0Nq8iWfIAU9zTI6pJTYK4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Vitaly Wool" <vitaly.wool@konsulko.se> writes:

> From: Igor Belousov <igor.b@beldev.am>
>
> Allow Rust block drivers to set the discard granularity of their disks.
> It defaults to the physical block size, which is too small for drivers
> that can only deallocate larger units: the block layer splits discards
> larger than the maximum discard size at multiples of the granularity,
> so with a granularity smaller than the driver's unit, a split can fall
> in the middle of a unit that neither part then covers in full.

This change is part of the dependencies for `rufs`[1][2], the Rust UFS
driver [3].

There might be other things you need in that tree.

Best regards,
Andreas Hindborg

[1] https://github.com/SamsungDS/rufs/commit/dbdc0839f0e7eb89a6a203703791a6146827fead
[2] https://github.com/SamsungDS/rufs/commits/rfc/rufs-dependencies
[3] https://lore.kernel.org/r/20260912-rufs-private-v1-1-716db733e655@samsung.com


