Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 991CA606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gv1OJkPG
Received: by kanga.kvack.org (Postfix)
	id A4C136B05B2; Wed,  9 Dec 2026 02:02:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A23196B05B3; Wed,  9 Dec 2026 02:02:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 939AD6B05B4; Wed,  9 Dec 2026 02:02:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 184966B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:02:23 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id AE522A0306
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:02:22 +0000 (UTC)
X-FDA: 85523550924.10.3B436D2
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	by imf12.hostedemail.com (Postfix) with ESMTP id EA5BE40011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:02:20 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Gv1OJkPG;
	spf=pass (imf12.hostedemail.com: domain of 3-_wYawkKCLgYjgacpwfjemmejc.amkjglsv-kkitYai.mpe@flex--aliceryhl.bounces.google.com designates 209.85.128.71 as permitted sender) smtp.mailfrom=3-_wYawkKCLgYjgacpwfjemmejc.amkjglsv-kkitYai.mpe@flex--aliceryhl.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796799741;
	b=ed936wA5LcwGz43N2Y2ouGYqRsci391S1ZGbkZOBjlM/hyIEcJ15/2neJFAB0aexut8K8x
	HDgxv0D66p9HPsCVZiJ1aYQZpGsfDvO55G2aV7h/B8a549js0o1fHOf2655ULaunzZHK2S
	rxF1Vxu1XUBJtDaYtYUqizAd9TdPbFY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796799741;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ppkluE0ZjTKrb+wsQPB4PZMD7ckvMFzHoRxeLBb0doo=;
	b=lZjLy8bDTrPE7pthq/i1kkLj2iSM8yczo8GDaRfS6ccVGuiAaptqq1nCDqeeSYjf2266Hl
	i21wy6No/HD+c4/gxI5ui2RXkADXCXjCCHRaqrITgBDmJf4j5msfyvOQgWtbfC/pTXdnBJ
	Kz1O1ffzam2P2n75g4NiG/jU1y0tSJ0=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Gv1OJkPG;
	spf=pass (imf12.hostedemail.com: domain of 3-_wYawkKCLgYjgacpwfjemmejc.amkjglsv-kkitYai.mpe@flex--aliceryhl.bounces.google.com designates 209.85.128.71 as permitted sender) smtp.mailfrom=3-_wYawkKCLgYjgacpwfjemmejc.amkjglsv-kkitYai.mpe@flex--aliceryhl.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso3561105e9.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 23:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796799739; x=1797404539; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ppkluE0ZjTKrb+wsQPB4PZMD7ckvMFzHoRxeLBb0doo=;
        b=Gv1OJkPGQohpub76rnRCS9aXh6mIZRav8xTM21rui8HfocLpRuBn3dCthlVsPiOncU
         dWrnEfVsAgh/rCfJPzDfqtRJDdOoar9XmhBFr+3OoaxaEsEcEmL0uGXj5VBPYTmFTTPz
         hr2pswlbtIjXitQAZP3bEPAH11FI/6hL1irw1WESQWl7AdCMfC8QMBdnnb2GmkYrLOJS
         DgakRVe/idU7NSPT9xkOESZLc2Q3XxhzT/baZV4Ezul1qVLLvhRw6My39uW7E5s4zkIQ
         jDKvl10BDPzOlDx8krmegtTAoOOxe4FBIKoWnBQYT2gr8r5wtArUD8E4GP4dEsXzBdXM
         oU8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799739; x=1797404539;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ppkluE0ZjTKrb+wsQPB4PZMD7ckvMFzHoRxeLBb0doo=;
        b=onpWvYoD/iuacWnPGoONvYHyN+1zyg6vW0Ccg+p8E0nV3Xigubuoj5ZV33XPV14B8f
         URq23sfCa+nVg2DdPI5yLz/BDWRW6M9U4Lzs4b/aPoh6lyTLEO+d9QHKn50pqmPSVaIj
         hn95hO/6A65Wp6QAvRpoliIVd6kNWlGB41DwnXDeE+riJ7WISBi0FaTqy/dIY0os1jS5
         clKoAae7eSy0dTGTaQWST1cZji7Zgu5S288xF7gjIA+SJAYQtom2TKPKdT5rRYMJnhkH
         EHqKImeWkTsAZwNMTtBO2x3973N8MrJi/jzozj7pUpAjzNguJbxhWn29bWgAi6wjFrAq
         0o5A==
