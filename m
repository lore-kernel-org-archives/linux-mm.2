Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE55E606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 19:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEsjj8tc
Received: by kanga.kvack.org (Postfix)
	id 67CD56B05B2; Sat, 12 Dec 2026 14:09:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FF6E6B05B3; Sat, 12 Dec 2026 14:09:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C6836B05B4; Sat, 12 Dec 2026 14:09:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 206AD6B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 14:09:08 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A39B71A04C8
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:09:07 +0000 (UTC)
X-FDA: 85536268734.10.8743547
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id C9FC4140003
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:09:05 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fEsjj8tc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797102545;
	b=QlwLILeB4u0beHz2FaTTDVMSQMu07UjdFN84Ftne/82DGqOYJXdFOolRe2gvML6rAGXD0O
	DqVSWLaMQuGcQAV4p/bPp+H48Pu9+2H1CeDdc3aB007cPEe6TFikflYGLwHmJGgkKpek4v
	D0wYaPb9fUhJSiGlE2OPYqo5dc9YXGI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797102545;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1QiL6mk0jXAQVBTrC63v8vYDaXGPdIRjU39pC86teQ0=;
	b=pHpPe8D11lNxp3DF8ZMnFoGF7YqhQqKavAehqYjKUOq2tcfI5a+XMSxYYJCkMHpBEPz69Z
	cwxrIyQaHI42Z/BT6rQnSNdpHwxwCaxr6W60AIRYhvCubetf2JyVW0TiC5BIbVZNB/0KGT
	btcvhdpFUW2J//Dtiiq04dDpbXCLaVk=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fEsjj8tc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 86F1E60D9D;
	Sat, 12 Dec 2026 19:09:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94B261F00936;
	Sat, 12 Dec 2026 19:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797102544;
	bh=1QiL6mk0jXAQVBTrC63v8vYDaXGPdIRjU39pC86teQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fEsjj8tcNS6SmSTdb+Teo3WHVH1RnsP82W4IgaY0VIQaqAQrVIPd71Z71Qq4HDEy7
	 utHxZLnJCnTYqixasLNu03vCaytESWArbiDVI6aB07fsQcoY0N4EETtIdWyrQtiaLh
	 RnmklEe9iK+eM3blK8WmXlyNdsIOM345lahTJes9X9xmMO6oNtl/uzvDS0jb9UzsA/
	 0h0E4kO0AvN7OJnXJNc/azmD/7DFI0BYz6HrOhcYdg7yXBCykP7QjVpQzD4YeQeAg8
	 5Kq7miIDfjAkVQtjAckYXeUK3mAahAXZLO7R3fvI8KroAlOvfoThXSu9kgoNrEdIo5
	 4UTtctW6u52kA==
Message-ID: <sashiko-outbox-265937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] kasan: hw_tags: optimize vrealloc() unpoison
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGllcnJlLUNsw6ltZW50IFRvc2k=?= <ptosi@google.com>, "Andrey
 Ryabinin" <ryabinin.a.a@gmail.com>, "Alexander Potapenko" <glider@google.com>, "Andrey
 Konovalov" <andreyknvl@gmail.com>, "Dmitry Vyukov" <dvyukov@google.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Uladzislau
 Rezki" <urezki@gmail.com>
Cc: "Catalin Marinas" <catalin.marinas@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Jeff
 Xu" <jeffxu@chromium.org>, "Ryan Roberts" <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, linux-mm@kvack.org
In-Reply-To: <20261211-kasan-optim-vrealloc-v1-3-68e5ef371b1c@google.com>
References: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
 <20261211-kasan-optim-vrealloc-v1-3-68e5ef371b1c@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 19:08:58 +0000
