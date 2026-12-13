Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14D9C606A681
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 23:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4yTBj+t
Received: by kanga.kvack.org (Postfix)
	id 79A3E6B00EF; Sun, 13 Dec 2026 18:02:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 771E86B05B1; Sun, 13 Dec 2026 18:02:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 687BB6B05B2; Sun, 13 Dec 2026 18:02:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 352C76B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:02:00 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 88EB3C01A8
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:01:59 +0000 (UTC)
X-FDA: 85540484358.03.2613C0F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 60D3D8000F
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:01:57 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G4yTBj+t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of devnull+rx.enzoventuri.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+rx.enzoventuri.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797202917;
	b=MiNK8TqJgEuWQ3M3N/LpeS1x4wfel5WIB51CfjVVvnH9W7eMSPBmS6wDlE0XybVkVz8q2v
	GXe6u8RrP/Oxr2CoNN2tCtU9iDiMZFNs0ke25H51LFOYvXnYOdtjWp+7V/LNj5XiXQM7/R
	psP82PLsPS46jTSg6J1I5WksU15kMOo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797202917;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=nMnejdi1kW5s/joGsFTE+57cH6ESchSraNPZR9fbDWU=;
	b=uwbMoaOLTgHduomCxwM7Ra8zZG6Bf8irSI9lKuDPUtE9uvQQ34669CPU7xCAhGyJBNF/Q+
	1jOe+IFR+IL2nvxLvwJtPufn+NkRFZW1LTVVuJHUy6pdyBqAev32AYBALcT1/7W1RYV3Sm
	SE5ZuM4JMPvrgSguW7vagj4qM/b4Qmc=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G4yTBj+t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of devnull+rx.enzoventuri.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+rx.enzoventuri.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D690C60BFB;
	Sun, 13 Dec 2026 23:01:56 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797202916;
	b=uTJcaqbsp9beGVgvyGCjIBBzzCBBoFW6oxTCe+zNtzsGp5DTjLeR+NUdl+ptVijPZPm3
	 1IvnuhZ3W3Wc4laKMjlQ+J0hxPvJY5mjDZa0p2rNGLaeYDy0kSyjKfmWjaw1AY3gHHHLK
	 qpHvGjSBYhU0TogeL4mLOYD35XErwhGPHf2tKs0bkat26S5XJ0vtku4H6qWGebXt8g0IJ
	 TR9uFx2XWBk+cnzwdMD0wWGb8mH+5XX9IRExFfN8npZWuqRM+zktc62aNJr4JN9MV80Jl
	 FMWWVmlD/IDBXlWHNLz17NzKvKWJ5r103mCio6Zt50JPJganF9cp2fE1/EGIePXJmHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797202916;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nMnejdi1kW5s/joGsFTE+57cH6ESchSraNPZR9fbDWU=;
	b=x3SIWHB7wjF82tzW/jiP1pqni/pHNoGV36Gkq0r9Ylab1IDGRUxLiLhAFleNj2SX8TG/
	 Z9fWjU1GqAgrIYhN5oLLvoErswD/RAvTYznwb+9LuaDdykXlr84sZEgzW0HxHxf5pE3bz
	 7U69lFKohjVdQ6Y6pG6JpRqFat2ZrrkShZysmKbXg6129Ah3cEEFQGr+edT3YMXbUIh4L
	 z+aPvz5F0XQPDJtpkrdPWYysA/55QyiKEcBJgvTv1Cyp8ZJAC2mWOf/bIs1VAyFsTnyxc
	 8JkUu3ceRyeGOee+rSMlfxWV5SbbvZJXayixFXcbH6Sc6ZqwGTaGcxghVLxNQrcvU1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7C011F01562;
	Sun, 13 Dec 2026 23:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202916;
	bh=nMnejdi1kW5s/joGsFTE+57cH6ESchSraNPZR9fbDWU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=G4yTBj+tmaNz44kdWm9mqNSK/i4jnl/eXLYVyvzpfmYfPPupCys2Gw4syknaX+A14
	 qbS1T51ElukZlskSQmrhC9x0JdEcnv6098BJ3UYGUXPjcIpswX1iP/gE0FD2U2OsQ8
	 QulJyoz/xvCdB2ykyTE582zKi3TGxCLZAOJ1mU1XItqvIy4q22oLb96XbJVD1dP92M
	 utZcQc/1NZIB8jZzNLolDKXKI5TjbeTHInok+5sCsk4MgqOkw88W5OeVeIfqcaAT94
	 UapROFG6eio8whscaEniSazM17STNJlwYIJcfcZFH5CqQlEkpKZOqJf1kAEBseY1MU
	 Z75gyXl+fHH+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6481B53757;
	Sun, 13 Dec 2026 23:01:55 +0000 (UTC)
