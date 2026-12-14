Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CAB29606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyfl28/l
Received: by kanga.kvack.org (Postfix)
	id DED1C6B00EF; Mon, 14 Dec 2026 13:52:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9E716B05B7; Mon, 14 Dec 2026 13:52:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8C5B6B05B8; Mon, 14 Dec 2026 13:52:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 981FE6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:52:57 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1EBFE1201D3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:52:57 +0000 (UTC)
X-FDA: 85543485594.27.A533907
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 6060380016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:52:55 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="oyfl28/l";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797274375;
	b=lVkupV3oeQmlTdNDJGpqyBjnvhYHGzqRn8tBWDHCddq5ide4oLFp3S7xKGm5nVl5Vt3cgo
	uIOKKN2Wq3R3r7BZElgUdIe5fHhjB4ayWL7xtre3xxDBFVORlLFqD0d7bHWhbM4OB0yaFs
	5JrxMy1paimNS/xF2313h2UrgkQP1I8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797274375;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HrmYH+Jkp7WP3y8IUEu0Fq0PN1Z1SKQXOekwxSxjrGU=;
	b=iDF78DiE2Bmi3muJqLGJwq5FxpJhYtQkLcFo2NAhcqr+fAGIGnA37ooNf6BSGMjPwTnFl/
	TiVYLW1KRajxh7gPFhW8H5+oUXTxDNrwT1YiGmNxHI+muM6CzBcc3n1tQr01WGixcB3f9E
	25y03mqKeNLJntTFwBBtJInEkWM+pnU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="oyfl28/l";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96DBC4410D;
	Mon, 14 Dec 2026 18:52:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5DCD1F01564;
	Mon, 14 Dec 2026 18:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274374;
	bh=HrmYH+Jkp7WP3y8IUEu0Fq0PN1Z1SKQXOekwxSxjrGU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oyfl28/ljgKi01/Mw6NnN/5AdAW4+r1lzPG8jDwQWU2vqFXxahaPS40b+1SrL5I4Y
	 9tfjDydTOoKn06JD0I4Ki21XiSp4Kd5ybObeWCYIL+sjxMbufMGKtdtBbmIg4OGrbA
	 b4DZJspUy5l6lUz/Ask6CB/LUB6nhg01zbebweqXG/tFy9p9qI1Lbyi4pqfdMTQIg7
	 U5gjtobAalNBPSQ1cim10cafzr91Heb/pwi4jokU/sskMycW+CBupRUNgSfBJMNmMs
	 9D+0NSgFcqYiJIbIMY8wn20/EbGVtrVEabl0h9akl3h4xMr9bRky/JuHDu5cbuvDQk
	 2k/T6BpC0B6xA==
Message-ID: <sashiko-outbox-269305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 05/10] mm: tell lockdep about page faults in kernel
 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Jan
 Kara" <jack@suse.cz>
Cc: "Josef Bacik" <josef@toxicpanda.com>, "Chris Mason" <mason@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, x86@kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, "Linus Torvalds" <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:52:53 +0000
X-Rspamd-Queue-Id: 6060380016
X-Stat-Signature: aaxyukgs7tzz135sbdh5175b3g5deoat
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797274375-618966
X-HE-Meta: U2FsdGVkX18qy2w4Pm0gQ+GZbQq/Z7zJqXbUudnmDwO9pu39PpdFSurhoWxA8p/utI9HYUyxj0lDUhgyR1PhN9PNaIVkF8h8nfnFT808bs/DNkna6H1GGZE0WMV6Ju5r+fRVXR6pwmVqTrzq62ljMMUjqTJDlzwk3tyzlf3oPsBRKPHnTd+aFsQGpFfo8eJ9DZ/sGXeC1qld1RlKDzVGB4W0PrQH/HsThRrgHhmxoZ/BiFIC+YRyAO10SQmFVvhX5weV6Dg9EmDI82juxksJYqwkt9LJvUEswIQcPCZnn2X+Ssqc9RKQsC1EiJW0LY9Cy+ZpE+37SG8EM1m3i27UtY+ul54JZG3DNQ0yOalG1T+6wWCRXROc8FEnnFNtC0+DAsGJPxBf2IO0UYCyDAbXCmG+fZP905O0PdbwMqHkOulQ6rixmdFZCM1Fx0U6NHe+7VjTbc5VjKHkYJMkYfURk2QiggbjycEez2wmGuk1PAZhE2IbLtwftWOBtnL7n4efsgH8upM+Rlq+t4o+Aoq7UJ2NnX96neAfxO3e7Kp6I9c410rXADuOYXPKgGWOc4jEZsM6k2/hnFasN32X0mn3331RTlw+a3CybF5N28vRrmm4g8xGZmqsVvJHaj8PL+xbEeO3DrvLj+ihgapk+lfIMuD+liChbhaE+05IpZQT8xvyt1pj0CBk4ZDctUUTAPu7ti8Ufuak8jYmZSp8Z9S2B3LJkkpnZt5Zl4Ux2ydvsiZg9hB2f7WouruaZ83/NAiRxRY3UNM8pZ6cB67uSk3rYUd5bF+J8Sm0yL2VR3Yv0U01VDIHTzzcndSErXyqEBFs3OZ6ofDu5DSDbIEtFtYFpZ0DD6LW7Qn5GHO/O2SLdqN7DIrLv+59M+dyhJf9Kl9Bnje3NUtlEblGTgtxxbp+uL34yLaCG7SyT0oRbqU+jHYJ2D7G7O1D3jQewNAjtHU2zDWGCLTFwOuXkMuJpLl
 ntm0VqIL
 YdBEMKL4ZY44rLevjWWtP9DYDtTq705hcoDAKnIVIr6kBAt1mTFgn1rjHfDtnaqpJN9koMgqhgP5Ims1kQRPC9TsJHklOx4J1LcWMu9kbwHAzr6LVo3/FhRCQxJresdCsyUz4GDlLywpEdyDSEEHm8gVws+QhWMWVa8nz1XTonw80mJaAIU7YNCMTEqlAJ5ul2arhm8tqS3dUlTZB8ZTf/hV5XK2tlS7PzebdCF30gC806gtrwuHfDJRRyTSEJFn5n+qYRe/Lfcjbbh4hg9y1ZKFPHlxzSVGtobMWgS43TGmgs9kE8UXW9+3sEqNA/ml4wMx36OWA3oQInzWehNjf1PTbPN1DVinSjvJtjnPGRT5g8Ax3c+KIi7as6kOIJns4iKrwcZew8WaBTs565gxuOsvttx1mXhiXybaTpkroLol/iwrWZud39HJGjmpfv40XIm0A4UsvJem9INWCP85hc7xj4Pm9GJz9tFmmDrU2tpNau19TFJsKkRuEdyWRchxsWERfOXZrF/txUQ0TtAcGdXRq+vg6INGsar+FH5zOyxDgkPZzKKHGixgBJ3Om70hJLB89/YDBRn0DcBibc2y2F0S374CGp5Ey02tmSfQn8upOB4P5rCIaxf+N+UKOq/5SFFInyc9AgBjIywEqOxDIE5mUGbQ85y2Bp70XP3C2xRUDARLDqY5Q7XIt5zqvFIVQuH+3u4xwE+kahKMQOTMj9An+SxUIPZK6GPWDCQw1U+tt7fr/ETHFF40rELSGoIeCF37T2wDfS5+dGGlya60/YyW3aw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: might_lock_read() runs before search_exception_tables()
  check