X-Stat-Signature: kc7tohgfjdruh3y3cwtb5pxgmmfc6br8
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C9FC4140003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797102545-557194
X-HE-Meta: U2FsdGVkX18WDn5RnunsS36g8ZyNxkBGn4kpwRFRgLImGU6ouvi0PCWPRW2oRs+ybAwUVo7jMzi7L708LU7bPnVamC+fX/VQ60OsRf9VzSHBR1GXEWP3OxMll+D4IXePnRKW6WjL7aiPPFh7j7vb3ULbn8HNeB0tlUNDE7DJ12mIIzi+yVfgHmDT9MMY7Bxz7DBnjS9DG9vgUOMbFs5QHoxHCaqS2j7ltRrX7vNl7AFImQ7P537N/tCeDVrEkAm4X/hWp2KSBJMSPeRjKsLRL6a7//JXeIP6DJHgYz3GRZcWPO++xdFZJQDhS75MggU+uSgOH0sb20d7Rb+HqP9qm3S77aeURKCmaEHmWynVjn6Hwx/j5PxTWInz4aIx6udAKh8X7xQuXejsyxCGR0bcQPuYeRVVeCHafk3Bx599fUIzp7u3pAAZRjcwFRU9Oi++L3tVRU5OyKHqVXaxA2C6fj91vUedkvp8+Z/sujIz08IJuS/znX+vuCU9FoZe8WgDf7rdMmyfxAU7tWhTsTepw2CFfsocISVN8RaozhWxyH9Adzc4I/0mx7SJ09vjoDkUCLOmlABxt08qsQevYy6kzqqUqfs5dRy23DyXOWGuunrZbzbaHC49OdwT6urSkmCQaZJG22LtCNbjKD4Wkq9sMBeY7il/N1NtcHglp8XF1f6cLJqs1TI+RbcPZMqeZWfFOXP0yWi+HbNegNDnbUuudV/MqHr3wJDDEKaW4umjpifxtGOswGIwuIPBVPya83rDbmiyBNei/LxCm4ZJxV/wV/H3Qg3OUYomudmiFv8H3ff4uj4CzXDvO5A9p4F5EzwdRaDhakW2xSfD+SYBN6z++28eO7Umu4/9OFSxXXXcpIezxSGJyIRL1KR5m8lHlxlDqId7+ptSmMNIupzmo+SWZXvJ8y2jdgBdenc+CBSL4WONWdDQc6ZaQy3VLidKfruE3AtLJH7s6Fe8XOLxtZV
 GuZydnoa
 EiiX7RdL2XUlVEw9YowqTbnQcPUC04AJKI0IDK8DkaIY29qWiRZ0gdPBoMz/qiVredtgrSqKJzoG1oqF885ychfDAYAWPHITVA/oTrCc1FnjI6iGt4eBF0X31cjVVQ5reMRebBtyWVItwTb0yJ/jIU+RtA8ITlWmkXvGoucyz0iucZsvD5v+2rohgWUCo+7rp1TG4mKGohZ/PoZ0j5BpTAXK1+df9IbkZPhHReYF655OibArumG3WCogIJHIZYafVDXMrRHED2n9HLvEdOaOKzSdSyy8K5+CS4Jvv3H/g7WhshUx8cCoOnn2pT89sOAzimm1IS3WsxeEdKFgnVYDycZS1CzJuK/WB/uL2Ja2PQmU6B4YQ6EDkOTfRxQwz7G76sfh8et+ZGWSiUtLW1RWXSUyGaMd/h5V2SmVjF+IXpFBKkPhk61tTjzjZw8P+BUX8kk7YOHQN2KesglKKzztjRQI/l/jpZk3L/5s3HOLfgCIEcOA8osCkgcOpbQMfTDX34F5Vgn7/YWA6jI+6Ce/rdFdFVAgXtcSoRXnVj2Yuf2FiGx5zyaaQLERYQbcNtxgz5ueKtP6JZk7nko/6KOqAbcJaCyW5ktR9H0nzOZ64TvA0HAlmnXDTY9LZTDzUOX8SDLDc7y26hg7DLUPzWV7mxWv8KUPCPhOgp0CPx8lsa50EEvQnSeTJ759IR9/ihTuYHhsoquJV7yz5RESet4oqHIppbbywR3f41b4g7xdQqbcQz/jBTQTPcNGg9vDbx+cYgYKoRYP33cCcN1mVrxneIL548aOw7AHioqxpeRjG36ZirfWAqy2s3dA/9Oxjh+JC3iE7Dk4Zcwu1H/AMe8aG+knXKSXsJXbIx3NMCYqwg/8KwEy0z07cwvHCUK/nq8mmtyg5Y27Dj+C4OgM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kasan: hw_tags: __kasan_vrealloc() skips redzone poison on
  huge vmalloc grow