From: Enzo Venturi via B4 Relay <devnull+rx.enzoventuri.com@kernel.org>
Subject: [PATCH 0/4] kasan: share shadow pages for sparse vmalloc areas
Date: Sun, 13 Dec 2026 17:59:47 -0500
Message-Id: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrB0wCVTpVcTFxIw6LUTJ+FMQ7
 960Lr/FeycoJ2GFZ3FC4l1U5phhygL6ieLIKCEbbGUfxhqHb1KKqAslZdSJwnygrw0NwXHjGgu
 5XBIP8vlf2+62bv7F/fpbwXV9AVd232l3AAAA
X-Change-ID: 20261213-kasan-sparse-shadow-b71afd3e8382
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
 Alexander Potapenko <glider@google.com>, 
 Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
 Randy Dunlap <rdunlap@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Enzo Venturi <rx@enzoventuri.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3324; i=rx@enzoventuri.com;
 h=from:subject:message-id;
 bh=zKkuc1QwpxJjUbxDIkkhff7XXFxohHN9ofAOrNzJupE=;
 b=owGbwMvMwCUWa2A3rdeuehnjabUkhmx55ckbEusZ8+Pzf5xhzfJLyWFce1z5H5fn92W2GZcVv
 56IOMbbMZGFQYyLwVJMkeXz90Vus//kT+pteaQEM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RgxcnAIw1TeaGRlePp+0+56gdq3n1rb3Xz+5ySxnlRY/0WWTLZgbm12ybeVLRoaDcy4siNA
 /udvtQtkfLh7rHepn1lQ6rk3LfCLHq7v4xhwmAA==
X-Developer-Key: i=rx@enzoventuri.com; a=openpgp;
 fpr=6610CDB0C745DECA18C5BECAD65DC95183336518
X-Endpoint-Received: by B4 Relay for rx@enzoventuri.com/default with
 auth_id=1866
X-Original-From: Enzo Venturi <rx@enzoventuri.com>
Reply-To: rx@enzoventuri.com
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 60D3D8000F
X-Stat-Signature: xebwfbdh6unesoxcchg7hk8uzbrpkbt4
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797202917-689490
X-HE-Meta: U2FsdGVkX187n+nmcTL/isLzaS/nzhoNZM34ryyy9RJ0bVLHl6fEIO0XBgh8TiIJbXhsp5lFaSqmptcLLAQ6YczO95cI+s7WPs2LuGTxY7fN83YTAyB7XyYxOhEsikoaoRlpt1BFIjI7ljmXsg/7+vwVOcdElMRWdTafOrGFWhpEw8woa0PnqMsJUYqCQ9ccLZQIEdmaFGhX1uIs1WeMYgq7CxH/WzrQU1y/FWIK8AvbD/loGTwRtXXnyNz0fpJ6m4TkVnmepyjpNgkHZRSPpQlki3nVy6jxLKkfzMyIU/8543qkQ5PI/wGi0+Sqg7Usdmh/qcZJK7LFNyjdwwvThSudZ46B2i41L7gElOiPFVgU9C6at07BHhdTCz8PTQRp3WgCIPP+Qf1UxMvT6oLtXe+4iVF6sCOOrDVuXnVYex3cNUdLppSILpWoXROBXKQ7RweRK1AKYlPIjLzf/D4WKmpLHJsFWuDgbUZ3Y8tfac3k5/KnqyOA/WX77lezJHgEtXoDGwqX2jTd4nINWHN7zVyDAIlknE/QPbd9m4CinIA/fb8y66+K9XRxwCEgB2i871oDBYRGzQ7zwlQ/rDnQ/JzMN1/m6eFA4vEjt/h9QaX5HIfcm2GJg6V5UPGTrWLn9dCdxzqpzeodQZqIkiLrBxlFO1DX753XEWbWA9rMRuzCto6i3Sa+N26MELIN+Q41oexhFOL7fFTdTeh93SqPYZz8qeoFgs/w5Fa3+ckfraAVyP/a3DCoOk29IYFkancWk+wc/QPzHSi/NIwqcQcWrZS7UGgXpWaABpzUaHCz29OVa/6sQAu3Za8mvo/FYqiynRfSZtxDHbT6q+lcSze76+DalXsjtIwodXAn/HRT0xzkcfHgfgSMmxE/TeVE5IWz/u3GuVMqRZPCsRLzif51uc4PSSF8h/7WpBgp4inSPTuqhRgcevf21zSS23aucm38Y+9+MmjfN2ysIfhj0Gf
 1VGlL6TY
 NzLQ4BRV4xnkUl4edKhpqyl+nsCLKOvOu3jywt881Nze3T/GtLH4jSljMuB09kM6vtW3+SDpN/ylsDYaEdtMey73Jy4H17gmkxfxVJTObXgpl49ja02RxgrE5bj2siUpchcy5srqw+sOx0tmDiP9MezrEbn7wsvL5R/VIhYPlMr/fB9mriqfquHfrW7mCM3QONFqwzypXngt48AQEnSj9fS7AnGya23otuMTjXaHjvAJSoxIFHGes6YLxdGTI0oqZFD4pXqgIYyVTufYvt14XYLb2pbn2wKnFoTZjvaPAJkXDoqV4P8NAIy1DOM/8D/bMzheUvnQ/1Bajf5aoQtcI5WTFD0V0p149ZboQPyGOApGYSm8EmrJMlHq5G3bDNSisLGv3CuID6ONDz5Q7q1sv1xbInPjJrEoIlmXTfy46TvU+3SzWZmdfCRIVAINhy4r/GGjEWsIRkluVPCdT3hHqFTl+ARQmKZqzvg6UgiSD4/Q2lD7/gltU3QRNqiyhV1A/0HDZD094hug7kCDCDIxrSOVHiEl2Yr7Gdy/guO1sYgYziMlNzhtgjqyZirBurKmd1DJSBUMzQ8qNqS1Bj252y9C6V/PH/aTrsT7Vjm0r464qyoL1eojCds8sBxya6OazvjoCKMvxw5FDhQkcOEnCe4MRiT5bhOMQlAUf2jAvFgtOhxioniAqNJLgAT9ZLEXZ9fpER2mLK1xVFIYIQ362UhriYxXdf1TLXuSgc6MrmhWUNGvRGNPodpNt0EBIGlfKCrj3rX31KQEZ1rE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VM_SPARSE (e6f798225a31) decoupled virtual address reservations from