- [Low] mm: get_mmap_lock_carefully() skips might_lock_read() when regs
  is NULL
- [Low] mm: arch fault handlers miss might_lock_read() on kernel faults
--

commit a08e750ce21a018937bdbc2143398d50c93367d3
Author: Christian Brauner <brauner@kernel.org>

mm: tell lockdep about page faults in kernel mode

This commit adds a might_lock_read(&mm->mmap_lock) call before
mmap_read_trylock() in get_mmap_lock_carefully() for kernel-mode faults so
lockdep records dependencies against mmap_lock even when the trylock
succeeds.

> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 83b7d3ded0dc7..9cf9706c872b2 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -536,6 +536,10 @@ EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
> =20
>  static inline bool get_mmap_lock_carefully(struct mm_struct *mm, struct =
pt_regs *regs)
>  {
> +	/* A fault in kernel mode sleeps on mmap_lock if the trylock fails. */
> +	if (regs && !user_mode(regs))
> +		might_lock_read(&mm->mmap_lock);
> +
>  	if (likely(mmap_read_trylock(mm)))
>  		return true;

[Severity: Medium]
Can calling might_lock_read(&mm->mmap_lock) before
search_exception_tables(exception_ip(regs)) trigger false lockdep warnings
on unexpected kernel faults?

Non-extable kernel faults return false on trylock failure and never sleep
in mmap_read_lock_killable(), so faulting while holding mmap_lock does not
deadlock.  Because might_lock_read() runs blocking deadlock and wait-context
checks, it can fire a spurious lockdep splat or panic under panic_on_warn.

On 64-bit RISC-V, even recoverable KFENCE guard-page faults enter
handle_page_fault() -> lock_mm_and_find_vma() before reaching no_context()
-> kfence_handle_page_fault().

Guarding might_lock_read() with IS_ENABLED(CONFIG_PROVE_LOCKING) and
search_exception_tables(exception_ip(regs)) would limit it to kernel faults
that can actually sleep on mmap_lock.

[Severity: Low]
Should this also call might_lock_read(&mm->mmap_lock) when regs is NULL?

When regs is NULL, trylock failure skips the exception-table check and
sleeps in mmap_read_lock_killable().  Callers such as
copro_handle_mm_fault() on powerpc and force_user_fault() on sparc32 pass
regs =3D=3D NULL, so lockdep still misses them on the uncontended fast path.

[Severity: Low]
Do the open-coded fault handlers on sparc64, microblaze, and UML need the
same might_lock_read(&mm->mmap_lock) annotation?

All three enable CONFIG_LOCKDEP_SUPPORT without selecting
CONFIG_LOCK_MM_AND_FIND_VMA, so uncontended kernel-mode faults still miss
lockdep tracking in do_sparc64_fault() (arch/sparc/mm/fault_64.c) and
do_page_fault() (arch/microblaze/mm/fault.c).

The same applies to get_mmap_lock_carefully() in arch/um/kernel/trap-mmu.c,
which UML kernel uaccess reaches with is_user set via maybe_map().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-lockd=
ep-nofault-v1-0-0c9180dc78a5@kernel.org?part=3D5

