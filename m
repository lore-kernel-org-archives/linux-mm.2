Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC067606A331
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9T2aLz5
Received: by kanga.kvack.org (Postfix)
	id 71C8E6B0603; Fri, 18 Dec 2026 13:27:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A6326B0614; Fri, 18 Dec 2026 13:27:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5BE646B0615; Fri, 18 Dec 2026 13:27:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 36F076B0603
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:27:47 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9A1E3C0961
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:27:46 +0000 (UTC)
X-FDA: 85557937332.24.9340DFE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0BE058000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:27:44 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N9T2aLz5;
	spf=pass (imf30.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797618465;
	b=tQFRWD3uJKVXFaefnnXLDd/gYoyqrIy5KTmntUwqtOQoDkbi1MW6ms09GqFrdq6zhOHIV5
	KiAsRcq4wrpYIcpI3XzKGvtwntxQYiUYkRpetW4DU8t0TCauxY9D3LtIxeWVA3ha4ATT9m
	xhHJpONV+vWYG12mAkc147V2AKert+Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797618465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8lkrFEo2qPdToFU4i46gQS+sqTVJynl4Daww5u+cWhk=;
	b=dzojnOKVtM5D08ulS8NTShgGPhvCcurbiAYukZesKXRkk453Yvt0qYzpjbA3/7l7uf+26x
	C+vqCVdRy8K/1RasGbldqwtrAj7f7GHfRjNCf33jOLSLCF8hF/ayrhH0bfsAwIunDPWuRm
	4gaOJGIQvQYJwEWuKLiZnbpbnjrS6SQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N9T2aLz5;
	spf=pass (imf30.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7995B612F7;
	Fri, 18 Dec 2026 18:27:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31FBC1F000D9;
	Fri, 18 Dec 2026 18:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618464;
	bh=8lkrFEo2qPdToFU4i46gQS+sqTVJynl4Daww5u+cWhk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N9T2aLz50TkxJl/b29gE6WZb/ESKfQvtm/IqVivvrJcYovSH1buFxx7Ku1xjZFrGB
	 uMo14bRonpMnfbKX1k4cxkXJOO9fPRZvwGTpzUMotBnbM2mmu415Y/F228pcTN8Ey0
	 V5CDJcIL8CP1CwyX+hzGZ3RLJLgp9jnNYeKrrugU48J7VFI//9RbhD0B1VyeJLulH4
	 sbDu94R8XPjFnz4YqnfvMz3gK3tb6OTpu+Y6FMme+EqPg0+Nz9ZCaz2W7u6gfM4mJs
	 JdVgGSCdqqgeNA751ULx257cq0+l6Chi4ODSUWJ6x6lbwAUXeb/jS6ddfnuVLrNs/Q
	 /DwA6n8qGccqw==
Date: Fri, 18 Dec 2026 10:27:43 -0800
From: Kees Cook <kees@kernel.org>
To: Partha Satapathy <partha.satapathy@oracle.com>
Cc: linux-mm@kvack.org, x86@kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	dave.hansen@linux.intel.com, luto@kernel.org, peterz@infradead.org
Subject: Re: Question: can normal mmap placement leave a small grow-down
 stack gap?
Message-ID: <1797502807.8af8a46f8b4c23db@kernel.org>
References: <20260818105655.798233-1-partha.satapathy@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260818105655.798233-1-partha.satapathy@oracle.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 0BE058000C
X-Rspamd-Server: rspam03
X-Stat-Signature: nfd1sf3pfm781dg1a1rm4qtto5hb7pk5
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797618464-135428
X-HE-Meta: U2FsdGVkX1/tv9cFzyDrO4udYe1jhUneKiaHxBUg2vyVnKaILC/24CIRaIsbHGYSGgQRDOiJxIV2G9J534138LUFTMUB4ieX80V1AQwZ+g/nEEADdRAoyVUbYbP9+73M+r9deIaVIj3i8UbJ4hYTPip8VNg5Y/LI8ZXWBPXHyMt12FlibnlaBlXdq4PlHkYxuEsscyzooS+1gMkyrijcJ+I8q/wBcGHsMIPOGBKrTMVUPKwDtHuyF94rgCZ1yJcVXCD9K85wGGDlBtihHErC6x079rptzIdBe/Ixepj1zYoihgdQbhyjmPQrjK2zH5aJ2FgWC/X7PqvI8KdUlQvzGKE8wDFFKy4XvvdfcPS9tOwuA/r7EvhsyFvw/bIDYFYEmVtvPf0v3i9WmVE3VGscMpvpvQ5bWP1Bu/NZEobqex5aHHWIV8uK1i4AE6bPR/PqHe/gqBE0SD04H9jk9PuTm2yuugjoWL9eGSjqEJ9xJua5H8K9IlLEtbAFilEvElLtRBaBWZgEcZ8RgnNS6S7Y3qusvTIpMQaRfyMTOlt34tloZ5twsB9PRjl8NFKiuVW8jz0J84D5dKcFJSYuDQdbCuguwtYfzAqRSALqJQFRoe7+XVZ+Ks363Q0BS/nETGyXgBmaYDABdAVZiEverDoIjHIfE8BRRKf5htIli0btIK0vLQis2kAisX6XfOymybfddgC9rv9TXAHCeWvyx951fVsnPUP3CpRShimFJDrxXr9spJhSM1GoJmxfb5SPLwGlIdBU8QAgvuRUHGyy4btLdNuSx7GeEEfIMz3pkabH3/nPdhH8V7T6446PiabXgZLE4H120nqItqD8GSazjIbGLdA/XBSeuOKo9AlDsVviOa1y0ohO22bBNZglUHXqygKeg1/riVK1wLhq1Ly//TwFfyAI+bZcFNLjBDjxSmZDaO3uyV8FWeJ60gzNCL6RAc6E/X7gGE23VKNfdPy0+6+
 bHmLxR3R
 CoAgHVZ34H8QMidGulsojZPBJnrUKVhvoQu7WgIvOYwypP2Zn7wNKm5ortXp4H4goZAKp3NYkp/U1GkxshqNbrhPVRFoUoiShac++9gqjboP7t2jjdbZLmsfR8wbxreBzMyivBUKmkoXBzdY2PD96ApMtdIurCkc1gmEazx3pkEocIxMQvNF0QumDshOEPQ0IpClU37tUV4L3JnUdz2G2V62TOZHt6QH6YfidNBikbEis706xJwja/9I9iZ7Glam8joUn3AMOt7UGMjjX6fqhvx57I2RPmXQH/Chq/F6Xz/l5xnV7m/M+a/Ll8R5AC3Cf3Xy9Tzy9reeoKCYb6+aFI7SLhLvEZeacnUb/1rwQLnCbFdVplzo6VKrPF+i1B6cavfVEzqwc/hfz6aqc8/Y+TDkBupj8iobckb7CsIZ3VdHCC5nEtozWxRdw/5Q6mUZ3MInEkDMGvXdxjQPZCuJ1zeFH1sBmzODZiA8jALJNJDMcmqsGZPWuvZWfJwdcbGIkVFS7dIzTZs7k7Eo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Aug 18, 2026 at 10:56:55AM +0000, Partha Satapathy wrote:
>   1. With the settings above, should the ordinary mmap(NULL, ...) /
>      get_unmapped_area() path exclude the effective guard-gap region below a
>      VM_GROWSDOWN main-stack VMA?

Yes. The top-down search and its bottom-up fallback both stay below
vm_start_gap(), and an address hint has to, too. v5.15 did the same.

>   2. Are there known mmap-layout, exec, ELF-loader, or personality paths that
>      could produce a library VMA substantially less than the 1 MiB guard gap
>      below [stack] without an explicit fixed mapping or address hint?

I don't know of any, and your addresses look like a fixed mapping to me.
With a 32 MiB stack limit, the top-down search can't go above
0x7ffbfdf00000. That's TASK_SIZE minus the limit, the 16 GiB of stack
randomization, and the guard gap (see mmap_base()). Your librt ends at
0x7ffc2e5fb000, 775 MiB higher. MAP_FIXED, MAP_FIXED_NOREPLACE, and
mremap() with MREMAP_FIXED don't look at the guard gap, so I'd search for
whatever uses one of those.

And yes, that's why the stack can't grow there: expand_downwards() keeps
the guard gap free, too.

>   3. Can you suggest a small self-contained testcase that repeatedly execs a
>      dynamically linked program with RLIMIT_STACK=32 MiB and detects whether
>      normal loader/library mappings can be placed unusually close to [stack]?

This prints the start of [stack] and the end of the mapping below it, for
a new process each time:

  ulimit -s 32768
  while :; do
    awk '/\[stack\]/ { split($1, a, "-"); print a[1], prev }
         { split($1, b, "-"); prev = b[2] }' /proc/self/maps
  done

In 20,000 runs on a v7.3 kernel, the two were never closer than 1.5 GiB.

-Kees

-- 
Kees Cook