physical data backing. Generic KASAN, however, still allocates shadow
for the entire reservation. For BPF arenas, this amounts to roughly
512 MiB of physical shadow per arena, even when empty. The resulting
memory pressure has required serializing arena selftests.

Share a single reservation-private shadow page across the interior of
eligible sparse vmalloc areas, retaining ordinary writable shadow at
the boundaries. Update the shared page in place during activation and
removal, preserving poisoning without replacing PTEs or adding data
TLB flushes.

Externally backed sparse areas must not require independent interior
shadow updates. Existing callers in BPF and s390 fit this restriction.
Areas requiring per-subrange shadow updates, including VM_SPARSE |
VM_ALLOC, retain ordinary shadow.

No new public vmalloc flags or changes to existing callers are needed.

Measured on x86-64 KVM (4 vCPUs, 4 KiB pages, Generic KASAN INLINE):

    Metric                         Upstream       Patched

    Leaf shadow per arena          512.1 MiB      8 KiB
    Shadow page tables             1 MiB          1 MiB
    Data page tables               8 MiB          8 MiB
    sizeof(struct vmap_area)       72 B           72 B

    16 arenas in 1.5 GiB guest     OOM            16/16
    Arena creation (p50)           85.35 ms       23.47 ms

    BPF allocation (p50)
      bpf_alloc_cold               4.86 us        5.02 us
      bpf_alloc_warm               3.62 us        3.54 us
      bpf_alloc_sparse_512         4.94 us        4.88 us
      bpf_alloc_dense_512          3.59 us        3.32 us

    test_vmalloc (1M iterations)
      fix_size_alloc_test          7.01-7.36 s    7.19-7.37 s
      full_fit_alloc_test          7.71-7.93 s    7.66-7.80 s

The patched guest retains about 1 GiB of free memory after creating
16 arenas.

Tested on x86-64 KVM with KASAN KUnit (lockdep enabled), BPF arena
selftests, lib/test_vmalloc.ko, and allocation fault injection.
Build-tested on x86-64, arm64, riscv, s390, arm and UML.

Non-x86 runtime testing, sparse and smatch remain outstanding.

Parts of the implementation, tests and validation scripts were drafted
with an AI coding assistant and verified locally.

---
Enzo Venturi (4):
      kasan: support shared vmalloc shadow pages
      mm/vmalloc: use shared shadow for sparse areas
      kasan: test shared vmalloc shadow
      selftests/bpf: test arenas with shared KASAN shadow

 Documentation/dev-tools/kasan.rst                  |  19 +
 include/linux/kasan.h                              |  66 ++++
 include/linux/vmalloc.h                            |  15 +-
 mm/kasan/kasan_test_c.c                            | 424 +++++++++++++++++++++
 mm/kasan/shadow.c                                  | 262 ++++++++++++-
 mm/vmalloc.c                                       |  61 ++-
 .../selftests/bpf/prog_tests/arena_shadow.c        | 118 ++++++
 tools/testing/selftests/bpf/progs/arena_shadow.c   |  66 ++++
 8 files changed, 1019 insertions(+), 12 deletions(-)
---
base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
change-id: 20261213-kasan-sparse-shadow-b71afd3e8382

Best regards,
--  
Enzo Venturi <rx@enzoventuri.com>



