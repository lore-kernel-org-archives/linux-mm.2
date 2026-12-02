Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 321E7606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 07:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaXEHqXJ
Received: by kanga.kvack.org (Postfix)
	id EF5B26B05B2; Wed,  2 Dec 2026 02:20:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7D9B6B062D; Wed,  2 Dec 2026 02:20:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D94816B062E; Wed,  2 Dec 2026 02:20:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 77F386B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:20:30 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 203D4A7773
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:20:30 +0000 (UTC)
X-FDA: 85498195020.29.63F034E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 7845520002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:20:28 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HaXEHqXJ;
	spf=pass (imf13.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796196028;
	b=0KEcxEFJrVapY/YfD75iuHqk6F3ikfIDt+pC2LfeBS/Qmh3QSlO2uD3GE0K6QdHOTlCyDg
	Rf3hL6HFFdABCNsdKB00f9k57obPrTETWspijQlhjmiQIpBiXl1KGyluiSzjSkbAW0s8wZ
	407JD5hHclk6PYQLTl9tgB8nu8VrZ9U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796196028;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qKgnjfpYbL9QdXwfuT21mcr5ZH+v65JW2wFw8mUvg54=;
	b=7fEn2g1V915bDasmOnfI2wiMFLUXQwtUwgL7rso7YZkal73nTS0e8Hz+u9xkpdGZH04bTP
	EU7zumc/JQS22MmsxFW1f1pVCFBaopjNIXKA1wbpV1BtjPbtbOWi3szMce4peX9PWlCruY
	SQ8w/OhxS5GsfB8+FgjdCZzqtCMrNpw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HaXEHqXJ;
	spf=pass (imf13.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78D7D43BD6;
	Wed,  2 Dec 2026 07:20:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15D9B1F000C1;
	Wed,  2 Dec 2026 07:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196027;
	bh=qKgnjfpYbL9QdXwfuT21mcr5ZH+v65JW2wFw8mUvg54=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HaXEHqXJwDDWn1pRopg1Ya0Wg/7PqkLqUjz4xhsRVpR2KbLWBE1A+gp0QWqQ4Nzn1
	 wpbv3PCvw/pAxtrqxg5HNx2WfY5Ws3Ry45Xtieu+xfm4mkbnPpJzA4fZnTSSOMDr3Q
	 x6N5ZTxbv4XoLXHhrwWH/Wr0fkq9ENqPQoLbX6zmq8B2jkHLlYT7yLzr4IlciKpEek
	 hYa4eaenX2UGiLZyxM0vG6TbWvt5dwYTsMFffKmMXfsjnVlQNG3yXrOMqbVmi0RfQq
	 H0RZAkfLgnnfRvEHuLsH2X+2YNMFR5IrpQfeQma9xuarXGiUm2lcAGHUojunoyYGOk
	 HjdZQpRooJ2cw==
Date: Wed, 2 Dec 2026 09:20:22 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Norman Herms <dockseed@proton.me>
Cc: "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: mm/memtest: the reserved-region array is reallocated inside the
 range under test
Message-ID: <aw_GtjrB-RI3iZY_@kernel.org>
References: <vMVJLf0yL6RHmJWxcxQ7lNvjqBtYE1RxWk6wBUnmhLH5gDbJc1d_b0q5AA6Nz6VJcnNkIw8gStVV925IyeYEvNYiiIChUiaYhMRao8V8zps=@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <vMVJLf0yL6RHmJWxcxQ7lNvjqBtYE1RxWk6wBUnmhLH5gDbJc1d_b0q5AA6Nz6VJcnNkIw8gStVV925IyeYEvNYiiIChUiaYhMRao8V8zps=@proton.me>
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 7845520002
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: uxqdk1g6tggdbb4tufr3zx44uopamxkj
X-HE-Tag: 1796196028-929784
X-HE-Meta: U2FsdGVkX1/IbZe+T1QdauLpChkJhoW2d8o11oSVkkEtKXtfHk+SqdHVf/dg1fSQw86Wbm7QVV9tmCzsrI2Z9W9joi2rOzbwjdHGx0gXvo+qUNeJdDlYV4y8hY1VVh17TMVbJqG/NBpLoLn/BbrVVHjOxNH7J5rJqlVAM+ut496goExRPYlioCn9M+is5PJIGtJPmc2XXtuAN+l/jleyQlFsR29nJv4rExgJyCXpyAnSbxh6VeT0StKaRNELhgOz5TUdMUjowZtl2AsQZYbB+ykwvxS+tx/azsFS5ew/vdzAG/0cyb1QWk7K67Whwr0yZI6MzMZC58FCRCldXn6IzEckGdrEbemWGySrUfbyj+3Nx+Inz26wV2cmPZkb3x2dtdhxyKiDKujL9uVU5qZf92CNoJHg6SUykEnyoe4ZzNA8yOdSOJoqDMENORAPrQbXnnPwf/sBVb79w4QsVvOMiqP7cduxTTLBBwZn0CPYmYgDsPgI6PbT5B+cF7PtN11fDX0fbwYBhIaAkX9v19s68WahioGTYoXJlvJMmqAw6f9vmgm2n2voIcxzgSc0/hoR4facM8tISiVcXd/UU2DUxaNNg+q4egjewB2vV+qFy65yQXyUDEEfWF3luIZJ9YuQIMPDCrnmZ0mYW8VWMspULsklZpaQ69V29ik79TDWR5SU28X/Qy6IUNCbsfWziZCTV2Toi6BeNY+4frh11oxcuK0XEwrozcr1IWDQMt5ezL1/v0VBaWfFFlvExWcsSdVY3FbBrVtfEjIDA2DM+JkNQcOoVr9P5jA2+z87KILqhtc8opoTgWtIV+vyKefN1W7J5YU1e7OzX2w+buSjdRqAkt29lJ4gnhEMIaxNEwz+nD2ZBm0KBwl+K0/mTxLheaUmnLHonk77z0DPbXaDtPKR5x0LEvbKwDCkwhfsH71GpFiXHLU7RkZq9UMNUJQIrUBM0ZX+Hin4QYWOZUw2lnp
 tRxKbRL7
 ORkeWPCJTRbGbxb2Foq3ziBCr62PFTVvnGcecii7LX5FNnWWHVCN6hCk68jk043MuLfZ9mft//NEe9Ei+wv2vNgqkkyYi4k9f+Uc0yRBak/E0mYGMXaEthPMqi1UPPRSbrx1nQ3IpVJHjlFxjqjVBvem9boQ03oa6MPEtuu7Rmd5Jm+myNh+ymQW+TFzZUZndfi2+kd0dcyOZGm7dTFy4Woz51wHujD+w4ZGegXRSthkQWvdq7yY1o3E8ZDyU0ubdFcW6p+5e6a7+NpKqXw813w2nS3z8hxVH74SmA2FNtHUE21zHdE9Z3ZY56rNehEi2hzKGHu8kE+EjJkv+m9uTA5SPB6BuEFLRbkoO8Mi+elDGiNR/7jXY/QjXV/eG3Igk/XrmiQM54MOpjA0NR9NIyYtfETZ0x7cTjiVRDbX3TFXr0xm/YbZBzQ1SsktVQcZP+N8jTNG82mVSRVJyE8caql4IHnHxT6VhGEgUic9dNbTP+69IvNT7V1CRaCLINBN5/KbJWPjzYgMQ47I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 05:15:28PM +0000, Norman Herms wrote:
> Hi Mike,
> 
> On a board whose DRAM fails one word in every 256 bytes, memtest()
> reserves every failing word on its own, 512 reservations over 1.6 MiB.
> Past the 128 static entries, memblock_double_array() allocates the new
> reserved array from free memory inside the range memtest() is still
> reading back, and the array's own entries then fail the compare:
> another 42 KiB at the top of RAM (0x1bf3c2000-0x1bf3cc800 here, inside
> the tested range 0x60100000-0x1bf3cd040) is reserved as bad, in runs
> of 16 bytes every 24 bytes, the size of struct memblock_region.
> 
> With memtest=4 the next pattern is written over the live array, and
> the board resets during that pattern; we have not separated that from
> a 16 s boot watchdog.
> 
> Coalescing nearby bad words, or reserving only after a range's verify
> pass, would avoid it.

Unfortunately neither of those solve the general case :(

Coalescing only reduces the chance that a reservation will fall onto a bad
region.

Reserving after a pass means that we need to keep the intermediate state
somewhere. If it's static array we may run out of space, if we allocate it
we're back to potentially hitting a bad range.

> Seen on 6.18.54 (arm64, Allwinner A733, 6 GiB); mm/memtest.c is unchanged
> in linux-next.
> 
> Measured on my board by AI agents, analysis with an AI assistant;
> a report, not a Tested-by.
> 
> Norman
> 

-- 
Sincerely yours,
Mike.