X-Forwarded-Encrypted: i=1; AL+hErH9FMt/0vfp4WJwHoCG1HBkmHI9IYw3+LYv+3kAXkfAJynr4CaZ+0U1bBLT3q9oKa/OwRiUgL6ojg==@kvack.org
X-Gm-Message-State: APuU4Z+Q6JV5kNDi7kyH7aSCyVAbiELj2yq7wDcpyZUldfGkfcSPlsii
	qNs72iryjhce2+C9yxvNqts4E6qXusaqKHYKTuXbE+fStMLQNed368BPANsLbyxyCA3bw9Qn3bf
	b0VJ2Z5/A75KnkjyFDg==
X-Received: from wmbiv9.prod.google.com ([2002:a05:600c:5489:b0:4a1:e925:1a39])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:474e:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bc0ed0c5f6mr31393135e9.11.1796799739039;
 Tue, 08 Dec 2026 23:02:19 -0800 (PST)
Date: Wed,  9 Dec 2026 07:02:15 +0000
In-Reply-To: <20261209061459.361239-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209061459.361239-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209070216.395567-1-aliceryhl@google.com>
Subject: Re: [PATCH v3 1/2] rust: mm: add VmaRef range query helpers
From: Alice Ryhl <aliceryhl@google.com>
To: liujinlong176@163.com
Cc: Alice Ryhl <aliceryhl@google.com>, liam@infradead.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, liujinlong <liujinlong@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: EA5BE40011
X-Rspamd-Server: rspam03
X-Stat-Signature: qxopdxjor7c1en3wf9ijw8wjjgmq7oig
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796799740-170766
X-HE-Meta: U2FsdGVkX18AgUvEIxmKFAEfWPV7rYfoB+0jD2LT5O5QubBPEv04r6uy8R48I86sAd0KaUAjK+EbRJ4gjdVO/6Kkr+hq78exA4MtMNa1fQh46F7Hi16zovamjm2Ipju+V8uC4C9nwQfXYiAaDUtBahuCtDEF275P5uDJr+7Lswkl4kWeReBsq8D4Q8cYau2usTzAKdjQp8ahUefnezJIRB8oy1276mgaW3His6QNh4Qep4RMRi+1vt4eBgtKtf/EVAOs+aBeXPxfcMZvpGkaIMb1a8qp3C78zfU3idXTkYMvan0IwudUPhPT4u0f7zMmoTFfuBbYfdpFMrjT2LR7Nvycnyst6SCnV+DZxv/uoDqK8tAbULfsWuCHh5eEMP0xj3JJfywFKvuAMY/jzP6GFXi6AgbgZ9+cKu2oB3Nw4tflr3aM+5hWVAzn+IMbE9INwOWJmoHN3IEMydp3SuaX+TLrNyb5Ub2MeWEBF8W577LZCv9fZ9Kl37uOzmXcaCUctWsG+lrBDCQXDTKiozn1GpJ2zMcR/p+7Mo49x59Fwi0hqu4Q2VXZhhpD3z0PQQtgLyEyi+3c027iZVAhWjGKU4ixMUxkEg7e+ULMjXHsiGIyjbEXIhy3Ihs2V/d3gFgP/fD7FBr5qokHfm6KtRuM3XP2PYQLeGvR4GJcNai3WgacFq/xmk5y8E4sMXjaWbPtAZD9uZA5Mw7RYOmnFsiub/dNnTRINMEx2NBaS2ZnQZ+PZqOOqCJr9gh9zpR9ohiF7295rMtNqINFYg52q67rM7VQKNO08ci/E12IwXq1/KDqzUkubTx/b2/0+BdEZXX7Ek/aGfRQgtChQbztJqyHzw6hiOEUZ1KU2DvSzYGuItanYxrs8jKvMrHSqXyo83MBeb4HuwOmoXB04t7usnBiVbtXa63HjYYHKJqPgIY1QsJNdCrCAl+b7NOStzogqlzhnBRoLF/EwHedPAxQSQU
 2+0c37Gv
 94QOWLgBf4idix7cVpn5+gKE697AtGubAUt0ucPkSLwwP6iyVKiIaQfnhbRKp9IWCUUB8Te+yPB2a/1I6DpFDOTvR6FtsKuVznmzjiNwTZfM8iIRaZVI2VN4rPIcwclhMdg+6J8rNQpJd8JLrXMVyEVDPowFzS6gs7KKIas4PTHYP73mJonhF0BCTfFuHE8PkdSgA2t0NQAhskVcL4xu/JyGLGVkXiGz7Z3V7DnoQOJgIPdY8Nbmv3fopnEUuZUUANalGLXGXr/0M5h6b49uWOn4cJkPx1SbqLB6pm05pjHD/f4ND8u3GVHDZxjaRXobkRedQLaVLOQFAoZl73ZT1rHHL2GcqvpoNlvbsJ4cmsmOTwUY+0xM/0fw1+rwLArWis9bxlme1igR1U62SvBfnp2Lprkv4R2R5UksLgfQ6DOiHD2a8yRYElUCm75KYfcTN9DwPMytQ8EWDhuA2z1R8ds5NCjVSHdOCC5AoAVDreNR/epk787G+rmrBb8pCbyX9reT5RKZ+X87ZYqyxxiHmTHQWncDgJnkSe3JJNZNo/KjIacXBLbZO3F7OY6M2tOAs4c2bYgCXP38yJfNZ3dI3x5URdtP++2+asTBM2Na/Wk8kQ3PfVAWko0uoAjvUoCXm/4d8J/Lzk73AWjylkKy0Aek5JpNguw6kKOsnbFIiD15ZeedkV0POBxXFW8VUR4TNVEH6jLf6Fd5LzbDyRUxtpuboZqQSQcvNr0oXfvXelGHTieQZ5i4qOwKutolHldUd0/0j8gtHDl6UUgx7N1JAQZBtSvB6d01BqyQZ2S2WuJKsz25qGt0z/K1OWY0ahaN+SChnQ4yjM/l+9jNTbIdDJ8MTcUbd6oLpsCYojaufY8To0hre2pl9iwg1oCtQxwE8aFwQwwh+5ONfT2APzIfwkNaOZFtciUt+5mI2M4q8X3b5hkM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:14:58PM +0800, liujinlong176@163.com wrote:
> From: liujinlong <liujinlong@kylinos.cn>
>
> Add helpers on VmaRef to query the virtual address span and test
> address membership:
>
>   range()               - returns core::ops::Range<usize> covering
>                           [vm_start, vm_end), giving callers access
>                           to all standard Range methods (len(),
>                           contains(), iteration, etc.)
>   contains_range()      - sub-range membership, returns false
>                           on overflow
>   is_page_aligned()     - PAGE_SIZE alignment for one address
>   is_page_aligned_range() - PAGE_SIZE alignment for addr and size
>
> is_page_aligned() and is_page_aligned_range() are associated
> functions rather than methods, since they do not reference any VMA
> state.  They live here instead of a separate utility module to
> keep the page-alignment helpers close to the range-checking code
> that often uses them.
>
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

NACK. This is slop.

For details, see my agent's review below.








We generally don't add public helpers to the `kernel` crate without
in-tree callers. In this series, `range()`, `is_page_aligned()`, and
`is_page_aligned_range()` have no callers at all, and `contains_range()`
only has a single caller in patch 2 (`zap_vma_range()`), which is
already just a two-line check.

For `is_page_aligned()` and `is_page_aligned_range()` in particular,
even if a caller needs page-alignment helpers in the future, they don't
belong as associated functions on `VmaRef` since they don't operate on a
VMA. Page-alignment helpers belong in `kernel::page` (alongside
`PAGE_SIZE`, `PAGE_MASK`, and `page_align()`) or via
`kernel::ptr::Alignment`.

Note also that `VmaRef::size()` is already being added with a real
in-tree user in [1], and `zap_vma_range()` is being updated in [2].

A couple of smaller notes on the code itself in case any of these are
revisited later with actual callers:

> +    /// Return the virtual address range `[vm_start, vm_end)` of this
> +    /// VMA as a [`Range<usize>`], giving callers access to all the
> +    /// standard range methods (`len()`, `contains()`, iteration, etc.).
> +    #[inline]
> +    pub fn range(&self) -> core::ops::Range<usize> {
> +        self.start()..self.end()
> +    }

`rustdoc` warns on `[`Range<usize>`]` because `core::ops::Range` is not
in scope in `rust/kernel/mm/virt.rs`:

  warning: unresolved link to `Range`

> +    /// True if `[addr, addr + size)` lies in `[vm_start, vm_end)`;
> +    /// returns false on overflow.
> +    #[inline]
> +    pub fn contains_range(&self, addr: usize, size: usize) -> bool {
> +        let Some(end) = addr.checked_add(size) else {
> +            return false;
> +        };
> +        self.start() <= addr && end <= self.end()
> +    }

If this is ever added with real callers, it would also be worth
clarifying the `size == 0` edge case (for `addr == self.end()` and
`size == 0`, this returns `true`).

[1] https://lore.kernel.org/r/20261204041727.4021092-4-xinmengs@nvidia.com
[2] https://lore.kernel.org/r/20261130230914.739923-1-tomo@flapping.org

Alice

