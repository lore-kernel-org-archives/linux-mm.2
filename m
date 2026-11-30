Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0013F606A338
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acNH+qAK
Received: by kanga.kvack.org (Postfix)
	id 2482F6B05B4; Mon, 30 Nov 2026 07:29:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 21F2D6B05BC; Mon, 30 Nov 2026 07:29:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 13AF46B05B4; Mon, 30 Nov 2026 07:29:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A3F096B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:29:52 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CC12F12089D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:29:51 +0000 (UTC)
X-FDA: 85491716982.10.044A97D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id F1B5414000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:29:49 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=acNH+qAK;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796041790;
	b=baehl7DnDTZsuKqz3MWPhMU3W6Qedgmk5Hw9G27OfoNDXjoACRa6nzm6O8bvWeHJPGYn/u
	38C3jGaJowYWsS5zZlXEd+6kUmZbUQVVsVNM4pdC5xkxGJ35MOKRUTTtE6jmI3haW+CFgG
	AnE+1RzQEPBs1svusoue4TozIeZ1Vgc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796041790;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sJHwwRhDmVYSYgqBLE3TNLU3wz+OqiexUiUfd7aubOY=;
	b=4vAsBBomQtXW8heoOMcdCLO3ShfjwVBWlqNFWG3s03eTSKgkcFfLfQeW8bvsml1QIuxEbz
	HoZEEU6ajzgzjFsvCSqUu84j9kqcr19fkVfe9N5PFp+Dv/nL1OvnxUWvjr634GW2ouZab4
	yMDdovpivbvgna4oN9Sn5ihRwrn8ue8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=acNH+qAK;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2BBCF43C12;
	Mon, 30 Nov 2026 12:29:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF041F00897;
	Mon, 30 Nov 2026 12:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041788;
	bh=sJHwwRhDmVYSYgqBLE3TNLU3wz+OqiexUiUfd7aubOY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=acNH+qAKenoh/wSzImK7L9hYFrcHmqGz08K/Ah1+MA1+QKJ+upywcm5gNV2DLUq3i
	 Pk1p2Vh+pXMomuUtMxLKGAl7dMHFZfSeL0oB+oLAhn7rQo7jokwpHWw68KZ3Z6mSMK
	 j/3RYP6yXrKwgLDpSiqxVM1e2HHraEqiMa3q8VyMNUAe4P8ngmw0J+Av3noC2kHVXs
	 3a/YgXO6dWD3WbCH+8YgxUcpHVFaCI3kczWSciQjPGW9IaM3Koc/VgJ6nmsykR3iBT
	 mJGTmFURVxjCkB/YYeITwXcMIFsLPrZye+EdlFVnKIguOWcKGpCCJozkWcRnFvotM2
	 bdk/53KLHLJAQ==
Message-ID: <ec30fd2c-0140-4cf6-bc7e-e65dcb7f8896@kernel.org>
Date: Mon, 30 Nov 2026 13:29:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] fs/proc/task_mmu: write-protect only with ptrace
 attach
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Jan Harkes
 <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu,
 Andrew Morton <akpm@linux-foundation.org>,
 David Rheinsberg <david@readahead.eu>, Hugh Dickins <hughd@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Jann Horn <jannh@google.com>, Alex Shi <alexs@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Pedro Falcato <pfalcato@suse.de>,
 David Rientjes <rientjes@google.com>, Rik van Riel <riel@redhat.com>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, =?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?=
 <mirq-linux@rere.qmqm.pl>, Arnd Bergmann <arnd@arndb.de>,
 Stephen Rothwell <sfr@canb.auug.org.au>,
 Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: codalist@coda.cs.cmu.edu, linux-mm@kvack.org,
 Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-4-e46b2b1eb435@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127-mlock-madvise-mprotect-ai-fixes-v1-4-e46b2b1eb435@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: F1B5414000B
