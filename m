Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96828606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 23:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftgTKaSW
Received: by kanga.kvack.org (Postfix)
	id 8129F6B05B1; Sun, 13 Dec 2026 18:40:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7EA4F6B05B2; Sun, 13 Dec 2026 18:40:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 727996B05B3; Sun, 13 Dec 2026 18:40:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 44ED46B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:40:49 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id AE7E7A01DA
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:40:48 +0000 (UTC)
X-FDA: 85540582176.03.4ECB60C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 178F1140004
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:40:46 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ftgTKaSW;
	spf=pass (imf09.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797205247;
	b=fNKSadjKmXwCmMODquX/KEJw/InrmHZCApxU5IaxGLiAlSiK+7E7KTPhWfE4KV5+o9VBKd
	vBVOYHP6J0xp2Nyc2smpI/6SzbIWoj6CLIZGIkgNuyaKHCIJgcu/THr21MUFXzwaM9cjz+
	xZHxBMDewyIYoNfrQVst7ultuVoEsHQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797205247;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qbv2tfW1G9WiBS3azGjNn7ryZAKW/t6KF78B5Rig4P4=;
	b=gSzzbldowLL40+Hp3xvhyFKCGnpsSgNiawWTPxrZcpxlYHDpi2Z+dFQD36qnwKjTahBIe7
	QwhrqFdYNaKCmSQ4lI2oVW/jXHOqGIlr+cdw9nAoyWC/usslcAHEKdFOKRnpYMJuSICgob
	oaPUJJa+bi8KoKYm9lH3VOntwXZHRJE=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ftgTKaSW;
	spf=pass (imf09.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 876CA60416;
	Sun, 13 Dec 2026 23:40:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 080701F00936;
	Sun, 13 Dec 2026 23:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205246;
	bh=Qbv2tfW1G9WiBS3azGjNn7ryZAKW/t6KF78B5Rig4P4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ftgTKaSW7S8FKjHoyV29vYG4kuSonB2s1L1Cp2jyYKKwCRykwPQ0tIo2WDLDNrP+V
	 wM9WMngih4ztEb+/Cg5R3uOMOQA85BeCGM46hdhYQg85JqRUHMEfMCJkqP2aTKmEjS
	 ODu+VbsSntdmHhqW3IEZhAgHvUHfCkonGaj6cXeZvgo26/6XtXGU9uHKiTnj9JJ+H7
	 rMXeUh66cbDge6C6LVy4KU/dQS7cLdTu3KsxDK7NcWsgL04JXQZm5/m40JgJV+NxMH
	 qWlTTTl+WBLbn+nMXuXxIIZBHxqR63Eo3Nr6GvBjHmi/k2MAQXME9ywD8yDudoD0Uz
	 +/lpilmqE5u2w==
Content-Type: multipart/mixed; boundary="===============3774244116261275541=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <d22d01bdbc84621ad44b3099e986ab8b7073c8a5bab5998ad089c6862fdd5190@mail.kernel.org>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-3-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-3-9d0de5194925@enzoventuri.com>
Subject: Re: [PATCH 3/4] kasan: test shared vmalloc shadow
From: bot+bpf-ci@kernel.org
To: rx@enzoventuri.com,ryabinin.a.a@gmail.com,glider@google.com,andreyknvl@gmail.com,dvyukov@google.com,vincenzo.frascino@arm.com,akpm@linux-foundation.org,corbet@lwn.net,rdunlap@infradead.org,urezki@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org
Cc: kasan-dev@googlegroups.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,rx@enzoventuri.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 23:40:42 +0000 (UTC)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 178F1140004
X-Rspam-User:
X-Stat-Signature: ei6noiyi1s53dzqqpma1ki553fagppqc
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797205246-46070
X-HE-Meta: U2FsdGVkX1+OZa0kf1c0h8jb3c2KUWjSFaHKhom7gkImthXn1autvd0rix0o0BOKJYb6h0fGhDgxUkqemg234i/t7gyRl8YWrZPTemIfsju80Ws9DtjvBj116J1IJq/sExqNrr62uRYcOX85902Mnsl/z+Ey+GqIGfDF1lwqgXCm14l69grT1ZHit3GtXrcLZdBB1eISBX3DcZadwXdEHjDldEY3a7bP36iqIIzE1TY3IInydo6GWRZKcqvf5DFx+cptV2er3qQ3t6CzlZVJ7eut0ncUCszAwOmJHmrd+CEMz5JGZEgHc08A9mZsbN4q5MgI9KbzKNDAv6hh2YcvBUTJzYPCiXWkF+CFXkBo5o0r6IxfIOYZTlUOP047UiYHnO4HnbIM/0zwXzGMlQuBZv+IW/BAQFLX0Goyf0AQ3fNDU3jq0TeQFbbITrdRSi5KEQM5QPwOlRUFKZfCRskiArxLqU4ob4vvHGyhSe3hz/dLCS69QnerGHOXF5VOP4/Hw2CgrvAU8Q9y132V5BEbYfeNLrVSaEqAL/sxk+kBvZ6OPKQ1Xv5fCzr1DjTdF4BLC7459E9qVzUAVE06t6CO2k0N1dok18fxv9XboN1ts4nisbuarOJZtevcnE9bPF88m7E3nXRsosi7iuhzBxala/+MrEgIAqAQtq7QY9RFxSS1dm31Uf/icsecM0R4myitVUeYzg3X/qmwso27PzbKN0VG/rb4KOBFX1IFnUyy0XQF8ZIeu8lDPEw75ibxfntc0uZmZsfjcGQG4zUjmTyFelzjqPc9RMFxgwhfEktcFAIIVjXRN6nyeUt3JC3HD3Gd7Q9TALo9fdfGwZwQkXnv5OxqfTJMtTh9qvv0cgeu+cZPrh55PTThGGEVqywFUES0sJvMz0HlvbNkIuYtRkbUNJn0D8M9m07JJ7O1jqaTe6FoPXg5GAQUlJ75+mUMFicB7IOub98LwNGIDvUd6FA
 xhSjiCw8
 S9X5bJL+JfZzs/RQbFXjGD7DJwSFrpLOKyEqHc31OJW4/MYllfCTNR6IenLbO2kVNBVmzujaLAvgfuBm5dTaYYb3NB4nt3WpP49VDGcIQu350LaOSQgkNp5EYOLpHvfAnfAHGEjzrivf87cZKohMMjidCHnWg9XynNca4vAzNYb2OM5k4qgDvtfbQPE0Y+2VWoWSaAaLwIdsIk97zWXdJWJmsWoQsH/cnJIbk0oWEHL3Fl0vWEk7gisSfeyUSaWcpyH+uLbIjsuPGKaLPH5R7IldypyurRMmv/hSPaFpH+m4/He1xw+Y0SvA5HuQhAg8aabhxcE1bUGNBH7xkE7Z0r3odu0mW1uFOW2Mr8YueU8z21+8pT7OR26daVcMAr/MXfEz16N9xYVj+iPe8bGazfA8HV6VbL12HdORBvryhek+rf0qET8eOTAslZNJets6VjjNrKYg2sKJWMEK3a7RXAWY2vfxbpRsvYVnrhO3lxbr9I2U59Pu7aofB55o5tf6zOUvX/tc+hjKYcGI9wW3RBjYxQuJV7ibuGGUj3ZJ5C8llimfj3olwR2x+pF2RLxUw1AjCYY3j7WXRrHYdNEkSImw88A7mubanl+/oPYNTho5s+ku2x1HwWtfKsR3VCyGq+/IV3xqyQ2LdKMD39+2Y7Z3uINoyinOlFHCbvP8YnjyR8R+N7t93g02dTQbvepCjWXa98RFH+EbuDBfTDSangJ2fbbCPa+oCRjbQbbKCnx5XDzX37mUtBfXrZ1rrVA1iWpnquK5uvpOt9tU0pKpymSHFsw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3774244116261275541==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> kasan: test shared vmalloc shadow

TL;DR: Commit message only: the body is one long nine-line sentence and should
be split. It should also say the KUnit tests compile out (unreported) when
KASAN KUnit is built as a module, and explain the direct poison call and page
pins.

> kasan: test shared vmalloc shadow
>
> Add KUnit tests under Generic KASAN with CONFIG_KASAN_VMALLOC covering
> shared shadow backing for eligible VM_SPARSE reservations: layout and
> fallbacks (VM_SPARSE | VM_ALLOC retaining distinct writable shadow,
> empty-interior fallback, partial-granule tail redzones, guard pages, and
> VM_NO_GUARD), cross-reservation isolation and local/remote CPU poisoning
> while reservations remain live, neighbor survival across teardown and
> purge, and mapping/owner reference release verified via explicit page
> pins after vm_unmap_aliases() without post-free shadow accesses or VA
> reuse assumptions.
>
> Signed-off-by: Enzo Venturi <rx@enzoventuri.com>

this isn't a bug, but the body is a single nine-line sentence with nested
parentheticals.  Could it be split into a few short sentences?

The tests are also only built under:

  #if !defined(MODULE) && defined(CONFIG_KASAN_GENERIC) && \
      defined(CONFIG_KASAN_VMALLOC) && !defined(CONFIG_UML)

so with CONFIG_KASAN_KUNIT_TEST=m they are compiled out without being
reported as skipped.  Could the changelog mention that these cases only
build when the KASAN KUnit test is built in, because the vmalloc sparse
helpers are not exported?

Could it also say why the poisoning test calls kasan_poison_vmalloc_shared()
directly on a live reservation, and why page pins are used instead of
inspecting shadow after free?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49177752880
--===============3774244116261275541==--