- [Low] kasan: hw_tags: commit message misstates hoisted checks in
  __kasan_vrealloc()
--

commit e93410d5c18f31e1d5f65ac639929616403e2f3c
Author: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

kasan: hw_tags: optimize vrealloc() unpoison

This commit replaces __kasan_unpoison_vmalloc() with kasan_unpoison() on
the grow path of __kasan_vrealloc() and hoists the VM_ALLOC and
KASAN_TAG_KERNEL checks above the shrink/grow branches.

> Hoist the VM_ALLOC and KASAN_TAG_KERNEL checks outside of the if-else
> since kasan_unpoison(), unlike __kasan_unpoison_vmalloc(), does not
> contain those checks and needs to be guarded by them.

[Severity: Low]
Is this description of __kasan_unpoison_vmalloc() accurate?

__kasan_unpoison_vmalloc() only checks the caller-passed flag bits
KASAN_VMALLOC_VM_ALLOC and KASAN_VMALLOC_PROT_NORMAL, and it has no
KASAN_TAG_KERNEL check.

Before this patch, the grow branch passed both flags unconditionally, so
hoisting these checks adds new guards to the grow path rather than
preserving checks from __kasan_unpoison_vmalloc().

> diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
> index 44df8ca4f6249..90c0ece6b4821 100644
> --- a/mm/kasan/hw_tags.c
> +++ b/mm/kasan/hw_tags.c

[ ... ]

> @@ -397,11 +402,7 @@ void __kasan_vrealloc(const void *addr, const struct=
 vm_struct *vm,
>  		old_size =3D round_up(old_size, KASAN_GRANULE_SIZE);
>  		if (new_size <=3D old_size)
>  			return;
> -		__kasan_unpoison_vmalloc(addr + old_size,
> -					 new_size - old_size,
> -					 KASAN_VMALLOC_PROT_NORMAL |
> -					 KASAN_VMALLOC_VM_ALLOC |
> -					 KASAN_VMALLOC_KEEP_TAG);
> +		kasan_unpoison(addr + old_size, new_size - old_size, false);
>  	}
>  }

[Severity: Medium]
Does this skip poisoning the in-page redzone when a huge-mapped vmalloc
allocation grows across a PAGE_SIZE boundary?

On initial allocation, __kasan_unpoison_vmalloc() only poisons the redzone
up to PAGE_SIZE alignment rather than vm->nr_pages << PAGE_SHIFT.

For a blocking kvmalloc() of at least CONT_PTE_SIZE on arm64
(VM_ALLOW_HUGE_VMAP), trailing pages past PAGE_ALIGN(old_size) are
allocated with __GFP_SKIP_KASAN and can retain stale or zero MTE tags
instead of KASAN_TAG_INVALID.

When vrealloc_node_align_noprof() grows such an allocation in-place into
one of those trailing pages, kasan_unpoison() leaves the granules between
round_up(new_size, KASAN_GRANULE_SIZE) and PAGE_ALIGN(new_size)
unpoisoned, letting linear out-of-bounds accesses evade KASAN detection.

Poisoning the trailing redzone up to PAGE_ALIGN(new_size) on grow, or
poisoning all trailing pages at initial allocation, would preserve the
redzone.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-kasan-opti=
m-vrealloc-v1-0-68e5ef371b1c@google.com?part=3D3