X-Stat-Signature: brd1mcoa36gzcmjuybuntkq9cijrptdw
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796041789-910137
X-HE-Meta: U2FsdGVkX195cJaaRkxFOXdETYXLDRQPdSMpl7z4GI2hBVjRKWxUadSirdFERCpJBJUwukLQYNs4LFflgX3ZCoR+Mf49dd6GJ6Vje5dBZeWxwuvgIyioU+WyiyAb13tgyKXw2NhJYWoxlRlQ82cjhPcA+1Yc3c1j5Hsx8YlcWA1Bil1FS3tgsSX450RxTpgGGNU8QWhv4qulzSTum+cmxUyBMmXK8TuUKXyoGyY2fOSjPb18SYqcKUxQ6jrQIjojSpmwRZSk7lVqL6DaWCOFjhcbWd4rmWKxSYPSG4+dMrhThi+c005MG0KMB+VvFCq0lWRX1X0I1rtEXIVpt1joQoa1SicOW6fuV3Y684gqEim6tH5EBc3o9ZTz1HPiRZHoYHn6fI/doxJA2xHL5/pQqSopyeODFzWldoK9gVTRvDiRfDfFiK71ggSP5wKG9hSLEnlPJPYcI9bbs0C3PWLQdGzIjIHBTY7lC7Bun8Z3vi8CMqSiQy132SgFsv4pvn7Fx9dXHojaU46y7S1Y5aNhf8MVpjSUk70qTfCjl8y+UXhcmW2ffEUu9lt76U5iVLXmJ/rXqAg0uXYF5QVuHgbyKcnYLBtyYRlt/mvbG0b333VDBZ+jPLpUArIL8y5JLUDy3sPo2/Dvq0S+YlYVzeNyspbyfo5MzTgwVOm3BnoYypbjOcdoDzcQtH+Yh0Cw0pTjwhMV2SE6lyHlyczxDrxGml6bnCd4F92E13ZVHYK+y5l77pUmvAEX8LyTooi86FnTiakH8XSXBOPcF6ylOyJbVqReGqYzGoNvmymvjlaJeypkTx23xA+qpeofYAxA8ohd57PlIziVTFAZsd7B8vpQDNkuEVIPuf/koS+MrkM1DPI3dQQf7WshQeccy0R8PQbfxck1/V/3eFOh9RYccklyhyixoXzPfm2KPLlYK82nUafwFV+ptvYRlDd7EURBMZozQ1gtWi7ySHtsPKSs94g
 4R4fGwqr
 y0tfQFgOaYXy7umaLI8d703qBjPDXb4K0zlVzAzvr19fbPwJ/n043AZ+oWQe0HFbxqBk04OuJ6hdXmQeK6Ej1cZyVHMO7SvpEeyP9GFseFrQa2aKzGi4ymexPqnkXiUG3lWIGbPCSNjGbyI0H8XUULejlX0LWSNSEiDbKmuVKLDRkBrNtm3PPrPt5elKTKxptf+C6Z8fsKKX/RX6OTrRbhAaRvv+WIjD+RGAh9I9WFpHafrEZmBVVvGSzB853EMu7RywV0Xf0IyUtnHGrbP1BACgaBsH9k6Kz8iHEhxQIbd3RTuRWO4rJLFu9UZ5+uaVF5iDjBltemtjZTuVQQUI8DsGwoI2r+dM8gQQfGam1O3DvmGXMXm2YxONfTSYvRw92M5+enqtCQ6BwtH7dkohWz5nfNqgawQWw4Cx0WZ5FfAOsl2hM5AtFSgb16VBJT8flyh/7EO6Bykv89IgUUwhJaNCfYIb8HTiAMnx1sL+XYmcUo24YJ5wcKFlhRAXbFR4yWR/BbpeU9VgMePzsWe7ud/JkcUGoLRlcX4tx9QLPlsqMIseLrN5vcDeW0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 20:45, Lorenzo Stoakes (ARM) wrote:
> The abomination known as PM_SCAN_WP_MATCHING, which makes PAGEMAP_SCAN not
> scan but mutate for eldritch uffd-wp purposes, also lacks a permission
> check when scanning the mm of another process.
> 
> It defaults to PTRACE_MODE_READ, which is insufficient for this accursed
> operation.
> 
> Therefore actually check for permissions correctly, and also make sure the
> mm is as expected when doing so.
> 
> As it stands, a task may currently manipulate page tables of the remote
> process, write-protecting uffd-wp marked pages, allocating page tables and
> splitting THP, and invoking MMU notifiers as needed.
> 
> The check is made at the time of the ioctl against its caller, as
> lock_trace() does for other /proc files, rather than at open.
> 
> A tracker which passes READ but not ATTACH on another process now gets
> EACCES for PM_SCAN_WP_MATCHING, whether it opened the pagemap file itself
> or was handed the descriptor.
> 
> Also update the pagemap documentation to reflect the change.
> 
> Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

